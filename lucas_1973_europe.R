library(eurostat)
library(tidyverse)
library(mFilter)

# V rámci Lucasova modelu pro formulaci AS potřebujeme 2 časové řady pro každou zemi.
# Jde o reálné a nominální HDP. Začneme stažením údajů pro ČR z databáze Eurostat.

hdp_raw <- get_eurostat("namq_10_gdp", filters = list(geo="CZ"))

hdp <- hdp_raw |> 
  filter(unit    %in% c("CP_MNAC", "CLV20_MNAC"),
         s_adj   == "SCA",
         na_item == "B1GQ",
         time    >= as.Date("2000-01-01") & time <= as.Date("2019-10-01"))
         
hdp_clean <- hdp |> 
  select(time, unit, values) |>
  arrange(time)

# Model dělá regresní analýzu na logaritmy, takže data transformujeme.
# Rovněž přidáváme lineární proměnnou času, jelikož Lucasův model aproximuje růst lineárním vývojem.

hdp_wide <- hdp_clean |>
  pivot_wider(names_from = unit, values_from = values) |>
  mutate(ln_real = log(CLV20_MNAC),
         ln_nomi = log(CP_MNAC)) |>
  mutate(dx      = ln_nomi - lag(ln_nomi),
         t       = row_number())

trend <- lm(ln_real ~ t, data = hdp_wide)
hdp_wide$y <- residuals(trend)

lucas <- lm(y ~ dx + lag(y), data = hdp_wide)
summary(lucas)

# Model má obrovskou paměť (0,99) a vysoké R², takže lineární trend na naše data možná nesedí.
# Lucas data měřil v letech 1951 až 1967 -> pevné kurzy, před ropnými šoky, poválečná zlatá éra.
# Naše data jsou čtvrtletní (přirozeně větší paměť) a zřejmě obsahují i strukturální zlom.

ggplot(hdp_wide, aes(x=time, y=y)) +
  geom_line()+
  labs(title = "ČR: odchylka reálného HDP od lineárního trendu",
       x = NULL, y = "odchylka (log)")
ggsave("graf_1_cz_linearni_trend.png", width = 7, height = 4)

# Odchylky na grafu ukazují, že trend lineární opravdu není.
# Je vhodné použít HP filtr, frekvence zvolena dle konvence. Odhad má být jednoduchý a odrážet ekonomickou realitu.

hp <- hpfilter(hdp_wide$ln_real, freq = 1600)
hdp_wide$y_hp <- hp$cycle

ggplot(hdp_wide, aes(x=time, y=y_hp)) +
  geom_line()

# Po vyhlazení trendu už graf uspokojivěji odpovídá české ekonomice.

lucas_hp <- lm(y_hp ~ dx + lag(y_hp), data = hdp_wide)
summary(lucas_hp)

# Výsledky pro ČR (2000Q1–2019Q4, HP filtr, λ = 1600):
# π = 0,36 (t ≈ 6). Zhruba třetina nominálního šoku se promítne do reálného produktu, zbytek do cen.
# λ = 0,92 čtvrtletně (≈ 0,72 ročně). Odchylka produktu od trendu odeznívá postupně, setrvačnost je přiměřená.
# Implikovaný průměrný nominální růst δ ≈ 1,2 % čtvrtletně (≈ 5 % ročně).
# Slabina: Δx obsahuje i reálný růst, takže část π je mechanická (stejně jako u Lucase a v rámci srovnání nevadí).

# Pokračujeme stažením těchto dat pro ostatní země vzorku

zeme <- c("CZ", "PL", "HU", "RO", "SE", "DK", "NO", "IS", "CH", "TR")

hdp_all <- get_eurostat("namq_10_gdp",
                        filters = list(geo     = zeme,
                                       unit    = c("CP_MNAC", "CLV20_MNAC"),
                                       s_adj   = "SCA",
                                       na_item = "B1GQ")) |>
  filter(time >= as.Date("2000-01-01") & time <= as.Date("2019-10-01"))

# Pro ostatní země musíme rovněž použít filtr se stejným parametrem.

hdp_all_wide <-hdp_all |> 
  select(geo, time, unit, values) |>
  arrange(geo, time) |>
  pivot_wider(names_from = unit, values_from = values) |>
  group_by(geo) |>
  mutate(ln_real = log(CLV20_MNAC),
         ln_nomi = log(CP_MNAC),
         dx          = ln_nomi - lag(ln_nomi),
         y_hp        = as.numeric(hpfilter(ln_real, freq = 1600)$cycle),
         t           = row_number()) |>
  ungroup()
 
ggplot(hdp_all_wide, aes(x=time, y= y_hp))+
   geom_line()+
   facet_wrap(~ geo, ncol = 5) +
   labs(title = "Cyklická složka reálného HDP (HP filtr, λ = 1600)",
       x = NULL, y = "odchylka od trendu (log)")
