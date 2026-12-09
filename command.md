### Clone kernel ###
git clone --depth=1 --single-branch --branch <branch-name> <url> <folder-name> #[make sure not to add /tree/10-alps after the url]


#### Defconfig directory ###
/home/<your-user>/10-alps/arch/arm/configs

### SET PATH - IMPORTANT ###
export PATH=/home/user/clang/bin:/home/user/gcc/bin:$PATH


#Check where clang + gcc
which clang aarch64-linux-gnu-gcc #[my path is /usr/bin]


### CONFIGURE ###
make O=out ARCH=arm64 certus_defconfig #(defconfig may be different)


### BUILD ###
PATH="<path-to-clang:bin>:/usr/bin:$PATH" \
make -j"$(nproc --all)" O=out \
    ARCH=arm64 \
    CC=clang \
    CLANG_TRIPLE=aarch64-linux-gnu- \
    CROSS_COMPILE=aarch64-linux-android- \
    CROSS_COMPILE_ARM32=arm-linux-gnueabi-


### DISABLE WIREGUARD in [/net/Kconfig] by adding [#] before [source "net/wireguard/Kconfig"] ###


### Expected Output ### -- Go to [out] folder ###
make[1]: Entering directory '/home/<your-user>/10-alps/out'
  GEN     ./Makefile
#
# configuration written to .config
#
make[1]: Leaving directory '/home/<your-user>/10-alps/out'



### configure the kernel ###
GUI = "make O=out ARCH=arm64 menuconfig"
CLI = Use nano or any text editor file

## Information ##
-- CPU is C62 -- [drivers/misc/mediatek/base/power/cpufreq_v1/src/mach/mt6765/mtk_cpufreq_opp_table.h]
/* C62 */
/* for DVFS OPP table L */
#define CPU_DVFS_FREQ0_L_C62    2001000    /* KHz */
#define CPU_DVFS_FREQ1_L_C62    1961000    /* KHz */
#define CPU_DVFS_FREQ2_L_C62    1927000    /* KHz */
#define CPU_DVFS_FREQ3_L_C62    1897000    /* KHz */
#define CPU_DVFS_FREQ4_L_C62    1868000    /* KHz */
#define CPU_DVFS_FREQ5_L_C62    1838000    /* KHz */
#define CPU_DVFS_FREQ6_L_C62    1809000    /* KHz */
#define CPU_DVFS_FREQ7_L_C62    1779000    /* KHz */
#define CPU_DVFS_FREQ8_L_C62    1750000    /* KHz */
#define CPU_DVFS_FREQ9_L_C62    1617000    /* KHz */
#define CPU_DVFS_FREQ10_L_C62   1484000    /* KHz */
#define CPU_DVFS_FREQ11_L_C62   1351000    /* KHz */
#define CPU_DVFS_FREQ12_L_C62   1218000    /* KHz */
#define CPU_DVFS_FREQ13_L_C62   1085000    /* KHz */
#define CPU_DVFS_FREQ14_L_C62    979000    /* KHz */
#define CPU_DVFS_FREQ15_L_C62    900000    /* KHz */

default CCI (top) = 1048000 khz (1,048mhz)

### BUILD ####
make -j$(nproc) O=out \
ARCH=arm64 \
CC=clang \
LD=/home/user/clang/bin/ld.lld \
HOSTLD=/usr/bin/ld \
CLANG_TRIPLE=aarch64-linux-gnu- \
CROSS_COMPILE=/home/user/gcc/bin/aarch64-linux-android- \
CROSS_COMPILE_ARM32=/home/user/gcc/arm/bin/arm-linux-androideabi- \
2>&1 | tee build.log

### More Info ###
CPU is C62, but the changes didn't work, change C62LY too to see if it works.

### Compile AK3 ###
zip -r9 Kernel.zip * -x .git README.md *placeholder
