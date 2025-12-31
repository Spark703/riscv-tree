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

create .elf file:
```bash
sudo dnf install clang qemu-user qemu-system-riscv lld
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
