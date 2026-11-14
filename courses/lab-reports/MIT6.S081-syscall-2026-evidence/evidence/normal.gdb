set pagination off
set confirm off
set architecture riscv:rv64
file kernel/kernel
target remote :26000
break syscall
continue
backtrace
set $p = cpus[0].proc
printf "PID=%d NAME=%s A7=%d SPP=%d\n", $p->pid, $p->name, $p->trapframe->a7, ($sstatus >> 8) & 1
print /x *$p
print /x $sstatus
detach
quit
