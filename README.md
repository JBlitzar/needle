# needle


[Online viewer](https://designer.ziroeda.com/gh/JBlitzar/needle?rw=0) | [iBOM](https://htmlpreview.github.io/?https://github.com/JBlitzar/needle/blob/main/PCB/needle/bom/ibom.html)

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
# Hold the BOOT button (solder jumper).
# Plug in USB (or press RST while holding BOOT).
make flash
# release BOOT
# after initial bootstrap, you can flash with `make autoflash`
```



---

<img src="https://upload.wikimedia.org/wikipedia/commons/6/68/Claude_Monet_-_Stacks_of_Wheat_%28End_of_Summer%29_-_1985.1103_-_Art_Institute_of_Chicago.jpg" style="width: 600px">


[Claude Monet](https://commons.wikimedia.org/wiki/File%3AClaude%5FMonet%5F-%5FStacks%5Fof%5FWheat%5F%28End%5Fof%5FSummer%29%5F-%5F1985.1103%5F-%5FArt%5FInstitute%5Fof%5FChicago.jpg), Public domain, via Wikimedia Commons


## Credit

[`ch32fun` submodule](https://github.com/cnlohr/ch32fun/) has it's [license included](https://github.com/cnlohr/ch32fun/blob/master/LICENSE)

Reference designs from datasheets in [`docs/datasheets`](docs/datasheets)

USB edge connector from here: https://github.com/vasya-zh/PCB-Edge-USB-connector-KiCad-library

Some schematic components from `c57` \([license](https://raw.githubusercontent.com/cyao1234/c57/refs/heads/main/LICENSE)\)
