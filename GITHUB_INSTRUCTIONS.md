# User Instructions - Smart Climate Control System

This file explains how to set up and use the program.

## 1. Requirements

- Windows PC (or any system that can run Emu8086)
- Emu8086 (8086 emulator)
- `Project.asm` from this repository

## 2. Running the program

1. Open **Emu8086**.
2. Click **Open** and select `Project.asm`.
3. Click **Emulate** (opens the emulator window).
4. Click **Run**. A console window opens with the menu.

## 3. Main menu

```
SMART CLIMATE CONTROL SYSTEM

1. AUTO MODE ON
2. AUTO MODE OFF
3. MANUAL MODE ON
4. MANUAL MODE OFF
5. EXIT SYSTEM
Select Option:
```

Type the option number (1 to 5). You do not need to press Enter.

| Option | What it does |
|---|---|
| 1 | Asks for a temperature, then sets fan and heater automatically |
| 2 | Turns fan and heater OFF |
| 3 | Asks for a temperature, then lets you control fan/heater yourself |
| 4 | Turns fan and heater OFF |
| 5 | Closes the program |

## 4. Entering the temperature

- The prompt is `Enter temperature (00-80):`
- Type **exactly two digits**, for example `05`, `22`, `40`. No Enter key is needed.
- Use a leading zero for single digits (`07`, not `7`).
- Typing a letter or symbol is treated as a sensor fault.

## 5. Auto mode (option 1)

| Temperature (C) | Result |
|---|---|
| Below 20 | Heater ON, fan OFF |
| 20 to 25 | Heater keeps its previous state, fan OFF |
| 26 to 34 | Heater OFF, fan OFF |
| 35 to 49 | Fan ON, heater OFF |
| 50 to 80 | OVERHEAT: fan ON, heater OFF |
| Above 80 or invalid key | SENSOR FAULT: fan OFF, heater OFF |

## 6. Manual mode (option 3)

1. Enter a temperature (the safety checks run first).
2. If the temperature is safe (49 or less), you get this prompt:
   `F=Fan ON, H=Heater ON, O=OFF:`
3. Press one key:

| Key | Result |
|---|---|
| `F` or `f` | Fan ON, heater OFF |
| `H` or `h` | Heater ON, fan OFF |
| `O` or `o` | Fan OFF, heater OFF |

At 50 or more the system shows OVERHEAT, and above 80 it shows SENSOR FAULT. In both cases your manual command is not used.

## 7. After each action

The program shows `Fan: ON/OFF` and `Heater: ON/OFF`, then `Press any key...`. Press any key to go back to the menu.

## 8. Example session

```
Select Option: 1
Enter temperature (00-80): 15
Fan: OFF
Heater: ON
Press any key...
```

```
Select Option: 1
Enter temperature (00-80): 55
OVERHEAT! Heater OFF, Fan ON
Fan: ON
Heater: OFF
Press any key...
```

## 9. Troubleshooting

| Problem | Fix |
|---|---|
| Menu shows again after a wrong key | Only keys 1 to 5 are valid; press one of them |
| Always shows SENSOR FAULT | Enter two digits (like `05`) and keep the value at 80 or below |
| Program will not assemble | Make sure the file is saved as `Project.asm` and opened in Emu8086 |
| Screen looks wrong | Run again; the program clears the screen on every menu |

