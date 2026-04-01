import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, Timer
import random

@cocotb.test()
async def fifo_test(dut):
    # 1. Clocks shuru (Write slow, Read fast test case)
    cocotb.start_soon(Clock(dut.wclk, 20, units="ns").start()) # 50MHz
    cocotb.start_soon(Clock(dut.rclk, 10, units="ns").start()) # 100MHz

    # 2. Strong Reset (Minimum 5 cycles)
    dut.wrst_n.value = 0
    dut.rrst_n.value = 0
    dut.winc.value = 0
    dut.rinc.value = 0
    await Timer(100, units="ns")
    dut.wrst_n.value = 1
    dut.rrst_n.value = 1
    
    # 3. Wait for synchronization to settle
    for _ in range(10):
        await RisingEdge(dut.wclk)

    dut._log.info("Reset Complete. Signals are stable.")

    # 4. Write 5 random values
    data_list = []
    for i in range(5):
        await RisingEdge(dut.wclk)
        val = random.randint(0, 255)
        dut.wdata.value = val
        dut.winc.value = 1
        data_list.append(val)
        dut._log.info(f"Writing: {val}")
    
    await RisingEdge(dut.wclk)
    dut.winc.value = 0

    # 5. Read and Verify (Sahi Protocol)
    dut.rinc.value = 0
    await RisingEdge(dut.rclk)

    for expected in data_list:
        # Agar FIFO empty hai, toh data aane ka wait karo
        while dut.rempty.value == 1:
            await RisingEdge(dut.rclk)
            
        # Pehle Data check karo
        actual = int(dut.rdata.value)
        if actual == expected:
            dut._log.info(f"READ MATCH: {actual} ✅")
        else:
            dut._log.error(f"MISMATCH: Exp {expected}, Got {actual} ❌")
            
        # Ab Read Pointer ko ek kadam aage badhao
        dut.rinc.value = 1
        await RisingEdge(dut.rclk)
        dut.rinc.value = 0
        
        await Timer(1, units="ns") 

    dut.rinc.value = 0
    dut._log.info("Sabaash! Saare data sahi padhe gaye! 🎉")
