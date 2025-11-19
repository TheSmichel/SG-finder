### SG-finder-ersteEbene.ps1

* Mit diesem Script kann vom angegebenen Orderpfad, die Berechtigungen aller Elemente aus der ersten Ebene auslesen.
* Befehl muss in PowerShell ausgeführt werden.
* Befehl, um Script auszuführen lautet wie folgt:

 	.\\SG-finder-ersteEbene.ps1 -StartPath "T:\\! sm" | Export-Csv "C:\\tmp\\SG-ersteEbene.csv" -NoTypeInformation -Encoding UTF8





### SG-finder-alleUnterordner.ps1

* Mit diesem Script kann vom angegebenen Orderpfad, die Berechtigungen aller Unterordner auslesen lassen.
* Befehl muss in PowerShell ausgeführt werden.
* Befehl, um Script auszuführen lautet wie folgt:

 	.\\SG-finder-alleUnterordner.ps1 -StartPath "T:\\! sm" | Export-Csv "C:\\tmp\\SG-alleUnterordner.txt" -NoTypeInformation -Encoding UTF8





#### Anpassungen

Den **StartPath** Parameter muss man immer auf den obersten Ordner anpassen, welchen man durchsuchen möchte.

Bei der Ausgabe muss der **Export-Csv Pfad** immer auf den Zielort des csv Files angepasst werden.





### Auswerten

* Das CSV File kann mittels Excel importiert und verarbeitet werden.





#### Fehler

(Nur wenn man den Export Teil auslässt und die Resultate im PowerShell Fenster begutachtet). Werden Aufgaben nicht komplett ausgegeben, sondern so:

D:\\Daten\\Abteilungen\\Datenbv                  BUILTIN\\Administrators, CREATOR OWNER, NT AUTHORITY\\SYSTEM...

Dann muss das PowerShell Fenster einfach ganz breit gezogen und das Script nochmals ausgeführt werden.


