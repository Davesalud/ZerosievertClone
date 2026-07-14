# ZERO Sievert Clone

Egy böngészőben futó, top-down extraction shooter játék, amely a [ZERO Sievert](https://store.steampowered.com/app/1782120/ZERO_Sievert/) játék ihlette.

![Phaser 3](https://img.shields.io/badge/Phaser-3.60-blue) ![HTML5](https://img.shields.io/badge/HTML5-Canvas-orange)

## Játékmenet

A játék a ZERO Sievert alapvető játékmenetét követi:

- **Bunker (bázis)** – Kereskedők, gyógyítás, lőszer vásárlás, raktár
- **Raid (zóna)** – Procedurálisan generált erdő térkép
- **Kivonás** – Élve kell eljutni a kivonási ponthoz és 5 másodpercig ott maradni
- **Lootolás** – Ládák és holttestek kifosztása (E gomb)
- **Túlélés** – Éhség, szomjúság, sugárzás kezelése
- **Anomáliák** – Szegecs dobással (G gomb) aktiválhatók/felfedhetők
- **Látókör** – Sötét környezet, csak a karakter látóterében látsz ellenségeket

## Vezérlés

| Gomb | Funkció |
|------|---------|
| WASD | Mozgás |
| Egér | Célzás és lövés |
| R | Újratöltés |
| G | Szegecs dobás (anomáliák) |
| E | Lootolás |
| TAB | Inventory |
| ENTER | Bunkerbe lépés (főmenü) |

## Indítás

Egyszerűen nyisd meg az `index.html` fájlt böngészőben. Nincs szükség telepítésre vagy build lépésre.

Alternatíva helyi szerverrel:

```bash
npx serve .
```

## Technológia

- [Phaser 3](https://phaser.io/) – HTML5 játékmotor
- Tiszta JavaScript, nincs build lépés
- Procedurálisan generált pixel art textúrák

## Játékmechanikák

- **Ellenségek:** Mutáns kutyák, zombik, banditák (különböző HP, sebzés, sebesség)
- **Sugárzás:** Zöld zónák növelik a sugárzási szintet
- **Anomáliák:** Piros pulzáló gömbök – sebeznek, szegeccsel lehet „kikapcsolni”
- **XP és szint:** Ölésekkel szintet lépsz, nő a max HP és fegyver ügyesség
- **Halál:** A raid loot elveszik, rubel és lőszer csökken

## Licenc

Ez egy nem hivatalos klón, oktatási/célzat szórakoztatás céljából készült. A ZERO Sievert a CABO Studio tulajdona.
