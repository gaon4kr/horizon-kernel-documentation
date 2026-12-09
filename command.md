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

### configure the kernel ###
GUI = "make O=out ARCH=arm64 menuconfig"
CLI = Use nano or any text editor file

### More Info ###
CPU is C62, but the changes didn't work, change C62LY too to see if it works.

### Compile AK3 ###
zip -r9 Kernel.zip * -x .git README.md *placeholder

### Changes made ###
git diff --> what changed


git status --> which changed
