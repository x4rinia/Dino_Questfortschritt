# 🦖 Dino's Questfortschritt (`Dino_Questfortschritt`)

**by X4rinia und Dino** · *Quest-Erfolgsfenster für WoW Forever (auf Basis von Questie)*

**Dino's Questfortschritt** zeigt dir in einem schlichten **Erfolgsfenster-Design**, wie viel Prozent der Quests du in **WoW Forever** bereits abgeschlossen hast – getrennt nach **Allianz** und **Horde**, mit **100%-Gebietsprüfung**, fehlenden Quests, **PvP-Filter** und einem separaten **Quest-Drops**-Fenster.

---

## ⚠️ Voraussetzung (Abhängigkeit)

Dieses Addon benötigt **Questie** (sowie `QuestieDB` für WoW Forever).
In der `Dino_Questfortschritt.toc` ist diese Abhängigkeit fest über `## Dependencies: Questie` (`RequiredDeps`) hinterlegt. Questie selbst wird durch dieses Addon **nicht verändert** – alle Daten werden ausschließlich lesend genutzt.

---

## 📦 Installation über WoWUp (Empfohlen)

1. Stelle sicher, dass **Questie** installiert und aktiviert ist.
2. Öffne die **WoWUp**-App.
3. Klicke auf **Addons holen** → **Von URL installieren** (*Install from URL*).
4. Füge folgende GitHub-URL ein:
   ```text
   https://github.com/x4rinia/Dino_Questfortschritt
   ```
5. Klicke auf **Installieren**. WoWUp lädt automatisch das neueste Release herunter und hält das Addon aktuell.

---

## ✨ Features

- **Schlichtes Erfolgsfenster & 1 Fraktionsbalken:**
  - Oben wird genau **1 Gesamt-Fortschrittsbalken** für deine gewählte Fraktion (**Allianz** oder **Horde**, umschaltbar in den Einstellungen) angezeigt.
  - Links stehen übersichtlich die **Gesamtübersicht** sowie die aufklappbaren Kontinente & Gebiete (*Östliche Königreiche*, *Kalimdor*, *Die Insel Zephras*, *Dungeons & Schlachtzüge* usw.).
- **Speziell für WoW Forever & Rassen-Erkennung:**
  - Enthält alle Classic- und neuen **WoW-Forever-Gebiete** (*Flussauen / Riverglades*, *Shen'dralas*, *Die Insel Zephras* sowie alle neuen Forever-Dungeons).
  - Erkennt automatisch deine gespielte **Rasse**, sodass rassenspezifische Startquests gezählt, fremde Rassenquests aber ausgeblendet werden.
  - **Klassenquests**, **Handwerks-/Berufequests** sowie **Stoffspenden & wiederholbare Abgabequests** sind komplett ausgeklammert, damit jedes Gebiet sauber **100%** erreichen kann.
- **Eigene Extra-Fenster für Quest-Drops & Einstellungen:**
  - **Quest-Drops:** Eigenes Fenster für *Starter-Drops* (Items, die beim Aufheben eine Quest starten) und *Sammel-Drops* inklusive Gegnern, Koordinaten und Dropchancen aus Questie.
  - **Einstellungen:** Eigenes Fenster zum Umschalten zwischen Allianz/Horde, Ausblenden von **PvP- & Schlachtfeld-Quests** sowie Aktivieren/Ausblenden der Quest-Drops.
- **3 Schriftgrößen (`A-` / `A` / `A+`)** & eigenes **Türkis-Dino-Logo** an der Minimap.

---

## 🎮 Öffnen im Spiel

- **Chat-Befehle:** `/dqf`, `/dinoquest` oder `/questfortschritt`
  - `/dqf drops` – Quest-Drops-Fenster öffnen
  - `/dqf settings` – Einstellungen öffnen
  - `/dqf pvp` – PvP-Quests ein-/ausblenden
- **Minimap-Button:** Frei verschiebbarer Türkis-Dino am Minimap-Rand (Linksklick: Hauptfenster, Rechtsklick: Aktuelles Gebiet, Shift+Klick: Quest-Drops)
- **Questlog:** Direkt-Button **`Fortschritt`** oben rechts am Questlog
