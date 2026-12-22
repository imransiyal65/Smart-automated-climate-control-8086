# Smart Climate Control System (8086 Assembly)

A console-based climate controller written in **16-bit x86 assembly (Emu8086)**.
The keyboard simulates a temperature sensor, and the program decides whether the
**fan** and **heater** should be ON or OFF. It also has a manual mode, overheat
protection and sensor-fault detection.

> Course project: Computer Organization and Assembly Language (COAL)
> Shifa Tameer-e-Millat University

## Features

- Automatic mode: fan and heater are controlled from the temperature
- Manual mode: user turns the fan or heater ON/OFF
- Heater hysteresis (turns ON below 20, OFF above 25, holds its state in between)
- Overheat protection (heater OFF, fan ON)
- Sensor fault detection (reading above 80 or a non-digit key)
- Status display for fan and heater after every action

## Temperature rules (Auto mode)

| Temperature (C) | Result |
|---|---|
| Below 20 | Heater ON, fan OFF |
| 20 to 25 | Heater keeps its previous state, fan OFF |
| 26 to 34 | Heater OFF, fan OFF |
| 35 to 49 | Fan ON, heater OFF |
| 50 to 80 | **Overheat**: fan ON, heater OFF |
| Above 80 or invalid key | **Sensor fault**: fan OFF, heater OFF |

Manual mode applies the same fault/overheat checks first, then accepts
`F` (fan ON), `H` (heater ON) or `O` (all OFF).

## Modules

| # | Module | What it does |
|---|---|---|
| 1 | Temperature Sensor | Reads two digits from the keyboard (`getTemp`) |
| 2 | Automatic Control | Chooses fan/heater from the temperature |
| 3 | Manual Control | User commands `F`, `H`, `O` |
| 4 | Fan Control | Fan ON/OFF logic |
| 5 | Heater Control | Heater ON/OFF logic with hysteresis |
| 6 | Safety and Overheat | Forces heater OFF and fan ON at 50 or more |
| 7 | Fault Detection | Detects invalid readings |
| 8 | Status and Display | Prints fan/heater state, menu, clears screen |

## How to run

1. Install [Emu8086](https://emu8086-microprocessor-emulator.en.softonic.com/) (or any 8086 emulator that supports `.model small`).
2. Open `Project.asm`.
3. Click **Emulate**, then **Run**.
4. Pick an option from the menu:

```
1. AUTO MODE ON
2. AUTO MODE OFF
3. MANUAL MODE ON
4. MANUAL MODE OFF
5. EXIT SYSTEM
```

Enter the temperature as **two digits** (for example `05`, `22`, `40`).

## Screenshots

| Menu | Auto: fan ON | Auto: heater ON |
|---|---|---|
| ![menu](screenshots/01-menu.png) | ![fan](screenshots/02-auto-fan.png) | ![heater](screenshots/03-auto-heater.png) |

| Overheat | Sensor fault | Manual mode |
|---|---|---|
| ![overheat](screenshots/04-overheat.png) | ![fault](screenshots/05-sensor-fault.png) | ![manual](screenshots/06-manual-mode.png) |

## Project structure

```
.
├── Project.asm            # source code
├── docs/Project_Report.pdf
├── screenshots/
├── LICENSE
└── README.md
```

## Limitations

- The sensor is simulated with keyboard input; no real hardware is connected.
- Auto mode takes one reading per menu selection (no continuous loop).
- Only two-digit temperatures (00 to 99) are accepted.
- In manual mode, fan and heater are never ON at the same time.

## Future work

- Continuous automatic loop with a simulated changing temperature
- Prediction of temperature trend to act early
- Real sensor/actuator interface using ports or a microcontroller

## Author

**[Your Name]** - [Roll No.]
Shifa Tameer-e-Millat University
Course teacher: [Teacher Name]

## License

MIT - see [LICENSE](LICENSE).
