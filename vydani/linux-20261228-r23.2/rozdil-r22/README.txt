Kandelábrie I · rozdílový balíček r22 → r23.2
Potřebuješ Python 3.8+ a kompletní r22. Meziverze nejsou potřeba.
Ulož ZIP do složky s modulem a z této složky spusť bez rozbalování:

python3 Kandelabrie-r22-na-r23.2.zip

Skript najde původní r22 podle SHA-256 mezi soubory .mod v aktuální složce.
Název ani datum nerozhodují. Podsložky se neprohledávají.
Například Kandelabrie281226.mod vytvoří r23.2/Kandelabrie281226.mod.
Pokud nic neodpovídá nebo je shod víc, automatická aktualizace se zastaví.
Při více shodách zvol soubor ručně, například:

python3 Kandelabrie-r22-na-r23.2.zip "Kandelabrie281226.mod"

Druhým volitelným argumentem je cílová cesta včetně názvu souboru.
Existující soubory skript nepřepíše. Před nasazením zastav hru nebo server
a zazálohuj původní modul. Nahraď jen soubor .mod. ERF samostatně neimportuj.
