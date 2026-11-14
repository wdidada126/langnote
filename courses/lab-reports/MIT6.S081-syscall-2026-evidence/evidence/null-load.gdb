set pagination off
set confirm off
set architecture riscv:rv64
file kernel/kernel
target remote :26000
break kerneltrap if $scause == 13
continue
set $p = cpus[0].proc
printf "PID=%d NAME=%s SCAUSE=%d STVAL=%ld\n", $p->pid, $p->name, $scause, $stval
print /x $sepc
x/i $sepc
backtrace
detach
quit
