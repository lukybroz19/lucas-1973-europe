# Replikace Lucasova modelu na evropské ekonomiky s vlastní měnou (2000–2019)

## Úvod a výzkumná otázka

Práce navazuje na studii R. E. Lucase *Some International Evidence on Output-Inflation Tradeoffs* (1973), v níž autor ukázal, že sklon krátkodobé agregátní nabídky není strukturální konstantou, nýbrž závisí na prostředí, v němž se ekonomické subjekty rozhodují. Firma v Lucasově modelu pozoruje pouze cenu vlastního zboží a nedokáže přímo rozlišit, zda její růst odráží zvýšenou poptávku po jejím produktu, nebo obecný růst cenové hladiny. Čím rozkolísanější je v dané ekonomice nominální poptávka, tím spíše firmy vykládají změnu ceny jako inflaci, a tím menší část nečekaného nominálního šoku se promítne do reálného produktu. Lucas tuto předpověď ověřil na ročních datech osmnácti zemí z let 1951–1967. Předložená práce ji testuje na čtvrtletních datech deseti evropských ekonomik s vlastní měnou v období 2000–2019 a zvláštní pozornost věnuje postavení České republiky.

## Model a metoda

Pro každou zemi je odhadována rovnice

y_t = c + π·Δx_t + λ·y_{t−1},

kde x_t označuje logaritmus nominálního HDP, Δx_t jeho čtvrtletní přírůstek, a tedy nominální poptávkový šok, a y_t odchylku logaritmu reálného HDP od trendu. Parametr π vyjadřuje podíl nečekaného nominálního šoku, který se promítne do reálného produktu, zatímco zbývající část 1 − π se projeví v cenové hladině. Parametr λ zachycuje setrvačnost odchylky produktu od trendu. Konstanta c v sobě zahrnuje průměrný růst nominální poptávky dané země, takže odhad π je založen výhradně na odchylkách od národního normálu, nikoli na rozdílech v průměrném tempu růstu mezi zeměmi. Lucasova hypotéza se v tomto rámci projevuje jako záporný vztah mezi rozptylem Δx a odhadnutým π napříč zeměmi.

Před zahájením analýzy byly stanoveny dvě hypotézy. Podle první z nich vykazuje Česká republika nižší rozptyl nominální poptávky a vyšší π než Polsko, Maďarsko a Rumunsko. Druhá, alternativní hypotéza připouští, že rozdíly mezi zeměmi mohou být spíše důsledkem odlišné otevřenosti ekonomik než měnověpolitického prostředí.

## Data

Použity jsou čtvrtletní, sezónně a kalendářně očištěné řady nominálního HDP v běžných cenách a reálného HDP ve stálých cenách roku 2020, převzaté z tabulky `namq_10_gdp` databáze Eurostat. Vzorek zahrnuje Českou republiku, Polsko, Maďarsko, Rumunsko, Švédsko, Dánsko, Norsko, Island, Švýcarsko a Turecko. Spojené království bylo vyřazeno, neboť pro ně Eurostat řadu ve stálých cenách roku 2020 neposkytuje. Sledované období končí čtvrtým čtvrtletím roku 2019, protože pandemie covid-19 představovala především nabídkový šok, jenž leží mimo rámec Lucasova modelu a jehož zahrnutí by odhad π mechanicky zkreslilo.

## Postup

Analýza nejprve replikovala Lucasův postup pro Českou republiku, v němž je normální produkt aproximován lineárním trendem. Odhadnutá setrvačnost λ ≈ 0,99 a průběh reziduí však ukázaly, že lineární trend vlivem strukturálního zlomu kolem roku 2008 neodpovídá vývoji české ekonomiky, a odchylka od něj tak zachycuje spíše dlouhou vlnu než cyklické výkyvy. Trend byl proto nahrazen Hodrickovým–Prescottovým filtrem s parametrem λ = 1600, který je pro čtvrtletní data standardní. Tentýž postup byl následně aplikován na všechny země vzorku. V závěrečném kroku byl vzorek rozdělen na období před finanční krizí a po ní, přičemž datum zlomu (2008Q4) bylo stanoveno předem a je pro všechny země shodné; filtr zůstal odhadnut na celém období a rozdělena byla pouze regrese.

![Odchylka od lineárního trendu](graf_1_cz_linearni_trend.png)

![Cyklická složka podle zemí](graf_2_cykly_zeme.png)

## Výsledky

Pro Českou republiku vychází π = 0,36 (t ≈ 6) a λ = 0,92, což znamená, že přibližně třetina nečekaného nominálního šoku se promítne do reálného produktu a zbylé dvě třetiny do cen, přičemž odchylka produktu od trendu odeznívá postupně, zhruba o třetinu ročně.

