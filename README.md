Q# 🔫 Caleb's Gun Jamming Script  
A **realistic** weapon jamming system for **serious roleplay** FiveM servers — now with **weapon condition saving** so your guns wear down over time, even after restarts or relogs!  

---

## ✨ Features
- 🔥 **Random weapon jams** based on wear & tear  
- 📉 **Condition drops** every time you fire  
- 💾 **Condition saved to database** using `oxmysql`  
- 🔧 **Configurable settings** for jam chance, wear rate, and repair  
- 🎭 **RP-friendly unjam animations**  
- 🛠️ Easy integration with **ESX**, **QBCore**, or standalone  

---

## 📦 Installation
1. 📥 **Download** the script and place it in your `resources` folder  
2. 🛠️ Ensure you have **oxmysql** installed and running  
3. ⚙️ Edit `config.lua` to your liking  
4. 🗄️ Database table will auto-create on first run  
5. ➕ Add to your `server.cfg`:  
   ```cfg
   ensure caleb_jammer
   ```

---

## 🎮 Usage
- 🔫 Equip any weapon and start firing — condition will drop each shot  
- ⚠️ When your gun jams, press **[E]** to clear it  
- 🛠️ (Optional) Add a `/repairgun` command for gunsmiths or admins to restore condition  

---

## ⚙️ Config Options
| Option | Description | Default |
|--------|-------------|---------|
| `BaseJamChance` | Starting jam probability | `0.05` |
| `MaxJamChance` | Max jam chance at 0% condition | `0.25` |
| `ConditionLossPerShot` | Wear per shot | `0.002` |
| `StartingCondition` | Condition for new weapons | `1.0` |
| `UnjamTime` | Time (ms) to clear a jam | `3000` |

---

## 📋 Requirements
- 🗄️ **oxmysql**  
- 🧩 ESX, QBCore, or standalone  

---

## 📜 License
🆓 Free to use & modify — just credit **Caleb** if you share it!  
