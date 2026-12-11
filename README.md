# Sistem Digital cu Memorie RAM 256x8, FSM și Afișaj 7-Segmente (SystemVerilog / FPGA)

Arhitectură digitală ierarhică proiectată și verificată în SystemVerilog pentru platforme FPGA, care combină stocarea datelor într-o memorie RAM 256x8 cu logica de control bazată pe două automate cu stări finite (FSM) și afișarea valorilor pe 7 segmente.

## Ierarhia Modulelor

- top.sv — Modulul principal care interconectează memoria RAM, automatele de control, divizorul de frecvență și etajul de afișare.
- ram_256x8.sv — Bloc de memorie RAM cu 256 de locații a câte 8 biți pentru stocarea și citirea datelor.
- fsm.sv — Automatul principal cu stări finite care coordonează operațiile de citire/scriere și fluxul de date.
- fsm1.sv — Automat secundar cu stări finite pentru sincronizarea și controlul etapelor intermediare.
- freq_div.sv — Divizor de frecvență care generează semnalele de tact necesare logicii secvențiale și afișajului.
- digit_extractor.sv — Modul combinațional/secvențial care separă valoarea binară în cifre individuale pentru afișare.
- transcodor_7seg.sv — Transcodor din binar/BCD în codul de segmente pentru afișajul cu 7 segmente.
- testbench.sv — Modul de simulare pentru verificarea scrierii și citirii din RAM, a tranzițiilor FSM și a semnalelor de ieșire.

## Tehnologii Utilizate

- Limbaj HDL: SystemVerilog (Design RTL și Verificare)
- Mediu de dezvoltare și simulare: Xilinx Vivado (XSim)