Srovnání napříč zeměmi je s Lucasovou předpovědí v souladu. Země se stabilní nominální poptávkou, tedy Švýcarsko, Švédsko a Dánsko, dosahují hodnot π mezi 0,65 a 0,86, kdežto v Maďarsku, Norsku, Turecku a Rumunsku, kde nominální poptávka kolísá výrazně více, se π pohybuje pouze mezi 0,16 a 0,26. Vztah mezi rozptylem Δx a π je záporný, vzhledem k deseti pozorováním a dvěma odlehlým hodnotám je však slabý. Island vykazuje navzdory vysokému rozptylu poměrně vysoké π, což lze přičíst tomu, že variabilita jeho nominální poptávky byla dána především bankovní krizí roku 2008. V případě Norska je variabilita nominálního HDP svázána s cenou ropy, a nelze ji proto přičítat měnové politice.

![Lucasův test](graf_3_pi_var.png)

První hypotéza byla potvrzena pouze částečně. Česká republika vykazuje nižší rozptyl a vyšší π než Maďarsko a Rumunsko, vůči Polsku je však rozdíl zanedbatelný. Druhá hypotéza nebyla přímo testována, avšak skutečnost, že výrazně otevřenější česká ekonomika vykazuje prakticky stejné π jako Polsko a že vysoce otevřené Dánsko dosahuje π téměř dvojnásobného, ji nepodporuje.

## Diskuse

Nejzajímavějším zjištěním je rozdíl mezi Českou republikou a Polskem na jedné straně a Dánskem na straně druhé. Všechny tři země vykazují obdobný rozptyl nominální poptávky, středoevropské ekonomiky však dosahují přibližně polovičního π. Lucasův model, v němž firmy znají skutečný rozptyl agregátních šoků, tento rozdíl nevysvětluje. Rozepsáním parametru sklonu nabídky θ = π/(1 − π) na součin citlivosti firmy γ a podílu relativních šoků na celkové variabilitě τ²/(τ² + σ²) lze možná vysvětlení rozdělit do tří skupin. Firmy ve střední Evropě mohou vnímat vyšší rozptyl agregátních šoků, než jaký zachycují data, a to v důsledku inflační zkušenosti devadesátých let a teprve se budující důvěryhodnosti režimů cílování inflace, zavedených kolem roku 1998. Druhou možností je menší podíl relativních, odvětvově specifických šoků v ekonomikách tažených omezeným počtem odvětví. Třetí možnost spočívá v nižší schopnosti firem pružně zvýšit výrobu, například vlivem zahraničního vlastnictví nebo situace na trhu práce.

Rozdělení vzorku poskytuje k první z těchto možností nepřímou oporu. Hodnota π v České republice vzrostla z 0,21 před krizí na 0,47 po ní a obdobný posun je patrný v Maďarsku a Polsku, zatímco v Dánsku π kleslo. Středoevropské ekonomiky se tak po roce 2008 k severským zemím přiblížily, což je v souladu s představou postupně rostoucí důvěryhodnosti měnové politiky. Toto zjištění však hypotézu nedokazuje, neboť konvergence je zčásti dána i poklesem π v Dánsku a odhady pro kratší dílčí období jsou výrazně méně přesné.

![π před finanční krizí a po ní](graf_4_obdobi.png)

## Omezení

Interpretaci výsledků omezuje několik skutečností. Přírůstek nominálního HDP obsahuje i reálný růst, takže část odhadnutého π je mechanická; jde však o vlastnost sdílenou s původní Lucasovou studií, jejíž vliv na srovnání mezi zeměmi by měl být omezený. Rozptyl Δx je pouze nepřímým měřítkem variability agregátních šoků a v otevřených ekonomikách odráží i výkyvy zahraniční poptávky. Vzorek deseti zemí neumožňuje silné statistické závěry a v rozděleném vzorku připadá na každé období pouze 32 až 44 čtvrtletí, což se projevuje mimo jiné hodnotami λ přesahujícími u některých zemí jedničku. Odhad pro Turecko před rokem 2008 je ovlivněn bankovní a měnovou krizí roku 2001 a následnou dezinflací, které nepředstavují poptávkový šok ve smyslu modelu. Konečně Hodrickův–Prescottův filtr může u dohánějících ekonomik přiřadit část cyklických výkyvů trendu.

## Reprodukce

Skript `lucas_1973_europe.R` stahuje data přímo z databáze Eurostat a vyžaduje balíčky `eurostat`, `tidyverse` a `mFilter`.
