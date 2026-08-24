# ESP32 HID F1 Keyboard

Dieses PlatformIO-Projekt verwandelt einen ESP32-S3 in eine einfache USB-HID-Tastatur. Nach dem Start wartet das Board fünf Sekunden, sendet anschließend alle 15 Sekunden die Taste `F1` und beendet die Ausgabe nach drei Minuten.

## Voraussetzungen

- ESP32-S3 mit nativem USB-Anschluss
- [Visual Studio Code](https://code.visualstudio.com/) mit der empfohlenen PlatformIO-Erweiterung oder PlatformIO Core
- USB-Datenkabel

## Bauen und flashen

Repository klonen, das Board per USB anschließen und anschließend im Projektverzeichnis ausführen:

```sh
pio run
pio run --target upload
```

PlatformIO erkennt den Upload-Port automatisch. Falls mehrere kompatible Geräte angeschlossen sind, kann der Port lokal beim Aufruf angegeben werden:

```sh
pio run --target upload --upload-port /dev/ttyACM0
```

## Funktion

Die Zeitsteuerung befindet sich in [`src/main.cpp`](src/main.cpp):

| Konstante | Standardwert | Bedeutung |
| --- | ---: | --- |
| `START_DELAY_MS` | 5.000 ms | Wartezeit vor dem ersten Tastendruck |
| `INTERVAL_MS` | 15.000 ms | Abstand zwischen Tastendrücken |
| `RUN_TIME_MS` | 180.000 ms | Gesamtlaufzeit |

## Optionaler Linux-Test

Das Skript `hid-demo.sh` sucht das angeschlossene HID-Gerät und zeigt empfangene `F1`-Ereignisse an. Dafür werden `evtest` und `sudo` benötigt:

```sh
./hid-demo.sh
```

Das Skript greift das Eingabegerät während des Tests exklusiv mit `evtest --grab`.

## Datenschutz und lokale Konfiguration

Generierte `compile_commands.json`-Dateien sowie gerätespezifische Upload-Ports gehören nicht ins Repository und werden nicht versioniert. Zugangsdaten oder lokale Gerätekennungen sollten niemals committed werden.

## Lizenz

Dieses Projekt steht unter der [MIT-Lizenz](LICENSE).
