# Testing and Verification of Channel Codes using Verilog

My BTech final year group project at Vidya Academy of Science and Technology, Thrissur (University of Calicut), 2017 to 2018.

**Team:** Amrutha P. V., Archana Surendran, Henna David, Jaison Joju Chirayath and Vijeesh Kakkadan.

## What it is about

When data travels over a channel, noise can change some of the bits. Channel codes add extra bits so the receiver can find and fix errors. In this project we studied two linear block codes:

- **Hamming code**, which can correct any single bit error or detect up to two bit errors.
- **Reed Solomon code**, where the encoder makes parity symbols with a generator polynomial and the decoder finds and fixes errors using the Berlekamp Massey, Chien and Forney methods.

We wrote a (7,4) Hamming encoder in Verilog and a (7,3) Reed Solomon encoder in VHDL. Both were simulated in Xilinx ISE 14.2 with the ISim simulator. The Hamming encoder was then synthesised and run on a Spartan 6 FPGA board (XC6SLX45T), with the message bits set using the switches on the board.

## Code

- `hdl/hamming_encoder.v` is the (7,4) Hamming encoder. The parity bits are c0 = d0^d2^d3, c1 = d0^d1^d2 and c2 = d1^d2^d3, followed by the four message bits.
- `hdl/hamming_encoder_tb.v` is the test bench. It steps through all 16 possible 4 bit messages.
- `hdl/rs_encoder.vhd` is the (7,3) Reed Solomon encoder over GF(8), with primitive polynomial 1 + x + x^3 and four shift register stages. It takes three 3 bit message symbols and adds four parity symbols. It uses a GF(8) multiplier block called `multiply_enc`, which was not printed in our report, so it is not included here.

The code is taken from the appendix of our final report. In the test bench I fixed two small typing mistakes from the report (a missing wire name and a capital "End") and added `$finish` so the simulation stops.

## Reports

- `BTech_Channel_Codes_HDL_Final_Report_2018.pdf` is the final project report (March 2018), with the code in the appendix.
- `BTech_Channel_Codes_Verilog_Interim_Report_2017.pdf` is the interim project report (November 2017).

## Publication

The Hamming code part of this work was presented at the National Conference on Advanced Innovations in VLSI, Embedded Systems, Signal Processing and Communications (2018) and published in the International Journal of Engineering Sciences and Research Technology. [DOI 10.5281/zenodo.1227181](https://doi.org/10.5281/zenodo.1227181)

## Author

Vijeesh Kakkadan. [Portfolio](https://vijeesh-kakkadan.github.io) | [LinkedIn](https://www.linkedin.com/in/vijeeshkakkadan)
