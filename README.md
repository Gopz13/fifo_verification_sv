# FIFO Verification – SystemVerilog Project

This project focuses on verifying an 8-bit, 16-entry FIFO design using SystemVerilog.  
It helped me understand RTL coding, testbench development, assertions, and functional coverage — all essential skills for ASIC/SoC verification roles.

---

## 📁 Files in this project
* **fifo.sv** – RTL design of the FIFO  
* **fifo_tb.sv** – Testbench with clock, reset, push & pop stimulus  
* **assertions.sv** – SystemVerilog Assertions (SVA) for protocol checks  
* **coverage.sv** – Functional coverage model  
* **README.md** – Project documentation  

---

## ✔ What this project verifies
* FIFO push operation  
* FIFO pop operation  
* Full condition detection  
* Empty condition detection  
* Random read/write behavior  
* Illegal scenarios:
  - Push when FIFO is full  
  - Pop when FIFO is empty  
* Functional Coverage:
  - wr_en  
  - rd_en  
  - full  
  - empty  
  - Cross coverage combinations  

---

## 🛠 Tools Used
* **Synopsys VCS** for compilation and simulation  
* **Visual Studio Code** for editing  

---

## 💡 Why I built this
I am learning VLSI Design and Verification, and this project helped me gain practical experience in:

* Writing synthesizable RTL  
* Building a testbench with tasks  
* Using assertions to catch protocol violations  
* Collecting coverage to measure test completeness  
* Understanding real verification flow  

This is one of my first verification projects as part of building a strong portfolio for VLSI Verification roles.

---

## 👤 Author
Gopika N
Aspiring VLSI Verification Engineer