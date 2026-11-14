set pagination off
set confirm off
file kernel/kernel
target remote :26000
break sys_sigreturn
continue
python
import gdb, json
p=gdb.parse_and_eval('cpus[0].proc').dereference()
assert int(p['alarm_active'])==1
saved=p['alarm_saved']
fields=[f.name for f in saved.type.fields() if not f.name.startswith('kernel_')]
assert len(fields)==32
snapshot={f:int(saved[f]) for f in fields}
end
finish
break prepare_return
continue
python
p=gdb.parse_and_eval('cpus[0].proc').dereference()
assert int(p['alarm_active'])==0
live=p['trapframe'].dereference()
actual={f:int(live[f]) for f in fields}
assert actual==snapshot,(snapshot,actual)
with open('evidence/register-restore.json','w') as out:json.dump({'user_fields':fields,'saved':snapshot,'restored':actual,'all_31_registers_and_pc':'passed'},out,indent=2)
print('PASS: all 31 user registers and interrupted PC restored after syscall return-value write')
end
detach
quit
