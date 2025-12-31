# riscv-tree
random tree generator, writen in raw risc-v assemby

### compile:
install clang, qemu-riscv and lld

arch linux:
```bash
sudo pacman -S clang qemu-user qemu-system-riscv lld
```
debia / ubuntu / mint:
```bash
sudo apt update
sudo apt install clang qemu-user qemu-system-misc lld
```
fedora:
```bash
sudo dnf install clang qemu-user qemu-system-riscv lld
```
clone:
```
git clone https://github.com/Spark703/riscv-tree.git
cd riscv-tree
```

create .elf file:
```bash
clang --target=riscv64 \
                                                         -march=rv64gc \
                                                         -mabi=lp64d \
                                                         -nostdlib \
                                                         -fuse-ld=lld \
                                                         -Wl,-Ttext=0x80000000 \
                                                         tree.S \
                                                         -o tree.elf
```

### using:
run using qemu:
```bash
qemu-riscv64 ./tree.elf "example text"
```
output:
```txt
example text:

      _/\_      
      |/\|      
       /O       
      //\\      
     O//\\\     
    //O/O\\\    
      //\\      
     ///\O\     
    ////\\\\    
   O////\\\\\   
  //O/O/\\\\\\  
    O///\O\\    
   /////O\\\\   
     ///\\\     
    /O/O\\\\    
      //\\      
     O//O\\     
    ////\O\\    
   /////\O\\\   
  O/////OO\\\O  
 ////O//O\\\\\\ 
//OO//O/\\\\\\\\
      |||| 
```
