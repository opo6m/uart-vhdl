import cocotb
from cocotb.clock import Clock
from cocotb.triggers import FallingEdge, RisingEdge

CLKS_PER_TICK = 4  # must match the generic's default in baud_tick.vhd


async def reset(dut):
    """Start a 100 MHz clock and hold reset high for 2 cycles."""
    Clock(dut.clk, 10, unit="ns").start()
    dut.rst.value = 1
    for _ in range(2):
        await FallingEdge(dut.clk)
    dut.rst.value = 0


@cocotb.test()
async def tick_stays_low_in_reset(dut):
    """While rst is high, tick must never pulse."""
    Clock(dut.clk, 10, unit="ns").start()
    dut.rst.value = 1
    # Let two clock edges pass first: until the process has run once, tick is
    # 'U' (uninitialized), which is neither 0 nor 1.
    for _ in range(2):
        await RisingEdge(dut.clk)
    for _ in range(10):
        await FallingEdge(dut.clk)
        assert dut.tick.value == 0, f"tick should be 0 during reset, was {dut.tick.value}"


@cocotb.test()
async def tick_period_is_correct(dut):
    """After reset, tick pulses once every CLKS_PER_TICK cycles."""
    await reset(dut)

    tick_cycles = []
    for cycle in range(40):
        await FallingEdge(dut.clk)  # sample between rising edges
        if dut.tick.value == 1:
            tick_cycles.append(cycle)

    gaps = [b - a for a, b in zip(tick_cycles, tick_cycles[1:])]
    dut._log.info("tick seen on cycles %s", tick_cycles)
    assert len(tick_cycles) >= 5, f"expected ~10 ticks, saw {len(tick_cycles)}"
    assert all(g == CLKS_PER_TICK for g in gaps), (
        f"ticks should be {CLKS_PER_TICK} cycles apart, gaps were {gaps}"
    )