ggsave("graf_2_cykly_zeme.png", width = 10, height = 5)

vysledky <- hdp_all_wide |>
  group_by(geo) |>
  summarize(
    pi     = coef(lm(y_hp ~ dx +lag(y_hp), data = pick(everything())))["dx"],
    lambda = coef(lm(y_hp ~ dx + lag(y_hp), data = pick(everything())))["lag(y_hp)"],
    var_dx = var(dx, na.rm = TRUE))

# Výsledky napříč zeměmi (2000Q1–2019Q4, HP filtr):
# Země se stabilní nominální poptávkou (CH, SE, DK) mají π ≈ 0,65–0,86,
# země s rozkolísanou poptávkou (HU, NO, TR, RO) pouze π ≈ 0,16–0,26, což odpovídá Lucasově hypotéze.
# ČR má nižší rozptyl Δx a vyšší π než HU a RO; vůči PL je rozdíl zanedbatelný.
# Výjimky. IS (vysoký rozptyl, a přesto π = 0,55; finanční krize 2008)
# a NO (variabilita nominálního HDP je dána cenou ropy, nikoli měnovou politikou).

ggplot(vysledky, aes(x = var_dx, y = pi, label = geo)) +
  geom_point() +
  geom_text(vjust = -0.8) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "Lucasův test: π a variabilita nominální poptávky (2000–2019)",
       x = "rozptyl růstu nominálního HDP", y = "π")
ggsave("graf_3_pi_var.png", width = 7, height = 5)

# přímka udávajíci vztah var_dx a pi je klesající, což je v souladu s Lucasovým modelem.
# Kontrast mezi Tureckem (Lucasova Argentina) a Švýcarskem je typický pro Lucasův model.

# Srovnání ČR se zeměmi Střední a Jiho-Východní Evropy se nabízí.
# CZ a PL mají menší rozptyl poptávkových šoků a větší pi než srovnatelné země , H1 je tedy potvrzena.
# Otevřenost ekonomiky zřejmě není tak významným faktorem (viz podobnost PL a CZ). [Není testováno!]
# Švýcarsko a severské země za stejného rozptylu dosahují dvojnásobného pi než CZ a PL.
# Výjimkou je Norsko, které lze však považovat za odlehlé na základě svázanosti stimulů s cenou ropy.
# Další outlier je Island, možnost dalšího zkoumání

# Vyvstává nová otázka: Jak vysvětlit rozdíl mezi "CZ, PL" a "SE, CH, DK" a nabízejí se 3 tvrzení.

# Inflační očekávání z post-socialistické éry zkreslující regresi, tedy σ² vnímané ≠ naměřené (1)
# Odvětví se hýbou společně a mají relativně málo vlastních šoků, τ² je menší (2)
# I za dob jistoty není firma schopna produkci zvýšit, tedy γ je menší v důsledku zahraniční mateřské spol. nebo neflexibilního trhu práce (3)

# Třetí tvrzení se zdá nepravděpodobné v rámci srovnání v Evropě (obecně podobné kapacity), ale vhodné pro další analýzu.
# 1. a 2. věta či jejich kombinace zní reálněji, dále zkoumáme první tvrzení.

# Rozdělení vzorku: 2000–2008 vs. 2008–2019 (zlom: finanční krize, stejný pro všechny země).
# HP filtr zůstává spočítaný na celém období, dělí se jen regrese.

vysledky_obdobi <- hdp_all_wide |>
  mutate(obdobi = if_else(time < as.Date("2008-10-01"), "pred", "po")) |>
  group_by(geo, obdobi) |>
  summarize(
    pi     = coef(lm(y_hp ~ dx + lag(y_hp), data = pick(everything())))["dx"],
    lambda = coef(lm(y_hp ~ dx + lag(y_hp), data = pick(everything())))["lag(y_hp)"],
    var_dx = var(dx, na.rm = TRUE))

ggplot(vysledky_obdobi, aes(x=var_dx, y=pi, label=geo))+
  geom_point() +
  geom_text(vjust = -0.8) +
  geom_smooth(method = "lm", se = FALSE) +
  facet_wrap(~obdobi) +
  labs(title = "π před a po finanční krizi 2008",
       x = "rozptyl růstu nominálního HDP", y = "π")
ggsave("graf_4_obdobi.png", width = 9, height = 5)

# Porovnání období bylo vytvořeno za účelem testovat první tvrzení, a to je nyní možné.
# Z grafu je vidět, že data k ní spíše sedí (ale nepotvrzují).
# U některých zemí však vychází lambda > 1 a Turecko je vlivem omezeného pozorování úplně vychýlené (zřejmě zkresleno bankovní krizí těch let).
# Srovnání tedy nelze považovat za příliš vydatné - nabízí pouze pohled na konvergenci v očekáváních mezi Severem a "well behaved" tranformujícími se ekonomikami. 












