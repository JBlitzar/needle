# needle

![](blend/render1.png)


[Online viewer](https://designer.ziroeda.com/gh/JBlitzar/needle?rw=0) | [iBOM](https://htmlpreview.github.io/?https://github.com/JBlitzar/needle/blob/main/PCB/needle/bom/ibom.html)

A CH572 openhaystack beacon!

Some features:
 - 3mm thick
 - Costs $4/pc in bulk. (2.07 components + 0.4 pcb + 1.67 battery)
 - years of battery life
 - openhaystack compatible
 - supports key cycling
 - `mfg_data[4]` byte patch available [(Mayberry et al., 2021)](https://samteplov.com/uploads/who-tracks-the-trackers/trackers.pdf)

 I have experimented with openhaystack [before](https://github.com/JBlitzar/hairtag). I think of needle as the successor to those experiments. The main problems were that of form factor. A xiao nrf52840 stacked on top of a lipo with a 2mm thick 3d printed shell is bulky, and the xiao is expensive ($10). needle addresses both of these. Price explains itself. I realized that height is often more important than footprint. A thin form factor fits in a pocket, wallet, computer, phone, or even shoe much easier. The ch572 is a $0.4 chip (which is an order of magnitude cheaper than the nrf52840) that still supports ua deep sleep and ble advertising. [ydlbattery](http://ydlbattery.com/), a LiPo OEM, has a variety of form factors available, including incredibly thin and small batteries that still have decent capacity. Finally, I used a [USB PCB edge connector](https://github.com/vasya-zh/PCB-Edge-USB-connector-KiCad-library) to avoid a bulky mechanical assembly and save on height. A 0.6mm thick pcb is both thinner, compatible with the edge connector, and favorable for antenna trace matching.

 The 2450AT18D0100002E is a very nice chip antenna, the BQ25170 battery charger has a minimal passive count and supports low-current charging, and the TPS7A02 LDO supports nA IQ. These choices allow me to fit the PCB footprint into a crisp 11x20mm. The LiPo is 25x32mm. Fun fact: you can eliminate another BOM line item by not using the 100nF decoupling suggested by the CH572 datasheet. [Bogatin et al](https://www.signalintegrityjournal.com/articles/1589-the-myth-of-three-capacitor-values) explain why. 

 so I guess I made this because I thought it'd be cool lol. Also it seems like there's no prior art making ch572 OHS beacons specifically (everyone uses the more common chips like esp32 or nrf)

## Schematic and PCB


[Online viewer](https://designer.ziroeda.com/gh/JBlitzar/needle?rw=0)

Fabrication outputs in [PCB/needle/production](PCB/needle/production)

### Schematic

![Schematic](docs/schematic.png)

### PCB

| F.cu | B.cu |
| --- | --- |
| ![](docs/pcb_front.png) | ![](docs/pcb_back.png) |

### 3D renders

| Front | Back |
| --- | --- |
| ![](docs/3d_front.png) | ![](docs/3d_back.png) |


## Reproducibility

Make sure to order 0.6mm thick and ENIG.

Wire LiPo BAT+ to the BAT+ pad on the back and LiPo BAT- to the BAT- pad on the back.

Fabrication outputs in [PCB/needle/production](PCB/needle/production)

See [firmware/README.md](firmware/README.md) for flashing instructions. In short:


```bash
git clone --recurse-submodules https://github.com/JBlitzar/needle.git
cd needle
brew install riscv64-elf-gcc libusb
brew trust riscv-software-src/riscv
brew tap riscv-software-src/riscv
brew install riscv-tools
cd firmware/needle
make build
# Hold the BOOT jumper (JP2) shorted.
# Plug in USB (or press RST (JP1) jumper while holding BOOT).
make flash
# release BOOT
# after initial bootstrap, you can flash with `make autoflash`
```

## BOM

|Value             |URL                                                                           |Quantity|Price (USD)|Notes                                                             |
|------------------|------------------------------------------------------------------------------|--------|-----------|------------------------------------------------------------------|
|PCB               |                                                                              |5       |18.9       |ENIG, 0.6mm. 5x MOQ. $0.40/pc amortized                           |
|LCSC parts        |                                                                              |1       |6.46       |See iBOM. $2.38/pc amortized                                      |
|JLC shipping to HK|                                                                              |1       |5          |https://www.lcsc.com/help-center/notice/combine-lcsc-jlcpcb-orders|
|LCSC shipping     |                                                                              |1       |11         |$8 shipping + $3 handling fee                                     |
|Batteries         |https://ydlbattery.com/products/3-7v-140mah-242530-lithium-polymer-ion-battery|4       |9.08       |MOQ 4                                                             |
|Battery shipping  |                                                                              |1       |5.24       |                                                                  |



---

<img src="https://upload.wikimedia.org/wikipedia/commons/6/68/Claude_Monet_-_Stacks_of_Wheat_%28End_of_Summer%29_-_1985.1103_-_Art_Institute_of_Chicago.jpg" style="width: 600px">


[Claude Monet](https://commons.wikimedia.org/wiki/File%3AClaude%5FMonet%5F-%5FStacks%5Fof%5FWheat%5F%28End%5Fof%5FSummer%29%5F-%5F1985.1103%5F-%5FArt%5FInstitute%5Fof%5FChicago.jpg), Public domain, via Wikimedia Commons


## Credit

[`ch32fun` submodule](https://github.com/cnlohr/ch32fun/) has it's [license included](https://github.com/cnlohr/ch32fun/blob/master/LICENSE)

Reference designs from datasheets in [`docs/datasheets`](docs/datasheets)

USB edge connector from here: https://github.com/vasya-zh/PCB-Edge-USB-connector-KiCad-library

Some schematic components from `c57` \([license](https://raw.githubusercontent.com/cyao1234/c57/refs/heads/main/LICENSE)\)
