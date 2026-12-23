# Testing and Verification of Channel Codes using Verilog

My BTech final year group project at Vidya Academy of Science and Technology, Thrissur (University of Calicut), 2017 to 2018.

**Team:** Amrutha P. V., Archana Surendran, Henna David, Jaison Joju Chirayath and Vijeesh Kakkadan.

## What it is about

When data travels over a channel, noise can change some of the bits. Channel codes add extra bits so the receiver can find and fix errors. In this project we studied two linear block codes:

- **Hamming code**, which can correct any single bit error or detect up to two bit errors.
- **Reed Solomon code**, where the encoder makes parity symbols with a generator polynomial and the decoder finds and fixes errors using the Berlekamp Massey, Chien and Forney methods.

We wrote the encoders and decoders in Verilog and VHDL, simulated them and tested them on an FPGA board (Xilinx Spartan 6).

## Files

- `BTech_Channel_Codes_Verilog_Interim_Report_2017.pdf` is the interim project report (November 2017).

## Publication

The Hamming code part of this work was presented at the National Conference on Advanced Innovations in VLSI, Embedded Systems, Signal Processing and Communications (2018) and published in the International Journal of Engineering Sciences and Research Technology. [DOI 10.5281/zenodo.1227181](https://doi.org/10.5281/zenodo.1227181)

## Author

Vijeesh Kakkadan. [Portfolio](https://vijeesh-kakkadan.github.io) | [LinkedIn](https://www.linkedin.com/in/vijeeshkakkadan)
