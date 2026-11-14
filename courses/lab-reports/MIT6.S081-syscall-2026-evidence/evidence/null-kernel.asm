
kernel/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
_entry:
        # set up a stack for C.
        # stack0 is declared in start.c,
        # with a 4096-byte stack per CPU.
        # sp = stack0 + ((hartid + 1) * 4096)
        la sp, stack0
    80000000:	0000a117          	auipc	sp,0xa
    80000004:	29813103          	ld	sp,664(sp) # 8000a298 <_GLOBAL_OFFSET_TABLE_+0x8>
        li a0, 1024*4
    80000008:	6505                	lui	a0,0x1
        csrr a1, mhartid
    8000000a:	f14025f3          	csrr	a1,mhartid
        addi a1, a1, 1
    8000000e:	0585                	addi	a1,a1,1
        mul a0, a0, a1
    80000010:	02b50533          	mul	a0,a0,a1
        add sp, sp, a0
    80000014:	912a                	add	sp,sp,a0
        # jump to start() in start.c
        call start
    80000016:	1aa050ef          	jal	800051c0 <start>

000000008000001a <spin>:
spin:
        j spin
    8000001a:	a001                	j	8000001a <spin>

000000008000001c <kfree>:
// which normally should have been returned by a
// call to kalloc().  (The exception is when
// initializing the allocator; see kinit above.)
void
kfree(void *pa)
{
    8000001c:	1101                	addi	sp,sp,-32
    8000001e:	ec06                	sd	ra,24(sp)
    80000020:	e822                	sd	s0,16(sp)
    80000022:	e426                	sd	s1,8(sp)
    80000024:	e04a                	sd	s2,0(sp)
    80000026:	1000                	addi	s0,sp,32
  struct run *r;

  if (((uint64)pa % PGSIZE) != 0 || (char *)pa < end || (uint64)pa >= PHYSTOP)
    80000028:	03451793          	slli	a5,a0,0x34
    8000002c:	e3a9                	bnez	a5,8000006e <kfree+0x52>
    8000002e:	84aa                	mv	s1,a0
    80000030:	00025797          	auipc	a5,0x25
    80000034:	7d078793          	addi	a5,a5,2000 # 80025800 <end>
    80000038:	02f56b63          	bltu	a0,a5,8000006e <kfree+0x52>
    8000003c:	47c5                	li	a5,17
    8000003e:	07ee                	slli	a5,a5,0x1b
    80000040:	02f57763          	bgeu	a0,a5,8000006e <kfree+0x52>
  memset(pa, 1, PGSIZE);
#endif

  r = (struct run *)pa;

  acquire(&kmem.lock);
    80000044:	0000a917          	auipc	s2,0xa
    80000048:	29c90913          	addi	s2,s2,668 # 8000a2e0 <kmem>
    8000004c:	854a                	mv	a0,s2
    8000004e:	37d050ef          	jal	80005bca <acquire>
  r->next = kmem.freelist;
    80000052:	01893783          	ld	a5,24(s2)
    80000056:	e09c                	sd	a5,0(s1)
  kmem.freelist = r;
    80000058:	00993c23          	sd	s1,24(s2)
  release(&kmem.lock);
    8000005c:	854a                	mv	a0,s2
    8000005e:	3f9050ef          	jal	80005c56 <release>
}
    80000062:	60e2                	ld	ra,24(sp)
    80000064:	6442                	ld	s0,16(sp)
    80000066:	64a2                	ld	s1,8(sp)
    80000068:	6902                	ld	s2,0(sp)
    8000006a:	6105                	addi	sp,sp,32
    8000006c:	8082                	ret
    panic("kfree");
    8000006e:	00007517          	auipc	a0,0x7
    80000072:	f9250513          	addi	a0,a0,-110 # 80007000 <etext>
    80000076:	0e7050ef          	jal	8000595c <panic>

000000008000007a <freerange>:
{
    8000007a:	7179                	addi	sp,sp,-48
    8000007c:	f406                	sd	ra,40(sp)
    8000007e:	f022                	sd	s0,32(sp)
    80000080:	ec26                	sd	s1,24(sp)
    80000082:	1800                	addi	s0,sp,48
  p = (char *)PGROUNDUP((uint64)pa_start);
    80000084:	6785                	lui	a5,0x1
    80000086:	fff78713          	addi	a4,a5,-1 # fff <_entry-0x7ffff001>
    8000008a:	00e504b3          	add	s1,a0,a4
    8000008e:	777d                	lui	a4,0xfffff
    80000090:	8cf9                	and	s1,s1,a4
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE) {
    80000092:	94be                	add	s1,s1,a5
    80000094:	0295e263          	bltu	a1,s1,800000b8 <freerange+0x3e>
    80000098:	e84a                	sd	s2,16(sp)
    8000009a:	e44e                	sd	s3,8(sp)
    8000009c:	e052                	sd	s4,0(sp)
    8000009e:	892e                	mv	s2,a1
    kfree(p);
    800000a0:	7a7d                	lui	s4,0xfffff
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE) {
    800000a2:	6985                	lui	s3,0x1
    kfree(p);
    800000a4:	01448533          	add	a0,s1,s4
    800000a8:	f75ff0ef          	jal	8000001c <kfree>
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE) {
    800000ac:	94ce                	add	s1,s1,s3
    800000ae:	fe997be3          	bgeu	s2,s1,800000a4 <freerange+0x2a>
    800000b2:	6942                	ld	s2,16(sp)
    800000b4:	69a2                	ld	s3,8(sp)
    800000b6:	6a02                	ld	s4,0(sp)
}
    800000b8:	70a2                	ld	ra,40(sp)
    800000ba:	7402                	ld	s0,32(sp)
    800000bc:	64e2                	ld	s1,24(sp)
    800000be:	6145                	addi	sp,sp,48
    800000c0:	8082                	ret

00000000800000c2 <kinit>:
{
    800000c2:	1141                	addi	sp,sp,-16
    800000c4:	e406                	sd	ra,8(sp)
    800000c6:	e022                	sd	s0,0(sp)
    800000c8:	0800                	addi	s0,sp,16
  initlock(&kmem.lock, "kmem");
    800000ca:	00007597          	auipc	a1,0x7
    800000ce:	f4658593          	addi	a1,a1,-186 # 80007010 <etext+0x10>
    800000d2:	0000a517          	auipc	a0,0xa
    800000d6:	20e50513          	addi	a0,a0,526 # 8000a2e0 <kmem>
    800000da:	27b050ef          	jal	80005b54 <initlock>
  freerange(end, (void *)PHYSTOP);
    800000de:	45c5                	li	a1,17
    800000e0:	05ee                	slli	a1,a1,0x1b
    800000e2:	00025517          	auipc	a0,0x25
    800000e6:	71e50513          	addi	a0,a0,1822 # 80025800 <end>
    800000ea:	f91ff0ef          	jal	8000007a <freerange>
}
    800000ee:	60a2                	ld	ra,8(sp)
    800000f0:	6402                	ld	s0,0(sp)
    800000f2:	0141                	addi	sp,sp,16
    800000f4:	8082                	ret

00000000800000f6 <kalloc>:
// Allocate one 4096-byte page of physical memory.
// Returns a pointer that the kernel can use.
// Returns 0 if the memory cannot be allocated.
void *
kalloc(void)
{
    800000f6:	1101                	addi	sp,sp,-32
    800000f8:	ec06                	sd	ra,24(sp)
    800000fa:	e822                	sd	s0,16(sp)
    800000fc:	e426                	sd	s1,8(sp)
    800000fe:	1000                	addi	s0,sp,32
  struct run *r;

  acquire(&kmem.lock);
    80000100:	0000a497          	auipc	s1,0xa
    80000104:	1e048493          	addi	s1,s1,480 # 8000a2e0 <kmem>
    80000108:	8526                	mv	a0,s1
    8000010a:	2c1050ef          	jal	80005bca <acquire>
  r = kmem.freelist;
    8000010e:	6c84                	ld	s1,24(s1)
  if (r) {
    80000110:	c491                	beqz	s1,8000011c <kalloc+0x26>
    kmem.freelist = r->next;
    80000112:	609c                	ld	a5,0(s1)
    80000114:	0000a717          	auipc	a4,0xa
    80000118:	1ef73223          	sd	a5,484(a4) # 8000a2f8 <kmem+0x18>
  }
  release(&kmem.lock);
    8000011c:	0000a517          	auipc	a0,0xa
    80000120:	1c450513          	addi	a0,a0,452 # 8000a2e0 <kmem>
    80000124:	333050ef          	jal	80005c56 <release>
#ifndef LAB_SYSCALL
  if (r)
    memset((char *)r, 5, PGSIZE); // fill with junk
#endif
  return (void *)r;
}
    80000128:	8526                	mv	a0,s1
    8000012a:	60e2                	ld	ra,24(sp)
    8000012c:	6442                	ld	s0,16(sp)
    8000012e:	64a2                	ld	s1,8(sp)
    80000130:	6105                	addi	sp,sp,32
    80000132:	8082                	ret

0000000080000134 <memset>:
#include "types.h"

void *
memset(void *dst, int c, uint n)
{
    80000134:	1141                	addi	sp,sp,-16
    80000136:	e422                	sd	s0,8(sp)
    80000138:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
    8000013a:	ca19                	beqz	a2,80000150 <memset+0x1c>
    8000013c:	87aa                	mv	a5,a0
    8000013e:	1602                	slli	a2,a2,0x20
    80000140:	9201                	srli	a2,a2,0x20
    80000142:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
    80000146:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
    8000014a:	0785                	addi	a5,a5,1
    8000014c:	fee79de3          	bne	a5,a4,80000146 <memset+0x12>
  }
  return dst;
}
    80000150:	6422                	ld	s0,8(sp)
    80000152:	0141                	addi	sp,sp,16
    80000154:	8082                	ret

0000000080000156 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint n)
{
    80000156:	1141                	addi	sp,sp,-16
    80000158:	e422                	sd	s0,8(sp)
    8000015a:	0800                	addi	s0,sp,16
  const uchar *s1, *s2;

  s1 = v1;
  s2 = v2;
  while (n-- > 0) {
    8000015c:	ca05                	beqz	a2,8000018c <memcmp+0x36>
    8000015e:	fff6069b          	addiw	a3,a2,-1
    80000162:	1682                	slli	a3,a3,0x20
    80000164:	9281                	srli	a3,a3,0x20
    80000166:	0685                	addi	a3,a3,1
    80000168:	96aa                	add	a3,a3,a0
    if (*s1 != *s2)
    8000016a:	00054783          	lbu	a5,0(a0)
    8000016e:	0005c703          	lbu	a4,0(a1)
    80000172:	00e79863          	bne	a5,a4,80000182 <memcmp+0x2c>
      return *s1 - *s2;
    s1++, s2++;
    80000176:	0505                	addi	a0,a0,1
    80000178:	0585                	addi	a1,a1,1
  while (n-- > 0) {
    8000017a:	fed518e3          	bne	a0,a3,8000016a <memcmp+0x14>
  }

  return 0;
    8000017e:	4501                	li	a0,0
    80000180:	a019                	j	80000186 <memcmp+0x30>
      return *s1 - *s2;
    80000182:	40e7853b          	subw	a0,a5,a4
}
    80000186:	6422                	ld	s0,8(sp)
    80000188:	0141                	addi	sp,sp,16
    8000018a:	8082                	ret
  return 0;
    8000018c:	4501                	li	a0,0
    8000018e:	bfe5                	j	80000186 <memcmp+0x30>

0000000080000190 <memmove>:

void *
memmove(void *dst, const void *src, uint n)
{
    80000190:	1141                	addi	sp,sp,-16
    80000192:	e422                	sd	s0,8(sp)
    80000194:	0800                	addi	s0,sp,16
  const char *s;
  char *d;

  if (n == 0)
    80000196:	c205                	beqz	a2,800001b6 <memmove+0x26>
    return dst;

  s = src;
  d = dst;
  if (s < d && s + n > d) {
    80000198:	02a5e263          	bltu	a1,a0,800001bc <memmove+0x2c>
    s += n;
    d += n;
    while (n-- > 0)
      *--d = *--s;
  } else
    while (n-- > 0)
    8000019c:	1602                	slli	a2,a2,0x20
    8000019e:	9201                	srli	a2,a2,0x20
    800001a0:	00c587b3          	add	a5,a1,a2
{
    800001a4:	872a                	mv	a4,a0
      *d++ = *s++;
    800001a6:	0585                	addi	a1,a1,1
    800001a8:	0705                	addi	a4,a4,1
    800001aa:	fff5c683          	lbu	a3,-1(a1)
    800001ae:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
    800001b2:	feb79ae3          	bne	a5,a1,800001a6 <memmove+0x16>

  return dst;
}
    800001b6:	6422                	ld	s0,8(sp)
    800001b8:	0141                	addi	sp,sp,16
    800001ba:	8082                	ret
  if (s < d && s + n > d) {
    800001bc:	02061693          	slli	a3,a2,0x20
    800001c0:	9281                	srli	a3,a3,0x20
    800001c2:	00d58733          	add	a4,a1,a3
    800001c6:	fce57be3          	bgeu	a0,a4,8000019c <memmove+0xc>
    d += n;
    800001ca:	96aa                	add	a3,a3,a0
    while (n-- > 0)
    800001cc:	fff6079b          	addiw	a5,a2,-1
    800001d0:	1782                	slli	a5,a5,0x20
    800001d2:	9381                	srli	a5,a5,0x20
    800001d4:	fff7c793          	not	a5,a5
    800001d8:	97ba                	add	a5,a5,a4
      *--d = *--s;
    800001da:	177d                	addi	a4,a4,-1
    800001dc:	16fd                	addi	a3,a3,-1
    800001de:	00074603          	lbu	a2,0(a4)
    800001e2:	00c68023          	sb	a2,0(a3)
    while (n-- > 0)
    800001e6:	fef71ae3          	bne	a4,a5,800001da <memmove+0x4a>
    800001ea:	b7f1                	j	800001b6 <memmove+0x26>

00000000800001ec <memcpy>:

// memcpy exists to placate GCC.  Use memmove.
void *
memcpy(void *dst, const void *src, uint n)
{
    800001ec:	1141                	addi	sp,sp,-16
    800001ee:	e406                	sd	ra,8(sp)
    800001f0:	e022                	sd	s0,0(sp)
    800001f2:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
    800001f4:	f9dff0ef          	jal	80000190 <memmove>
}
    800001f8:	60a2                	ld	ra,8(sp)
    800001fa:	6402                	ld	s0,0(sp)
    800001fc:	0141                	addi	sp,sp,16
    800001fe:	8082                	ret

0000000080000200 <strncmp>:

int
strncmp(const char *p, const char *q, uint n)
{
    80000200:	1141                	addi	sp,sp,-16
    80000202:	e422                	sd	s0,8(sp)
    80000204:	0800                	addi	s0,sp,16
  while (n > 0 && *p && *p == *q)
    80000206:	ce11                	beqz	a2,80000222 <strncmp+0x22>
    80000208:	00054783          	lbu	a5,0(a0)
    8000020c:	cf89                	beqz	a5,80000226 <strncmp+0x26>
    8000020e:	0005c703          	lbu	a4,0(a1)
    80000212:	00f71a63          	bne	a4,a5,80000226 <strncmp+0x26>
    n--, p++, q++;
    80000216:	367d                	addiw	a2,a2,-1
    80000218:	0505                	addi	a0,a0,1
    8000021a:	0585                	addi	a1,a1,1
  while (n > 0 && *p && *p == *q)
    8000021c:	f675                	bnez	a2,80000208 <strncmp+0x8>
  if (n == 0)
    return 0;
    8000021e:	4501                	li	a0,0
    80000220:	a801                	j	80000230 <strncmp+0x30>
    80000222:	4501                	li	a0,0
    80000224:	a031                	j	80000230 <strncmp+0x30>
  return (uchar)*p - (uchar)*q;
    80000226:	00054503          	lbu	a0,0(a0)
    8000022a:	0005c783          	lbu	a5,0(a1)
    8000022e:	9d1d                	subw	a0,a0,a5
}
    80000230:	6422                	ld	s0,8(sp)
    80000232:	0141                	addi	sp,sp,16
    80000234:	8082                	ret

0000000080000236 <strncpy>:

char *
strncpy(char *s, const char *t, int n)
{
    80000236:	1141                	addi	sp,sp,-16
    80000238:	e422                	sd	s0,8(sp)
    8000023a:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while (n-- > 0 && (*s++ = *t++) != 0)
    8000023c:	87aa                	mv	a5,a0
    8000023e:	86b2                	mv	a3,a2
    80000240:	367d                	addiw	a2,a2,-1
    80000242:	02d05563          	blez	a3,8000026c <strncpy+0x36>
    80000246:	0785                	addi	a5,a5,1
    80000248:	0005c703          	lbu	a4,0(a1)
    8000024c:	fee78fa3          	sb	a4,-1(a5)
    80000250:	0585                	addi	a1,a1,1
    80000252:	f775                	bnez	a4,8000023e <strncpy+0x8>
    ;
  while (n-- > 0)
    80000254:	873e                	mv	a4,a5
    80000256:	9fb5                	addw	a5,a5,a3
    80000258:	37fd                	addiw	a5,a5,-1
    8000025a:	00c05963          	blez	a2,8000026c <strncpy+0x36>
    *s++ = 0;
    8000025e:	0705                	addi	a4,a4,1
    80000260:	fe070fa3          	sb	zero,-1(a4)
  while (n-- > 0)
    80000264:	40e786bb          	subw	a3,a5,a4
    80000268:	fed04be3          	bgtz	a3,8000025e <strncpy+0x28>
  return os;
}
    8000026c:	6422                	ld	s0,8(sp)
    8000026e:	0141                	addi	sp,sp,16
    80000270:	8082                	ret

0000000080000272 <safestrcpy>:

// Like strncpy but guaranteed to NUL-terminate.
char *
safestrcpy(char *s, const char *t, int n)
{
    80000272:	1141                	addi	sp,sp,-16
    80000274:	e422                	sd	s0,8(sp)
    80000276:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  if (n <= 0)
    80000278:	02c05363          	blez	a2,8000029e <safestrcpy+0x2c>
    8000027c:	fff6069b          	addiw	a3,a2,-1
    80000280:	1682                	slli	a3,a3,0x20
    80000282:	9281                	srli	a3,a3,0x20
    80000284:	96ae                	add	a3,a3,a1
    80000286:	87aa                	mv	a5,a0
    return os;
  while (--n > 0 && (*s++ = *t++) != 0)
    80000288:	00d58963          	beq	a1,a3,8000029a <safestrcpy+0x28>
    8000028c:	0585                	addi	a1,a1,1
    8000028e:	0785                	addi	a5,a5,1
    80000290:	fff5c703          	lbu	a4,-1(a1)
    80000294:	fee78fa3          	sb	a4,-1(a5)
    80000298:	fb65                	bnez	a4,80000288 <safestrcpy+0x16>
    ;
  *s = 0;
    8000029a:	00078023          	sb	zero,0(a5)
  return os;
}
    8000029e:	6422                	ld	s0,8(sp)
    800002a0:	0141                	addi	sp,sp,16
    800002a2:	8082                	ret

00000000800002a4 <strlen>:

int
strlen(const char *s)
{
    800002a4:	1141                	addi	sp,sp,-16
    800002a6:	e422                	sd	s0,8(sp)
    800002a8:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
    800002aa:	00054783          	lbu	a5,0(a0)
    800002ae:	cf91                	beqz	a5,800002ca <strlen+0x26>
    800002b0:	0505                	addi	a0,a0,1
    800002b2:	87aa                	mv	a5,a0
    800002b4:	86be                	mv	a3,a5
    800002b6:	0785                	addi	a5,a5,1
    800002b8:	fff7c703          	lbu	a4,-1(a5)
    800002bc:	ff65                	bnez	a4,800002b4 <strlen+0x10>
    800002be:	40a6853b          	subw	a0,a3,a0
    800002c2:	2505                	addiw	a0,a0,1
    ;
  return n;
}
    800002c4:	6422                	ld	s0,8(sp)
    800002c6:	0141                	addi	sp,sp,16
    800002c8:	8082                	ret
  for (n = 0; s[n]; n++)
    800002ca:	4501                	li	a0,0
    800002cc:	bfe5                	j	800002c4 <strlen+0x20>

00000000800002ce <main>:
volatile static int started = 0;

// start() jumps here in supervisor mode on all CPUs.
void
main()
{
    800002ce:	1141                	addi	sp,sp,-16
    800002d0:	e406                	sd	ra,8(sp)
    800002d2:	e022                	sd	s0,0(sp)
    800002d4:	0800                	addi	s0,sp,16
  if (cpuid() == 0) {
    800002d6:	299000ef          	jal	80000d6e <cpuid>
    virtio_disk_init(); // emulated hard disk
    userinit();         // first user process

    __atomic_store_n(&started, 1, __ATOMIC_RELEASE);
  } else {
    while (__atomic_load_n(&started, __ATOMIC_ACQUIRE) == 0)
    800002da:	0000a717          	auipc	a4,0xa
    800002de:	fd670713          	addi	a4,a4,-42 # 8000a2b0 <started>
  if (cpuid() == 0) {
    800002e2:	c51d                	beqz	a0,80000310 <main+0x42>
    while (__atomic_load_n(&started, __ATOMIC_ACQUIRE) == 0)
    800002e4:	431c                	lw	a5,0(a4)
    800002e6:	0230000f          	fence	r,rw
    800002ea:	2781                	sext.w	a5,a5
    800002ec:	dfe5                	beqz	a5,800002e4 <main+0x16>
      ;

    printk("hart %d starting\n", cpuid());
    800002ee:	281000ef          	jal	80000d6e <cpuid>
    800002f2:	85aa                	mv	a1,a0
    800002f4:	00007517          	auipc	a0,0x7
    800002f8:	d4450513          	addi	a0,a0,-700 # 80007038 <etext+0x38>
    800002fc:	37a050ef          	jal	80005676 <printk>
    kvminithart();  // turn on paging
    80000300:	082000ef          	jal	80000382 <kvminithart>
    trapinithart(); // install kernel trap vector
    80000304:	622010ef          	jal	80001926 <trapinithart>
    plicinithart(); // ask PLIC for device interrupts
    80000308:	0c1040ef          	jal	80004bc8 <plicinithart>
  }

  scheduler();
    8000030c:	729000ef          	jal	80001234 <scheduler>
    consoleinit();
    80000310:	290050ef          	jal	800055a0 <consoleinit>
    printkinit();
    80000314:	684050ef          	jal	80005998 <printkinit>
    printk("\n");
    80000318:	00007517          	auipc	a0,0x7
    8000031c:	d0050513          	addi	a0,a0,-768 # 80007018 <etext+0x18>
    80000320:	356050ef          	jal	80005676 <printk>
    printk("xv6 kernel is booting\n");
    80000324:	00007517          	auipc	a0,0x7
    80000328:	cfc50513          	addi	a0,a0,-772 # 80007020 <etext+0x20>
    8000032c:	34a050ef          	jal	80005676 <printk>
    printk("\n");
    80000330:	00007517          	auipc	a0,0x7
    80000334:	ce850513          	addi	a0,a0,-792 # 80007018 <etext+0x18>
    80000338:	33e050ef          	jal	80005676 <printk>
    kinit();            // physical page allocator
    8000033c:	d87ff0ef          	jal	800000c2 <kinit>
    kvminit();          // create kernel page table
    80000340:	2cc000ef          	jal	8000060c <kvminit>
    kvminithart();      // turn on paging
    80000344:	03e000ef          	jal	80000382 <kvminithart>
    procinit();         // process table
    80000348:	177000ef          	jal	80000cbe <procinit>
    trapinit();         // trap vectors
    8000034c:	5b6010ef          	jal	80001902 <trapinit>
    trapinithart();     // install kernel trap vector
    80000350:	5d6010ef          	jal	80001926 <trapinithart>
    plicinit();         // set up interrupt controller
    80000354:	05b040ef          	jal	80004bae <plicinit>
    plicinithart();     // ask PLIC for device interrupts
    80000358:	071040ef          	jal	80004bc8 <plicinithart>
    binit();            // buffer cache
    8000035c:	56b010ef          	jal	800020c6 <binit>
    iinit();            // inode table
    80000360:	2f0020ef          	jal	80002650 <iinit>
    fileinit();         // file table
    80000364:	2e0030ef          	jal	80003644 <fileinit>
    virtio_disk_init(); // emulated hard disk
    80000368:	151040ef          	jal	80004cb8 <virtio_disk_init>
    userinit();         // first user process
    8000036c:	505000ef          	jal	80001070 <userinit>
    __atomic_store_n(&started, 1, __ATOMIC_RELEASE);
    80000370:	0000a797          	auipc	a5,0xa
    80000374:	f4078793          	addi	a5,a5,-192 # 8000a2b0 <started>
    80000378:	4705                	li	a4,1
    8000037a:	0310000f          	fence	rw,w
    8000037e:	c398                	sw	a4,0(a5)
    80000380:	b771                	j	8000030c <main+0x3e>

0000000080000382 <kvminithart>:

// Switch the current CPU's h/w page table register to
// the kernel's page table, and enable paging.
void
kvminithart()
{
    80000382:	1141                	addi	sp,sp,-16
    80000384:	e422                	sd	s0,8(sp)
    80000386:	0800                	addi	s0,sp,16
// flush the TLB.
static inline void
sfence_vma()
{
  // the zero, zero means flush all TLB entries.
  asm volatile("sfence.vma zero, zero" ::: "memory");
    80000388:	12000073          	sfence.vma
  // wait for any previous writes to the page table memory to finish.
  sfence_vma();

  w_satp(MAKE_SATP(kernel_pagetable));
    8000038c:	0000a797          	auipc	a5,0xa
    80000390:	f2c7b783          	ld	a5,-212(a5) # 8000a2b8 <kernel_pagetable>
    80000394:	83b1                	srli	a5,a5,0xc
    80000396:	577d                	li	a4,-1
    80000398:	177e                	slli	a4,a4,0x3f
    8000039a:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r"(x));
    8000039c:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma zero, zero" ::: "memory");
    800003a0:	12000073          	sfence.vma

  // flush stale entries from the TLB.
  sfence_vma();
}
    800003a4:	6422                	ld	s0,8(sp)
    800003a6:	0141                	addi	sp,sp,16
    800003a8:	8082                	ret

00000000800003aa <walk>:
//   21..29 -- 9 bits of level-1 index.
//   12..20 -- 9 bits of level-0 index.
//    0..11 -- 12 bits of byte offset within the page.
pte_t *
walk(pagetable_t pagetable, uint64 va, int alloc)
{
    800003aa:	7139                	addi	sp,sp,-64
    800003ac:	fc06                	sd	ra,56(sp)
    800003ae:	f822                	sd	s0,48(sp)
    800003b0:	f426                	sd	s1,40(sp)
    800003b2:	f04a                	sd	s2,32(sp)
    800003b4:	ec4e                	sd	s3,24(sp)
    800003b6:	e852                	sd	s4,16(sp)
    800003b8:	e456                	sd	s5,8(sp)
    800003ba:	e05a                	sd	s6,0(sp)
    800003bc:	0080                	addi	s0,sp,64
    800003be:	84aa                	mv	s1,a0
    800003c0:	89ae                	mv	s3,a1
    800003c2:	8ab2                	mv	s5,a2
  if (va >= MAXVA)
    800003c4:	57fd                	li	a5,-1
    800003c6:	83e9                	srli	a5,a5,0x1a
    800003c8:	4a79                	li	s4,30
    panic("walk");

  for (int level = 2; level > 0; level--) {
    800003ca:	4b31                	li	s6,12
  if (va >= MAXVA)
    800003cc:	02b7fc63          	bgeu	a5,a1,80000404 <walk+0x5a>
    panic("walk");
    800003d0:	00007517          	auipc	a0,0x7
    800003d4:	c8050513          	addi	a0,a0,-896 # 80007050 <etext+0x50>
    800003d8:	584050ef          	jal	8000595c <panic>
      if (PTE_LEAF(*pte)) {
        return pte;
      }
#endif
    } else {
      if (!alloc || (pagetable = (pde_t *)kalloc()) == 0)
    800003dc:	060a8263          	beqz	s5,80000440 <walk+0x96>
    800003e0:	d17ff0ef          	jal	800000f6 <kalloc>
    800003e4:	84aa                	mv	s1,a0
    800003e6:	c139                	beqz	a0,8000042c <walk+0x82>
        return 0;
      memset(pagetable, 0, PGSIZE);
    800003e8:	6605                	lui	a2,0x1
    800003ea:	4581                	li	a1,0
    800003ec:	d49ff0ef          	jal	80000134 <memset>
      *pte = PA2PTE(pagetable) | PTE_V;
    800003f0:	00c4d793          	srli	a5,s1,0xc
    800003f4:	07aa                	slli	a5,a5,0xa
    800003f6:	0017e793          	ori	a5,a5,1
    800003fa:	00f93023          	sd	a5,0(s2)
  for (int level = 2; level > 0; level--) {
    800003fe:	3a5d                	addiw	s4,s4,-9 # ffffffffffffeff7 <end+0xffffffff7ffd97f7>
    80000400:	036a0063          	beq	s4,s6,80000420 <walk+0x76>
    pte_t *pte = &pagetable[PX(level, va)];
    80000404:	0149d933          	srl	s2,s3,s4
    80000408:	1ff97913          	andi	s2,s2,511
    8000040c:	090e                	slli	s2,s2,0x3
    8000040e:	9926                	add	s2,s2,s1
    if (*pte & PTE_V) {
    80000410:	00093483          	ld	s1,0(s2)
    80000414:	0014f793          	andi	a5,s1,1
    80000418:	d3f1                	beqz	a5,800003dc <walk+0x32>
      pagetable = (pagetable_t)PTE2PA(*pte);
    8000041a:	80a9                	srli	s1,s1,0xa
    8000041c:	04b2                	slli	s1,s1,0xc
    8000041e:	b7c5                	j	800003fe <walk+0x54>
    }
  }
  return &pagetable[PX(0, va)];
    80000420:	00c9d513          	srli	a0,s3,0xc
    80000424:	1ff57513          	andi	a0,a0,511
    80000428:	050e                	slli	a0,a0,0x3
    8000042a:	9526                	add	a0,a0,s1
}
    8000042c:	70e2                	ld	ra,56(sp)
    8000042e:	7442                	ld	s0,48(sp)
    80000430:	74a2                	ld	s1,40(sp)
    80000432:	7902                	ld	s2,32(sp)
    80000434:	69e2                	ld	s3,24(sp)
    80000436:	6a42                	ld	s4,16(sp)
    80000438:	6aa2                	ld	s5,8(sp)
    8000043a:	6b02                	ld	s6,0(sp)
    8000043c:	6121                	addi	sp,sp,64
    8000043e:	8082                	ret
        return 0;
    80000440:	4501                	li	a0,0
    80000442:	b7ed                	j	8000042c <walk+0x82>

0000000080000444 <walkaddr>:
walkaddr(pagetable_t pagetable, uint64 va)
{
  pte_t *pte;
  uint64 pa;

  if (va >= MAXVA)
    80000444:	57fd                	li	a5,-1
    80000446:	83e9                	srli	a5,a5,0x1a
    80000448:	00b7f463          	bgeu	a5,a1,80000450 <walkaddr+0xc>
    return 0;
    8000044c:	4501                	li	a0,0
    return 0;
  if ((*pte & PTE_U) == 0)
    return 0;
  pa = PTE2PA(*pte);
  return pa;
}
    8000044e:	8082                	ret
{
    80000450:	1141                	addi	sp,sp,-16
    80000452:	e406                	sd	ra,8(sp)
    80000454:	e022                	sd	s0,0(sp)
    80000456:	0800                	addi	s0,sp,16
  pte = walk(pagetable, va, 0);
    80000458:	4601                	li	a2,0
    8000045a:	f51ff0ef          	jal	800003aa <walk>
  if (pte == 0)
    8000045e:	c105                	beqz	a0,8000047e <walkaddr+0x3a>
  if ((*pte & PTE_V) == 0)
    80000460:	611c                	ld	a5,0(a0)
  if ((*pte & PTE_U) == 0)
    80000462:	0117f693          	andi	a3,a5,17
    80000466:	4745                	li	a4,17
    return 0;
    80000468:	4501                	li	a0,0
  if ((*pte & PTE_U) == 0)
    8000046a:	00e68663          	beq	a3,a4,80000476 <walkaddr+0x32>
}
    8000046e:	60a2                	ld	ra,8(sp)
    80000470:	6402                	ld	s0,0(sp)
    80000472:	0141                	addi	sp,sp,16
    80000474:	8082                	ret
  pa = PTE2PA(*pte);
    80000476:	83a9                	srli	a5,a5,0xa
    80000478:	00c79513          	slli	a0,a5,0xc
  return pa;
    8000047c:	bfcd                	j	8000046e <walkaddr+0x2a>
    return 0;
    8000047e:	4501                	li	a0,0
    80000480:	b7fd                	j	8000046e <walkaddr+0x2a>

0000000080000482 <mappages>:
// Returns 0 on success, -1 if walk() couldn't
// allocate a needed page-table page.

int
mappages(pagetable_t pagetable, uint64 va, uint64 size, uint64 pa, int perm)
{
    80000482:	715d                	addi	sp,sp,-80
    80000484:	e486                	sd	ra,72(sp)
    80000486:	e0a2                	sd	s0,64(sp)
    80000488:	fc26                	sd	s1,56(sp)
    8000048a:	f84a                	sd	s2,48(sp)
    8000048c:	f44e                	sd	s3,40(sp)
    8000048e:	f052                	sd	s4,32(sp)
    80000490:	ec56                	sd	s5,24(sp)
    80000492:	e85a                	sd	s6,16(sp)
    80000494:	e45e                	sd	s7,8(sp)
    80000496:	0880                	addi	s0,sp,80
  uint64 a, last;
  pte_t *pte;

  if ((va % PGSIZE) != 0)
    80000498:	03459793          	slli	a5,a1,0x34
    8000049c:	e7a9                	bnez	a5,800004e6 <mappages+0x64>
    8000049e:	8aaa                	mv	s5,a0
    800004a0:	8b3a                	mv	s6,a4
    panic("mappages: va not aligned");

  if ((size % PGSIZE) != 0)
    800004a2:	03461793          	slli	a5,a2,0x34
    800004a6:	e7b1                	bnez	a5,800004f2 <mappages+0x70>
    panic("mappages: size not aligned");

  if (size == 0)
    800004a8:	ca39                	beqz	a2,800004fe <mappages+0x7c>
    panic("mappages: size");

  a = va;
  last = va + size - PGSIZE;
    800004aa:	77fd                	lui	a5,0xfffff
    800004ac:	963e                	add	a2,a2,a5
    800004ae:	00b609b3          	add	s3,a2,a1
  a = va;
    800004b2:	892e                	mv	s2,a1
    800004b4:	40b68a33          	sub	s4,a3,a1
    if (*pte & PTE_V)
      panic("mappages: remap");
    *pte = PA2PTE(pa) | perm | PTE_V;
    if (a == last)
      break;
    a += PGSIZE;
    800004b8:	6b85                	lui	s7,0x1
    800004ba:	014904b3          	add	s1,s2,s4
    if ((pte = walk(pagetable, a, 1)) == 0)
    800004be:	4605                	li	a2,1
    800004c0:	85ca                	mv	a1,s2
    800004c2:	8556                	mv	a0,s5
    800004c4:	ee7ff0ef          	jal	800003aa <walk>
    800004c8:	c539                	beqz	a0,80000516 <mappages+0x94>
    if (*pte & PTE_V)
    800004ca:	611c                	ld	a5,0(a0)
    800004cc:	8b85                	andi	a5,a5,1
    800004ce:	ef95                	bnez	a5,8000050a <mappages+0x88>
    *pte = PA2PTE(pa) | perm | PTE_V;
    800004d0:	80b1                	srli	s1,s1,0xc
    800004d2:	04aa                	slli	s1,s1,0xa
    800004d4:	0164e4b3          	or	s1,s1,s6
    800004d8:	0014e493          	ori	s1,s1,1
    800004dc:	e104                	sd	s1,0(a0)
    if (a == last)
    800004de:	05390863          	beq	s2,s3,8000052e <mappages+0xac>
    a += PGSIZE;
    800004e2:	995e                	add	s2,s2,s7
    if ((pte = walk(pagetable, a, 1)) == 0)
    800004e4:	bfd9                	j	800004ba <mappages+0x38>
    panic("mappages: va not aligned");
    800004e6:	00007517          	auipc	a0,0x7
    800004ea:	b7250513          	addi	a0,a0,-1166 # 80007058 <etext+0x58>
    800004ee:	46e050ef          	jal	8000595c <panic>
    panic("mappages: size not aligned");
    800004f2:	00007517          	auipc	a0,0x7
    800004f6:	b8650513          	addi	a0,a0,-1146 # 80007078 <etext+0x78>
    800004fa:	462050ef          	jal	8000595c <panic>
    panic("mappages: size");
    800004fe:	00007517          	auipc	a0,0x7
    80000502:	b9a50513          	addi	a0,a0,-1126 # 80007098 <etext+0x98>
    80000506:	456050ef          	jal	8000595c <panic>
      panic("mappages: remap");
    8000050a:	00007517          	auipc	a0,0x7
    8000050e:	b9e50513          	addi	a0,a0,-1122 # 800070a8 <etext+0xa8>
    80000512:	44a050ef          	jal	8000595c <panic>
      return -1;
    80000516:	557d                	li	a0,-1
    pa += PGSIZE;
  }
  return 0;
}
    80000518:	60a6                	ld	ra,72(sp)
    8000051a:	6406                	ld	s0,64(sp)
    8000051c:	74e2                	ld	s1,56(sp)
    8000051e:	7942                	ld	s2,48(sp)
    80000520:	79a2                	ld	s3,40(sp)
    80000522:	7a02                	ld	s4,32(sp)
    80000524:	6ae2                	ld	s5,24(sp)
    80000526:	6b42                	ld	s6,16(sp)
    80000528:	6ba2                	ld	s7,8(sp)
    8000052a:	6161                	addi	sp,sp,80
    8000052c:	8082                	ret
  return 0;
    8000052e:	4501                	li	a0,0
    80000530:	b7e5                	j	80000518 <mappages+0x96>

0000000080000532 <kvmmap>:
{
    80000532:	1141                	addi	sp,sp,-16
    80000534:	e406                	sd	ra,8(sp)
    80000536:	e022                	sd	s0,0(sp)
    80000538:	0800                	addi	s0,sp,16
    8000053a:	87b6                	mv	a5,a3
  if (mappages(kpgtbl, va, sz, pa, perm) != 0)
    8000053c:	86b2                	mv	a3,a2
    8000053e:	863e                	mv	a2,a5
    80000540:	f43ff0ef          	jal	80000482 <mappages>
    80000544:	e509                	bnez	a0,8000054e <kvmmap+0x1c>
}
    80000546:	60a2                	ld	ra,8(sp)
    80000548:	6402                	ld	s0,0(sp)
    8000054a:	0141                	addi	sp,sp,16
    8000054c:	8082                	ret
    panic("kvmmap");
    8000054e:	00007517          	auipc	a0,0x7
    80000552:	b6a50513          	addi	a0,a0,-1174 # 800070b8 <etext+0xb8>
    80000556:	406050ef          	jal	8000595c <panic>

000000008000055a <kvmmake>:
{
    8000055a:	1101                	addi	sp,sp,-32
    8000055c:	ec06                	sd	ra,24(sp)
    8000055e:	e822                	sd	s0,16(sp)
    80000560:	e426                	sd	s1,8(sp)
    80000562:	e04a                	sd	s2,0(sp)
    80000564:	1000                	addi	s0,sp,32
  kpgtbl = (pagetable_t)kalloc();
    80000566:	b91ff0ef          	jal	800000f6 <kalloc>
    8000056a:	84aa                	mv	s1,a0
  memset(kpgtbl, 0, PGSIZE);
    8000056c:	6605                	lui	a2,0x1
    8000056e:	4581                	li	a1,0
    80000570:	bc5ff0ef          	jal	80000134 <memset>
  kvmmap(kpgtbl, UART0, UART0, PGSIZE, PTE_R | PTE_W);
    80000574:	4719                	li	a4,6
    80000576:	6685                	lui	a3,0x1
    80000578:	10000637          	lui	a2,0x10000
    8000057c:	100005b7          	lui	a1,0x10000
    80000580:	8526                	mv	a0,s1
    80000582:	fb1ff0ef          	jal	80000532 <kvmmap>
  kvmmap(kpgtbl, VIRTIO0, VIRTIO0, PGSIZE, PTE_R | PTE_W);
    80000586:	4719                	li	a4,6
    80000588:	6685                	lui	a3,0x1
    8000058a:	10001637          	lui	a2,0x10001
    8000058e:	100015b7          	lui	a1,0x10001
    80000592:	8526                	mv	a0,s1
    80000594:	f9fff0ef          	jal	80000532 <kvmmap>
  kvmmap(kpgtbl, PLIC, PLIC, 0x4000000, PTE_R | PTE_W);
    80000598:	4719                	li	a4,6
    8000059a:	040006b7          	lui	a3,0x4000
    8000059e:	0c000637          	lui	a2,0xc000
    800005a2:	0c0005b7          	lui	a1,0xc000
    800005a6:	8526                	mv	a0,s1
    800005a8:	f8bff0ef          	jal	80000532 <kvmmap>
  kvmmap(kpgtbl, KERNBASE, KERNBASE, (uint64)etext - KERNBASE, PTE_R | PTE_X);
    800005ac:	00007917          	auipc	s2,0x7
    800005b0:	a5490913          	addi	s2,s2,-1452 # 80007000 <etext>
    800005b4:	4729                	li	a4,10
    800005b6:	80007697          	auipc	a3,0x80007
    800005ba:	a4a68693          	addi	a3,a3,-1462 # 7000 <_entry-0x7fff9000>
    800005be:	4605                	li	a2,1
    800005c0:	067e                	slli	a2,a2,0x1f
    800005c2:	85b2                	mv	a1,a2
    800005c4:	8526                	mv	a0,s1
    800005c6:	f6dff0ef          	jal	80000532 <kvmmap>
  kvmmap(kpgtbl, (uint64)etext, (uint64)etext, PHYSTOP - (uint64)etext,
    800005ca:	46c5                	li	a3,17
    800005cc:	06ee                	slli	a3,a3,0x1b
    800005ce:	4719                	li	a4,6
    800005d0:	412686b3          	sub	a3,a3,s2
    800005d4:	864a                	mv	a2,s2
    800005d6:	85ca                	mv	a1,s2
    800005d8:	8526                	mv	a0,s1
    800005da:	f59ff0ef          	jal	80000532 <kvmmap>
  kvmmap(kpgtbl, TRAMPOLINE, (uint64)trampoline, PGSIZE, PTE_R | PTE_X);
    800005de:	4729                	li	a4,10
    800005e0:	6685                	lui	a3,0x1
    800005e2:	00006617          	auipc	a2,0x6
    800005e6:	a1e60613          	addi	a2,a2,-1506 # 80006000 <_trampoline>
    800005ea:	040005b7          	lui	a1,0x4000
    800005ee:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    800005f0:	05b2                	slli	a1,a1,0xc
    800005f2:	8526                	mv	a0,s1
    800005f4:	f3fff0ef          	jal	80000532 <kvmmap>
  proc_mapstacks(kpgtbl);
    800005f8:	8526                	mv	a0,s1
    800005fa:	632000ef          	jal	80000c2c <proc_mapstacks>
}
    800005fe:	8526                	mv	a0,s1
    80000600:	60e2                	ld	ra,24(sp)
    80000602:	6442                	ld	s0,16(sp)
    80000604:	64a2                	ld	s1,8(sp)
    80000606:	6902                	ld	s2,0(sp)
    80000608:	6105                	addi	sp,sp,32
    8000060a:	8082                	ret

000000008000060c <kvminit>:
{
    8000060c:	1141                	addi	sp,sp,-16
    8000060e:	e406                	sd	ra,8(sp)
    80000610:	e022                	sd	s0,0(sp)
    80000612:	0800                	addi	s0,sp,16
  kernel_pagetable = kvmmake();
    80000614:	f47ff0ef          	jal	8000055a <kvmmake>
    80000618:	0000a797          	auipc	a5,0xa
    8000061c:	caa7b023          	sd	a0,-864(a5) # 8000a2b8 <kernel_pagetable>
}
    80000620:	60a2                	ld	ra,8(sp)
    80000622:	6402                	ld	s0,0(sp)
    80000624:	0141                	addi	sp,sp,16
    80000626:	8082                	ret

0000000080000628 <uvmcreate>:
// create an empty user page table.
// returns 0 if out of memory.
pagetable_t
uvmcreate()
{
    80000628:	1101                	addi	sp,sp,-32
    8000062a:	ec06                	sd	ra,24(sp)
    8000062c:	e822                	sd	s0,16(sp)
    8000062e:	e426                	sd	s1,8(sp)
    80000630:	1000                	addi	s0,sp,32
  pagetable_t pagetable;
  pagetable = (pagetable_t)kalloc();
    80000632:	ac5ff0ef          	jal	800000f6 <kalloc>
    80000636:	84aa                	mv	s1,a0
  if (pagetable == 0)
    80000638:	c509                	beqz	a0,80000642 <uvmcreate+0x1a>
    return 0;
  memset(pagetable, 0, PGSIZE);
    8000063a:	6605                	lui	a2,0x1
    8000063c:	4581                	li	a1,0
    8000063e:	af7ff0ef          	jal	80000134 <memset>
  return pagetable;
}
    80000642:	8526                	mv	a0,s1
    80000644:	60e2                	ld	ra,24(sp)
    80000646:	6442                	ld	s0,16(sp)
    80000648:	64a2                	ld	s1,8(sp)
    8000064a:	6105                	addi	sp,sp,32
    8000064c:	8082                	ret

000000008000064e <uvmunmap>:
// Remove npages of mappings starting from va. va must be
// page-aligned. It's OK if the mappings don't exist.
// Optionally free the physical memory.
void
uvmunmap(pagetable_t pagetable, uint64 va, uint64 npages, int do_free)
{
    8000064e:	715d                	addi	sp,sp,-80
    80000650:	e486                	sd	ra,72(sp)
    80000652:	e0a2                	sd	s0,64(sp)
    80000654:	0880                	addi	s0,sp,80
  uint64 a;
  pte_t *pte;
  int sz = PGSIZE;

  if ((va % PGSIZE) != 0)
    80000656:	03459793          	slli	a5,a1,0x34
    8000065a:	e39d                	bnez	a5,80000680 <uvmunmap+0x32>
    8000065c:	f84a                	sd	s2,48(sp)
    8000065e:	f44e                	sd	s3,40(sp)
    80000660:	f052                	sd	s4,32(sp)
    80000662:	ec56                	sd	s5,24(sp)
    80000664:	e85a                	sd	s6,16(sp)
    80000666:	e45e                	sd	s7,8(sp)
    80000668:	8a2a                	mv	s4,a0
    8000066a:	892e                	mv	s2,a1
    8000066c:	8b36                	mv	s6,a3
    panic("uvmunmap: not aligned");

  for (a = va; a < va + npages * PGSIZE; a += sz) {
    8000066e:	0632                	slli	a2,a2,0xc
    80000670:	00b609b3          	add	s3,a2,a1
    if ((pte = walk(pagetable, a, 0)) == 0) // leaf page table entry allocated?
      continue;
    if ((*pte & PTE_V) == 0) // has physical page been allocated?
      continue;
    sz = PGSIZE;
    if (PTE_FLAGS(*pte) == PTE_V)
    80000674:	4b85                	li	s7,1
  for (a = va; a < va + npages * PGSIZE; a += sz) {
    80000676:	6a85                	lui	s5,0x1
    80000678:	0735f463          	bgeu	a1,s3,800006e0 <uvmunmap+0x92>
    8000067c:	fc26                	sd	s1,56(sp)
    8000067e:	a80d                	j	800006b0 <uvmunmap+0x62>
    80000680:	fc26                	sd	s1,56(sp)
    80000682:	f84a                	sd	s2,48(sp)
    80000684:	f44e                	sd	s3,40(sp)
    80000686:	f052                	sd	s4,32(sp)
    80000688:	ec56                	sd	s5,24(sp)
    8000068a:	e85a                	sd	s6,16(sp)
    8000068c:	e45e                	sd	s7,8(sp)
    panic("uvmunmap: not aligned");
    8000068e:	00007517          	auipc	a0,0x7
    80000692:	a3250513          	addi	a0,a0,-1486 # 800070c0 <etext+0xc0>
    80000696:	2c6050ef          	jal	8000595c <panic>
      panic("uvmunmap: not a leaf");
    8000069a:	00007517          	auipc	a0,0x7
    8000069e:	a3e50513          	addi	a0,a0,-1474 # 800070d8 <etext+0xd8>
    800006a2:	2ba050ef          	jal	8000595c <panic>
    if (do_free) {
      uint64 pa = PTE2PA(*pte);
      kfree((void *)pa);
    }
    *pte = 0;
    800006a6:	0004b023          	sd	zero,0(s1)
  for (a = va; a < va + npages * PGSIZE; a += sz) {
    800006aa:	9956                	add	s2,s2,s5
    800006ac:	03397963          	bgeu	s2,s3,800006de <uvmunmap+0x90>
    if ((pte = walk(pagetable, a, 0)) == 0) // leaf page table entry allocated?
    800006b0:	4601                	li	a2,0
    800006b2:	85ca                	mv	a1,s2
    800006b4:	8552                	mv	a0,s4
    800006b6:	cf5ff0ef          	jal	800003aa <walk>
    800006ba:	84aa                	mv	s1,a0
    800006bc:	d57d                	beqz	a0,800006aa <uvmunmap+0x5c>
    if ((*pte & PTE_V) == 0) // has physical page been allocated?
    800006be:	611c                	ld	a5,0(a0)
    800006c0:	0017f713          	andi	a4,a5,1
    800006c4:	d37d                	beqz	a4,800006aa <uvmunmap+0x5c>
    if (PTE_FLAGS(*pte) == PTE_V)
    800006c6:	3ff7f713          	andi	a4,a5,1023
    800006ca:	fd7708e3          	beq	a4,s7,8000069a <uvmunmap+0x4c>
    if (do_free) {
    800006ce:	fc0b0ce3          	beqz	s6,800006a6 <uvmunmap+0x58>
      uint64 pa = PTE2PA(*pte);
    800006d2:	83a9                	srli	a5,a5,0xa
      kfree((void *)pa);
    800006d4:	00c79513          	slli	a0,a5,0xc
    800006d8:	945ff0ef          	jal	8000001c <kfree>
    800006dc:	b7e9                	j	800006a6 <uvmunmap+0x58>
    800006de:	74e2                	ld	s1,56(sp)
    800006e0:	7942                	ld	s2,48(sp)
    800006e2:	79a2                	ld	s3,40(sp)
    800006e4:	7a02                	ld	s4,32(sp)
    800006e6:	6ae2                	ld	s5,24(sp)
    800006e8:	6b42                	ld	s6,16(sp)
    800006ea:	6ba2                	ld	s7,8(sp)
  }
}
    800006ec:	60a6                	ld	ra,72(sp)
    800006ee:	6406                	ld	s0,64(sp)
    800006f0:	6161                	addi	sp,sp,80
    800006f2:	8082                	ret

00000000800006f4 <uvmdealloc>:
// newsz.  oldsz and newsz need not be page-aligned, nor does newsz
// need to be less than oldsz.  oldsz can be larger than the actual
// process size.  Returns the new process size.
uint64
uvmdealloc(pagetable_t pagetable, uint64 oldsz, uint64 newsz)
{
    800006f4:	1101                	addi	sp,sp,-32
    800006f6:	ec06                	sd	ra,24(sp)
    800006f8:	e822                	sd	s0,16(sp)
    800006fa:	e426                	sd	s1,8(sp)
    800006fc:	1000                	addi	s0,sp,32
  if (newsz >= oldsz)
    return oldsz;
    800006fe:	84ae                	mv	s1,a1
  if (newsz >= oldsz)
    80000700:	00b67d63          	bgeu	a2,a1,8000071a <uvmdealloc+0x26>
    80000704:	84b2                	mv	s1,a2

  if (PGROUNDUP(newsz) < PGROUNDUP(oldsz)) {
    80000706:	6785                	lui	a5,0x1
    80000708:	17fd                	addi	a5,a5,-1 # fff <_entry-0x7ffff001>
    8000070a:	00f60733          	add	a4,a2,a5
    8000070e:	76fd                	lui	a3,0xfffff
    80000710:	8f75                	and	a4,a4,a3
    80000712:	97ae                	add	a5,a5,a1
    80000714:	8ff5                	and	a5,a5,a3
    80000716:	00f76863          	bltu	a4,a5,80000726 <uvmdealloc+0x32>
    int npages = (PGROUNDUP(oldsz) - PGROUNDUP(newsz)) / PGSIZE;
    uvmunmap(pagetable, PGROUNDUP(newsz), npages, 1);
  }

  return newsz;
}
    8000071a:	8526                	mv	a0,s1
    8000071c:	60e2                	ld	ra,24(sp)
    8000071e:	6442                	ld	s0,16(sp)
    80000720:	64a2                	ld	s1,8(sp)
    80000722:	6105                	addi	sp,sp,32
    80000724:	8082                	ret
    int npages = (PGROUNDUP(oldsz) - PGROUNDUP(newsz)) / PGSIZE;
    80000726:	8f99                	sub	a5,a5,a4
    80000728:	83b1                	srli	a5,a5,0xc
    uvmunmap(pagetable, PGROUNDUP(newsz), npages, 1);
    8000072a:	4685                	li	a3,1
    8000072c:	0007861b          	sext.w	a2,a5
    80000730:	85ba                	mv	a1,a4
    80000732:	f1dff0ef          	jal	8000064e <uvmunmap>
    80000736:	b7d5                	j	8000071a <uvmdealloc+0x26>

0000000080000738 <uvmalloc>:
  if (newsz < oldsz)
    80000738:	08b66b63          	bltu	a2,a1,800007ce <uvmalloc+0x96>
{
    8000073c:	7139                	addi	sp,sp,-64
    8000073e:	fc06                	sd	ra,56(sp)
    80000740:	f822                	sd	s0,48(sp)
    80000742:	ec4e                	sd	s3,24(sp)
    80000744:	e852                	sd	s4,16(sp)
    80000746:	e456                	sd	s5,8(sp)
    80000748:	0080                	addi	s0,sp,64
    8000074a:	8aaa                	mv	s5,a0
    8000074c:	8a32                	mv	s4,a2
  oldsz = PGROUNDUP(oldsz);
    8000074e:	6785                	lui	a5,0x1
    80000750:	17fd                	addi	a5,a5,-1 # fff <_entry-0x7ffff001>
    80000752:	95be                	add	a1,a1,a5
    80000754:	77fd                	lui	a5,0xfffff
    80000756:	00f5f9b3          	and	s3,a1,a5
  for (a = oldsz; a < newsz; a += sz) {
    8000075a:	06c9fc63          	bgeu	s3,a2,800007d2 <uvmalloc+0x9a>
    8000075e:	f426                	sd	s1,40(sp)
    80000760:	f04a                	sd	s2,32(sp)
    80000762:	e05a                	sd	s6,0(sp)
    80000764:	894e                	mv	s2,s3
    if (mappages(pagetable, a, sz, (uint64)mem, PTE_R | PTE_U | xperm) != 0) {
    80000766:	0126eb13          	ori	s6,a3,18
    mem = kalloc();
    8000076a:	98dff0ef          	jal	800000f6 <kalloc>
    8000076e:	84aa                	mv	s1,a0
    if (mem == 0) {
    80000770:	c115                	beqz	a0,80000794 <uvmalloc+0x5c>
    if (mappages(pagetable, a, sz, (uint64)mem, PTE_R | PTE_U | xperm) != 0) {
    80000772:	875a                	mv	a4,s6
    80000774:	86aa                	mv	a3,a0
    80000776:	6605                	lui	a2,0x1
    80000778:	85ca                	mv	a1,s2
    8000077a:	8556                	mv	a0,s5
    8000077c:	d07ff0ef          	jal	80000482 <mappages>
    80000780:	e915                	bnez	a0,800007b4 <uvmalloc+0x7c>
  for (a = oldsz; a < newsz; a += sz) {
    80000782:	6785                	lui	a5,0x1
    80000784:	993e                	add	s2,s2,a5
    80000786:	ff4962e3          	bltu	s2,s4,8000076a <uvmalloc+0x32>
  return newsz;
    8000078a:	8552                	mv	a0,s4
    8000078c:	74a2                	ld	s1,40(sp)
    8000078e:	7902                	ld	s2,32(sp)
    80000790:	6b02                	ld	s6,0(sp)
    80000792:	a811                	j	800007a6 <uvmalloc+0x6e>
      uvmdealloc(pagetable, a, oldsz);
    80000794:	864e                	mv	a2,s3
    80000796:	85ca                	mv	a1,s2
    80000798:	8556                	mv	a0,s5
    8000079a:	f5bff0ef          	jal	800006f4 <uvmdealloc>
      return 0;
    8000079e:	4501                	li	a0,0
    800007a0:	74a2                	ld	s1,40(sp)
    800007a2:	7902                	ld	s2,32(sp)
    800007a4:	6b02                	ld	s6,0(sp)
}
    800007a6:	70e2                	ld	ra,56(sp)
    800007a8:	7442                	ld	s0,48(sp)
    800007aa:	69e2                	ld	s3,24(sp)
    800007ac:	6a42                	ld	s4,16(sp)
    800007ae:	6aa2                	ld	s5,8(sp)
    800007b0:	6121                	addi	sp,sp,64
    800007b2:	8082                	ret
      kfree(mem);
    800007b4:	8526                	mv	a0,s1
    800007b6:	867ff0ef          	jal	8000001c <kfree>
      uvmdealloc(pagetable, a, oldsz);
    800007ba:	864e                	mv	a2,s3
    800007bc:	85ca                	mv	a1,s2
    800007be:	8556                	mv	a0,s5
    800007c0:	f35ff0ef          	jal	800006f4 <uvmdealloc>
      return 0;
    800007c4:	4501                	li	a0,0
    800007c6:	74a2                	ld	s1,40(sp)
    800007c8:	7902                	ld	s2,32(sp)
    800007ca:	6b02                	ld	s6,0(sp)
    800007cc:	bfe9                	j	800007a6 <uvmalloc+0x6e>
    return oldsz;
    800007ce:	852e                	mv	a0,a1
}
    800007d0:	8082                	ret
  return newsz;
    800007d2:	8532                	mv	a0,a2
    800007d4:	bfc9                	j	800007a6 <uvmalloc+0x6e>

00000000800007d6 <freewalk>:

// Recursively free page-table pages.
// All leaf mappings must already have been removed.
void
freewalk(pagetable_t pagetable)
{
    800007d6:	7179                	addi	sp,sp,-48
    800007d8:	f406                	sd	ra,40(sp)
    800007da:	f022                	sd	s0,32(sp)
    800007dc:	ec26                	sd	s1,24(sp)
    800007de:	e84a                	sd	s2,16(sp)
    800007e0:	e44e                	sd	s3,8(sp)
    800007e2:	e052                	sd	s4,0(sp)
    800007e4:	1800                	addi	s0,sp,48
    800007e6:	8a2a                	mv	s4,a0
  // there are 2^9 = 512 PTEs in a page table.
  for (int i = 0; i < 512; i++) {
    800007e8:	84aa                	mv	s1,a0
    800007ea:	6905                	lui	s2,0x1
    800007ec:	992a                	add	s2,s2,a0
    pte_t pte = pagetable[i];
    if ((pte & PTE_V) && (pte & (PTE_R | PTE_W | PTE_X)) == 0) {
    800007ee:	4985                	li	s3,1
    800007f0:	a819                	j	80000806 <freewalk+0x30>
      // this PTE points to a lower-level page table.
      uint64 child = PTE2PA(pte);
    800007f2:	83a9                	srli	a5,a5,0xa
      freewalk((pagetable_t)child);
    800007f4:	00c79513          	slli	a0,a5,0xc
    800007f8:	fdfff0ef          	jal	800007d6 <freewalk>
      pagetable[i] = 0;
    800007fc:	0004b023          	sd	zero,0(s1)
  for (int i = 0; i < 512; i++) {
    80000800:	04a1                	addi	s1,s1,8
    80000802:	01248f63          	beq	s1,s2,80000820 <freewalk+0x4a>
    pte_t pte = pagetable[i];
    80000806:	609c                	ld	a5,0(s1)
    if ((pte & PTE_V) && (pte & (PTE_R | PTE_W | PTE_X)) == 0) {
    80000808:	00f7f713          	andi	a4,a5,15
    8000080c:	ff3703e3          	beq	a4,s3,800007f2 <freewalk+0x1c>
    } else if (pte & PTE_V) {
    80000810:	8b85                	andi	a5,a5,1
    80000812:	d7fd                	beqz	a5,80000800 <freewalk+0x2a>
      // backtrace();
      panic("freewalk: leaf");
    80000814:	00007517          	auipc	a0,0x7
    80000818:	8dc50513          	addi	a0,a0,-1828 # 800070f0 <etext+0xf0>
    8000081c:	140050ef          	jal	8000595c <panic>
    }
  }
  kfree((void *)pagetable);
    80000820:	8552                	mv	a0,s4
    80000822:	ffaff0ef          	jal	8000001c <kfree>
}
    80000826:	70a2                	ld	ra,40(sp)
    80000828:	7402                	ld	s0,32(sp)
    8000082a:	64e2                	ld	s1,24(sp)
    8000082c:	6942                	ld	s2,16(sp)
    8000082e:	69a2                	ld	s3,8(sp)
    80000830:	6a02                	ld	s4,0(sp)
    80000832:	6145                	addi	sp,sp,48
    80000834:	8082                	ret

0000000080000836 <uvmfree>:

// Free user memory pages,
// then free page-table pages.
void
uvmfree(pagetable_t pagetable, uint64 sz)
{
    80000836:	1101                	addi	sp,sp,-32
    80000838:	ec06                	sd	ra,24(sp)
    8000083a:	e822                	sd	s0,16(sp)
    8000083c:	e426                	sd	s1,8(sp)
    8000083e:	1000                	addi	s0,sp,32
    80000840:	84aa                	mv	s1,a0
  if (sz > 0)
    80000842:	e989                	bnez	a1,80000854 <uvmfree+0x1e>
    uvmunmap(pagetable, 0, PGROUNDUP(sz) / PGSIZE, 1);
  freewalk(pagetable);
    80000844:	8526                	mv	a0,s1
    80000846:	f91ff0ef          	jal	800007d6 <freewalk>
}
    8000084a:	60e2                	ld	ra,24(sp)
    8000084c:	6442                	ld	s0,16(sp)
    8000084e:	64a2                	ld	s1,8(sp)
    80000850:	6105                	addi	sp,sp,32
    80000852:	8082                	ret
    uvmunmap(pagetable, 0, PGROUNDUP(sz) / PGSIZE, 1);
    80000854:	6785                	lui	a5,0x1
    80000856:	17fd                	addi	a5,a5,-1 # fff <_entry-0x7ffff001>
    80000858:	95be                	add	a1,a1,a5
    8000085a:	4685                	li	a3,1
    8000085c:	00c5d613          	srli	a2,a1,0xc
    80000860:	4581                	li	a1,0
    80000862:	dedff0ef          	jal	8000064e <uvmunmap>
    80000866:	bff9                	j	80000844 <uvmfree+0xe>

0000000080000868 <uvmcopy>:
  uint64 pa, i;
  uint flags;
  char *mem;
  int szinc = PGSIZE;

  for (i = 0; i < sz; i += szinc) {
    80000868:	ce49                	beqz	a2,80000902 <uvmcopy+0x9a>
{
    8000086a:	715d                	addi	sp,sp,-80
    8000086c:	e486                	sd	ra,72(sp)
    8000086e:	e0a2                	sd	s0,64(sp)
    80000870:	fc26                	sd	s1,56(sp)
    80000872:	f84a                	sd	s2,48(sp)
    80000874:	f44e                	sd	s3,40(sp)
    80000876:	f052                	sd	s4,32(sp)
    80000878:	ec56                	sd	s5,24(sp)
    8000087a:	e85a                	sd	s6,16(sp)
    8000087c:	e45e                	sd	s7,8(sp)
    8000087e:	0880                	addi	s0,sp,80
    80000880:	8aaa                	mv	s5,a0
    80000882:	8b2e                	mv	s6,a1
    80000884:	8a32                	mv	s4,a2
  for (i = 0; i < sz; i += szinc) {
    80000886:	4481                	li	s1,0
    80000888:	a029                	j	80000892 <uvmcopy+0x2a>
    8000088a:	6785                	lui	a5,0x1
    8000088c:	94be                	add	s1,s1,a5
    8000088e:	0544fe63          	bgeu	s1,s4,800008ea <uvmcopy+0x82>
    if ((pte = walk(old, i, 0)) == 0)
    80000892:	4601                	li	a2,0
    80000894:	85a6                	mv	a1,s1
    80000896:	8556                	mv	a0,s5
    80000898:	b13ff0ef          	jal	800003aa <walk>
    8000089c:	d57d                	beqz	a0,8000088a <uvmcopy+0x22>
      continue;
    if ((*pte & PTE_V) == 0) {
    8000089e:	6118                	ld	a4,0(a0)
    800008a0:	00177793          	andi	a5,a4,1
    800008a4:	d3fd                	beqz	a5,8000088a <uvmcopy+0x22>
      continue;
    }
    szinc = PGSIZE;
    pa = PTE2PA(*pte);
    800008a6:	00a75593          	srli	a1,a4,0xa
    800008aa:	00c59b93          	slli	s7,a1,0xc
    flags = PTE_FLAGS(*pte);
    800008ae:	3ff77913          	andi	s2,a4,1023
    if ((mem = kalloc()) == 0)
    800008b2:	845ff0ef          	jal	800000f6 <kalloc>
    800008b6:	89aa                	mv	s3,a0
    800008b8:	c105                	beqz	a0,800008d8 <uvmcopy+0x70>
      goto err;
    memmove(mem, (char *)pa, PGSIZE);
    800008ba:	6605                	lui	a2,0x1
    800008bc:	85de                	mv	a1,s7
    800008be:	8d3ff0ef          	jal	80000190 <memmove>
    if (mappages(new, i, PGSIZE, (uint64)mem, flags) != 0) {
    800008c2:	874a                	mv	a4,s2
    800008c4:	86ce                	mv	a3,s3
    800008c6:	6605                	lui	a2,0x1
    800008c8:	85a6                	mv	a1,s1
    800008ca:	855a                	mv	a0,s6
    800008cc:	bb7ff0ef          	jal	80000482 <mappages>
    800008d0:	dd4d                	beqz	a0,8000088a <uvmcopy+0x22>
      kfree(mem);
    800008d2:	854e                	mv	a0,s3
    800008d4:	f48ff0ef          	jal	8000001c <kfree>
    }
  }
  return 0;

err:
  uvmunmap(new, 0, i / PGSIZE, 1);
    800008d8:	4685                	li	a3,1
    800008da:	00c4d613          	srli	a2,s1,0xc
    800008de:	4581                	li	a1,0
    800008e0:	855a                	mv	a0,s6
    800008e2:	d6dff0ef          	jal	8000064e <uvmunmap>
  return -1;
    800008e6:	557d                	li	a0,-1
    800008e8:	a011                	j	800008ec <uvmcopy+0x84>
  return 0;
    800008ea:	4501                	li	a0,0
}
    800008ec:	60a6                	ld	ra,72(sp)
    800008ee:	6406                	ld	s0,64(sp)
    800008f0:	74e2                	ld	s1,56(sp)
    800008f2:	7942                	ld	s2,48(sp)
    800008f4:	79a2                	ld	s3,40(sp)
    800008f6:	7a02                	ld	s4,32(sp)
    800008f8:	6ae2                	ld	s5,24(sp)
    800008fa:	6b42                	ld	s6,16(sp)
    800008fc:	6ba2                	ld	s7,8(sp)
    800008fe:	6161                	addi	sp,sp,80
    80000900:	8082                	ret
  return 0;
    80000902:	4501                	li	a0,0
}
    80000904:	8082                	ret

0000000080000906 <uvmclear>:

// mark a PTE invalid for user access.
// used by exec for the user stack guard page.
void
uvmclear(pagetable_t pagetable, uint64 va)
{
    80000906:	1141                	addi	sp,sp,-16
    80000908:	e406                	sd	ra,8(sp)
    8000090a:	e022                	sd	s0,0(sp)
    8000090c:	0800                	addi	s0,sp,16
  pte_t *pte;

  pte = walk(pagetable, va, 0);
    8000090e:	4601                	li	a2,0
    80000910:	a9bff0ef          	jal	800003aa <walk>
  if (pte == 0)
    80000914:	c901                	beqz	a0,80000924 <uvmclear+0x1e>
    panic("uvmclear");
  *pte &= ~PTE_U;
    80000916:	611c                	ld	a5,0(a0)
    80000918:	9bbd                	andi	a5,a5,-17
    8000091a:	e11c                	sd	a5,0(a0)
}
    8000091c:	60a2                	ld	ra,8(sp)
    8000091e:	6402                	ld	s0,0(sp)
    80000920:	0141                	addi	sp,sp,16
    80000922:	8082                	ret
    panic("uvmclear");
    80000924:	00006517          	auipc	a0,0x6
    80000928:	7dc50513          	addi	a0,a0,2012 # 80007100 <etext+0x100>
    8000092c:	030050ef          	jal	8000595c <panic>

0000000080000930 <ismapped>:
  return mem;
}

int
ismapped(pagetable_t pagetable, uint64 va)
{
    80000930:	1141                	addi	sp,sp,-16
    80000932:	e406                	sd	ra,8(sp)
    80000934:	e022                	sd	s0,0(sp)
    80000936:	0800                	addi	s0,sp,16
  pte_t *pte = walk(pagetable, va, 0);
    80000938:	4601                	li	a2,0
    8000093a:	a71ff0ef          	jal	800003aa <walk>
  if (pte == 0) {
    8000093e:	c519                	beqz	a0,8000094c <ismapped+0x1c>
    return 0;
  }
  if (*pte & PTE_V) {
    80000940:	6108                	ld	a0,0(a0)
    80000942:	8905                	andi	a0,a0,1
    return 1;
  }
  return 0;
}
    80000944:	60a2                	ld	ra,8(sp)
    80000946:	6402                	ld	s0,0(sp)
    80000948:	0141                	addi	sp,sp,16
    8000094a:	8082                	ret
    return 0;
    8000094c:	4501                	li	a0,0
    8000094e:	bfdd                	j	80000944 <ismapped+0x14>

0000000080000950 <vmfault>:
{
    80000950:	7179                	addi	sp,sp,-48
    80000952:	f406                	sd	ra,40(sp)
    80000954:	f022                	sd	s0,32(sp)
    80000956:	e44e                	sd	s3,8(sp)
    80000958:	1800                	addi	s0,sp,48
    return 0;
    8000095a:	4981                	li	s3,0
  if (va >= psz)
    8000095c:	00b66863          	bltu	a2,a1,8000096c <vmfault+0x1c>
}
    80000960:	854e                	mv	a0,s3
    80000962:	70a2                	ld	ra,40(sp)
    80000964:	7402                	ld	s0,32(sp)
    80000966:	69a2                	ld	s3,8(sp)
    80000968:	6145                	addi	sp,sp,48
    8000096a:	8082                	ret
    8000096c:	ec26                	sd	s1,24(sp)
    8000096e:	e84a                	sd	s2,16(sp)
    80000970:	892a                	mv	s2,a0
  va = PGROUNDDOWN(va);
    80000972:	77fd                	lui	a5,0xfffff
    80000974:	00f674b3          	and	s1,a2,a5
  if (ismapped(pagetable, va)) {
    80000978:	85a6                	mv	a1,s1
    8000097a:	fb7ff0ef          	jal	80000930 <ismapped>
    return 0;
    8000097e:	4981                	li	s3,0
  if (ismapped(pagetable, va)) {
    80000980:	c501                	beqz	a0,80000988 <vmfault+0x38>
    80000982:	64e2                	ld	s1,24(sp)
    80000984:	6942                	ld	s2,16(sp)
    80000986:	bfe9                	j	80000960 <vmfault+0x10>
    80000988:	e052                	sd	s4,0(sp)
  mem = (uint64)kalloc();
    8000098a:	f6cff0ef          	jal	800000f6 <kalloc>
    8000098e:	8a2a                	mv	s4,a0
  if (mem == 0)
    80000990:	c915                	beqz	a0,800009c4 <vmfault+0x74>
  mem = (uint64)kalloc();
    80000992:	89aa                	mv	s3,a0
  memset((void *)mem, 0, PGSIZE);
    80000994:	6605                	lui	a2,0x1
    80000996:	4581                	li	a1,0
    80000998:	f9cff0ef          	jal	80000134 <memset>
  if (mappages(pagetable, va, PGSIZE, mem, PTE_W | PTE_U | PTE_R) != 0) {
    8000099c:	4759                	li	a4,22
    8000099e:	86d2                	mv	a3,s4
    800009a0:	6605                	lui	a2,0x1
    800009a2:	85a6                	mv	a1,s1
    800009a4:	854a                	mv	a0,s2
    800009a6:	addff0ef          	jal	80000482 <mappages>
    800009aa:	e509                	bnez	a0,800009b4 <vmfault+0x64>
    800009ac:	64e2                	ld	s1,24(sp)
    800009ae:	6942                	ld	s2,16(sp)
    800009b0:	6a02                	ld	s4,0(sp)
    800009b2:	b77d                	j	80000960 <vmfault+0x10>
    kfree((void *)mem);
    800009b4:	8552                	mv	a0,s4
    800009b6:	e66ff0ef          	jal	8000001c <kfree>
    return 0;
    800009ba:	4981                	li	s3,0
    800009bc:	64e2                	ld	s1,24(sp)
    800009be:	6942                	ld	s2,16(sp)
    800009c0:	6a02                	ld	s4,0(sp)
    800009c2:	bf79                	j	80000960 <vmfault+0x10>
    800009c4:	64e2                	ld	s1,24(sp)
    800009c6:	6942                	ld	s2,16(sp)
    800009c8:	6a02                	ld	s4,0(sp)
    800009ca:	bf59                	j	80000960 <vmfault+0x10>

00000000800009cc <copyout>:
  while (len > 0) {
    800009cc:	c74d                	beqz	a4,80000a76 <copyout+0xaa>
{
    800009ce:	7159                	addi	sp,sp,-112
    800009d0:	f486                	sd	ra,104(sp)
    800009d2:	f0a2                	sd	s0,96(sp)
    800009d4:	eca6                	sd	s1,88(sp)
    800009d6:	e0d2                	sd	s4,64(sp)
    800009d8:	fc56                	sd	s5,56(sp)
    800009da:	f85a                	sd	s6,48(sp)
    800009dc:	f45e                	sd	s7,40(sp)
    800009de:	e86a                	sd	s10,16(sp)
    800009e0:	1880                	addi	s0,sp,112
    800009e2:	8baa                	mv	s7,a0
    800009e4:	8d2e                	mv	s10,a1
    800009e6:	8ab2                	mv	s5,a2
    800009e8:	8b36                	mv	s6,a3
    800009ea:	8a3a                	mv	s4,a4
    va0 = PGROUNDDOWN(dstva);
    800009ec:	74fd                	lui	s1,0xfffff
    800009ee:	8cf1                	and	s1,s1,a2
    if (va0 >= MAXVA)
    800009f0:	57fd                	li	a5,-1
    800009f2:	83e9                	srli	a5,a5,0x1a
    800009f4:	0897e363          	bltu	a5,s1,80000a7a <copyout+0xae>
    800009f8:	e8ca                	sd	s2,80(sp)
    800009fa:	e4ce                	sd	s3,72(sp)
    800009fc:	f062                	sd	s8,32(sp)
    800009fe:	ec66                	sd	s9,24(sp)
    80000a00:	e46e                	sd	s11,8(sp)
    80000a02:	6c85                	lui	s9,0x1
    80000a04:	8c3e                	mv	s8,a5
    80000a06:	a015                	j	80000a2a <copyout+0x5e>
    memmove((void *)(pa0 + (dstva - va0)), src, n);
    80000a08:	409a8533          	sub	a0,s5,s1
    80000a0c:	0009861b          	sext.w	a2,s3
    80000a10:	85da                	mv	a1,s6
    80000a12:	954a                	add	a0,a0,s2
    80000a14:	f7cff0ef          	jal	80000190 <memmove>
    len -= n;
    80000a18:	413a0a33          	sub	s4,s4,s3
    src += n;
    80000a1c:	9b4e                	add	s6,s6,s3
  while (len > 0) {
    80000a1e:	040a0563          	beqz	s4,80000a68 <copyout+0x9c>
    if (va0 >= MAXVA)
    80000a22:	05bc6e63          	bltu	s8,s11,80000a7e <copyout+0xb2>
    80000a26:	84ee                	mv	s1,s11
    80000a28:	8aee                	mv	s5,s11
    pa0 = walkaddr(pagetable, va0);
    80000a2a:	85a6                	mv	a1,s1
    80000a2c:	855e                	mv	a0,s7
    80000a2e:	a17ff0ef          	jal	80000444 <walkaddr>
    80000a32:	892a                	mv	s2,a0
    if (pa0 == 0) {
    80000a34:	e909                	bnez	a0,80000a46 <copyout+0x7a>
      if ((pa0 = vmfault(pagetable, psz, va0, 0)) == 0) {
    80000a36:	4681                	li	a3,0
    80000a38:	8626                	mv	a2,s1
    80000a3a:	85ea                	mv	a1,s10
    80000a3c:	855e                	mv	a0,s7
    80000a3e:	f13ff0ef          	jal	80000950 <vmfault>
    80000a42:	892a                	mv	s2,a0
    80000a44:	c521                	beqz	a0,80000a8c <copyout+0xc0>
    if ((pte = walk(pagetable, va0, 0)) == 0) {
    80000a46:	4601                	li	a2,0
    80000a48:	85a6                	mv	a1,s1
    80000a4a:	855e                	mv	a0,s7
    80000a4c:	95fff0ef          	jal	800003aa <walk>
    80000a50:	c529                	beqz	a0,80000a9a <copyout+0xce>
    if ((*pte & PTE_W) == 0)
    80000a52:	611c                	ld	a5,0(a0)
    80000a54:	8b91                	andi	a5,a5,4
    80000a56:	c3b5                	beqz	a5,80000aba <copyout+0xee>
    n = PGSIZE - (dstva - va0);
    80000a58:	01948db3          	add	s11,s1,s9
    80000a5c:	415d89b3          	sub	s3,s11,s5
    if (n > len)
    80000a60:	fb3a74e3          	bgeu	s4,s3,80000a08 <copyout+0x3c>
    80000a64:	89d2                	mv	s3,s4
    80000a66:	b74d                	j	80000a08 <copyout+0x3c>
  return 0;
    80000a68:	4501                	li	a0,0
    80000a6a:	6946                	ld	s2,80(sp)
    80000a6c:	69a6                	ld	s3,72(sp)
    80000a6e:	7c02                	ld	s8,32(sp)
    80000a70:	6ce2                	ld	s9,24(sp)
    80000a72:	6da2                	ld	s11,8(sp)
    80000a74:	a80d                	j	80000aa6 <copyout+0xda>
    80000a76:	4501                	li	a0,0
}
    80000a78:	8082                	ret
      return -1;
    80000a7a:	557d                	li	a0,-1
    80000a7c:	a02d                	j	80000aa6 <copyout+0xda>
    80000a7e:	557d                	li	a0,-1
    80000a80:	6946                	ld	s2,80(sp)
    80000a82:	69a6                	ld	s3,72(sp)
    80000a84:	7c02                	ld	s8,32(sp)
    80000a86:	6ce2                	ld	s9,24(sp)
    80000a88:	6da2                	ld	s11,8(sp)
    80000a8a:	a831                	j	80000aa6 <copyout+0xda>
        return -1;
    80000a8c:	557d                	li	a0,-1
    80000a8e:	6946                	ld	s2,80(sp)
    80000a90:	69a6                	ld	s3,72(sp)
    80000a92:	7c02                	ld	s8,32(sp)
    80000a94:	6ce2                	ld	s9,24(sp)
    80000a96:	6da2                	ld	s11,8(sp)
    80000a98:	a039                	j	80000aa6 <copyout+0xda>
      return -1;
    80000a9a:	557d                	li	a0,-1
    80000a9c:	6946                	ld	s2,80(sp)
    80000a9e:	69a6                	ld	s3,72(sp)
    80000aa0:	7c02                	ld	s8,32(sp)
    80000aa2:	6ce2                	ld	s9,24(sp)
    80000aa4:	6da2                	ld	s11,8(sp)
}
    80000aa6:	70a6                	ld	ra,104(sp)
    80000aa8:	7406                	ld	s0,96(sp)
    80000aaa:	64e6                	ld	s1,88(sp)
    80000aac:	6a06                	ld	s4,64(sp)
    80000aae:	7ae2                	ld	s5,56(sp)
    80000ab0:	7b42                	ld	s6,48(sp)
    80000ab2:	7ba2                	ld	s7,40(sp)
    80000ab4:	6d42                	ld	s10,16(sp)
    80000ab6:	6165                	addi	sp,sp,112
    80000ab8:	8082                	ret
      return -1;
    80000aba:	557d                	li	a0,-1
    80000abc:	6946                	ld	s2,80(sp)
    80000abe:	69a6                	ld	s3,72(sp)
    80000ac0:	7c02                	ld	s8,32(sp)
    80000ac2:	6ce2                	ld	s9,24(sp)
    80000ac4:	6da2                	ld	s11,8(sp)
    80000ac6:	b7c5                	j	80000aa6 <copyout+0xda>

0000000080000ac8 <copyin>:
  while (len > 0) {
    80000ac8:	cb49                	beqz	a4,80000b5a <copyin+0x92>
{
    80000aca:	711d                	addi	sp,sp,-96
    80000acc:	ec86                	sd	ra,88(sp)
    80000ace:	e8a2                	sd	s0,80(sp)
    80000ad0:	e4a6                	sd	s1,72(sp)
    80000ad2:	e0ca                	sd	s2,64(sp)
    80000ad4:	fc4e                	sd	s3,56(sp)
    80000ad6:	f852                	sd	s4,48(sp)
    80000ad8:	f456                	sd	s5,40(sp)
    80000ada:	f05a                	sd	s6,32(sp)
    80000adc:	ec5e                	sd	s7,24(sp)
    80000ade:	e862                	sd	s8,16(sp)
    80000ae0:	e466                	sd	s9,8(sp)
    80000ae2:	1080                	addi	s0,sp,96
    80000ae4:	8baa                	mv	s7,a0
    80000ae6:	8cae                	mv	s9,a1
    80000ae8:	8ab2                	mv	s5,a2
    80000aea:	8936                	mv	s2,a3
    80000aec:	8a3a                	mv	s4,a4
    va0 = PGROUNDDOWN(srcva);
    80000aee:	7c7d                	lui	s8,0xfffff
    n = PGSIZE - (srcva - va0);
    80000af0:	6b05                	lui	s6,0x1
    80000af2:	a035                	j	80000b1e <copyin+0x56>
    80000af4:	412984b3          	sub	s1,s3,s2
    80000af8:	94da                	add	s1,s1,s6
    if (n > len)
    80000afa:	009a7363          	bgeu	s4,s1,80000b00 <copyin+0x38>
    80000afe:	84d2                	mv	s1,s4
    memmove(dst, (void *)(pa0 + (srcva - va0)), n);
    80000b00:	413905b3          	sub	a1,s2,s3
    80000b04:	0004861b          	sext.w	a2,s1
    80000b08:	95aa                	add	a1,a1,a0
    80000b0a:	8556                	mv	a0,s5
    80000b0c:	e84ff0ef          	jal	80000190 <memmove>
    len -= n;
    80000b10:	409a0a33          	sub	s4,s4,s1
    dst += n;
    80000b14:	9aa6                	add	s5,s5,s1
    srcva = va0 + PGSIZE;
    80000b16:	01698933          	add	s2,s3,s6
  while (len > 0) {
    80000b1a:	020a0263          	beqz	s4,80000b3e <copyin+0x76>
    va0 = PGROUNDDOWN(srcva);
    80000b1e:	018979b3          	and	s3,s2,s8
    pa0 = walkaddr(pagetable, va0);
    80000b22:	85ce                	mv	a1,s3
    80000b24:	855e                	mv	a0,s7
    80000b26:	91fff0ef          	jal	80000444 <walkaddr>
    if (pa0 == 0) {
    80000b2a:	f569                	bnez	a0,80000af4 <copyin+0x2c>
      if ((pa0 = vmfault(pagetable, psz, va0, 1)) == 0) {
    80000b2c:	4685                	li	a3,1
    80000b2e:	864e                	mv	a2,s3
    80000b30:	85e6                	mv	a1,s9
    80000b32:	855e                	mv	a0,s7
    80000b34:	e1dff0ef          	jal	80000950 <vmfault>
    80000b38:	fd55                	bnez	a0,80000af4 <copyin+0x2c>
        return -1;
    80000b3a:	557d                	li	a0,-1
    80000b3c:	a011                	j	80000b40 <copyin+0x78>
  return 0;
    80000b3e:	4501                	li	a0,0
}
    80000b40:	60e6                	ld	ra,88(sp)
    80000b42:	6446                	ld	s0,80(sp)
    80000b44:	64a6                	ld	s1,72(sp)
    80000b46:	6906                	ld	s2,64(sp)
    80000b48:	79e2                	ld	s3,56(sp)
    80000b4a:	7a42                	ld	s4,48(sp)
    80000b4c:	7aa2                	ld	s5,40(sp)
    80000b4e:	7b02                	ld	s6,32(sp)
    80000b50:	6be2                	ld	s7,24(sp)
    80000b52:	6c42                	ld	s8,16(sp)
    80000b54:	6ca2                	ld	s9,8(sp)
    80000b56:	6125                	addi	sp,sp,96
    80000b58:	8082                	ret
  return 0;
    80000b5a:	4501                	li	a0,0
}
    80000b5c:	8082                	ret

0000000080000b5e <copyinstr>:
  while (got_null == 0 && max > 0) {
    80000b5e:	c371                	beqz	a4,80000c22 <copyinstr+0xc4>
{
    80000b60:	715d                	addi	sp,sp,-80
    80000b62:	e486                	sd	ra,72(sp)
    80000b64:	e0a2                	sd	s0,64(sp)
    80000b66:	fc26                	sd	s1,56(sp)
    80000b68:	f84a                	sd	s2,48(sp)
    80000b6a:	f44e                	sd	s3,40(sp)
    80000b6c:	f052                	sd	s4,32(sp)
    80000b6e:	ec56                	sd	s5,24(sp)
    80000b70:	e85a                	sd	s6,16(sp)
    80000b72:	e45e                	sd	s7,8(sp)
    80000b74:	e062                	sd	s8,0(sp)
    80000b76:	0880                	addi	s0,sp,80
    80000b78:	8a2a                	mv	s4,a0
    80000b7a:	8b2e                	mv	s6,a1
    80000b7c:	8bb2                	mv	s7,a2
    80000b7e:	8c36                	mv	s8,a3
    80000b80:	893a                	mv	s2,a4
    va0 = PGROUNDDOWN(srcva);
    80000b82:	7afd                	lui	s5,0xfffff
    n = PGSIZE - (srcva - va0);
    80000b84:	6985                	lui	s3,0x1
    80000b86:	a0b1                	j	80000bd2 <copyinstr+0x74>
      if ((pa0 = vmfault(pagetable, psz, va0, 1)) == 0) {
    80000b88:	4685                	li	a3,1
    80000b8a:	8626                	mv	a2,s1
    80000b8c:	85da                	mv	a1,s6
    80000b8e:	8552                	mv	a0,s4
    80000b90:	dc1ff0ef          	jal	80000950 <vmfault>
    80000b94:	e531                	bnez	a0,80000be0 <copyinstr+0x82>
        return -1;
    80000b96:	557d                	li	a0,-1
    80000b98:	a039                	j	80000ba6 <copyinstr+0x48>
        *dst = '\0';
    80000b9a:	00078023          	sb	zero,0(a5) # fffffffffffff000 <end+0xffffffff7ffd9800>
    80000b9e:	4785                	li	a5,1
  if (got_null) {
    80000ba0:	37fd                	addiw	a5,a5,-1
    80000ba2:	0007851b          	sext.w	a0,a5
}
    80000ba6:	60a6                	ld	ra,72(sp)
    80000ba8:	6406                	ld	s0,64(sp)
    80000baa:	74e2                	ld	s1,56(sp)
    80000bac:	7942                	ld	s2,48(sp)
    80000bae:	79a2                	ld	s3,40(sp)
    80000bb0:	7a02                	ld	s4,32(sp)
    80000bb2:	6ae2                	ld	s5,24(sp)
    80000bb4:	6b42                	ld	s6,16(sp)
    80000bb6:	6ba2                	ld	s7,8(sp)
    80000bb8:	6c02                	ld	s8,0(sp)
    80000bba:	6161                	addi	sp,sp,80
    80000bbc:	8082                	ret
    80000bbe:	fff90713          	addi	a4,s2,-1 # fff <_entry-0x7ffff001>
    80000bc2:	972a                	add	a4,a4,a0
      --max;
    80000bc4:	40b70933          	sub	s2,a4,a1
    srcva = va0 + PGSIZE;
    80000bc8:	01348c33          	add	s8,s1,s3
  while (got_null == 0 && max > 0) {
    80000bcc:	04e58563          	beq	a1,a4,80000c16 <copyinstr+0xb8>
{
    80000bd0:	8bbe                	mv	s7,a5
    va0 = PGROUNDDOWN(srcva);
    80000bd2:	015c74b3          	and	s1,s8,s5
    pa0 = walkaddr(pagetable, va0);
    80000bd6:	85a6                	mv	a1,s1
    80000bd8:	8552                	mv	a0,s4
    80000bda:	86bff0ef          	jal	80000444 <walkaddr>
    if (pa0 == 0) {
    80000bde:	d54d                	beqz	a0,80000b88 <copyinstr+0x2a>
    n = PGSIZE - (srcva - va0);
    80000be0:	41848633          	sub	a2,s1,s8
    80000be4:	964e                	add	a2,a2,s3
    if (n > max)
    80000be6:	00c97363          	bgeu	s2,a2,80000bec <copyinstr+0x8e>
    80000bea:	864a                	mv	a2,s2
    char *p = (char *)(pa0 + (srcva - va0));
    80000bec:	409c0c33          	sub	s8,s8,s1
    80000bf0:	9c2a                	add	s8,s8,a0
    while (n > 0) {
    80000bf2:	c605                	beqz	a2,80000c1a <copyinstr+0xbc>
    80000bf4:	87de                	mv	a5,s7
    80000bf6:	855e                	mv	a0,s7
      if (*p == '\0') {
    80000bf8:	417c0733          	sub	a4,s8,s7
    while (n > 0) {
    80000bfc:	965e                	add	a2,a2,s7
    80000bfe:	85be                	mv	a1,a5
      if (*p == '\0') {
    80000c00:	00f706b3          	add	a3,a4,a5
    80000c04:	0006c683          	lbu	a3,0(a3) # fffffffffffff000 <end+0xffffffff7ffd9800>
    80000c08:	dac9                	beqz	a3,80000b9a <copyinstr+0x3c>
        *dst = *p;
    80000c0a:	00d78023          	sb	a3,0(a5)
      dst++;
    80000c0e:	0785                	addi	a5,a5,1
    while (n > 0) {
    80000c10:	fec797e3          	bne	a5,a2,80000bfe <copyinstr+0xa0>
    80000c14:	b76d                	j	80000bbe <copyinstr+0x60>
    80000c16:	4781                	li	a5,0
    80000c18:	b761                	j	80000ba0 <copyinstr+0x42>
    srcva = va0 + PGSIZE;
    80000c1a:	6c05                	lui	s8,0x1
    80000c1c:	9c26                	add	s8,s8,s1
    80000c1e:	87de                	mv	a5,s7
    80000c20:	bf45                	j	80000bd0 <copyinstr+0x72>
  int got_null = 0;
    80000c22:	4781                	li	a5,0
  if (got_null) {
    80000c24:	37fd                	addiw	a5,a5,-1
    80000c26:	0007851b          	sext.w	a0,a5
}
    80000c2a:	8082                	ret

0000000080000c2c <proc_mapstacks>:
// Allocate a page for each process's kernel stack.
// Map it high in memory, followed by an invalid
// guard page.
void
proc_mapstacks(pagetable_t kpgtbl)
{
    80000c2c:	7139                	addi	sp,sp,-64
    80000c2e:	fc06                	sd	ra,56(sp)
    80000c30:	f822                	sd	s0,48(sp)
    80000c32:	f426                	sd	s1,40(sp)
    80000c34:	f04a                	sd	s2,32(sp)
    80000c36:	ec4e                	sd	s3,24(sp)
    80000c38:	e852                	sd	s4,16(sp)
    80000c3a:	e456                	sd	s5,8(sp)
    80000c3c:	e05a                	sd	s6,0(sp)
    80000c3e:	0080                	addi	s0,sp,64
    80000c40:	8a2a                	mv	s4,a0
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    80000c42:	0000a497          	auipc	s1,0xa
    80000c46:	aee48493          	addi	s1,s1,-1298 # 8000a730 <proc>
    char *pa = kalloc();
    if (pa == 0)
      panic("kalloc");
    uint64 va = KSTACK((int)(p - proc));
    80000c4a:	8b26                	mv	s6,s1
    80000c4c:	bdef8937          	lui	s2,0xbdef8
    80000c50:	bdf90913          	addi	s2,s2,-1057 # ffffffffbdef7bdf <end+0xffffffff3ded23df>
    80000c54:	093e                	slli	s2,s2,0xf
    80000c56:	bdf90913          	addi	s2,s2,-1057
    80000c5a:	093e                	slli	s2,s2,0xf
    80000c5c:	bdf90913          	addi	s2,s2,-1057
    80000c60:	040009b7          	lui	s3,0x4000
    80000c64:	19fd                	addi	s3,s3,-1 # 3ffffff <_entry-0x7c000001>
    80000c66:	09b2                	slli	s3,s3,0xc
  for (p = proc; p < &proc[NPROC]; p++) {
    80000c68:	00011a97          	auipc	s5,0x11
    80000c6c:	6c8a8a93          	addi	s5,s5,1736 # 80012330 <tickslock>
    char *pa = kalloc();
    80000c70:	c86ff0ef          	jal	800000f6 <kalloc>
    80000c74:	862a                	mv	a2,a0
    if (pa == 0)
    80000c76:	cd15                	beqz	a0,80000cb2 <proc_mapstacks+0x86>
    uint64 va = KSTACK((int)(p - proc));
    80000c78:	416485b3          	sub	a1,s1,s6
    80000c7c:	8591                	srai	a1,a1,0x4
    80000c7e:	032585b3          	mul	a1,a1,s2
    80000c82:	2585                	addiw	a1,a1,1
    80000c84:	00d5959b          	slliw	a1,a1,0xd
    kvmmap(kpgtbl, va, (uint64)pa, PGSIZE, PTE_R | PTE_W);
    80000c88:	4719                	li	a4,6
    80000c8a:	6685                	lui	a3,0x1
    80000c8c:	40b985b3          	sub	a1,s3,a1
    80000c90:	8552                	mv	a0,s4
    80000c92:	8a1ff0ef          	jal	80000532 <kvmmap>
  for (p = proc; p < &proc[NPROC]; p++) {
    80000c96:	1f048493          	addi	s1,s1,496
    80000c9a:	fd549be3          	bne	s1,s5,80000c70 <proc_mapstacks+0x44>
  }
}
    80000c9e:	70e2                	ld	ra,56(sp)
    80000ca0:	7442                	ld	s0,48(sp)
    80000ca2:	74a2                	ld	s1,40(sp)
    80000ca4:	7902                	ld	s2,32(sp)
    80000ca6:	69e2                	ld	s3,24(sp)
    80000ca8:	6a42                	ld	s4,16(sp)
    80000caa:	6aa2                	ld	s5,8(sp)
    80000cac:	6b02                	ld	s6,0(sp)
    80000cae:	6121                	addi	sp,sp,64
    80000cb0:	8082                	ret
      panic("kalloc");
    80000cb2:	00006517          	auipc	a0,0x6
    80000cb6:	45e50513          	addi	a0,a0,1118 # 80007110 <etext+0x110>
    80000cba:	4a3040ef          	jal	8000595c <panic>

0000000080000cbe <procinit>:

// initialize the proc table.
void
procinit(void)
{
    80000cbe:	7139                	addi	sp,sp,-64
    80000cc0:	fc06                	sd	ra,56(sp)
    80000cc2:	f822                	sd	s0,48(sp)
    80000cc4:	f426                	sd	s1,40(sp)
    80000cc6:	f04a                	sd	s2,32(sp)
    80000cc8:	ec4e                	sd	s3,24(sp)
    80000cca:	e852                	sd	s4,16(sp)
    80000ccc:	e456                	sd	s5,8(sp)
    80000cce:	e05a                	sd	s6,0(sp)
    80000cd0:	0080                	addi	s0,sp,64
  struct proc *p;

  initlock(&pid_lock, "nextpid");
    80000cd2:	00006597          	auipc	a1,0x6
    80000cd6:	44658593          	addi	a1,a1,1094 # 80007118 <etext+0x118>
    80000cda:	00009517          	auipc	a0,0x9
    80000cde:	62650513          	addi	a0,a0,1574 # 8000a300 <pid_lock>
    80000ce2:	673040ef          	jal	80005b54 <initlock>
  initlock(&wait_lock, "wait_lock");
    80000ce6:	00006597          	auipc	a1,0x6
    80000cea:	43a58593          	addi	a1,a1,1082 # 80007120 <etext+0x120>
    80000cee:	00009517          	auipc	a0,0x9
    80000cf2:	62a50513          	addi	a0,a0,1578 # 8000a318 <wait_lock>
    80000cf6:	65f040ef          	jal	80005b54 <initlock>
  for (p = proc; p < &proc[NPROC]; p++) {
    80000cfa:	0000a497          	auipc	s1,0xa
    80000cfe:	a3648493          	addi	s1,s1,-1482 # 8000a730 <proc>
    initlock(&p->lock, "proc");
    80000d02:	00006b17          	auipc	s6,0x6
    80000d06:	42eb0b13          	addi	s6,s6,1070 # 80007130 <etext+0x130>
    p->state = UNUSED;
    p->kstack = KSTACK((int)(p - proc));
    80000d0a:	8aa6                	mv	s5,s1
    80000d0c:	bdef8937          	lui	s2,0xbdef8
    80000d10:	bdf90913          	addi	s2,s2,-1057 # ffffffffbdef7bdf <end+0xffffffff3ded23df>
    80000d14:	093e                	slli	s2,s2,0xf
    80000d16:	bdf90913          	addi	s2,s2,-1057
    80000d1a:	093e                	slli	s2,s2,0xf
    80000d1c:	bdf90913          	addi	s2,s2,-1057
    80000d20:	040009b7          	lui	s3,0x4000
    80000d24:	19fd                	addi	s3,s3,-1 # 3ffffff <_entry-0x7c000001>
    80000d26:	09b2                	slli	s3,s3,0xc
  for (p = proc; p < &proc[NPROC]; p++) {
    80000d28:	00011a17          	auipc	s4,0x11
    80000d2c:	608a0a13          	addi	s4,s4,1544 # 80012330 <tickslock>
    initlock(&p->lock, "proc");
    80000d30:	85da                	mv	a1,s6
    80000d32:	8526                	mv	a0,s1
    80000d34:	621040ef          	jal	80005b54 <initlock>
    p->state = UNUSED;
    80000d38:	0004ac23          	sw	zero,24(s1)
    p->kstack = KSTACK((int)(p - proc));
    80000d3c:	415487b3          	sub	a5,s1,s5
    80000d40:	8791                	srai	a5,a5,0x4
    80000d42:	032787b3          	mul	a5,a5,s2
    80000d46:	2785                	addiw	a5,a5,1
    80000d48:	00d7979b          	slliw	a5,a5,0xd
    80000d4c:	40f987b3          	sub	a5,s3,a5
    80000d50:	e0bc                	sd	a5,64(s1)
  for (p = proc; p < &proc[NPROC]; p++) {
    80000d52:	1f048493          	addi	s1,s1,496
    80000d56:	fd449de3          	bne	s1,s4,80000d30 <procinit+0x72>
  }
}
    80000d5a:	70e2                	ld	ra,56(sp)
    80000d5c:	7442                	ld	s0,48(sp)
    80000d5e:	74a2                	ld	s1,40(sp)
    80000d60:	7902                	ld	s2,32(sp)
    80000d62:	69e2                	ld	s3,24(sp)
    80000d64:	6a42                	ld	s4,16(sp)
    80000d66:	6aa2                	ld	s5,8(sp)
    80000d68:	6b02                	ld	s6,0(sp)
    80000d6a:	6121                	addi	sp,sp,64
    80000d6c:	8082                	ret

0000000080000d6e <cpuid>:
// Must be called with interrupts disabled,
// to prevent race with process being moved
// to a different CPU.
int
cpuid()
{
    80000d6e:	1141                	addi	sp,sp,-16
    80000d70:	e422                	sd	s0,8(sp)
    80000d72:	0800                	addi	s0,sp,16
  asm volatile("mv %0, tp" : "=r"(x));
    80000d74:	8512                	mv	a0,tp
  int id = r_tp();
  return id;
}
    80000d76:	2501                	sext.w	a0,a0
    80000d78:	6422                	ld	s0,8(sp)
    80000d7a:	0141                	addi	sp,sp,16
    80000d7c:	8082                	ret

0000000080000d7e <mycpu>:

// Return this CPU's cpu struct.
// Interrupts must be disabled.
struct cpu *
mycpu(void)
{
    80000d7e:	1141                	addi	sp,sp,-16
    80000d80:	e422                	sd	s0,8(sp)
    80000d82:	0800                	addi	s0,sp,16
    80000d84:	8792                	mv	a5,tp
  int id = cpuid();
  struct cpu *c = &cpus[id];
    80000d86:	2781                	sext.w	a5,a5
    80000d88:	079e                	slli	a5,a5,0x7
  return c;
}
    80000d8a:	00009517          	auipc	a0,0x9
    80000d8e:	5a650513          	addi	a0,a0,1446 # 8000a330 <cpus>
    80000d92:	953e                	add	a0,a0,a5
    80000d94:	6422                	ld	s0,8(sp)
    80000d96:	0141                	addi	sp,sp,16
    80000d98:	8082                	ret

0000000080000d9a <myproc>:

// Return the current struct proc *, or zero if none.
struct proc *
myproc(void)
{
    80000d9a:	1101                	addi	sp,sp,-32
    80000d9c:	ec06                	sd	ra,24(sp)
    80000d9e:	e822                	sd	s0,16(sp)
    80000da0:	e426                	sd	s1,8(sp)
    80000da2:	1000                	addi	s0,sp,32
  push_off();
    80000da4:	5f1040ef          	jal	80005b94 <push_off>
    80000da8:	8792                	mv	a5,tp
  struct cpu *c = mycpu();
  struct proc *p = c->proc;
    80000daa:	2781                	sext.w	a5,a5
    80000dac:	079e                	slli	a5,a5,0x7
    80000dae:	00009717          	auipc	a4,0x9
    80000db2:	55270713          	addi	a4,a4,1362 # 8000a300 <pid_lock>
    80000db6:	97ba                	add	a5,a5,a4
    80000db8:	7b84                	ld	s1,48(a5)
  pop_off();
    80000dba:	651040ef          	jal	80005c0a <pop_off>
  return p;
}
    80000dbe:	8526                	mv	a0,s1
    80000dc0:	60e2                	ld	ra,24(sp)
    80000dc2:	6442                	ld	s0,16(sp)
    80000dc4:	64a2                	ld	s1,8(sp)
    80000dc6:	6105                	addi	sp,sp,32
    80000dc8:	8082                	ret

0000000080000dca <forkret>:

// A fork child's very first scheduling by scheduler()
// will swtch to forkret.
void
forkret(void)
{
    80000dca:	7179                	addi	sp,sp,-48
    80000dcc:	f406                	sd	ra,40(sp)
    80000dce:	f022                	sd	s0,32(sp)
    80000dd0:	ec26                	sd	s1,24(sp)
    80000dd2:	1800                	addi	s0,sp,48
  extern char userret[];
  static int first = 1;
  struct proc *p = myproc();
    80000dd4:	fc7ff0ef          	jal	80000d9a <myproc>
    80000dd8:	84aa                	mv	s1,a0

  // Still holding p->lock from scheduler.
  release(&p->lock);
    80000dda:	67d040ef          	jal	80005c56 <release>

  if (__atomic_load_n(&first, __ATOMIC_ACQUIRE)) {
    80000dde:	00009797          	auipc	a5,0x9
    80000de2:	4a278793          	addi	a5,a5,1186 # 8000a280 <first.1>
    80000de6:	439c                	lw	a5,0(a5)
    80000de8:	0230000f          	fence	r,rw
    80000dec:	2781                	sext.w	a5,a5
    80000dee:	cf9d                	beqz	a5,80000e2c <forkret+0x62>
    // File system initialization must be run in the context of a
    // regular process (e.g., because it calls sleep), and thus cannot
    // be run from main().
    fsinit(ROOTDEV);
    80000df0:	4505                	li	a0,1
    80000df2:	563010ef          	jal	80002b54 <fsinit>

    // ensure other cores see first=0.
    __atomic_store_n(&first, 0, __ATOMIC_RELEASE);
    80000df6:	00009797          	auipc	a5,0x9
    80000dfa:	48a78793          	addi	a5,a5,1162 # 8000a280 <first.1>
    80000dfe:	0310000f          	fence	rw,w
    80000e02:	0007a023          	sw	zero,0(a5)

    // We can invoke kexec() now that file system is initialized.
    // Put the return value (argc) of kexec into a0.
    p->trapframe->a0 = kexec("/init", (char *[]){"/init", 0});
    80000e06:	00006517          	auipc	a0,0x6
    80000e0a:	33250513          	addi	a0,a0,818 # 80007138 <etext+0x138>
    80000e0e:	fca43823          	sd	a0,-48(s0)
    80000e12:	fc043c23          	sd	zero,-40(s0)
    80000e16:	fd040593          	addi	a1,s0,-48
    80000e1a:	743020ef          	jal	80003d5c <kexec>
    80000e1e:	6cbc                	ld	a5,88(s1)
    80000e20:	fba8                	sd	a0,112(a5)
    if (p->trapframe->a0 == -1) {
    80000e22:	6cbc                	ld	a5,88(s1)
    80000e24:	7bb8                	ld	a4,112(a5)
    80000e26:	57fd                	li	a5,-1
    80000e28:	02f70d63          	beq	a4,a5,80000e62 <forkret+0x98>
      panic("exec");
    }
  }

  // return to user space, mimicing usertrap()'s return.
  prepare_return();
    80000e2c:	313000ef          	jal	8000193e <prepare_return>
  uint64 satp = MAKE_SATP(p->pagetable);
    80000e30:	68a8                	ld	a0,80(s1)
    80000e32:	8131                	srli	a0,a0,0xc
  uint64 trampoline_userret = TRAMPOLINE + (userret - trampoline);
    80000e34:	04000737          	lui	a4,0x4000
    80000e38:	177d                	addi	a4,a4,-1 # 3ffffff <_entry-0x7c000001>
    80000e3a:	0732                	slli	a4,a4,0xc
    80000e3c:	00005797          	auipc	a5,0x5
    80000e40:	26078793          	addi	a5,a5,608 # 8000609c <userret>
    80000e44:	00005697          	auipc	a3,0x5
    80000e48:	1bc68693          	addi	a3,a3,444 # 80006000 <_trampoline>
    80000e4c:	8f95                	sub	a5,a5,a3
    80000e4e:	97ba                	add	a5,a5,a4
  ((void (*)(uint64))trampoline_userret)(satp);
    80000e50:	577d                	li	a4,-1
    80000e52:	177e                	slli	a4,a4,0x3f
    80000e54:	8d59                	or	a0,a0,a4
    80000e56:	9782                	jalr	a5
}
    80000e58:	70a2                	ld	ra,40(sp)
    80000e5a:	7402                	ld	s0,32(sp)
    80000e5c:	64e2                	ld	s1,24(sp)
    80000e5e:	6145                	addi	sp,sp,48
    80000e60:	8082                	ret
      panic("exec");
    80000e62:	00006517          	auipc	a0,0x6
    80000e66:	2de50513          	addi	a0,a0,734 # 80007140 <etext+0x140>
    80000e6a:	2f3040ef          	jal	8000595c <panic>

0000000080000e6e <allocpid>:
{
    80000e6e:	1101                	addi	sp,sp,-32
    80000e70:	ec06                	sd	ra,24(sp)
    80000e72:	e822                	sd	s0,16(sp)
    80000e74:	e426                	sd	s1,8(sp)
    80000e76:	e04a                	sd	s2,0(sp)
    80000e78:	1000                	addi	s0,sp,32
  acquire(&pid_lock);
    80000e7a:	00009917          	auipc	s2,0x9
    80000e7e:	48690913          	addi	s2,s2,1158 # 8000a300 <pid_lock>
    80000e82:	854a                	mv	a0,s2
    80000e84:	547040ef          	jal	80005bca <acquire>
  pid = nextpid;
    80000e88:	00009797          	auipc	a5,0x9
    80000e8c:	3fc78793          	addi	a5,a5,1020 # 8000a284 <nextpid>
    80000e90:	4384                	lw	s1,0(a5)
  nextpid = nextpid + 1;
    80000e92:	0014871b          	addiw	a4,s1,1
    80000e96:	c398                	sw	a4,0(a5)
  release(&pid_lock);
    80000e98:	854a                	mv	a0,s2
    80000e9a:	5bd040ef          	jal	80005c56 <release>
}
    80000e9e:	8526                	mv	a0,s1
    80000ea0:	60e2                	ld	ra,24(sp)
    80000ea2:	6442                	ld	s0,16(sp)
    80000ea4:	64a2                	ld	s1,8(sp)
    80000ea6:	6902                	ld	s2,0(sp)
    80000ea8:	6105                	addi	sp,sp,32
    80000eaa:	8082                	ret

0000000080000eac <proc_pagetable>:
{
    80000eac:	1101                	addi	sp,sp,-32
    80000eae:	ec06                	sd	ra,24(sp)
    80000eb0:	e822                	sd	s0,16(sp)
    80000eb2:	e426                	sd	s1,8(sp)
    80000eb4:	e04a                	sd	s2,0(sp)
    80000eb6:	1000                	addi	s0,sp,32
    80000eb8:	892a                	mv	s2,a0
  pagetable = uvmcreate();
    80000eba:	f6eff0ef          	jal	80000628 <uvmcreate>
    80000ebe:	84aa                	mv	s1,a0
  if (pagetable == 0)
    80000ec0:	cd05                	beqz	a0,80000ef8 <proc_pagetable+0x4c>
  if (mappages(pagetable, TRAMPOLINE, PGSIZE, (uint64)trampoline,
    80000ec2:	4729                	li	a4,10
    80000ec4:	00005697          	auipc	a3,0x5
    80000ec8:	13c68693          	addi	a3,a3,316 # 80006000 <_trampoline>
    80000ecc:	6605                	lui	a2,0x1
    80000ece:	040005b7          	lui	a1,0x4000
    80000ed2:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    80000ed4:	05b2                	slli	a1,a1,0xc
    80000ed6:	dacff0ef          	jal	80000482 <mappages>
    80000eda:	02054663          	bltz	a0,80000f06 <proc_pagetable+0x5a>
  if (mappages(pagetable, TRAPFRAME, PGSIZE, (uint64)(p->trapframe),
    80000ede:	4719                	li	a4,6
    80000ee0:	05893683          	ld	a3,88(s2)
    80000ee4:	6605                	lui	a2,0x1
    80000ee6:	020005b7          	lui	a1,0x2000
    80000eea:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e000001>
    80000eec:	05b6                	slli	a1,a1,0xd
    80000eee:	8526                	mv	a0,s1
    80000ef0:	d92ff0ef          	jal	80000482 <mappages>
    80000ef4:	00054f63          	bltz	a0,80000f12 <proc_pagetable+0x66>
}
    80000ef8:	8526                	mv	a0,s1
    80000efa:	60e2                	ld	ra,24(sp)
    80000efc:	6442                	ld	s0,16(sp)
    80000efe:	64a2                	ld	s1,8(sp)
    80000f00:	6902                	ld	s2,0(sp)
    80000f02:	6105                	addi	sp,sp,32
    80000f04:	8082                	ret
    uvmfree(pagetable, 0);
    80000f06:	4581                	li	a1,0
    80000f08:	8526                	mv	a0,s1
    80000f0a:	92dff0ef          	jal	80000836 <uvmfree>
    return 0;
    80000f0e:	4481                	li	s1,0
    80000f10:	b7e5                	j	80000ef8 <proc_pagetable+0x4c>
    uvmunmap(pagetable, TRAMPOLINE, 1, 0);
    80000f12:	4681                	li	a3,0
    80000f14:	4605                	li	a2,1
    80000f16:	040005b7          	lui	a1,0x4000
    80000f1a:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    80000f1c:	05b2                	slli	a1,a1,0xc
    80000f1e:	8526                	mv	a0,s1
    80000f20:	f2eff0ef          	jal	8000064e <uvmunmap>
    uvmfree(pagetable, 0);
    80000f24:	4581                	li	a1,0
    80000f26:	8526                	mv	a0,s1
    80000f28:	90fff0ef          	jal	80000836 <uvmfree>
    return 0;
    80000f2c:	4481                	li	s1,0
    80000f2e:	b7e9                	j	80000ef8 <proc_pagetable+0x4c>

0000000080000f30 <proc_freepagetable>:
{
    80000f30:	1101                	addi	sp,sp,-32
    80000f32:	ec06                	sd	ra,24(sp)
    80000f34:	e822                	sd	s0,16(sp)
    80000f36:	e426                	sd	s1,8(sp)
    80000f38:	e04a                	sd	s2,0(sp)
    80000f3a:	1000                	addi	s0,sp,32
    80000f3c:	84aa                	mv	s1,a0
    80000f3e:	892e                	mv	s2,a1
  uvmunmap(pagetable, TRAMPOLINE, 1, 0);
    80000f40:	4681                	li	a3,0
    80000f42:	4605                	li	a2,1
    80000f44:	040005b7          	lui	a1,0x4000
    80000f48:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    80000f4a:	05b2                	slli	a1,a1,0xc
    80000f4c:	f02ff0ef          	jal	8000064e <uvmunmap>
  uvmunmap(pagetable, TRAPFRAME, 1, 0);
    80000f50:	4681                	li	a3,0
    80000f52:	4605                	li	a2,1
    80000f54:	020005b7          	lui	a1,0x2000
    80000f58:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e000001>
    80000f5a:	05b6                	slli	a1,a1,0xd
    80000f5c:	8526                	mv	a0,s1
    80000f5e:	ef0ff0ef          	jal	8000064e <uvmunmap>
  uvmfree(pagetable, sz);
    80000f62:	85ca                	mv	a1,s2
    80000f64:	8526                	mv	a0,s1
    80000f66:	8d1ff0ef          	jal	80000836 <uvmfree>
}
    80000f6a:	60e2                	ld	ra,24(sp)
    80000f6c:	6442                	ld	s0,16(sp)
    80000f6e:	64a2                	ld	s1,8(sp)
    80000f70:	6902                	ld	s2,0(sp)
    80000f72:	6105                	addi	sp,sp,32
    80000f74:	8082                	ret

0000000080000f76 <freeproc>:
{
    80000f76:	1101                	addi	sp,sp,-32
    80000f78:	ec06                	sd	ra,24(sp)
    80000f7a:	e822                	sd	s0,16(sp)
    80000f7c:	e426                	sd	s1,8(sp)
    80000f7e:	1000                	addi	s0,sp,32
    80000f80:	84aa                	mv	s1,a0
  if (p->trapframe)
    80000f82:	6d28                	ld	a0,88(a0)
    80000f84:	c119                	beqz	a0,80000f8a <freeproc+0x14>
    kfree((void *)p->trapframe);
    80000f86:	896ff0ef          	jal	8000001c <kfree>
  p->trapframe = 0;
    80000f8a:	0404bc23          	sd	zero,88(s1)
  if (p->pagetable)
    80000f8e:	68a8                	ld	a0,80(s1)
    80000f90:	c501                	beqz	a0,80000f98 <freeproc+0x22>
    proc_freepagetable(p->pagetable, p->sz);
    80000f92:	64ac                	ld	a1,72(s1)
    80000f94:	f9dff0ef          	jal	80000f30 <proc_freepagetable>
  p->pagetable = 0;
    80000f98:	0404b823          	sd	zero,80(s1)
  p->sz = 0;
    80000f9c:	0404b423          	sd	zero,72(s1)
  p->pid = 0;
    80000fa0:	0204a823          	sw	zero,48(s1)
  p->name[0] = 0;
    80000fa4:	1c048e23          	sb	zero,476(s1)
  p->chan = 0;
    80000fa8:	0204b023          	sd	zero,32(s1)
  p->killed = 0;
    80000fac:	0204a423          	sw	zero,40(s1)
  p->xstate = 0;
    80000fb0:	0204a623          	sw	zero,44(s1)
  p->state = UNUSED;
    80000fb4:	0004ac23          	sw	zero,24(s1)
}
    80000fb8:	60e2                	ld	ra,24(sp)
    80000fba:	6442                	ld	s0,16(sp)
    80000fbc:	64a2                	ld	s1,8(sp)
    80000fbe:	6105                	addi	sp,sp,32
    80000fc0:	8082                	ret

0000000080000fc2 <allocproc>:
{
    80000fc2:	1101                	addi	sp,sp,-32
    80000fc4:	ec06                	sd	ra,24(sp)
    80000fc6:	e822                	sd	s0,16(sp)
    80000fc8:	e426                	sd	s1,8(sp)
    80000fca:	e04a                	sd	s2,0(sp)
    80000fcc:	1000                	addi	s0,sp,32
  for (p = proc; p < &proc[NPROC]; p++) {
    80000fce:	00009497          	auipc	s1,0x9
    80000fd2:	76248493          	addi	s1,s1,1890 # 8000a730 <proc>
    80000fd6:	00011917          	auipc	s2,0x11
    80000fda:	35a90913          	addi	s2,s2,858 # 80012330 <tickslock>
    acquire(&p->lock);
    80000fde:	8526                	mv	a0,s1
    80000fe0:	3eb040ef          	jal	80005bca <acquire>
    if (p->state == UNUSED) {
    80000fe4:	4c9c                	lw	a5,24(s1)
    80000fe6:	cb91                	beqz	a5,80000ffa <allocproc+0x38>
      release(&p->lock);
    80000fe8:	8526                	mv	a0,s1
    80000fea:	46d040ef          	jal	80005c56 <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    80000fee:	1f048493          	addi	s1,s1,496
    80000ff2:	ff2496e3          	bne	s1,s2,80000fde <allocproc+0x1c>
  return 0;
    80000ff6:	4481                	li	s1,0
    80000ff8:	a0a9                	j	80001042 <allocproc+0x80>
  p->pid = allocpid();
    80000ffa:	e75ff0ef          	jal	80000e6e <allocpid>
    80000ffe:	d888                	sw	a0,48(s1)
  p->state = USED;
    80001000:	4785                	li	a5,1
    80001002:	cc9c                	sw	a5,24(s1)
  p->sandbox_mask = 0;
    80001004:	1404ac23          	sw	zero,344(s1)
  p->sandbox_path[0] = 0;
    80001008:	14048e23          	sb	zero,348(s1)
  if ((p->trapframe = (struct trapframe *)kalloc()) == 0) {
    8000100c:	8eaff0ef          	jal	800000f6 <kalloc>
    80001010:	892a                	mv	s2,a0
    80001012:	eca8                	sd	a0,88(s1)
    80001014:	cd15                	beqz	a0,80001050 <allocproc+0x8e>
  p->pagetable = proc_pagetable(p);
    80001016:	8526                	mv	a0,s1
    80001018:	e95ff0ef          	jal	80000eac <proc_pagetable>
    8000101c:	892a                	mv	s2,a0
    8000101e:	e8a8                	sd	a0,80(s1)
  if (p->pagetable == 0) {
    80001020:	c121                	beqz	a0,80001060 <allocproc+0x9e>
  memset(&p->context, 0, sizeof(p->context));
    80001022:	07000613          	li	a2,112
    80001026:	4581                	li	a1,0
    80001028:	06048513          	addi	a0,s1,96
    8000102c:	908ff0ef          	jal	80000134 <memset>
  p->context.ra = (uint64)forkret;
    80001030:	00000797          	auipc	a5,0x0
    80001034:	d9a78793          	addi	a5,a5,-614 # 80000dca <forkret>
    80001038:	f0bc                	sd	a5,96(s1)
  p->context.sp = p->kstack + PGSIZE;
    8000103a:	60bc                	ld	a5,64(s1)
    8000103c:	6705                	lui	a4,0x1
    8000103e:	97ba                	add	a5,a5,a4
    80001040:	f4bc                	sd	a5,104(s1)
}
    80001042:	8526                	mv	a0,s1
    80001044:	60e2                	ld	ra,24(sp)
    80001046:	6442                	ld	s0,16(sp)
    80001048:	64a2                	ld	s1,8(sp)
    8000104a:	6902                	ld	s2,0(sp)
    8000104c:	6105                	addi	sp,sp,32
    8000104e:	8082                	ret
    freeproc(p);
    80001050:	8526                	mv	a0,s1
    80001052:	f25ff0ef          	jal	80000f76 <freeproc>
    release(&p->lock);
    80001056:	8526                	mv	a0,s1
    80001058:	3ff040ef          	jal	80005c56 <release>
    return 0;
    8000105c:	84ca                	mv	s1,s2
    8000105e:	b7d5                	j	80001042 <allocproc+0x80>
    freeproc(p);
    80001060:	8526                	mv	a0,s1
    80001062:	f15ff0ef          	jal	80000f76 <freeproc>
    release(&p->lock);
    80001066:	8526                	mv	a0,s1
    80001068:	3ef040ef          	jal	80005c56 <release>
    return 0;
    8000106c:	84ca                	mv	s1,s2
    8000106e:	bfd1                	j	80001042 <allocproc+0x80>

0000000080001070 <userinit>:
{
    80001070:	1101                	addi	sp,sp,-32
    80001072:	ec06                	sd	ra,24(sp)
    80001074:	e822                	sd	s0,16(sp)
    80001076:	e426                	sd	s1,8(sp)
    80001078:	1000                	addi	s0,sp,32
  p = allocproc();
    8000107a:	f49ff0ef          	jal	80000fc2 <allocproc>
    8000107e:	84aa                	mv	s1,a0
  initproc = p;
    80001080:	00009797          	auipc	a5,0x9
    80001084:	24a7b023          	sd	a0,576(a5) # 8000a2c0 <initproc>
  p->cwd = namei("/");
    80001088:	00006517          	auipc	a0,0x6
    8000108c:	0c050513          	addi	a0,a0,192 # 80007148 <etext+0x148>
    80001090:	7fd010ef          	jal	8000308c <namei>
    80001094:	14a4b823          	sd	a0,336(s1)
  p->state = RUNNABLE;
    80001098:	478d                	li	a5,3
    8000109a:	cc9c                	sw	a5,24(s1)
  release(&p->lock);
    8000109c:	8526                	mv	a0,s1
    8000109e:	3b9040ef          	jal	80005c56 <release>
}
    800010a2:	60e2                	ld	ra,24(sp)
    800010a4:	6442                	ld	s0,16(sp)
    800010a6:	64a2                	ld	s1,8(sp)
    800010a8:	6105                	addi	sp,sp,32
    800010aa:	8082                	ret

00000000800010ac <growproc>:
{
    800010ac:	1101                	addi	sp,sp,-32
    800010ae:	ec06                	sd	ra,24(sp)
    800010b0:	e822                	sd	s0,16(sp)
    800010b2:	e426                	sd	s1,8(sp)
    800010b4:	e04a                	sd	s2,0(sp)
    800010b6:	1000                	addi	s0,sp,32
    800010b8:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    800010ba:	ce1ff0ef          	jal	80000d9a <myproc>
    800010be:	892a                	mv	s2,a0
  sz = p->sz;
    800010c0:	652c                	ld	a1,72(a0)
  if (n > 0) {
    800010c2:	02905963          	blez	s1,800010f4 <growproc+0x48>
    if (sz + n > TRAPFRAME) {
    800010c6:	00b48633          	add	a2,s1,a1
    800010ca:	020007b7          	lui	a5,0x2000
    800010ce:	17fd                	addi	a5,a5,-1 # 1ffffff <_entry-0x7e000001>
    800010d0:	07b6                	slli	a5,a5,0xd
    800010d2:	02c7ea63          	bltu	a5,a2,80001106 <growproc+0x5a>
    if ((sz = uvmalloc(p->pagetable, sz, sz + n, PTE_W)) == 0) {
    800010d6:	4691                	li	a3,4
    800010d8:	6928                	ld	a0,80(a0)
    800010da:	e5eff0ef          	jal	80000738 <uvmalloc>
    800010de:	85aa                	mv	a1,a0
    800010e0:	c50d                	beqz	a0,8000110a <growproc+0x5e>
  p->sz = sz;
    800010e2:	04b93423          	sd	a1,72(s2)
  return 0;
    800010e6:	4501                	li	a0,0
}
    800010e8:	60e2                	ld	ra,24(sp)
    800010ea:	6442                	ld	s0,16(sp)
    800010ec:	64a2                	ld	s1,8(sp)
    800010ee:	6902                	ld	s2,0(sp)
    800010f0:	6105                	addi	sp,sp,32
    800010f2:	8082                	ret
  } else if (n < 0) {
    800010f4:	fe04d7e3          	bgez	s1,800010e2 <growproc+0x36>
    sz = uvmdealloc(p->pagetable, sz, sz + n);
    800010f8:	00b48633          	add	a2,s1,a1
    800010fc:	6928                	ld	a0,80(a0)
    800010fe:	df6ff0ef          	jal	800006f4 <uvmdealloc>
    80001102:	85aa                	mv	a1,a0
    80001104:	bff9                	j	800010e2 <growproc+0x36>
      return -1;
    80001106:	557d                	li	a0,-1
    80001108:	b7c5                	j	800010e8 <growproc+0x3c>
      return -1;
    8000110a:	557d                	li	a0,-1
    8000110c:	bff1                	j	800010e8 <growproc+0x3c>

000000008000110e <kfork>:
{
    8000110e:	7139                	addi	sp,sp,-64
    80001110:	fc06                	sd	ra,56(sp)
    80001112:	f822                	sd	s0,48(sp)
    80001114:	f04a                	sd	s2,32(sp)
    80001116:	e456                	sd	s5,8(sp)
    80001118:	0080                	addi	s0,sp,64
  struct proc *p = myproc();
    8000111a:	c81ff0ef          	jal	80000d9a <myproc>
    8000111e:	8aaa                	mv	s5,a0
  if ((np = allocproc()) == 0) {
    80001120:	ea3ff0ef          	jal	80000fc2 <allocproc>
    80001124:	10050663          	beqz	a0,80001230 <kfork+0x122>
    80001128:	ec4e                	sd	s3,24(sp)
    8000112a:	89aa                	mv	s3,a0
  if (uvmcopy(p->pagetable, np->pagetable, p->sz) < 0) {
    8000112c:	048ab603          	ld	a2,72(s5)
    80001130:	692c                	ld	a1,80(a0)
    80001132:	050ab503          	ld	a0,80(s5)
    80001136:	f32ff0ef          	jal	80000868 <uvmcopy>
    8000113a:	06054663          	bltz	a0,800011a6 <kfork+0x98>
    8000113e:	f426                	sd	s1,40(sp)
    80001140:	e852                	sd	s4,16(sp)
  np->sz = p->sz;
    80001142:	048ab783          	ld	a5,72(s5)
    80001146:	04f9b423          	sd	a5,72(s3)
  np->sandbox_mask = p->sandbox_mask;
    8000114a:	158aa783          	lw	a5,344(s5)
    8000114e:	14f9ac23          	sw	a5,344(s3)
  safestrcpy(np->sandbox_path, p->sandbox_path, MAXPATH);
    80001152:	08000613          	li	a2,128
    80001156:	15ca8593          	addi	a1,s5,348
    8000115a:	15c98513          	addi	a0,s3,348
    8000115e:	914ff0ef          	jal	80000272 <safestrcpy>
  *(np->trapframe) = *(p->trapframe);
    80001162:	058ab683          	ld	a3,88(s5)
    80001166:	87b6                	mv	a5,a3
    80001168:	0589b703          	ld	a4,88(s3)
    8000116c:	12068693          	addi	a3,a3,288
    80001170:	0007b803          	ld	a6,0(a5)
    80001174:	6788                	ld	a0,8(a5)
    80001176:	6b8c                	ld	a1,16(a5)
    80001178:	6f90                	ld	a2,24(a5)
    8000117a:	01073023          	sd	a6,0(a4) # 1000 <_entry-0x7ffff000>
    8000117e:	e708                	sd	a0,8(a4)
    80001180:	eb0c                	sd	a1,16(a4)
    80001182:	ef10                	sd	a2,24(a4)
    80001184:	02078793          	addi	a5,a5,32
    80001188:	02070713          	addi	a4,a4,32
    8000118c:	fed792e3          	bne	a5,a3,80001170 <kfork+0x62>
  np->trapframe->a0 = 0;
    80001190:	0589b783          	ld	a5,88(s3)
    80001194:	0607b823          	sd	zero,112(a5)
  for (i = 0; i < NOFILE; i++)
    80001198:	0d0a8493          	addi	s1,s5,208
    8000119c:	0d098913          	addi	s2,s3,208
    800011a0:	150a8a13          	addi	s4,s5,336
    800011a4:	a831                	j	800011c0 <kfork+0xb2>
    freeproc(np);
    800011a6:	854e                	mv	a0,s3
    800011a8:	dcfff0ef          	jal	80000f76 <freeproc>
    release(&np->lock);
    800011ac:	854e                	mv	a0,s3
    800011ae:	2a9040ef          	jal	80005c56 <release>
    return -1;
    800011b2:	597d                	li	s2,-1
    800011b4:	69e2                	ld	s3,24(sp)
    800011b6:	a0b5                	j	80001222 <kfork+0x114>
  for (i = 0; i < NOFILE; i++)
    800011b8:	04a1                	addi	s1,s1,8
    800011ba:	0921                	addi	s2,s2,8
    800011bc:	01448963          	beq	s1,s4,800011ce <kfork+0xc0>
    if (p->ofile[i])
    800011c0:	6088                	ld	a0,0(s1)
    800011c2:	d97d                	beqz	a0,800011b8 <kfork+0xaa>
      np->ofile[i] = filedup(p->ofile[i]);
    800011c4:	502020ef          	jal	800036c6 <filedup>
    800011c8:	00a93023          	sd	a0,0(s2)
    800011cc:	b7f5                	j	800011b8 <kfork+0xaa>
  np->cwd = idup(p->cwd);
    800011ce:	150ab503          	ld	a0,336(s5)
    800011d2:	610010ef          	jal	800027e2 <idup>
    800011d6:	14a9b823          	sd	a0,336(s3)
  safestrcpy(np->name, p->name, sizeof(p->name));
    800011da:	4641                	li	a2,16
    800011dc:	1dca8593          	addi	a1,s5,476
    800011e0:	1dc98513          	addi	a0,s3,476
    800011e4:	88eff0ef          	jal	80000272 <safestrcpy>
  pid = np->pid;
    800011e8:	0309a903          	lw	s2,48(s3)
  release(&np->lock);
    800011ec:	854e                	mv	a0,s3
    800011ee:	269040ef          	jal	80005c56 <release>
  acquire(&wait_lock);
    800011f2:	00009497          	auipc	s1,0x9
    800011f6:	12648493          	addi	s1,s1,294 # 8000a318 <wait_lock>
    800011fa:	8526                	mv	a0,s1
    800011fc:	1cf040ef          	jal	80005bca <acquire>
  np->parent = p;
    80001200:	0359bc23          	sd	s5,56(s3)
  release(&wait_lock);
    80001204:	8526                	mv	a0,s1
    80001206:	251040ef          	jal	80005c56 <release>
  acquire(&np->lock);
    8000120a:	854e                	mv	a0,s3
    8000120c:	1bf040ef          	jal	80005bca <acquire>
  np->state = RUNNABLE;
    80001210:	478d                	li	a5,3
    80001212:	00f9ac23          	sw	a5,24(s3)
  release(&np->lock);
    80001216:	854e                	mv	a0,s3
    80001218:	23f040ef          	jal	80005c56 <release>
  return pid;
    8000121c:	74a2                	ld	s1,40(sp)
    8000121e:	69e2                	ld	s3,24(sp)
    80001220:	6a42                	ld	s4,16(sp)
}
    80001222:	854a                	mv	a0,s2
    80001224:	70e2                	ld	ra,56(sp)
    80001226:	7442                	ld	s0,48(sp)
    80001228:	7902                	ld	s2,32(sp)
    8000122a:	6aa2                	ld	s5,8(sp)
    8000122c:	6121                	addi	sp,sp,64
    8000122e:	8082                	ret
    return -1;
    80001230:	597d                	li	s2,-1
    80001232:	bfc5                	j	80001222 <kfork+0x114>

0000000080001234 <scheduler>:
{
    80001234:	711d                	addi	sp,sp,-96
    80001236:	ec86                	sd	ra,88(sp)
    80001238:	e8a2                	sd	s0,80(sp)
    8000123a:	e4a6                	sd	s1,72(sp)
    8000123c:	e0ca                	sd	s2,64(sp)
    8000123e:	fc4e                	sd	s3,56(sp)
    80001240:	f852                	sd	s4,48(sp)
    80001242:	f456                	sd	s5,40(sp)
    80001244:	f05a                	sd	s6,32(sp)
    80001246:	ec5e                	sd	s7,24(sp)
    80001248:	e862                	sd	s8,16(sp)
    8000124a:	e466                	sd	s9,8(sp)
    8000124c:	1080                	addi	s0,sp,96
    8000124e:	8792                	mv	a5,tp
  int id = r_tp();
    80001250:	2781                	sext.w	a5,a5
  c->proc = 0;
    80001252:	00779a93          	slli	s5,a5,0x7
    80001256:	00009717          	auipc	a4,0x9
    8000125a:	0aa70713          	addi	a4,a4,170 # 8000a300 <pid_lock>
    8000125e:	9756                	add	a4,a4,s5
    80001260:	02073823          	sd	zero,48(a4)
        swtch(&c->context, &p->context);
    80001264:	00009717          	auipc	a4,0x9
    80001268:	0d470713          	addi	a4,a4,212 # 8000a338 <cpus+0x8>
    8000126c:	9aba                	add	s5,s5,a4
        p->state = RUNNING;
    8000126e:	4c11                	li	s8,4
        c->proc = p;
    80001270:	00009b17          	auipc	s6,0x9
    80001274:	090b0b13          	addi	s6,s6,144 # 8000a300 <pid_lock>
    80001278:	079e                	slli	a5,a5,0x7
    8000127a:	00fb0a33          	add	s4,s6,a5
        found = 1;
    8000127e:	4b85                	li	s7,1
    for (p = proc; p < &proc[NPROC]; p++) {
    80001280:	00011997          	auipc	s3,0x11
    80001284:	0b098993          	addi	s3,s3,176 # 80012330 <tickslock>
    80001288:	a0a9                	j	800012d2 <scheduler+0x9e>
      release(&p->lock);
    8000128a:	8526                	mv	a0,s1
    8000128c:	1cb040ef          	jal	80005c56 <release>
    for (p = proc; p < &proc[NPROC]; p++) {
    80001290:	1f048493          	addi	s1,s1,496
    80001294:	03348b63          	beq	s1,s3,800012ca <scheduler+0x96>
      acquire(&p->lock);
    80001298:	8526                	mv	a0,s1
    8000129a:	131040ef          	jal	80005bca <acquire>
      if (p->state == RUNNABLE) {
    8000129e:	4c9c                	lw	a5,24(s1)
    800012a0:	ff2795e3          	bne	a5,s2,8000128a <scheduler+0x56>
        p->state = RUNNING;
    800012a4:	0184ac23          	sw	s8,24(s1)
        c->proc = p;
    800012a8:	029a3823          	sd	s1,48(s4)
        swtch(&c->context, &p->context);
    800012ac:	06048593          	addi	a1,s1,96
    800012b0:	8556                	mv	a0,s5
    800012b2:	5e6000ef          	jal	80001898 <swtch>
    800012b6:	8792                	mv	a5,tp
        mycpu()->intena = 0;
    800012b8:	2781                	sext.w	a5,a5
    800012ba:	079e                	slli	a5,a5,0x7
    800012bc:	97da                	add	a5,a5,s6
    800012be:	0a07a623          	sw	zero,172(a5)
        c->proc = 0;
    800012c2:	020a3823          	sd	zero,48(s4)
        found = 1;
    800012c6:	8cde                	mv	s9,s7
    800012c8:	b7c9                	j	8000128a <scheduler+0x56>
    if (found == 0) {
    800012ca:	000c9463          	bnez	s9,800012d2 <scheduler+0x9e>
      asm volatile("wfi");
    800012ce:	10500073          	wfi
  __asm__ __volatile__("csrs sstatus, %0" ::"rK"(x) : "memory");
    800012d2:	10016073          	csrsi	sstatus,2
  __asm__ __volatile__("csrc sstatus, %0" ::"rK"(x) : "memory");
    800012d6:	10017073          	csrci	sstatus,2
    int found = 0;
    800012da:	4c81                	li	s9,0
    for (p = proc; p < &proc[NPROC]; p++) {
    800012dc:	00009497          	auipc	s1,0x9
    800012e0:	45448493          	addi	s1,s1,1108 # 8000a730 <proc>
      if (p->state == RUNNABLE) {
    800012e4:	490d                	li	s2,3
    800012e6:	bf4d                	j	80001298 <scheduler+0x64>

00000000800012e8 <sched>:
{
    800012e8:	7179                	addi	sp,sp,-48
    800012ea:	f406                	sd	ra,40(sp)
    800012ec:	f022                	sd	s0,32(sp)
    800012ee:	ec26                	sd	s1,24(sp)
    800012f0:	e84a                	sd	s2,16(sp)
    800012f2:	e44e                	sd	s3,8(sp)
    800012f4:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    800012f6:	aa5ff0ef          	jal	80000d9a <myproc>
    800012fa:	84aa                	mv	s1,a0
  if (!holding(&p->lock))
    800012fc:	06f040ef          	jal	80005b6a <holding>
    80001300:	c92d                	beqz	a0,80001372 <sched+0x8a>
  asm volatile("mv %0, tp" : "=r"(x));
    80001302:	8792                	mv	a5,tp
  if (mycpu()->noff != 1)
    80001304:	2781                	sext.w	a5,a5
    80001306:	079e                	slli	a5,a5,0x7
    80001308:	00009717          	auipc	a4,0x9
    8000130c:	ff870713          	addi	a4,a4,-8 # 8000a300 <pid_lock>
    80001310:	97ba                	add	a5,a5,a4
    80001312:	0a87a703          	lw	a4,168(a5)
    80001316:	4785                	li	a5,1
    80001318:	06f71363          	bne	a4,a5,8000137e <sched+0x96>
  if (p->state == RUNNING)
    8000131c:	4c98                	lw	a4,24(s1)
    8000131e:	4791                	li	a5,4
    80001320:	06f70563          	beq	a4,a5,8000138a <sched+0xa2>
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80001324:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80001328:	8b89                	andi	a5,a5,2
  if (intr_get())
    8000132a:	e7b5                	bnez	a5,80001396 <sched+0xae>
  asm volatile("mv %0, tp" : "=r"(x));
    8000132c:	8792                	mv	a5,tp
  intena = mycpu()->intena;
    8000132e:	00009917          	auipc	s2,0x9
    80001332:	fd290913          	addi	s2,s2,-46 # 8000a300 <pid_lock>
    80001336:	2781                	sext.w	a5,a5
    80001338:	079e                	slli	a5,a5,0x7
    8000133a:	97ca                	add	a5,a5,s2
    8000133c:	0ac7a983          	lw	s3,172(a5)
    80001340:	8792                	mv	a5,tp
  swtch(&p->context, &mycpu()->context);
    80001342:	2781                	sext.w	a5,a5
    80001344:	079e                	slli	a5,a5,0x7
    80001346:	00009597          	auipc	a1,0x9
    8000134a:	ff258593          	addi	a1,a1,-14 # 8000a338 <cpus+0x8>
    8000134e:	95be                	add	a1,a1,a5
    80001350:	06048513          	addi	a0,s1,96
    80001354:	544000ef          	jal	80001898 <swtch>
    80001358:	8792                	mv	a5,tp
  mycpu()->intena = intena;
    8000135a:	2781                	sext.w	a5,a5
    8000135c:	079e                	slli	a5,a5,0x7
    8000135e:	993e                	add	s2,s2,a5
    80001360:	0b392623          	sw	s3,172(s2)
}
    80001364:	70a2                	ld	ra,40(sp)
    80001366:	7402                	ld	s0,32(sp)
    80001368:	64e2                	ld	s1,24(sp)
    8000136a:	6942                	ld	s2,16(sp)
    8000136c:	69a2                	ld	s3,8(sp)
    8000136e:	6145                	addi	sp,sp,48
    80001370:	8082                	ret
    panic("sched p->lock");
    80001372:	00006517          	auipc	a0,0x6
    80001376:	dde50513          	addi	a0,a0,-546 # 80007150 <etext+0x150>
    8000137a:	5e2040ef          	jal	8000595c <panic>
    panic("sched locks");
    8000137e:	00006517          	auipc	a0,0x6
    80001382:	de250513          	addi	a0,a0,-542 # 80007160 <etext+0x160>
    80001386:	5d6040ef          	jal	8000595c <panic>
    panic("sched RUNNING");
    8000138a:	00006517          	auipc	a0,0x6
    8000138e:	de650513          	addi	a0,a0,-538 # 80007170 <etext+0x170>
    80001392:	5ca040ef          	jal	8000595c <panic>
    panic("sched interruptible");
    80001396:	00006517          	auipc	a0,0x6
    8000139a:	dea50513          	addi	a0,a0,-534 # 80007180 <etext+0x180>
    8000139e:	5be040ef          	jal	8000595c <panic>

00000000800013a2 <yield>:
{
    800013a2:	1101                	addi	sp,sp,-32
    800013a4:	ec06                	sd	ra,24(sp)
    800013a6:	e822                	sd	s0,16(sp)
    800013a8:	e426                	sd	s1,8(sp)
    800013aa:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    800013ac:	9efff0ef          	jal	80000d9a <myproc>
    800013b0:	84aa                	mv	s1,a0
  acquire(&p->lock);
    800013b2:	019040ef          	jal	80005bca <acquire>
  p->state = RUNNABLE;
    800013b6:	478d                	li	a5,3
    800013b8:	cc9c                	sw	a5,24(s1)
  sched();
    800013ba:	f2fff0ef          	jal	800012e8 <sched>
  release(&p->lock);
    800013be:	8526                	mv	a0,s1
    800013c0:	097040ef          	jal	80005c56 <release>
}
    800013c4:	60e2                	ld	ra,24(sp)
    800013c6:	6442                	ld	s0,16(sp)
    800013c8:	64a2                	ld	s1,8(sp)
    800013ca:	6105                	addi	sp,sp,32
    800013cc:	8082                	ret

00000000800013ce <sleep_prepare>:

// Register current process as waiting for wakeups on chan.
void
sleep_prepare(void *chan)
{
    800013ce:	1101                	addi	sp,sp,-32
    800013d0:	ec06                	sd	ra,24(sp)
    800013d2:	e822                	sd	s0,16(sp)
    800013d4:	e426                	sd	s1,8(sp)
    800013d6:	e04a                	sd	s2,0(sp)
    800013d8:	1000                	addi	s0,sp,32
    800013da:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    800013dc:	9bfff0ef          	jal	80000d9a <myproc>
    800013e0:	892a                	mv	s2,a0

  acquire(&p->lock);
    800013e2:	7e8040ef          	jal	80005bca <acquire>
  if (chan == 0)
    800013e6:	cc81                	beqz	s1,800013fe <sleep_prepare+0x30>
    panic("sleep_prepare: zero chan");
  p->chan = chan;
    800013e8:	02993023          	sd	s1,32(s2)
  release(&p->lock);
    800013ec:	854a                	mv	a0,s2
    800013ee:	069040ef          	jal	80005c56 <release>
}
    800013f2:	60e2                	ld	ra,24(sp)
    800013f4:	6442                	ld	s0,16(sp)
    800013f6:	64a2                	ld	s1,8(sp)
    800013f8:	6902                	ld	s2,0(sp)
    800013fa:	6105                	addi	sp,sp,32
    800013fc:	8082                	ret
    panic("sleep_prepare: zero chan");
    800013fe:	00006517          	auipc	a0,0x6
    80001402:	d9a50513          	addi	a0,a0,-614 # 80007198 <etext+0x198>
    80001406:	556040ef          	jal	8000595c <panic>

000000008000140a <sleep>:
// Put the thread to sleep.  Assumes sleep_prepare() was called before.
// If the channel registered by sleep_prepare() has been woken up in
// the meantime, do not go to sleep, and instead return immediately.
void
sleep(void)
{
    8000140a:	1101                	addi	sp,sp,-32
    8000140c:	ec06                	sd	ra,24(sp)
    8000140e:	e822                	sd	s0,16(sp)
    80001410:	e426                	sd	s1,8(sp)
    80001412:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    80001414:	987ff0ef          	jal	80000d9a <myproc>
    80001418:	84aa                	mv	s1,a0

  acquire(&p->lock);
    8000141a:	7b0040ef          	jal	80005bca <acquire>
  if (p->chan != 0) {
    8000141e:	709c                	ld	a5,32(s1)
    80001420:	c789                	beqz	a5,8000142a <sleep+0x20>
    p->state = SLEEPING;
    80001422:	4789                	li	a5,2
    80001424:	cc9c                	sw	a5,24(s1)
    sched();
    80001426:	ec3ff0ef          	jal	800012e8 <sched>
  }
  release(&p->lock);
    8000142a:	8526                	mv	a0,s1
    8000142c:	02b040ef          	jal	80005c56 <release>
}
    80001430:	60e2                	ld	ra,24(sp)
    80001432:	6442                	ld	s0,16(sp)
    80001434:	64a2                	ld	s1,8(sp)
    80001436:	6105                	addi	sp,sp,32
    80001438:	8082                	ret

000000008000143a <wakeup>:

// Wake up all processes sleeping on channel chan.
void
wakeup(void *chan)
{
    8000143a:	7139                	addi	sp,sp,-64
    8000143c:	fc06                	sd	ra,56(sp)
    8000143e:	f822                	sd	s0,48(sp)
    80001440:	f426                	sd	s1,40(sp)
    80001442:	f04a                	sd	s2,32(sp)
    80001444:	ec4e                	sd	s3,24(sp)
    80001446:	e852                	sd	s4,16(sp)
    80001448:	e456                	sd	s5,8(sp)
    8000144a:	0080                	addi	s0,sp,64
    8000144c:	892a                	mv	s2,a0
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    8000144e:	00009497          	auipc	s1,0x9
    80001452:	2e248493          	addi	s1,s1,738 # 8000a730 <proc>
      // signal that the wakeup happened by clearing p->chan.
      p->chan = 0;

      // If this waiting process has gotten so far as to actually
      // go to sleep, also set it back to RUNNING.
      if (p->state == SLEEPING) {
    80001456:	4a09                	li	s4,2
        p->state = RUNNABLE;
    80001458:	4a8d                	li	s5,3
  for (p = proc; p < &proc[NPROC]; p++) {
    8000145a:	00011997          	auipc	s3,0x11
    8000145e:	ed698993          	addi	s3,s3,-298 # 80012330 <tickslock>
    80001462:	a801                	j	80001472 <wakeup+0x38>
      }
    }
    release(&p->lock);
    80001464:	8526                	mv	a0,s1
    80001466:	7f0040ef          	jal	80005c56 <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    8000146a:	1f048493          	addi	s1,s1,496
    8000146e:	03348063          	beq	s1,s3,8000148e <wakeup+0x54>
    acquire(&p->lock);
    80001472:	8526                	mv	a0,s1
    80001474:	756040ef          	jal	80005bca <acquire>
    if (p->chan == chan) {
    80001478:	709c                	ld	a5,32(s1)
    8000147a:	ff2795e3          	bne	a5,s2,80001464 <wakeup+0x2a>
      p->chan = 0;
    8000147e:	0204b023          	sd	zero,32(s1)
      if (p->state == SLEEPING) {
    80001482:	4c9c                	lw	a5,24(s1)
    80001484:	ff4790e3          	bne	a5,s4,80001464 <wakeup+0x2a>
        p->state = RUNNABLE;
    80001488:	0154ac23          	sw	s5,24(s1)
    8000148c:	bfe1                	j	80001464 <wakeup+0x2a>
  }
}
    8000148e:	70e2                	ld	ra,56(sp)
    80001490:	7442                	ld	s0,48(sp)
    80001492:	74a2                	ld	s1,40(sp)
    80001494:	7902                	ld	s2,32(sp)
    80001496:	69e2                	ld	s3,24(sp)
    80001498:	6a42                	ld	s4,16(sp)
    8000149a:	6aa2                	ld	s5,8(sp)
    8000149c:	6121                	addi	sp,sp,64
    8000149e:	8082                	ret

00000000800014a0 <reparent>:
{
    800014a0:	7179                	addi	sp,sp,-48
    800014a2:	f406                	sd	ra,40(sp)
    800014a4:	f022                	sd	s0,32(sp)
    800014a6:	ec26                	sd	s1,24(sp)
    800014a8:	e84a                	sd	s2,16(sp)
    800014aa:	e44e                	sd	s3,8(sp)
    800014ac:	e052                	sd	s4,0(sp)
    800014ae:	1800                	addi	s0,sp,48
    800014b0:	892a                	mv	s2,a0
  for (pp = proc; pp < &proc[NPROC]; pp++) {
    800014b2:	00009497          	auipc	s1,0x9
    800014b6:	27e48493          	addi	s1,s1,638 # 8000a730 <proc>
      pp->parent = initproc;
    800014ba:	00009a17          	auipc	s4,0x9
    800014be:	e06a0a13          	addi	s4,s4,-506 # 8000a2c0 <initproc>
  for (pp = proc; pp < &proc[NPROC]; pp++) {
    800014c2:	00011997          	auipc	s3,0x11
    800014c6:	e6e98993          	addi	s3,s3,-402 # 80012330 <tickslock>
    800014ca:	a029                	j	800014d4 <reparent+0x34>
    800014cc:	1f048493          	addi	s1,s1,496
    800014d0:	01348b63          	beq	s1,s3,800014e6 <reparent+0x46>
    if (pp->parent == p) {
    800014d4:	7c9c                	ld	a5,56(s1)
    800014d6:	ff279be3          	bne	a5,s2,800014cc <reparent+0x2c>
      pp->parent = initproc;
    800014da:	000a3503          	ld	a0,0(s4)
    800014de:	fc88                	sd	a0,56(s1)
      wakeup(initproc);
    800014e0:	f5bff0ef          	jal	8000143a <wakeup>
    800014e4:	b7e5                	j	800014cc <reparent+0x2c>
}
    800014e6:	70a2                	ld	ra,40(sp)
    800014e8:	7402                	ld	s0,32(sp)
    800014ea:	64e2                	ld	s1,24(sp)
    800014ec:	6942                	ld	s2,16(sp)
    800014ee:	69a2                	ld	s3,8(sp)
    800014f0:	6a02                	ld	s4,0(sp)
    800014f2:	6145                	addi	sp,sp,48
    800014f4:	8082                	ret

00000000800014f6 <kexit>:
{
    800014f6:	7179                	addi	sp,sp,-48
    800014f8:	f406                	sd	ra,40(sp)
    800014fa:	f022                	sd	s0,32(sp)
    800014fc:	ec26                	sd	s1,24(sp)
    800014fe:	e84a                	sd	s2,16(sp)
    80001500:	e44e                	sd	s3,8(sp)
    80001502:	e052                	sd	s4,0(sp)
    80001504:	1800                	addi	s0,sp,48
    80001506:	8a2a                	mv	s4,a0
  struct proc *p = myproc();
    80001508:	893ff0ef          	jal	80000d9a <myproc>
    8000150c:	89aa                	mv	s3,a0
  if (p == initproc)
    8000150e:	00009797          	auipc	a5,0x9
    80001512:	db27b783          	ld	a5,-590(a5) # 8000a2c0 <initproc>
    80001516:	0d050493          	addi	s1,a0,208
    8000151a:	15050913          	addi	s2,a0,336
    8000151e:	00a79f63          	bne	a5,a0,8000153c <kexit+0x46>
    panic("init exiting");
    80001522:	00006517          	auipc	a0,0x6
    80001526:	c9650513          	addi	a0,a0,-874 # 800071b8 <etext+0x1b8>
    8000152a:	432040ef          	jal	8000595c <panic>
      fileclose(f);
    8000152e:	1de020ef          	jal	8000370c <fileclose>
      p->ofile[fd] = 0;
    80001532:	0004b023          	sd	zero,0(s1)
  for (int fd = 0; fd < NOFILE; fd++) {
    80001536:	04a1                	addi	s1,s1,8
    80001538:	01248563          	beq	s1,s2,80001542 <kexit+0x4c>
    if (p->ofile[fd]) {
    8000153c:	6088                	ld	a0,0(s1)
    8000153e:	f965                	bnez	a0,8000152e <kexit+0x38>
    80001540:	bfdd                	j	80001536 <kexit+0x40>
  begin_op();
    80001542:	51f010ef          	jal	80003260 <begin_op>
  iput(p->cwd);
    80001546:	1509b503          	ld	a0,336(s3)
    8000154a:	450010ef          	jal	8000299a <iput>
  end_op();
    8000154e:	599010ef          	jal	800032e6 <end_op>
  p->cwd = 0;
    80001552:	1409b823          	sd	zero,336(s3)
  acquire(&wait_lock);
    80001556:	00009497          	auipc	s1,0x9
    8000155a:	dc248493          	addi	s1,s1,-574 # 8000a318 <wait_lock>
    8000155e:	8526                	mv	a0,s1
    80001560:	66a040ef          	jal	80005bca <acquire>
  reparent(p);
    80001564:	854e                	mv	a0,s3
    80001566:	f3bff0ef          	jal	800014a0 <reparent>
  wakeup(p->parent);
    8000156a:	0389b503          	ld	a0,56(s3)
    8000156e:	ecdff0ef          	jal	8000143a <wakeup>
  acquire(&p->lock);
    80001572:	854e                	mv	a0,s3
    80001574:	656040ef          	jal	80005bca <acquire>
  p->xstate = status;
    80001578:	0349a623          	sw	s4,44(s3)
  p->state = ZOMBIE;
    8000157c:	4795                	li	a5,5
    8000157e:	00f9ac23          	sw	a5,24(s3)
  release(&wait_lock);
    80001582:	8526                	mv	a0,s1
    80001584:	6d2040ef          	jal	80005c56 <release>
  sched();
    80001588:	d61ff0ef          	jal	800012e8 <sched>
  panic("zombie exit");
    8000158c:	00006517          	auipc	a0,0x6
    80001590:	c3c50513          	addi	a0,a0,-964 # 800071c8 <etext+0x1c8>
    80001594:	3c8040ef          	jal	8000595c <panic>

0000000080001598 <kkill>:
// Kill the process with the given pid.
// The victim won't exit until it tries to return
// to user space (see usertrap() in trap.c).
int
kkill(int pid)
{
    80001598:	7179                	addi	sp,sp,-48
    8000159a:	f406                	sd	ra,40(sp)
    8000159c:	f022                	sd	s0,32(sp)
    8000159e:	ec26                	sd	s1,24(sp)
    800015a0:	e84a                	sd	s2,16(sp)
    800015a2:	e44e                	sd	s3,8(sp)
    800015a4:	1800                	addi	s0,sp,48
    800015a6:	892a                	mv	s2,a0
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    800015a8:	00009497          	auipc	s1,0x9
    800015ac:	18848493          	addi	s1,s1,392 # 8000a730 <proc>
    800015b0:	00011997          	auipc	s3,0x11
    800015b4:	d8098993          	addi	s3,s3,-640 # 80012330 <tickslock>
    acquire(&p->lock);
    800015b8:	8526                	mv	a0,s1
    800015ba:	610040ef          	jal	80005bca <acquire>
    if (p->pid == pid) {
    800015be:	589c                	lw	a5,48(s1)
    800015c0:	01278b63          	beq	a5,s2,800015d6 <kkill+0x3e>
        p->state = RUNNABLE;
      }
      release(&p->lock);
      return 0;
    }
    release(&p->lock);
    800015c4:	8526                	mv	a0,s1
    800015c6:	690040ef          	jal	80005c56 <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    800015ca:	1f048493          	addi	s1,s1,496
    800015ce:	ff3495e3          	bne	s1,s3,800015b8 <kkill+0x20>
  }
  return -1;
    800015d2:	557d                	li	a0,-1
    800015d4:	a819                	j	800015ea <kkill+0x52>
      p->killed = 1;
    800015d6:	4785                	li	a5,1
    800015d8:	d49c                	sw	a5,40(s1)
      if (p->state == SLEEPING) {
    800015da:	4c98                	lw	a4,24(s1)
    800015dc:	4789                	li	a5,2
    800015de:	00f70d63          	beq	a4,a5,800015f8 <kkill+0x60>
      release(&p->lock);
    800015e2:	8526                	mv	a0,s1
    800015e4:	672040ef          	jal	80005c56 <release>
      return 0;
    800015e8:	4501                	li	a0,0
}
    800015ea:	70a2                	ld	ra,40(sp)
    800015ec:	7402                	ld	s0,32(sp)
    800015ee:	64e2                	ld	s1,24(sp)
    800015f0:	6942                	ld	s2,16(sp)
    800015f2:	69a2                	ld	s3,8(sp)
    800015f4:	6145                	addi	sp,sp,48
    800015f6:	8082                	ret
        p->state = RUNNABLE;
    800015f8:	478d                	li	a5,3
    800015fa:	cc9c                	sw	a5,24(s1)
    800015fc:	b7dd                	j	800015e2 <kkill+0x4a>

00000000800015fe <setkilled>:

void
setkilled(struct proc *p)
{
    800015fe:	1101                	addi	sp,sp,-32
    80001600:	ec06                	sd	ra,24(sp)
    80001602:	e822                	sd	s0,16(sp)
    80001604:	e426                	sd	s1,8(sp)
    80001606:	1000                	addi	s0,sp,32
    80001608:	84aa                	mv	s1,a0
  acquire(&p->lock);
    8000160a:	5c0040ef          	jal	80005bca <acquire>
  p->killed = 1;
    8000160e:	4785                	li	a5,1
    80001610:	d49c                	sw	a5,40(s1)
  release(&p->lock);
    80001612:	8526                	mv	a0,s1
    80001614:	642040ef          	jal	80005c56 <release>
}
    80001618:	60e2                	ld	ra,24(sp)
    8000161a:	6442                	ld	s0,16(sp)
    8000161c:	64a2                	ld	s1,8(sp)
    8000161e:	6105                	addi	sp,sp,32
    80001620:	8082                	ret

0000000080001622 <killed>:

int
killed(struct proc *p)
{
    80001622:	1101                	addi	sp,sp,-32
    80001624:	ec06                	sd	ra,24(sp)
    80001626:	e822                	sd	s0,16(sp)
    80001628:	e426                	sd	s1,8(sp)
    8000162a:	e04a                	sd	s2,0(sp)
    8000162c:	1000                	addi	s0,sp,32
    8000162e:	84aa                	mv	s1,a0
  int k;

  acquire(&p->lock);
    80001630:	59a040ef          	jal	80005bca <acquire>
  k = p->killed;
    80001634:	0284a903          	lw	s2,40(s1)
  release(&p->lock);
    80001638:	8526                	mv	a0,s1
    8000163a:	61c040ef          	jal	80005c56 <release>
  return k;
}
    8000163e:	854a                	mv	a0,s2
    80001640:	60e2                	ld	ra,24(sp)
    80001642:	6442                	ld	s0,16(sp)
    80001644:	64a2                	ld	s1,8(sp)
    80001646:	6902                	ld	s2,0(sp)
    80001648:	6105                	addi	sp,sp,32
    8000164a:	8082                	ret

000000008000164c <kwait>:
{
    8000164c:	715d                	addi	sp,sp,-80
    8000164e:	e486                	sd	ra,72(sp)
    80001650:	e0a2                	sd	s0,64(sp)
    80001652:	fc26                	sd	s1,56(sp)
    80001654:	f84a                	sd	s2,48(sp)
    80001656:	f44e                	sd	s3,40(sp)
    80001658:	f052                	sd	s4,32(sp)
    8000165a:	ec56                	sd	s5,24(sp)
    8000165c:	e85a                	sd	s6,16(sp)
    8000165e:	e45e                	sd	s7,8(sp)
    80001660:	e062                	sd	s8,0(sp)
    80001662:	0880                	addi	s0,sp,80
    80001664:	8b2a                	mv	s6,a0
  struct proc *p = myproc();
    80001666:	f34ff0ef          	jal	80000d9a <myproc>
    8000166a:	892a                	mv	s2,a0
  acquire(&wait_lock);
    8000166c:	00009517          	auipc	a0,0x9
    80001670:	cac50513          	addi	a0,a0,-852 # 8000a318 <wait_lock>
    80001674:	556040ef          	jal	80005bca <acquire>
    havekids = 0;
    80001678:	4c01                	li	s8,0
        if (pp->state == ZOMBIE) {
    8000167a:	4a15                	li	s4,5
        havekids = 1;
    8000167c:	4a85                	li	s5,1
    for (pp = proc; pp < &proc[NPROC]; pp++) {
    8000167e:	00011997          	auipc	s3,0x11
    80001682:	cb298993          	addi	s3,s3,-846 # 80012330 <tickslock>
    release(&wait_lock);
    80001686:	00009b97          	auipc	s7,0x9
    8000168a:	c92b8b93          	addi	s7,s7,-878 # 8000a318 <wait_lock>
    8000168e:	a84d                	j	80001740 <kwait+0xf4>
          pid = pp->pid;
    80001690:	0304a983          	lw	s3,48(s1)
          if (addr != 0 &&
    80001694:	000b0e63          	beqz	s6,800016b0 <kwait+0x64>
              copyout(p->pagetable, p->sz, addr, (char *)&pp->xstate,
    80001698:	4711                	li	a4,4
    8000169a:	02c48693          	addi	a3,s1,44
    8000169e:	865a                	mv	a2,s6
    800016a0:	04893583          	ld	a1,72(s2)
    800016a4:	05093503          	ld	a0,80(s2)
    800016a8:	b24ff0ef          	jal	800009cc <copyout>
          if (addr != 0 &&
    800016ac:	02054d63          	bltz	a0,800016e6 <kwait+0x9a>
          pp->parent = 0;
    800016b0:	0204bc23          	sd	zero,56(s1)
          freeproc(pp);
    800016b4:	8526                	mv	a0,s1
    800016b6:	8c1ff0ef          	jal	80000f76 <freeproc>
          release(&pp->lock);
    800016ba:	8526                	mv	a0,s1
    800016bc:	59a040ef          	jal	80005c56 <release>
          release(&wait_lock);
    800016c0:	00009517          	auipc	a0,0x9
    800016c4:	c5850513          	addi	a0,a0,-936 # 8000a318 <wait_lock>
    800016c8:	58e040ef          	jal	80005c56 <release>
}
    800016cc:	854e                	mv	a0,s3
    800016ce:	60a6                	ld	ra,72(sp)
    800016d0:	6406                	ld	s0,64(sp)
    800016d2:	74e2                	ld	s1,56(sp)
    800016d4:	7942                	ld	s2,48(sp)
    800016d6:	79a2                	ld	s3,40(sp)
    800016d8:	7a02                	ld	s4,32(sp)
    800016da:	6ae2                	ld	s5,24(sp)
    800016dc:	6b42                	ld	s6,16(sp)
    800016de:	6ba2                	ld	s7,8(sp)
    800016e0:	6c02                	ld	s8,0(sp)
    800016e2:	6161                	addi	sp,sp,80
    800016e4:	8082                	ret
            release(&pp->lock);
    800016e6:	8526                	mv	a0,s1
    800016e8:	56e040ef          	jal	80005c56 <release>
            release(&wait_lock);
    800016ec:	00009517          	auipc	a0,0x9
    800016f0:	c2c50513          	addi	a0,a0,-980 # 8000a318 <wait_lock>
    800016f4:	562040ef          	jal	80005c56 <release>
            return -1;
    800016f8:	59fd                	li	s3,-1
    800016fa:	bfc9                	j	800016cc <kwait+0x80>
    for (pp = proc; pp < &proc[NPROC]; pp++) {
    800016fc:	1f048493          	addi	s1,s1,496
    80001700:	03348063          	beq	s1,s3,80001720 <kwait+0xd4>
      if (pp->parent == p) {
    80001704:	7c9c                	ld	a5,56(s1)
    80001706:	ff279be3          	bne	a5,s2,800016fc <kwait+0xb0>
        acquire(&pp->lock);
    8000170a:	8526                	mv	a0,s1
    8000170c:	4be040ef          	jal	80005bca <acquire>
        if (pp->state == ZOMBIE) {
    80001710:	4c9c                	lw	a5,24(s1)
    80001712:	f7478fe3          	beq	a5,s4,80001690 <kwait+0x44>
        release(&pp->lock);
    80001716:	8526                	mv	a0,s1
    80001718:	53e040ef          	jal	80005c56 <release>
        havekids = 1;
    8000171c:	8756                	mv	a4,s5
    8000171e:	bff9                	j	800016fc <kwait+0xb0>
    if (!havekids || killed(p)) {
    80001720:	c715                	beqz	a4,8000174c <kwait+0x100>
    80001722:	854a                	mv	a0,s2
    80001724:	effff0ef          	jal	80001622 <killed>
    80001728:	e115                	bnez	a0,8000174c <kwait+0x100>
    sleep_prepare(p); //DOC: wait-sleep
    8000172a:	854a                	mv	a0,s2
    8000172c:	ca3ff0ef          	jal	800013ce <sleep_prepare>
    release(&wait_lock);
    80001730:	855e                	mv	a0,s7
    80001732:	524040ef          	jal	80005c56 <release>
    sleep();
    80001736:	cd5ff0ef          	jal	8000140a <sleep>
    acquire(&wait_lock);
    8000173a:	855e                	mv	a0,s7
    8000173c:	48e040ef          	jal	80005bca <acquire>
    havekids = 0;
    80001740:	8762                	mv	a4,s8
    for (pp = proc; pp < &proc[NPROC]; pp++) {
    80001742:	00009497          	auipc	s1,0x9
    80001746:	fee48493          	addi	s1,s1,-18 # 8000a730 <proc>
    8000174a:	bf6d                	j	80001704 <kwait+0xb8>
      release(&wait_lock);
    8000174c:	00009517          	auipc	a0,0x9
    80001750:	bcc50513          	addi	a0,a0,-1076 # 8000a318 <wait_lock>
    80001754:	502040ef          	jal	80005c56 <release>
      return -1;
    80001758:	59fd                	li	s3,-1
    8000175a:	bf8d                	j	800016cc <kwait+0x80>

000000008000175c <either_copyout>:
// Copy to either a user address, or kernel address,
// depending on usr_dst.
// Returns 0 on success, -1 on error.
int
either_copyout(int user_dst, uint64 dst, void *src, uint64 len)
{
    8000175c:	7179                	addi	sp,sp,-48
    8000175e:	f406                	sd	ra,40(sp)
    80001760:	f022                	sd	s0,32(sp)
    80001762:	ec26                	sd	s1,24(sp)
    80001764:	e84a                	sd	s2,16(sp)
    80001766:	e44e                	sd	s3,8(sp)
    80001768:	e052                	sd	s4,0(sp)
    8000176a:	1800                	addi	s0,sp,48
    8000176c:	84aa                	mv	s1,a0
    8000176e:	892e                	mv	s2,a1
    80001770:	89b2                	mv	s3,a2
    80001772:	8a36                	mv	s4,a3
  struct proc *p = myproc();
    80001774:	e26ff0ef          	jal	80000d9a <myproc>
  if (user_dst) {
    80001778:	c085                	beqz	s1,80001798 <either_copyout+0x3c>
    return copyout(p->pagetable, p->sz, dst, src, len);
    8000177a:	8752                	mv	a4,s4
    8000177c:	86ce                	mv	a3,s3
    8000177e:	864a                	mv	a2,s2
    80001780:	652c                	ld	a1,72(a0)
    80001782:	6928                	ld	a0,80(a0)
    80001784:	a48ff0ef          	jal	800009cc <copyout>
  } else {
    memmove((char *)dst, src, len);
    return 0;
  }
}
    80001788:	70a2                	ld	ra,40(sp)
    8000178a:	7402                	ld	s0,32(sp)
    8000178c:	64e2                	ld	s1,24(sp)
    8000178e:	6942                	ld	s2,16(sp)
    80001790:	69a2                	ld	s3,8(sp)
    80001792:	6a02                	ld	s4,0(sp)
    80001794:	6145                	addi	sp,sp,48
    80001796:	8082                	ret
    memmove((char *)dst, src, len);
    80001798:	000a061b          	sext.w	a2,s4
    8000179c:	85ce                	mv	a1,s3
    8000179e:	854a                	mv	a0,s2
    800017a0:	9f1fe0ef          	jal	80000190 <memmove>
    return 0;
    800017a4:	8526                	mv	a0,s1
    800017a6:	b7cd                	j	80001788 <either_copyout+0x2c>

00000000800017a8 <either_copyin>:
// Copy from either a user address, or kernel address,
// depending on usr_src.
// Returns 0 on success, -1 on error.
int
either_copyin(void *dst, int user_src, uint64 src, uint64 len)
{
    800017a8:	7179                	addi	sp,sp,-48
    800017aa:	f406                	sd	ra,40(sp)
    800017ac:	f022                	sd	s0,32(sp)
    800017ae:	ec26                	sd	s1,24(sp)
    800017b0:	e84a                	sd	s2,16(sp)
    800017b2:	e44e                	sd	s3,8(sp)
    800017b4:	e052                	sd	s4,0(sp)
    800017b6:	1800                	addi	s0,sp,48
    800017b8:	892a                	mv	s2,a0
    800017ba:	84ae                	mv	s1,a1
    800017bc:	89b2                	mv	s3,a2
    800017be:	8a36                	mv	s4,a3
  struct proc *p = myproc();
    800017c0:	ddaff0ef          	jal	80000d9a <myproc>
  if (user_src) {
    800017c4:	c085                	beqz	s1,800017e4 <either_copyin+0x3c>
    return copyin(p->pagetable, p->sz, dst, src, len);
    800017c6:	8752                	mv	a4,s4
    800017c8:	86ce                	mv	a3,s3
    800017ca:	864a                	mv	a2,s2
    800017cc:	652c                	ld	a1,72(a0)
    800017ce:	6928                	ld	a0,80(a0)
    800017d0:	af8ff0ef          	jal	80000ac8 <copyin>
  } else {
    memmove(dst, (char *)src, len);
    return 0;
  }
}
    800017d4:	70a2                	ld	ra,40(sp)
    800017d6:	7402                	ld	s0,32(sp)
    800017d8:	64e2                	ld	s1,24(sp)
    800017da:	6942                	ld	s2,16(sp)
    800017dc:	69a2                	ld	s3,8(sp)
    800017de:	6a02                	ld	s4,0(sp)
    800017e0:	6145                	addi	sp,sp,48
    800017e2:	8082                	ret
    memmove(dst, (char *)src, len);
    800017e4:	000a061b          	sext.w	a2,s4
    800017e8:	85ce                	mv	a1,s3
    800017ea:	854a                	mv	a0,s2
    800017ec:	9a5fe0ef          	jal	80000190 <memmove>
    return 0;
    800017f0:	8526                	mv	a0,s1
    800017f2:	b7cd                	j	800017d4 <either_copyin+0x2c>

00000000800017f4 <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
    800017f4:	715d                	addi	sp,sp,-80
    800017f6:	e486                	sd	ra,72(sp)
    800017f8:	e0a2                	sd	s0,64(sp)
    800017fa:	fc26                	sd	s1,56(sp)
    800017fc:	f84a                	sd	s2,48(sp)
    800017fe:	f44e                	sd	s3,40(sp)
    80001800:	f052                	sd	s4,32(sp)
    80001802:	ec56                	sd	s5,24(sp)
    80001804:	e85a                	sd	s6,16(sp)
    80001806:	e45e                	sd	s7,8(sp)
    80001808:	0880                	addi	s0,sp,80
    // clang-format on
  };
  struct proc *p;
  char *state;

  printk("\n");
    8000180a:	00006517          	auipc	a0,0x6
    8000180e:	80e50513          	addi	a0,a0,-2034 # 80007018 <etext+0x18>
    80001812:	665030ef          	jal	80005676 <printk>
  for (p = proc; p < &proc[NPROC]; p++) {
    80001816:	00009497          	auipc	s1,0x9
    8000181a:	0f648493          	addi	s1,s1,246 # 8000a90c <proc+0x1dc>
    8000181e:	00011917          	auipc	s2,0x11
    80001822:	cee90913          	addi	s2,s2,-786 # 8001250c <bcache+0x1c4>
    if (p->state == UNUSED)
      continue;
    if (p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80001826:	4b15                	li	s6,5
      state = states[p->state];
    else
      state = "???";
    80001828:	00006997          	auipc	s3,0x6
    8000182c:	9b098993          	addi	s3,s3,-1616 # 800071d8 <etext+0x1d8>
    printk("%d %s %s", p->pid, state, p->name);
    80001830:	00006a97          	auipc	s5,0x6
    80001834:	9b0a8a93          	addi	s5,s5,-1616 # 800071e0 <etext+0x1e0>
    printk("\n");
    80001838:	00005a17          	auipc	s4,0x5
    8000183c:	7e0a0a13          	addi	s4,s4,2016 # 80007018 <etext+0x18>
    if (p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80001840:	00006b97          	auipc	s7,0x6
    80001844:	f10b8b93          	addi	s7,s7,-240 # 80007750 <states.0>
    80001848:	a829                	j	80001862 <procdump+0x6e>
    printk("%d %s %s", p->pid, state, p->name);
    8000184a:	e546a583          	lw	a1,-428(a3)
    8000184e:	8556                	mv	a0,s5
    80001850:	627030ef          	jal	80005676 <printk>
    printk("\n");
    80001854:	8552                	mv	a0,s4
    80001856:	621030ef          	jal	80005676 <printk>
  for (p = proc; p < &proc[NPROC]; p++) {
    8000185a:	1f048493          	addi	s1,s1,496
    8000185e:	03248263          	beq	s1,s2,80001882 <procdump+0x8e>
    if (p->state == UNUSED)
    80001862:	86a6                	mv	a3,s1
    80001864:	e3c4a783          	lw	a5,-452(s1)
    80001868:	dbed                	beqz	a5,8000185a <procdump+0x66>
      state = "???";
    8000186a:	864e                	mv	a2,s3
    if (p->state >= 0 && p->state < NELEM(states) && states[p->state])
    8000186c:	fcfb6fe3          	bltu	s6,a5,8000184a <procdump+0x56>
    80001870:	02079713          	slli	a4,a5,0x20
    80001874:	01d75793          	srli	a5,a4,0x1d
    80001878:	97de                	add	a5,a5,s7
    8000187a:	6390                	ld	a2,0(a5)
    8000187c:	f679                	bnez	a2,8000184a <procdump+0x56>
      state = "???";
    8000187e:	864e                	mv	a2,s3
    80001880:	b7e9                	j	8000184a <procdump+0x56>
  }
}
    80001882:	60a6                	ld	ra,72(sp)
    80001884:	6406                	ld	s0,64(sp)
    80001886:	74e2                	ld	s1,56(sp)
    80001888:	7942                	ld	s2,48(sp)
    8000188a:	79a2                	ld	s3,40(sp)
    8000188c:	7a02                	ld	s4,32(sp)
    8000188e:	6ae2                	ld	s5,24(sp)
    80001890:	6b42                	ld	s6,16(sp)
    80001892:	6ba2                	ld	s7,8(sp)
    80001894:	6161                	addi	sp,sp,80
    80001896:	8082                	ret

0000000080001898 <swtch>:
# Save current registers in old. Load from new.	


.globl swtch
swtch:
        sd ra, 0(a0)
    80001898:	00153023          	sd	ra,0(a0)
        sd sp, 8(a0)
    8000189c:	00253423          	sd	sp,8(a0)
        sd s0, 16(a0)
    800018a0:	e900                	sd	s0,16(a0)
        sd s1, 24(a0)
    800018a2:	ed04                	sd	s1,24(a0)
        sd s2, 32(a0)
    800018a4:	03253023          	sd	s2,32(a0)
        sd s3, 40(a0)
    800018a8:	03353423          	sd	s3,40(a0)
        sd s4, 48(a0)
    800018ac:	03453823          	sd	s4,48(a0)
        sd s5, 56(a0)
    800018b0:	03553c23          	sd	s5,56(a0)
        sd s6, 64(a0)
    800018b4:	05653023          	sd	s6,64(a0)
        sd s7, 72(a0)
    800018b8:	05753423          	sd	s7,72(a0)
        sd s8, 80(a0)
    800018bc:	05853823          	sd	s8,80(a0)
        sd s9, 88(a0)
    800018c0:	05953c23          	sd	s9,88(a0)
        sd s10, 96(a0)
    800018c4:	07a53023          	sd	s10,96(a0)
        sd s11, 104(a0)
    800018c8:	07b53423          	sd	s11,104(a0)

        ld ra, 0(a1)
    800018cc:	0005b083          	ld	ra,0(a1)
        ld sp, 8(a1)
    800018d0:	0085b103          	ld	sp,8(a1)
        ld s0, 16(a1)
    800018d4:	6980                	ld	s0,16(a1)
        ld s1, 24(a1)
    800018d6:	6d84                	ld	s1,24(a1)
        ld s2, 32(a1)
    800018d8:	0205b903          	ld	s2,32(a1)
        ld s3, 40(a1)
    800018dc:	0285b983          	ld	s3,40(a1)
        ld s4, 48(a1)
    800018e0:	0305ba03          	ld	s4,48(a1)
        ld s5, 56(a1)
    800018e4:	0385ba83          	ld	s5,56(a1)
        ld s6, 64(a1)
    800018e8:	0405bb03          	ld	s6,64(a1)
        ld s7, 72(a1)
    800018ec:	0485bb83          	ld	s7,72(a1)
        ld s8, 80(a1)
    800018f0:	0505bc03          	ld	s8,80(a1)
        ld s9, 88(a1)
    800018f4:	0585bc83          	ld	s9,88(a1)
        ld s10, 96(a1)
    800018f8:	0605bd03          	ld	s10,96(a1)
        ld s11, 104(a1)
    800018fc:	0685bd83          	ld	s11,104(a1)
        
        ret
    80001900:	8082                	ret

0000000080001902 <trapinit>:

extern int devintr();

void
trapinit(void)
{
    80001902:	1141                	addi	sp,sp,-16
    80001904:	e406                	sd	ra,8(sp)
    80001906:	e022                	sd	s0,0(sp)
    80001908:	0800                	addi	s0,sp,16
  initlock(&tickslock, "time");
    8000190a:	00006597          	auipc	a1,0x6
    8000190e:	91658593          	addi	a1,a1,-1770 # 80007220 <etext+0x220>
    80001912:	00011517          	auipc	a0,0x11
    80001916:	a1e50513          	addi	a0,a0,-1506 # 80012330 <tickslock>
    8000191a:	23a040ef          	jal	80005b54 <initlock>
}
    8000191e:	60a2                	ld	ra,8(sp)
    80001920:	6402                	ld	s0,0(sp)
    80001922:	0141                	addi	sp,sp,16
    80001924:	8082                	ret

0000000080001926 <trapinithart>:

// set up to take exceptions and traps while in the kernel.
void
trapinithart(void)
{
    80001926:	1141                	addi	sp,sp,-16
    80001928:	e422                	sd	s0,8(sp)
    8000192a:	0800                	addi	s0,sp,16
  asm volatile("csrw stvec, %0" : : "r"(x));
    8000192c:	00003797          	auipc	a5,0x3
    80001930:	22478793          	addi	a5,a5,548 # 80004b50 <kernelvec>
    80001934:	10579073          	csrw	stvec,a5
  w_stvec((uint64)kernelvec);
}
    80001938:	6422                	ld	s0,8(sp)
    8000193a:	0141                	addi	sp,sp,16
    8000193c:	8082                	ret

000000008000193e <prepare_return>:
//
// set up trapframe and control registers for a return to user space
//
void
prepare_return(void)
{
    8000193e:	1141                	addi	sp,sp,-16
    80001940:	e406                	sd	ra,8(sp)
    80001942:	e022                	sd	s0,0(sp)
    80001944:	0800                	addi	s0,sp,16
  struct proc *p = myproc();
    80001946:	c54ff0ef          	jal	80000d9a <myproc>
  __asm__ __volatile__("csrc sstatus, %0" ::"rK"(x) : "memory");
    8000194a:	10017073          	csrci	sstatus,2
  // kerneltrap() to usertrap(). because a trap from kernel
  // code to usertrap would be a disaster, turn off interrupts.
  intr_off();

  // send syscalls, interrupts, and exceptions to uservec in trampoline.S
  uint64 trampoline_uservec = TRAMPOLINE + (uservec - trampoline);
    8000194e:	04000737          	lui	a4,0x4000
    80001952:	177d                	addi	a4,a4,-1 # 3ffffff <_entry-0x7c000001>
    80001954:	0732                	slli	a4,a4,0xc
    80001956:	00004797          	auipc	a5,0x4
    8000195a:	6aa78793          	addi	a5,a5,1706 # 80006000 <_trampoline>
    8000195e:	00004697          	auipc	a3,0x4
    80001962:	6a268693          	addi	a3,a3,1698 # 80006000 <_trampoline>
    80001966:	8f95                	sub	a5,a5,a3
    80001968:	97ba                	add	a5,a5,a4
  asm volatile("csrw stvec, %0" : : "r"(x));
    8000196a:	10579073          	csrw	stvec,a5
  w_stvec(trampoline_uservec);

  // set up trapframe values that uservec will need when
  // the process next traps into the kernel.
  p->trapframe->kernel_satp = r_satp();         // kernel page table
    8000196e:	6d3c                	ld	a5,88(a0)
  asm volatile("csrr %0, satp" : "=r"(x));
    80001970:	18002773          	csrr	a4,satp
    80001974:	e398                	sd	a4,0(a5)
  p->trapframe->kernel_sp = p->kstack + PGSIZE; // process's kernel stack
    80001976:	6d38                	ld	a4,88(a0)
    80001978:	613c                	ld	a5,64(a0)
    8000197a:	6685                	lui	a3,0x1
    8000197c:	97b6                	add	a5,a5,a3
    8000197e:	e71c                	sd	a5,8(a4)
  p->trapframe->kernel_trap = (uint64)usertrap;
    80001980:	6d3c                	ld	a5,88(a0)
    80001982:	00000717          	auipc	a4,0x0
    80001986:	0f870713          	addi	a4,a4,248 # 80001a7a <usertrap>
    8000198a:	eb98                	sd	a4,16(a5)
  p->trapframe->kernel_hartid = r_tp(); // hartid for cpuid()
    8000198c:	6d3c                	ld	a5,88(a0)
  asm volatile("mv %0, tp" : "=r"(x));
    8000198e:	8712                	mv	a4,tp
    80001990:	f398                	sd	a4,32(a5)
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80001992:	100027f3          	csrr	a5,sstatus
  // set up the registers that trampoline.S's sret will use
  // to get to user space.

  // set S Previous Privilege mode to User.
  unsigned long x = r_sstatus();
  x &= ~SSTATUS_SPP; // clear SPP to 0 for user mode
    80001996:	eff7f793          	andi	a5,a5,-257
  x |= SSTATUS_SPIE; // enable interrupts in user mode
    8000199a:	0207e793          	ori	a5,a5,32
  asm volatile("csrw sstatus, %0" : : "r"(x));
    8000199e:	10079073          	csrw	sstatus,a5
  w_sstatus(x);

  // set S Exception Program Counter to the saved user pc.
  w_sepc(p->trapframe->epc);
    800019a2:	6d3c                	ld	a5,88(a0)
  asm volatile("csrw sepc, %0" : : "r"(x));
    800019a4:	6f9c                	ld	a5,24(a5)
    800019a6:	14179073          	csrw	sepc,a5
}
    800019aa:	60a2                	ld	ra,8(sp)
    800019ac:	6402                	ld	s0,0(sp)
    800019ae:	0141                	addi	sp,sp,16
    800019b0:	8082                	ret

00000000800019b2 <clockintr>:
  w_sstatus(sstatus);
}

void
clockintr()
{
    800019b2:	1101                	addi	sp,sp,-32
    800019b4:	ec06                	sd	ra,24(sp)
    800019b6:	e822                	sd	s0,16(sp)
    800019b8:	1000                	addi	s0,sp,32
  if (cpuid() == 0) {
    800019ba:	bb4ff0ef          	jal	80000d6e <cpuid>
    800019be:	cd11                	beqz	a0,800019da <clockintr+0x28>
  asm volatile("csrr %0, time" : "=r"(x));
    800019c0:	c01027f3          	rdtime	a5
  }

  // ask for the next timer interrupt. this also clears
  // the interrupt request. 1000000 is about a tenth
  // of a second.
  w_stimecmp(r_time() + 1000000);
    800019c4:	000f4737          	lui	a4,0xf4
    800019c8:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x7ff0bdc0>
    800019cc:	97ba                	add	a5,a5,a4
  asm volatile("csrw 0x14d, %0" : : "r"(x));
    800019ce:	14d79073          	csrw	stimecmp,a5
}
    800019d2:	60e2                	ld	ra,24(sp)
    800019d4:	6442                	ld	s0,16(sp)
    800019d6:	6105                	addi	sp,sp,32
    800019d8:	8082                	ret
    800019da:	e426                	sd	s1,8(sp)
    acquire(&tickslock);
    800019dc:	00011497          	auipc	s1,0x11
    800019e0:	95448493          	addi	s1,s1,-1708 # 80012330 <tickslock>
    800019e4:	8526                	mv	a0,s1
    800019e6:	1e4040ef          	jal	80005bca <acquire>
    ticks++;
    800019ea:	00009517          	auipc	a0,0x9
    800019ee:	8de50513          	addi	a0,a0,-1826 # 8000a2c8 <ticks>
    800019f2:	411c                	lw	a5,0(a0)
    800019f4:	2785                	addiw	a5,a5,1
    800019f6:	c11c                	sw	a5,0(a0)
    wakeup(&ticks);
    800019f8:	a43ff0ef          	jal	8000143a <wakeup>
    release(&tickslock);
    800019fc:	8526                	mv	a0,s1
    800019fe:	258040ef          	jal	80005c56 <release>
    80001a02:	64a2                	ld	s1,8(sp)
    80001a04:	bf75                	j	800019c0 <clockintr+0xe>

0000000080001a06 <devintr>:
// returns 2 if timer interrupt,
// 1 if other device,
// 0 if not recognized.
int
devintr()
{
    80001a06:	1101                	addi	sp,sp,-32
    80001a08:	ec06                	sd	ra,24(sp)
    80001a0a:	e822                	sd	s0,16(sp)
    80001a0c:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, scause" : "=r"(x));
    80001a0e:	14202773          	csrr	a4,scause
  uint64 scause = r_scause();

  if (scause == 0x8000000000000009L) {
    80001a12:	57fd                	li	a5,-1
    80001a14:	17fe                	slli	a5,a5,0x3f
    80001a16:	07a5                	addi	a5,a5,9
    80001a18:	00f70c63          	beq	a4,a5,80001a30 <devintr+0x2a>
    // now allowed to interrupt again.
    if (irq)
      plic_complete(irq);

    return 1;
  } else if (scause == 0x8000000000000005L) {
    80001a1c:	57fd                	li	a5,-1
    80001a1e:	17fe                	slli	a5,a5,0x3f
    80001a20:	0795                	addi	a5,a5,5
    // timer interrupt.
    clockintr();
    return 2;
  } else {
    return 0;
    80001a22:	4501                	li	a0,0
  } else if (scause == 0x8000000000000005L) {
    80001a24:	04f70763          	beq	a4,a5,80001a72 <devintr+0x6c>
  }
}
    80001a28:	60e2                	ld	ra,24(sp)
    80001a2a:	6442                	ld	s0,16(sp)
    80001a2c:	6105                	addi	sp,sp,32
    80001a2e:	8082                	ret
    80001a30:	e426                	sd	s1,8(sp)
    int irq = plic_claim();
    80001a32:	1ca030ef          	jal	80004bfc <plic_claim>
    80001a36:	84aa                	mv	s1,a0
    if (irq == UART0_IRQ) {
    80001a38:	47a9                	li	a5,10
    80001a3a:	00f50963          	beq	a0,a5,80001a4c <devintr+0x46>
    } else if (irq == VIRTIO0_IRQ) {
    80001a3e:	4785                	li	a5,1
    80001a40:	00f50963          	beq	a0,a5,80001a52 <devintr+0x4c>
    return 1;
    80001a44:	4505                	li	a0,1
    } else if (irq) {
    80001a46:	e889                	bnez	s1,80001a58 <devintr+0x52>
    80001a48:	64a2                	ld	s1,8(sp)
    80001a4a:	bff9                	j	80001a28 <devintr+0x22>
      uartintr();
    80001a4c:	0ac040ef          	jal	80005af8 <uartintr>
    if (irq)
    80001a50:	a819                	j	80001a66 <devintr+0x60>
      virtio_disk_intr();
    80001a52:	68e030ef          	jal	800050e0 <virtio_disk_intr>
    if (irq)
    80001a56:	a801                	j	80001a66 <devintr+0x60>
      printk("unexpected interrupt irq=%d\n", irq);
    80001a58:	85a6                	mv	a1,s1
    80001a5a:	00005517          	auipc	a0,0x5
    80001a5e:	7ce50513          	addi	a0,a0,1998 # 80007228 <etext+0x228>
    80001a62:	415030ef          	jal	80005676 <printk>
      plic_complete(irq);
    80001a66:	8526                	mv	a0,s1
    80001a68:	1b4030ef          	jal	80004c1c <plic_complete>
    return 1;
    80001a6c:	4505                	li	a0,1
    80001a6e:	64a2                	ld	s1,8(sp)
    80001a70:	bf65                	j	80001a28 <devintr+0x22>
    clockintr();
    80001a72:	f41ff0ef          	jal	800019b2 <clockintr>
    return 2;
    80001a76:	4509                	li	a0,2
    80001a78:	bf45                	j	80001a28 <devintr+0x22>

0000000080001a7a <usertrap>:
{
    80001a7a:	1101                	addi	sp,sp,-32
    80001a7c:	ec06                	sd	ra,24(sp)
    80001a7e:	e822                	sd	s0,16(sp)
    80001a80:	e426                	sd	s1,8(sp)
    80001a82:	e04a                	sd	s2,0(sp)
    80001a84:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80001a86:	100027f3          	csrr	a5,sstatus
  if ((r_sstatus() & SSTATUS_SPP) != 0)
    80001a8a:	1007f793          	andi	a5,a5,256
    80001a8e:	eba5                	bnez	a5,80001afe <usertrap+0x84>
  asm volatile("csrw stvec, %0" : : "r"(x));
    80001a90:	00003797          	auipc	a5,0x3
    80001a94:	0c078793          	addi	a5,a5,192 # 80004b50 <kernelvec>
    80001a98:	10579073          	csrw	stvec,a5
  struct proc *p = myproc();
    80001a9c:	afeff0ef          	jal	80000d9a <myproc>
    80001aa0:	84aa                	mv	s1,a0
  p->trapframe->epc = r_sepc();
    80001aa2:	6d3c                	ld	a5,88(a0)
  asm volatile("csrr %0, sepc" : "=r"(x));
    80001aa4:	14102773          	csrr	a4,sepc
    80001aa8:	ef98                	sd	a4,24(a5)
  asm volatile("csrr %0, scause" : "=r"(x));
    80001aaa:	14202773          	csrr	a4,scause
  if (r_scause() == 8) {
    80001aae:	47a1                	li	a5,8
    80001ab0:	04f70d63          	beq	a4,a5,80001b0a <usertrap+0x90>
  } else if ((which_dev = devintr()) != 0) {
    80001ab4:	f53ff0ef          	jal	80001a06 <devintr>
    80001ab8:	892a                	mv	s2,a0
    80001aba:	e54d                	bnez	a0,80001b64 <usertrap+0xea>
    80001abc:	14202773          	csrr	a4,scause
  } else if ((r_scause() == 15 || r_scause() == 13) &&
    80001ac0:	47bd                	li	a5,15
    80001ac2:	08f70463          	beq	a4,a5,80001b4a <usertrap+0xd0>
    80001ac6:	14202773          	csrr	a4,scause
    80001aca:	47b5                	li	a5,13
    80001acc:	06f70f63          	beq	a4,a5,80001b4a <usertrap+0xd0>
    80001ad0:	142025f3          	csrr	a1,scause
    printk("usertrap(): unexpected scause 0x%lx pid=%d\n", r_scause(), p->pid);
    80001ad4:	5890                	lw	a2,48(s1)
    80001ad6:	00005517          	auipc	a0,0x5
    80001ada:	79250513          	addi	a0,a0,1938 # 80007268 <etext+0x268>
    80001ade:	399030ef          	jal	80005676 <printk>
  asm volatile("csrr %0, sepc" : "=r"(x));
    80001ae2:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r"(x));
    80001ae6:	14302673          	csrr	a2,stval
    printk("            sepc=0x%lx stval=0x%lx\n", r_sepc(), r_stval());
    80001aea:	00005517          	auipc	a0,0x5
    80001aee:	7ae50513          	addi	a0,a0,1966 # 80007298 <etext+0x298>
    80001af2:	385030ef          	jal	80005676 <printk>
    setkilled(p);
    80001af6:	8526                	mv	a0,s1
    80001af8:	b07ff0ef          	jal	800015fe <setkilled>
    80001afc:	a015                	j	80001b20 <usertrap+0xa6>
    panic("usertrap: not from user mode");
    80001afe:	00005517          	auipc	a0,0x5
    80001b02:	74a50513          	addi	a0,a0,1866 # 80007248 <etext+0x248>
    80001b06:	657030ef          	jal	8000595c <panic>
    if (killed(p))
    80001b0a:	b19ff0ef          	jal	80001622 <killed>
    80001b0e:	e915                	bnez	a0,80001b42 <usertrap+0xc8>
    p->trapframe->epc += 4;
    80001b10:	6cb8                	ld	a4,88(s1)
    80001b12:	6f1c                	ld	a5,24(a4)
    80001b14:	0791                	addi	a5,a5,4
    80001b16:	ef1c                	sd	a5,24(a4)
  __asm__ __volatile__("csrs sstatus, %0" ::"rK"(x) : "memory");
    80001b18:	10016073          	csrsi	sstatus,2
    syscall();
    80001b1c:	24a000ef          	jal	80001d66 <syscall>
  if (killed(p))
    80001b20:	8526                	mv	a0,s1
    80001b22:	b01ff0ef          	jal	80001622 <killed>
    80001b26:	e521                	bnez	a0,80001b6e <usertrap+0xf4>
  prepare_return();
    80001b28:	e17ff0ef          	jal	8000193e <prepare_return>
  uint64 satp = MAKE_SATP(p->pagetable);
    80001b2c:	68a8                	ld	a0,80(s1)
    80001b2e:	8131                	srli	a0,a0,0xc
    80001b30:	57fd                	li	a5,-1
    80001b32:	17fe                	slli	a5,a5,0x3f
    80001b34:	8d5d                	or	a0,a0,a5
}
    80001b36:	60e2                	ld	ra,24(sp)
    80001b38:	6442                	ld	s0,16(sp)
    80001b3a:	64a2                	ld	s1,8(sp)
    80001b3c:	6902                	ld	s2,0(sp)
    80001b3e:	6105                	addi	sp,sp,32
    80001b40:	8082                	ret
      kexit(-1);
    80001b42:	557d                	li	a0,-1
    80001b44:	9b3ff0ef          	jal	800014f6 <kexit>
    80001b48:	b7e1                	j	80001b10 <usertrap+0x96>
  asm volatile("csrr %0, stval" : "=r"(x));
    80001b4a:	14302673          	csrr	a2,stval
  asm volatile("csrr %0, scause" : "=r"(x));
    80001b4e:	142026f3          	csrr	a3,scause
             vmfault(p->pagetable, p->sz, r_stval(),
    80001b52:	16cd                	addi	a3,a3,-13 # ff3 <_entry-0x7ffff00d>
    80001b54:	0016b693          	seqz	a3,a3
    80001b58:	64ac                	ld	a1,72(s1)
    80001b5a:	68a8                	ld	a0,80(s1)
    80001b5c:	df5fe0ef          	jal	80000950 <vmfault>
  } else if ((r_scause() == 15 || r_scause() == 13) &&
    80001b60:	f161                	bnez	a0,80001b20 <usertrap+0xa6>
    80001b62:	b7bd                	j	80001ad0 <usertrap+0x56>
  if (killed(p))
    80001b64:	8526                	mv	a0,s1
    80001b66:	abdff0ef          	jal	80001622 <killed>
    80001b6a:	c511                	beqz	a0,80001b76 <usertrap+0xfc>
    80001b6c:	a011                	j	80001b70 <usertrap+0xf6>
    80001b6e:	4901                	li	s2,0
    kexit(-1);
    80001b70:	557d                	li	a0,-1
    80001b72:	985ff0ef          	jal	800014f6 <kexit>
  if (which_dev == 2)
    80001b76:	4789                	li	a5,2
    80001b78:	faf918e3          	bne	s2,a5,80001b28 <usertrap+0xae>
    yield();
    80001b7c:	827ff0ef          	jal	800013a2 <yield>
    80001b80:	b765                	j	80001b28 <usertrap+0xae>

0000000080001b82 <kerneltrap>:
{
    80001b82:	7179                	addi	sp,sp,-48
    80001b84:	f406                	sd	ra,40(sp)
    80001b86:	f022                	sd	s0,32(sp)
    80001b88:	ec26                	sd	s1,24(sp)
    80001b8a:	e84a                	sd	s2,16(sp)
    80001b8c:	e44e                	sd	s3,8(sp)
    80001b8e:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r"(x));
    80001b90:	14102973          	csrr	s2,sepc
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80001b94:	100024f3          	csrr	s1,sstatus
  asm volatile("csrr %0, scause" : "=r"(x));
    80001b98:	142029f3          	csrr	s3,scause
  if ((sstatus & SSTATUS_SPP) == 0)
    80001b9c:	1004f793          	andi	a5,s1,256
    80001ba0:	c795                	beqz	a5,80001bcc <kerneltrap+0x4a>
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80001ba2:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80001ba6:	8b89                	andi	a5,a5,2
  if (intr_get() != 0)
    80001ba8:	eb85                	bnez	a5,80001bd8 <kerneltrap+0x56>
  if ((which_dev = devintr()) == 0) {
    80001baa:	e5dff0ef          	jal	80001a06 <devintr>
    80001bae:	c91d                	beqz	a0,80001be4 <kerneltrap+0x62>
  if (which_dev == 2 && myproc() != 0)
    80001bb0:	4789                	li	a5,2
    80001bb2:	04f50a63          	beq	a0,a5,80001c06 <kerneltrap+0x84>
  asm volatile("csrw sepc, %0" : : "r"(x));
    80001bb6:	14191073          	csrw	sepc,s2
  asm volatile("csrw sstatus, %0" : : "r"(x));
    80001bba:	10049073          	csrw	sstatus,s1
}
    80001bbe:	70a2                	ld	ra,40(sp)
    80001bc0:	7402                	ld	s0,32(sp)
    80001bc2:	64e2                	ld	s1,24(sp)
    80001bc4:	6942                	ld	s2,16(sp)
    80001bc6:	69a2                	ld	s3,8(sp)
    80001bc8:	6145                	addi	sp,sp,48
    80001bca:	8082                	ret
    panic("kerneltrap: not from supervisor mode");
    80001bcc:	00005517          	auipc	a0,0x5
    80001bd0:	6f450513          	addi	a0,a0,1780 # 800072c0 <etext+0x2c0>
    80001bd4:	589030ef          	jal	8000595c <panic>
    panic("kerneltrap: interrupts enabled");
    80001bd8:	00005517          	auipc	a0,0x5
    80001bdc:	71050513          	addi	a0,a0,1808 # 800072e8 <etext+0x2e8>
    80001be0:	57d030ef          	jal	8000595c <panic>
  asm volatile("csrr %0, sepc" : "=r"(x));
    80001be4:	14102673          	csrr	a2,sepc
  asm volatile("csrr %0, stval" : "=r"(x));
    80001be8:	143026f3          	csrr	a3,stval
    printk("scause=0x%lx sepc=0x%lx stval=0x%lx\n", scause, r_sepc(),
    80001bec:	85ce                	mv	a1,s3
    80001bee:	00005517          	auipc	a0,0x5
    80001bf2:	71a50513          	addi	a0,a0,1818 # 80007308 <etext+0x308>
    80001bf6:	281030ef          	jal	80005676 <printk>
    panic("kerneltrap");
    80001bfa:	00005517          	auipc	a0,0x5
    80001bfe:	73650513          	addi	a0,a0,1846 # 80007330 <etext+0x330>
    80001c02:	55b030ef          	jal	8000595c <panic>
  if (which_dev == 2 && myproc() != 0)
    80001c06:	994ff0ef          	jal	80000d9a <myproc>
    80001c0a:	d555                	beqz	a0,80001bb6 <kerneltrap+0x34>
    yield();
    80001c0c:	f96ff0ef          	jal	800013a2 <yield>
    80001c10:	b75d                	j	80001bb6 <kerneltrap+0x34>

0000000080001c12 <argraw>:
  return strlen(buf);
}

static uint64
argraw(int n)
{
    80001c12:	1101                	addi	sp,sp,-32
    80001c14:	ec06                	sd	ra,24(sp)
    80001c16:	e822                	sd	s0,16(sp)
    80001c18:	e426                	sd	s1,8(sp)
    80001c1a:	1000                	addi	s0,sp,32
    80001c1c:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80001c1e:	97cff0ef          	jal	80000d9a <myproc>
  switch (n) {
    80001c22:	4795                	li	a5,5
    80001c24:	0497e163          	bltu	a5,s1,80001c66 <argraw+0x54>
    80001c28:	048a                	slli	s1,s1,0x2
    80001c2a:	00006717          	auipc	a4,0x6
    80001c2e:	b5670713          	addi	a4,a4,-1194 # 80007780 <states.0+0x30>
    80001c32:	94ba                	add	s1,s1,a4
    80001c34:	409c                	lw	a5,0(s1)
    80001c36:	97ba                	add	a5,a5,a4
    80001c38:	8782                	jr	a5
  case 0:
    return p->trapframe->a0;
    80001c3a:	6d3c                	ld	a5,88(a0)
    80001c3c:	7ba8                	ld	a0,112(a5)
  case 5:
    return p->trapframe->a5;
  }
  panic("argraw");
  return -1;
}
    80001c3e:	60e2                	ld	ra,24(sp)
    80001c40:	6442                	ld	s0,16(sp)
    80001c42:	64a2                	ld	s1,8(sp)
    80001c44:	6105                	addi	sp,sp,32
    80001c46:	8082                	ret
    return p->trapframe->a1;
    80001c48:	6d3c                	ld	a5,88(a0)
    80001c4a:	7fa8                	ld	a0,120(a5)
    80001c4c:	bfcd                	j	80001c3e <argraw+0x2c>
    return p->trapframe->a2;
    80001c4e:	6d3c                	ld	a5,88(a0)
    80001c50:	63c8                	ld	a0,128(a5)
    80001c52:	b7f5                	j	80001c3e <argraw+0x2c>
    return p->trapframe->a3;
    80001c54:	6d3c                	ld	a5,88(a0)
    80001c56:	67c8                	ld	a0,136(a5)
    80001c58:	b7dd                	j	80001c3e <argraw+0x2c>
    return p->trapframe->a4;
    80001c5a:	6d3c                	ld	a5,88(a0)
    80001c5c:	6bc8                	ld	a0,144(a5)
    80001c5e:	b7c5                	j	80001c3e <argraw+0x2c>
    return p->trapframe->a5;
    80001c60:	6d3c                	ld	a5,88(a0)
    80001c62:	6fc8                	ld	a0,152(a5)
    80001c64:	bfe9                	j	80001c3e <argraw+0x2c>
  panic("argraw");
    80001c66:	00005517          	auipc	a0,0x5
    80001c6a:	6da50513          	addi	a0,a0,1754 # 80007340 <etext+0x340>
    80001c6e:	4ef030ef          	jal	8000595c <panic>

0000000080001c72 <fetchaddr>:
{
    80001c72:	1101                	addi	sp,sp,-32
    80001c74:	ec06                	sd	ra,24(sp)
    80001c76:	e822                	sd	s0,16(sp)
    80001c78:	e426                	sd	s1,8(sp)
    80001c7a:	e04a                	sd	s2,0(sp)
    80001c7c:	1000                	addi	s0,sp,32
    80001c7e:	84aa                	mv	s1,a0
    80001c80:	892e                	mv	s2,a1
  struct proc *p = myproc();
    80001c82:	918ff0ef          	jal	80000d9a <myproc>
  if (addr >= p->sz ||
    80001c86:	652c                	ld	a1,72(a0)
    80001c88:	02b4f663          	bgeu	s1,a1,80001cb4 <fetchaddr+0x42>
      addr + sizeof(uint64) > p->sz) // both tests needed, in case of overflow
    80001c8c:	00848793          	addi	a5,s1,8
  if (addr >= p->sz ||
    80001c90:	02f5e463          	bltu	a1,a5,80001cb8 <fetchaddr+0x46>
  if (copyin(p->pagetable, p->sz, (char *)ip, addr, sizeof(*ip)) != 0)
    80001c94:	4721                	li	a4,8
    80001c96:	86a6                	mv	a3,s1
    80001c98:	864a                	mv	a2,s2
    80001c9a:	6928                	ld	a0,80(a0)
    80001c9c:	e2dfe0ef          	jal	80000ac8 <copyin>
    80001ca0:	00a03533          	snez	a0,a0
    80001ca4:	40a00533          	neg	a0,a0
}
    80001ca8:	60e2                	ld	ra,24(sp)
    80001caa:	6442                	ld	s0,16(sp)
    80001cac:	64a2                	ld	s1,8(sp)
    80001cae:	6902                	ld	s2,0(sp)
    80001cb0:	6105                	addi	sp,sp,32
    80001cb2:	8082                	ret
    return -1;
    80001cb4:	557d                	li	a0,-1
    80001cb6:	bfcd                	j	80001ca8 <fetchaddr+0x36>
    80001cb8:	557d                	li	a0,-1
    80001cba:	b7fd                	j	80001ca8 <fetchaddr+0x36>

0000000080001cbc <fetchstr>:
{
    80001cbc:	7179                	addi	sp,sp,-48
    80001cbe:	f406                	sd	ra,40(sp)
    80001cc0:	f022                	sd	s0,32(sp)
    80001cc2:	ec26                	sd	s1,24(sp)
    80001cc4:	e84a                	sd	s2,16(sp)
    80001cc6:	e44e                	sd	s3,8(sp)
    80001cc8:	1800                	addi	s0,sp,48
    80001cca:	892a                	mv	s2,a0
    80001ccc:	84ae                	mv	s1,a1
    80001cce:	89b2                	mv	s3,a2
  struct proc *p = myproc();
    80001cd0:	8caff0ef          	jal	80000d9a <myproc>
  if (copyinstr(p->pagetable, p->sz, buf, addr, max) < 0)
    80001cd4:	874e                	mv	a4,s3
    80001cd6:	86ca                	mv	a3,s2
    80001cd8:	8626                	mv	a2,s1
    80001cda:	652c                	ld	a1,72(a0)
    80001cdc:	6928                	ld	a0,80(a0)
    80001cde:	e81fe0ef          	jal	80000b5e <copyinstr>
    80001ce2:	00054c63          	bltz	a0,80001cfa <fetchstr+0x3e>
  return strlen(buf);
    80001ce6:	8526                	mv	a0,s1
    80001ce8:	dbcfe0ef          	jal	800002a4 <strlen>
}
    80001cec:	70a2                	ld	ra,40(sp)
    80001cee:	7402                	ld	s0,32(sp)
    80001cf0:	64e2                	ld	s1,24(sp)
    80001cf2:	6942                	ld	s2,16(sp)
    80001cf4:	69a2                	ld	s3,8(sp)
    80001cf6:	6145                	addi	sp,sp,48
    80001cf8:	8082                	ret
    return -1;
    80001cfa:	557d                	li	a0,-1
    80001cfc:	bfc5                	j	80001cec <fetchstr+0x30>

0000000080001cfe <argint>:

// Fetch the nth 32-bit system call argument.
void
argint(int n, int *ip)
{
    80001cfe:	1101                	addi	sp,sp,-32
    80001d00:	ec06                	sd	ra,24(sp)
    80001d02:	e822                	sd	s0,16(sp)
    80001d04:	e426                	sd	s1,8(sp)
    80001d06:	1000                	addi	s0,sp,32
    80001d08:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80001d0a:	f09ff0ef          	jal	80001c12 <argraw>
    80001d0e:	c088                	sw	a0,0(s1)
}
    80001d10:	60e2                	ld	ra,24(sp)
    80001d12:	6442                	ld	s0,16(sp)
    80001d14:	64a2                	ld	s1,8(sp)
    80001d16:	6105                	addi	sp,sp,32
    80001d18:	8082                	ret

0000000080001d1a <argaddr>:
// Retrieve an argument as a pointer.
// Doesn't check for legality, since
// copyin/copyout will do that.
void
argaddr(int n, uint64 *ip)
{
    80001d1a:	1101                	addi	sp,sp,-32
    80001d1c:	ec06                	sd	ra,24(sp)
    80001d1e:	e822                	sd	s0,16(sp)
    80001d20:	e426                	sd	s1,8(sp)
    80001d22:	1000                	addi	s0,sp,32
    80001d24:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80001d26:	eedff0ef          	jal	80001c12 <argraw>
    80001d2a:	e088                	sd	a0,0(s1)
}
    80001d2c:	60e2                	ld	ra,24(sp)
    80001d2e:	6442                	ld	s0,16(sp)
    80001d30:	64a2                	ld	s1,8(sp)
    80001d32:	6105                	addi	sp,sp,32
    80001d34:	8082                	ret

0000000080001d36 <argstr>:
// Fetch the nth word-sized system call argument as a null-terminated string.
// Copies into buf, at most max.
// Returns string length if OK (not including nul), -1 if error.
int
argstr(int n, char *buf, int max)
{
    80001d36:	7179                	addi	sp,sp,-48
    80001d38:	f406                	sd	ra,40(sp)
    80001d3a:	f022                	sd	s0,32(sp)
    80001d3c:	ec26                	sd	s1,24(sp)
    80001d3e:	e84a                	sd	s2,16(sp)
    80001d40:	1800                	addi	s0,sp,48
    80001d42:	84ae                	mv	s1,a1
    80001d44:	8932                	mv	s2,a2
  uint64 addr;
  argaddr(n, &addr);
    80001d46:	fd840593          	addi	a1,s0,-40
    80001d4a:	fd1ff0ef          	jal	80001d1a <argaddr>
  return fetchstr(addr, buf, max);
    80001d4e:	864a                	mv	a2,s2
    80001d50:	85a6                	mv	a1,s1
    80001d52:	fd843503          	ld	a0,-40(s0)
    80001d56:	f67ff0ef          	jal	80001cbc <fetchstr>
}
    80001d5a:	70a2                	ld	ra,40(sp)
    80001d5c:	7402                	ld	s0,32(sp)
    80001d5e:	64e2                	ld	s1,24(sp)
    80001d60:	6942                	ld	s2,16(sp)
    80001d62:	6145                	addi	sp,sp,48
    80001d64:	8082                	ret

0000000080001d66 <syscall>:
  // clang-format on
};

void
syscall(void)
{
    80001d66:	7171                	addi	sp,sp,-176
    80001d68:	f506                	sd	ra,168(sp)
    80001d6a:	f122                	sd	s0,160(sp)
    80001d6c:	ed26                	sd	s1,152(sp)
    80001d6e:	1900                	addi	s0,sp,176
  int num;
  struct proc *p = myproc();
    80001d70:	82aff0ef          	jal	80000d9a <myproc>
    80001d74:	84aa                	mv	s1,a0

  num = *(volatile int *)0;
    80001d76:	00002783          	lw	a5,0(zero) # 0 <_entry-0x80000000>
    80001d7a:	0007869b          	sext.w	a3,a5
  if (num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    80001d7e:	37fd                	addiw	a5,a5,-1
    80001d80:	4759                	li	a4,22
    80001d82:	08f76a63          	bltu	a4,a5,80001e16 <syscall+0xb0>
    80001d86:	e94a                	sd	s2,144(sp)
    80001d88:	00369713          	slli	a4,a3,0x3
    80001d8c:	00006797          	auipc	a5,0x6
    80001d90:	a0c78793          	addi	a5,a5,-1524 # 80007798 <syscalls>
    80001d94:	97ba                	add	a5,a5,a4
    80001d96:	0007b903          	ld	s2,0(a5)
    80001d9a:	06090d63          	beqz	s2,80001e14 <syscall+0xae>
    // Use num to lookup the system call function for num, call it,
    // and store its return value in p->trapframe->a0
    if (num < 32 && (p->sandbox_mask & (1U << num))) {
    80001d9e:	4705                	li	a4,1
    80001da0:	00d7173b          	sllw	a4,a4,a3
    80001da4:	15852783          	lw	a5,344(a0)
    80001da8:	8ff9                	and	a5,a5,a4
    80001daa:	2781                	sext.w	a5,a5
    80001dac:	cbb9                	beqz	a5,80001e02 <syscall+0x9c>
      char path[MAXPATH];
      // Only pathname-based calls have an exception. Copy from user memory;
      // invalid or unterminated strings must never bypass the restriction.
      if ((num != SYS_open && num != SYS_exec) ||
    80001dae:	9add                	andi	a3,a3,-9
    80001db0:	479d                	li	a5,7
    80001db2:	00f68763          	beq	a3,a5,80001dc0 <syscall+0x5a>
          strncmp(p->sandbox_path, "-", MAXPATH) == 0 ||
          argstr(0, path, sizeof(path)) < 0 ||
          strncmp(path, p->sandbox_path, MAXPATH) != 0) {
        p->trapframe->a0 = -1;
    80001db6:	6cbc                	ld	a5,88(s1)
    80001db8:	577d                	li	a4,-1
    80001dba:	fbb8                	sd	a4,112(a5)
        return;
    80001dbc:	694a                	ld	s2,144(sp)
    80001dbe:	a885                	j	80001e2e <syscall+0xc8>
    80001dc0:	e54e                	sd	s3,136(sp)
          strncmp(p->sandbox_path, "-", MAXPATH) == 0 ||
    80001dc2:	15c50993          	addi	s3,a0,348
    80001dc6:	08000613          	li	a2,128
    80001dca:	00005597          	auipc	a1,0x5
    80001dce:	57e58593          	addi	a1,a1,1406 # 80007348 <etext+0x348>
    80001dd2:	854e                	mv	a0,s3
    80001dd4:	c2cfe0ef          	jal	80000200 <strncmp>
      if ((num != SYS_open && num != SYS_exec) ||
    80001dd8:	e119                	bnez	a0,80001dde <syscall+0x78>
    80001dda:	69aa                	ld	s3,136(sp)
    80001ddc:	bfe9                	j	80001db6 <syscall+0x50>
          argstr(0, path, sizeof(path)) < 0 ||
    80001dde:	08000613          	li	a2,128
    80001de2:	f5040593          	addi	a1,s0,-176
    80001de6:	4501                	li	a0,0
    80001de8:	f4fff0ef          	jal	80001d36 <argstr>
          strncmp(p->sandbox_path, "-", MAXPATH) == 0 ||
    80001dec:	02054263          	bltz	a0,80001e10 <syscall+0xaa>
          strncmp(path, p->sandbox_path, MAXPATH) != 0) {
    80001df0:	08000613          	li	a2,128
    80001df4:	85ce                	mv	a1,s3
    80001df6:	f5040513          	addi	a0,s0,-176
    80001dfa:	c06fe0ef          	jal	80000200 <strncmp>
          argstr(0, path, sizeof(path)) < 0 ||
    80001dfe:	e519                	bnez	a0,80001e0c <syscall+0xa6>
    80001e00:	69aa                	ld	s3,136(sp)
      }
    }
    p->trapframe->a0 = syscalls[num]();
    80001e02:	6ca4                	ld	s1,88(s1)
    80001e04:	9902                	jalr	s2
    80001e06:	f8a8                	sd	a0,112(s1)
    80001e08:	694a                	ld	s2,144(sp)
    80001e0a:	a015                	j	80001e2e <syscall+0xc8>
    80001e0c:	69aa                	ld	s3,136(sp)
    80001e0e:	b765                	j	80001db6 <syscall+0x50>
    80001e10:	69aa                	ld	s3,136(sp)
    80001e12:	b755                	j	80001db6 <syscall+0x50>
    80001e14:	694a                	ld	s2,144(sp)
  } else {
    printk("%d %s: unknown sys call %d\n", p->pid, p->name, num);
    80001e16:	1dc48613          	addi	a2,s1,476
    80001e1a:	588c                	lw	a1,48(s1)
    80001e1c:	00005517          	auipc	a0,0x5
    80001e20:	53450513          	addi	a0,a0,1332 # 80007350 <etext+0x350>
    80001e24:	053030ef          	jal	80005676 <printk>
    p->trapframe->a0 = -1;
    80001e28:	6cbc                	ld	a5,88(s1)
    80001e2a:	577d                	li	a4,-1
    80001e2c:	fbb8                	sd	a4,112(a5)
  }
}
    80001e2e:	70aa                	ld	ra,168(sp)
    80001e30:	740a                	ld	s0,160(sp)
    80001e32:	64ea                	ld	s1,152(sp)
    80001e34:	614d                	addi	sp,sp,176
    80001e36:	8082                	ret

0000000080001e38 <sys_exit>:
#include "vm.h"
#include "syscall.h"

uint64
sys_exit(void)
{
    80001e38:	1101                	addi	sp,sp,-32
    80001e3a:	ec06                	sd	ra,24(sp)
    80001e3c:	e822                	sd	s0,16(sp)
    80001e3e:	1000                	addi	s0,sp,32
  int n;
  argint(0, &n);
    80001e40:	fec40593          	addi	a1,s0,-20
    80001e44:	4501                	li	a0,0
    80001e46:	eb9ff0ef          	jal	80001cfe <argint>
  kexit(n);
    80001e4a:	fec42503          	lw	a0,-20(s0)
    80001e4e:	ea8ff0ef          	jal	800014f6 <kexit>
  return 0; // not reached
}
    80001e52:	4501                	li	a0,0
    80001e54:	60e2                	ld	ra,24(sp)
    80001e56:	6442                	ld	s0,16(sp)
    80001e58:	6105                	addi	sp,sp,32
    80001e5a:	8082                	ret

0000000080001e5c <sys_getpid>:

uint64
sys_getpid(void)
{
    80001e5c:	1141                	addi	sp,sp,-16
    80001e5e:	e406                	sd	ra,8(sp)
    80001e60:	e022                	sd	s0,0(sp)
    80001e62:	0800                	addi	s0,sp,16
  return myproc()->pid;
    80001e64:	f37fe0ef          	jal	80000d9a <myproc>
}
    80001e68:	5908                	lw	a0,48(a0)
    80001e6a:	60a2                	ld	ra,8(sp)
    80001e6c:	6402                	ld	s0,0(sp)
    80001e6e:	0141                	addi	sp,sp,16
    80001e70:	8082                	ret

0000000080001e72 <sys_fork>:

uint64
sys_fork(void)
{
    80001e72:	1141                	addi	sp,sp,-16
    80001e74:	e406                	sd	ra,8(sp)
    80001e76:	e022                	sd	s0,0(sp)
    80001e78:	0800                	addi	s0,sp,16
  return kfork();
    80001e7a:	a94ff0ef          	jal	8000110e <kfork>
}
    80001e7e:	60a2                	ld	ra,8(sp)
    80001e80:	6402                	ld	s0,0(sp)
    80001e82:	0141                	addi	sp,sp,16
    80001e84:	8082                	ret

0000000080001e86 <sys_wait>:

uint64
sys_wait(void)
{
    80001e86:	1101                	addi	sp,sp,-32
    80001e88:	ec06                	sd	ra,24(sp)
    80001e8a:	e822                	sd	s0,16(sp)
    80001e8c:	1000                	addi	s0,sp,32
  uint64 p;
  argaddr(0, &p);
    80001e8e:	fe840593          	addi	a1,s0,-24
    80001e92:	4501                	li	a0,0
    80001e94:	e87ff0ef          	jal	80001d1a <argaddr>
  return kwait(p);
    80001e98:	fe843503          	ld	a0,-24(s0)
    80001e9c:	fb0ff0ef          	jal	8000164c <kwait>
}
    80001ea0:	60e2                	ld	ra,24(sp)
    80001ea2:	6442                	ld	s0,16(sp)
    80001ea4:	6105                	addi	sp,sp,32
    80001ea6:	8082                	ret

0000000080001ea8 <sys_sbrk>:

uint64
sys_sbrk(void)
{
    80001ea8:	7179                	addi	sp,sp,-48
    80001eaa:	f406                	sd	ra,40(sp)
    80001eac:	f022                	sd	s0,32(sp)
    80001eae:	ec26                	sd	s1,24(sp)
    80001eb0:	1800                	addi	s0,sp,48
  uint64 addr;
  int t;
  int n;

  argint(0, &n);
    80001eb2:	fd840593          	addi	a1,s0,-40
    80001eb6:	4501                	li	a0,0
    80001eb8:	e47ff0ef          	jal	80001cfe <argint>
  argint(1, &t);
    80001ebc:	fdc40593          	addi	a1,s0,-36
    80001ec0:	4505                	li	a0,1
    80001ec2:	e3dff0ef          	jal	80001cfe <argint>
  addr = myproc()->sz;
    80001ec6:	ed5fe0ef          	jal	80000d9a <myproc>
    80001eca:	6524                	ld	s1,72(a0)

  if (t == SBRK_EAGER || n < 0) {
    80001ecc:	fdc42703          	lw	a4,-36(s0)
    80001ed0:	4785                	li	a5,1
    80001ed2:	02f70763          	beq	a4,a5,80001f00 <sys_sbrk+0x58>
    80001ed6:	fd842783          	lw	a5,-40(s0)
    80001eda:	0207c363          	bltz	a5,80001f00 <sys_sbrk+0x58>
    }
  } else {
    // Lazily allocate memory for this process: increase its memory
    // size but don't allocate memory. If the processes uses the
    // memory, vmfault() will allocate it.
    if (addr + n < addr)
    80001ede:	97a6                	add	a5,a5,s1
    80001ee0:	0297ee63          	bltu	a5,s1,80001f1c <sys_sbrk+0x74>
      return -1;
    if (addr + n > TRAPFRAME)
    80001ee4:	02000737          	lui	a4,0x2000
    80001ee8:	177d                	addi	a4,a4,-1 # 1ffffff <_entry-0x7e000001>
    80001eea:	0736                	slli	a4,a4,0xd
    80001eec:	02f76a63          	bltu	a4,a5,80001f20 <sys_sbrk+0x78>
      return -1;
    myproc()->sz += n;
    80001ef0:	eabfe0ef          	jal	80000d9a <myproc>
    80001ef4:	fd842703          	lw	a4,-40(s0)
    80001ef8:	653c                	ld	a5,72(a0)
    80001efa:	97ba                	add	a5,a5,a4
    80001efc:	e53c                	sd	a5,72(a0)
    80001efe:	a039                	j	80001f0c <sys_sbrk+0x64>
    if (growproc(n) < 0) {
    80001f00:	fd842503          	lw	a0,-40(s0)
    80001f04:	9a8ff0ef          	jal	800010ac <growproc>
    80001f08:	00054863          	bltz	a0,80001f18 <sys_sbrk+0x70>
  }
  return addr;
}
    80001f0c:	8526                	mv	a0,s1
    80001f0e:	70a2                	ld	ra,40(sp)
    80001f10:	7402                	ld	s0,32(sp)
    80001f12:	64e2                	ld	s1,24(sp)
    80001f14:	6145                	addi	sp,sp,48
    80001f16:	8082                	ret
      return -1;
    80001f18:	54fd                	li	s1,-1
    80001f1a:	bfcd                	j	80001f0c <sys_sbrk+0x64>
      return -1;
    80001f1c:	54fd                	li	s1,-1
    80001f1e:	b7fd                	j	80001f0c <sys_sbrk+0x64>
      return -1;
    80001f20:	54fd                	li	s1,-1
    80001f22:	b7ed                	j	80001f0c <sys_sbrk+0x64>

0000000080001f24 <sys_pause>:

uint64
sys_pause(void)
{
    80001f24:	7139                	addi	sp,sp,-64
    80001f26:	fc06                	sd	ra,56(sp)
    80001f28:	f822                	sd	s0,48(sp)
    80001f2a:	ec4e                	sd	s3,24(sp)
    80001f2c:	0080                	addi	s0,sp,64
  int n;
  uint ticks0;

  argint(0, &n);
    80001f2e:	fcc40593          	addi	a1,s0,-52
    80001f32:	4501                	li	a0,0
    80001f34:	dcbff0ef          	jal	80001cfe <argint>
  if (n < 0)
    80001f38:	fcc42783          	lw	a5,-52(s0)
    80001f3c:	0607cf63          	bltz	a5,80001fba <sys_pause+0x96>
    n = 0;
  acquire(&tickslock);
    80001f40:	00010517          	auipc	a0,0x10
    80001f44:	3f050513          	addi	a0,a0,1008 # 80012330 <tickslock>
    80001f48:	483030ef          	jal	80005bca <acquire>
  ticks0 = ticks;
    80001f4c:	00008997          	auipc	s3,0x8
    80001f50:	37c9a983          	lw	s3,892(s3) # 8000a2c8 <ticks>
  while (ticks - ticks0 < n) {
    80001f54:	fcc42783          	lw	a5,-52(s0)
    80001f58:	c7a9                	beqz	a5,80001fa2 <sys_pause+0x7e>
    80001f5a:	f426                	sd	s1,40(sp)
    80001f5c:	f04a                	sd	s2,32(sp)
    if (killed(myproc())) {
      release(&tickslock);
      return -1;
    }
    sleep_prepare(&ticks);
    80001f5e:	00008917          	auipc	s2,0x8
    80001f62:	36a90913          	addi	s2,s2,874 # 8000a2c8 <ticks>
    release(&tickslock);
    80001f66:	00010497          	auipc	s1,0x10
    80001f6a:	3ca48493          	addi	s1,s1,970 # 80012330 <tickslock>
    if (killed(myproc())) {
    80001f6e:	e2dfe0ef          	jal	80000d9a <myproc>
    80001f72:	eb0ff0ef          	jal	80001622 <killed>
    80001f76:	e529                	bnez	a0,80001fc0 <sys_pause+0x9c>
    sleep_prepare(&ticks);
    80001f78:	854a                	mv	a0,s2
    80001f7a:	c54ff0ef          	jal	800013ce <sleep_prepare>
    release(&tickslock);
    80001f7e:	8526                	mv	a0,s1
    80001f80:	4d7030ef          	jal	80005c56 <release>
    sleep();
    80001f84:	c86ff0ef          	jal	8000140a <sleep>
    acquire(&tickslock);
    80001f88:	8526                	mv	a0,s1
    80001f8a:	441030ef          	jal	80005bca <acquire>
  while (ticks - ticks0 < n) {
    80001f8e:	00092783          	lw	a5,0(s2)
    80001f92:	413787bb          	subw	a5,a5,s3
    80001f96:	fcc42703          	lw	a4,-52(s0)
    80001f9a:	fce7eae3          	bltu	a5,a4,80001f6e <sys_pause+0x4a>
    80001f9e:	74a2                	ld	s1,40(sp)
    80001fa0:	7902                	ld	s2,32(sp)
  }
  release(&tickslock);
    80001fa2:	00010517          	auipc	a0,0x10
    80001fa6:	38e50513          	addi	a0,a0,910 # 80012330 <tickslock>
    80001faa:	4ad030ef          	jal	80005c56 <release>
  return 0;
    80001fae:	4501                	li	a0,0
}
    80001fb0:	70e2                	ld	ra,56(sp)
    80001fb2:	7442                	ld	s0,48(sp)
    80001fb4:	69e2                	ld	s3,24(sp)
    80001fb6:	6121                	addi	sp,sp,64
    80001fb8:	8082                	ret
    n = 0;
    80001fba:	fc042623          	sw	zero,-52(s0)
    80001fbe:	b749                	j	80001f40 <sys_pause+0x1c>
      release(&tickslock);
    80001fc0:	00010517          	auipc	a0,0x10
    80001fc4:	37050513          	addi	a0,a0,880 # 80012330 <tickslock>
    80001fc8:	48f030ef          	jal	80005c56 <release>
      return -1;
    80001fcc:	557d                	li	a0,-1
    80001fce:	74a2                	ld	s1,40(sp)
    80001fd0:	7902                	ld	s2,32(sp)
    80001fd2:	bff9                	j	80001fb0 <sys_pause+0x8c>

0000000080001fd4 <sys_kill>:

uint64
sys_kill(void)
{
    80001fd4:	1101                	addi	sp,sp,-32
    80001fd6:	ec06                	sd	ra,24(sp)
    80001fd8:	e822                	sd	s0,16(sp)
    80001fda:	1000                	addi	s0,sp,32
  int pid;

  argint(0, &pid);
    80001fdc:	fec40593          	addi	a1,s0,-20
    80001fe0:	4501                	li	a0,0
    80001fe2:	d1dff0ef          	jal	80001cfe <argint>
  return kkill(pid);
    80001fe6:	fec42503          	lw	a0,-20(s0)
    80001fea:	daeff0ef          	jal	80001598 <kkill>
}
    80001fee:	60e2                	ld	ra,24(sp)
    80001ff0:	6442                	ld	s0,16(sp)
    80001ff2:	6105                	addi	sp,sp,32
    80001ff4:	8082                	ret

0000000080001ff6 <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
    80001ff6:	1101                	addi	sp,sp,-32
    80001ff8:	ec06                	sd	ra,24(sp)
    80001ffa:	e822                	sd	s0,16(sp)
    80001ffc:	e426                	sd	s1,8(sp)
    80001ffe:	1000                	addi	s0,sp,32
  uint xticks;

  acquire(&tickslock);
    80002000:	00010517          	auipc	a0,0x10
    80002004:	33050513          	addi	a0,a0,816 # 80012330 <tickslock>
    80002008:	3c3030ef          	jal	80005bca <acquire>
  xticks = ticks;
    8000200c:	00008497          	auipc	s1,0x8
    80002010:	2bc4a483          	lw	s1,700(s1) # 8000a2c8 <ticks>
  release(&tickslock);
    80002014:	00010517          	auipc	a0,0x10
    80002018:	31c50513          	addi	a0,a0,796 # 80012330 <tickslock>
    8000201c:	43b030ef          	jal	80005c56 <release>
  return xticks;
}
    80002020:	02049513          	slli	a0,s1,0x20
    80002024:	9101                	srli	a0,a0,0x20
    80002026:	60e2                	ld	ra,24(sp)
    80002028:	6442                	ld	s0,16(sp)
    8000202a:	64a2                	ld	s1,8(sp)
    8000202c:	6105                	addi	sp,sp,32
    8000202e:	8082                	ret

0000000080002030 <sys_interpose>:

// Policies may tighten, never restore a previously denied syscall or widen
// an existing pathname exception. Invalid requests leave the policy intact.
uint64
sys_interpose(void)
{
    80002030:	7171                	addi	sp,sp,-176
    80002032:	f506                	sd	ra,168(sp)
    80002034:	f122                	sd	s0,160(sp)
    80002036:	ed26                	sd	s1,152(sp)
    80002038:	1900                	addi	s0,sp,176
  int mask;
  char path[MAXPATH];
  struct proc *p = myproc();
    8000203a:	d61fe0ef          	jal	80000d9a <myproc>
    8000203e:	84aa                	mv	s1,a0
  argint(0, &mask);
    80002040:	fdc40593          	addi	a1,s0,-36
    80002044:	4501                	li	a0,0
    80002046:	cb9ff0ef          	jal	80001cfe <argint>
  if (argstr(1, path, sizeof(path)) < 0)
    8000204a:	08000613          	li	a2,128
    8000204e:	f5840593          	addi	a1,s0,-168
    80002052:	4505                	li	a0,1
    80002054:	ce3ff0ef          	jal	80001d36 <argstr>
    80002058:	06054563          	bltz	a0,800020c2 <sys_interpose+0x92>
    return -1;
  if ((p->sandbox_mask & ((1U << SYS_open) | (1U << SYS_exec))) &&
    8000205c:	1584a783          	lw	a5,344(s1)
    80002060:	0077d713          	srli	a4,a5,0x7
    80002064:	10177713          	andi	a4,a4,257
    80002068:	cb11                	beqz	a4,8000207c <sys_interpose+0x4c>
      strncmp(path, p->sandbox_path, MAXPATH) != 0 && strncmp(path, "-", MAXPATH) != 0)
    8000206a:	08000613          	li	a2,128
    8000206e:	15c48593          	addi	a1,s1,348
    80002072:	f5840513          	addi	a0,s0,-168
    80002076:	98afe0ef          	jal	80000200 <strncmp>
  if ((p->sandbox_mask & ((1U << SYS_open) | (1U << SYS_exec))) &&
    8000207a:	e515                	bnez	a0,800020a6 <sys_interpose+0x76>
    return -1;
  p->sandbox_mask |= (uint)mask;
    8000207c:	1584a783          	lw	a5,344(s1)
    80002080:	fdc42703          	lw	a4,-36(s0)
    80002084:	8fd9                	or	a5,a5,a4
    80002086:	14f4ac23          	sw	a5,344(s1)
  safestrcpy(p->sandbox_path, path, sizeof(p->sandbox_path));
    8000208a:	08000613          	li	a2,128
    8000208e:	f5840593          	addi	a1,s0,-168
    80002092:	15c48513          	addi	a0,s1,348
    80002096:	9dcfe0ef          	jal	80000272 <safestrcpy>
  return 0;
    8000209a:	4501                	li	a0,0
}
    8000209c:	70aa                	ld	ra,168(sp)
    8000209e:	740a                	ld	s0,160(sp)
    800020a0:	64ea                	ld	s1,152(sp)
    800020a2:	614d                	addi	sp,sp,176
    800020a4:	8082                	ret
      strncmp(path, p->sandbox_path, MAXPATH) != 0 && strncmp(path, "-", MAXPATH) != 0)
    800020a6:	08000613          	li	a2,128
    800020aa:	00005597          	auipc	a1,0x5
    800020ae:	29e58593          	addi	a1,a1,670 # 80007348 <etext+0x348>
    800020b2:	f5840513          	addi	a0,s0,-168
    800020b6:	94afe0ef          	jal	80000200 <strncmp>
    800020ba:	87aa                	mv	a5,a0
    return -1;
    800020bc:	557d                	li	a0,-1
      strncmp(path, p->sandbox_path, MAXPATH) != 0 && strncmp(path, "-", MAXPATH) != 0)
    800020be:	dfdd                	beqz	a5,8000207c <sys_interpose+0x4c>
    800020c0:	bff1                	j	8000209c <sys_interpose+0x6c>
    return -1;
    800020c2:	557d                	li	a0,-1
    800020c4:	bfe1                	j	8000209c <sys_interpose+0x6c>

00000000800020c6 <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    800020c6:	7179                	addi	sp,sp,-48
    800020c8:	f406                	sd	ra,40(sp)
    800020ca:	f022                	sd	s0,32(sp)
    800020cc:	ec26                	sd	s1,24(sp)
    800020ce:	e84a                	sd	s2,16(sp)
    800020d0:	e44e                	sd	s3,8(sp)
    800020d2:	e052                	sd	s4,0(sp)
    800020d4:	1800                	addi	s0,sp,48
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    800020d6:	00005597          	auipc	a1,0x5
    800020da:	29a58593          	addi	a1,a1,666 # 80007370 <etext+0x370>
    800020de:	00010517          	auipc	a0,0x10
    800020e2:	26a50513          	addi	a0,a0,618 # 80012348 <bcache>
    800020e6:	26f030ef          	jal	80005b54 <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    800020ea:	00018797          	auipc	a5,0x18
    800020ee:	25e78793          	addi	a5,a5,606 # 8001a348 <bcache+0x8000>
    800020f2:	00018717          	auipc	a4,0x18
    800020f6:	4be70713          	addi	a4,a4,1214 # 8001a5b0 <bcache+0x8268>
    800020fa:	2ae7b823          	sd	a4,688(a5)
  bcache.head.next = &bcache.head;
    800020fe:	2ae7bc23          	sd	a4,696(a5)
  for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
    80002102:	00010497          	auipc	s1,0x10
    80002106:	25e48493          	addi	s1,s1,606 # 80012360 <bcache+0x18>
    b->next = bcache.head.next;
    8000210a:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    8000210c:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    8000210e:	00005a17          	auipc	s4,0x5
    80002112:	26aa0a13          	addi	s4,s4,618 # 80007378 <etext+0x378>
    b->next = bcache.head.next;
    80002116:	2b893783          	ld	a5,696(s2)
    8000211a:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    8000211c:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    80002120:	85d2                	mv	a1,s4
    80002122:	01048513          	addi	a0,s1,16
    80002126:	412010ef          	jal	80003538 <initsleeplock>
    bcache.head.next->prev = b;
    8000212a:	2b893783          	ld	a5,696(s2)
    8000212e:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    80002130:	2a993c23          	sd	s1,696(s2)
  for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
    80002134:	45848493          	addi	s1,s1,1112
    80002138:	fd349fe3          	bne	s1,s3,80002116 <binit+0x50>
  }
}
    8000213c:	70a2                	ld	ra,40(sp)
    8000213e:	7402                	ld	s0,32(sp)
    80002140:	64e2                	ld	s1,24(sp)
    80002142:	6942                	ld	s2,16(sp)
    80002144:	69a2                	ld	s3,8(sp)
    80002146:	6a02                	ld	s4,0(sp)
    80002148:	6145                	addi	sp,sp,48
    8000214a:	8082                	ret

000000008000214c <bread>:
}

// Return a locked buf with the contents of the indicated block.
struct buf *
bread(uint dev, uint blockno)
{
    8000214c:	7179                	addi	sp,sp,-48
    8000214e:	f406                	sd	ra,40(sp)
    80002150:	f022                	sd	s0,32(sp)
    80002152:	ec26                	sd	s1,24(sp)
    80002154:	e84a                	sd	s2,16(sp)
    80002156:	e44e                	sd	s3,8(sp)
    80002158:	1800                	addi	s0,sp,48
    8000215a:	892a                	mv	s2,a0
    8000215c:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    8000215e:	00010517          	auipc	a0,0x10
    80002162:	1ea50513          	addi	a0,a0,490 # 80012348 <bcache>
    80002166:	265030ef          	jal	80005bca <acquire>
  for (b = bcache.head.next; b != &bcache.head; b = b->next) {
    8000216a:	00018497          	auipc	s1,0x18
    8000216e:	4964b483          	ld	s1,1174(s1) # 8001a600 <bcache+0x82b8>
    80002172:	00018797          	auipc	a5,0x18
    80002176:	43e78793          	addi	a5,a5,1086 # 8001a5b0 <bcache+0x8268>
    8000217a:	02f48b63          	beq	s1,a5,800021b0 <bread+0x64>
    8000217e:	873e                	mv	a4,a5
    80002180:	a021                	j	80002188 <bread+0x3c>
    80002182:	68a4                	ld	s1,80(s1)
    80002184:	02e48663          	beq	s1,a4,800021b0 <bread+0x64>
    if (b->dev == dev && b->blockno == blockno) {
    80002188:	449c                	lw	a5,8(s1)
    8000218a:	ff279ce3          	bne	a5,s2,80002182 <bread+0x36>
    8000218e:	44dc                	lw	a5,12(s1)
    80002190:	ff3799e3          	bne	a5,s3,80002182 <bread+0x36>
      b->refcnt++;
    80002194:	40bc                	lw	a5,64(s1)
    80002196:	2785                	addiw	a5,a5,1
    80002198:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    8000219a:	00010517          	auipc	a0,0x10
    8000219e:	1ae50513          	addi	a0,a0,430 # 80012348 <bcache>
    800021a2:	2b5030ef          	jal	80005c56 <release>
      acquiresleep(&b->lock);
    800021a6:	01048513          	addi	a0,s1,16
    800021aa:	3c4010ef          	jal	8000356e <acquiresleep>
      return b;
    800021ae:	a889                	j	80002200 <bread+0xb4>
  for (b = bcache.head.prev; b != &bcache.head; b = b->prev) {
    800021b0:	00018497          	auipc	s1,0x18
    800021b4:	4484b483          	ld	s1,1096(s1) # 8001a5f8 <bcache+0x82b0>
    800021b8:	00018797          	auipc	a5,0x18
    800021bc:	3f878793          	addi	a5,a5,1016 # 8001a5b0 <bcache+0x8268>
    800021c0:	00f48863          	beq	s1,a5,800021d0 <bread+0x84>
    800021c4:	873e                	mv	a4,a5
    if (b->refcnt == 0) {
    800021c6:	40bc                	lw	a5,64(s1)
    800021c8:	cb91                	beqz	a5,800021dc <bread+0x90>
  for (b = bcache.head.prev; b != &bcache.head; b = b->prev) {
    800021ca:	64a4                	ld	s1,72(s1)
    800021cc:	fee49de3          	bne	s1,a4,800021c6 <bread+0x7a>
  panic("bget: no buffers");
    800021d0:	00005517          	auipc	a0,0x5
    800021d4:	1b050513          	addi	a0,a0,432 # 80007380 <etext+0x380>
    800021d8:	784030ef          	jal	8000595c <panic>
      b->dev = dev;
    800021dc:	0124a423          	sw	s2,8(s1)
      b->blockno = blockno;
    800021e0:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    800021e4:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    800021e8:	4785                	li	a5,1
    800021ea:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    800021ec:	00010517          	auipc	a0,0x10
    800021f0:	15c50513          	addi	a0,a0,348 # 80012348 <bcache>
    800021f4:	263030ef          	jal	80005c56 <release>
      acquiresleep(&b->lock);
    800021f8:	01048513          	addi	a0,s1,16
    800021fc:	372010ef          	jal	8000356e <acquiresleep>
  struct buf *b;

  b = bget(dev, blockno);
  if (!b->valid) {
    80002200:	409c                	lw	a5,0(s1)
    80002202:	cb89                	beqz	a5,80002214 <bread+0xc8>
    virtio_disk_rw(b, 0);
    b->valid = 1;
  }
  return b;
}
    80002204:	8526                	mv	a0,s1
    80002206:	70a2                	ld	ra,40(sp)
    80002208:	7402                	ld	s0,32(sp)
    8000220a:	64e2                	ld	s1,24(sp)
    8000220c:	6942                	ld	s2,16(sp)
    8000220e:	69a2                	ld	s3,8(sp)
    80002210:	6145                	addi	sp,sp,48
    80002212:	8082                	ret
    virtio_disk_rw(b, 0);
    80002214:	4581                	li	a1,0
    80002216:	8526                	mv	a0,s1
    80002218:	499020ef          	jal	80004eb0 <virtio_disk_rw>
    b->valid = 1;
    8000221c:	4785                	li	a5,1
    8000221e:	c09c                	sw	a5,0(s1)
  return b;
    80002220:	b7d5                	j	80002204 <bread+0xb8>

0000000080002222 <bwrite>:

// Write b's contents to disk.  Must be locked.
// Only the log calls bwrite.
void
bwrite(struct buf *b)
{
    80002222:	1101                	addi	sp,sp,-32
    80002224:	ec06                	sd	ra,24(sp)
    80002226:	e822                	sd	s0,16(sp)
    80002228:	e426                	sd	s1,8(sp)
    8000222a:	1000                	addi	s0,sp,32
    8000222c:	84aa                	mv	s1,a0
  if (!holdingsleep(&b->lock))
    8000222e:	0541                	addi	a0,a0,16
    80002230:	3ca010ef          	jal	800035fa <holdingsleep>
    80002234:	c911                	beqz	a0,80002248 <bwrite+0x26>
    panic("bwrite");
  virtio_disk_rw(b, 1);
    80002236:	4585                	li	a1,1
    80002238:	8526                	mv	a0,s1
    8000223a:	477020ef          	jal	80004eb0 <virtio_disk_rw>
}
    8000223e:	60e2                	ld	ra,24(sp)
    80002240:	6442                	ld	s0,16(sp)
    80002242:	64a2                	ld	s1,8(sp)
    80002244:	6105                	addi	sp,sp,32
    80002246:	8082                	ret
    panic("bwrite");
    80002248:	00005517          	auipc	a0,0x5
    8000224c:	15050513          	addi	a0,a0,336 # 80007398 <etext+0x398>
    80002250:	70c030ef          	jal	8000595c <panic>

0000000080002254 <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    80002254:	1101                	addi	sp,sp,-32
    80002256:	ec06                	sd	ra,24(sp)
    80002258:	e822                	sd	s0,16(sp)
    8000225a:	e426                	sd	s1,8(sp)
    8000225c:	e04a                	sd	s2,0(sp)
    8000225e:	1000                	addi	s0,sp,32
    80002260:	84aa                	mv	s1,a0
  if (!holdingsleep(&b->lock))
    80002262:	01050913          	addi	s2,a0,16
    80002266:	854a                	mv	a0,s2
    80002268:	392010ef          	jal	800035fa <holdingsleep>
    8000226c:	c135                	beqz	a0,800022d0 <brelse+0x7c>
    panic("brelse");

  releasesleep(&b->lock);
    8000226e:	854a                	mv	a0,s2
    80002270:	352010ef          	jal	800035c2 <releasesleep>

  acquire(&bcache.lock);
    80002274:	00010517          	auipc	a0,0x10
    80002278:	0d450513          	addi	a0,a0,212 # 80012348 <bcache>
    8000227c:	14f030ef          	jal	80005bca <acquire>
  b->refcnt--;
    80002280:	40bc                	lw	a5,64(s1)
    80002282:	37fd                	addiw	a5,a5,-1
    80002284:	0007871b          	sext.w	a4,a5
    80002288:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    8000228a:	e71d                	bnez	a4,800022b8 <brelse+0x64>
    // no one is waiting for it.
    b->next->prev = b->prev;
    8000228c:	68b8                	ld	a4,80(s1)
    8000228e:	64bc                	ld	a5,72(s1)
    80002290:	e73c                	sd	a5,72(a4)
    b->prev->next = b->next;
    80002292:	68b8                	ld	a4,80(s1)
    80002294:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    80002296:	00018797          	auipc	a5,0x18
    8000229a:	0b278793          	addi	a5,a5,178 # 8001a348 <bcache+0x8000>
    8000229e:	2b87b703          	ld	a4,696(a5)
    800022a2:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    800022a4:	00018717          	auipc	a4,0x18
    800022a8:	30c70713          	addi	a4,a4,780 # 8001a5b0 <bcache+0x8268>
    800022ac:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    800022ae:	2b87b703          	ld	a4,696(a5)
    800022b2:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    800022b4:	2a97bc23          	sd	s1,696(a5)
  }

  release(&bcache.lock);
    800022b8:	00010517          	auipc	a0,0x10
    800022bc:	09050513          	addi	a0,a0,144 # 80012348 <bcache>
    800022c0:	197030ef          	jal	80005c56 <release>
}
    800022c4:	60e2                	ld	ra,24(sp)
    800022c6:	6442                	ld	s0,16(sp)
    800022c8:	64a2                	ld	s1,8(sp)
    800022ca:	6902                	ld	s2,0(sp)
    800022cc:	6105                	addi	sp,sp,32
    800022ce:	8082                	ret
    panic("brelse");
    800022d0:	00005517          	auipc	a0,0x5
    800022d4:	0d050513          	addi	a0,a0,208 # 800073a0 <etext+0x3a0>
    800022d8:	684030ef          	jal	8000595c <panic>

00000000800022dc <bpin>:

void
bpin(struct buf *b)
{
    800022dc:	1101                	addi	sp,sp,-32
    800022de:	ec06                	sd	ra,24(sp)
    800022e0:	e822                	sd	s0,16(sp)
    800022e2:	e426                	sd	s1,8(sp)
    800022e4:	1000                	addi	s0,sp,32
    800022e6:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    800022e8:	00010517          	auipc	a0,0x10
    800022ec:	06050513          	addi	a0,a0,96 # 80012348 <bcache>
    800022f0:	0db030ef          	jal	80005bca <acquire>
  b->refcnt++;
    800022f4:	40bc                	lw	a5,64(s1)
    800022f6:	2785                	addiw	a5,a5,1
    800022f8:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    800022fa:	00010517          	auipc	a0,0x10
    800022fe:	04e50513          	addi	a0,a0,78 # 80012348 <bcache>
    80002302:	155030ef          	jal	80005c56 <release>
}
    80002306:	60e2                	ld	ra,24(sp)
    80002308:	6442                	ld	s0,16(sp)
    8000230a:	64a2                	ld	s1,8(sp)
    8000230c:	6105                	addi	sp,sp,32
    8000230e:	8082                	ret

0000000080002310 <bunpin>:

void
bunpin(struct buf *b)
{
    80002310:	1101                	addi	sp,sp,-32
    80002312:	ec06                	sd	ra,24(sp)
    80002314:	e822                	sd	s0,16(sp)
    80002316:	e426                	sd	s1,8(sp)
    80002318:	1000                	addi	s0,sp,32
    8000231a:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    8000231c:	00010517          	auipc	a0,0x10
    80002320:	02c50513          	addi	a0,a0,44 # 80012348 <bcache>
    80002324:	0a7030ef          	jal	80005bca <acquire>
  b->refcnt--;
    80002328:	40bc                	lw	a5,64(s1)
    8000232a:	37fd                	addiw	a5,a5,-1
    8000232c:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    8000232e:	00010517          	auipc	a0,0x10
    80002332:	01a50513          	addi	a0,a0,26 # 80012348 <bcache>
    80002336:	121030ef          	jal	80005c56 <release>
}
    8000233a:	60e2                	ld	ra,24(sp)
    8000233c:	6442                	ld	s0,16(sp)
    8000233e:	64a2                	ld	s1,8(sp)
    80002340:	6105                	addi	sp,sp,32
    80002342:	8082                	ret

0000000080002344 <bfree>:
}

// Free a disk block.
static void
bfree(int dev, uint b)
{
    80002344:	1101                	addi	sp,sp,-32
    80002346:	ec06                	sd	ra,24(sp)
    80002348:	e822                	sd	s0,16(sp)
    8000234a:	e426                	sd	s1,8(sp)
    8000234c:	e04a                	sd	s2,0(sp)
    8000234e:	1000                	addi	s0,sp,32
    80002350:	84ae                	mv	s1,a1
  struct buf *bp;
  int bi, m;

  bp = bread(dev, BBLOCK(b, sb));
    80002352:	00d5d59b          	srliw	a1,a1,0xd
    80002356:	00018797          	auipc	a5,0x18
    8000235a:	6ce7a783          	lw	a5,1742(a5) # 8001aa24 <sb+0x1c>
    8000235e:	9dbd                	addw	a1,a1,a5
    80002360:	dedff0ef          	jal	8000214c <bread>
  bi = b % BPB;
  m = 1 << (bi % 8);
    80002364:	0074f713          	andi	a4,s1,7
    80002368:	4785                	li	a5,1
    8000236a:	00e797bb          	sllw	a5,a5,a4
  if ((bp->data[bi / 8] & m) == 0)
    8000236e:	14ce                	slli	s1,s1,0x33
    80002370:	90d9                	srli	s1,s1,0x36
    80002372:	00950733          	add	a4,a0,s1
    80002376:	05874703          	lbu	a4,88(a4)
    8000237a:	00e7f6b3          	and	a3,a5,a4
    8000237e:	c29d                	beqz	a3,800023a4 <bfree+0x60>
    80002380:	892a                	mv	s2,a0
    panic("freeing free block");
  bp->data[bi / 8] &= ~m;
    80002382:	94aa                	add	s1,s1,a0
    80002384:	fff7c793          	not	a5,a5
    80002388:	8f7d                	and	a4,a4,a5
    8000238a:	04e48c23          	sb	a4,88(s1)
  log_write(bp);
    8000238e:	078010ef          	jal	80003406 <log_write>
  brelse(bp);
    80002392:	854a                	mv	a0,s2
    80002394:	ec1ff0ef          	jal	80002254 <brelse>
}
    80002398:	60e2                	ld	ra,24(sp)
    8000239a:	6442                	ld	s0,16(sp)
    8000239c:	64a2                	ld	s1,8(sp)
    8000239e:	6902                	ld	s2,0(sp)
    800023a0:	6105                	addi	sp,sp,32
    800023a2:	8082                	ret
    panic("freeing free block");
    800023a4:	00005517          	auipc	a0,0x5
    800023a8:	00450513          	addi	a0,a0,4 # 800073a8 <etext+0x3a8>
    800023ac:	5b0030ef          	jal	8000595c <panic>

00000000800023b0 <balloc>:
{
    800023b0:	711d                	addi	sp,sp,-96
    800023b2:	ec86                	sd	ra,88(sp)
    800023b4:	e8a2                	sd	s0,80(sp)
    800023b6:	e4a6                	sd	s1,72(sp)
    800023b8:	1080                	addi	s0,sp,96
  for (b = 0; b < sb.size; b += BPB) {
    800023ba:	00018797          	auipc	a5,0x18
    800023be:	6527a783          	lw	a5,1618(a5) # 8001aa0c <sb+0x4>
    800023c2:	0e078f63          	beqz	a5,800024c0 <balloc+0x110>
    800023c6:	e0ca                	sd	s2,64(sp)
    800023c8:	fc4e                	sd	s3,56(sp)
    800023ca:	f852                	sd	s4,48(sp)
    800023cc:	f456                	sd	s5,40(sp)
    800023ce:	f05a                	sd	s6,32(sp)
    800023d0:	ec5e                	sd	s7,24(sp)
    800023d2:	e862                	sd	s8,16(sp)
    800023d4:	e466                	sd	s9,8(sp)
    800023d6:	8baa                	mv	s7,a0
    800023d8:	4a81                	li	s5,0
    bp = bread(dev, BBLOCK(b, sb));
    800023da:	00018b17          	auipc	s6,0x18
    800023de:	62eb0b13          	addi	s6,s6,1582 # 8001aa08 <sb>
    for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
    800023e2:	4c01                	li	s8,0
      m = 1 << (bi % 8);
    800023e4:	4985                	li	s3,1
    for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
    800023e6:	6a09                	lui	s4,0x2
  for (b = 0; b < sb.size; b += BPB) {
    800023e8:	6c89                	lui	s9,0x2
    800023ea:	a0b5                	j	80002456 <balloc+0xa6>
        bp->data[bi / 8] |= m;           // Mark block in use.
    800023ec:	97ca                	add	a5,a5,s2
    800023ee:	8e55                	or	a2,a2,a3
    800023f0:	04c78c23          	sb	a2,88(a5)
        log_write(bp);
    800023f4:	854a                	mv	a0,s2
    800023f6:	010010ef          	jal	80003406 <log_write>
        brelse(bp);
    800023fa:	854a                	mv	a0,s2
    800023fc:	e59ff0ef          	jal	80002254 <brelse>
  bp = bread(dev, bno);
    80002400:	85a6                	mv	a1,s1
    80002402:	855e                	mv	a0,s7
    80002404:	d49ff0ef          	jal	8000214c <bread>
    80002408:	892a                	mv	s2,a0
  memset(bp->data, 0, BSIZE);
    8000240a:	40000613          	li	a2,1024
    8000240e:	4581                	li	a1,0
    80002410:	05850513          	addi	a0,a0,88
    80002414:	d21fd0ef          	jal	80000134 <memset>
  log_write(bp);
    80002418:	854a                	mv	a0,s2
    8000241a:	7ed000ef          	jal	80003406 <log_write>
  brelse(bp);
    8000241e:	854a                	mv	a0,s2
    80002420:	e35ff0ef          	jal	80002254 <brelse>
}
    80002424:	6906                	ld	s2,64(sp)
    80002426:	79e2                	ld	s3,56(sp)
    80002428:	7a42                	ld	s4,48(sp)
    8000242a:	7aa2                	ld	s5,40(sp)
    8000242c:	7b02                	ld	s6,32(sp)
    8000242e:	6be2                	ld	s7,24(sp)
    80002430:	6c42                	ld	s8,16(sp)
    80002432:	6ca2                	ld	s9,8(sp)
}
    80002434:	8526                	mv	a0,s1
    80002436:	60e6                	ld	ra,88(sp)
    80002438:	6446                	ld	s0,80(sp)
    8000243a:	64a6                	ld	s1,72(sp)
    8000243c:	6125                	addi	sp,sp,96
    8000243e:	8082                	ret
    brelse(bp);
    80002440:	854a                	mv	a0,s2
    80002442:	e13ff0ef          	jal	80002254 <brelse>
  for (b = 0; b < sb.size; b += BPB) {
    80002446:	015c87bb          	addw	a5,s9,s5
    8000244a:	00078a9b          	sext.w	s5,a5
    8000244e:	004b2703          	lw	a4,4(s6)
    80002452:	04eaff63          	bgeu	s5,a4,800024b0 <balloc+0x100>
    bp = bread(dev, BBLOCK(b, sb));
    80002456:	41fad79b          	sraiw	a5,s5,0x1f
    8000245a:	0137d79b          	srliw	a5,a5,0x13
    8000245e:	015787bb          	addw	a5,a5,s5
    80002462:	40d7d79b          	sraiw	a5,a5,0xd
    80002466:	01cb2583          	lw	a1,28(s6)
    8000246a:	9dbd                	addw	a1,a1,a5
    8000246c:	855e                	mv	a0,s7
    8000246e:	cdfff0ef          	jal	8000214c <bread>
    80002472:	892a                	mv	s2,a0
    for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
    80002474:	004b2503          	lw	a0,4(s6)
    80002478:	000a849b          	sext.w	s1,s5
    8000247c:	8762                	mv	a4,s8
    8000247e:	fca4f1e3          	bgeu	s1,a0,80002440 <balloc+0x90>
      m = 1 << (bi % 8);
    80002482:	00777693          	andi	a3,a4,7
    80002486:	00d996bb          	sllw	a3,s3,a3
      if ((bp->data[bi / 8] & m) == 0) { // Is block free?
    8000248a:	41f7579b          	sraiw	a5,a4,0x1f
    8000248e:	01d7d79b          	srliw	a5,a5,0x1d
    80002492:	9fb9                	addw	a5,a5,a4
    80002494:	4037d79b          	sraiw	a5,a5,0x3
    80002498:	00f90633          	add	a2,s2,a5
    8000249c:	05864603          	lbu	a2,88(a2) # 1058 <_entry-0x7fffefa8>
    800024a0:	00c6f5b3          	and	a1,a3,a2
    800024a4:	d5a1                	beqz	a1,800023ec <balloc+0x3c>
    for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
    800024a6:	2705                	addiw	a4,a4,1
    800024a8:	2485                	addiw	s1,s1,1
    800024aa:	fd471ae3          	bne	a4,s4,8000247e <balloc+0xce>
    800024ae:	bf49                	j	80002440 <balloc+0x90>
    800024b0:	6906                	ld	s2,64(sp)
    800024b2:	79e2                	ld	s3,56(sp)
    800024b4:	7a42                	ld	s4,48(sp)
    800024b6:	7aa2                	ld	s5,40(sp)
    800024b8:	7b02                	ld	s6,32(sp)
    800024ba:	6be2                	ld	s7,24(sp)
    800024bc:	6c42                	ld	s8,16(sp)
    800024be:	6ca2                	ld	s9,8(sp)
  printk("balloc: out of blocks\n");
    800024c0:	00005517          	auipc	a0,0x5
    800024c4:	f0050513          	addi	a0,a0,-256 # 800073c0 <etext+0x3c0>
    800024c8:	1ae030ef          	jal	80005676 <printk>
  return 0;
    800024cc:	4481                	li	s1,0
    800024ce:	b79d                	j	80002434 <balloc+0x84>

00000000800024d0 <bmap>:
// Return the disk block address of the nth block in inode ip.
// If there is no such block, bmap allocates one.
// returns 0 if out of disk space.
static uint
bmap(struct inode *ip, uint bn)
{
    800024d0:	7179                	addi	sp,sp,-48
    800024d2:	f406                	sd	ra,40(sp)
    800024d4:	f022                	sd	s0,32(sp)
    800024d6:	ec26                	sd	s1,24(sp)
    800024d8:	e84a                	sd	s2,16(sp)
    800024da:	e44e                	sd	s3,8(sp)
    800024dc:	1800                	addi	s0,sp,48
    800024de:	89aa                	mv	s3,a0
  uint addr, *a;
  struct buf *bp;

  if (bn < NDIRECT) {
    800024e0:	47ad                	li	a5,11
    800024e2:	02b7e663          	bltu	a5,a1,8000250e <bmap+0x3e>
    if ((addr = ip->addrs[bn]) == 0) {
    800024e6:	02059793          	slli	a5,a1,0x20
    800024ea:	01e7d593          	srli	a1,a5,0x1e
    800024ee:	00b504b3          	add	s1,a0,a1
    800024f2:	0504a903          	lw	s2,80(s1)
    800024f6:	06091a63          	bnez	s2,8000256a <bmap+0x9a>
      addr = balloc(ip->dev);
    800024fa:	4108                	lw	a0,0(a0)
    800024fc:	eb5ff0ef          	jal	800023b0 <balloc>
    80002500:	0005091b          	sext.w	s2,a0
      if (addr == 0)
    80002504:	06090363          	beqz	s2,8000256a <bmap+0x9a>
        return 0;
      ip->addrs[bn] = addr;
    80002508:	0524a823          	sw	s2,80(s1)
    8000250c:	a8b9                	j	8000256a <bmap+0x9a>
    }
    return addr;
  }
  bn -= NDIRECT;
    8000250e:	ff45849b          	addiw	s1,a1,-12
    80002512:	0004871b          	sext.w	a4,s1

  if (bn < NINDIRECT) {
    80002516:	0ff00793          	li	a5,255
    8000251a:	06e7ee63          	bltu	a5,a4,80002596 <bmap+0xc6>
    // Load indirect block, allocating if necessary.
    if ((addr = ip->addrs[NDIRECT]) == 0) {
    8000251e:	08052903          	lw	s2,128(a0)
    80002522:	00091d63          	bnez	s2,8000253c <bmap+0x6c>
      addr = balloc(ip->dev);
    80002526:	4108                	lw	a0,0(a0)
    80002528:	e89ff0ef          	jal	800023b0 <balloc>
    8000252c:	0005091b          	sext.w	s2,a0
      if (addr == 0)
    80002530:	02090d63          	beqz	s2,8000256a <bmap+0x9a>
    80002534:	e052                	sd	s4,0(sp)
        return 0;
      ip->addrs[NDIRECT] = addr;
    80002536:	0929a023          	sw	s2,128(s3)
    8000253a:	a011                	j	8000253e <bmap+0x6e>
    8000253c:	e052                	sd	s4,0(sp)
    }
    bp = bread(ip->dev, addr);
    8000253e:	85ca                	mv	a1,s2
    80002540:	0009a503          	lw	a0,0(s3)
    80002544:	c09ff0ef          	jal	8000214c <bread>
    80002548:	8a2a                	mv	s4,a0
    a = (uint *)bp->data;
    8000254a:	05850793          	addi	a5,a0,88
    if ((addr = a[bn]) == 0) {
    8000254e:	02049713          	slli	a4,s1,0x20
    80002552:	01e75593          	srli	a1,a4,0x1e
    80002556:	00b784b3          	add	s1,a5,a1
    8000255a:	0004a903          	lw	s2,0(s1)
    8000255e:	00090e63          	beqz	s2,8000257a <bmap+0xaa>
      if (addr) {
        a[bn] = addr;
        log_write(bp);
      }
    }
    brelse(bp);
    80002562:	8552                	mv	a0,s4
    80002564:	cf1ff0ef          	jal	80002254 <brelse>
    return addr;
    80002568:	6a02                	ld	s4,0(sp)
  }

  panic("bmap: out of range");
}
    8000256a:	854a                	mv	a0,s2
    8000256c:	70a2                	ld	ra,40(sp)
    8000256e:	7402                	ld	s0,32(sp)
    80002570:	64e2                	ld	s1,24(sp)
    80002572:	6942                	ld	s2,16(sp)
    80002574:	69a2                	ld	s3,8(sp)
    80002576:	6145                	addi	sp,sp,48
    80002578:	8082                	ret
      addr = balloc(ip->dev);
    8000257a:	0009a503          	lw	a0,0(s3)
    8000257e:	e33ff0ef          	jal	800023b0 <balloc>
    80002582:	0005091b          	sext.w	s2,a0
      if (addr) {
    80002586:	fc090ee3          	beqz	s2,80002562 <bmap+0x92>
        a[bn] = addr;
    8000258a:	0124a023          	sw	s2,0(s1)
        log_write(bp);
    8000258e:	8552                	mv	a0,s4
    80002590:	677000ef          	jal	80003406 <log_write>
    80002594:	b7f9                	j	80002562 <bmap+0x92>
    80002596:	e052                	sd	s4,0(sp)
  panic("bmap: out of range");
    80002598:	00005517          	auipc	a0,0x5
    8000259c:	e4050513          	addi	a0,a0,-448 # 800073d8 <etext+0x3d8>
    800025a0:	3bc030ef          	jal	8000595c <panic>

00000000800025a4 <iget>:
{
    800025a4:	7179                	addi	sp,sp,-48
    800025a6:	f406                	sd	ra,40(sp)
    800025a8:	f022                	sd	s0,32(sp)
    800025aa:	ec26                	sd	s1,24(sp)
    800025ac:	e84a                	sd	s2,16(sp)
    800025ae:	e44e                	sd	s3,8(sp)
    800025b0:	e052                	sd	s4,0(sp)
    800025b2:	1800                	addi	s0,sp,48
    800025b4:	89aa                	mv	s3,a0
    800025b6:	8a2e                	mv	s4,a1
  acquire(&itable.lock);
    800025b8:	00018517          	auipc	a0,0x18
    800025bc:	47050513          	addi	a0,a0,1136 # 8001aa28 <itable>
    800025c0:	60a030ef          	jal	80005bca <acquire>
  empty = 0;
    800025c4:	4901                	li	s2,0
  for (ip = &itable.inode[0]; ip < &itable.inode[NINODE]; ip++) {
    800025c6:	00018497          	auipc	s1,0x18
    800025ca:	47a48493          	addi	s1,s1,1146 # 8001aa40 <itable+0x18>
    800025ce:	0001a697          	auipc	a3,0x1a
    800025d2:	f0268693          	addi	a3,a3,-254 # 8001c4d0 <log>
    800025d6:	a039                	j	800025e4 <iget+0x40>
    if (empty == 0 && ip->ref == 0) // Remember empty slot.
    800025d8:	02090963          	beqz	s2,8000260a <iget+0x66>
  for (ip = &itable.inode[0]; ip < &itable.inode[NINODE]; ip++) {
    800025dc:	08848493          	addi	s1,s1,136
    800025e0:	02d48863          	beq	s1,a3,80002610 <iget+0x6c>
    if (ip->ref > 0 && ip->dev == dev && ip->inum == inum) {
    800025e4:	449c                	lw	a5,8(s1)
    800025e6:	fef059e3          	blez	a5,800025d8 <iget+0x34>
    800025ea:	4098                	lw	a4,0(s1)
    800025ec:	ff3716e3          	bne	a4,s3,800025d8 <iget+0x34>
    800025f0:	40d8                	lw	a4,4(s1)
    800025f2:	ff4713e3          	bne	a4,s4,800025d8 <iget+0x34>
      ip->ref++;
    800025f6:	2785                	addiw	a5,a5,1
    800025f8:	c49c                	sw	a5,8(s1)
      release(&itable.lock);
    800025fa:	00018517          	auipc	a0,0x18
    800025fe:	42e50513          	addi	a0,a0,1070 # 8001aa28 <itable>
    80002602:	654030ef          	jal	80005c56 <release>
      return ip;
    80002606:	8926                	mv	s2,s1
    80002608:	a02d                	j	80002632 <iget+0x8e>
    if (empty == 0 && ip->ref == 0) // Remember empty slot.
    8000260a:	fbe9                	bnez	a5,800025dc <iget+0x38>
      empty = ip;
    8000260c:	8926                	mv	s2,s1
    8000260e:	b7f9                	j	800025dc <iget+0x38>
  if (empty == 0)
    80002610:	02090a63          	beqz	s2,80002644 <iget+0xa0>
  ip->dev = dev;
    80002614:	01392023          	sw	s3,0(s2)
  ip->inum = inum;
    80002618:	01492223          	sw	s4,4(s2)
  ip->ref = 1;
    8000261c:	4785                	li	a5,1
    8000261e:	00f92423          	sw	a5,8(s2)
  ip->valid = 0;
    80002622:	04092023          	sw	zero,64(s2)
  release(&itable.lock);
    80002626:	00018517          	auipc	a0,0x18
    8000262a:	40250513          	addi	a0,a0,1026 # 8001aa28 <itable>
    8000262e:	628030ef          	jal	80005c56 <release>
}
    80002632:	854a                	mv	a0,s2
    80002634:	70a2                	ld	ra,40(sp)
    80002636:	7402                	ld	s0,32(sp)
    80002638:	64e2                	ld	s1,24(sp)
    8000263a:	6942                	ld	s2,16(sp)
    8000263c:	69a2                	ld	s3,8(sp)
    8000263e:	6a02                	ld	s4,0(sp)
    80002640:	6145                	addi	sp,sp,48
    80002642:	8082                	ret
    panic("iget: no inodes");
    80002644:	00005517          	auipc	a0,0x5
    80002648:	dac50513          	addi	a0,a0,-596 # 800073f0 <etext+0x3f0>
    8000264c:	310030ef          	jal	8000595c <panic>

0000000080002650 <iinit>:
{
    80002650:	7179                	addi	sp,sp,-48
    80002652:	f406                	sd	ra,40(sp)
    80002654:	f022                	sd	s0,32(sp)
    80002656:	ec26                	sd	s1,24(sp)
    80002658:	e84a                	sd	s2,16(sp)
    8000265a:	e44e                	sd	s3,8(sp)
    8000265c:	1800                	addi	s0,sp,48
  initlock(&itable.lock, "itable");
    8000265e:	00005597          	auipc	a1,0x5
    80002662:	da258593          	addi	a1,a1,-606 # 80007400 <etext+0x400>
    80002666:	00018517          	auipc	a0,0x18
    8000266a:	3c250513          	addi	a0,a0,962 # 8001aa28 <itable>
    8000266e:	4e6030ef          	jal	80005b54 <initlock>
  for (i = 0; i < NINODE; i++) {
    80002672:	00018497          	auipc	s1,0x18
    80002676:	3de48493          	addi	s1,s1,990 # 8001aa50 <itable+0x28>
    8000267a:	0001a997          	auipc	s3,0x1a
    8000267e:	e6698993          	addi	s3,s3,-410 # 8001c4e0 <log+0x10>
    initsleeplock(&itable.inode[i].lock, "inode");
    80002682:	00005917          	auipc	s2,0x5
    80002686:	d8690913          	addi	s2,s2,-634 # 80007408 <etext+0x408>
    8000268a:	85ca                	mv	a1,s2
    8000268c:	8526                	mv	a0,s1
    8000268e:	6ab000ef          	jal	80003538 <initsleeplock>
  for (i = 0; i < NINODE; i++) {
    80002692:	08848493          	addi	s1,s1,136
    80002696:	ff349ae3          	bne	s1,s3,8000268a <iinit+0x3a>
}
    8000269a:	70a2                	ld	ra,40(sp)
    8000269c:	7402                	ld	s0,32(sp)
    8000269e:	64e2                	ld	s1,24(sp)
    800026a0:	6942                	ld	s2,16(sp)
    800026a2:	69a2                	ld	s3,8(sp)
    800026a4:	6145                	addi	sp,sp,48
    800026a6:	8082                	ret

00000000800026a8 <ialloc>:
{
    800026a8:	7139                	addi	sp,sp,-64
    800026aa:	fc06                	sd	ra,56(sp)
    800026ac:	f822                	sd	s0,48(sp)
    800026ae:	0080                	addi	s0,sp,64
  for (inum = 1; inum < sb.ninodes; inum++) {
    800026b0:	00018717          	auipc	a4,0x18
    800026b4:	36472703          	lw	a4,868(a4) # 8001aa14 <sb+0xc>
    800026b8:	4785                	li	a5,1
    800026ba:	06e7f063          	bgeu	a5,a4,8000271a <ialloc+0x72>
    800026be:	f426                	sd	s1,40(sp)
    800026c0:	f04a                	sd	s2,32(sp)
    800026c2:	ec4e                	sd	s3,24(sp)
    800026c4:	e852                	sd	s4,16(sp)
    800026c6:	e456                	sd	s5,8(sp)
    800026c8:	e05a                	sd	s6,0(sp)
    800026ca:	8aaa                	mv	s5,a0
    800026cc:	8b2e                	mv	s6,a1
    800026ce:	4905                	li	s2,1
    bp = bread(dev, IBLOCK(inum, sb));
    800026d0:	00018a17          	auipc	s4,0x18
    800026d4:	338a0a13          	addi	s4,s4,824 # 8001aa08 <sb>
    800026d8:	00495593          	srli	a1,s2,0x4
    800026dc:	018a2783          	lw	a5,24(s4)
    800026e0:	9dbd                	addw	a1,a1,a5
    800026e2:	8556                	mv	a0,s5
    800026e4:	a69ff0ef          	jal	8000214c <bread>
    800026e8:	84aa                	mv	s1,a0
    dip = (struct dinode *)bp->data + inum % IPB;
    800026ea:	05850993          	addi	s3,a0,88
    800026ee:	00f97793          	andi	a5,s2,15
    800026f2:	079a                	slli	a5,a5,0x6
    800026f4:	99be                	add	s3,s3,a5
    if (dip->type == 0) { // a free inode
    800026f6:	00099783          	lh	a5,0(s3)
    800026fa:	cb9d                	beqz	a5,80002730 <ialloc+0x88>
    brelse(bp);
    800026fc:	b59ff0ef          	jal	80002254 <brelse>
  for (inum = 1; inum < sb.ninodes; inum++) {
    80002700:	0905                	addi	s2,s2,1
    80002702:	00ca2703          	lw	a4,12(s4)
    80002706:	0009079b          	sext.w	a5,s2
    8000270a:	fce7e7e3          	bltu	a5,a4,800026d8 <ialloc+0x30>
    8000270e:	74a2                	ld	s1,40(sp)
    80002710:	7902                	ld	s2,32(sp)
    80002712:	69e2                	ld	s3,24(sp)
    80002714:	6a42                	ld	s4,16(sp)
    80002716:	6aa2                	ld	s5,8(sp)
    80002718:	6b02                	ld	s6,0(sp)
  printk("ialloc: no inodes\n");
    8000271a:	00005517          	auipc	a0,0x5
    8000271e:	cf650513          	addi	a0,a0,-778 # 80007410 <etext+0x410>
    80002722:	755020ef          	jal	80005676 <printk>
  return 0;
    80002726:	4501                	li	a0,0
}
    80002728:	70e2                	ld	ra,56(sp)
    8000272a:	7442                	ld	s0,48(sp)
    8000272c:	6121                	addi	sp,sp,64
    8000272e:	8082                	ret
      memset(dip, 0, sizeof(*dip));
    80002730:	04000613          	li	a2,64
    80002734:	4581                	li	a1,0
    80002736:	854e                	mv	a0,s3
    80002738:	9fdfd0ef          	jal	80000134 <memset>
      dip->type = type;
    8000273c:	01699023          	sh	s6,0(s3)
      log_write(bp); // mark it allocated on the disk
    80002740:	8526                	mv	a0,s1
    80002742:	4c5000ef          	jal	80003406 <log_write>
      brelse(bp);
    80002746:	8526                	mv	a0,s1
    80002748:	b0dff0ef          	jal	80002254 <brelse>
      return iget(dev, inum);
    8000274c:	0009059b          	sext.w	a1,s2
    80002750:	8556                	mv	a0,s5
    80002752:	e53ff0ef          	jal	800025a4 <iget>
    80002756:	74a2                	ld	s1,40(sp)
    80002758:	7902                	ld	s2,32(sp)
    8000275a:	69e2                	ld	s3,24(sp)
    8000275c:	6a42                	ld	s4,16(sp)
    8000275e:	6aa2                	ld	s5,8(sp)
    80002760:	6b02                	ld	s6,0(sp)
    80002762:	b7d9                	j	80002728 <ialloc+0x80>

0000000080002764 <iupdate>:
{
    80002764:	1101                	addi	sp,sp,-32
    80002766:	ec06                	sd	ra,24(sp)
    80002768:	e822                	sd	s0,16(sp)
    8000276a:	e426                	sd	s1,8(sp)
    8000276c:	e04a                	sd	s2,0(sp)
    8000276e:	1000                	addi	s0,sp,32
    80002770:	84aa                	mv	s1,a0
  bp = bread(ip->dev, IBLOCK(ip->inum, sb));
    80002772:	415c                	lw	a5,4(a0)
    80002774:	0047d79b          	srliw	a5,a5,0x4
    80002778:	00018597          	auipc	a1,0x18
    8000277c:	2a85a583          	lw	a1,680(a1) # 8001aa20 <sb+0x18>
    80002780:	9dbd                	addw	a1,a1,a5
    80002782:	4108                	lw	a0,0(a0)
    80002784:	9c9ff0ef          	jal	8000214c <bread>
    80002788:	892a                	mv	s2,a0
  dip = (struct dinode *)bp->data + ip->inum % IPB;
    8000278a:	05850793          	addi	a5,a0,88
    8000278e:	40d8                	lw	a4,4(s1)
    80002790:	8b3d                	andi	a4,a4,15
    80002792:	071a                	slli	a4,a4,0x6
    80002794:	97ba                	add	a5,a5,a4
  dip->type = ip->type;
    80002796:	04449703          	lh	a4,68(s1)
    8000279a:	00e79023          	sh	a4,0(a5)
  dip->major = ip->major;
    8000279e:	04649703          	lh	a4,70(s1)
    800027a2:	00e79123          	sh	a4,2(a5)
  dip->minor = ip->minor;
    800027a6:	04849703          	lh	a4,72(s1)
    800027aa:	00e79223          	sh	a4,4(a5)
  dip->nlink = ip->nlink;
    800027ae:	04a49703          	lh	a4,74(s1)
    800027b2:	00e79323          	sh	a4,6(a5)
  dip->size = ip->size;
    800027b6:	44f8                	lw	a4,76(s1)
    800027b8:	c798                	sw	a4,8(a5)
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
    800027ba:	03400613          	li	a2,52
    800027be:	05048593          	addi	a1,s1,80
    800027c2:	00c78513          	addi	a0,a5,12
    800027c6:	9cbfd0ef          	jal	80000190 <memmove>
  log_write(bp);
    800027ca:	854a                	mv	a0,s2
    800027cc:	43b000ef          	jal	80003406 <log_write>
  brelse(bp);
    800027d0:	854a                	mv	a0,s2
    800027d2:	a83ff0ef          	jal	80002254 <brelse>
}
    800027d6:	60e2                	ld	ra,24(sp)
    800027d8:	6442                	ld	s0,16(sp)
    800027da:	64a2                	ld	s1,8(sp)
    800027dc:	6902                	ld	s2,0(sp)
    800027de:	6105                	addi	sp,sp,32
    800027e0:	8082                	ret

00000000800027e2 <idup>:
{
    800027e2:	1101                	addi	sp,sp,-32
    800027e4:	ec06                	sd	ra,24(sp)
    800027e6:	e822                	sd	s0,16(sp)
    800027e8:	e426                	sd	s1,8(sp)
    800027ea:	1000                	addi	s0,sp,32
    800027ec:	84aa                	mv	s1,a0
  acquire(&itable.lock);
    800027ee:	00018517          	auipc	a0,0x18
    800027f2:	23a50513          	addi	a0,a0,570 # 8001aa28 <itable>
    800027f6:	3d4030ef          	jal	80005bca <acquire>
  ip->ref++;
    800027fa:	449c                	lw	a5,8(s1)
    800027fc:	2785                	addiw	a5,a5,1
    800027fe:	c49c                	sw	a5,8(s1)
  release(&itable.lock);
    80002800:	00018517          	auipc	a0,0x18
    80002804:	22850513          	addi	a0,a0,552 # 8001aa28 <itable>
    80002808:	44e030ef          	jal	80005c56 <release>
}
    8000280c:	8526                	mv	a0,s1
    8000280e:	60e2                	ld	ra,24(sp)
    80002810:	6442                	ld	s0,16(sp)
    80002812:	64a2                	ld	s1,8(sp)
    80002814:	6105                	addi	sp,sp,32
    80002816:	8082                	ret

0000000080002818 <ilock>:
{
    80002818:	1101                	addi	sp,sp,-32
    8000281a:	ec06                	sd	ra,24(sp)
    8000281c:	e822                	sd	s0,16(sp)
    8000281e:	e426                	sd	s1,8(sp)
    80002820:	1000                	addi	s0,sp,32
  if (ip == 0 || ip->ref < 1)
    80002822:	cd19                	beqz	a0,80002840 <ilock+0x28>
    80002824:	84aa                	mv	s1,a0
    80002826:	451c                	lw	a5,8(a0)
    80002828:	00f05c63          	blez	a5,80002840 <ilock+0x28>
  acquiresleep(&ip->lock);
    8000282c:	0541                	addi	a0,a0,16
    8000282e:	541000ef          	jal	8000356e <acquiresleep>
  if (ip->valid == 0) {
    80002832:	40bc                	lw	a5,64(s1)
    80002834:	cf89                	beqz	a5,8000284e <ilock+0x36>
}
    80002836:	60e2                	ld	ra,24(sp)
    80002838:	6442                	ld	s0,16(sp)
    8000283a:	64a2                	ld	s1,8(sp)
    8000283c:	6105                	addi	sp,sp,32
    8000283e:	8082                	ret
    80002840:	e04a                	sd	s2,0(sp)
    panic("ilock");
    80002842:	00005517          	auipc	a0,0x5
    80002846:	be650513          	addi	a0,a0,-1050 # 80007428 <etext+0x428>
    8000284a:	112030ef          	jal	8000595c <panic>
    8000284e:	e04a                	sd	s2,0(sp)
    bp = bread(ip->dev, IBLOCK(ip->inum, sb));
    80002850:	40dc                	lw	a5,4(s1)
    80002852:	0047d79b          	srliw	a5,a5,0x4
    80002856:	00018597          	auipc	a1,0x18
    8000285a:	1ca5a583          	lw	a1,458(a1) # 8001aa20 <sb+0x18>
    8000285e:	9dbd                	addw	a1,a1,a5
    80002860:	4088                	lw	a0,0(s1)
    80002862:	8ebff0ef          	jal	8000214c <bread>
    80002866:	892a                	mv	s2,a0
    dip = (struct dinode *)bp->data + ip->inum % IPB;
    80002868:	05850593          	addi	a1,a0,88
    8000286c:	40dc                	lw	a5,4(s1)
    8000286e:	8bbd                	andi	a5,a5,15
    80002870:	079a                	slli	a5,a5,0x6
    80002872:	95be                	add	a1,a1,a5
    ip->type = dip->type;
    80002874:	00059783          	lh	a5,0(a1)
    80002878:	04f49223          	sh	a5,68(s1)
    ip->major = dip->major;
    8000287c:	00259783          	lh	a5,2(a1)
    80002880:	04f49323          	sh	a5,70(s1)
    ip->minor = dip->minor;
    80002884:	00459783          	lh	a5,4(a1)
    80002888:	04f49423          	sh	a5,72(s1)
    ip->nlink = dip->nlink;
    8000288c:	00659783          	lh	a5,6(a1)
    80002890:	04f49523          	sh	a5,74(s1)
    ip->size = dip->size;
    80002894:	459c                	lw	a5,8(a1)
    80002896:	c4fc                	sw	a5,76(s1)
    memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
    80002898:	03400613          	li	a2,52
    8000289c:	05b1                	addi	a1,a1,12
    8000289e:	05048513          	addi	a0,s1,80
    800028a2:	8effd0ef          	jal	80000190 <memmove>
    brelse(bp);
    800028a6:	854a                	mv	a0,s2
    800028a8:	9adff0ef          	jal	80002254 <brelse>
    ip->valid = 1;
    800028ac:	4785                	li	a5,1
    800028ae:	c0bc                	sw	a5,64(s1)
    if (ip->type == 0)
    800028b0:	04449783          	lh	a5,68(s1)
    800028b4:	c399                	beqz	a5,800028ba <ilock+0xa2>
    800028b6:	6902                	ld	s2,0(sp)
    800028b8:	bfbd                	j	80002836 <ilock+0x1e>
      panic("ilock: no type");
    800028ba:	00005517          	auipc	a0,0x5
    800028be:	b7650513          	addi	a0,a0,-1162 # 80007430 <etext+0x430>
    800028c2:	09a030ef          	jal	8000595c <panic>

00000000800028c6 <iunlock>:
{
    800028c6:	1101                	addi	sp,sp,-32
    800028c8:	ec06                	sd	ra,24(sp)
    800028ca:	e822                	sd	s0,16(sp)
    800028cc:	e426                	sd	s1,8(sp)
    800028ce:	e04a                	sd	s2,0(sp)
    800028d0:	1000                	addi	s0,sp,32
  if (ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
    800028d2:	c505                	beqz	a0,800028fa <iunlock+0x34>
    800028d4:	84aa                	mv	s1,a0
    800028d6:	01050913          	addi	s2,a0,16
    800028da:	854a                	mv	a0,s2
    800028dc:	51f000ef          	jal	800035fa <holdingsleep>
    800028e0:	cd09                	beqz	a0,800028fa <iunlock+0x34>
    800028e2:	449c                	lw	a5,8(s1)
    800028e4:	00f05b63          	blez	a5,800028fa <iunlock+0x34>
  releasesleep(&ip->lock);
    800028e8:	854a                	mv	a0,s2
    800028ea:	4d9000ef          	jal	800035c2 <releasesleep>
}
    800028ee:	60e2                	ld	ra,24(sp)
    800028f0:	6442                	ld	s0,16(sp)
    800028f2:	64a2                	ld	s1,8(sp)
    800028f4:	6902                	ld	s2,0(sp)
    800028f6:	6105                	addi	sp,sp,32
    800028f8:	8082                	ret
    panic("iunlock");
    800028fa:	00005517          	auipc	a0,0x5
    800028fe:	b4650513          	addi	a0,a0,-1210 # 80007440 <etext+0x440>
    80002902:	05a030ef          	jal	8000595c <panic>

0000000080002906 <itrunc>:

// Truncate inode (discard contents).
// Caller must hold ip->lock.
void
itrunc(struct inode *ip)
{
    80002906:	7179                	addi	sp,sp,-48
    80002908:	f406                	sd	ra,40(sp)
    8000290a:	f022                	sd	s0,32(sp)
    8000290c:	ec26                	sd	s1,24(sp)
    8000290e:	e84a                	sd	s2,16(sp)
    80002910:	e44e                	sd	s3,8(sp)
    80002912:	1800                	addi	s0,sp,48
    80002914:	89aa                	mv	s3,a0
  int i, j;
  struct buf *bp;
  uint *a;

  for (i = 0; i < NDIRECT; i++) {
    80002916:	05050493          	addi	s1,a0,80
    8000291a:	08050913          	addi	s2,a0,128
    8000291e:	a021                	j	80002926 <itrunc+0x20>
    80002920:	0491                	addi	s1,s1,4
    80002922:	01248b63          	beq	s1,s2,80002938 <itrunc+0x32>
    if (ip->addrs[i]) {
    80002926:	408c                	lw	a1,0(s1)
    80002928:	dde5                	beqz	a1,80002920 <itrunc+0x1a>
      bfree(ip->dev, ip->addrs[i]);
    8000292a:	0009a503          	lw	a0,0(s3)
    8000292e:	a17ff0ef          	jal	80002344 <bfree>
      ip->addrs[i] = 0;
    80002932:	0004a023          	sw	zero,0(s1)
    80002936:	b7ed                	j	80002920 <itrunc+0x1a>
    }
  }

  if (ip->addrs[NDIRECT]) {
    80002938:	0809a583          	lw	a1,128(s3)
    8000293c:	ed89                	bnez	a1,80002956 <itrunc+0x50>
    brelse(bp);
    bfree(ip->dev, ip->addrs[NDIRECT]);
    ip->addrs[NDIRECT] = 0;
  }

  ip->size = 0;
    8000293e:	0409a623          	sw	zero,76(s3)
  iupdate(ip);
    80002942:	854e                	mv	a0,s3
    80002944:	e21ff0ef          	jal	80002764 <iupdate>
}
    80002948:	70a2                	ld	ra,40(sp)
    8000294a:	7402                	ld	s0,32(sp)
    8000294c:	64e2                	ld	s1,24(sp)
    8000294e:	6942                	ld	s2,16(sp)
    80002950:	69a2                	ld	s3,8(sp)
    80002952:	6145                	addi	sp,sp,48
    80002954:	8082                	ret
    80002956:	e052                	sd	s4,0(sp)
    bp = bread(ip->dev, ip->addrs[NDIRECT]);
    80002958:	0009a503          	lw	a0,0(s3)
    8000295c:	ff0ff0ef          	jal	8000214c <bread>
    80002960:	8a2a                	mv	s4,a0
    for (j = 0; j < NINDIRECT; j++) {
    80002962:	05850493          	addi	s1,a0,88
    80002966:	45850913          	addi	s2,a0,1112
    8000296a:	a021                	j	80002972 <itrunc+0x6c>
    8000296c:	0491                	addi	s1,s1,4
    8000296e:	01248963          	beq	s1,s2,80002980 <itrunc+0x7a>
      if (a[j])
    80002972:	408c                	lw	a1,0(s1)
    80002974:	dde5                	beqz	a1,8000296c <itrunc+0x66>
        bfree(ip->dev, a[j]);
    80002976:	0009a503          	lw	a0,0(s3)
    8000297a:	9cbff0ef          	jal	80002344 <bfree>
    8000297e:	b7fd                	j	8000296c <itrunc+0x66>
    brelse(bp);
    80002980:	8552                	mv	a0,s4
    80002982:	8d3ff0ef          	jal	80002254 <brelse>
    bfree(ip->dev, ip->addrs[NDIRECT]);
    80002986:	0809a583          	lw	a1,128(s3)
    8000298a:	0009a503          	lw	a0,0(s3)
    8000298e:	9b7ff0ef          	jal	80002344 <bfree>
    ip->addrs[NDIRECT] = 0;
    80002992:	0809a023          	sw	zero,128(s3)
    80002996:	6a02                	ld	s4,0(sp)
    80002998:	b75d                	j	8000293e <itrunc+0x38>

000000008000299a <iput>:
{
    8000299a:	7179                	addi	sp,sp,-48
    8000299c:	f406                	sd	ra,40(sp)
    8000299e:	f022                	sd	s0,32(sp)
    800029a0:	ec26                	sd	s1,24(sp)
    800029a2:	1800                	addi	s0,sp,48
    800029a4:	84aa                	mv	s1,a0
  acquire(&itable.lock);
    800029a6:	00018517          	auipc	a0,0x18
    800029aa:	08250513          	addi	a0,a0,130 # 8001aa28 <itable>
    800029ae:	21c030ef          	jal	80005bca <acquire>
  int last = (ip->ref == 1 && ip->valid && ip->nlink == 0);
    800029b2:	449c                	lw	a5,8(s1)
    800029b4:	4705                	li	a4,1
    800029b6:	00e78f63          	beq	a5,a4,800029d4 <iput+0x3a>
  ip->ref--;
    800029ba:	37fd                	addiw	a5,a5,-1
    800029bc:	c49c                	sw	a5,8(s1)
  release(&itable.lock);
    800029be:	00018517          	auipc	a0,0x18
    800029c2:	06a50513          	addi	a0,a0,106 # 8001aa28 <itable>
    800029c6:	290030ef          	jal	80005c56 <release>
}
    800029ca:	70a2                	ld	ra,40(sp)
    800029cc:	7402                	ld	s0,32(sp)
    800029ce:	64e2                	ld	s1,24(sp)
    800029d0:	6145                	addi	sp,sp,48
    800029d2:	8082                	ret
  int last = (ip->ref == 1 && ip->valid && ip->nlink == 0);
    800029d4:	40b8                	lw	a4,64(s1)
    800029d6:	d375                	beqz	a4,800029ba <iput+0x20>
    800029d8:	e84a                	sd	s2,16(sp)
    800029da:	e052                	sd	s4,0(sp)
  uint dev = ip->dev, inum = ip->inum;
    800029dc:	0004aa03          	lw	s4,0(s1)
    800029e0:	0044a903          	lw	s2,4(s1)
  if (last) {
    800029e4:	04a49703          	lh	a4,74(s1)
    800029e8:	ef35                	bnez	a4,80002a64 <iput+0xca>
    800029ea:	e44e                	sd	s3,8(sp)
    acquiresleep(&ip->lock);
    800029ec:	01048993          	addi	s3,s1,16
    800029f0:	854e                	mv	a0,s3
    800029f2:	37d000ef          	jal	8000356e <acquiresleep>
    release(&itable.lock);
    800029f6:	00018517          	auipc	a0,0x18
    800029fa:	03250513          	addi	a0,a0,50 # 8001aa28 <itable>
    800029fe:	258030ef          	jal	80005c56 <release>
    itrunc(ip); // free the data blocks (type stays nonzero on disk)
    80002a02:	8526                	mv	a0,s1
    80002a04:	f03ff0ef          	jal	80002906 <itrunc>
    ip->valid = 0;
    80002a08:	0404a023          	sw	zero,64(s1)
    releasesleep(&ip->lock);
    80002a0c:	854e                	mv	a0,s3
    80002a0e:	3b5000ef          	jal	800035c2 <releasesleep>
    acquire(&itable.lock);
    80002a12:	00018517          	auipc	a0,0x18
    80002a16:	01650513          	addi	a0,a0,22 # 8001aa28 <itable>
    80002a1a:	1b0030ef          	jal	80005bca <acquire>
  ip->ref--;
    80002a1e:	449c                	lw	a5,8(s1)
    80002a20:	37fd                	addiw	a5,a5,-1
    80002a22:	c49c                	sw	a5,8(s1)
  release(&itable.lock);
    80002a24:	00018517          	auipc	a0,0x18
    80002a28:	00450513          	addi	a0,a0,4 # 8001aa28 <itable>
    80002a2c:	22a030ef          	jal	80005c56 <release>
  struct buf *bp = bread(dev, IBLOCK(inum, sb));
    80002a30:	0049559b          	srliw	a1,s2,0x4
    80002a34:	00018797          	auipc	a5,0x18
    80002a38:	fec7a783          	lw	a5,-20(a5) # 8001aa20 <sb+0x18>
    80002a3c:	9dbd                	addw	a1,a1,a5
    80002a3e:	8552                	mv	a0,s4
    80002a40:	f0cff0ef          	jal	8000214c <bread>
    80002a44:	84aa                	mv	s1,a0
  struct dinode *dip = (struct dinode *)bp->data + inum % IPB;
    80002a46:	00f97913          	andi	s2,s2,15
  dip->type = 0;
    80002a4a:	091a                	slli	s2,s2,0x6
    80002a4c:	992a                	add	s2,s2,a0
    80002a4e:	04091c23          	sh	zero,88(s2)
  log_write(bp);
    80002a52:	1b5000ef          	jal	80003406 <log_write>
  brelse(bp);
    80002a56:	8526                	mv	a0,s1
    80002a58:	ffcff0ef          	jal	80002254 <brelse>
}
    80002a5c:	6942                	ld	s2,16(sp)
    80002a5e:	69a2                	ld	s3,8(sp)
    80002a60:	6a02                	ld	s4,0(sp)
    80002a62:	b7a5                	j	800029ca <iput+0x30>
    80002a64:	6942                	ld	s2,16(sp)
    80002a66:	6a02                	ld	s4,0(sp)
    80002a68:	bf89                	j	800029ba <iput+0x20>

0000000080002a6a <iunlockput>:
{
    80002a6a:	1101                	addi	sp,sp,-32
    80002a6c:	ec06                	sd	ra,24(sp)
    80002a6e:	e822                	sd	s0,16(sp)
    80002a70:	e426                	sd	s1,8(sp)
    80002a72:	1000                	addi	s0,sp,32
    80002a74:	84aa                	mv	s1,a0
  iunlock(ip);
    80002a76:	e51ff0ef          	jal	800028c6 <iunlock>
  iput(ip);
    80002a7a:	8526                	mv	a0,s1
    80002a7c:	f1fff0ef          	jal	8000299a <iput>
}
    80002a80:	60e2                	ld	ra,24(sp)
    80002a82:	6442                	ld	s0,16(sp)
    80002a84:	64a2                	ld	s1,8(sp)
    80002a86:	6105                	addi	sp,sp,32
    80002a88:	8082                	ret

0000000080002a8a <ireclaim>:
  for (int inum = 1; inum < sb.ninodes; inum++) {
    80002a8a:	00018717          	auipc	a4,0x18
    80002a8e:	f8a72703          	lw	a4,-118(a4) # 8001aa14 <sb+0xc>
    80002a92:	4785                	li	a5,1
    80002a94:	0ae7ff63          	bgeu	a5,a4,80002b52 <ireclaim+0xc8>
{
    80002a98:	7139                	addi	sp,sp,-64
    80002a9a:	fc06                	sd	ra,56(sp)
    80002a9c:	f822                	sd	s0,48(sp)
    80002a9e:	f426                	sd	s1,40(sp)
    80002aa0:	f04a                	sd	s2,32(sp)
    80002aa2:	ec4e                	sd	s3,24(sp)
    80002aa4:	e852                	sd	s4,16(sp)
    80002aa6:	e456                	sd	s5,8(sp)
    80002aa8:	e05a                	sd	s6,0(sp)
    80002aaa:	0080                	addi	s0,sp,64
  for (int inum = 1; inum < sb.ninodes; inum++) {
    80002aac:	4485                	li	s1,1
    struct buf *bp = bread(dev, IBLOCK(inum, sb));
    80002aae:	00050a1b          	sext.w	s4,a0
    80002ab2:	00018a97          	auipc	s5,0x18
    80002ab6:	f56a8a93          	addi	s5,s5,-170 # 8001aa08 <sb>
      printk("ireclaim: orphaned inode %d\n", inum);
    80002aba:	00005b17          	auipc	s6,0x5
    80002abe:	98eb0b13          	addi	s6,s6,-1650 # 80007448 <etext+0x448>
    80002ac2:	a099                	j	80002b08 <ireclaim+0x7e>
    80002ac4:	85ce                	mv	a1,s3
    80002ac6:	855a                	mv	a0,s6
    80002ac8:	3af020ef          	jal	80005676 <printk>
      ip = iget(dev, inum);
    80002acc:	85ce                	mv	a1,s3
    80002ace:	8552                	mv	a0,s4
    80002ad0:	ad5ff0ef          	jal	800025a4 <iget>
    80002ad4:	89aa                	mv	s3,a0
    brelse(bp);
    80002ad6:	854a                	mv	a0,s2
    80002ad8:	f7cff0ef          	jal	80002254 <brelse>
    if (ip) {
    80002adc:	00098f63          	beqz	s3,80002afa <ireclaim+0x70>
      begin_op();
    80002ae0:	780000ef          	jal	80003260 <begin_op>
      ilock(ip);
    80002ae4:	854e                	mv	a0,s3
    80002ae6:	d33ff0ef          	jal	80002818 <ilock>
      iunlock(ip);
    80002aea:	854e                	mv	a0,s3
    80002aec:	ddbff0ef          	jal	800028c6 <iunlock>
      iput(ip);
    80002af0:	854e                	mv	a0,s3
    80002af2:	ea9ff0ef          	jal	8000299a <iput>
      end_op();
    80002af6:	7f0000ef          	jal	800032e6 <end_op>
  for (int inum = 1; inum < sb.ninodes; inum++) {
    80002afa:	0485                	addi	s1,s1,1
    80002afc:	00caa703          	lw	a4,12(s5)
    80002b00:	0004879b          	sext.w	a5,s1
    80002b04:	02e7fd63          	bgeu	a5,a4,80002b3e <ireclaim+0xb4>
    80002b08:	0004899b          	sext.w	s3,s1
    struct buf *bp = bread(dev, IBLOCK(inum, sb));
    80002b0c:	0044d593          	srli	a1,s1,0x4
    80002b10:	018aa783          	lw	a5,24(s5)
    80002b14:	9dbd                	addw	a1,a1,a5
    80002b16:	8552                	mv	a0,s4
    80002b18:	e34ff0ef          	jal	8000214c <bread>
    80002b1c:	892a                	mv	s2,a0
    struct dinode *dip = (struct dinode *)bp->data + inum % IPB;
    80002b1e:	05850793          	addi	a5,a0,88
    80002b22:	00f9f713          	andi	a4,s3,15
    80002b26:	071a                	slli	a4,a4,0x6
    80002b28:	97ba                	add	a5,a5,a4
    if (dip->type != 0 && dip->nlink == 0) { // is an orphaned inode
    80002b2a:	00079703          	lh	a4,0(a5)
    80002b2e:	c701                	beqz	a4,80002b36 <ireclaim+0xac>
    80002b30:	00679783          	lh	a5,6(a5)
    80002b34:	dbc1                	beqz	a5,80002ac4 <ireclaim+0x3a>
    brelse(bp);
    80002b36:	854a                	mv	a0,s2
    80002b38:	f1cff0ef          	jal	80002254 <brelse>
    if (ip) {
    80002b3c:	bf7d                	j	80002afa <ireclaim+0x70>
}
    80002b3e:	70e2                	ld	ra,56(sp)
    80002b40:	7442                	ld	s0,48(sp)
    80002b42:	74a2                	ld	s1,40(sp)
    80002b44:	7902                	ld	s2,32(sp)
    80002b46:	69e2                	ld	s3,24(sp)
    80002b48:	6a42                	ld	s4,16(sp)
    80002b4a:	6aa2                	ld	s5,8(sp)
    80002b4c:	6b02                	ld	s6,0(sp)
    80002b4e:	6121                	addi	sp,sp,64
    80002b50:	8082                	ret
    80002b52:	8082                	ret

0000000080002b54 <fsinit>:
{
    80002b54:	7179                	addi	sp,sp,-48
    80002b56:	f406                	sd	ra,40(sp)
    80002b58:	f022                	sd	s0,32(sp)
    80002b5a:	ec26                	sd	s1,24(sp)
    80002b5c:	e84a                	sd	s2,16(sp)
    80002b5e:	e44e                	sd	s3,8(sp)
    80002b60:	1800                	addi	s0,sp,48
    80002b62:	84aa                	mv	s1,a0
  bp = bread(dev, 1);
    80002b64:	4585                	li	a1,1
    80002b66:	de6ff0ef          	jal	8000214c <bread>
    80002b6a:	892a                	mv	s2,a0
  memmove(sb, bp->data, sizeof(*sb));
    80002b6c:	00018997          	auipc	s3,0x18
    80002b70:	e9c98993          	addi	s3,s3,-356 # 8001aa08 <sb>
    80002b74:	02000613          	li	a2,32
    80002b78:	05850593          	addi	a1,a0,88
    80002b7c:	854e                	mv	a0,s3
    80002b7e:	e12fd0ef          	jal	80000190 <memmove>
  brelse(bp);
    80002b82:	854a                	mv	a0,s2
    80002b84:	ed0ff0ef          	jal	80002254 <brelse>
  if (sb.magic != FSMAGIC)
    80002b88:	0009a703          	lw	a4,0(s3)
    80002b8c:	102037b7          	lui	a5,0x10203
    80002b90:	04078793          	addi	a5,a5,64 # 10203040 <_entry-0x6fdfcfc0>
    80002b94:	02f71363          	bne	a4,a5,80002bba <fsinit+0x66>
  initlog(dev, &sb);
    80002b98:	00018597          	auipc	a1,0x18
    80002b9c:	e7058593          	addi	a1,a1,-400 # 8001aa08 <sb>
    80002ba0:	8526                	mv	a0,s1
    80002ba2:	640000ef          	jal	800031e2 <initlog>
  ireclaim(dev);
    80002ba6:	8526                	mv	a0,s1
    80002ba8:	ee3ff0ef          	jal	80002a8a <ireclaim>
}
    80002bac:	70a2                	ld	ra,40(sp)
    80002bae:	7402                	ld	s0,32(sp)
    80002bb0:	64e2                	ld	s1,24(sp)
    80002bb2:	6942                	ld	s2,16(sp)
    80002bb4:	69a2                	ld	s3,8(sp)
    80002bb6:	6145                	addi	sp,sp,48
    80002bb8:	8082                	ret
    panic("invalid file system");
    80002bba:	00005517          	auipc	a0,0x5
    80002bbe:	8ae50513          	addi	a0,a0,-1874 # 80007468 <etext+0x468>
    80002bc2:	59b020ef          	jal	8000595c <panic>

0000000080002bc6 <stati>:

// Copy stat information from inode.
// Caller must hold ip->lock.
void
stati(struct inode *ip, struct stat *st)
{
    80002bc6:	1141                	addi	sp,sp,-16
    80002bc8:	e422                	sd	s0,8(sp)
    80002bca:	0800                	addi	s0,sp,16
  st->dev = ip->dev;
    80002bcc:	411c                	lw	a5,0(a0)
    80002bce:	c19c                	sw	a5,0(a1)
  st->ino = ip->inum;
    80002bd0:	415c                	lw	a5,4(a0)
    80002bd2:	c1dc                	sw	a5,4(a1)
  st->type = ip->type;
    80002bd4:	04451783          	lh	a5,68(a0)
    80002bd8:	00f59423          	sh	a5,8(a1)
  st->nlink = ip->nlink;
    80002bdc:	04a51783          	lh	a5,74(a0)
    80002be0:	00f59523          	sh	a5,10(a1)
  st->size = ip->size;
    80002be4:	04c56783          	lwu	a5,76(a0)
    80002be8:	e99c                	sd	a5,16(a1)
}
    80002bea:	6422                	ld	s0,8(sp)
    80002bec:	0141                	addi	sp,sp,16
    80002bee:	8082                	ret

0000000080002bf0 <readi>:
readi(struct inode *ip, int user_dst, uint64 dst, uint off, uint n)
{
  uint tot, m;
  struct buf *bp;

  if (off > ip->size || off + n < off)
    80002bf0:	457c                	lw	a5,76(a0)
    80002bf2:	0ed7eb63          	bltu	a5,a3,80002ce8 <readi+0xf8>
{
    80002bf6:	7159                	addi	sp,sp,-112
    80002bf8:	f486                	sd	ra,104(sp)
    80002bfa:	f0a2                	sd	s0,96(sp)
    80002bfc:	eca6                	sd	s1,88(sp)
    80002bfe:	e0d2                	sd	s4,64(sp)
    80002c00:	fc56                	sd	s5,56(sp)
    80002c02:	f85a                	sd	s6,48(sp)
    80002c04:	f45e                	sd	s7,40(sp)
    80002c06:	1880                	addi	s0,sp,112
    80002c08:	8b2a                	mv	s6,a0
    80002c0a:	8bae                	mv	s7,a1
    80002c0c:	8a32                	mv	s4,a2
    80002c0e:	84b6                	mv	s1,a3
    80002c10:	8aba                	mv	s5,a4
  if (off > ip->size || off + n < off)
    80002c12:	9f35                	addw	a4,a4,a3
    return 0;
    80002c14:	4501                	li	a0,0
  if (off > ip->size || off + n < off)
    80002c16:	0cd76063          	bltu	a4,a3,80002cd6 <readi+0xe6>
    80002c1a:	e4ce                	sd	s3,72(sp)
  if (off + n > ip->size)
    80002c1c:	00e7f463          	bgeu	a5,a4,80002c24 <readi+0x34>
    n = ip->size - off;
    80002c20:	40d78abb          	subw	s5,a5,a3

  for (tot = 0; tot < n; tot += m, off += m, dst += m) {
    80002c24:	080a8f63          	beqz	s5,80002cc2 <readi+0xd2>
    80002c28:	e8ca                	sd	s2,80(sp)
    80002c2a:	f062                	sd	s8,32(sp)
    80002c2c:	ec66                	sd	s9,24(sp)
    80002c2e:	e86a                	sd	s10,16(sp)
    80002c30:	e46e                	sd	s11,8(sp)
    80002c32:	4981                	li	s3,0
    uint addr = bmap(ip, off / BSIZE);
    if (addr == 0)
      break;
    bp = bread(ip->dev, addr);
    m = min(n - tot, BSIZE - off % BSIZE);
    80002c34:	40000c93          	li	s9,1024
    if (either_copyout(user_dst, dst, bp->data + (off % BSIZE), m) == -1) {
    80002c38:	5c7d                	li	s8,-1
    80002c3a:	a80d                	j	80002c6c <readi+0x7c>
    80002c3c:	020d1d93          	slli	s11,s10,0x20
    80002c40:	020ddd93          	srli	s11,s11,0x20
    80002c44:	05890613          	addi	a2,s2,88
    80002c48:	86ee                	mv	a3,s11
    80002c4a:	963a                	add	a2,a2,a4
    80002c4c:	85d2                	mv	a1,s4
    80002c4e:	855e                	mv	a0,s7
    80002c50:	b0dfe0ef          	jal	8000175c <either_copyout>
    80002c54:	05850763          	beq	a0,s8,80002ca2 <readi+0xb2>
      brelse(bp);
      tot = -1;
      break;
    }
    brelse(bp);
    80002c58:	854a                	mv	a0,s2
    80002c5a:	dfaff0ef          	jal	80002254 <brelse>
  for (tot = 0; tot < n; tot += m, off += m, dst += m) {
    80002c5e:	013d09bb          	addw	s3,s10,s3
    80002c62:	009d04bb          	addw	s1,s10,s1
    80002c66:	9a6e                	add	s4,s4,s11
    80002c68:	0559f763          	bgeu	s3,s5,80002cb6 <readi+0xc6>
    uint addr = bmap(ip, off / BSIZE);
    80002c6c:	00a4d59b          	srliw	a1,s1,0xa
    80002c70:	855a                	mv	a0,s6
    80002c72:	85fff0ef          	jal	800024d0 <bmap>
    80002c76:	0005059b          	sext.w	a1,a0
    if (addr == 0)
    80002c7a:	c5b1                	beqz	a1,80002cc6 <readi+0xd6>
    bp = bread(ip->dev, addr);
    80002c7c:	000b2503          	lw	a0,0(s6)
    80002c80:	cccff0ef          	jal	8000214c <bread>
    80002c84:	892a                	mv	s2,a0
    m = min(n - tot, BSIZE - off % BSIZE);
    80002c86:	3ff4f713          	andi	a4,s1,1023
    80002c8a:	40ec87bb          	subw	a5,s9,a4
    80002c8e:	413a86bb          	subw	a3,s5,s3
    80002c92:	8d3e                	mv	s10,a5
    80002c94:	2781                	sext.w	a5,a5
    80002c96:	0006861b          	sext.w	a2,a3
    80002c9a:	faf671e3          	bgeu	a2,a5,80002c3c <readi+0x4c>
    80002c9e:	8d36                	mv	s10,a3
    80002ca0:	bf71                	j	80002c3c <readi+0x4c>
      brelse(bp);
    80002ca2:	854a                	mv	a0,s2
    80002ca4:	db0ff0ef          	jal	80002254 <brelse>
      tot = -1;
    80002ca8:	59fd                	li	s3,-1
      break;
    80002caa:	6946                	ld	s2,80(sp)
    80002cac:	7c02                	ld	s8,32(sp)
    80002cae:	6ce2                	ld	s9,24(sp)
    80002cb0:	6d42                	ld	s10,16(sp)
    80002cb2:	6da2                	ld	s11,8(sp)
    80002cb4:	a831                	j	80002cd0 <readi+0xe0>
    80002cb6:	6946                	ld	s2,80(sp)
    80002cb8:	7c02                	ld	s8,32(sp)
    80002cba:	6ce2                	ld	s9,24(sp)
    80002cbc:	6d42                	ld	s10,16(sp)
    80002cbe:	6da2                	ld	s11,8(sp)
    80002cc0:	a801                	j	80002cd0 <readi+0xe0>
  for (tot = 0; tot < n; tot += m, off += m, dst += m) {
    80002cc2:	89d6                	mv	s3,s5
    80002cc4:	a031                	j	80002cd0 <readi+0xe0>
    80002cc6:	6946                	ld	s2,80(sp)
    80002cc8:	7c02                	ld	s8,32(sp)
    80002cca:	6ce2                	ld	s9,24(sp)
    80002ccc:	6d42                	ld	s10,16(sp)
    80002cce:	6da2                	ld	s11,8(sp)
  }
  return tot;
    80002cd0:	0009851b          	sext.w	a0,s3
    80002cd4:	69a6                	ld	s3,72(sp)
}
    80002cd6:	70a6                	ld	ra,104(sp)
    80002cd8:	7406                	ld	s0,96(sp)
    80002cda:	64e6                	ld	s1,88(sp)
    80002cdc:	6a06                	ld	s4,64(sp)
    80002cde:	7ae2                	ld	s5,56(sp)
    80002ce0:	7b42                	ld	s6,48(sp)
    80002ce2:	7ba2                	ld	s7,40(sp)
    80002ce4:	6165                	addi	sp,sp,112
    80002ce6:	8082                	ret
    return 0;
    80002ce8:	4501                	li	a0,0
}
    80002cea:	8082                	ret

0000000080002cec <writei>:
writei(struct inode *ip, int user_src, uint64 src, uint off, uint n)
{
  uint tot, m;
  struct buf *bp;

  if (off > ip->size || off + n < off)
    80002cec:	457c                	lw	a5,76(a0)
    80002cee:	10d7e363          	bltu	a5,a3,80002df4 <writei+0x108>
{
    80002cf2:	7159                	addi	sp,sp,-112
    80002cf4:	f486                	sd	ra,104(sp)
    80002cf6:	f0a2                	sd	s0,96(sp)
    80002cf8:	e8ca                	sd	s2,80(sp)
    80002cfa:	e0d2                	sd	s4,64(sp)
    80002cfc:	fc56                	sd	s5,56(sp)
    80002cfe:	f85a                	sd	s6,48(sp)
    80002d00:	f45e                	sd	s7,40(sp)
    80002d02:	1880                	addi	s0,sp,112
    80002d04:	8aaa                	mv	s5,a0
    80002d06:	8bae                	mv	s7,a1
    80002d08:	8a32                	mv	s4,a2
    80002d0a:	8936                	mv	s2,a3
    80002d0c:	8b3a                	mv	s6,a4
  if (off > ip->size || off + n < off)
    80002d0e:	00e687bb          	addw	a5,a3,a4
    80002d12:	0ed7e363          	bltu	a5,a3,80002df8 <writei+0x10c>
    return -1;
  if (off + n > MAXFILE * BSIZE)
    80002d16:	00043737          	lui	a4,0x43
    80002d1a:	0ef76163          	bltu	a4,a5,80002dfc <writei+0x110>
    80002d1e:	e4ce                	sd	s3,72(sp)
    return -1;

  for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80002d20:	0c0b0263          	beqz	s6,80002de4 <writei+0xf8>
    80002d24:	eca6                	sd	s1,88(sp)
    80002d26:	f062                	sd	s8,32(sp)
    80002d28:	ec66                	sd	s9,24(sp)
    80002d2a:	e86a                	sd	s10,16(sp)
    80002d2c:	e46e                	sd	s11,8(sp)
    80002d2e:	4981                	li	s3,0
    uint addr = bmap(ip, off / BSIZE);
    if (addr == 0)
      break;
    bp = bread(ip->dev, addr);
    m = min(n - tot, BSIZE - off % BSIZE);
    80002d30:	40000c93          	li	s9,1024
    if (either_copyin(bp->data + (off % BSIZE), user_src, src, m) == -1) {
    80002d34:	5c7d                	li	s8,-1
    80002d36:	a825                	j	80002d6e <writei+0x82>
    80002d38:	020d1d93          	slli	s11,s10,0x20
    80002d3c:	020ddd93          	srli	s11,s11,0x20
    80002d40:	05848513          	addi	a0,s1,88
    80002d44:	86ee                	mv	a3,s11
    80002d46:	8652                	mv	a2,s4
    80002d48:	85de                	mv	a1,s7
    80002d4a:	953a                	add	a0,a0,a4
    80002d4c:	a5dfe0ef          	jal	800017a8 <either_copyin>
    80002d50:	05850a63          	beq	a0,s8,80002da4 <writei+0xb8>
      // Might have partially updated the block, so we need to log it.
      log_write(bp);
      brelse(bp);
      break;
    }
    log_write(bp);
    80002d54:	8526                	mv	a0,s1
    80002d56:	6b0000ef          	jal	80003406 <log_write>
    brelse(bp);
    80002d5a:	8526                	mv	a0,s1
    80002d5c:	cf8ff0ef          	jal	80002254 <brelse>
  for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80002d60:	013d09bb          	addw	s3,s10,s3
    80002d64:	012d093b          	addw	s2,s10,s2
    80002d68:	9a6e                	add	s4,s4,s11
    80002d6a:	0569f363          	bgeu	s3,s6,80002db0 <writei+0xc4>
    uint addr = bmap(ip, off / BSIZE);
    80002d6e:	00a9559b          	srliw	a1,s2,0xa
    80002d72:	8556                	mv	a0,s5
    80002d74:	f5cff0ef          	jal	800024d0 <bmap>
    80002d78:	0005059b          	sext.w	a1,a0
    if (addr == 0)
    80002d7c:	c995                	beqz	a1,80002db0 <writei+0xc4>
    bp = bread(ip->dev, addr);
    80002d7e:	000aa503          	lw	a0,0(s5)
    80002d82:	bcaff0ef          	jal	8000214c <bread>
    80002d86:	84aa                	mv	s1,a0
    m = min(n - tot, BSIZE - off % BSIZE);
    80002d88:	3ff97713          	andi	a4,s2,1023
    80002d8c:	40ec87bb          	subw	a5,s9,a4
    80002d90:	413b06bb          	subw	a3,s6,s3
    80002d94:	8d3e                	mv	s10,a5
    80002d96:	2781                	sext.w	a5,a5
    80002d98:	0006861b          	sext.w	a2,a3
    80002d9c:	f8f67ee3          	bgeu	a2,a5,80002d38 <writei+0x4c>
    80002da0:	8d36                	mv	s10,a3
    80002da2:	bf59                	j	80002d38 <writei+0x4c>
      log_write(bp);
    80002da4:	8526                	mv	a0,s1
    80002da6:	660000ef          	jal	80003406 <log_write>
      brelse(bp);
    80002daa:	8526                	mv	a0,s1
    80002dac:	ca8ff0ef          	jal	80002254 <brelse>
  }

  if (off > ip->size)
    80002db0:	04caa783          	lw	a5,76(s5)
    80002db4:	0327fa63          	bgeu	a5,s2,80002de8 <writei+0xfc>
    ip->size = off;
    80002db8:	052aa623          	sw	s2,76(s5)
    80002dbc:	64e6                	ld	s1,88(sp)
    80002dbe:	7c02                	ld	s8,32(sp)
    80002dc0:	6ce2                	ld	s9,24(sp)
    80002dc2:	6d42                	ld	s10,16(sp)
    80002dc4:	6da2                	ld	s11,8(sp)

  // write the i-node back to disk even if the size didn't change
  // because the loop above might have called bmap() and added a new
  // block to ip->addrs[].
  iupdate(ip);
    80002dc6:	8556                	mv	a0,s5
    80002dc8:	99dff0ef          	jal	80002764 <iupdate>

  return tot;
    80002dcc:	0009851b          	sext.w	a0,s3
    80002dd0:	69a6                	ld	s3,72(sp)
}
    80002dd2:	70a6                	ld	ra,104(sp)
    80002dd4:	7406                	ld	s0,96(sp)
    80002dd6:	6946                	ld	s2,80(sp)
    80002dd8:	6a06                	ld	s4,64(sp)
    80002dda:	7ae2                	ld	s5,56(sp)
    80002ddc:	7b42                	ld	s6,48(sp)
    80002dde:	7ba2                	ld	s7,40(sp)
    80002de0:	6165                	addi	sp,sp,112
    80002de2:	8082                	ret
  for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80002de4:	89da                	mv	s3,s6
    80002de6:	b7c5                	j	80002dc6 <writei+0xda>
    80002de8:	64e6                	ld	s1,88(sp)
    80002dea:	7c02                	ld	s8,32(sp)
    80002dec:	6ce2                	ld	s9,24(sp)
    80002dee:	6d42                	ld	s10,16(sp)
    80002df0:	6da2                	ld	s11,8(sp)
    80002df2:	bfd1                	j	80002dc6 <writei+0xda>
    return -1;
    80002df4:	557d                	li	a0,-1
}
    80002df6:	8082                	ret
    return -1;
    80002df8:	557d                	li	a0,-1
    80002dfa:	bfe1                	j	80002dd2 <writei+0xe6>
    return -1;
    80002dfc:	557d                	li	a0,-1
    80002dfe:	bfd1                	j	80002dd2 <writei+0xe6>

0000000080002e00 <namecmp>:

// Directories

int
namecmp(const char *s, const char *t)
{
    80002e00:	1141                	addi	sp,sp,-16
    80002e02:	e406                	sd	ra,8(sp)
    80002e04:	e022                	sd	s0,0(sp)
    80002e06:	0800                	addi	s0,sp,16
  return strncmp(s, t, DIRSIZ);
    80002e08:	4639                	li	a2,14
    80002e0a:	bf6fd0ef          	jal	80000200 <strncmp>
}
    80002e0e:	60a2                	ld	ra,8(sp)
    80002e10:	6402                	ld	s0,0(sp)
    80002e12:	0141                	addi	sp,sp,16
    80002e14:	8082                	ret

0000000080002e16 <dirlookup>:

// Look for a directory entry in a directory.
// If found, set *poff to byte offset of entry.
struct inode *
dirlookup(struct inode *dp, char *name, uint *poff)
{
    80002e16:	7139                	addi	sp,sp,-64
    80002e18:	fc06                	sd	ra,56(sp)
    80002e1a:	f822                	sd	s0,48(sp)
    80002e1c:	f426                	sd	s1,40(sp)
    80002e1e:	f04a                	sd	s2,32(sp)
    80002e20:	ec4e                	sd	s3,24(sp)
    80002e22:	e852                	sd	s4,16(sp)
    80002e24:	0080                	addi	s0,sp,64
  uint off, inum;
  struct dirent de;

  if (dp->type != T_DIR)
    80002e26:	04451703          	lh	a4,68(a0)
    80002e2a:	4785                	li	a5,1
    80002e2c:	00f71a63          	bne	a4,a5,80002e40 <dirlookup+0x2a>
    80002e30:	892a                	mv	s2,a0
    80002e32:	89ae                	mv	s3,a1
    80002e34:	8a32                	mv	s4,a2
    panic("dirlookup not DIR");

  for (off = 0; off < dp->size; off += sizeof(de)) {
    80002e36:	457c                	lw	a5,76(a0)
    80002e38:	4481                	li	s1,0
      inum = de.inum;
      return iget(dp->dev, inum);
    }
  }

  return 0;
    80002e3a:	4501                	li	a0,0
  for (off = 0; off < dp->size; off += sizeof(de)) {
    80002e3c:	e39d                	bnez	a5,80002e62 <dirlookup+0x4c>
    80002e3e:	a095                	j	80002ea2 <dirlookup+0x8c>
    panic("dirlookup not DIR");
    80002e40:	00004517          	auipc	a0,0x4
    80002e44:	64050513          	addi	a0,a0,1600 # 80007480 <etext+0x480>
    80002e48:	315020ef          	jal	8000595c <panic>
      panic("dirlookup read");
    80002e4c:	00004517          	auipc	a0,0x4
    80002e50:	64c50513          	addi	a0,a0,1612 # 80007498 <etext+0x498>
    80002e54:	309020ef          	jal	8000595c <panic>
  for (off = 0; off < dp->size; off += sizeof(de)) {
    80002e58:	24c1                	addiw	s1,s1,16
    80002e5a:	04c92783          	lw	a5,76(s2)
    80002e5e:	04f4f163          	bgeu	s1,a5,80002ea0 <dirlookup+0x8a>
    if (readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    80002e62:	4741                	li	a4,16
    80002e64:	86a6                	mv	a3,s1
    80002e66:	fc040613          	addi	a2,s0,-64
    80002e6a:	4581                	li	a1,0
    80002e6c:	854a                	mv	a0,s2
    80002e6e:	d83ff0ef          	jal	80002bf0 <readi>
    80002e72:	47c1                	li	a5,16
    80002e74:	fcf51ce3          	bne	a0,a5,80002e4c <dirlookup+0x36>
    if (de.inum == 0)
    80002e78:	fc045783          	lhu	a5,-64(s0)
    80002e7c:	dff1                	beqz	a5,80002e58 <dirlookup+0x42>
    if (namecmp(name, de.name) == 0) {
    80002e7e:	fc240593          	addi	a1,s0,-62
    80002e82:	854e                	mv	a0,s3
    80002e84:	f7dff0ef          	jal	80002e00 <namecmp>
    80002e88:	f961                	bnez	a0,80002e58 <dirlookup+0x42>
      if (poff)
    80002e8a:	000a0463          	beqz	s4,80002e92 <dirlookup+0x7c>
        *poff = off;
    80002e8e:	009a2023          	sw	s1,0(s4)
      return iget(dp->dev, inum);
    80002e92:	fc045583          	lhu	a1,-64(s0)
    80002e96:	00092503          	lw	a0,0(s2)
    80002e9a:	f0aff0ef          	jal	800025a4 <iget>
    80002e9e:	a011                	j	80002ea2 <dirlookup+0x8c>
  return 0;
    80002ea0:	4501                	li	a0,0
}
    80002ea2:	70e2                	ld	ra,56(sp)
    80002ea4:	7442                	ld	s0,48(sp)
    80002ea6:	74a2                	ld	s1,40(sp)
    80002ea8:	7902                	ld	s2,32(sp)
    80002eaa:	69e2                	ld	s3,24(sp)
    80002eac:	6a42                	ld	s4,16(sp)
    80002eae:	6121                	addi	sp,sp,64
    80002eb0:	8082                	ret

0000000080002eb2 <namex>:
// If parent != 0, return the inode for the parent and copy the final
// path element into name, which must have room for DIRSIZ bytes.
// Must be called inside a transaction since it calls iput().
static struct inode *
namex(char *path, int nameiparent, char *name)
{
    80002eb2:	711d                	addi	sp,sp,-96
    80002eb4:	ec86                	sd	ra,88(sp)
    80002eb6:	e8a2                	sd	s0,80(sp)
    80002eb8:	e4a6                	sd	s1,72(sp)
    80002eba:	e0ca                	sd	s2,64(sp)
    80002ebc:	fc4e                	sd	s3,56(sp)
    80002ebe:	f852                	sd	s4,48(sp)
    80002ec0:	f456                	sd	s5,40(sp)
    80002ec2:	f05a                	sd	s6,32(sp)
    80002ec4:	ec5e                	sd	s7,24(sp)
    80002ec6:	e862                	sd	s8,16(sp)
    80002ec8:	e466                	sd	s9,8(sp)
    80002eca:	1080                	addi	s0,sp,96
    80002ecc:	84aa                	mv	s1,a0
    80002ece:	8b2e                	mv	s6,a1
    80002ed0:	8ab2                	mv	s5,a2
  struct inode *ip, *next;

  if (*path == '/')
    80002ed2:	00054703          	lbu	a4,0(a0)
    80002ed6:	02f00793          	li	a5,47
    80002eda:	00f70e63          	beq	a4,a5,80002ef6 <namex+0x44>
    ip = iget(ROOTDEV, ROOTINO);
  else
    ip = idup(myproc()->cwd);
    80002ede:	ebdfd0ef          	jal	80000d9a <myproc>
    80002ee2:	15053503          	ld	a0,336(a0)
    80002ee6:	8fdff0ef          	jal	800027e2 <idup>
    80002eea:	8a2a                	mv	s4,a0
  while (*path == '/')
    80002eec:	02f00913          	li	s2,47
  if (len >= DIRSIZ)
    80002ef0:	4c35                	li	s8,13

  while ((path = skipelem(path, name)) != 0) {
    ilock(ip);
    if (ip->type != T_DIR) {
    80002ef2:	4b85                	li	s7,1
    80002ef4:	a075                	j	80002fa0 <namex+0xee>
    ip = iget(ROOTDEV, ROOTINO);
    80002ef6:	4585                	li	a1,1
    80002ef8:	4505                	li	a0,1
    80002efa:	eaaff0ef          	jal	800025a4 <iget>
    80002efe:	8a2a                	mv	s4,a0
    80002f00:	b7f5                	j	80002eec <namex+0x3a>
      iunlockput(ip);
    80002f02:	8552                	mv	a0,s4
    80002f04:	b67ff0ef          	jal	80002a6a <iunlockput>
      return 0;
    80002f08:	4a01                	li	s4,0
  if (nameiparent) {
    iput(ip);
    return 0;
  }
  return ip;
}
    80002f0a:	8552                	mv	a0,s4
    80002f0c:	60e6                	ld	ra,88(sp)
    80002f0e:	6446                	ld	s0,80(sp)
    80002f10:	64a6                	ld	s1,72(sp)
    80002f12:	6906                	ld	s2,64(sp)
    80002f14:	79e2                	ld	s3,56(sp)
    80002f16:	7a42                	ld	s4,48(sp)
    80002f18:	7aa2                	ld	s5,40(sp)
    80002f1a:	7b02                	ld	s6,32(sp)
    80002f1c:	6be2                	ld	s7,24(sp)
    80002f1e:	6c42                	ld	s8,16(sp)
    80002f20:	6ca2                	ld	s9,8(sp)
    80002f22:	6125                	addi	sp,sp,96
    80002f24:	8082                	ret
      iunlockput(ip);
    80002f26:	8552                	mv	a0,s4
    80002f28:	b43ff0ef          	jal	80002a6a <iunlockput>
      return 0;
    80002f2c:	4a01                	li	s4,0
    80002f2e:	bff1                	j	80002f0a <namex+0x58>
      iunlock(ip);
    80002f30:	8552                	mv	a0,s4
    80002f32:	995ff0ef          	jal	800028c6 <iunlock>
      return ip;
    80002f36:	bfd1                	j	80002f0a <namex+0x58>
      iunlockput(ip);
    80002f38:	8552                	mv	a0,s4
    80002f3a:	b31ff0ef          	jal	80002a6a <iunlockput>
      return 0;
    80002f3e:	8a4e                	mv	s4,s3
    80002f40:	b7e9                	j	80002f0a <namex+0x58>
  len = path - s;
    80002f42:	40998633          	sub	a2,s3,s1
    80002f46:	00060c9b          	sext.w	s9,a2
  if (len >= DIRSIZ)
    80002f4a:	099c5363          	bge	s8,s9,80002fd0 <namex+0x11e>
    memmove(name, s, DIRSIZ);
    80002f4e:	4639                	li	a2,14
    80002f50:	85a6                	mv	a1,s1
    80002f52:	8556                	mv	a0,s5
    80002f54:	a3cfd0ef          	jal	80000190 <memmove>
    80002f58:	84ce                	mv	s1,s3
  while (*path == '/')
    80002f5a:	0004c783          	lbu	a5,0(s1)
    80002f5e:	01279763          	bne	a5,s2,80002f6c <namex+0xba>
    path++;
    80002f62:	0485                	addi	s1,s1,1
  while (*path == '/')
    80002f64:	0004c783          	lbu	a5,0(s1)
    80002f68:	ff278de3          	beq	a5,s2,80002f62 <namex+0xb0>
    ilock(ip);
    80002f6c:	8552                	mv	a0,s4
    80002f6e:	8abff0ef          	jal	80002818 <ilock>
    if (ip->type != T_DIR) {
    80002f72:	044a1783          	lh	a5,68(s4)
    80002f76:	f97796e3          	bne	a5,s7,80002f02 <namex+0x50>
    if (ip->nlink == 0) {
    80002f7a:	04aa1783          	lh	a5,74(s4)
    80002f7e:	d7c5                	beqz	a5,80002f26 <namex+0x74>
    if (nameiparent && *path == '\0') {
    80002f80:	000b0563          	beqz	s6,80002f8a <namex+0xd8>
    80002f84:	0004c783          	lbu	a5,0(s1)
    80002f88:	d7c5                	beqz	a5,80002f30 <namex+0x7e>
    if ((next = dirlookup(ip, name, 0)) == 0) {
    80002f8a:	4601                	li	a2,0
    80002f8c:	85d6                	mv	a1,s5
    80002f8e:	8552                	mv	a0,s4
    80002f90:	e87ff0ef          	jal	80002e16 <dirlookup>
    80002f94:	89aa                	mv	s3,a0
    80002f96:	d14d                	beqz	a0,80002f38 <namex+0x86>
    iunlockput(ip);
    80002f98:	8552                	mv	a0,s4
    80002f9a:	ad1ff0ef          	jal	80002a6a <iunlockput>
    ip = next;
    80002f9e:	8a4e                	mv	s4,s3
  while (*path == '/')
    80002fa0:	0004c783          	lbu	a5,0(s1)
    80002fa4:	01279763          	bne	a5,s2,80002fb2 <namex+0x100>
    path++;
    80002fa8:	0485                	addi	s1,s1,1
  while (*path == '/')
    80002faa:	0004c783          	lbu	a5,0(s1)
    80002fae:	ff278de3          	beq	a5,s2,80002fa8 <namex+0xf6>
  if (*path == 0)
    80002fb2:	cb8d                	beqz	a5,80002fe4 <namex+0x132>
  while (*path != '/' && *path != 0)
    80002fb4:	0004c783          	lbu	a5,0(s1)
    80002fb8:	89a6                	mv	s3,s1
  len = path - s;
    80002fba:	4c81                	li	s9,0
    80002fbc:	4601                	li	a2,0
  while (*path != '/' && *path != 0)
    80002fbe:	01278963          	beq	a5,s2,80002fd0 <namex+0x11e>
    80002fc2:	d3c1                	beqz	a5,80002f42 <namex+0x90>
    path++;
    80002fc4:	0985                	addi	s3,s3,1
  while (*path != '/' && *path != 0)
    80002fc6:	0009c783          	lbu	a5,0(s3)
    80002fca:	ff279ce3          	bne	a5,s2,80002fc2 <namex+0x110>
    80002fce:	bf95                	j	80002f42 <namex+0x90>
    memmove(name, s, len);
    80002fd0:	2601                	sext.w	a2,a2
    80002fd2:	85a6                	mv	a1,s1
    80002fd4:	8556                	mv	a0,s5
    80002fd6:	9bafd0ef          	jal	80000190 <memmove>
    name[len] = 0;
    80002fda:	9cd6                	add	s9,s9,s5
    80002fdc:	000c8023          	sb	zero,0(s9) # 2000 <_entry-0x7fffe000>
    80002fe0:	84ce                	mv	s1,s3
    80002fe2:	bfa5                	j	80002f5a <namex+0xa8>
  if (nameiparent) {
    80002fe4:	f20b03e3          	beqz	s6,80002f0a <namex+0x58>
    iput(ip);
    80002fe8:	8552                	mv	a0,s4
    80002fea:	9b1ff0ef          	jal	8000299a <iput>
    return 0;
    80002fee:	4a01                	li	s4,0
    80002ff0:	bf29                	j	80002f0a <namex+0x58>

0000000080002ff2 <dirlink>:
{
    80002ff2:	7139                	addi	sp,sp,-64
    80002ff4:	fc06                	sd	ra,56(sp)
    80002ff6:	f822                	sd	s0,48(sp)
    80002ff8:	f04a                	sd	s2,32(sp)
    80002ffa:	ec4e                	sd	s3,24(sp)
    80002ffc:	e852                	sd	s4,16(sp)
    80002ffe:	0080                	addi	s0,sp,64
    80003000:	892a                	mv	s2,a0
    80003002:	8a2e                	mv	s4,a1
    80003004:	89b2                	mv	s3,a2
  if ((ip = dirlookup(dp, name, 0)) != 0) {
    80003006:	4601                	li	a2,0
    80003008:	e0fff0ef          	jal	80002e16 <dirlookup>
    8000300c:	e535                	bnez	a0,80003078 <dirlink+0x86>
    8000300e:	f426                	sd	s1,40(sp)
  for (off = 0; off < dp->size; off += sizeof(de)) {
    80003010:	04c92483          	lw	s1,76(s2)
    80003014:	c48d                	beqz	s1,8000303e <dirlink+0x4c>
    80003016:	4481                	li	s1,0
    if (readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    80003018:	4741                	li	a4,16
    8000301a:	86a6                	mv	a3,s1
    8000301c:	fc040613          	addi	a2,s0,-64
    80003020:	4581                	li	a1,0
    80003022:	854a                	mv	a0,s2
    80003024:	bcdff0ef          	jal	80002bf0 <readi>
    80003028:	47c1                	li	a5,16
    8000302a:	04f51b63          	bne	a0,a5,80003080 <dirlink+0x8e>
    if (de.inum == 0)
    8000302e:	fc045783          	lhu	a5,-64(s0)
    80003032:	c791                	beqz	a5,8000303e <dirlink+0x4c>
  for (off = 0; off < dp->size; off += sizeof(de)) {
    80003034:	24c1                	addiw	s1,s1,16
    80003036:	04c92783          	lw	a5,76(s2)
    8000303a:	fcf4efe3          	bltu	s1,a5,80003018 <dirlink+0x26>
  strncpy(de.name, name, DIRSIZ);
    8000303e:	4639                	li	a2,14
    80003040:	85d2                	mv	a1,s4
    80003042:	fc240513          	addi	a0,s0,-62
    80003046:	9f0fd0ef          	jal	80000236 <strncpy>
  de.inum = inum;
    8000304a:	fd341023          	sh	s3,-64(s0)
  if (writei(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    8000304e:	4741                	li	a4,16
    80003050:	86a6                	mv	a3,s1
    80003052:	fc040613          	addi	a2,s0,-64
    80003056:	4581                	li	a1,0
    80003058:	854a                	mv	a0,s2
    8000305a:	c93ff0ef          	jal	80002cec <writei>
    8000305e:	1541                	addi	a0,a0,-16
    80003060:	00a03533          	snez	a0,a0
    80003064:	40a00533          	neg	a0,a0
    80003068:	74a2                	ld	s1,40(sp)
}
    8000306a:	70e2                	ld	ra,56(sp)
    8000306c:	7442                	ld	s0,48(sp)
    8000306e:	7902                	ld	s2,32(sp)
    80003070:	69e2                	ld	s3,24(sp)
    80003072:	6a42                	ld	s4,16(sp)
    80003074:	6121                	addi	sp,sp,64
    80003076:	8082                	ret
    iput(ip);
    80003078:	923ff0ef          	jal	8000299a <iput>
    return -1;
    8000307c:	557d                	li	a0,-1
    8000307e:	b7f5                	j	8000306a <dirlink+0x78>
      panic("dirlink read");
    80003080:	00004517          	auipc	a0,0x4
    80003084:	42850513          	addi	a0,a0,1064 # 800074a8 <etext+0x4a8>
    80003088:	0d5020ef          	jal	8000595c <panic>

000000008000308c <namei>:

struct inode *
namei(char *path)
{
    8000308c:	1101                	addi	sp,sp,-32
    8000308e:	ec06                	sd	ra,24(sp)
    80003090:	e822                	sd	s0,16(sp)
    80003092:	1000                	addi	s0,sp,32
  char name[DIRSIZ];
  return namex(path, 0, name);
    80003094:	fe040613          	addi	a2,s0,-32
    80003098:	4581                	li	a1,0
    8000309a:	e19ff0ef          	jal	80002eb2 <namex>
}
    8000309e:	60e2                	ld	ra,24(sp)
    800030a0:	6442                	ld	s0,16(sp)
    800030a2:	6105                	addi	sp,sp,32
    800030a4:	8082                	ret

00000000800030a6 <nameiparent>:

struct inode *
nameiparent(char *path, char *name)
{
    800030a6:	1141                	addi	sp,sp,-16
    800030a8:	e406                	sd	ra,8(sp)
    800030aa:	e022                	sd	s0,0(sp)
    800030ac:	0800                	addi	s0,sp,16
    800030ae:	862e                	mv	a2,a1
  return namex(path, 1, name);
    800030b0:	4585                	li	a1,1
    800030b2:	e01ff0ef          	jal	80002eb2 <namex>
}
    800030b6:	60a2                	ld	ra,8(sp)
    800030b8:	6402                	ld	s0,0(sp)
    800030ba:	0141                	addi	sp,sp,16
    800030bc:	8082                	ret

00000000800030be <write_head>:
// Write in-memory log header to disk.
// This is the true point at which the
// current transaction commits.
static void
write_head(void)
{
    800030be:	1101                	addi	sp,sp,-32
    800030c0:	ec06                	sd	ra,24(sp)
    800030c2:	e822                	sd	s0,16(sp)
    800030c4:	e426                	sd	s1,8(sp)
    800030c6:	e04a                	sd	s2,0(sp)
    800030c8:	1000                	addi	s0,sp,32
  struct buf *buf = bread(log.dev, log.start);
    800030ca:	00019917          	auipc	s2,0x19
    800030ce:	40690913          	addi	s2,s2,1030 # 8001c4d0 <log>
    800030d2:	01892583          	lw	a1,24(s2)
    800030d6:	02492503          	lw	a0,36(s2)
    800030da:	872ff0ef          	jal	8000214c <bread>
    800030de:	84aa                	mv	s1,a0
  struct logheader *hb = (struct logheader *)(buf->data);
  int i;
  hb->n = log.lh.n;
    800030e0:	02c92603          	lw	a2,44(s2)
    800030e4:	cd30                	sw	a2,88(a0)
  for (i = 0; i < log.lh.n; i++) {
    800030e6:	00c05f63          	blez	a2,80003104 <write_head+0x46>
    800030ea:	00019717          	auipc	a4,0x19
    800030ee:	41670713          	addi	a4,a4,1046 # 8001c500 <log+0x30>
    800030f2:	87aa                	mv	a5,a0
    800030f4:	060a                	slli	a2,a2,0x2
    800030f6:	962a                	add	a2,a2,a0
    hb->block[i] = log.lh.block[i];
    800030f8:	4314                	lw	a3,0(a4)
    800030fa:	cff4                	sw	a3,92(a5)
  for (i = 0; i < log.lh.n; i++) {
    800030fc:	0711                	addi	a4,a4,4
    800030fe:	0791                	addi	a5,a5,4
    80003100:	fec79ce3          	bne	a5,a2,800030f8 <write_head+0x3a>
  }
  bwrite(buf);
    80003104:	8526                	mv	a0,s1
    80003106:	91cff0ef          	jal	80002222 <bwrite>
  brelse(buf);
    8000310a:	8526                	mv	a0,s1
    8000310c:	948ff0ef          	jal	80002254 <brelse>
}
    80003110:	60e2                	ld	ra,24(sp)
    80003112:	6442                	ld	s0,16(sp)
    80003114:	64a2                	ld	s1,8(sp)
    80003116:	6902                	ld	s2,0(sp)
    80003118:	6105                	addi	sp,sp,32
    8000311a:	8082                	ret

000000008000311c <install_trans>:
  for (tail = 0; tail < log.lh.n; tail++) {
    8000311c:	00019797          	auipc	a5,0x19
    80003120:	3e07a783          	lw	a5,992(a5) # 8001c4fc <log+0x2c>
    80003124:	0af05e63          	blez	a5,800031e0 <install_trans+0xc4>
{
    80003128:	715d                	addi	sp,sp,-80
    8000312a:	e486                	sd	ra,72(sp)
    8000312c:	e0a2                	sd	s0,64(sp)
    8000312e:	fc26                	sd	s1,56(sp)
    80003130:	f84a                	sd	s2,48(sp)
    80003132:	f44e                	sd	s3,40(sp)
    80003134:	f052                	sd	s4,32(sp)
    80003136:	ec56                	sd	s5,24(sp)
    80003138:	e85a                	sd	s6,16(sp)
    8000313a:	e45e                	sd	s7,8(sp)
    8000313c:	0880                	addi	s0,sp,80
    8000313e:	8b2a                	mv	s6,a0
    80003140:	00019a97          	auipc	s5,0x19
    80003144:	3c0a8a93          	addi	s5,s5,960 # 8001c500 <log+0x30>
  for (tail = 0; tail < log.lh.n; tail++) {
    80003148:	4981                	li	s3,0
      printk("recovering tail %d dst %d\n", tail, log.lh.block[tail]);
    8000314a:	00004b97          	auipc	s7,0x4
    8000314e:	36eb8b93          	addi	s7,s7,878 # 800074b8 <etext+0x4b8>
    struct buf *lbuf = bread(log.dev, log.start + tail + 1); // read log block
    80003152:	00019a17          	auipc	s4,0x19
    80003156:	37ea0a13          	addi	s4,s4,894 # 8001c4d0 <log>
    8000315a:	a025                	j	80003182 <install_trans+0x66>
      printk("recovering tail %d dst %d\n", tail, log.lh.block[tail]);
    8000315c:	000aa603          	lw	a2,0(s5)
    80003160:	85ce                	mv	a1,s3
    80003162:	855e                	mv	a0,s7
    80003164:	512020ef          	jal	80005676 <printk>
    80003168:	a839                	j	80003186 <install_trans+0x6a>
    brelse(lbuf);
    8000316a:	854a                	mv	a0,s2
    8000316c:	8e8ff0ef          	jal	80002254 <brelse>
    brelse(dbuf);
    80003170:	8526                	mv	a0,s1
    80003172:	8e2ff0ef          	jal	80002254 <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
    80003176:	2985                	addiw	s3,s3,1
    80003178:	0a91                	addi	s5,s5,4
    8000317a:	02ca2783          	lw	a5,44(s4)
    8000317e:	04f9d663          	bge	s3,a5,800031ca <install_trans+0xae>
    if (recovering) {
    80003182:	fc0b1de3          	bnez	s6,8000315c <install_trans+0x40>
    struct buf *lbuf = bread(log.dev, log.start + tail + 1); // read log block
    80003186:	018a2583          	lw	a1,24(s4)
    8000318a:	013585bb          	addw	a1,a1,s3
    8000318e:	2585                	addiw	a1,a1,1
    80003190:	024a2503          	lw	a0,36(s4)
    80003194:	fb9fe0ef          	jal	8000214c <bread>
    80003198:	892a                	mv	s2,a0
    struct buf *dbuf = bread(log.dev, log.lh.block[tail]);   // read dst
    8000319a:	000aa583          	lw	a1,0(s5)
    8000319e:	024a2503          	lw	a0,36(s4)
    800031a2:	fabfe0ef          	jal	8000214c <bread>
    800031a6:	84aa                	mv	s1,a0
    memmove(dbuf->data, lbuf->data, BSIZE); // copy block to dst
    800031a8:	40000613          	li	a2,1024
    800031ac:	05890593          	addi	a1,s2,88
    800031b0:	05850513          	addi	a0,a0,88
    800031b4:	fddfc0ef          	jal	80000190 <memmove>
    bwrite(dbuf);                           // write dst to disk
    800031b8:	8526                	mv	a0,s1
    800031ba:	868ff0ef          	jal	80002222 <bwrite>
    if (recovering == 0)
    800031be:	fa0b16e3          	bnez	s6,8000316a <install_trans+0x4e>
      bunpin(dbuf);
    800031c2:	8526                	mv	a0,s1
    800031c4:	94cff0ef          	jal	80002310 <bunpin>
    800031c8:	b74d                	j	8000316a <install_trans+0x4e>
}
    800031ca:	60a6                	ld	ra,72(sp)
    800031cc:	6406                	ld	s0,64(sp)
    800031ce:	74e2                	ld	s1,56(sp)
    800031d0:	7942                	ld	s2,48(sp)
    800031d2:	79a2                	ld	s3,40(sp)
    800031d4:	7a02                	ld	s4,32(sp)
    800031d6:	6ae2                	ld	s5,24(sp)
    800031d8:	6b42                	ld	s6,16(sp)
    800031da:	6ba2                	ld	s7,8(sp)
    800031dc:	6161                	addi	sp,sp,80
    800031de:	8082                	ret
    800031e0:	8082                	ret

00000000800031e2 <initlog>:
{
    800031e2:	7179                	addi	sp,sp,-48
    800031e4:	f406                	sd	ra,40(sp)
    800031e6:	f022                	sd	s0,32(sp)
    800031e8:	ec26                	sd	s1,24(sp)
    800031ea:	e84a                	sd	s2,16(sp)
    800031ec:	e44e                	sd	s3,8(sp)
    800031ee:	1800                	addi	s0,sp,48
    800031f0:	892a                	mv	s2,a0
    800031f2:	89ae                	mv	s3,a1
  initlock(&log.lock, "log");
    800031f4:	00019497          	auipc	s1,0x19
    800031f8:	2dc48493          	addi	s1,s1,732 # 8001c4d0 <log>
    800031fc:	00004597          	auipc	a1,0x4
    80003200:	2dc58593          	addi	a1,a1,732 # 800074d8 <etext+0x4d8>
    80003204:	8526                	mv	a0,s1
    80003206:	14f020ef          	jal	80005b54 <initlock>
  log.start = sb->logstart;
    8000320a:	0149a583          	lw	a1,20(s3)
    8000320e:	cc8c                	sw	a1,24(s1)
  log.dev = dev;
    80003210:	0324a223          	sw	s2,36(s1)
  struct buf *buf = bread(log.dev, log.start);
    80003214:	854a                	mv	a0,s2
    80003216:	f37fe0ef          	jal	8000214c <bread>
  log.lh.n = lh->n;
    8000321a:	4d30                	lw	a2,88(a0)
    8000321c:	d4d0                	sw	a2,44(s1)
  for (i = 0; i < log.lh.n; i++) {
    8000321e:	00c05f63          	blez	a2,8000323c <initlog+0x5a>
    80003222:	87aa                	mv	a5,a0
    80003224:	00019717          	auipc	a4,0x19
    80003228:	2dc70713          	addi	a4,a4,732 # 8001c500 <log+0x30>
    8000322c:	060a                	slli	a2,a2,0x2
    8000322e:	962a                	add	a2,a2,a0
    log.lh.block[i] = lh->block[i];
    80003230:	4ff4                	lw	a3,92(a5)
    80003232:	c314                	sw	a3,0(a4)
  for (i = 0; i < log.lh.n; i++) {
    80003234:	0791                	addi	a5,a5,4
    80003236:	0711                	addi	a4,a4,4
    80003238:	fec79ce3          	bne	a5,a2,80003230 <initlog+0x4e>
  brelse(buf);
    8000323c:	818ff0ef          	jal	80002254 <brelse>

static void
recover_from_log(void)
{
  read_head();
  install_trans(1); // if committed, copy from log to disk
    80003240:	4505                	li	a0,1
    80003242:	edbff0ef          	jal	8000311c <install_trans>
  log.lh.n = 0;
    80003246:	00019797          	auipc	a5,0x19
    8000324a:	2a07ab23          	sw	zero,694(a5) # 8001c4fc <log+0x2c>
  write_head(); // clear the log
    8000324e:	e71ff0ef          	jal	800030be <write_head>
}
    80003252:	70a2                	ld	ra,40(sp)
    80003254:	7402                	ld	s0,32(sp)
    80003256:	64e2                	ld	s1,24(sp)
    80003258:	6942                	ld	s2,16(sp)
    8000325a:	69a2                	ld	s3,8(sp)
    8000325c:	6145                	addi	sp,sp,48
    8000325e:	8082                	ret

0000000080003260 <begin_op>:
}

// called at the start of each FS system call.
void
begin_op(void)
{
    80003260:	1101                	addi	sp,sp,-32
    80003262:	ec06                	sd	ra,24(sp)
    80003264:	e822                	sd	s0,16(sp)
    80003266:	e426                	sd	s1,8(sp)
    80003268:	e04a                	sd	s2,0(sp)
    8000326a:	1000                	addi	s0,sp,32
  acquire(&log.lock);
    8000326c:	00019517          	auipc	a0,0x19
    80003270:	26450513          	addi	a0,a0,612 # 8001c4d0 <log>
    80003274:	157020ef          	jal	80005bca <acquire>
  while (1) {
    if (log.committing) {
    80003278:	00019497          	auipc	s1,0x19
    8000327c:	25848493          	addi	s1,s1,600 # 8001c4d0 <log>
      sleep_prepare(&log);
      release(&log.lock);
      sleep();
      acquire(&log.lock);
    } else if (log.lh.n + (log.outstanding + 1) * MAXOPBLOCKS > LOGBLOCKS) {
    80003280:	4979                	li	s2,30
    80003282:	a821                	j	8000329a <begin_op+0x3a>
      sleep_prepare(&log);
    80003284:	8526                	mv	a0,s1
    80003286:	948fe0ef          	jal	800013ce <sleep_prepare>
      release(&log.lock);
    8000328a:	8526                	mv	a0,s1
    8000328c:	1cb020ef          	jal	80005c56 <release>
      sleep();
    80003290:	97afe0ef          	jal	8000140a <sleep>
      acquire(&log.lock);
    80003294:	8526                	mv	a0,s1
    80003296:	135020ef          	jal	80005bca <acquire>
    if (log.committing) {
    8000329a:	509c                	lw	a5,32(s1)
    8000329c:	f7e5                	bnez	a5,80003284 <begin_op+0x24>
    } else if (log.lh.n + (log.outstanding + 1) * MAXOPBLOCKS > LOGBLOCKS) {
    8000329e:	4cd8                	lw	a4,28(s1)
    800032a0:	2705                	addiw	a4,a4,1
    800032a2:	0027179b          	slliw	a5,a4,0x2
    800032a6:	9fb9                	addw	a5,a5,a4
    800032a8:	0017979b          	slliw	a5,a5,0x1
    800032ac:	54d4                	lw	a3,44(s1)
    800032ae:	9fb5                	addw	a5,a5,a3
    800032b0:	00f95e63          	bge	s2,a5,800032cc <begin_op+0x6c>
      // this op might exhaust log space; wait for commit.
      sleep_prepare(&log);
    800032b4:	8526                	mv	a0,s1
    800032b6:	918fe0ef          	jal	800013ce <sleep_prepare>
      release(&log.lock);
    800032ba:	8526                	mv	a0,s1
    800032bc:	19b020ef          	jal	80005c56 <release>
      sleep();
    800032c0:	94afe0ef          	jal	8000140a <sleep>
      acquire(&log.lock);
    800032c4:	8526                	mv	a0,s1
    800032c6:	105020ef          	jal	80005bca <acquire>
    800032ca:	bfc1                	j	8000329a <begin_op+0x3a>
    } else {
      log.outstanding += 1;
    800032cc:	00019517          	auipc	a0,0x19
    800032d0:	20450513          	addi	a0,a0,516 # 8001c4d0 <log>
    800032d4:	cd58                	sw	a4,28(a0)
      release(&log.lock);
    800032d6:	181020ef          	jal	80005c56 <release>
      break;
    }
  }
}
    800032da:	60e2                	ld	ra,24(sp)
    800032dc:	6442                	ld	s0,16(sp)
    800032de:	64a2                	ld	s1,8(sp)
    800032e0:	6902                	ld	s2,0(sp)
    800032e2:	6105                	addi	sp,sp,32
    800032e4:	8082                	ret

00000000800032e6 <end_op>:

// called at the end of each FS system call.
// commits if this was the last outstanding operation.
void
end_op(void)
{
    800032e6:	7139                	addi	sp,sp,-64
    800032e8:	fc06                	sd	ra,56(sp)
    800032ea:	f822                	sd	s0,48(sp)
    800032ec:	f426                	sd	s1,40(sp)
    800032ee:	f04a                	sd	s2,32(sp)
    800032f0:	0080                	addi	s0,sp,64
  int do_commit = 0;

  acquire(&log.lock);
    800032f2:	00019497          	auipc	s1,0x19
    800032f6:	1de48493          	addi	s1,s1,478 # 8001c4d0 <log>
    800032fa:	8526                	mv	a0,s1
    800032fc:	0cf020ef          	jal	80005bca <acquire>
  log.outstanding -= 1;
    80003300:	4cdc                	lw	a5,28(s1)
    80003302:	37fd                	addiw	a5,a5,-1
    80003304:	0007891b          	sext.w	s2,a5
    80003308:	ccdc                	sw	a5,28(s1)
  if (log.committing)
    8000330a:	509c                	lw	a5,32(s1)
    8000330c:	e3b1                	bnez	a5,80003350 <end_op+0x6a>
    panic("log.committing");
  if (log.outstanding == 0) {
    8000330e:	04091a63          	bnez	s2,80003362 <end_op+0x7c>
    do_commit = 1;
    log.committing = 1;
    80003312:	00019497          	auipc	s1,0x19
    80003316:	1be48493          	addi	s1,s1,446 # 8001c4d0 <log>
    8000331a:	4785                	li	a5,1
    8000331c:	d09c                	sw	a5,32(s1)
    // begin_op() may be waiting for log space,
    // and decrementing log.outstanding has decreased
    // the amount of reserved space.
    wakeup(&log);
  }
  release(&log.lock);
    8000331e:	8526                	mv	a0,s1
    80003320:	137020ef          	jal	80005c56 <release>
}

static void
commit()
{
  if (log.lh.n > 0) {
    80003324:	54dc                	lw	a5,44(s1)
    80003326:	04f04e63          	bgtz	a5,80003382 <end_op+0x9c>
    acquire(&log.lock);
    8000332a:	00019497          	auipc	s1,0x19
    8000332e:	1a648493          	addi	s1,s1,422 # 8001c4d0 <log>
    80003332:	8526                	mv	a0,s1
    80003334:	097020ef          	jal	80005bca <acquire>
    log.committing = 0;
    80003338:	0204a023          	sw	zero,32(s1)
    log.ncommit += 1;
    8000333c:	549c                	lw	a5,40(s1)
    8000333e:	2785                	addiw	a5,a5,1
    80003340:	d49c                	sw	a5,40(s1)
    wakeup(&log);
    80003342:	8526                	mv	a0,s1
    80003344:	8f6fe0ef          	jal	8000143a <wakeup>
    release(&log.lock);
    80003348:	8526                	mv	a0,s1
    8000334a:	10d020ef          	jal	80005c56 <release>
}
    8000334e:	a025                	j	80003376 <end_op+0x90>
    80003350:	ec4e                	sd	s3,24(sp)
    80003352:	e852                	sd	s4,16(sp)
    80003354:	e456                	sd	s5,8(sp)
    panic("log.committing");
    80003356:	00004517          	auipc	a0,0x4
    8000335a:	18a50513          	addi	a0,a0,394 # 800074e0 <etext+0x4e0>
    8000335e:	5fe020ef          	jal	8000595c <panic>
    wakeup(&log);
    80003362:	00019497          	auipc	s1,0x19
    80003366:	16e48493          	addi	s1,s1,366 # 8001c4d0 <log>
    8000336a:	8526                	mv	a0,s1
    8000336c:	8cefe0ef          	jal	8000143a <wakeup>
  release(&log.lock);
    80003370:	8526                	mv	a0,s1
    80003372:	0e5020ef          	jal	80005c56 <release>
}
    80003376:	70e2                	ld	ra,56(sp)
    80003378:	7442                	ld	s0,48(sp)
    8000337a:	74a2                	ld	s1,40(sp)
    8000337c:	7902                	ld	s2,32(sp)
    8000337e:	6121                	addi	sp,sp,64
    80003380:	8082                	ret
    80003382:	ec4e                	sd	s3,24(sp)
    80003384:	e852                	sd	s4,16(sp)
    80003386:	e456                	sd	s5,8(sp)
  for (tail = 0; tail < log.lh.n; tail++) {
    80003388:	00019a97          	auipc	s5,0x19
    8000338c:	178a8a93          	addi	s5,s5,376 # 8001c500 <log+0x30>
    struct buf *to = bread(log.dev, log.start + tail + 1); // log block
    80003390:	00019a17          	auipc	s4,0x19
    80003394:	140a0a13          	addi	s4,s4,320 # 8001c4d0 <log>
    80003398:	018a2583          	lw	a1,24(s4)
    8000339c:	012585bb          	addw	a1,a1,s2
    800033a0:	2585                	addiw	a1,a1,1
    800033a2:	024a2503          	lw	a0,36(s4)
    800033a6:	da7fe0ef          	jal	8000214c <bread>
    800033aa:	84aa                	mv	s1,a0
    struct buf *from = bread(log.dev, log.lh.block[tail]); // cache block
    800033ac:	000aa583          	lw	a1,0(s5)
    800033b0:	024a2503          	lw	a0,36(s4)
    800033b4:	d99fe0ef          	jal	8000214c <bread>
    800033b8:	89aa                	mv	s3,a0
    memmove(to->data, from->data, BSIZE);
    800033ba:	40000613          	li	a2,1024
    800033be:	05850593          	addi	a1,a0,88
    800033c2:	05848513          	addi	a0,s1,88
    800033c6:	dcbfc0ef          	jal	80000190 <memmove>
    bwrite(to); // write the log
    800033ca:	8526                	mv	a0,s1
    800033cc:	e57fe0ef          	jal	80002222 <bwrite>
    brelse(from);
    800033d0:	854e                	mv	a0,s3
    800033d2:	e83fe0ef          	jal	80002254 <brelse>
    brelse(to);
    800033d6:	8526                	mv	a0,s1
    800033d8:	e7dfe0ef          	jal	80002254 <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
    800033dc:	2905                	addiw	s2,s2,1
    800033de:	0a91                	addi	s5,s5,4
    800033e0:	02ca2783          	lw	a5,44(s4)
    800033e4:	faf94ae3          	blt	s2,a5,80003398 <end_op+0xb2>
    write_log();      // Write modified blocks from cache to log
    write_head();     // Write header to disk -- the real commit
    800033e8:	cd7ff0ef          	jal	800030be <write_head>
    install_trans(0); // Now install writes to home locations
    800033ec:	4501                	li	a0,0
    800033ee:	d2fff0ef          	jal	8000311c <install_trans>
    log.lh.n = 0;
    800033f2:	00019797          	auipc	a5,0x19
    800033f6:	1007a523          	sw	zero,266(a5) # 8001c4fc <log+0x2c>
    write_head(); // Erase the transaction from the log
    800033fa:	cc5ff0ef          	jal	800030be <write_head>
    800033fe:	69e2                	ld	s3,24(sp)
    80003400:	6a42                	ld	s4,16(sp)
    80003402:	6aa2                	ld	s5,8(sp)
    80003404:	b71d                	j	8000332a <end_op+0x44>

0000000080003406 <log_write>:
//   modify bp->data[]
//   log_write(bp)
//   brelse(bp)
void
log_write(struct buf *b)
{
    80003406:	1101                	addi	sp,sp,-32
    80003408:	ec06                	sd	ra,24(sp)
    8000340a:	e822                	sd	s0,16(sp)
    8000340c:	e426                	sd	s1,8(sp)
    8000340e:	e04a                	sd	s2,0(sp)
    80003410:	1000                	addi	s0,sp,32
    80003412:	84aa                	mv	s1,a0
  int i;

  acquire(&log.lock);
    80003414:	00019917          	auipc	s2,0x19
    80003418:	0bc90913          	addi	s2,s2,188 # 8001c4d0 <log>
    8000341c:	854a                	mv	a0,s2
    8000341e:	7ac020ef          	jal	80005bca <acquire>
  if (log.lh.n >= LOGBLOCKS)
    80003422:	02c92603          	lw	a2,44(s2)
    80003426:	47f5                	li	a5,29
    80003428:	04c7cc63          	blt	a5,a2,80003480 <log_write+0x7a>
    panic("too big a transaction");
  if (log.outstanding < 1)
    8000342c:	00019797          	auipc	a5,0x19
    80003430:	0c07a783          	lw	a5,192(a5) # 8001c4ec <log+0x1c>
    80003434:	04f05c63          	blez	a5,8000348c <log_write+0x86>
    panic("log_write outside of trans");

  for (i = 0; i < log.lh.n; i++) {
    80003438:	4781                	li	a5,0
    8000343a:	04c05f63          	blez	a2,80003498 <log_write+0x92>
    if (log.lh.block[i] == b->blockno) // log absorption
    8000343e:	44cc                	lw	a1,12(s1)
    80003440:	00019717          	auipc	a4,0x19
    80003444:	0c070713          	addi	a4,a4,192 # 8001c500 <log+0x30>
  for (i = 0; i < log.lh.n; i++) {
    80003448:	4781                	li	a5,0
    if (log.lh.block[i] == b->blockno) // log absorption
    8000344a:	4314                	lw	a3,0(a4)
    8000344c:	04b68663          	beq	a3,a1,80003498 <log_write+0x92>
  for (i = 0; i < log.lh.n; i++) {
    80003450:	2785                	addiw	a5,a5,1
    80003452:	0711                	addi	a4,a4,4
    80003454:	fef61be3          	bne	a2,a5,8000344a <log_write+0x44>
      break;
  }
  log.lh.block[i] = b->blockno;
    80003458:	0621                	addi	a2,a2,8
    8000345a:	060a                	slli	a2,a2,0x2
    8000345c:	00019797          	auipc	a5,0x19
    80003460:	07478793          	addi	a5,a5,116 # 8001c4d0 <log>
    80003464:	97b2                	add	a5,a5,a2
    80003466:	44d8                	lw	a4,12(s1)
    80003468:	cb98                	sw	a4,16(a5)
  if (i == log.lh.n) { // Add new block to log?
    bpin(b);
    8000346a:	8526                	mv	a0,s1
    8000346c:	e71fe0ef          	jal	800022dc <bpin>
    log.lh.n++;
    80003470:	00019717          	auipc	a4,0x19
    80003474:	06070713          	addi	a4,a4,96 # 8001c4d0 <log>
    80003478:	575c                	lw	a5,44(a4)
    8000347a:	2785                	addiw	a5,a5,1
    8000347c:	d75c                	sw	a5,44(a4)
    8000347e:	a80d                	j	800034b0 <log_write+0xaa>
    panic("too big a transaction");
    80003480:	00004517          	auipc	a0,0x4
    80003484:	07050513          	addi	a0,a0,112 # 800074f0 <etext+0x4f0>
    80003488:	4d4020ef          	jal	8000595c <panic>
    panic("log_write outside of trans");
    8000348c:	00004517          	auipc	a0,0x4
    80003490:	07c50513          	addi	a0,a0,124 # 80007508 <etext+0x508>
    80003494:	4c8020ef          	jal	8000595c <panic>
  log.lh.block[i] = b->blockno;
    80003498:	00878693          	addi	a3,a5,8
    8000349c:	068a                	slli	a3,a3,0x2
    8000349e:	00019717          	auipc	a4,0x19
    800034a2:	03270713          	addi	a4,a4,50 # 8001c4d0 <log>
    800034a6:	9736                	add	a4,a4,a3
    800034a8:	44d4                	lw	a3,12(s1)
    800034aa:	cb14                	sw	a3,16(a4)
  if (i == log.lh.n) { // Add new block to log?
    800034ac:	faf60fe3          	beq	a2,a5,8000346a <log_write+0x64>
  }
  release(&log.lock);
    800034b0:	00019517          	auipc	a0,0x19
    800034b4:	02050513          	addi	a0,a0,32 # 8001c4d0 <log>
    800034b8:	79e020ef          	jal	80005c56 <release>
}
    800034bc:	60e2                	ld	ra,24(sp)
    800034be:	6442                	ld	s0,16(sp)
    800034c0:	64a2                	ld	s1,8(sp)
    800034c2:	6902                	ld	s2,0(sp)
    800034c4:	6105                	addi	sp,sp,32
    800034c6:	8082                	ret

00000000800034c8 <sys_sync>:

uint64
sys_sync(void)
{
    800034c8:	1101                	addi	sp,sp,-32
    800034ca:	ec06                	sd	ra,24(sp)
    800034cc:	e822                	sd	s0,16(sp)
    800034ce:	e426                	sd	s1,8(sp)
    800034d0:	1000                	addi	s0,sp,32
  acquire(&log.lock);
    800034d2:	00019497          	auipc	s1,0x19
    800034d6:	ffe48493          	addi	s1,s1,-2 # 8001c4d0 <log>
    800034da:	8526                	mv	a0,s1
    800034dc:	6ee020ef          	jal	80005bca <acquire>
  if (log.committing || log.outstanding > 0) {
    800034e0:	509c                	lw	a5,32(s1)
    800034e2:	e799                	bnez	a5,800034f0 <sys_sync+0x28>
    800034e4:	00019797          	auipc	a5,0x19
    800034e8:	0087a783          	lw	a5,8(a5) # 8001c4ec <log+0x1c>
    800034ec:	02f05a63          	blez	a5,80003520 <sys_sync+0x58>
    800034f0:	e04a                	sd	s2,0(sp)
    int n = log.ncommit + 1;
    800034f2:	00019917          	auipc	s2,0x19
    800034f6:	00692903          	lw	s2,6(s2) # 8001c4f8 <log+0x28>
    while (log.ncommit < n) {
      sleep_prepare(&log);
    800034fa:	00019497          	auipc	s1,0x19
    800034fe:	fd648493          	addi	s1,s1,-42 # 8001c4d0 <log>
    80003502:	8526                	mv	a0,s1
    80003504:	ecbfd0ef          	jal	800013ce <sleep_prepare>
      release(&log.lock);
    80003508:	8526                	mv	a0,s1
    8000350a:	74c020ef          	jal	80005c56 <release>
      sleep();
    8000350e:	efdfd0ef          	jal	8000140a <sleep>
      acquire(&log.lock);
    80003512:	8526                	mv	a0,s1
    80003514:	6b6020ef          	jal	80005bca <acquire>
    while (log.ncommit < n) {
    80003518:	549c                	lw	a5,40(s1)
    8000351a:	fef954e3          	bge	s2,a5,80003502 <sys_sync+0x3a>
    8000351e:	6902                	ld	s2,0(sp)
    }
  }
  release(&log.lock);
    80003520:	00019517          	auipc	a0,0x19
    80003524:	fb050513          	addi	a0,a0,-80 # 8001c4d0 <log>
    80003528:	72e020ef          	jal	80005c56 <release>
  return 0;
}
    8000352c:	4501                	li	a0,0
    8000352e:	60e2                	ld	ra,24(sp)
    80003530:	6442                	ld	s0,16(sp)
    80003532:	64a2                	ld	s1,8(sp)
    80003534:	6105                	addi	sp,sp,32
    80003536:	8082                	ret

0000000080003538 <initsleeplock>:
#include "proc.h"
#include "sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    80003538:	1101                	addi	sp,sp,-32
    8000353a:	ec06                	sd	ra,24(sp)
    8000353c:	e822                	sd	s0,16(sp)
    8000353e:	e426                	sd	s1,8(sp)
    80003540:	e04a                	sd	s2,0(sp)
    80003542:	1000                	addi	s0,sp,32
    80003544:	84aa                	mv	s1,a0
    80003546:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    80003548:	00004597          	auipc	a1,0x4
    8000354c:	fe058593          	addi	a1,a1,-32 # 80007528 <etext+0x528>
    80003550:	0521                	addi	a0,a0,8
    80003552:	602020ef          	jal	80005b54 <initlock>
  lk->name = name;
    80003556:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    8000355a:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    8000355e:	0204a423          	sw	zero,40(s1)
}
    80003562:	60e2                	ld	ra,24(sp)
    80003564:	6442                	ld	s0,16(sp)
    80003566:	64a2                	ld	s1,8(sp)
    80003568:	6902                	ld	s2,0(sp)
    8000356a:	6105                	addi	sp,sp,32
    8000356c:	8082                	ret

000000008000356e <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    8000356e:	1101                	addi	sp,sp,-32
    80003570:	ec06                	sd	ra,24(sp)
    80003572:	e822                	sd	s0,16(sp)
    80003574:	e426                	sd	s1,8(sp)
    80003576:	e04a                	sd	s2,0(sp)
    80003578:	1000                	addi	s0,sp,32
    8000357a:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    8000357c:	00850913          	addi	s2,a0,8
    80003580:	854a                	mv	a0,s2
    80003582:	648020ef          	jal	80005bca <acquire>
  while (lk->locked) {
    80003586:	409c                	lw	a5,0(s1)
    80003588:	cf91                	beqz	a5,800035a4 <acquiresleep+0x36>
    sleep_prepare(lk);
    8000358a:	8526                	mv	a0,s1
    8000358c:	e43fd0ef          	jal	800013ce <sleep_prepare>
    release(&lk->lk);
    80003590:	854a                	mv	a0,s2
    80003592:	6c4020ef          	jal	80005c56 <release>
    sleep();
    80003596:	e75fd0ef          	jal	8000140a <sleep>
    acquire(&lk->lk);
    8000359a:	854a                	mv	a0,s2
    8000359c:	62e020ef          	jal	80005bca <acquire>
  while (lk->locked) {
    800035a0:	409c                	lw	a5,0(s1)
    800035a2:	f7e5                	bnez	a5,8000358a <acquiresleep+0x1c>
  }
  lk->locked = 1;
    800035a4:	4785                	li	a5,1
    800035a6:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    800035a8:	ff2fd0ef          	jal	80000d9a <myproc>
    800035ac:	591c                	lw	a5,48(a0)
    800035ae:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    800035b0:	854a                	mv	a0,s2
    800035b2:	6a4020ef          	jal	80005c56 <release>
}
    800035b6:	60e2                	ld	ra,24(sp)
    800035b8:	6442                	ld	s0,16(sp)
    800035ba:	64a2                	ld	s1,8(sp)
    800035bc:	6902                	ld	s2,0(sp)
    800035be:	6105                	addi	sp,sp,32
    800035c0:	8082                	ret

00000000800035c2 <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    800035c2:	1101                	addi	sp,sp,-32
    800035c4:	ec06                	sd	ra,24(sp)
    800035c6:	e822                	sd	s0,16(sp)
    800035c8:	e426                	sd	s1,8(sp)
    800035ca:	e04a                	sd	s2,0(sp)
    800035cc:	1000                	addi	s0,sp,32
    800035ce:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    800035d0:	00850913          	addi	s2,a0,8
    800035d4:	854a                	mv	a0,s2
    800035d6:	5f4020ef          	jal	80005bca <acquire>
  lk->locked = 0;
    800035da:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    800035de:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    800035e2:	8526                	mv	a0,s1
    800035e4:	e57fd0ef          	jal	8000143a <wakeup>
  release(&lk->lk);
    800035e8:	854a                	mv	a0,s2
    800035ea:	66c020ef          	jal	80005c56 <release>
}
    800035ee:	60e2                	ld	ra,24(sp)
    800035f0:	6442                	ld	s0,16(sp)
    800035f2:	64a2                	ld	s1,8(sp)
    800035f4:	6902                	ld	s2,0(sp)
    800035f6:	6105                	addi	sp,sp,32
    800035f8:	8082                	ret

00000000800035fa <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    800035fa:	7179                	addi	sp,sp,-48
    800035fc:	f406                	sd	ra,40(sp)
    800035fe:	f022                	sd	s0,32(sp)
    80003600:	ec26                	sd	s1,24(sp)
    80003602:	e84a                	sd	s2,16(sp)
    80003604:	1800                	addi	s0,sp,48
    80003606:	84aa                	mv	s1,a0
  int r;

  acquire(&lk->lk);
    80003608:	00850913          	addi	s2,a0,8
    8000360c:	854a                	mv	a0,s2
    8000360e:	5bc020ef          	jal	80005bca <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    80003612:	409c                	lw	a5,0(s1)
    80003614:	ef81                	bnez	a5,8000362c <holdingsleep+0x32>
    80003616:	4481                	li	s1,0
  release(&lk->lk);
    80003618:	854a                	mv	a0,s2
    8000361a:	63c020ef          	jal	80005c56 <release>
  return r;
}
    8000361e:	8526                	mv	a0,s1
    80003620:	70a2                	ld	ra,40(sp)
    80003622:	7402                	ld	s0,32(sp)
    80003624:	64e2                	ld	s1,24(sp)
    80003626:	6942                	ld	s2,16(sp)
    80003628:	6145                	addi	sp,sp,48
    8000362a:	8082                	ret
    8000362c:	e44e                	sd	s3,8(sp)
  r = lk->locked && (lk->pid == myproc()->pid);
    8000362e:	0284a983          	lw	s3,40(s1)
    80003632:	f68fd0ef          	jal	80000d9a <myproc>
    80003636:	5904                	lw	s1,48(a0)
    80003638:	413484b3          	sub	s1,s1,s3
    8000363c:	0014b493          	seqz	s1,s1
    80003640:	69a2                	ld	s3,8(sp)
    80003642:	bfd9                	j	80003618 <holdingsleep+0x1e>

0000000080003644 <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    80003644:	1141                	addi	sp,sp,-16
    80003646:	e406                	sd	ra,8(sp)
    80003648:	e022                	sd	s0,0(sp)
    8000364a:	0800                	addi	s0,sp,16
  initlock(&ftable.lock, "ftable");
    8000364c:	00004597          	auipc	a1,0x4
    80003650:	eec58593          	addi	a1,a1,-276 # 80007538 <etext+0x538>
    80003654:	00019517          	auipc	a0,0x19
    80003658:	fc450513          	addi	a0,a0,-60 # 8001c618 <ftable>
    8000365c:	4f8020ef          	jal	80005b54 <initlock>
}
    80003660:	60a2                	ld	ra,8(sp)
    80003662:	6402                	ld	s0,0(sp)
    80003664:	0141                	addi	sp,sp,16
    80003666:	8082                	ret

0000000080003668 <filealloc>:

// Allocate a file structure.
struct file *
filealloc(void)
{
    80003668:	1101                	addi	sp,sp,-32
    8000366a:	ec06                	sd	ra,24(sp)
    8000366c:	e822                	sd	s0,16(sp)
    8000366e:	e426                	sd	s1,8(sp)
    80003670:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    80003672:	00019517          	auipc	a0,0x19
    80003676:	fa650513          	addi	a0,a0,-90 # 8001c618 <ftable>
    8000367a:	550020ef          	jal	80005bca <acquire>
  for (f = ftable.file; f < ftable.file + NFILE; f++) {
    8000367e:	00019497          	auipc	s1,0x19
    80003682:	fb248493          	addi	s1,s1,-78 # 8001c630 <ftable+0x18>
    80003686:	0001a717          	auipc	a4,0x1a
    8000368a:	f4a70713          	addi	a4,a4,-182 # 8001d5d0 <disk>
    if (f->ref == 0) {
    8000368e:	40dc                	lw	a5,4(s1)
    80003690:	cf89                	beqz	a5,800036aa <filealloc+0x42>
  for (f = ftable.file; f < ftable.file + NFILE; f++) {
    80003692:	02848493          	addi	s1,s1,40
    80003696:	fee49ce3          	bne	s1,a4,8000368e <filealloc+0x26>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    8000369a:	00019517          	auipc	a0,0x19
    8000369e:	f7e50513          	addi	a0,a0,-130 # 8001c618 <ftable>
    800036a2:	5b4020ef          	jal	80005c56 <release>
  return 0;
    800036a6:	4481                	li	s1,0
    800036a8:	a809                	j	800036ba <filealloc+0x52>
      f->ref = 1;
    800036aa:	4785                	li	a5,1
    800036ac:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    800036ae:	00019517          	auipc	a0,0x19
    800036b2:	f6a50513          	addi	a0,a0,-150 # 8001c618 <ftable>
    800036b6:	5a0020ef          	jal	80005c56 <release>
}
    800036ba:	8526                	mv	a0,s1
    800036bc:	60e2                	ld	ra,24(sp)
    800036be:	6442                	ld	s0,16(sp)
    800036c0:	64a2                	ld	s1,8(sp)
    800036c2:	6105                	addi	sp,sp,32
    800036c4:	8082                	ret

00000000800036c6 <filedup>:

// Increment ref count for file f.
struct file *
filedup(struct file *f)
{
    800036c6:	1101                	addi	sp,sp,-32
    800036c8:	ec06                	sd	ra,24(sp)
    800036ca:	e822                	sd	s0,16(sp)
    800036cc:	e426                	sd	s1,8(sp)
    800036ce:	1000                	addi	s0,sp,32
    800036d0:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    800036d2:	00019517          	auipc	a0,0x19
    800036d6:	f4650513          	addi	a0,a0,-186 # 8001c618 <ftable>
    800036da:	4f0020ef          	jal	80005bca <acquire>
  if (f->ref < 1)
    800036de:	40dc                	lw	a5,4(s1)
    800036e0:	02f05063          	blez	a5,80003700 <filedup+0x3a>
    panic("filedup");
  f->ref++;
    800036e4:	2785                	addiw	a5,a5,1
    800036e6:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    800036e8:	00019517          	auipc	a0,0x19
    800036ec:	f3050513          	addi	a0,a0,-208 # 8001c618 <ftable>
    800036f0:	566020ef          	jal	80005c56 <release>
  return f;
}
    800036f4:	8526                	mv	a0,s1
    800036f6:	60e2                	ld	ra,24(sp)
    800036f8:	6442                	ld	s0,16(sp)
    800036fa:	64a2                	ld	s1,8(sp)
    800036fc:	6105                	addi	sp,sp,32
    800036fe:	8082                	ret
    panic("filedup");
    80003700:	00004517          	auipc	a0,0x4
    80003704:	e4050513          	addi	a0,a0,-448 # 80007540 <etext+0x540>
    80003708:	254020ef          	jal	8000595c <panic>

000000008000370c <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    8000370c:	7139                	addi	sp,sp,-64
    8000370e:	fc06                	sd	ra,56(sp)
    80003710:	f822                	sd	s0,48(sp)
    80003712:	f426                	sd	s1,40(sp)
    80003714:	0080                	addi	s0,sp,64
    80003716:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    80003718:	00019517          	auipc	a0,0x19
    8000371c:	f0050513          	addi	a0,a0,-256 # 8001c618 <ftable>
    80003720:	4aa020ef          	jal	80005bca <acquire>
  if (f->ref < 1)
    80003724:	40dc                	lw	a5,4(s1)
    80003726:	04f05a63          	blez	a5,8000377a <fileclose+0x6e>
    panic("fileclose");
  if (--f->ref > 0) {
    8000372a:	37fd                	addiw	a5,a5,-1
    8000372c:	0007871b          	sext.w	a4,a5
    80003730:	c0dc                	sw	a5,4(s1)
    80003732:	04e04e63          	bgtz	a4,8000378e <fileclose+0x82>
    80003736:	f04a                	sd	s2,32(sp)
    80003738:	ec4e                	sd	s3,24(sp)
    8000373a:	e852                	sd	s4,16(sp)
    8000373c:	e456                	sd	s5,8(sp)
    release(&ftable.lock);
    return;
  }
  ff = *f;
    8000373e:	0004a903          	lw	s2,0(s1)
    80003742:	0094ca83          	lbu	s5,9(s1)
    80003746:	0104ba03          	ld	s4,16(s1)
    8000374a:	0184b983          	ld	s3,24(s1)
  f->ref = 0;
    8000374e:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    80003752:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    80003756:	00019517          	auipc	a0,0x19
    8000375a:	ec250513          	addi	a0,a0,-318 # 8001c618 <ftable>
    8000375e:	4f8020ef          	jal	80005c56 <release>

  if (ff.type == FD_PIPE) {
    80003762:	4785                	li	a5,1
    80003764:	04f90063          	beq	s2,a5,800037a4 <fileclose+0x98>
    pipeclose(ff.pipe, ff.writable);
  } else if (ff.type == FD_INODE || ff.type == FD_DEVICE) {
    80003768:	3979                	addiw	s2,s2,-2
    8000376a:	4785                	li	a5,1
    8000376c:	0527f563          	bgeu	a5,s2,800037b6 <fileclose+0xaa>
    80003770:	7902                	ld	s2,32(sp)
    80003772:	69e2                	ld	s3,24(sp)
    80003774:	6a42                	ld	s4,16(sp)
    80003776:	6aa2                	ld	s5,8(sp)
    80003778:	a00d                	j	8000379a <fileclose+0x8e>
    8000377a:	f04a                	sd	s2,32(sp)
    8000377c:	ec4e                	sd	s3,24(sp)
    8000377e:	e852                	sd	s4,16(sp)
    80003780:	e456                	sd	s5,8(sp)
    panic("fileclose");
    80003782:	00004517          	auipc	a0,0x4
    80003786:	dc650513          	addi	a0,a0,-570 # 80007548 <etext+0x548>
    8000378a:	1d2020ef          	jal	8000595c <panic>
    release(&ftable.lock);
    8000378e:	00019517          	auipc	a0,0x19
    80003792:	e8a50513          	addi	a0,a0,-374 # 8001c618 <ftable>
    80003796:	4c0020ef          	jal	80005c56 <release>
    begin_op();
    iput(ff.ip);
    end_op();
  }
}
    8000379a:	70e2                	ld	ra,56(sp)
    8000379c:	7442                	ld	s0,48(sp)
    8000379e:	74a2                	ld	s1,40(sp)
    800037a0:	6121                	addi	sp,sp,64
    800037a2:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    800037a4:	85d6                	mv	a1,s5
    800037a6:	8552                	mv	a0,s4
    800037a8:	34c000ef          	jal	80003af4 <pipeclose>
    800037ac:	7902                	ld	s2,32(sp)
    800037ae:	69e2                	ld	s3,24(sp)
    800037b0:	6a42                	ld	s4,16(sp)
    800037b2:	6aa2                	ld	s5,8(sp)
    800037b4:	b7dd                	j	8000379a <fileclose+0x8e>
    begin_op();
    800037b6:	aabff0ef          	jal	80003260 <begin_op>
    iput(ff.ip);
    800037ba:	854e                	mv	a0,s3
    800037bc:	9deff0ef          	jal	8000299a <iput>
    end_op();
    800037c0:	b27ff0ef          	jal	800032e6 <end_op>
    800037c4:	7902                	ld	s2,32(sp)
    800037c6:	69e2                	ld	s3,24(sp)
    800037c8:	6a42                	ld	s4,16(sp)
    800037ca:	6aa2                	ld	s5,8(sp)
    800037cc:	b7f9                	j	8000379a <fileclose+0x8e>

00000000800037ce <filestat>:

// Get metadata about file f.
// addr is a user virtual address, pointing to a struct stat.
int
filestat(struct file *f, uint64 addr)
{
    800037ce:	715d                	addi	sp,sp,-80
    800037d0:	e486                	sd	ra,72(sp)
    800037d2:	e0a2                	sd	s0,64(sp)
    800037d4:	fc26                	sd	s1,56(sp)
    800037d6:	f44e                	sd	s3,40(sp)
    800037d8:	0880                	addi	s0,sp,80
    800037da:	84aa                	mv	s1,a0
    800037dc:	89ae                	mv	s3,a1
  struct proc *p = myproc();
    800037de:	dbcfd0ef          	jal	80000d9a <myproc>
  struct stat st;

  if (f->type == FD_INODE || f->type == FD_DEVICE) {
    800037e2:	409c                	lw	a5,0(s1)
    800037e4:	37f9                	addiw	a5,a5,-2
    800037e6:	4705                	li	a4,1
    800037e8:	04f76263          	bltu	a4,a5,8000382c <filestat+0x5e>
    800037ec:	f84a                	sd	s2,48(sp)
    800037ee:	892a                	mv	s2,a0
    ilock(f->ip);
    800037f0:	6c88                	ld	a0,24(s1)
    800037f2:	826ff0ef          	jal	80002818 <ilock>
    stati(f->ip, &st);
    800037f6:	fb840593          	addi	a1,s0,-72
    800037fa:	6c88                	ld	a0,24(s1)
    800037fc:	bcaff0ef          	jal	80002bc6 <stati>
    iunlock(f->ip);
    80003800:	6c88                	ld	a0,24(s1)
    80003802:	8c4ff0ef          	jal	800028c6 <iunlock>
    if (copyout(p->pagetable, p->sz, addr, (char *)&st, sizeof(st)) < 0)
    80003806:	4761                	li	a4,24
    80003808:	fb840693          	addi	a3,s0,-72
    8000380c:	864e                	mv	a2,s3
    8000380e:	04893583          	ld	a1,72(s2)
    80003812:	05093503          	ld	a0,80(s2)
    80003816:	9b6fd0ef          	jal	800009cc <copyout>
    8000381a:	41f5551b          	sraiw	a0,a0,0x1f
    8000381e:	7942                	ld	s2,48(sp)
      return -1;
    return 0;
  }
  return -1;
}
    80003820:	60a6                	ld	ra,72(sp)
    80003822:	6406                	ld	s0,64(sp)
    80003824:	74e2                	ld	s1,56(sp)
    80003826:	79a2                	ld	s3,40(sp)
    80003828:	6161                	addi	sp,sp,80
    8000382a:	8082                	ret
  return -1;
    8000382c:	557d                	li	a0,-1
    8000382e:	bfcd                	j	80003820 <filestat+0x52>

0000000080003830 <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    80003830:	7179                	addi	sp,sp,-48
    80003832:	f406                	sd	ra,40(sp)
    80003834:	f022                	sd	s0,32(sp)
    80003836:	e84a                	sd	s2,16(sp)
    80003838:	1800                	addi	s0,sp,48
  int r = 0;

  if (f->readable == 0 || n < 0)
    8000383a:	00854783          	lbu	a5,8(a0)
    8000383e:	c3c5                	beqz	a5,800038de <fileread+0xae>
    80003840:	ec26                	sd	s1,24(sp)
    80003842:	e44e                	sd	s3,8(sp)
    80003844:	84aa                	mv	s1,a0
    80003846:	89ae                	mv	s3,a1
    80003848:	8932                	mv	s2,a2
    8000384a:	08064c63          	bltz	a2,800038e2 <fileread+0xb2>
    return -1;

  if (f->type == FD_PIPE) {
    8000384e:	411c                	lw	a5,0(a0)
    80003850:	4705                	li	a4,1
    80003852:	04e78363          	beq	a5,a4,80003898 <fileread+0x68>
    r = piperead(f->pipe, addr, n);
  } else if (f->type == FD_DEVICE) {
    80003856:	470d                	li	a4,3
    80003858:	04e78763          	beq	a5,a4,800038a6 <fileread+0x76>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
      return -1;
    r = devsw[f->major].read(1, addr, n);
  } else if (f->type == FD_INODE) {
    8000385c:	4709                	li	a4,2
    8000385e:	06e79a63          	bne	a5,a4,800038d2 <fileread+0xa2>
    ilock(f->ip);
    80003862:	6d08                	ld	a0,24(a0)
    80003864:	fb5fe0ef          	jal	80002818 <ilock>
    if ((r = readi(f->ip, 1, addr, f->off, n)) > 0)
    80003868:	874a                	mv	a4,s2
    8000386a:	5094                	lw	a3,32(s1)
    8000386c:	864e                	mv	a2,s3
    8000386e:	4585                	li	a1,1
    80003870:	6c88                	ld	a0,24(s1)
    80003872:	b7eff0ef          	jal	80002bf0 <readi>
    80003876:	892a                	mv	s2,a0
    80003878:	00a05563          	blez	a0,80003882 <fileread+0x52>
      f->off += r;
    8000387c:	509c                	lw	a5,32(s1)
    8000387e:	9fa9                	addw	a5,a5,a0
    80003880:	d09c                	sw	a5,32(s1)
    iunlock(f->ip);
    80003882:	6c88                	ld	a0,24(s1)
    80003884:	842ff0ef          	jal	800028c6 <iunlock>
    80003888:	64e2                	ld	s1,24(sp)
    8000388a:	69a2                	ld	s3,8(sp)
  } else {
    panic("fileread");
  }

  return r;
}
    8000388c:	854a                	mv	a0,s2
    8000388e:	70a2                	ld	ra,40(sp)
    80003890:	7402                	ld	s0,32(sp)
    80003892:	6942                	ld	s2,16(sp)
    80003894:	6145                	addi	sp,sp,48
    80003896:	8082                	ret
    r = piperead(f->pipe, addr, n);
    80003898:	6908                	ld	a0,16(a0)
    8000389a:	3b6000ef          	jal	80003c50 <piperead>
    8000389e:	892a                	mv	s2,a0
    800038a0:	64e2                	ld	s1,24(sp)
    800038a2:	69a2                	ld	s3,8(sp)
    800038a4:	b7e5                	j	8000388c <fileread+0x5c>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    800038a6:	02451783          	lh	a5,36(a0)
    800038aa:	03079693          	slli	a3,a5,0x30
    800038ae:	92c1                	srli	a3,a3,0x30
    800038b0:	4725                	li	a4,9
    800038b2:	02d76c63          	bltu	a4,a3,800038ea <fileread+0xba>
    800038b6:	0792                	slli	a5,a5,0x4
    800038b8:	00019717          	auipc	a4,0x19
    800038bc:	cc070713          	addi	a4,a4,-832 # 8001c578 <devsw>
    800038c0:	97ba                	add	a5,a5,a4
    800038c2:	639c                	ld	a5,0(a5)
    800038c4:	c79d                	beqz	a5,800038f2 <fileread+0xc2>
    r = devsw[f->major].read(1, addr, n);
    800038c6:	4505                	li	a0,1
    800038c8:	9782                	jalr	a5
    800038ca:	892a                	mv	s2,a0
    800038cc:	64e2                	ld	s1,24(sp)
    800038ce:	69a2                	ld	s3,8(sp)
    800038d0:	bf75                	j	8000388c <fileread+0x5c>
    panic("fileread");
    800038d2:	00004517          	auipc	a0,0x4
    800038d6:	c8650513          	addi	a0,a0,-890 # 80007558 <etext+0x558>
    800038da:	082020ef          	jal	8000595c <panic>
    return -1;
    800038de:	597d                	li	s2,-1
    800038e0:	b775                	j	8000388c <fileread+0x5c>
    800038e2:	597d                	li	s2,-1
    800038e4:	64e2                	ld	s1,24(sp)
    800038e6:	69a2                	ld	s3,8(sp)
    800038e8:	b755                	j	8000388c <fileread+0x5c>
      return -1;
    800038ea:	597d                	li	s2,-1
    800038ec:	64e2                	ld	s1,24(sp)
    800038ee:	69a2                	ld	s3,8(sp)
    800038f0:	bf71                	j	8000388c <fileread+0x5c>
    800038f2:	597d                	li	s2,-1
    800038f4:	64e2                	ld	s1,24(sp)
    800038f6:	69a2                	ld	s3,8(sp)
    800038f8:	bf51                	j	8000388c <fileread+0x5c>

00000000800038fa <filewrite>:
int
filewrite(struct file *f, uint64 addr, int n)
{
  int r, ret = 0;

  if (f->writable == 0 || n < 0)
    800038fa:	00954783          	lbu	a5,9(a0)
    800038fe:	10078663          	beqz	a5,80003a0a <filewrite+0x110>
{
    80003902:	715d                	addi	sp,sp,-80
    80003904:	e486                	sd	ra,72(sp)
    80003906:	e0a2                	sd	s0,64(sp)
    80003908:	f84a                	sd	s2,48(sp)
    8000390a:	f052                	sd	s4,32(sp)
    8000390c:	e85a                	sd	s6,16(sp)
    8000390e:	0880                	addi	s0,sp,80
    80003910:	892a                	mv	s2,a0
    80003912:	8b2e                	mv	s6,a1
    80003914:	8a32                	mv	s4,a2
  if (f->writable == 0 || n < 0)
    80003916:	0e064c63          	bltz	a2,80003a0e <filewrite+0x114>
    return -1;

  if (f->type == FD_PIPE) {
    8000391a:	411c                	lw	a5,0(a0)
    8000391c:	4705                	li	a4,1
    8000391e:	02e78763          	beq	a5,a4,8000394c <filewrite+0x52>
    ret = pipewrite(f->pipe, addr, n);
  } else if (f->type == FD_DEVICE) {
    80003922:	470d                	li	a4,3
    80003924:	02e78863          	beq	a5,a4,80003954 <filewrite+0x5a>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if (f->type == FD_INODE) {
    80003928:	4709                	li	a4,2
    8000392a:	0ce79563          	bne	a5,a4,800039f4 <filewrite+0xfa>
    // the maximum log transaction size, including
    // i-node, indirect block, allocation blocks,
    // and 2 blocks of slop for non-aligned writes.
    int max = ((MAXOPBLOCKS - 1 - 1 - 2) / 2) * BSIZE;
    int i = 0;
    while (i < n) {
    8000392e:	0ec05663          	blez	a2,80003a1a <filewrite+0x120>
    80003932:	fc26                	sd	s1,56(sp)
    80003934:	f44e                	sd	s3,40(sp)
    80003936:	ec56                	sd	s5,24(sp)
    80003938:	e45e                	sd	s7,8(sp)
    8000393a:	e062                	sd	s8,0(sp)
    int i = 0;
    8000393c:	4981                	li	s3,0
      int n1 = n - i;
      if (n1 > max)
    8000393e:	6b85                	lui	s7,0x1
    80003940:	c00b8b93          	addi	s7,s7,-1024 # c00 <_entry-0x7ffff400>
    80003944:	6c05                	lui	s8,0x1
    80003946:	c00c0c1b          	addiw	s8,s8,-1024 # c00 <_entry-0x7ffff400>
    8000394a:	a8b5                	j	800039c6 <filewrite+0xcc>
    ret = pipewrite(f->pipe, addr, n);
    8000394c:	6908                	ld	a0,16(a0)
    8000394e:	1fe000ef          	jal	80003b4c <pipewrite>
    80003952:	a851                	j	800039e6 <filewrite+0xec>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    80003954:	02451783          	lh	a5,36(a0)
    80003958:	03079693          	slli	a3,a5,0x30
    8000395c:	92c1                	srli	a3,a3,0x30
    8000395e:	4725                	li	a4,9
    80003960:	0ad76963          	bltu	a4,a3,80003a12 <filewrite+0x118>
    80003964:	0792                	slli	a5,a5,0x4
    80003966:	00019717          	auipc	a4,0x19
    8000396a:	c1270713          	addi	a4,a4,-1006 # 8001c578 <devsw>
    8000396e:	97ba                	add	a5,a5,a4
    80003970:	679c                	ld	a5,8(a5)
    80003972:	c3d5                	beqz	a5,80003a16 <filewrite+0x11c>
    ret = devsw[f->major].write(1, addr, n);
    80003974:	4505                	li	a0,1
    80003976:	9782                	jalr	a5
    80003978:	a0bd                	j	800039e6 <filewrite+0xec>
      if (n1 > max)
    8000397a:	00048a9b          	sext.w	s5,s1
        n1 = max;

      begin_op();
    8000397e:	8e3ff0ef          	jal	80003260 <begin_op>
      ilock(f->ip);
    80003982:	01893503          	ld	a0,24(s2)
    80003986:	e93fe0ef          	jal	80002818 <ilock>
      if ((r = writei(f->ip, 1, addr + i, f->off, n1)) > 0)
    8000398a:	8756                	mv	a4,s5
    8000398c:	02092683          	lw	a3,32(s2)
    80003990:	01698633          	add	a2,s3,s6
    80003994:	4585                	li	a1,1
    80003996:	01893503          	ld	a0,24(s2)
    8000399a:	b52ff0ef          	jal	80002cec <writei>
    8000399e:	84aa                	mv	s1,a0
    800039a0:	00a05763          	blez	a0,800039ae <filewrite+0xb4>
        f->off += r;
    800039a4:	02092783          	lw	a5,32(s2)
    800039a8:	9fa9                	addw	a5,a5,a0
    800039aa:	02f92023          	sw	a5,32(s2)
      iunlock(f->ip);
    800039ae:	01893503          	ld	a0,24(s2)
    800039b2:	f15fe0ef          	jal	800028c6 <iunlock>
      end_op();
    800039b6:	931ff0ef          	jal	800032e6 <end_op>

      if (r != n1) {
    800039ba:	009a9e63          	bne	s5,s1,800039d6 <filewrite+0xdc>
        // error from writei
        break;
      }
      i += r;
    800039be:	013489bb          	addw	s3,s1,s3
    while (i < n) {
    800039c2:	0149da63          	bge	s3,s4,800039d6 <filewrite+0xdc>
      int n1 = n - i;
    800039c6:	413a04bb          	subw	s1,s4,s3
      if (n1 > max)
    800039ca:	0004879b          	sext.w	a5,s1
    800039ce:	fafbd6e3          	bge	s7,a5,8000397a <filewrite+0x80>
    800039d2:	84e2                	mv	s1,s8
    800039d4:	b75d                	j	8000397a <filewrite+0x80>
    }
    ret = (i == n ? n : -1);
    800039d6:	053a1463          	bne	s4,s3,80003a1e <filewrite+0x124>
    800039da:	8552                	mv	a0,s4
    800039dc:	74e2                	ld	s1,56(sp)
    800039de:	79a2                	ld	s3,40(sp)
    800039e0:	6ae2                	ld	s5,24(sp)
    800039e2:	6ba2                	ld	s7,8(sp)
    800039e4:	6c02                	ld	s8,0(sp)
  } else {
    panic("filewrite");
  }

  return ret;
}
    800039e6:	60a6                	ld	ra,72(sp)
    800039e8:	6406                	ld	s0,64(sp)
    800039ea:	7942                	ld	s2,48(sp)
    800039ec:	7a02                	ld	s4,32(sp)
    800039ee:	6b42                	ld	s6,16(sp)
    800039f0:	6161                	addi	sp,sp,80
    800039f2:	8082                	ret
    800039f4:	fc26                	sd	s1,56(sp)
    800039f6:	f44e                	sd	s3,40(sp)
    800039f8:	ec56                	sd	s5,24(sp)
    800039fa:	e45e                	sd	s7,8(sp)
    800039fc:	e062                	sd	s8,0(sp)
    panic("filewrite");
    800039fe:	00004517          	auipc	a0,0x4
    80003a02:	b6a50513          	addi	a0,a0,-1174 # 80007568 <etext+0x568>
    80003a06:	757010ef          	jal	8000595c <panic>
    return -1;
    80003a0a:	557d                	li	a0,-1
}
    80003a0c:	8082                	ret
    return -1;
    80003a0e:	557d                	li	a0,-1
    80003a10:	bfd9                	j	800039e6 <filewrite+0xec>
      return -1;
    80003a12:	557d                	li	a0,-1
    80003a14:	bfc9                	j	800039e6 <filewrite+0xec>
    80003a16:	557d                	li	a0,-1
    80003a18:	b7f9                	j	800039e6 <filewrite+0xec>
    ret = (i == n ? n : -1);
    80003a1a:	8532                	mv	a0,a2
    80003a1c:	b7e9                	j	800039e6 <filewrite+0xec>
    80003a1e:	557d                	li	a0,-1
    80003a20:	74e2                	ld	s1,56(sp)
    80003a22:	79a2                	ld	s3,40(sp)
    80003a24:	6ae2                	ld	s5,24(sp)
    80003a26:	6ba2                	ld	s7,8(sp)
    80003a28:	6c02                	ld	s8,0(sp)
    80003a2a:	bf75                	j	800039e6 <filewrite+0xec>

0000000080003a2c <pipealloc>:
  int writeopen; // write fd is still open
};

int
pipealloc(struct file **f0, struct file **f1)
{
    80003a2c:	7179                	addi	sp,sp,-48
    80003a2e:	f406                	sd	ra,40(sp)
    80003a30:	f022                	sd	s0,32(sp)
    80003a32:	ec26                	sd	s1,24(sp)
    80003a34:	e052                	sd	s4,0(sp)
    80003a36:	1800                	addi	s0,sp,48
    80003a38:	84aa                	mv	s1,a0
    80003a3a:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    80003a3c:	0005b023          	sd	zero,0(a1)
    80003a40:	00053023          	sd	zero,0(a0)
  if ((*f0 = filealloc()) == 0 || (*f1 = filealloc()) == 0)
    80003a44:	c25ff0ef          	jal	80003668 <filealloc>
    80003a48:	e088                	sd	a0,0(s1)
    80003a4a:	c549                	beqz	a0,80003ad4 <pipealloc+0xa8>
    80003a4c:	c1dff0ef          	jal	80003668 <filealloc>
    80003a50:	00aa3023          	sd	a0,0(s4)
    80003a54:	cd25                	beqz	a0,80003acc <pipealloc+0xa0>
    80003a56:	e84a                	sd	s2,16(sp)
    goto bad;
  if ((pi = (struct pipe *)kalloc()) == 0)
    80003a58:	e9efc0ef          	jal	800000f6 <kalloc>
    80003a5c:	892a                	mv	s2,a0
    80003a5e:	c12d                	beqz	a0,80003ac0 <pipealloc+0x94>
    80003a60:	e44e                	sd	s3,8(sp)
    goto bad;
  pi->readopen = 1;
    80003a62:	4985                	li	s3,1
    80003a64:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    80003a68:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80003a6c:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80003a70:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    80003a74:	00004597          	auipc	a1,0x4
    80003a78:	b0458593          	addi	a1,a1,-1276 # 80007578 <etext+0x578>
    80003a7c:	0d8020ef          	jal	80005b54 <initlock>
  (*f0)->type = FD_PIPE;
    80003a80:	609c                	ld	a5,0(s1)
    80003a82:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80003a86:	609c                	ld	a5,0(s1)
    80003a88:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    80003a8c:	609c                	ld	a5,0(s1)
    80003a8e:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    80003a92:	609c                	ld	a5,0(s1)
    80003a94:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80003a98:	000a3783          	ld	a5,0(s4)
    80003a9c:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    80003aa0:	000a3783          	ld	a5,0(s4)
    80003aa4:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    80003aa8:	000a3783          	ld	a5,0(s4)
    80003aac:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    80003ab0:	000a3783          	ld	a5,0(s4)
    80003ab4:	0127b823          	sd	s2,16(a5)
  return 0;
    80003ab8:	4501                	li	a0,0
    80003aba:	6942                	ld	s2,16(sp)
    80003abc:	69a2                	ld	s3,8(sp)
    80003abe:	a01d                	j	80003ae4 <pipealloc+0xb8>

bad:
  if (pi)
    kfree((char *)pi);
  if (*f0)
    80003ac0:	6088                	ld	a0,0(s1)
    80003ac2:	c119                	beqz	a0,80003ac8 <pipealloc+0x9c>
    80003ac4:	6942                	ld	s2,16(sp)
    80003ac6:	a029                	j	80003ad0 <pipealloc+0xa4>
    80003ac8:	6942                	ld	s2,16(sp)
    80003aca:	a029                	j	80003ad4 <pipealloc+0xa8>
    80003acc:	6088                	ld	a0,0(s1)
    80003ace:	c10d                	beqz	a0,80003af0 <pipealloc+0xc4>
    fileclose(*f0);
    80003ad0:	c3dff0ef          	jal	8000370c <fileclose>
  if (*f1)
    80003ad4:	000a3783          	ld	a5,0(s4)
    fileclose(*f1);
  return -1;
    80003ad8:	557d                	li	a0,-1
  if (*f1)
    80003ada:	c789                	beqz	a5,80003ae4 <pipealloc+0xb8>
    fileclose(*f1);
    80003adc:	853e                	mv	a0,a5
    80003ade:	c2fff0ef          	jal	8000370c <fileclose>
  return -1;
    80003ae2:	557d                	li	a0,-1
}
    80003ae4:	70a2                	ld	ra,40(sp)
    80003ae6:	7402                	ld	s0,32(sp)
    80003ae8:	64e2                	ld	s1,24(sp)
    80003aea:	6a02                	ld	s4,0(sp)
    80003aec:	6145                	addi	sp,sp,48
    80003aee:	8082                	ret
  return -1;
    80003af0:	557d                	li	a0,-1
    80003af2:	bfcd                	j	80003ae4 <pipealloc+0xb8>

0000000080003af4 <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    80003af4:	1101                	addi	sp,sp,-32
    80003af6:	ec06                	sd	ra,24(sp)
    80003af8:	e822                	sd	s0,16(sp)
    80003afa:	e426                	sd	s1,8(sp)
    80003afc:	e04a                	sd	s2,0(sp)
    80003afe:	1000                	addi	s0,sp,32
    80003b00:	84aa                	mv	s1,a0
    80003b02:	892e                	mv	s2,a1
  acquire(&pi->lock);
    80003b04:	0c6020ef          	jal	80005bca <acquire>
  if (writable) {
    80003b08:	02090763          	beqz	s2,80003b36 <pipeclose+0x42>
    pi->writeopen = 0;
    80003b0c:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    80003b10:	21848513          	addi	a0,s1,536
    80003b14:	927fd0ef          	jal	8000143a <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if (pi->readopen == 0 && pi->writeopen == 0) {
    80003b18:	2204b783          	ld	a5,544(s1)
    80003b1c:	e785                	bnez	a5,80003b44 <pipeclose+0x50>
    release(&pi->lock);
    80003b1e:	8526                	mv	a0,s1
    80003b20:	136020ef          	jal	80005c56 <release>
    kfree((char *)pi);
    80003b24:	8526                	mv	a0,s1
    80003b26:	cf6fc0ef          	jal	8000001c <kfree>
  } else
    release(&pi->lock);
}
    80003b2a:	60e2                	ld	ra,24(sp)
    80003b2c:	6442                	ld	s0,16(sp)
    80003b2e:	64a2                	ld	s1,8(sp)
    80003b30:	6902                	ld	s2,0(sp)
    80003b32:	6105                	addi	sp,sp,32
    80003b34:	8082                	ret
    pi->readopen = 0;
    80003b36:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    80003b3a:	21c48513          	addi	a0,s1,540
    80003b3e:	8fdfd0ef          	jal	8000143a <wakeup>
    80003b42:	bfd9                	j	80003b18 <pipeclose+0x24>
    release(&pi->lock);
    80003b44:	8526                	mv	a0,s1
    80003b46:	110020ef          	jal	80005c56 <release>
}
    80003b4a:	b7c5                	j	80003b2a <pipeclose+0x36>

0000000080003b4c <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    80003b4c:	711d                	addi	sp,sp,-96
    80003b4e:	ec86                	sd	ra,88(sp)
    80003b50:	e8a2                	sd	s0,80(sp)
    80003b52:	e4a6                	sd	s1,72(sp)
    80003b54:	e0ca                	sd	s2,64(sp)
    80003b56:	fc4e                	sd	s3,56(sp)
    80003b58:	f852                	sd	s4,48(sp)
    80003b5a:	f456                	sd	s5,40(sp)
    80003b5c:	1080                	addi	s0,sp,96
    80003b5e:	84aa                	mv	s1,a0
    80003b60:	8aae                	mv	s5,a1
    80003b62:	8a32                	mv	s4,a2
  int i = 0;
  struct proc *pr = myproc();
    80003b64:	a36fd0ef          	jal	80000d9a <myproc>
    80003b68:	89aa                	mv	s3,a0

  acquire(&pi->lock);
    80003b6a:	8526                	mv	a0,s1
    80003b6c:	05e020ef          	jal	80005bca <acquire>
  while (i < n) {
    80003b70:	0d405e63          	blez	s4,80003c4c <pipewrite+0x100>
    80003b74:	f05a                	sd	s6,32(sp)
    80003b76:	ec5e                	sd	s7,24(sp)
    80003b78:	e862                	sd	s8,16(sp)
  int i = 0;
    80003b7a:	4901                	li	s2,0
      release(&pi->lock);
      sleep();
      acquire(&pi->lock);
    } else {
      char ch;
      if (copyin(pr->pagetable, pr->sz, &ch, addr + i, 1) == -1) {
    80003b7c:	5b7d                	li	s6,-1
      wakeup(&pi->nread);
    80003b7e:	21848c13          	addi	s8,s1,536
      sleep_prepare(&pi->nwrite);
    80003b82:	21c48b93          	addi	s7,s1,540
    80003b86:	a091                	j	80003bca <pipewrite+0x7e>
      release(&pi->lock);
    80003b88:	8526                	mv	a0,s1
    80003b8a:	0cc020ef          	jal	80005c56 <release>
      return -1;
    80003b8e:	597d                	li	s2,-1
    80003b90:	7b02                	ld	s6,32(sp)
    80003b92:	6be2                	ld	s7,24(sp)
    80003b94:	6c42                	ld	s8,16(sp)
  }
  wakeup(&pi->nread);
  release(&pi->lock);

  return i;
}
    80003b96:	854a                	mv	a0,s2
    80003b98:	60e6                	ld	ra,88(sp)
    80003b9a:	6446                	ld	s0,80(sp)
    80003b9c:	64a6                	ld	s1,72(sp)
    80003b9e:	6906                	ld	s2,64(sp)
    80003ba0:	79e2                	ld	s3,56(sp)
    80003ba2:	7a42                	ld	s4,48(sp)
    80003ba4:	7aa2                	ld	s5,40(sp)
    80003ba6:	6125                	addi	sp,sp,96
    80003ba8:	8082                	ret
      wakeup(&pi->nread);
    80003baa:	8562                	mv	a0,s8
    80003bac:	88ffd0ef          	jal	8000143a <wakeup>
      sleep_prepare(&pi->nwrite);
    80003bb0:	855e                	mv	a0,s7
    80003bb2:	81dfd0ef          	jal	800013ce <sleep_prepare>
      release(&pi->lock);
    80003bb6:	8526                	mv	a0,s1
    80003bb8:	09e020ef          	jal	80005c56 <release>
      sleep();
    80003bbc:	84ffd0ef          	jal	8000140a <sleep>
      acquire(&pi->lock);
    80003bc0:	8526                	mv	a0,s1
    80003bc2:	008020ef          	jal	80005bca <acquire>
  while (i < n) {
    80003bc6:	07495863          	bge	s2,s4,80003c36 <pipewrite+0xea>
    if (pi->readopen == 0 || killed(pr)) {
    80003bca:	2204a783          	lw	a5,544(s1)
    80003bce:	dfcd                	beqz	a5,80003b88 <pipewrite+0x3c>
    80003bd0:	854e                	mv	a0,s3
    80003bd2:	a51fd0ef          	jal	80001622 <killed>
    80003bd6:	f94d                	bnez	a0,80003b88 <pipewrite+0x3c>
    if (pi->nwrite == pi->nread + PIPESIZE) { //DOC: pipewrite-full
    80003bd8:	2184a783          	lw	a5,536(s1)
    80003bdc:	21c4a703          	lw	a4,540(s1)
    80003be0:	2007879b          	addiw	a5,a5,512
    80003be4:	fcf703e3          	beq	a4,a5,80003baa <pipewrite+0x5e>
      if (copyin(pr->pagetable, pr->sz, &ch, addr + i, 1) == -1) {
    80003be8:	4705                	li	a4,1
    80003bea:	015906b3          	add	a3,s2,s5
    80003bee:	faf40613          	addi	a2,s0,-81
    80003bf2:	0489b583          	ld	a1,72(s3)
    80003bf6:	0509b503          	ld	a0,80(s3)
    80003bfa:	ecffc0ef          	jal	80000ac8 <copyin>
    80003bfe:	03650163          	beq	a0,s6,80003c20 <pipewrite+0xd4>
      pi->data[pi->nwrite++ % PIPESIZE] = ch;
    80003c02:	21c4a783          	lw	a5,540(s1)
    80003c06:	0017871b          	addiw	a4,a5,1
    80003c0a:	20e4ae23          	sw	a4,540(s1)
    80003c0e:	1ff7f793          	andi	a5,a5,511
    80003c12:	97a6                	add	a5,a5,s1
    80003c14:	faf44703          	lbu	a4,-81(s0)
    80003c18:	00e78c23          	sb	a4,24(a5)
      i++;
    80003c1c:	2905                	addiw	s2,s2,1
    80003c1e:	b765                	j	80003bc6 <pipewrite+0x7a>
        if (i == 0)
    80003c20:	00090663          	beqz	s2,80003c2c <pipewrite+0xe0>
    80003c24:	7b02                	ld	s6,32(sp)
    80003c26:	6be2                	ld	s7,24(sp)
    80003c28:	6c42                	ld	s8,16(sp)
    80003c2a:	a809                	j	80003c3c <pipewrite+0xf0>
          i = -1;
    80003c2c:	892a                	mv	s2,a0
        break;
    80003c2e:	7b02                	ld	s6,32(sp)
    80003c30:	6be2                	ld	s7,24(sp)
    80003c32:	6c42                	ld	s8,16(sp)
    80003c34:	a021                	j	80003c3c <pipewrite+0xf0>
    80003c36:	7b02                	ld	s6,32(sp)
    80003c38:	6be2                	ld	s7,24(sp)
    80003c3a:	6c42                	ld	s8,16(sp)
  wakeup(&pi->nread);
    80003c3c:	21848513          	addi	a0,s1,536
    80003c40:	ffafd0ef          	jal	8000143a <wakeup>
  release(&pi->lock);
    80003c44:	8526                	mv	a0,s1
    80003c46:	010020ef          	jal	80005c56 <release>
  return i;
    80003c4a:	b7b1                	j	80003b96 <pipewrite+0x4a>
  int i = 0;
    80003c4c:	4901                	li	s2,0
    80003c4e:	b7fd                	j	80003c3c <pipewrite+0xf0>

0000000080003c50 <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    80003c50:	715d                	addi	sp,sp,-80
    80003c52:	e486                	sd	ra,72(sp)
    80003c54:	e0a2                	sd	s0,64(sp)
    80003c56:	fc26                	sd	s1,56(sp)
    80003c58:	f84a                	sd	s2,48(sp)
    80003c5a:	f44e                	sd	s3,40(sp)
    80003c5c:	f052                	sd	s4,32(sp)
    80003c5e:	ec56                	sd	s5,24(sp)
    80003c60:	0880                	addi	s0,sp,80
    80003c62:	84aa                	mv	s1,a0
    80003c64:	89ae                	mv	s3,a1
    80003c66:	8ab2                	mv	s5,a2
  int i;
  struct proc *pr = myproc();
    80003c68:	932fd0ef          	jal	80000d9a <myproc>
    80003c6c:	892a                	mv	s2,a0
  char ch;

  acquire(&pi->lock);
    80003c6e:	8526                	mv	a0,s1
    80003c70:	75b010ef          	jal	80005bca <acquire>
  while (pi->nread == pi->nwrite && pi->writeopen) { //DOC: pipe-empty
    80003c74:	2184a703          	lw	a4,536(s1)
    80003c78:	21c4a783          	lw	a5,540(s1)
    if (killed(pr)) {
      release(&pi->lock);
      return -1;
    }
    sleep_prepare(&pi->nread); //DOC: piperead-sleep
    80003c7c:	21848a13          	addi	s4,s1,536
  while (pi->nread == pi->nwrite && pi->writeopen) { //DOC: pipe-empty
    80003c80:	02f71c63          	bne	a4,a5,80003cb8 <piperead+0x68>
    80003c84:	2244a783          	lw	a5,548(s1)
    80003c88:	cf9d                	beqz	a5,80003cc6 <piperead+0x76>
    if (killed(pr)) {
    80003c8a:	854a                	mv	a0,s2
    80003c8c:	997fd0ef          	jal	80001622 <killed>
    80003c90:	e515                	bnez	a0,80003cbc <piperead+0x6c>
    sleep_prepare(&pi->nread); //DOC: piperead-sleep
    80003c92:	8552                	mv	a0,s4
    80003c94:	f3afd0ef          	jal	800013ce <sleep_prepare>
    release(&pi->lock);
    80003c98:	8526                	mv	a0,s1
    80003c9a:	7bd010ef          	jal	80005c56 <release>
    sleep();
    80003c9e:	f6cfd0ef          	jal	8000140a <sleep>
    acquire(&pi->lock);
    80003ca2:	8526                	mv	a0,s1
    80003ca4:	727010ef          	jal	80005bca <acquire>
  while (pi->nread == pi->nwrite && pi->writeopen) { //DOC: pipe-empty
    80003ca8:	2184a703          	lw	a4,536(s1)
    80003cac:	21c4a783          	lw	a5,540(s1)
    80003cb0:	fcf70ae3          	beq	a4,a5,80003c84 <piperead+0x34>
    80003cb4:	e85a                	sd	s6,16(sp)
    80003cb6:	a809                	j	80003cc8 <piperead+0x78>
    80003cb8:	e85a                	sd	s6,16(sp)
    80003cba:	a039                	j	80003cc8 <piperead+0x78>
      release(&pi->lock);
    80003cbc:	8526                	mv	a0,s1
    80003cbe:	799010ef          	jal	80005c56 <release>
      return -1;
    80003cc2:	5a7d                	li	s4,-1
    80003cc4:	a08d                	j	80003d26 <piperead+0xd6>
    80003cc6:	e85a                	sd	s6,16(sp)
  }
  for (i = 0; i < n; i++) { //DOC: piperead-copy
    80003cc8:	4a01                	li	s4,0
    if (pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread % PIPESIZE];
    if (copyout(pr->pagetable, pr->sz, addr + i, &ch, 1) == -1) {
    80003cca:	5b7d                	li	s6,-1
  for (i = 0; i < n; i++) { //DOC: piperead-copy
    80003ccc:	05505563          	blez	s5,80003d16 <piperead+0xc6>
    if (pi->nread == pi->nwrite)
    80003cd0:	2184a783          	lw	a5,536(s1)
    80003cd4:	21c4a703          	lw	a4,540(s1)
    80003cd8:	02f70f63          	beq	a4,a5,80003d16 <piperead+0xc6>
    ch = pi->data[pi->nread % PIPESIZE];
    80003cdc:	1ff7f793          	andi	a5,a5,511
    80003ce0:	97a6                	add	a5,a5,s1
    80003ce2:	0187c783          	lbu	a5,24(a5)
    80003ce6:	faf40fa3          	sb	a5,-65(s0)
    if (copyout(pr->pagetable, pr->sz, addr + i, &ch, 1) == -1) {
    80003cea:	4705                	li	a4,1
    80003cec:	fbf40693          	addi	a3,s0,-65
    80003cf0:	864e                	mv	a2,s3
    80003cf2:	04893583          	ld	a1,72(s2)
    80003cf6:	05093503          	ld	a0,80(s2)
    80003cfa:	cd3fc0ef          	jal	800009cc <copyout>
    80003cfe:	03650e63          	beq	a0,s6,80003d3a <piperead+0xea>
      if (i == 0)
        i = -1;
      break;
    }
    pi->nread++;
    80003d02:	2184a783          	lw	a5,536(s1)
    80003d06:	2785                	addiw	a5,a5,1
    80003d08:	20f4ac23          	sw	a5,536(s1)
  for (i = 0; i < n; i++) { //DOC: piperead-copy
    80003d0c:	2a05                	addiw	s4,s4,1
    80003d0e:	0985                	addi	s3,s3,1
    80003d10:	fd4a90e3          	bne	s5,s4,80003cd0 <piperead+0x80>
    80003d14:	8a56                	mv	s4,s5
  }
  wakeup(&pi->nwrite); //DOC: piperead-wakeup
    80003d16:	21c48513          	addi	a0,s1,540
    80003d1a:	f20fd0ef          	jal	8000143a <wakeup>
  release(&pi->lock);
    80003d1e:	8526                	mv	a0,s1
    80003d20:	737010ef          	jal	80005c56 <release>
    80003d24:	6b42                	ld	s6,16(sp)
  return i;
}
    80003d26:	8552                	mv	a0,s4
    80003d28:	60a6                	ld	ra,72(sp)
    80003d2a:	6406                	ld	s0,64(sp)
    80003d2c:	74e2                	ld	s1,56(sp)
    80003d2e:	7942                	ld	s2,48(sp)
    80003d30:	79a2                	ld	s3,40(sp)
    80003d32:	7a02                	ld	s4,32(sp)
    80003d34:	6ae2                	ld	s5,24(sp)
    80003d36:	6161                	addi	sp,sp,80
    80003d38:	8082                	ret
      if (i == 0)
    80003d3a:	fc0a1ee3          	bnez	s4,80003d16 <piperead+0xc6>
        i = -1;
    80003d3e:	8a2a                	mv	s4,a0
    80003d40:	bfd9                	j	80003d16 <piperead+0xc6>

0000000080003d42 <flags2perm>:
static int loadseg(pde_t *, uint64, struct inode *, uint, uint);

// map ELF permissions to PTE permission bits.
int
flags2perm(int flags)
{
    80003d42:	1141                	addi	sp,sp,-16
    80003d44:	e422                	sd	s0,8(sp)
    80003d46:	0800                	addi	s0,sp,16
    80003d48:	87aa                	mv	a5,a0
  int perm = 0;
  if (flags & 0x1)
    80003d4a:	8905                	andi	a0,a0,1
    80003d4c:	050e                	slli	a0,a0,0x3
    perm = PTE_X;
  if (flags & 0x2)
    80003d4e:	8b89                	andi	a5,a5,2
    80003d50:	c399                	beqz	a5,80003d56 <flags2perm+0x14>
    perm |= PTE_W;
    80003d52:	00456513          	ori	a0,a0,4
  return perm;
}
    80003d56:	6422                	ld	s0,8(sp)
    80003d58:	0141                	addi	sp,sp,16
    80003d5a:	8082                	ret

0000000080003d5c <kexec>:
//
// the implementation of the exec() system call
//
int
kexec(char *path, char **argv)
{
    80003d5c:	df010113          	addi	sp,sp,-528
    80003d60:	20113423          	sd	ra,520(sp)
    80003d64:	20813023          	sd	s0,512(sp)
    80003d68:	ffa6                	sd	s1,504(sp)
    80003d6a:	fbca                	sd	s2,496(sp)
    80003d6c:	0c00                	addi	s0,sp,528
    80003d6e:	892a                	mv	s2,a0
    80003d70:	dea43c23          	sd	a0,-520(s0)
    80003d74:	e0b43023          	sd	a1,-512(s0)
  uint64 argc, sz = 0, sp, ustack[MAXARG], stackbase;
  struct elfhdr elf;
  struct inode *ip;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  struct proc *p = myproc();
    80003d78:	822fd0ef          	jal	80000d9a <myproc>
    80003d7c:	84aa                	mv	s1,a0

  begin_op();
    80003d7e:	ce2ff0ef          	jal	80003260 <begin_op>

  // Open the executable file.
  if ((ip = namei(path)) == 0) {
    80003d82:	854a                	mv	a0,s2
    80003d84:	b08ff0ef          	jal	8000308c <namei>
    80003d88:	c931                	beqz	a0,80003ddc <kexec+0x80>
    80003d8a:	f3d2                	sd	s4,480(sp)
    80003d8c:	8a2a                	mv	s4,a0
    end_op();
    return -1;
  }
  ilock(ip);
    80003d8e:	a8bfe0ef          	jal	80002818 <ilock>

  // Read the ELF header.
  if (readi(ip, 0, (uint64)&elf, 0, sizeof(elf)) != sizeof(elf))
    80003d92:	04000713          	li	a4,64
    80003d96:	4681                	li	a3,0
    80003d98:	e5040613          	addi	a2,s0,-432
    80003d9c:	4581                	li	a1,0
    80003d9e:	8552                	mv	a0,s4
    80003da0:	e51fe0ef          	jal	80002bf0 <readi>
    80003da4:	04000793          	li	a5,64
    80003da8:	00f51a63          	bne	a0,a5,80003dbc <kexec+0x60>
    goto bad;

  // Is this really an ELF file?
  if (elf.magic != ELF_MAGIC)
    80003dac:	e5042703          	lw	a4,-432(s0)
    80003db0:	464c47b7          	lui	a5,0x464c4
    80003db4:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39b3ba81>
    80003db8:	02f70663          	beq	a4,a5,80003de4 <kexec+0x88>

bad:
  if (pagetable)
    proc_freepagetable(pagetable, sz);
  if (ip) {
    iunlockput(ip);
    80003dbc:	8552                	mv	a0,s4
    80003dbe:	cadfe0ef          	jal	80002a6a <iunlockput>
    end_op();
    80003dc2:	d24ff0ef          	jal	800032e6 <end_op>
  }
  return -1;
    80003dc6:	557d                	li	a0,-1
    80003dc8:	7a1e                	ld	s4,480(sp)
}
    80003dca:	20813083          	ld	ra,520(sp)
    80003dce:	20013403          	ld	s0,512(sp)
    80003dd2:	74fe                	ld	s1,504(sp)
    80003dd4:	795e                	ld	s2,496(sp)
    80003dd6:	21010113          	addi	sp,sp,528
    80003dda:	8082                	ret
    end_op();
    80003ddc:	d0aff0ef          	jal	800032e6 <end_op>
    return -1;
    80003de0:	557d                	li	a0,-1
    80003de2:	b7e5                	j	80003dca <kexec+0x6e>
    80003de4:	ebda                	sd	s6,464(sp)
  if ((pagetable = proc_pagetable(p)) == 0)
    80003de6:	8526                	mv	a0,s1
    80003de8:	8c4fd0ef          	jal	80000eac <proc_pagetable>
    80003dec:	8b2a                	mv	s6,a0
    80003dee:	2c050963          	beqz	a0,800040c0 <kexec+0x364>
    80003df2:	f7ce                	sd	s3,488(sp)
    80003df4:	efd6                	sd	s5,472(sp)
    80003df6:	e7de                	sd	s7,456(sp)
    80003df8:	e3e2                	sd	s8,448(sp)
    80003dfa:	ff66                	sd	s9,440(sp)
    80003dfc:	fb6a                	sd	s10,432(sp)
  for (i = 0, off = elf.phoff; i < elf.phnum; i++, off += sizeof(ph)) {
    80003dfe:	e7042d03          	lw	s10,-400(s0)
    80003e02:	e8845783          	lhu	a5,-376(s0)
    80003e06:	12078863          	beqz	a5,80003f36 <kexec+0x1da>
    80003e0a:	f76e                	sd	s11,424(sp)
  uint64 argc, sz = 0, sp, ustack[MAXARG], stackbase;
    80003e0c:	4901                	li	s2,0
  for (i = 0, off = elf.phoff; i < elf.phnum; i++, off += sizeof(ph)) {
    80003e0e:	4d81                	li	s11,0
    if (ph.vaddr % PGSIZE != 0)
    80003e10:	6c85                	lui	s9,0x1
    80003e12:	fffc8793          	addi	a5,s9,-1 # fff <_entry-0x7ffff001>
    80003e16:	def43823          	sd	a5,-528(s0)

  for (i = 0; i < sz; i += PGSIZE) {
    pa = walkaddr(pagetable, va + i);
    if (pa == 0)
      panic("loadseg: address should exist");
    if (sz - i < PGSIZE)
    80003e1a:	6a85                	lui	s5,0x1
    80003e1c:	a085                	j	80003e7c <kexec+0x120>
      panic("loadseg: address should exist");
    80003e1e:	00003517          	auipc	a0,0x3
    80003e22:	76250513          	addi	a0,a0,1890 # 80007580 <etext+0x580>
    80003e26:	337010ef          	jal	8000595c <panic>
    if (sz - i < PGSIZE)
    80003e2a:	2481                	sext.w	s1,s1
      n = sz - i;
    else
      n = PGSIZE;
    if (readi(ip, 0, (uint64)pa, offset + i, n) != n)
    80003e2c:	8726                	mv	a4,s1
    80003e2e:	012c06bb          	addw	a3,s8,s2
    80003e32:	4581                	li	a1,0
    80003e34:	8552                	mv	a0,s4
    80003e36:	dbbfe0ef          	jal	80002bf0 <readi>
    80003e3a:	2501                	sext.w	a0,a0
    80003e3c:	24a49863          	bne	s1,a0,8000408c <kexec+0x330>
  for (i = 0; i < sz; i += PGSIZE) {
    80003e40:	012a893b          	addw	s2,s5,s2
    80003e44:	03397363          	bgeu	s2,s3,80003e6a <kexec+0x10e>
    pa = walkaddr(pagetable, va + i);
    80003e48:	02091593          	slli	a1,s2,0x20
    80003e4c:	9181                	srli	a1,a1,0x20
    80003e4e:	95de                	add	a1,a1,s7
    80003e50:	855a                	mv	a0,s6
    80003e52:	df2fc0ef          	jal	80000444 <walkaddr>
    80003e56:	862a                	mv	a2,a0
    if (pa == 0)
    80003e58:	d179                	beqz	a0,80003e1e <kexec+0xc2>
    if (sz - i < PGSIZE)
    80003e5a:	412984bb          	subw	s1,s3,s2
    80003e5e:	0004879b          	sext.w	a5,s1
    80003e62:	fcfcf4e3          	bgeu	s9,a5,80003e2a <kexec+0xce>
    80003e66:	84d6                	mv	s1,s5
    80003e68:	b7c9                	j	80003e2a <kexec+0xce>
    sz = sz1;
    80003e6a:	e0843903          	ld	s2,-504(s0)
  for (i = 0, off = elf.phoff; i < elf.phnum; i++, off += sizeof(ph)) {
    80003e6e:	2d85                	addiw	s11,s11,1
    80003e70:	038d0d1b          	addiw	s10,s10,56
    80003e74:	e8845783          	lhu	a5,-376(s0)
    80003e78:	08fdd063          	bge	s11,a5,80003ef8 <kexec+0x19c>
    if (readi(ip, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80003e7c:	2d01                	sext.w	s10,s10
    80003e7e:	03800713          	li	a4,56
    80003e82:	86ea                	mv	a3,s10
    80003e84:	e1840613          	addi	a2,s0,-488
    80003e88:	4581                	li	a1,0
    80003e8a:	8552                	mv	a0,s4
    80003e8c:	d65fe0ef          	jal	80002bf0 <readi>
    80003e90:	03800793          	li	a5,56
    80003e94:	1cf51463          	bne	a0,a5,8000405c <kexec+0x300>
    if (ph.type != ELF_PROG_LOAD)
    80003e98:	e1842783          	lw	a5,-488(s0)
    80003e9c:	4705                	li	a4,1
    80003e9e:	fce798e3          	bne	a5,a4,80003e6e <kexec+0x112>
    if (ph.memsz < ph.filesz)
    80003ea2:	e4043483          	ld	s1,-448(s0)
    80003ea6:	e3843783          	ld	a5,-456(s0)
    80003eaa:	1af4ed63          	bltu	s1,a5,80004064 <kexec+0x308>
    if (ph.vaddr + ph.memsz < ph.vaddr)
    80003eae:	e2843783          	ld	a5,-472(s0)
    80003eb2:	94be                	add	s1,s1,a5
    80003eb4:	1af4ec63          	bltu	s1,a5,8000406c <kexec+0x310>
    if (ph.vaddr % PGSIZE != 0)
    80003eb8:	df043703          	ld	a4,-528(s0)
    80003ebc:	8ff9                	and	a5,a5,a4
    80003ebe:	1a079b63          	bnez	a5,80004074 <kexec+0x318>
    if ((sz1 = uvmalloc(pagetable, sz, ph.vaddr + ph.memsz,
    80003ec2:	e1c42503          	lw	a0,-484(s0)
    80003ec6:	e7dff0ef          	jal	80003d42 <flags2perm>
    80003eca:	86aa                	mv	a3,a0
    80003ecc:	8626                	mv	a2,s1
    80003ece:	85ca                	mv	a1,s2
    80003ed0:	855a                	mv	a0,s6
    80003ed2:	867fc0ef          	jal	80000738 <uvmalloc>
    80003ed6:	e0a43423          	sd	a0,-504(s0)
    80003eda:	1a050163          	beqz	a0,8000407c <kexec+0x320>
    if (loadseg(pagetable, ph.vaddr, ip, ph.off, ph.filesz) < 0)
    80003ede:	e2843b83          	ld	s7,-472(s0)
    80003ee2:	e2042c03          	lw	s8,-480(s0)
    80003ee6:	e3842983          	lw	s3,-456(s0)
  for (i = 0; i < sz; i += PGSIZE) {
    80003eea:	00098463          	beqz	s3,80003ef2 <kexec+0x196>
    80003eee:	4901                	li	s2,0
    80003ef0:	bfa1                	j	80003e48 <kexec+0xec>
    sz = sz1;
    80003ef2:	e0843903          	ld	s2,-504(s0)
    80003ef6:	bfa5                	j	80003e6e <kexec+0x112>
    80003ef8:	7dba                	ld	s11,424(sp)
  iunlockput(ip);
    80003efa:	8552                	mv	a0,s4
    80003efc:	b6ffe0ef          	jal	80002a6a <iunlockput>
  end_op();
    80003f00:	be6ff0ef          	jal	800032e6 <end_op>
  p = myproc();
    80003f04:	e97fc0ef          	jal	80000d9a <myproc>
    80003f08:	89aa                	mv	s3,a0
  uint64 oldsz = p->sz;
    80003f0a:	04853a03          	ld	s4,72(a0)
  sz = PGROUNDUP(sz);
    80003f0e:	6b85                	lui	s7,0x1
    80003f10:	1bfd                	addi	s7,s7,-1 # fff <_entry-0x7ffff001>
    80003f12:	9bca                	add	s7,s7,s2
    80003f14:	77fd                	lui	a5,0xfffff
    80003f16:	00fbfbb3          	and	s7,s7,a5
  if ((sz1 = uvmalloc(pagetable, sz, sz + (USERSTACK + 1) * PGSIZE, PTE_W)) ==
    80003f1a:	4691                	li	a3,4
    80003f1c:	6609                	lui	a2,0x2
    80003f1e:	965e                	add	a2,a2,s7
    80003f20:	85de                	mv	a1,s7
    80003f22:	855a                	mv	a0,s6
    80003f24:	815fc0ef          	jal	80000738 <uvmalloc>
    80003f28:	e0a43423          	sd	a0,-504(s0)
    80003f2c:	e519                	bnez	a0,80003f3a <kexec+0x1de>
  if (pagetable)
    80003f2e:	e1743423          	sd	s7,-504(s0)
    80003f32:	4a01                	li	s4,0
    80003f34:	aaa9                	j	8000408e <kexec+0x332>
  uint64 argc, sz = 0, sp, ustack[MAXARG], stackbase;
    80003f36:	4901                	li	s2,0
    80003f38:	b7c9                	j	80003efa <kexec+0x19e>
  uvmclear(pagetable, sz - (USERSTACK + 1) * PGSIZE);
    80003f3a:	75f9                	lui	a1,0xffffe
    80003f3c:	8baa                	mv	s7,a0
    80003f3e:	95aa                	add	a1,a1,a0
    80003f40:	855a                	mv	a0,s6
    80003f42:	9c5fc0ef          	jal	80000906 <uvmclear>
  stackbase = sp - USERSTACK * PGSIZE;
    80003f46:	7afd                	lui	s5,0xfffff
    80003f48:	9ade                	add	s5,s5,s7
  for (argc = 0; argv[argc]; argc++) {
    80003f4a:	e0043783          	ld	a5,-512(s0)
    80003f4e:	6388                	ld	a0,0(a5)
    80003f50:	c15d                	beqz	a0,80003ff6 <kexec+0x29a>
    80003f52:	e9040913          	addi	s2,s0,-368
    80003f56:	4481                	li	s1,0
    sp -= strlen(argv[argc]) + 1;
    80003f58:	b4cfc0ef          	jal	800002a4 <strlen>
    80003f5c:	0015079b          	addiw	a5,a0,1
    80003f60:	40fb87b3          	sub	a5,s7,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    80003f64:	ff07fb93          	andi	s7,a5,-16
    if (sp < stackbase)
    80003f68:	115bee63          	bltu	s7,s5,80004084 <kexec+0x328>
    if (copyout(pagetable, sz, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    80003f6c:	e0043c83          	ld	s9,-512(s0)
    80003f70:	000cbc03          	ld	s8,0(s9)
    80003f74:	8562                	mv	a0,s8
    80003f76:	b2efc0ef          	jal	800002a4 <strlen>
    80003f7a:	0015071b          	addiw	a4,a0,1
    80003f7e:	86e2                	mv	a3,s8
    80003f80:	865e                	mv	a2,s7
    80003f82:	e0843583          	ld	a1,-504(s0)
    80003f86:	855a                	mv	a0,s6
    80003f88:	a45fc0ef          	jal	800009cc <copyout>
    80003f8c:	0e054e63          	bltz	a0,80004088 <kexec+0x32c>
    ustack[argc] = sp;
    80003f90:	01793023          	sd	s7,0(s2)
  for (argc = 0; argv[argc]; argc++) {
    80003f94:	0485                	addi	s1,s1,1
    80003f96:	008c8793          	addi	a5,s9,8
    80003f9a:	e0f43023          	sd	a5,-512(s0)
    80003f9e:	008cb503          	ld	a0,8(s9)
    80003fa2:	0921                	addi	s2,s2,8
    80003fa4:	f955                	bnez	a0,80003f58 <kexec+0x1fc>
  ustack[argc] = 0;
    80003fa6:	00349793          	slli	a5,s1,0x3
    80003faa:	f9078793          	addi	a5,a5,-112 # ffffffffffffef90 <end+0xffffffff7ffd9790>
    80003fae:	97a2                	add	a5,a5,s0
    80003fb0:	f007b023          	sd	zero,-256(a5)
  sp -= (argc + 1) * sizeof(uint64);
    80003fb4:	00148713          	addi	a4,s1,1
    80003fb8:	070e                	slli	a4,a4,0x3
    80003fba:	40eb8933          	sub	s2,s7,a4
  sp -= sp % 16;
    80003fbe:	ff097913          	andi	s2,s2,-16
  sz = sz1;
    80003fc2:	e0843583          	ld	a1,-504(s0)
    80003fc6:	8bae                	mv	s7,a1
  if (sp < stackbase)
    80003fc8:	f75963e3          	bltu	s2,s5,80003f2e <kexec+0x1d2>
  if (copyout(pagetable, sz, sp, (char *)ustack, (argc + 1) * sizeof(uint64)) <
    80003fcc:	e9040693          	addi	a3,s0,-368
    80003fd0:	864a                	mv	a2,s2
    80003fd2:	855a                	mv	a0,s6
    80003fd4:	9f9fc0ef          	jal	800009cc <copyout>
    80003fd8:	0e054663          	bltz	a0,800040c4 <kexec+0x368>
  p->trapframe->a1 = sp;
    80003fdc:	0589b783          	ld	a5,88(s3)
    80003fe0:	0727bc23          	sd	s2,120(a5)
  for (last = s = path; *s; s++)
    80003fe4:	df843783          	ld	a5,-520(s0)
    80003fe8:	0007c703          	lbu	a4,0(a5)
    80003fec:	c315                	beqz	a4,80004010 <kexec+0x2b4>
    80003fee:	0785                	addi	a5,a5,1
    if (*s == '/')
    80003ff0:	02f00693          	li	a3,47
    80003ff4:	a809                	j	80004006 <kexec+0x2aa>
  sp = sz;
    80003ff6:	e0843b83          	ld	s7,-504(s0)
  for (argc = 0; argv[argc]; argc++) {
    80003ffa:	4481                	li	s1,0
    80003ffc:	b76d                	j	80003fa6 <kexec+0x24a>
  for (last = s = path; *s; s++)
    80003ffe:	0785                	addi	a5,a5,1
    80004000:	fff7c703          	lbu	a4,-1(a5)
    80004004:	c711                	beqz	a4,80004010 <kexec+0x2b4>
    if (*s == '/')
    80004006:	fed71ce3          	bne	a4,a3,80003ffe <kexec+0x2a2>
      last = s + 1;
    8000400a:	def43c23          	sd	a5,-520(s0)
    8000400e:	bfc5                	j	80003ffe <kexec+0x2a2>
  safestrcpy(p->name, last, sizeof(p->name));
    80004010:	4641                	li	a2,16
    80004012:	df843583          	ld	a1,-520(s0)
    80004016:	1dc98513          	addi	a0,s3,476
    8000401a:	a58fc0ef          	jal	80000272 <safestrcpy>
  oldpagetable = p->pagetable;
    8000401e:	0509b503          	ld	a0,80(s3)
  p->pagetable = pagetable;
    80004022:	0569b823          	sd	s6,80(s3)
  p->sz = sz;
    80004026:	e0843783          	ld	a5,-504(s0)
    8000402a:	04f9b423          	sd	a5,72(s3)
  p->trapframe->epc = elf.entry; // initial program counter = ulib.c:start()
    8000402e:	0589b783          	ld	a5,88(s3)
    80004032:	e6843703          	ld	a4,-408(s0)
    80004036:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp;         // initial stack pointer
    80004038:	0589b783          	ld	a5,88(s3)
    8000403c:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    80004040:	85d2                	mv	a1,s4
    80004042:	eeffc0ef          	jal	80000f30 <proc_freepagetable>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    80004046:	0004851b          	sext.w	a0,s1
    8000404a:	79be                	ld	s3,488(sp)
    8000404c:	7a1e                	ld	s4,480(sp)
    8000404e:	6afe                	ld	s5,472(sp)
    80004050:	6b5e                	ld	s6,464(sp)
    80004052:	6bbe                	ld	s7,456(sp)
    80004054:	6c1e                	ld	s8,448(sp)
    80004056:	7cfa                	ld	s9,440(sp)
    80004058:	7d5a                	ld	s10,432(sp)
    8000405a:	bb85                	j	80003dca <kexec+0x6e>
    8000405c:	e1243423          	sd	s2,-504(s0)
    80004060:	7dba                	ld	s11,424(sp)
    80004062:	a035                	j	8000408e <kexec+0x332>
    80004064:	e1243423          	sd	s2,-504(s0)
    80004068:	7dba                	ld	s11,424(sp)
    8000406a:	a015                	j	8000408e <kexec+0x332>
    8000406c:	e1243423          	sd	s2,-504(s0)
    80004070:	7dba                	ld	s11,424(sp)
    80004072:	a831                	j	8000408e <kexec+0x332>
    80004074:	e1243423          	sd	s2,-504(s0)
    80004078:	7dba                	ld	s11,424(sp)
    8000407a:	a811                	j	8000408e <kexec+0x332>
    8000407c:	e1243423          	sd	s2,-504(s0)
    80004080:	7dba                	ld	s11,424(sp)
    80004082:	a031                	j	8000408e <kexec+0x332>
  ip = 0;
    80004084:	4a01                	li	s4,0
    80004086:	a021                	j	8000408e <kexec+0x332>
    80004088:	4a01                	li	s4,0
  if (pagetable)
    8000408a:	a011                	j	8000408e <kexec+0x332>
    8000408c:	7dba                	ld	s11,424(sp)
    proc_freepagetable(pagetable, sz);
    8000408e:	e0843583          	ld	a1,-504(s0)
    80004092:	855a                	mv	a0,s6
    80004094:	e9dfc0ef          	jal	80000f30 <proc_freepagetable>
  return -1;
    80004098:	557d                	li	a0,-1
  if (ip) {
    8000409a:	000a1b63          	bnez	s4,800040b0 <kexec+0x354>
    8000409e:	79be                	ld	s3,488(sp)
    800040a0:	7a1e                	ld	s4,480(sp)
    800040a2:	6afe                	ld	s5,472(sp)
    800040a4:	6b5e                	ld	s6,464(sp)
    800040a6:	6bbe                	ld	s7,456(sp)
    800040a8:	6c1e                	ld	s8,448(sp)
    800040aa:	7cfa                	ld	s9,440(sp)
    800040ac:	7d5a                	ld	s10,432(sp)
    800040ae:	bb31                	j	80003dca <kexec+0x6e>
    800040b0:	79be                	ld	s3,488(sp)
    800040b2:	6afe                	ld	s5,472(sp)
    800040b4:	6b5e                	ld	s6,464(sp)
    800040b6:	6bbe                	ld	s7,456(sp)
    800040b8:	6c1e                	ld	s8,448(sp)
    800040ba:	7cfa                	ld	s9,440(sp)
    800040bc:	7d5a                	ld	s10,432(sp)
    800040be:	b9fd                	j	80003dbc <kexec+0x60>
    800040c0:	6b5e                	ld	s6,464(sp)
    800040c2:	b9ed                	j	80003dbc <kexec+0x60>
  sz = sz1;
    800040c4:	e0843b83          	ld	s7,-504(s0)
    800040c8:	b59d                	j	80003f2e <kexec+0x1d2>

00000000800040ca <argfd>:

// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    800040ca:	7179                	addi	sp,sp,-48
    800040cc:	f406                	sd	ra,40(sp)
    800040ce:	f022                	sd	s0,32(sp)
    800040d0:	ec26                	sd	s1,24(sp)
    800040d2:	e84a                	sd	s2,16(sp)
    800040d4:	1800                	addi	s0,sp,48
    800040d6:	892e                	mv	s2,a1
    800040d8:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  argint(n, &fd);
    800040da:	fdc40593          	addi	a1,s0,-36
    800040de:	c21fd0ef          	jal	80001cfe <argint>
  if (fd < 0 || fd >= NOFILE || (f = myproc()->ofile[fd]) == 0)
    800040e2:	fdc42703          	lw	a4,-36(s0)
    800040e6:	47bd                	li	a5,15
    800040e8:	02e7e963          	bltu	a5,a4,8000411a <argfd+0x50>
    800040ec:	caffc0ef          	jal	80000d9a <myproc>
    800040f0:	fdc42703          	lw	a4,-36(s0)
    800040f4:	01a70793          	addi	a5,a4,26
    800040f8:	078e                	slli	a5,a5,0x3
    800040fa:	953e                	add	a0,a0,a5
    800040fc:	611c                	ld	a5,0(a0)
    800040fe:	c385                	beqz	a5,8000411e <argfd+0x54>
    return -1;
  if (pfd)
    80004100:	00090463          	beqz	s2,80004108 <argfd+0x3e>
    *pfd = fd;
    80004104:	00e92023          	sw	a4,0(s2)
  if (pf)
    *pf = f;
  return 0;
    80004108:	4501                	li	a0,0
  if (pf)
    8000410a:	c091                	beqz	s1,8000410e <argfd+0x44>
    *pf = f;
    8000410c:	e09c                	sd	a5,0(s1)
}
    8000410e:	70a2                	ld	ra,40(sp)
    80004110:	7402                	ld	s0,32(sp)
    80004112:	64e2                	ld	s1,24(sp)
    80004114:	6942                	ld	s2,16(sp)
    80004116:	6145                	addi	sp,sp,48
    80004118:	8082                	ret
    return -1;
    8000411a:	557d                	li	a0,-1
    8000411c:	bfcd                	j	8000410e <argfd+0x44>
    8000411e:	557d                	li	a0,-1
    80004120:	b7fd                	j	8000410e <argfd+0x44>

0000000080004122 <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    80004122:	1101                	addi	sp,sp,-32
    80004124:	ec06                	sd	ra,24(sp)
    80004126:	e822                	sd	s0,16(sp)
    80004128:	e426                	sd	s1,8(sp)
    8000412a:	1000                	addi	s0,sp,32
    8000412c:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    8000412e:	c6dfc0ef          	jal	80000d9a <myproc>
    80004132:	862a                	mv	a2,a0

  for (fd = 0; fd < NOFILE; fd++) {
    80004134:	0d050793          	addi	a5,a0,208
    80004138:	4501                	li	a0,0
    8000413a:	46c1                	li	a3,16
    if (p->ofile[fd] == 0) {
    8000413c:	6398                	ld	a4,0(a5)
    8000413e:	cb19                	beqz	a4,80004154 <fdalloc+0x32>
  for (fd = 0; fd < NOFILE; fd++) {
    80004140:	2505                	addiw	a0,a0,1
    80004142:	07a1                	addi	a5,a5,8
    80004144:	fed51ce3          	bne	a0,a3,8000413c <fdalloc+0x1a>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    80004148:	557d                	li	a0,-1
}
    8000414a:	60e2                	ld	ra,24(sp)
    8000414c:	6442                	ld	s0,16(sp)
    8000414e:	64a2                	ld	s1,8(sp)
    80004150:	6105                	addi	sp,sp,32
    80004152:	8082                	ret
      p->ofile[fd] = f;
    80004154:	01a50793          	addi	a5,a0,26
    80004158:	078e                	slli	a5,a5,0x3
    8000415a:	963e                	add	a2,a2,a5
    8000415c:	e204                	sd	s1,0(a2)
      return fd;
    8000415e:	b7f5                	j	8000414a <fdalloc+0x28>

0000000080004160 <create>:
  return -1;
}

static struct inode *
create(char *path, short type, short major, short minor)
{
    80004160:	715d                	addi	sp,sp,-80
    80004162:	e486                	sd	ra,72(sp)
    80004164:	e0a2                	sd	s0,64(sp)
    80004166:	fc26                	sd	s1,56(sp)
    80004168:	f84a                	sd	s2,48(sp)
    8000416a:	f44e                	sd	s3,40(sp)
    8000416c:	f052                	sd	s4,32(sp)
    8000416e:	ec56                	sd	s5,24(sp)
    80004170:	0880                	addi	s0,sp,80
    80004172:	892e                	mv	s2,a1
    80004174:	89b2                	mv	s3,a2
    80004176:	8a36                	mv	s4,a3
  struct inode *ip, *dp;
  char name[DIRSIZ];

  if ((dp = nameiparent(path, name)) == 0)
    80004178:	fb040593          	addi	a1,s0,-80
    8000417c:	f2bfe0ef          	jal	800030a6 <nameiparent>
    80004180:	8aaa                	mv	s5,a0
    80004182:	cd45                	beqz	a0,8000423a <create+0xda>
    return 0;

  ilock(dp);
    80004184:	e94fe0ef          	jal	80002818 <ilock>

  if (dp->nlink == 0) {
    80004188:	04aa9783          	lh	a5,74(s5) # fffffffffffff04a <end+0xffffffff7ffd984a>
    8000418c:	cf8d                	beqz	a5,800041c6 <create+0x66>
    iunlockput(dp);
    return 0;
  }

  // a new directory's ".." would push dp->nlink past its maximum
  if (type == T_DIR && dp->nlink >= NLINK_MAX) {
    8000418e:	4705                	li	a4,1
    80004190:	04e91563          	bne	s2,a4,800041da <create+0x7a>
    80004194:	6721                	lui	a4,0x8
    80004196:	177d                	addi	a4,a4,-1 # 7fff <_entry-0x7fff8001>
    80004198:	02e78c63          	beq	a5,a4,800041d0 <create+0x70>
    iunlockput(dp);
    return 0;
  }

  if ((ip = dirlookup(dp, name, 0)) != 0) {
    8000419c:	4601                	li	a2,0
    8000419e:	fb040593          	addi	a1,s0,-80
    800041a2:	8556                	mv	a0,s5
    800041a4:	c73fe0ef          	jal	80002e16 <dirlookup>
    800041a8:	84aa                	mv	s1,a0
    800041aa:	e951                	bnez	a0,8000423e <create+0xde>
      return ip;
    iunlockput(ip);
    return 0;
  }

  if ((ip = ialloc(dp->dev, type)) == 0) {
    800041ac:	85ca                	mv	a1,s2
    800041ae:	000aa503          	lw	a0,0(s5)
    800041b2:	cf6fe0ef          	jal	800026a8 <ialloc>
    800041b6:	84aa                	mv	s1,a0
    800041b8:	0c051e63          	bnez	a0,80004294 <create+0x134>
    iunlockput(dp);
    800041bc:	8556                	mv	a0,s5
    800041be:	8adfe0ef          	jal	80002a6a <iunlockput>
    return 0;
    800041c2:	4481                	li	s1,0
    800041c4:	a0a1                	j	8000420c <create+0xac>
    iunlockput(dp);
    800041c6:	8556                	mv	a0,s5
    800041c8:	8a3fe0ef          	jal	80002a6a <iunlockput>
    return 0;
    800041cc:	4481                	li	s1,0
    800041ce:	a83d                	j	8000420c <create+0xac>
    iunlockput(dp);
    800041d0:	8556                	mv	a0,s5
    800041d2:	899fe0ef          	jal	80002a6a <iunlockput>
    return 0;
    800041d6:	4481                	li	s1,0
    800041d8:	a815                	j	8000420c <create+0xac>
  if ((ip = dirlookup(dp, name, 0)) != 0) {
    800041da:	4601                	li	a2,0
    800041dc:	fb040593          	addi	a1,s0,-80
    800041e0:	8556                	mv	a0,s5
    800041e2:	c35fe0ef          	jal	80002e16 <dirlookup>
    800041e6:	84aa                	mv	s1,a0
    800041e8:	c535                	beqz	a0,80004254 <create+0xf4>
    iunlockput(dp);
    800041ea:	8556                	mv	a0,s5
    800041ec:	87ffe0ef          	jal	80002a6a <iunlockput>
    ilock(ip);
    800041f0:	8526                	mv	a0,s1
    800041f2:	e26fe0ef          	jal	80002818 <ilock>
    if (type == T_FILE && (ip->type == T_FILE || ip->type == T_DEVICE))
    800041f6:	4789                	li	a5,2
    800041f8:	04f91963          	bne	s2,a5,8000424a <create+0xea>
    800041fc:	0444d783          	lhu	a5,68(s1)
    80004200:	37f9                	addiw	a5,a5,-2
    80004202:	17c2                	slli	a5,a5,0x30
    80004204:	93c1                	srli	a5,a5,0x30
    80004206:	4705                	li	a4,1
    80004208:	04f76163          	bltu	a4,a5,8000424a <create+0xea>
  ip->nlink = 0;
  iupdate(ip);
  iunlockput(ip);
  iunlockput(dp);
  return 0;
}
    8000420c:	8526                	mv	a0,s1
    8000420e:	60a6                	ld	ra,72(sp)
    80004210:	6406                	ld	s0,64(sp)
    80004212:	74e2                	ld	s1,56(sp)
    80004214:	7942                	ld	s2,48(sp)
    80004216:	79a2                	ld	s3,40(sp)
    80004218:	7a02                	ld	s4,32(sp)
    8000421a:	6ae2                	ld	s5,24(sp)
    8000421c:	6161                	addi	sp,sp,80
    8000421e:	8082                	ret
  ip->nlink = 0;
    80004220:	04049523          	sh	zero,74(s1)
  iupdate(ip);
    80004224:	8526                	mv	a0,s1
    80004226:	d3efe0ef          	jal	80002764 <iupdate>
  iunlockput(ip);
    8000422a:	8526                	mv	a0,s1
    8000422c:	83ffe0ef          	jal	80002a6a <iunlockput>
  iunlockput(dp);
    80004230:	8556                	mv	a0,s5
    80004232:	839fe0ef          	jal	80002a6a <iunlockput>
  return 0;
    80004236:	4481                	li	s1,0
    80004238:	bfd1                	j	8000420c <create+0xac>
    return 0;
    8000423a:	84aa                	mv	s1,a0
    8000423c:	bfc1                	j	8000420c <create+0xac>
    iunlockput(dp);
    8000423e:	8556                	mv	a0,s5
    80004240:	82bfe0ef          	jal	80002a6a <iunlockput>
    ilock(ip);
    80004244:	8526                	mv	a0,s1
    80004246:	dd2fe0ef          	jal	80002818 <ilock>
    iunlockput(ip);
    8000424a:	8526                	mv	a0,s1
    8000424c:	81ffe0ef          	jal	80002a6a <iunlockput>
    return 0;
    80004250:	4481                	li	s1,0
    80004252:	bf6d                	j	8000420c <create+0xac>
  if ((ip = ialloc(dp->dev, type)) == 0) {
    80004254:	85ca                	mv	a1,s2
    80004256:	000aa503          	lw	a0,0(s5)
    8000425a:	c4efe0ef          	jal	800026a8 <ialloc>
    8000425e:	84aa                	mv	s1,a0
    80004260:	dd31                	beqz	a0,800041bc <create+0x5c>
  ilock(ip);
    80004262:	8526                	mv	a0,s1
    80004264:	db4fe0ef          	jal	80002818 <ilock>
  ip->major = major;
    80004268:	05349323          	sh	s3,70(s1)
  ip->minor = minor;
    8000426c:	05449423          	sh	s4,72(s1)
  ip->nlink = 1;
    80004270:	4785                	li	a5,1
    80004272:	04f49523          	sh	a5,74(s1)
  iupdate(ip);
    80004276:	8526                	mv	a0,s1
    80004278:	cecfe0ef          	jal	80002764 <iupdate>
  if (dirlink(dp, name, ip->inum) < 0)
    8000427c:	40d0                	lw	a2,4(s1)
    8000427e:	fb040593          	addi	a1,s0,-80
    80004282:	8556                	mv	a0,s5
    80004284:	d6ffe0ef          	jal	80002ff2 <dirlink>
    80004288:	f8054ce3          	bltz	a0,80004220 <create+0xc0>
  iunlockput(dp);
    8000428c:	8556                	mv	a0,s5
    8000428e:	fdcfe0ef          	jal	80002a6a <iunlockput>
  return ip;
    80004292:	bfad                	j	8000420c <create+0xac>
  ilock(ip);
    80004294:	8526                	mv	a0,s1
    80004296:	d82fe0ef          	jal	80002818 <ilock>
  ip->major = major;
    8000429a:	05349323          	sh	s3,70(s1)
  ip->minor = minor;
    8000429e:	05449423          	sh	s4,72(s1)
  ip->nlink = 1;
    800042a2:	4785                	li	a5,1
    800042a4:	04f49523          	sh	a5,74(s1)
  iupdate(ip);
    800042a8:	8526                	mv	a0,s1
    800042aa:	cbafe0ef          	jal	80002764 <iupdate>
    if (dirlink(ip, ".", ip->inum) < 0 || dirlink(ip, "..", dp->inum) < 0)
    800042ae:	40d0                	lw	a2,4(s1)
    800042b0:	00003597          	auipc	a1,0x3
    800042b4:	2f858593          	addi	a1,a1,760 # 800075a8 <etext+0x5a8>
    800042b8:	8526                	mv	a0,s1
    800042ba:	d39fe0ef          	jal	80002ff2 <dirlink>
    800042be:	f60541e3          	bltz	a0,80004220 <create+0xc0>
    800042c2:	004aa603          	lw	a2,4(s5)
    800042c6:	00003597          	auipc	a1,0x3
    800042ca:	2da58593          	addi	a1,a1,730 # 800075a0 <etext+0x5a0>
    800042ce:	8526                	mv	a0,s1
    800042d0:	d23fe0ef          	jal	80002ff2 <dirlink>
    800042d4:	f40546e3          	bltz	a0,80004220 <create+0xc0>
  if (dirlink(dp, name, ip->inum) < 0)
    800042d8:	40d0                	lw	a2,4(s1)
    800042da:	fb040593          	addi	a1,s0,-80
    800042de:	8556                	mv	a0,s5
    800042e0:	d13fe0ef          	jal	80002ff2 <dirlink>
    800042e4:	f2054ee3          	bltz	a0,80004220 <create+0xc0>
    dp->nlink++; // for ".."
    800042e8:	04aad783          	lhu	a5,74(s5)
    800042ec:	2785                	addiw	a5,a5,1
    800042ee:	04fa9523          	sh	a5,74(s5)
    iupdate(dp);
    800042f2:	8556                	mv	a0,s5
    800042f4:	c70fe0ef          	jal	80002764 <iupdate>
    800042f8:	bf51                	j	8000428c <create+0x12c>

00000000800042fa <sys_dup>:
{
    800042fa:	7179                	addi	sp,sp,-48
    800042fc:	f406                	sd	ra,40(sp)
    800042fe:	f022                	sd	s0,32(sp)
    80004300:	1800                	addi	s0,sp,48
  if (argfd(0, 0, &f) < 0)
    80004302:	fd840613          	addi	a2,s0,-40
    80004306:	4581                	li	a1,0
    80004308:	4501                	li	a0,0
    8000430a:	dc1ff0ef          	jal	800040ca <argfd>
    return -1;
    8000430e:	57fd                	li	a5,-1
  if (argfd(0, 0, &f) < 0)
    80004310:	02054363          	bltz	a0,80004336 <sys_dup+0x3c>
    80004314:	ec26                	sd	s1,24(sp)
    80004316:	e84a                	sd	s2,16(sp)
  if ((fd = fdalloc(f)) < 0)
    80004318:	fd843903          	ld	s2,-40(s0)
    8000431c:	854a                	mv	a0,s2
    8000431e:	e05ff0ef          	jal	80004122 <fdalloc>
    80004322:	84aa                	mv	s1,a0
    return -1;
    80004324:	57fd                	li	a5,-1
  if ((fd = fdalloc(f)) < 0)
    80004326:	00054d63          	bltz	a0,80004340 <sys_dup+0x46>
  filedup(f);
    8000432a:	854a                	mv	a0,s2
    8000432c:	b9aff0ef          	jal	800036c6 <filedup>
  return fd;
    80004330:	87a6                	mv	a5,s1
    80004332:	64e2                	ld	s1,24(sp)
    80004334:	6942                	ld	s2,16(sp)
}
    80004336:	853e                	mv	a0,a5
    80004338:	70a2                	ld	ra,40(sp)
    8000433a:	7402                	ld	s0,32(sp)
    8000433c:	6145                	addi	sp,sp,48
    8000433e:	8082                	ret
    80004340:	64e2                	ld	s1,24(sp)
    80004342:	6942                	ld	s2,16(sp)
    80004344:	bfcd                	j	80004336 <sys_dup+0x3c>

0000000080004346 <sys_read>:
{
    80004346:	7179                	addi	sp,sp,-48
    80004348:	f406                	sd	ra,40(sp)
    8000434a:	f022                	sd	s0,32(sp)
    8000434c:	1800                	addi	s0,sp,48
  argaddr(1, &p);
    8000434e:	fd840593          	addi	a1,s0,-40
    80004352:	4505                	li	a0,1
    80004354:	9c7fd0ef          	jal	80001d1a <argaddr>
  argint(2, &n);
    80004358:	fe440593          	addi	a1,s0,-28
    8000435c:	4509                	li	a0,2
    8000435e:	9a1fd0ef          	jal	80001cfe <argint>
  if (argfd(0, 0, &f) < 0)
    80004362:	fe840613          	addi	a2,s0,-24
    80004366:	4581                	li	a1,0
    80004368:	4501                	li	a0,0
    8000436a:	d61ff0ef          	jal	800040ca <argfd>
    8000436e:	87aa                	mv	a5,a0
    return -1;
    80004370:	557d                	li	a0,-1
  if (argfd(0, 0, &f) < 0)
    80004372:	0007ca63          	bltz	a5,80004386 <sys_read+0x40>
  return fileread(f, p, n);
    80004376:	fe442603          	lw	a2,-28(s0)
    8000437a:	fd843583          	ld	a1,-40(s0)
    8000437e:	fe843503          	ld	a0,-24(s0)
    80004382:	caeff0ef          	jal	80003830 <fileread>
}
    80004386:	70a2                	ld	ra,40(sp)
    80004388:	7402                	ld	s0,32(sp)
    8000438a:	6145                	addi	sp,sp,48
    8000438c:	8082                	ret

000000008000438e <sys_write>:
{
    8000438e:	7179                	addi	sp,sp,-48
    80004390:	f406                	sd	ra,40(sp)
    80004392:	f022                	sd	s0,32(sp)
    80004394:	1800                	addi	s0,sp,48
  argaddr(1, &p);
    80004396:	fd840593          	addi	a1,s0,-40
    8000439a:	4505                	li	a0,1
    8000439c:	97ffd0ef          	jal	80001d1a <argaddr>
  argint(2, &n);
    800043a0:	fe440593          	addi	a1,s0,-28
    800043a4:	4509                	li	a0,2
    800043a6:	959fd0ef          	jal	80001cfe <argint>
  if (argfd(0, 0, &f) < 0)
    800043aa:	fe840613          	addi	a2,s0,-24
    800043ae:	4581                	li	a1,0
    800043b0:	4501                	li	a0,0
    800043b2:	d19ff0ef          	jal	800040ca <argfd>
    800043b6:	87aa                	mv	a5,a0
    return -1;
    800043b8:	557d                	li	a0,-1
  if (argfd(0, 0, &f) < 0)
    800043ba:	0007ca63          	bltz	a5,800043ce <sys_write+0x40>
  return filewrite(f, p, n);
    800043be:	fe442603          	lw	a2,-28(s0)
    800043c2:	fd843583          	ld	a1,-40(s0)
    800043c6:	fe843503          	ld	a0,-24(s0)
    800043ca:	d30ff0ef          	jal	800038fa <filewrite>
}
    800043ce:	70a2                	ld	ra,40(sp)
    800043d0:	7402                	ld	s0,32(sp)
    800043d2:	6145                	addi	sp,sp,48
    800043d4:	8082                	ret

00000000800043d6 <sys_close>:
{
    800043d6:	1101                	addi	sp,sp,-32
    800043d8:	ec06                	sd	ra,24(sp)
    800043da:	e822                	sd	s0,16(sp)
    800043dc:	1000                	addi	s0,sp,32
  if (argfd(0, &fd, &f) < 0)
    800043de:	fe040613          	addi	a2,s0,-32
    800043e2:	fec40593          	addi	a1,s0,-20
    800043e6:	4501                	li	a0,0
    800043e8:	ce3ff0ef          	jal	800040ca <argfd>
    return -1;
    800043ec:	57fd                	li	a5,-1
  if (argfd(0, &fd, &f) < 0)
    800043ee:	02054063          	bltz	a0,8000440e <sys_close+0x38>
  myproc()->ofile[fd] = 0;
    800043f2:	9a9fc0ef          	jal	80000d9a <myproc>
    800043f6:	fec42783          	lw	a5,-20(s0)
    800043fa:	07e9                	addi	a5,a5,26
    800043fc:	078e                	slli	a5,a5,0x3
    800043fe:	953e                	add	a0,a0,a5
    80004400:	00053023          	sd	zero,0(a0)
  fileclose(f);
    80004404:	fe043503          	ld	a0,-32(s0)
    80004408:	b04ff0ef          	jal	8000370c <fileclose>
  return 0;
    8000440c:	4781                	li	a5,0
}
    8000440e:	853e                	mv	a0,a5
    80004410:	60e2                	ld	ra,24(sp)
    80004412:	6442                	ld	s0,16(sp)
    80004414:	6105                	addi	sp,sp,32
    80004416:	8082                	ret

0000000080004418 <sys_fstat>:
{
    80004418:	1101                	addi	sp,sp,-32
    8000441a:	ec06                	sd	ra,24(sp)
    8000441c:	e822                	sd	s0,16(sp)
    8000441e:	1000                	addi	s0,sp,32
  argaddr(1, &st);
    80004420:	fe040593          	addi	a1,s0,-32
    80004424:	4505                	li	a0,1
    80004426:	8f5fd0ef          	jal	80001d1a <argaddr>
  if (argfd(0, 0, &f) < 0)
    8000442a:	fe840613          	addi	a2,s0,-24
    8000442e:	4581                	li	a1,0
    80004430:	4501                	li	a0,0
    80004432:	c99ff0ef          	jal	800040ca <argfd>
    80004436:	87aa                	mv	a5,a0
    return -1;
    80004438:	557d                	li	a0,-1
  if (argfd(0, 0, &f) < 0)
    8000443a:	0007c863          	bltz	a5,8000444a <sys_fstat+0x32>
  return filestat(f, st);
    8000443e:	fe043583          	ld	a1,-32(s0)
    80004442:	fe843503          	ld	a0,-24(s0)
    80004446:	b88ff0ef          	jal	800037ce <filestat>
}
    8000444a:	60e2                	ld	ra,24(sp)
    8000444c:	6442                	ld	s0,16(sp)
    8000444e:	6105                	addi	sp,sp,32
    80004450:	8082                	ret

0000000080004452 <sys_link>:
{
    80004452:	7169                	addi	sp,sp,-304
    80004454:	f606                	sd	ra,296(sp)
    80004456:	f222                	sd	s0,288(sp)
    80004458:	1a00                	addi	s0,sp,304
  if (argstr(0, old, MAXPATH) < 0 || argstr(1, new, MAXPATH) < 0)
    8000445a:	08000613          	li	a2,128
    8000445e:	ed040593          	addi	a1,s0,-304
    80004462:	4501                	li	a0,0
    80004464:	8d3fd0ef          	jal	80001d36 <argstr>
    return -1;
    80004468:	57fd                	li	a5,-1
  if (argstr(0, old, MAXPATH) < 0 || argstr(1, new, MAXPATH) < 0)
    8000446a:	10054163          	bltz	a0,8000456c <sys_link+0x11a>
    8000446e:	08000613          	li	a2,128
    80004472:	f5040593          	addi	a1,s0,-176
    80004476:	4505                	li	a0,1
    80004478:	8bffd0ef          	jal	80001d36 <argstr>
    return -1;
    8000447c:	57fd                	li	a5,-1
  if (argstr(0, old, MAXPATH) < 0 || argstr(1, new, MAXPATH) < 0)
    8000447e:	0e054763          	bltz	a0,8000456c <sys_link+0x11a>
    80004482:	ee26                	sd	s1,280(sp)
  begin_op();
    80004484:	dddfe0ef          	jal	80003260 <begin_op>
  if ((ip = namei(old)) == 0) {
    80004488:	ed040513          	addi	a0,s0,-304
    8000448c:	c01fe0ef          	jal	8000308c <namei>
    80004490:	84aa                	mv	s1,a0
    80004492:	cd35                	beqz	a0,8000450e <sys_link+0xbc>
  ilock(ip);
    80004494:	b84fe0ef          	jal	80002818 <ilock>
  if (ip->type == T_DIR) {
    80004498:	04449703          	lh	a4,68(s1)
    8000449c:	4785                	li	a5,1
    8000449e:	06f70d63          	beq	a4,a5,80004518 <sys_link+0xc6>
  if (ip->nlink >= NLINK_MAX) {
    800044a2:	04a49783          	lh	a5,74(s1)
    800044a6:	6721                	lui	a4,0x8
    800044a8:	177d                	addi	a4,a4,-1 # 7fff <_entry-0x7fff8001>
    800044aa:	06e78f63          	beq	a5,a4,80004528 <sys_link+0xd6>
    800044ae:	ea4a                	sd	s2,272(sp)
  ip->nlink++;
    800044b0:	2785                	addiw	a5,a5,1
    800044b2:	04f49523          	sh	a5,74(s1)
  iupdate(ip);
    800044b6:	8526                	mv	a0,s1
    800044b8:	aacfe0ef          	jal	80002764 <iupdate>
  iunlock(ip);
    800044bc:	8526                	mv	a0,s1
    800044be:	c08fe0ef          	jal	800028c6 <iunlock>
  if ((dp = nameiparent(new, name)) == 0)
    800044c2:	fd040593          	addi	a1,s0,-48
    800044c6:	f5040513          	addi	a0,s0,-176
    800044ca:	bddfe0ef          	jal	800030a6 <nameiparent>
    800044ce:	892a                	mv	s2,a0
    800044d0:	c93d                	beqz	a0,80004546 <sys_link+0xf4>
  ilock(dp);
    800044d2:	b46fe0ef          	jal	80002818 <ilock>
  if (dp->nlink == 0) {
    800044d6:	04a91783          	lh	a5,74(s2)
    800044da:	cfb9                	beqz	a5,80004538 <sys_link+0xe6>
  if (dp->dev != ip->dev || dirlink(dp, name, ip->inum) < 0) {
    800044dc:	00092703          	lw	a4,0(s2)
    800044e0:	409c                	lw	a5,0(s1)
    800044e2:	04f71f63          	bne	a4,a5,80004540 <sys_link+0xee>
    800044e6:	40d0                	lw	a2,4(s1)
    800044e8:	fd040593          	addi	a1,s0,-48
    800044ec:	854a                	mv	a0,s2
    800044ee:	b05fe0ef          	jal	80002ff2 <dirlink>
    800044f2:	04054763          	bltz	a0,80004540 <sys_link+0xee>
  iunlockput(dp);
    800044f6:	854a                	mv	a0,s2
    800044f8:	d72fe0ef          	jal	80002a6a <iunlockput>
  iput(ip);
    800044fc:	8526                	mv	a0,s1
    800044fe:	c9cfe0ef          	jal	8000299a <iput>
  end_op();
    80004502:	de5fe0ef          	jal	800032e6 <end_op>
  return 0;
    80004506:	4781                	li	a5,0
    80004508:	64f2                	ld	s1,280(sp)
    8000450a:	6952                	ld	s2,272(sp)
    8000450c:	a085                	j	8000456c <sys_link+0x11a>
    end_op();
    8000450e:	dd9fe0ef          	jal	800032e6 <end_op>
    return -1;
    80004512:	57fd                	li	a5,-1
    80004514:	64f2                	ld	s1,280(sp)
    80004516:	a899                	j	8000456c <sys_link+0x11a>
    iunlockput(ip);
    80004518:	8526                	mv	a0,s1
    8000451a:	d50fe0ef          	jal	80002a6a <iunlockput>
    end_op();
    8000451e:	dc9fe0ef          	jal	800032e6 <end_op>
    return -1;
    80004522:	57fd                	li	a5,-1
    80004524:	64f2                	ld	s1,280(sp)
    80004526:	a099                	j	8000456c <sys_link+0x11a>
    iunlockput(ip);
    80004528:	8526                	mv	a0,s1
    8000452a:	d40fe0ef          	jal	80002a6a <iunlockput>
    end_op();
    8000452e:	db9fe0ef          	jal	800032e6 <end_op>
    return -1;
    80004532:	57fd                	li	a5,-1
    80004534:	64f2                	ld	s1,280(sp)
    80004536:	a81d                	j	8000456c <sys_link+0x11a>
    iunlockput(dp);
    80004538:	854a                	mv	a0,s2
    8000453a:	d30fe0ef          	jal	80002a6a <iunlockput>
    goto bad;
    8000453e:	a021                	j	80004546 <sys_link+0xf4>
    iunlockput(dp);
    80004540:	854a                	mv	a0,s2
    80004542:	d28fe0ef          	jal	80002a6a <iunlockput>
  ilock(ip);
    80004546:	8526                	mv	a0,s1
    80004548:	ad0fe0ef          	jal	80002818 <ilock>
  ip->nlink--;
    8000454c:	04a4d783          	lhu	a5,74(s1)
    80004550:	37fd                	addiw	a5,a5,-1
    80004552:	04f49523          	sh	a5,74(s1)
  iupdate(ip);
    80004556:	8526                	mv	a0,s1
    80004558:	a0cfe0ef          	jal	80002764 <iupdate>
  iunlockput(ip);
    8000455c:	8526                	mv	a0,s1
    8000455e:	d0cfe0ef          	jal	80002a6a <iunlockput>
  end_op();
    80004562:	d85fe0ef          	jal	800032e6 <end_op>
  return -1;
    80004566:	57fd                	li	a5,-1
    80004568:	64f2                	ld	s1,280(sp)
    8000456a:	6952                	ld	s2,272(sp)
}
    8000456c:	853e                	mv	a0,a5
    8000456e:	70b2                	ld	ra,296(sp)
    80004570:	7412                	ld	s0,288(sp)
    80004572:	6155                	addi	sp,sp,304
    80004574:	8082                	ret

0000000080004576 <sys_unlink>:
{
    80004576:	7151                	addi	sp,sp,-240
    80004578:	f586                	sd	ra,232(sp)
    8000457a:	f1a2                	sd	s0,224(sp)
    8000457c:	1980                	addi	s0,sp,240
  if (argstr(0, path, MAXPATH) < 0)
    8000457e:	08000613          	li	a2,128
    80004582:	f3040593          	addi	a1,s0,-208
    80004586:	4501                	li	a0,0
    80004588:	faefd0ef          	jal	80001d36 <argstr>
    8000458c:	16054063          	bltz	a0,800046ec <sys_unlink+0x176>
    80004590:	eda6                	sd	s1,216(sp)
  begin_op();
    80004592:	ccffe0ef          	jal	80003260 <begin_op>
  if ((dp = nameiparent(path, name)) == 0) {
    80004596:	fb040593          	addi	a1,s0,-80
    8000459a:	f3040513          	addi	a0,s0,-208
    8000459e:	b09fe0ef          	jal	800030a6 <nameiparent>
    800045a2:	84aa                	mv	s1,a0
    800045a4:	c945                	beqz	a0,80004654 <sys_unlink+0xde>
  ilock(dp);
    800045a6:	a72fe0ef          	jal	80002818 <ilock>
  if (namecmp(name, ".") == 0 || namecmp(name, "..") == 0)
    800045aa:	00003597          	auipc	a1,0x3
    800045ae:	ffe58593          	addi	a1,a1,-2 # 800075a8 <etext+0x5a8>
    800045b2:	fb040513          	addi	a0,s0,-80
    800045b6:	84bfe0ef          	jal	80002e00 <namecmp>
    800045ba:	10050e63          	beqz	a0,800046d6 <sys_unlink+0x160>
    800045be:	00003597          	auipc	a1,0x3
    800045c2:	fe258593          	addi	a1,a1,-30 # 800075a0 <etext+0x5a0>
    800045c6:	fb040513          	addi	a0,s0,-80
    800045ca:	837fe0ef          	jal	80002e00 <namecmp>
    800045ce:	10050463          	beqz	a0,800046d6 <sys_unlink+0x160>
    800045d2:	e9ca                	sd	s2,208(sp)
  if ((ip = dirlookup(dp, name, &off)) == 0)
    800045d4:	f2c40613          	addi	a2,s0,-212
    800045d8:	fb040593          	addi	a1,s0,-80
    800045dc:	8526                	mv	a0,s1
    800045de:	839fe0ef          	jal	80002e16 <dirlookup>
    800045e2:	892a                	mv	s2,a0
    800045e4:	0e050863          	beqz	a0,800046d4 <sys_unlink+0x15e>
  ilock(ip);
    800045e8:	a30fe0ef          	jal	80002818 <ilock>
  if (ip->nlink < 1)
    800045ec:	04a91783          	lh	a5,74(s2)
    800045f0:	06f05763          	blez	a5,8000465e <sys_unlink+0xe8>
  if (ip->type == T_DIR && !isdirempty(ip)) {
    800045f4:	04491703          	lh	a4,68(s2)
    800045f8:	4785                	li	a5,1
    800045fa:	06f70963          	beq	a4,a5,8000466c <sys_unlink+0xf6>
  memset(&de, 0, sizeof(de));
    800045fe:	4641                	li	a2,16
    80004600:	4581                	li	a1,0
    80004602:	fc040513          	addi	a0,s0,-64
    80004606:	b2ffb0ef          	jal	80000134 <memset>
  if (writei(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    8000460a:	4741                	li	a4,16
    8000460c:	f2c42683          	lw	a3,-212(s0)
    80004610:	fc040613          	addi	a2,s0,-64
    80004614:	4581                	li	a1,0
    80004616:	8526                	mv	a0,s1
    80004618:	ed4fe0ef          	jal	80002cec <writei>
    8000461c:	47c1                	li	a5,16
    8000461e:	08f51b63          	bne	a0,a5,800046b4 <sys_unlink+0x13e>
  if (ip->type == T_DIR) {
    80004622:	04491703          	lh	a4,68(s2)
    80004626:	4785                	li	a5,1
    80004628:	08f70d63          	beq	a4,a5,800046c2 <sys_unlink+0x14c>
  iunlockput(dp);
    8000462c:	8526                	mv	a0,s1
    8000462e:	c3cfe0ef          	jal	80002a6a <iunlockput>
  ip->nlink--;
    80004632:	04a95783          	lhu	a5,74(s2)
    80004636:	37fd                	addiw	a5,a5,-1
    80004638:	04f91523          	sh	a5,74(s2)
  iupdate(ip);
    8000463c:	854a                	mv	a0,s2
    8000463e:	926fe0ef          	jal	80002764 <iupdate>
  iunlockput(ip);
    80004642:	854a                	mv	a0,s2
    80004644:	c26fe0ef          	jal	80002a6a <iunlockput>
  end_op();
    80004648:	c9ffe0ef          	jal	800032e6 <end_op>
  return 0;
    8000464c:	4501                	li	a0,0
    8000464e:	64ee                	ld	s1,216(sp)
    80004650:	694e                	ld	s2,208(sp)
    80004652:	a849                	j	800046e4 <sys_unlink+0x16e>
    end_op();
    80004654:	c93fe0ef          	jal	800032e6 <end_op>
    return -1;
    80004658:	557d                	li	a0,-1
    8000465a:	64ee                	ld	s1,216(sp)
    8000465c:	a061                	j	800046e4 <sys_unlink+0x16e>
    8000465e:	e5ce                	sd	s3,200(sp)
    panic("unlink: nlink < 1");
    80004660:	00003517          	auipc	a0,0x3
    80004664:	f5050513          	addi	a0,a0,-176 # 800075b0 <etext+0x5b0>
    80004668:	2f4010ef          	jal	8000595c <panic>
  for (off = 2 * sizeof(de); off < dp->size; off += sizeof(de)) {
    8000466c:	04c92703          	lw	a4,76(s2)
    80004670:	02000793          	li	a5,32
    80004674:	f8e7f5e3          	bgeu	a5,a4,800045fe <sys_unlink+0x88>
    80004678:	e5ce                	sd	s3,200(sp)
    8000467a:	02000993          	li	s3,32
    if (readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    8000467e:	4741                	li	a4,16
    80004680:	86ce                	mv	a3,s3
    80004682:	f1840613          	addi	a2,s0,-232
    80004686:	4581                	li	a1,0
    80004688:	854a                	mv	a0,s2
    8000468a:	d66fe0ef          	jal	80002bf0 <readi>
    8000468e:	47c1                	li	a5,16
    80004690:	00f51c63          	bne	a0,a5,800046a8 <sys_unlink+0x132>
    if (de.inum != 0)
    80004694:	f1845783          	lhu	a5,-232(s0)
    80004698:	efa1                	bnez	a5,800046f0 <sys_unlink+0x17a>
  for (off = 2 * sizeof(de); off < dp->size; off += sizeof(de)) {
    8000469a:	29c1                	addiw	s3,s3,16
    8000469c:	04c92783          	lw	a5,76(s2)
    800046a0:	fcf9efe3          	bltu	s3,a5,8000467e <sys_unlink+0x108>
    800046a4:	69ae                	ld	s3,200(sp)
    800046a6:	bfa1                	j	800045fe <sys_unlink+0x88>
      panic("isdirempty: readi");
    800046a8:	00003517          	auipc	a0,0x3
    800046ac:	f2050513          	addi	a0,a0,-224 # 800075c8 <etext+0x5c8>
    800046b0:	2ac010ef          	jal	8000595c <panic>
    800046b4:	e5ce                	sd	s3,200(sp)
    panic("unlink: writei");
    800046b6:	00003517          	auipc	a0,0x3
    800046ba:	f2a50513          	addi	a0,a0,-214 # 800075e0 <etext+0x5e0>
    800046be:	29e010ef          	jal	8000595c <panic>
    dp->nlink--;
    800046c2:	04a4d783          	lhu	a5,74(s1)
    800046c6:	37fd                	addiw	a5,a5,-1
    800046c8:	04f49523          	sh	a5,74(s1)
    iupdate(dp);
    800046cc:	8526                	mv	a0,s1
    800046ce:	896fe0ef          	jal	80002764 <iupdate>
    800046d2:	bfa9                	j	8000462c <sys_unlink+0xb6>
    800046d4:	694e                	ld	s2,208(sp)
  iunlockput(dp);
    800046d6:	8526                	mv	a0,s1
    800046d8:	b92fe0ef          	jal	80002a6a <iunlockput>
  end_op();
    800046dc:	c0bfe0ef          	jal	800032e6 <end_op>
  return -1;
    800046e0:	557d                	li	a0,-1
    800046e2:	64ee                	ld	s1,216(sp)
}
    800046e4:	70ae                	ld	ra,232(sp)
    800046e6:	740e                	ld	s0,224(sp)
    800046e8:	616d                	addi	sp,sp,240
    800046ea:	8082                	ret
    return -1;
    800046ec:	557d                	li	a0,-1
    800046ee:	bfdd                	j	800046e4 <sys_unlink+0x16e>
    iunlockput(ip);
    800046f0:	854a                	mv	a0,s2
    800046f2:	b78fe0ef          	jal	80002a6a <iunlockput>
    goto bad;
    800046f6:	694e                	ld	s2,208(sp)
    800046f8:	69ae                	ld	s3,200(sp)
    800046fa:	bff1                	j	800046d6 <sys_unlink+0x160>

00000000800046fc <sys_open>:

uint64
sys_open(void)
{
    800046fc:	7131                	addi	sp,sp,-192
    800046fe:	fd06                	sd	ra,184(sp)
    80004700:	f922                	sd	s0,176(sp)
    80004702:	0180                	addi	s0,sp,192
  int fd, omode;
  struct file *f;
  struct inode *ip;
  int n;

  argint(1, &omode);
    80004704:	f4c40593          	addi	a1,s0,-180
    80004708:	4505                	li	a0,1
    8000470a:	df4fd0ef          	jal	80001cfe <argint>
  if ((n = argstr(0, path, MAXPATH)) < 0)
    8000470e:	08000613          	li	a2,128
    80004712:	f5040593          	addi	a1,s0,-176
    80004716:	4501                	li	a0,0
    80004718:	e1efd0ef          	jal	80001d36 <argstr>
    8000471c:	87aa                	mv	a5,a0
    return -1;
    8000471e:	557d                	li	a0,-1
  if ((n = argstr(0, path, MAXPATH)) < 0)
    80004720:	0a07c263          	bltz	a5,800047c4 <sys_open+0xc8>
    80004724:	f526                	sd	s1,168(sp)

  begin_op();
    80004726:	b3bfe0ef          	jal	80003260 <begin_op>

  if (omode & O_CREATE) {
    8000472a:	f4c42783          	lw	a5,-180(s0)
    8000472e:	2007f793          	andi	a5,a5,512
    80004732:	c3d5                	beqz	a5,800047d6 <sys_open+0xda>
    ip = create(path, T_FILE, 0, 0);
    80004734:	4681                	li	a3,0
    80004736:	4601                	li	a2,0
    80004738:	4589                	li	a1,2
    8000473a:	f5040513          	addi	a0,s0,-176
    8000473e:	a23ff0ef          	jal	80004160 <create>
    80004742:	84aa                	mv	s1,a0
    if (ip == 0) {
    80004744:	c541                	beqz	a0,800047cc <sys_open+0xd0>
      end_op();
      return -1;
    }
  }

  if (ip->type == T_DEVICE && (ip->major < 0 || ip->major >= NDEV)) {
    80004746:	04449703          	lh	a4,68(s1)
    8000474a:	478d                	li	a5,3
    8000474c:	00f71763          	bne	a4,a5,8000475a <sys_open+0x5e>
    80004750:	0464d703          	lhu	a4,70(s1)
    80004754:	47a5                	li	a5,9
    80004756:	0ae7ed63          	bltu	a5,a4,80004810 <sys_open+0x114>
    8000475a:	f14a                	sd	s2,160(sp)
    iunlockput(ip);
    end_op();
    return -1;
  }

  if ((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0) {
    8000475c:	f0dfe0ef          	jal	80003668 <filealloc>
    80004760:	892a                	mv	s2,a0
    80004762:	c179                	beqz	a0,80004828 <sys_open+0x12c>
    80004764:	ed4e                	sd	s3,152(sp)
    80004766:	9bdff0ef          	jal	80004122 <fdalloc>
    8000476a:	89aa                	mv	s3,a0
    8000476c:	0a054a63          	bltz	a0,80004820 <sys_open+0x124>
    iunlockput(ip);
    end_op();
    return -1;
  }

  if (ip->type == T_DEVICE) {
    80004770:	04449703          	lh	a4,68(s1)
    80004774:	478d                	li	a5,3
    80004776:	0cf70263          	beq	a4,a5,8000483a <sys_open+0x13e>
    f->type = FD_DEVICE;
    f->major = ip->major;
  } else {
    f->type = FD_INODE;
    8000477a:	4789                	li	a5,2
    8000477c:	00f92023          	sw	a5,0(s2)
    f->off = 0;
    80004780:	02092023          	sw	zero,32(s2)
  }
  f->ip = ip;
    80004784:	00993c23          	sd	s1,24(s2)
  f->readable = !(omode & O_WRONLY);
    80004788:	f4c42783          	lw	a5,-180(s0)
    8000478c:	0017c713          	xori	a4,a5,1
    80004790:	8b05                	andi	a4,a4,1
    80004792:	00e90423          	sb	a4,8(s2)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80004796:	0037f713          	andi	a4,a5,3
    8000479a:	00e03733          	snez	a4,a4
    8000479e:	00e904a3          	sb	a4,9(s2)

  if ((omode & O_TRUNC) && ip->type == T_FILE) {
    800047a2:	4007f793          	andi	a5,a5,1024
    800047a6:	c791                	beqz	a5,800047b2 <sys_open+0xb6>
    800047a8:	04449703          	lh	a4,68(s1)
    800047ac:	4789                	li	a5,2
    800047ae:	08f70d63          	beq	a4,a5,80004848 <sys_open+0x14c>
    itrunc(ip);
  }

  iunlock(ip);
    800047b2:	8526                	mv	a0,s1
    800047b4:	912fe0ef          	jal	800028c6 <iunlock>
  end_op();
    800047b8:	b2ffe0ef          	jal	800032e6 <end_op>

  return fd;
    800047bc:	854e                	mv	a0,s3
    800047be:	74aa                	ld	s1,168(sp)
    800047c0:	790a                	ld	s2,160(sp)
    800047c2:	69ea                	ld	s3,152(sp)
}
    800047c4:	70ea                	ld	ra,184(sp)
    800047c6:	744a                	ld	s0,176(sp)
    800047c8:	6129                	addi	sp,sp,192
    800047ca:	8082                	ret
      end_op();
    800047cc:	b1bfe0ef          	jal	800032e6 <end_op>
      return -1;
    800047d0:	557d                	li	a0,-1
    800047d2:	74aa                	ld	s1,168(sp)
    800047d4:	bfc5                	j	800047c4 <sys_open+0xc8>
    if ((ip = namei(path)) == 0) {
    800047d6:	f5040513          	addi	a0,s0,-176
    800047da:	8b3fe0ef          	jal	8000308c <namei>
    800047de:	84aa                	mv	s1,a0
    800047e0:	c11d                	beqz	a0,80004806 <sys_open+0x10a>
    ilock(ip);
    800047e2:	836fe0ef          	jal	80002818 <ilock>
    if (ip->type == T_DIR && omode != O_RDONLY) {
    800047e6:	04449703          	lh	a4,68(s1)
    800047ea:	4785                	li	a5,1
    800047ec:	f4f71de3          	bne	a4,a5,80004746 <sys_open+0x4a>
    800047f0:	f4c42783          	lw	a5,-180(s0)
    800047f4:	d3bd                	beqz	a5,8000475a <sys_open+0x5e>
      iunlockput(ip);
    800047f6:	8526                	mv	a0,s1
    800047f8:	a72fe0ef          	jal	80002a6a <iunlockput>
      end_op();
    800047fc:	aebfe0ef          	jal	800032e6 <end_op>
      return -1;
    80004800:	557d                	li	a0,-1
    80004802:	74aa                	ld	s1,168(sp)
    80004804:	b7c1                	j	800047c4 <sys_open+0xc8>
      end_op();
    80004806:	ae1fe0ef          	jal	800032e6 <end_op>
      return -1;
    8000480a:	557d                	li	a0,-1
    8000480c:	74aa                	ld	s1,168(sp)
    8000480e:	bf5d                	j	800047c4 <sys_open+0xc8>
    iunlockput(ip);
    80004810:	8526                	mv	a0,s1
    80004812:	a58fe0ef          	jal	80002a6a <iunlockput>
    end_op();
    80004816:	ad1fe0ef          	jal	800032e6 <end_op>
    return -1;
    8000481a:	557d                	li	a0,-1
    8000481c:	74aa                	ld	s1,168(sp)
    8000481e:	b75d                	j	800047c4 <sys_open+0xc8>
      fileclose(f);
    80004820:	854a                	mv	a0,s2
    80004822:	eebfe0ef          	jal	8000370c <fileclose>
    80004826:	69ea                	ld	s3,152(sp)
    iunlockput(ip);
    80004828:	8526                	mv	a0,s1
    8000482a:	a40fe0ef          	jal	80002a6a <iunlockput>
    end_op();
    8000482e:	ab9fe0ef          	jal	800032e6 <end_op>
    return -1;
    80004832:	557d                	li	a0,-1
    80004834:	74aa                	ld	s1,168(sp)
    80004836:	790a                	ld	s2,160(sp)
    80004838:	b771                	j	800047c4 <sys_open+0xc8>
    f->type = FD_DEVICE;
    8000483a:	00f92023          	sw	a5,0(s2)
    f->major = ip->major;
    8000483e:	04649783          	lh	a5,70(s1)
    80004842:	02f91223          	sh	a5,36(s2)
    80004846:	bf3d                	j	80004784 <sys_open+0x88>
    itrunc(ip);
    80004848:	8526                	mv	a0,s1
    8000484a:	8bcfe0ef          	jal	80002906 <itrunc>
    8000484e:	b795                	j	800047b2 <sys_open+0xb6>

0000000080004850 <sys_mkdir>:

uint64
sys_mkdir(void)
{
    80004850:	7175                	addi	sp,sp,-144
    80004852:	e506                	sd	ra,136(sp)
    80004854:	e122                	sd	s0,128(sp)
    80004856:	0900                	addi	s0,sp,144
  char path[MAXPATH];
  struct inode *ip;

  begin_op();
    80004858:	a09fe0ef          	jal	80003260 <begin_op>
  if (argstr(0, path, MAXPATH) < 0 || (ip = create(path, T_DIR, 0, 0)) == 0) {
    8000485c:	08000613          	li	a2,128
    80004860:	f7040593          	addi	a1,s0,-144
    80004864:	4501                	li	a0,0
    80004866:	cd0fd0ef          	jal	80001d36 <argstr>
    8000486a:	02054363          	bltz	a0,80004890 <sys_mkdir+0x40>
    8000486e:	4681                	li	a3,0
    80004870:	4601                	li	a2,0
    80004872:	4585                	li	a1,1
    80004874:	f7040513          	addi	a0,s0,-144
    80004878:	8e9ff0ef          	jal	80004160 <create>
    8000487c:	c911                	beqz	a0,80004890 <sys_mkdir+0x40>
    end_op();
    return -1;
  }
  iunlockput(ip);
    8000487e:	9ecfe0ef          	jal	80002a6a <iunlockput>
  end_op();
    80004882:	a65fe0ef          	jal	800032e6 <end_op>
  return 0;
    80004886:	4501                	li	a0,0
}
    80004888:	60aa                	ld	ra,136(sp)
    8000488a:	640a                	ld	s0,128(sp)
    8000488c:	6149                	addi	sp,sp,144
    8000488e:	8082                	ret
    end_op();
    80004890:	a57fe0ef          	jal	800032e6 <end_op>
    return -1;
    80004894:	557d                	li	a0,-1
    80004896:	bfcd                	j	80004888 <sys_mkdir+0x38>

0000000080004898 <sys_mknod>:

uint64
sys_mknod(void)
{
    80004898:	7135                	addi	sp,sp,-160
    8000489a:	ed06                	sd	ra,152(sp)
    8000489c:	e922                	sd	s0,144(sp)
    8000489e:	1100                	addi	s0,sp,160
  struct inode *ip;
  char path[MAXPATH];
  int major, minor;

  begin_op();
    800048a0:	9c1fe0ef          	jal	80003260 <begin_op>
  argint(1, &major);
    800048a4:	f6c40593          	addi	a1,s0,-148
    800048a8:	4505                	li	a0,1
    800048aa:	c54fd0ef          	jal	80001cfe <argint>
  argint(2, &minor);
    800048ae:	f6840593          	addi	a1,s0,-152
    800048b2:	4509                	li	a0,2
    800048b4:	c4afd0ef          	jal	80001cfe <argint>
  if ((argstr(0, path, MAXPATH)) < 0 ||
    800048b8:	08000613          	li	a2,128
    800048bc:	f7040593          	addi	a1,s0,-144
    800048c0:	4501                	li	a0,0
    800048c2:	c74fd0ef          	jal	80001d36 <argstr>
    800048c6:	02054563          	bltz	a0,800048f0 <sys_mknod+0x58>
      (ip = create(path, T_DEVICE, major, minor)) == 0) {
    800048ca:	f6841683          	lh	a3,-152(s0)
    800048ce:	f6c41603          	lh	a2,-148(s0)
    800048d2:	458d                	li	a1,3
    800048d4:	f7040513          	addi	a0,s0,-144
    800048d8:	889ff0ef          	jal	80004160 <create>
  if ((argstr(0, path, MAXPATH)) < 0 ||
    800048dc:	c911                	beqz	a0,800048f0 <sys_mknod+0x58>
    end_op();
    return -1;
  }
  iunlockput(ip);
    800048de:	98cfe0ef          	jal	80002a6a <iunlockput>
  end_op();
    800048e2:	a05fe0ef          	jal	800032e6 <end_op>
  return 0;
    800048e6:	4501                	li	a0,0
}
    800048e8:	60ea                	ld	ra,152(sp)
    800048ea:	644a                	ld	s0,144(sp)
    800048ec:	610d                	addi	sp,sp,160
    800048ee:	8082                	ret
    end_op();
    800048f0:	9f7fe0ef          	jal	800032e6 <end_op>
    return -1;
    800048f4:	557d                	li	a0,-1
    800048f6:	bfcd                	j	800048e8 <sys_mknod+0x50>

00000000800048f8 <sys_chdir>:

uint64
sys_chdir(void)
{
    800048f8:	7135                	addi	sp,sp,-160
    800048fa:	ed06                	sd	ra,152(sp)
    800048fc:	e922                	sd	s0,144(sp)
    800048fe:	e14a                	sd	s2,128(sp)
    80004900:	1100                	addi	s0,sp,160
  char path[MAXPATH];
  struct inode *ip;
  struct proc *p = myproc();
    80004902:	c98fc0ef          	jal	80000d9a <myproc>
    80004906:	892a                	mv	s2,a0

  begin_op();
    80004908:	959fe0ef          	jal	80003260 <begin_op>
  if (argstr(0, path, MAXPATH) < 0 || (ip = namei(path)) == 0) {
    8000490c:	08000613          	li	a2,128
    80004910:	f6040593          	addi	a1,s0,-160
    80004914:	4501                	li	a0,0
    80004916:	c20fd0ef          	jal	80001d36 <argstr>
    8000491a:	04054363          	bltz	a0,80004960 <sys_chdir+0x68>
    8000491e:	e526                	sd	s1,136(sp)
    80004920:	f6040513          	addi	a0,s0,-160
    80004924:	f68fe0ef          	jal	8000308c <namei>
    80004928:	84aa                	mv	s1,a0
    8000492a:	c915                	beqz	a0,8000495e <sys_chdir+0x66>
    end_op();
    return -1;
  }
  ilock(ip);
    8000492c:	eedfd0ef          	jal	80002818 <ilock>
  if (ip->type != T_DIR) {
    80004930:	04449703          	lh	a4,68(s1)
    80004934:	4785                	li	a5,1
    80004936:	02f71963          	bne	a4,a5,80004968 <sys_chdir+0x70>
    iunlockput(ip);
    end_op();
    return -1;
  }
  iunlock(ip);
    8000493a:	8526                	mv	a0,s1
    8000493c:	f8bfd0ef          	jal	800028c6 <iunlock>
  iput(p->cwd);
    80004940:	15093503          	ld	a0,336(s2)
    80004944:	856fe0ef          	jal	8000299a <iput>
  end_op();
    80004948:	99ffe0ef          	jal	800032e6 <end_op>
  p->cwd = ip;
    8000494c:	14993823          	sd	s1,336(s2)
  return 0;
    80004950:	4501                	li	a0,0
    80004952:	64aa                	ld	s1,136(sp)
}
    80004954:	60ea                	ld	ra,152(sp)
    80004956:	644a                	ld	s0,144(sp)
    80004958:	690a                	ld	s2,128(sp)
    8000495a:	610d                	addi	sp,sp,160
    8000495c:	8082                	ret
    8000495e:	64aa                	ld	s1,136(sp)
    end_op();
    80004960:	987fe0ef          	jal	800032e6 <end_op>
    return -1;
    80004964:	557d                	li	a0,-1
    80004966:	b7fd                	j	80004954 <sys_chdir+0x5c>
    iunlockput(ip);
    80004968:	8526                	mv	a0,s1
    8000496a:	900fe0ef          	jal	80002a6a <iunlockput>
    end_op();
    8000496e:	979fe0ef          	jal	800032e6 <end_op>
    return -1;
    80004972:	557d                	li	a0,-1
    80004974:	64aa                	ld	s1,136(sp)
    80004976:	bff9                	j	80004954 <sys_chdir+0x5c>

0000000080004978 <sys_exec>:

uint64
sys_exec(void)
{
    80004978:	7121                	addi	sp,sp,-448
    8000497a:	ff06                	sd	ra,440(sp)
    8000497c:	fb22                	sd	s0,432(sp)
    8000497e:	0380                	addi	s0,sp,448
  char path[MAXPATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  argaddr(1, &uargv);
    80004980:	e4840593          	addi	a1,s0,-440
    80004984:	4505                	li	a0,1
    80004986:	b94fd0ef          	jal	80001d1a <argaddr>
  if (argstr(0, path, MAXPATH) < 0) {
    8000498a:	08000613          	li	a2,128
    8000498e:	f5040593          	addi	a1,s0,-176
    80004992:	4501                	li	a0,0
    80004994:	ba2fd0ef          	jal	80001d36 <argstr>
    80004998:	87aa                	mv	a5,a0
    return -1;
    8000499a:	557d                	li	a0,-1
  if (argstr(0, path, MAXPATH) < 0) {
    8000499c:	0c07c463          	bltz	a5,80004a64 <sys_exec+0xec>
    800049a0:	f726                	sd	s1,424(sp)
    800049a2:	f34a                	sd	s2,416(sp)
    800049a4:	ef4e                	sd	s3,408(sp)
    800049a6:	eb52                	sd	s4,400(sp)
  }
  memset(argv, 0, sizeof(argv));
    800049a8:	10000613          	li	a2,256
    800049ac:	4581                	li	a1,0
    800049ae:	e5040513          	addi	a0,s0,-432
    800049b2:	f82fb0ef          	jal	80000134 <memset>
  for (i = 0;; i++) {
    if (i >= NELEM(argv)) {
    800049b6:	e5040493          	addi	s1,s0,-432
  memset(argv, 0, sizeof(argv));
    800049ba:	89a6                	mv	s3,s1
    800049bc:	4901                	li	s2,0
    if (i >= NELEM(argv)) {
    800049be:	02000a13          	li	s4,32
      goto bad;
    }
    if (fetchaddr(uargv + sizeof(uint64) * i, (uint64 *)&uarg) < 0) {
    800049c2:	00391513          	slli	a0,s2,0x3
    800049c6:	e4040593          	addi	a1,s0,-448
    800049ca:	e4843783          	ld	a5,-440(s0)
    800049ce:	953e                	add	a0,a0,a5
    800049d0:	aa2fd0ef          	jal	80001c72 <fetchaddr>
    800049d4:	02054663          	bltz	a0,80004a00 <sys_exec+0x88>
      goto bad;
    }
    if (uarg == 0) {
    800049d8:	e4043783          	ld	a5,-448(s0)
    800049dc:	c3a9                	beqz	a5,80004a1e <sys_exec+0xa6>
      argv[i] = 0;
      break;
    }
    argv[i] = kalloc();
    800049de:	f18fb0ef          	jal	800000f6 <kalloc>
    800049e2:	85aa                	mv	a1,a0
    800049e4:	00a9b023          	sd	a0,0(s3)
    if (argv[i] == 0)
    800049e8:	cd01                	beqz	a0,80004a00 <sys_exec+0x88>
      goto bad;
    if (fetchstr(uarg, argv[i], PGSIZE) < 0)
    800049ea:	6605                	lui	a2,0x1
    800049ec:	e4043503          	ld	a0,-448(s0)
    800049f0:	accfd0ef          	jal	80001cbc <fetchstr>
    800049f4:	00054663          	bltz	a0,80004a00 <sys_exec+0x88>
    if (i >= NELEM(argv)) {
    800049f8:	0905                	addi	s2,s2,1
    800049fa:	09a1                	addi	s3,s3,8
    800049fc:	fd4913e3          	bne	s2,s4,800049c2 <sys_exec+0x4a>
    kfree(argv[i]);

  return ret;

bad:
  for (i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80004a00:	f5040913          	addi	s2,s0,-176
    80004a04:	6088                	ld	a0,0(s1)
    80004a06:	c931                	beqz	a0,80004a5a <sys_exec+0xe2>
    kfree(argv[i]);
    80004a08:	e14fb0ef          	jal	8000001c <kfree>
  for (i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80004a0c:	04a1                	addi	s1,s1,8
    80004a0e:	ff249be3          	bne	s1,s2,80004a04 <sys_exec+0x8c>
  return -1;
    80004a12:	557d                	li	a0,-1
    80004a14:	74ba                	ld	s1,424(sp)
    80004a16:	791a                	ld	s2,416(sp)
    80004a18:	69fa                	ld	s3,408(sp)
    80004a1a:	6a5a                	ld	s4,400(sp)
    80004a1c:	a0a1                	j	80004a64 <sys_exec+0xec>
      argv[i] = 0;
    80004a1e:	0009079b          	sext.w	a5,s2
    80004a22:	078e                	slli	a5,a5,0x3
    80004a24:	fd078793          	addi	a5,a5,-48
    80004a28:	97a2                	add	a5,a5,s0
    80004a2a:	e807b023          	sd	zero,-384(a5)
  int ret = kexec(path, argv);
    80004a2e:	e5040593          	addi	a1,s0,-432
    80004a32:	f5040513          	addi	a0,s0,-176
    80004a36:	b26ff0ef          	jal	80003d5c <kexec>
    80004a3a:	892a                	mv	s2,a0
  for (i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80004a3c:	f5040993          	addi	s3,s0,-176
    80004a40:	6088                	ld	a0,0(s1)
    80004a42:	c511                	beqz	a0,80004a4e <sys_exec+0xd6>
    kfree(argv[i]);
    80004a44:	dd8fb0ef          	jal	8000001c <kfree>
  for (i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80004a48:	04a1                	addi	s1,s1,8
    80004a4a:	ff349be3          	bne	s1,s3,80004a40 <sys_exec+0xc8>
  return ret;
    80004a4e:	854a                	mv	a0,s2
    80004a50:	74ba                	ld	s1,424(sp)
    80004a52:	791a                	ld	s2,416(sp)
    80004a54:	69fa                	ld	s3,408(sp)
    80004a56:	6a5a                	ld	s4,400(sp)
    80004a58:	a031                	j	80004a64 <sys_exec+0xec>
  return -1;
    80004a5a:	557d                	li	a0,-1
    80004a5c:	74ba                	ld	s1,424(sp)
    80004a5e:	791a                	ld	s2,416(sp)
    80004a60:	69fa                	ld	s3,408(sp)
    80004a62:	6a5a                	ld	s4,400(sp)
}
    80004a64:	70fa                	ld	ra,440(sp)
    80004a66:	745a                	ld	s0,432(sp)
    80004a68:	6139                	addi	sp,sp,448
    80004a6a:	8082                	ret

0000000080004a6c <sys_pipe>:

uint64
sys_pipe(void)
{
    80004a6c:	7139                	addi	sp,sp,-64
    80004a6e:	fc06                	sd	ra,56(sp)
    80004a70:	f822                	sd	s0,48(sp)
    80004a72:	f426                	sd	s1,40(sp)
    80004a74:	0080                	addi	s0,sp,64
  uint64 fdarray; // user pointer to array of two integers
  struct file *rf, *wf;
  int fd0, fd1;
  struct proc *p = myproc();
    80004a76:	b24fc0ef          	jal	80000d9a <myproc>
    80004a7a:	84aa                	mv	s1,a0

  argaddr(0, &fdarray);
    80004a7c:	fd840593          	addi	a1,s0,-40
    80004a80:	4501                	li	a0,0
    80004a82:	a98fd0ef          	jal	80001d1a <argaddr>
  if (pipealloc(&rf, &wf) < 0)
    80004a86:	fc840593          	addi	a1,s0,-56
    80004a8a:	fd040513          	addi	a0,s0,-48
    80004a8e:	f9ffe0ef          	jal	80003a2c <pipealloc>
    return -1;
    80004a92:	57fd                	li	a5,-1
  if (pipealloc(&rf, &wf) < 0)
    80004a94:	0a054663          	bltz	a0,80004b40 <sys_pipe+0xd4>
  fd0 = -1;
    80004a98:	fcf42223          	sw	a5,-60(s0)
  if ((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0) {
    80004a9c:	fd043503          	ld	a0,-48(s0)
    80004aa0:	e82ff0ef          	jal	80004122 <fdalloc>
    80004aa4:	fca42223          	sw	a0,-60(s0)
    80004aa8:	08054363          	bltz	a0,80004b2e <sys_pipe+0xc2>
    80004aac:	fc843503          	ld	a0,-56(s0)
    80004ab0:	e72ff0ef          	jal	80004122 <fdalloc>
    80004ab4:	fca42023          	sw	a0,-64(s0)
    80004ab8:	06054263          	bltz	a0,80004b1c <sys_pipe+0xb0>
      p->ofile[fd0] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  if (copyout(p->pagetable, p->sz, fdarray, (char *)&fd0, sizeof(fd0)) < 0 ||
    80004abc:	4711                	li	a4,4
    80004abe:	fc440693          	addi	a3,s0,-60
    80004ac2:	fd843603          	ld	a2,-40(s0)
    80004ac6:	64ac                	ld	a1,72(s1)
    80004ac8:	68a8                	ld	a0,80(s1)
    80004aca:	f03fb0ef          	jal	800009cc <copyout>
    80004ace:	00054f63          	bltz	a0,80004aec <sys_pipe+0x80>
      copyout(p->pagetable, p->sz, fdarray + sizeof(fd0), (char *)&fd1,
    80004ad2:	4711                	li	a4,4
    80004ad4:	fc040693          	addi	a3,s0,-64
    80004ad8:	fd843603          	ld	a2,-40(s0)
    80004adc:	0611                	addi	a2,a2,4 # 1004 <_entry-0x7fffeffc>
    80004ade:	64ac                	ld	a1,72(s1)
    80004ae0:	68a8                	ld	a0,80(s1)
    80004ae2:	eebfb0ef          	jal	800009cc <copyout>
    p->ofile[fd1] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  return 0;
    80004ae6:	4781                	li	a5,0
  if (copyout(p->pagetable, p->sz, fdarray, (char *)&fd0, sizeof(fd0)) < 0 ||
    80004ae8:	04055c63          	bgez	a0,80004b40 <sys_pipe+0xd4>
    p->ofile[fd0] = 0;
    80004aec:	fc442783          	lw	a5,-60(s0)
    80004af0:	07e9                	addi	a5,a5,26
    80004af2:	078e                	slli	a5,a5,0x3
    80004af4:	97a6                	add	a5,a5,s1
    80004af6:	0007b023          	sd	zero,0(a5)
    p->ofile[fd1] = 0;
    80004afa:	fc042783          	lw	a5,-64(s0)
    80004afe:	07e9                	addi	a5,a5,26
    80004b00:	078e                	slli	a5,a5,0x3
    80004b02:	94be                	add	s1,s1,a5
    80004b04:	0004b023          	sd	zero,0(s1)
    fileclose(rf);
    80004b08:	fd043503          	ld	a0,-48(s0)
    80004b0c:	c01fe0ef          	jal	8000370c <fileclose>
    fileclose(wf);
    80004b10:	fc843503          	ld	a0,-56(s0)
    80004b14:	bf9fe0ef          	jal	8000370c <fileclose>
    return -1;
    80004b18:	57fd                	li	a5,-1
    80004b1a:	a01d                	j	80004b40 <sys_pipe+0xd4>
    if (fd0 >= 0)
    80004b1c:	fc442783          	lw	a5,-60(s0)
    80004b20:	0007c763          	bltz	a5,80004b2e <sys_pipe+0xc2>
      p->ofile[fd0] = 0;
    80004b24:	07e9                	addi	a5,a5,26
    80004b26:	078e                	slli	a5,a5,0x3
    80004b28:	97a6                	add	a5,a5,s1
    80004b2a:	0007b023          	sd	zero,0(a5)
    fileclose(rf);
    80004b2e:	fd043503          	ld	a0,-48(s0)
    80004b32:	bdbfe0ef          	jal	8000370c <fileclose>
    fileclose(wf);
    80004b36:	fc843503          	ld	a0,-56(s0)
    80004b3a:	bd3fe0ef          	jal	8000370c <fileclose>
    return -1;
    80004b3e:	57fd                	li	a5,-1
}
    80004b40:	853e                	mv	a0,a5
    80004b42:	70e2                	ld	ra,56(sp)
    80004b44:	7442                	ld	s0,48(sp)
    80004b46:	74a2                	ld	s1,40(sp)
    80004b48:	6121                	addi	sp,sp,64
    80004b4a:	8082                	ret
    80004b4c:	0000                	unimp
	...

0000000080004b50 <kernelvec>:
.globl kerneltrap
.globl kernelvec
.align 4
kernelvec:
        # make room to save registers.
        addi sp, sp, -256
    80004b50:	7111                	addi	sp,sp,-256

        # save caller-saved registers.
        sd ra, 0(sp)
    80004b52:	e006                	sd	ra,0(sp)
        # sd sp, 8(sp)
        sd gp, 16(sp)
    80004b54:	e80e                	sd	gp,16(sp)
        # sd tp, 24(sp)
        sd t0, 32(sp)
    80004b56:	f016                	sd	t0,32(sp)
        sd t1, 40(sp)
    80004b58:	f41a                	sd	t1,40(sp)
        sd t2, 48(sp)
    80004b5a:	f81e                	sd	t2,48(sp)
        sd a0, 72(sp)
    80004b5c:	e4aa                	sd	a0,72(sp)
        sd a1, 80(sp)
    80004b5e:	e8ae                	sd	a1,80(sp)
        sd a2, 88(sp)
    80004b60:	ecb2                	sd	a2,88(sp)
        sd a3, 96(sp)
    80004b62:	f0b6                	sd	a3,96(sp)
        sd a4, 104(sp)
    80004b64:	f4ba                	sd	a4,104(sp)
        sd a5, 112(sp)
    80004b66:	f8be                	sd	a5,112(sp)
        sd a6, 120(sp)
    80004b68:	fcc2                	sd	a6,120(sp)
        sd a7, 128(sp)
    80004b6a:	e146                	sd	a7,128(sp)
        sd t3, 216(sp)
    80004b6c:	edf2                	sd	t3,216(sp)
        sd t4, 224(sp)
    80004b6e:	f1f6                	sd	t4,224(sp)
        sd t5, 232(sp)
    80004b70:	f5fa                	sd	t5,232(sp)
        sd t6, 240(sp)
    80004b72:	f9fe                	sd	t6,240(sp)

        # call the C trap handler in trap.c
        call kerneltrap
    80004b74:	80efd0ef          	jal	80001b82 <kerneltrap>

        # restore registers.
        ld ra, 0(sp)
    80004b78:	6082                	ld	ra,0(sp)
        # ld sp, 8(sp)
        ld gp, 16(sp)
    80004b7a:	61c2                	ld	gp,16(sp)
        # not tp (contains hartid), in case we moved CPUs
        ld t0, 32(sp)
    80004b7c:	7282                	ld	t0,32(sp)
        ld t1, 40(sp)
    80004b7e:	7322                	ld	t1,40(sp)
        ld t2, 48(sp)
    80004b80:	73c2                	ld	t2,48(sp)
        ld a0, 72(sp)
    80004b82:	6526                	ld	a0,72(sp)
        ld a1, 80(sp)
    80004b84:	65c6                	ld	a1,80(sp)
        ld a2, 88(sp)
    80004b86:	6666                	ld	a2,88(sp)
        ld a3, 96(sp)
    80004b88:	7686                	ld	a3,96(sp)
        ld a4, 104(sp)
    80004b8a:	7726                	ld	a4,104(sp)
        ld a5, 112(sp)
    80004b8c:	77c6                	ld	a5,112(sp)
        ld a6, 120(sp)
    80004b8e:	7866                	ld	a6,120(sp)
        ld a7, 128(sp)
    80004b90:	688a                	ld	a7,128(sp)
        ld t3, 216(sp)
    80004b92:	6e6e                	ld	t3,216(sp)
        ld t4, 224(sp)
    80004b94:	7e8e                	ld	t4,224(sp)
        ld t5, 232(sp)
    80004b96:	7f2e                	ld	t5,232(sp)
        ld t6, 240(sp)
    80004b98:	7fce                	ld	t6,240(sp)

        addi sp, sp, 256
    80004b9a:	6111                	addi	sp,sp,256

        # return to whatever we were doing in the kernel.
        sret
    80004b9c:	10200073          	sret
	...

0000000080004bae <plicinit>:
// the riscv Platform Level Interrupt Controller (PLIC).
//

void
plicinit(void)
{
    80004bae:	1141                	addi	sp,sp,-16
    80004bb0:	e422                	sd	s0,8(sp)
    80004bb2:	0800                	addi	s0,sp,16
  // set desired IRQ priorities non-zero (otherwise disabled).
  *(uint32 *)(PLIC + UART0_IRQ * 4) = 1;
    80004bb4:	0c0007b7          	lui	a5,0xc000
    80004bb8:	4705                	li	a4,1
    80004bba:	d798                	sw	a4,40(a5)
  *(uint32 *)(PLIC + VIRTIO0_IRQ * 4) = 1;
    80004bbc:	0c0007b7          	lui	a5,0xc000
    80004bc0:	c3d8                	sw	a4,4(a5)
}
    80004bc2:	6422                	ld	s0,8(sp)
    80004bc4:	0141                	addi	sp,sp,16
    80004bc6:	8082                	ret

0000000080004bc8 <plicinithart>:

void
plicinithart(void)
{
    80004bc8:	1141                	addi	sp,sp,-16
    80004bca:	e406                	sd	ra,8(sp)
    80004bcc:	e022                	sd	s0,0(sp)
    80004bce:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80004bd0:	99efc0ef          	jal	80000d6e <cpuid>

  // set enable bits for this hart's S-mode
  // for the uart and virtio disk.
  *(uint32 *)PLIC_SENABLE(hart) = (1 << UART0_IRQ) | (1 << VIRTIO0_IRQ);
    80004bd4:	0085171b          	slliw	a4,a0,0x8
    80004bd8:	0c0027b7          	lui	a5,0xc002
    80004bdc:	97ba                	add	a5,a5,a4
    80004bde:	40200713          	li	a4,1026
    80004be2:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>

  // set this hart's S-mode priority threshold to 0.
  *(uint32 *)PLIC_SPRIORITY(hart) = 0;
    80004be6:	00d5151b          	slliw	a0,a0,0xd
    80004bea:	0c2017b7          	lui	a5,0xc201
    80004bee:	97aa                	add	a5,a5,a0
    80004bf0:	0007a023          	sw	zero,0(a5) # c201000 <_entry-0x73dff000>
}
    80004bf4:	60a2                	ld	ra,8(sp)
    80004bf6:	6402                	ld	s0,0(sp)
    80004bf8:	0141                	addi	sp,sp,16
    80004bfa:	8082                	ret

0000000080004bfc <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    80004bfc:	1141                	addi	sp,sp,-16
    80004bfe:	e406                	sd	ra,8(sp)
    80004c00:	e022                	sd	s0,0(sp)
    80004c02:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80004c04:	96afc0ef          	jal	80000d6e <cpuid>
  int irq = *(uint32 *)PLIC_SCLAIM(hart);
    80004c08:	00d5151b          	slliw	a0,a0,0xd
    80004c0c:	0c2017b7          	lui	a5,0xc201
    80004c10:	97aa                	add	a5,a5,a0
  return irq;
}
    80004c12:	43c8                	lw	a0,4(a5)
    80004c14:	60a2                	ld	ra,8(sp)
    80004c16:	6402                	ld	s0,0(sp)
    80004c18:	0141                	addi	sp,sp,16
    80004c1a:	8082                	ret

0000000080004c1c <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    80004c1c:	1101                	addi	sp,sp,-32
    80004c1e:	ec06                	sd	ra,24(sp)
    80004c20:	e822                	sd	s0,16(sp)
    80004c22:	e426                	sd	s1,8(sp)
    80004c24:	1000                	addi	s0,sp,32
    80004c26:	84aa                	mv	s1,a0
  int hart = cpuid();
    80004c28:	946fc0ef          	jal	80000d6e <cpuid>
  *(uint32 *)PLIC_SCLAIM(hart) = irq;
    80004c2c:	00d5151b          	slliw	a0,a0,0xd
    80004c30:	0c2017b7          	lui	a5,0xc201
    80004c34:	97aa                	add	a5,a5,a0
    80004c36:	c3c4                	sw	s1,4(a5)
}
    80004c38:	60e2                	ld	ra,24(sp)
    80004c3a:	6442                	ld	s0,16(sp)
    80004c3c:	64a2                	ld	s1,8(sp)
    80004c3e:	6105                	addi	sp,sp,32
    80004c40:	8082                	ret

0000000080004c42 <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    80004c42:	1141                	addi	sp,sp,-16
    80004c44:	e406                	sd	ra,8(sp)
    80004c46:	e022                	sd	s0,0(sp)
    80004c48:	0800                	addi	s0,sp,16
  if (i >= NUM)
    80004c4a:	479d                	li	a5,7
    80004c4c:	04a7ca63          	blt	a5,a0,80004ca0 <free_desc+0x5e>
    panic("free_desc 1");
  if (disk.free[i])
    80004c50:	00019797          	auipc	a5,0x19
    80004c54:	98078793          	addi	a5,a5,-1664 # 8001d5d0 <disk>
    80004c58:	97aa                	add	a5,a5,a0
    80004c5a:	0187c783          	lbu	a5,24(a5)
    80004c5e:	e7b9                	bnez	a5,80004cac <free_desc+0x6a>
    panic("free_desc 2");
  disk.desc[i].addr = 0;
    80004c60:	00451693          	slli	a3,a0,0x4
    80004c64:	00019797          	auipc	a5,0x19
    80004c68:	96c78793          	addi	a5,a5,-1684 # 8001d5d0 <disk>
    80004c6c:	6398                	ld	a4,0(a5)
    80004c6e:	9736                	add	a4,a4,a3
    80004c70:	00073023          	sd	zero,0(a4)
  disk.desc[i].len = 0;
    80004c74:	6398                	ld	a4,0(a5)
    80004c76:	9736                	add	a4,a4,a3
    80004c78:	00072423          	sw	zero,8(a4)
  disk.desc[i].flags = 0;
    80004c7c:	00071623          	sh	zero,12(a4)
  disk.desc[i].next = 0;
    80004c80:	00071723          	sh	zero,14(a4)
  disk.free[i] = 1;
    80004c84:	97aa                	add	a5,a5,a0
    80004c86:	4705                	li	a4,1
    80004c88:	00e78c23          	sb	a4,24(a5)
  wakeup(&disk.free[0]);
    80004c8c:	00019517          	auipc	a0,0x19
    80004c90:	95c50513          	addi	a0,a0,-1700 # 8001d5e8 <disk+0x18>
    80004c94:	fa6fc0ef          	jal	8000143a <wakeup>
}
    80004c98:	60a2                	ld	ra,8(sp)
    80004c9a:	6402                	ld	s0,0(sp)
    80004c9c:	0141                	addi	sp,sp,16
    80004c9e:	8082                	ret
    panic("free_desc 1");
    80004ca0:	00003517          	auipc	a0,0x3
    80004ca4:	95050513          	addi	a0,a0,-1712 # 800075f0 <etext+0x5f0>
    80004ca8:	4b5000ef          	jal	8000595c <panic>
    panic("free_desc 2");
    80004cac:	00003517          	auipc	a0,0x3
    80004cb0:	95450513          	addi	a0,a0,-1708 # 80007600 <etext+0x600>
    80004cb4:	4a9000ef          	jal	8000595c <panic>

0000000080004cb8 <virtio_disk_init>:
{
    80004cb8:	1101                	addi	sp,sp,-32
    80004cba:	ec06                	sd	ra,24(sp)
    80004cbc:	e822                	sd	s0,16(sp)
    80004cbe:	e426                	sd	s1,8(sp)
    80004cc0:	e04a                	sd	s2,0(sp)
    80004cc2:	1000                	addi	s0,sp,32
  initlock(&disk.vdisk_lock, "virtio_disk");
    80004cc4:	00003597          	auipc	a1,0x3
    80004cc8:	94c58593          	addi	a1,a1,-1716 # 80007610 <etext+0x610>
    80004ccc:	00019517          	auipc	a0,0x19
    80004cd0:	a2c50513          	addi	a0,a0,-1492 # 8001d6f8 <disk+0x128>
    80004cd4:	681000ef          	jal	80005b54 <initlock>
  if (*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80004cd8:	100017b7          	lui	a5,0x10001
    80004cdc:	4398                	lw	a4,0(a5)
    80004cde:	2701                	sext.w	a4,a4
    80004ce0:	747277b7          	lui	a5,0x74727
    80004ce4:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xb8d968a>
    80004ce8:	18f71063          	bne	a4,a5,80004e68 <virtio_disk_init+0x1b0>
      *R(VIRTIO_MMIO_VERSION) != 2 || *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80004cec:	100017b7          	lui	a5,0x10001
    80004cf0:	0791                	addi	a5,a5,4 # 10001004 <_entry-0x6fffeffc>
    80004cf2:	439c                	lw	a5,0(a5)
    80004cf4:	2781                	sext.w	a5,a5
  if (*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80004cf6:	4709                	li	a4,2
    80004cf8:	16e79863          	bne	a5,a4,80004e68 <virtio_disk_init+0x1b0>
      *R(VIRTIO_MMIO_VERSION) != 2 || *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80004cfc:	100017b7          	lui	a5,0x10001
    80004d00:	07a1                	addi	a5,a5,8 # 10001008 <_entry-0x6fffeff8>
    80004d02:	439c                	lw	a5,0(a5)
    80004d04:	2781                	sext.w	a5,a5
    80004d06:	16e79163          	bne	a5,a4,80004e68 <virtio_disk_init+0x1b0>
      *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551) {
    80004d0a:	100017b7          	lui	a5,0x10001
    80004d0e:	47d8                	lw	a4,12(a5)
    80004d10:	2701                	sext.w	a4,a4
      *R(VIRTIO_MMIO_VERSION) != 2 || *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80004d12:	554d47b7          	lui	a5,0x554d4
    80004d16:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ab2baaf>
    80004d1a:	14f71763          	bne	a4,a5,80004e68 <virtio_disk_init+0x1b0>
  *R(VIRTIO_MMIO_STATUS) = status;
    80004d1e:	100017b7          	lui	a5,0x10001
    80004d22:	0607a823          	sw	zero,112(a5) # 10001070 <_entry-0x6fffef90>
  *R(VIRTIO_MMIO_STATUS) = status;
    80004d26:	4705                	li	a4,1
    80004d28:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80004d2a:	470d                	li	a4,3
    80004d2c:	dbb8                	sw	a4,112(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    80004d2e:	10001737          	lui	a4,0x10001
    80004d32:	4b14                	lw	a3,16(a4)
  features &= ~(1 << VIRTIO_RING_F_INDIRECT_DESC);
    80004d34:	c7ffe737          	lui	a4,0xc7ffe
    80004d38:	55f70713          	addi	a4,a4,1375 # ffffffffc7ffe55f <end+0xffffffff47fd8d5f>
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    80004d3c:	8ef9                	and	a3,a3,a4
    80004d3e:	10001737          	lui	a4,0x10001
    80004d42:	d314                	sw	a3,32(a4)
  *R(VIRTIO_MMIO_STATUS) = status;
    80004d44:	472d                	li	a4,11
    80004d46:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80004d48:	07078793          	addi	a5,a5,112
  status = *R(VIRTIO_MMIO_STATUS);
    80004d4c:	439c                	lw	a5,0(a5)
    80004d4e:	0007891b          	sext.w	s2,a5
  if (!(status & VIRTIO_CONFIG_S_FEATURES_OK))
    80004d52:	8ba1                	andi	a5,a5,8
    80004d54:	12078063          	beqz	a5,80004e74 <virtio_disk_init+0x1bc>
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    80004d58:	100017b7          	lui	a5,0x10001
    80004d5c:	0207a823          	sw	zero,48(a5) # 10001030 <_entry-0x6fffefd0>
  if (*R(VIRTIO_MMIO_QUEUE_READY))
    80004d60:	100017b7          	lui	a5,0x10001
    80004d64:	04478793          	addi	a5,a5,68 # 10001044 <_entry-0x6fffefbc>
    80004d68:	439c                	lw	a5,0(a5)
    80004d6a:	2781                	sext.w	a5,a5
    80004d6c:	10079a63          	bnez	a5,80004e80 <virtio_disk_init+0x1c8>
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    80004d70:	100017b7          	lui	a5,0x10001
    80004d74:	03478793          	addi	a5,a5,52 # 10001034 <_entry-0x6fffefcc>
    80004d78:	439c                	lw	a5,0(a5)
    80004d7a:	2781                	sext.w	a5,a5
  if (max == 0)
    80004d7c:	10078863          	beqz	a5,80004e8c <virtio_disk_init+0x1d4>
  if (max < NUM)
    80004d80:	471d                	li	a4,7
    80004d82:	10f77b63          	bgeu	a4,a5,80004e98 <virtio_disk_init+0x1e0>
  disk.desc = kalloc();
    80004d86:	b70fb0ef          	jal	800000f6 <kalloc>
    80004d8a:	00019497          	auipc	s1,0x19
    80004d8e:	84648493          	addi	s1,s1,-1978 # 8001d5d0 <disk>
    80004d92:	e088                	sd	a0,0(s1)
  disk.avail = kalloc();
    80004d94:	b62fb0ef          	jal	800000f6 <kalloc>
    80004d98:	e488                	sd	a0,8(s1)
  disk.used = kalloc();
    80004d9a:	b5cfb0ef          	jal	800000f6 <kalloc>
    80004d9e:	87aa                	mv	a5,a0
    80004da0:	e888                	sd	a0,16(s1)
  if (!disk.desc || !disk.avail || !disk.used)
    80004da2:	6088                	ld	a0,0(s1)
    80004da4:	10050063          	beqz	a0,80004ea4 <virtio_disk_init+0x1ec>
    80004da8:	00019717          	auipc	a4,0x19
    80004dac:	83073703          	ld	a4,-2000(a4) # 8001d5d8 <disk+0x8>
    80004db0:	0e070a63          	beqz	a4,80004ea4 <virtio_disk_init+0x1ec>
    80004db4:	0e078863          	beqz	a5,80004ea4 <virtio_disk_init+0x1ec>
  memset(disk.desc, 0, PGSIZE);
    80004db8:	6605                	lui	a2,0x1
    80004dba:	4581                	li	a1,0
    80004dbc:	b78fb0ef          	jal	80000134 <memset>
  memset(disk.avail, 0, PGSIZE);
    80004dc0:	00019497          	auipc	s1,0x19
    80004dc4:	81048493          	addi	s1,s1,-2032 # 8001d5d0 <disk>
    80004dc8:	6605                	lui	a2,0x1
    80004dca:	4581                	li	a1,0
    80004dcc:	6488                	ld	a0,8(s1)
    80004dce:	b66fb0ef          	jal	80000134 <memset>
  memset(disk.used, 0, PGSIZE);
    80004dd2:	6605                	lui	a2,0x1
    80004dd4:	4581                	li	a1,0
    80004dd6:	6888                	ld	a0,16(s1)
    80004dd8:	b5cfb0ef          	jal	80000134 <memset>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    80004ddc:	100017b7          	lui	a5,0x10001
    80004de0:	4721                	li	a4,8
    80004de2:	df98                	sw	a4,56(a5)
  *R(VIRTIO_MMIO_QUEUE_DESC_LOW) = (uint64)disk.desc;
    80004de4:	4098                	lw	a4,0(s1)
    80004de6:	100017b7          	lui	a5,0x10001
    80004dea:	08e7a023          	sw	a4,128(a5) # 10001080 <_entry-0x6fffef80>
  *R(VIRTIO_MMIO_QUEUE_DESC_HIGH) = (uint64)disk.desc >> 32;
    80004dee:	40d8                	lw	a4,4(s1)
    80004df0:	100017b7          	lui	a5,0x10001
    80004df4:	08e7a223          	sw	a4,132(a5) # 10001084 <_entry-0x6fffef7c>
  *R(VIRTIO_MMIO_DRIVER_DESC_LOW) = (uint64)disk.avail;
    80004df8:	649c                	ld	a5,8(s1)
    80004dfa:	0007869b          	sext.w	a3,a5
    80004dfe:	10001737          	lui	a4,0x10001
    80004e02:	08d72823          	sw	a3,144(a4) # 10001090 <_entry-0x6fffef70>
  *R(VIRTIO_MMIO_DRIVER_DESC_HIGH) = (uint64)disk.avail >> 32;
    80004e06:	9781                	srai	a5,a5,0x20
    80004e08:	10001737          	lui	a4,0x10001
    80004e0c:	08f72a23          	sw	a5,148(a4) # 10001094 <_entry-0x6fffef6c>
  *R(VIRTIO_MMIO_DEVICE_DESC_LOW) = (uint64)disk.used;
    80004e10:	689c                	ld	a5,16(s1)
    80004e12:	0007869b          	sext.w	a3,a5
    80004e16:	10001737          	lui	a4,0x10001
    80004e1a:	0ad72023          	sw	a3,160(a4) # 100010a0 <_entry-0x6fffef60>
  *R(VIRTIO_MMIO_DEVICE_DESC_HIGH) = (uint64)disk.used >> 32;
    80004e1e:	9781                	srai	a5,a5,0x20
    80004e20:	10001737          	lui	a4,0x10001
    80004e24:	0af72223          	sw	a5,164(a4) # 100010a4 <_entry-0x6fffef5c>
  *R(VIRTIO_MMIO_QUEUE_READY) = 0x1;
    80004e28:	10001737          	lui	a4,0x10001
    80004e2c:	4785                	li	a5,1
    80004e2e:	c37c                	sw	a5,68(a4)
    disk.free[i] = 1;
    80004e30:	00f48c23          	sb	a5,24(s1)
    80004e34:	00f48ca3          	sb	a5,25(s1)
    80004e38:	00f48d23          	sb	a5,26(s1)
    80004e3c:	00f48da3          	sb	a5,27(s1)
    80004e40:	00f48e23          	sb	a5,28(s1)
    80004e44:	00f48ea3          	sb	a5,29(s1)
    80004e48:	00f48f23          	sb	a5,30(s1)
    80004e4c:	00f48fa3          	sb	a5,31(s1)
  status |= VIRTIO_CONFIG_S_DRIVER_OK;
    80004e50:	00496913          	ori	s2,s2,4
  *R(VIRTIO_MMIO_STATUS) = status;
    80004e54:	100017b7          	lui	a5,0x10001
    80004e58:	0727a823          	sw	s2,112(a5) # 10001070 <_entry-0x6fffef90>
}
    80004e5c:	60e2                	ld	ra,24(sp)
    80004e5e:	6442                	ld	s0,16(sp)
    80004e60:	64a2                	ld	s1,8(sp)
    80004e62:	6902                	ld	s2,0(sp)
    80004e64:	6105                	addi	sp,sp,32
    80004e66:	8082                	ret
    panic("could not find virtio disk");
    80004e68:	00002517          	auipc	a0,0x2
    80004e6c:	7b850513          	addi	a0,a0,1976 # 80007620 <etext+0x620>
    80004e70:	2ed000ef          	jal	8000595c <panic>
    panic("virtio disk FEATURES_OK unset");
    80004e74:	00002517          	auipc	a0,0x2
    80004e78:	7cc50513          	addi	a0,a0,1996 # 80007640 <etext+0x640>
    80004e7c:	2e1000ef          	jal	8000595c <panic>
    panic("virtio disk should not be ready");
    80004e80:	00002517          	auipc	a0,0x2
    80004e84:	7e050513          	addi	a0,a0,2016 # 80007660 <etext+0x660>
    80004e88:	2d5000ef          	jal	8000595c <panic>
    panic("virtio disk has no queue 0");
    80004e8c:	00002517          	auipc	a0,0x2
    80004e90:	7f450513          	addi	a0,a0,2036 # 80007680 <etext+0x680>
    80004e94:	2c9000ef          	jal	8000595c <panic>
    panic("virtio disk max queue too short");
    80004e98:	00003517          	auipc	a0,0x3
    80004e9c:	80850513          	addi	a0,a0,-2040 # 800076a0 <etext+0x6a0>
    80004ea0:	2bd000ef          	jal	8000595c <panic>
    panic("virtio disk kalloc");
    80004ea4:	00003517          	auipc	a0,0x3
    80004ea8:	81c50513          	addi	a0,a0,-2020 # 800076c0 <etext+0x6c0>
    80004eac:	2b1000ef          	jal	8000595c <panic>

0000000080004eb0 <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    80004eb0:	7159                	addi	sp,sp,-112
    80004eb2:	f486                	sd	ra,104(sp)
    80004eb4:	f0a2                	sd	s0,96(sp)
    80004eb6:	eca6                	sd	s1,88(sp)
    80004eb8:	e8ca                	sd	s2,80(sp)
    80004eba:	e4ce                	sd	s3,72(sp)
    80004ebc:	e0d2                	sd	s4,64(sp)
    80004ebe:	fc56                	sd	s5,56(sp)
    80004ec0:	f85a                	sd	s6,48(sp)
    80004ec2:	f45e                	sd	s7,40(sp)
    80004ec4:	f062                	sd	s8,32(sp)
    80004ec6:	ec66                	sd	s9,24(sp)
    80004ec8:	1880                	addi	s0,sp,112
    80004eca:	8a2a                	mv	s4,a0
    80004ecc:	8bae                	mv	s7,a1
  uint64 sector = b->blockno * (BSIZE / 512);
    80004ece:	00c52c83          	lw	s9,12(a0)
    80004ed2:	001c9c9b          	slliw	s9,s9,0x1
    80004ed6:	1c82                	slli	s9,s9,0x20
    80004ed8:	020cdc93          	srli	s9,s9,0x20

  acquire(&disk.vdisk_lock);
    80004edc:	00019517          	auipc	a0,0x19
    80004ee0:	81c50513          	addi	a0,a0,-2020 # 8001d6f8 <disk+0x128>
    80004ee4:	4e7000ef          	jal	80005bca <acquire>
  for (int i = 0; i < 3; i++) {
    80004ee8:	4981                	li	s3,0
  for (int i = 0; i < NUM; i++) {
    80004eea:	44a1                	li	s1,8
      disk.free[i] = 0;
    80004eec:	00018b17          	auipc	s6,0x18
    80004ef0:	6e4b0b13          	addi	s6,s6,1764 # 8001d5d0 <disk>
  for (int i = 0; i < 3; i++) {
    80004ef4:	4a8d                	li	s5,3
  int idx[3];
  while (1) {
    if (alloc3_desc(idx) == 0) {
      break;
    }
    sleep_prepare(&disk.free[0]);
    80004ef6:	00018c17          	auipc	s8,0x18
    80004efa:	6f2c0c13          	addi	s8,s8,1778 # 8001d5e8 <disk+0x18>
    80004efe:	a0bd                	j	80004f6c <virtio_disk_rw+0xbc>
      disk.free[i] = 0;
    80004f00:	00fb0733          	add	a4,s6,a5
    80004f04:	00070c23          	sb	zero,24(a4) # 10001018 <_entry-0x6fffefe8>
    idx[i] = alloc_desc();
    80004f08:	c19c                	sw	a5,0(a1)
    if (idx[i] < 0) {
    80004f0a:	0207c563          	bltz	a5,80004f34 <virtio_disk_rw+0x84>
  for (int i = 0; i < 3; i++) {
    80004f0e:	2905                	addiw	s2,s2,1
    80004f10:	0611                	addi	a2,a2,4 # 1004 <_entry-0x7fffeffc>
    80004f12:	07590163          	beq	s2,s5,80004f74 <virtio_disk_rw+0xc4>
    idx[i] = alloc_desc();
    80004f16:	85b2                	mv	a1,a2
  for (int i = 0; i < NUM; i++) {
    80004f18:	00018717          	auipc	a4,0x18
    80004f1c:	6b870713          	addi	a4,a4,1720 # 8001d5d0 <disk>
    80004f20:	87ce                	mv	a5,s3
    if (disk.free[i]) {
    80004f22:	01874683          	lbu	a3,24(a4)
    80004f26:	fee9                	bnez	a3,80004f00 <virtio_disk_rw+0x50>
  for (int i = 0; i < NUM; i++) {
    80004f28:	2785                	addiw	a5,a5,1
    80004f2a:	0705                	addi	a4,a4,1
    80004f2c:	fe979be3          	bne	a5,s1,80004f22 <virtio_disk_rw+0x72>
    idx[i] = alloc_desc();
    80004f30:	57fd                	li	a5,-1
    80004f32:	c19c                	sw	a5,0(a1)
      for (int j = 0; j < i; j++)
    80004f34:	01205d63          	blez	s2,80004f4e <virtio_disk_rw+0x9e>
        free_desc(idx[j]);
    80004f38:	f9042503          	lw	a0,-112(s0)
    80004f3c:	d07ff0ef          	jal	80004c42 <free_desc>
      for (int j = 0; j < i; j++)
    80004f40:	4785                	li	a5,1
    80004f42:	0127d663          	bge	a5,s2,80004f4e <virtio_disk_rw+0x9e>
        free_desc(idx[j]);
    80004f46:	f9442503          	lw	a0,-108(s0)
    80004f4a:	cf9ff0ef          	jal	80004c42 <free_desc>
    sleep_prepare(&disk.free[0]);
    80004f4e:	8562                	mv	a0,s8
    80004f50:	c7efc0ef          	jal	800013ce <sleep_prepare>
    release(&disk.vdisk_lock);
    80004f54:	00018917          	auipc	s2,0x18
    80004f58:	7a490913          	addi	s2,s2,1956 # 8001d6f8 <disk+0x128>
    80004f5c:	854a                	mv	a0,s2
    80004f5e:	4f9000ef          	jal	80005c56 <release>
    sleep();
    80004f62:	ca8fc0ef          	jal	8000140a <sleep>
    acquire(&disk.vdisk_lock);
    80004f66:	854a                	mv	a0,s2
    80004f68:	463000ef          	jal	80005bca <acquire>
  for (int i = 0; i < 3; i++) {
    80004f6c:	f9040613          	addi	a2,s0,-112
    80004f70:	894e                	mv	s2,s3
    80004f72:	b755                	j	80004f16 <virtio_disk_rw+0x66>
  }

  // format the three descriptors.
  // qemu's virtio-blk.c reads them.

  struct virtio_blk_req *buf0 = &disk.ops[idx[0]];
    80004f74:	f9042503          	lw	a0,-112(s0)
    80004f78:	00451693          	slli	a3,a0,0x4

  if (write)
    80004f7c:	00018797          	auipc	a5,0x18
    80004f80:	65478793          	addi	a5,a5,1620 # 8001d5d0 <disk>
    80004f84:	00a50713          	addi	a4,a0,10
    80004f88:	0712                	slli	a4,a4,0x4
    80004f8a:	973e                	add	a4,a4,a5
    80004f8c:	01703633          	snez	a2,s7
    80004f90:	c710                	sw	a2,8(a4)
    buf0->type = VIRTIO_BLK_T_OUT; // write the disk
  else
    buf0->type = VIRTIO_BLK_T_IN; // read the disk
  buf0->reserved = 0;
    80004f92:	00072623          	sw	zero,12(a4)
  buf0->sector = sector;
    80004f96:	01973823          	sd	s9,16(a4)

  disk.desc[idx[0]].addr = (uint64)buf0;
    80004f9a:	6398                	ld	a4,0(a5)
    80004f9c:	9736                	add	a4,a4,a3
  struct virtio_blk_req *buf0 = &disk.ops[idx[0]];
    80004f9e:	0a868613          	addi	a2,a3,168
    80004fa2:	963e                	add	a2,a2,a5
  disk.desc[idx[0]].addr = (uint64)buf0;
    80004fa4:	e310                	sd	a2,0(a4)
  disk.desc[idx[0]].len = sizeof(struct virtio_blk_req);
    80004fa6:	6390                	ld	a2,0(a5)
    80004fa8:	00d605b3          	add	a1,a2,a3
    80004fac:	4741                	li	a4,16
    80004fae:	c598                	sw	a4,8(a1)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    80004fb0:	4805                	li	a6,1
    80004fb2:	01059623          	sh	a6,12(a1)
  disk.desc[idx[0]].next = idx[1];
    80004fb6:	f9442703          	lw	a4,-108(s0)
    80004fba:	00e59723          	sh	a4,14(a1)

  disk.desc[idx[1]].addr = (uint64)b->data;
    80004fbe:	0712                	slli	a4,a4,0x4
    80004fc0:	963a                	add	a2,a2,a4
    80004fc2:	058a0593          	addi	a1,s4,88
    80004fc6:	e20c                	sd	a1,0(a2)
  disk.desc[idx[1]].len = BSIZE;
    80004fc8:	0007b883          	ld	a7,0(a5)
    80004fcc:	9746                	add	a4,a4,a7
    80004fce:	40000613          	li	a2,1024
    80004fd2:	c710                	sw	a2,8(a4)
  if (write)
    80004fd4:	001bb613          	seqz	a2,s7
    80004fd8:	0016161b          	slliw	a2,a2,0x1
    disk.desc[idx[1]].flags = 0; // device reads b->data
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    80004fdc:	00166613          	ori	a2,a2,1
    80004fe0:	00c71623          	sh	a2,12(a4)
  disk.desc[idx[1]].next = idx[2];
    80004fe4:	f9842583          	lw	a1,-104(s0)
    80004fe8:	00b71723          	sh	a1,14(a4)

  disk.info[idx[0]].status = 0xff; // device writes 0 on success
    80004fec:	00250613          	addi	a2,a0,2
    80004ff0:	0612                	slli	a2,a2,0x4
    80004ff2:	963e                	add	a2,a2,a5
    80004ff4:	577d                	li	a4,-1
    80004ff6:	00e60823          	sb	a4,16(a2)
  disk.desc[idx[2]].addr = (uint64)&disk.info[idx[0]].status;
    80004ffa:	0592                	slli	a1,a1,0x4
    80004ffc:	98ae                	add	a7,a7,a1
    80004ffe:	03068713          	addi	a4,a3,48
    80005002:	973e                	add	a4,a4,a5
    80005004:	00e8b023          	sd	a4,0(a7)
  disk.desc[idx[2]].len = 1;
    80005008:	6398                	ld	a4,0(a5)
    8000500a:	972e                	add	a4,a4,a1
    8000500c:	01072423          	sw	a6,8(a4)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    80005010:	4689                	li	a3,2
    80005012:	00d71623          	sh	a3,12(a4)
  disk.desc[idx[2]].next = 0;
    80005016:	00071723          	sh	zero,14(a4)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    8000501a:	010a2223          	sw	a6,4(s4)
  disk.info[idx[0]].b = b;
    8000501e:	01463423          	sd	s4,8(a2)

  // tell the device the first index in our chain of descriptors.
  disk.avail->ring[disk.avail->idx % NUM] = idx[0];
    80005022:	6794                	ld	a3,8(a5)
    80005024:	0026d703          	lhu	a4,2(a3)
    80005028:	8b1d                	andi	a4,a4,7
    8000502a:	0706                	slli	a4,a4,0x1
    8000502c:	96ba                	add	a3,a3,a4
    8000502e:	00a69223          	sh	a0,4(a3)

// fence for memory-mapped IO
static inline void
io_fence()
{
  asm volatile("fence iorw, iorw" ::: "memory");
    80005032:	0ff0000f          	fence

  io_fence();

  // tell the device another avail ring entry is available.
  disk.avail->idx += 1; // not % NUM ...
    80005036:	6798                	ld	a4,8(a5)
    80005038:	00275783          	lhu	a5,2(a4)
    8000503c:	2785                	addiw	a5,a5,1
    8000503e:	00f71123          	sh	a5,2(a4)
    80005042:	0ff0000f          	fence

  io_fence();

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    80005046:	100017b7          	lui	a5,0x10001
    8000504a:	0407a823          	sw	zero,80(a5) # 10001050 <_entry-0x6fffefb0>

  // Wait for virtio_disk_intr() to say request has finished.
  while (b->disk == 1) {
    8000504e:	004a2783          	lw	a5,4(s4)
    sleep_prepare(b);
    release(&disk.vdisk_lock);
    80005052:	00018497          	auipc	s1,0x18
    80005056:	6a648493          	addi	s1,s1,1702 # 8001d6f8 <disk+0x128>
  while (b->disk == 1) {
    8000505a:	4905                	li	s2,1
    8000505c:	03079163          	bne	a5,a6,8000507e <virtio_disk_rw+0x1ce>
    sleep_prepare(b);
    80005060:	8552                	mv	a0,s4
    80005062:	b6cfc0ef          	jal	800013ce <sleep_prepare>
    release(&disk.vdisk_lock);
    80005066:	8526                	mv	a0,s1
    80005068:	3ef000ef          	jal	80005c56 <release>
    sleep();
    8000506c:	b9efc0ef          	jal	8000140a <sleep>
    acquire(&disk.vdisk_lock);
    80005070:	8526                	mv	a0,s1
    80005072:	359000ef          	jal	80005bca <acquire>
  while (b->disk == 1) {
    80005076:	004a2783          	lw	a5,4(s4)
    8000507a:	ff2783e3          	beq	a5,s2,80005060 <virtio_disk_rw+0x1b0>
  }

  disk.info[idx[0]].b = 0;
    8000507e:	f9042903          	lw	s2,-112(s0)
    80005082:	00290713          	addi	a4,s2,2
    80005086:	0712                	slli	a4,a4,0x4
    80005088:	00018797          	auipc	a5,0x18
    8000508c:	54878793          	addi	a5,a5,1352 # 8001d5d0 <disk>
    80005090:	97ba                	add	a5,a5,a4
    80005092:	0007b423          	sd	zero,8(a5)
    int flag = disk.desc[i].flags;
    80005096:	00018997          	auipc	s3,0x18
    8000509a:	53a98993          	addi	s3,s3,1338 # 8001d5d0 <disk>
    8000509e:	00491713          	slli	a4,s2,0x4
    800050a2:	0009b783          	ld	a5,0(s3)
    800050a6:	97ba                	add	a5,a5,a4
    800050a8:	00c7d483          	lhu	s1,12(a5)
    int nxt = disk.desc[i].next;
    800050ac:	854a                	mv	a0,s2
    800050ae:	00e7d903          	lhu	s2,14(a5)
    free_desc(i);
    800050b2:	b91ff0ef          	jal	80004c42 <free_desc>
    if (flag & VRING_DESC_F_NEXT)
    800050b6:	8885                	andi	s1,s1,1
    800050b8:	f0fd                	bnez	s1,8000509e <virtio_disk_rw+0x1ee>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    800050ba:	00018517          	auipc	a0,0x18
    800050be:	63e50513          	addi	a0,a0,1598 # 8001d6f8 <disk+0x128>
    800050c2:	395000ef          	jal	80005c56 <release>
}
    800050c6:	70a6                	ld	ra,104(sp)
    800050c8:	7406                	ld	s0,96(sp)
    800050ca:	64e6                	ld	s1,88(sp)
    800050cc:	6946                	ld	s2,80(sp)
    800050ce:	69a6                	ld	s3,72(sp)
    800050d0:	6a06                	ld	s4,64(sp)
    800050d2:	7ae2                	ld	s5,56(sp)
    800050d4:	7b42                	ld	s6,48(sp)
    800050d6:	7ba2                	ld	s7,40(sp)
    800050d8:	7c02                	ld	s8,32(sp)
    800050da:	6ce2                	ld	s9,24(sp)
    800050dc:	6165                	addi	sp,sp,112
    800050de:	8082                	ret

00000000800050e0 <virtio_disk_intr>:

void
virtio_disk_intr()
{
    800050e0:	1101                	addi	sp,sp,-32
    800050e2:	ec06                	sd	ra,24(sp)
    800050e4:	e822                	sd	s0,16(sp)
    800050e6:	e426                	sd	s1,8(sp)
    800050e8:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    800050ea:	00018497          	auipc	s1,0x18
    800050ee:	4e648493          	addi	s1,s1,1254 # 8001d5d0 <disk>
    800050f2:	00018517          	auipc	a0,0x18
    800050f6:	60650513          	addi	a0,a0,1542 # 8001d6f8 <disk+0x128>
    800050fa:	2d1000ef          	jal	80005bca <acquire>
  // we've seen this interrupt, which the following line does.
  // this may race with the device writing new entries to
  // the "used" ring, in which case we may process the new
  // completion entries in this interrupt, and have nothing to do
  // in the next interrupt, which is harmless.
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    800050fe:	100017b7          	lui	a5,0x10001
    80005102:	53b8                	lw	a4,96(a5)
    80005104:	8b0d                	andi	a4,a4,3
    80005106:	100017b7          	lui	a5,0x10001
    8000510a:	d3f8                	sw	a4,100(a5)
    8000510c:	0ff0000f          	fence
  io_fence();

  // the device increments disk.used->idx when it
  // adds an entry to the used ring.

  while (disk.used_idx != disk.used->idx) {
    80005110:	689c                	ld	a5,16(s1)
    80005112:	0204d703          	lhu	a4,32(s1)
    80005116:	0027d783          	lhu	a5,2(a5) # 10001002 <_entry-0x6fffeffe>
    8000511a:	04f70663          	beq	a4,a5,80005166 <virtio_disk_intr+0x86>
    8000511e:	0ff0000f          	fence
    io_fence();
    int id = disk.used->ring[disk.used_idx % NUM].id;
    80005122:	6898                	ld	a4,16(s1)
    80005124:	0204d783          	lhu	a5,32(s1)
    80005128:	8b9d                	andi	a5,a5,7
    8000512a:	078e                	slli	a5,a5,0x3
    8000512c:	97ba                	add	a5,a5,a4
    8000512e:	43dc                	lw	a5,4(a5)

    if (disk.info[id].status != 0)
    80005130:	00278713          	addi	a4,a5,2
    80005134:	0712                	slli	a4,a4,0x4
    80005136:	9726                	add	a4,a4,s1
    80005138:	01074703          	lbu	a4,16(a4)
    8000513c:	e321                	bnez	a4,8000517c <virtio_disk_intr+0x9c>
      panic("virtio_disk_intr status");

    struct buf *b = disk.info[id].b;
    8000513e:	0789                	addi	a5,a5,2
    80005140:	0792                	slli	a5,a5,0x4
    80005142:	97a6                	add	a5,a5,s1
    80005144:	6788                	ld	a0,8(a5)
    b->disk = 0; // disk is done with buf
    80005146:	00052223          	sw	zero,4(a0)
    wakeup(b);
    8000514a:	af0fc0ef          	jal	8000143a <wakeup>

    disk.used_idx += 1;
    8000514e:	0204d783          	lhu	a5,32(s1)
    80005152:	2785                	addiw	a5,a5,1
    80005154:	17c2                	slli	a5,a5,0x30
    80005156:	93c1                	srli	a5,a5,0x30
    80005158:	02f49023          	sh	a5,32(s1)
  while (disk.used_idx != disk.used->idx) {
    8000515c:	6898                	ld	a4,16(s1)
    8000515e:	00275703          	lhu	a4,2(a4)
    80005162:	faf71ee3          	bne	a4,a5,8000511e <virtio_disk_intr+0x3e>
  }

  release(&disk.vdisk_lock);
    80005166:	00018517          	auipc	a0,0x18
    8000516a:	59250513          	addi	a0,a0,1426 # 8001d6f8 <disk+0x128>
    8000516e:	2e9000ef          	jal	80005c56 <release>
}
    80005172:	60e2                	ld	ra,24(sp)
    80005174:	6442                	ld	s0,16(sp)
    80005176:	64a2                	ld	s1,8(sp)
    80005178:	6105                	addi	sp,sp,32
    8000517a:	8082                	ret
      panic("virtio_disk_intr status");
    8000517c:	00002517          	auipc	a0,0x2
    80005180:	55c50513          	addi	a0,a0,1372 # 800076d8 <etext+0x6d8>
    80005184:	7d8000ef          	jal	8000595c <panic>

0000000080005188 <timerinit>:
}

// ask each hart to generate timer interrupts.
void
timerinit()
{
    80005188:	1141                	addi	sp,sp,-16
    8000518a:	e422                	sd	s0,8(sp)
    8000518c:	0800                	addi	s0,sp,16
  asm volatile("csrr %0, 0x30a" : "=r"(x));
    8000518e:	30a027f3          	csrr	a5,0x30a
  // enable the sstc extension (i.e. stimecmp).
  w_menvcfg(r_menvcfg() | MENVCFG_STCE);
    80005192:	577d                	li	a4,-1
    80005194:	177e                	slli	a4,a4,0x3f
    80005196:	8fd9                	or	a5,a5,a4
  asm volatile("csrw 0x30a, %0" : : "r"(x));
    80005198:	30a79073          	csrw	0x30a,a5
  asm volatile("csrr %0, mcounteren" : "=r"(x));
    8000519c:	306027f3          	csrr	a5,mcounteren

  // allow supervisor to use stimecmp and time.
  w_mcounteren(r_mcounteren() | 2);
    800051a0:	0027e793          	ori	a5,a5,2
  asm volatile("csrw mcounteren, %0" : : "r"(x));
    800051a4:	30679073          	csrw	mcounteren,a5
  asm volatile("csrr %0, time" : "=r"(x));
    800051a8:	c01027f3          	rdtime	a5

  // ask for the very first timer interrupt.
  w_stimecmp(r_time() + 1000000);
    800051ac:	000f4737          	lui	a4,0xf4
    800051b0:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x7ff0bdc0>
    800051b4:	97ba                	add	a5,a5,a4
  asm volatile("csrw 0x14d, %0" : : "r"(x));
    800051b6:	14d79073          	csrw	stimecmp,a5
}
    800051ba:	6422                	ld	s0,8(sp)
    800051bc:	0141                	addi	sp,sp,16
    800051be:	8082                	ret

00000000800051c0 <start>:
{
    800051c0:	1141                	addi	sp,sp,-16
    800051c2:	e406                	sd	ra,8(sp)
    800051c4:	e022                	sd	s0,0(sp)
    800051c6:	0800                	addi	s0,sp,16
  asm volatile("csrr %0, mstatus" : "=r"(x));
    800051c8:	300027f3          	csrr	a5,mstatus
  x &= ~MSTATUS_MPP_MASK;
    800051cc:	7779                	lui	a4,0xffffe
    800051ce:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7ffd8fff>
    800051d2:	8ff9                	and	a5,a5,a4
  x |= MSTATUS_MPP_S;
    800051d4:	6705                	lui	a4,0x1
    800051d6:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    800051da:	8fd9                	or	a5,a5,a4
  asm volatile("csrw mstatus, %0" : : "r"(x));
    800051dc:	30079073          	csrw	mstatus,a5
  asm volatile("csrw mepc, %0" : : "r"(x));
    800051e0:	ffffb797          	auipc	a5,0xffffb
    800051e4:	0ee78793          	addi	a5,a5,238 # 800002ce <main>
    800051e8:	34179073          	csrw	mepc,a5
  asm volatile("csrw satp, %0" : : "r"(x));
    800051ec:	4781                	li	a5,0
    800051ee:	18079073          	csrw	satp,a5
  asm volatile("csrw medeleg, %0" : : "r"(x));
    800051f2:	67c1                	lui	a5,0x10
    800051f4:	17fd                	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    800051f6:	30279073          	csrw	medeleg,a5
  asm volatile("csrw mideleg, %0" : : "r"(x));
    800051fa:	30379073          	csrw	mideleg,a5
  asm volatile("csrr %0, sie" : "=r"(x));
    800051fe:	104027f3          	csrr	a5,sie
  w_sie(r_sie() | SIE_SEIE | SIE_STIE);
    80005202:	2207e793          	ori	a5,a5,544
  asm volatile("csrw sie, %0" : : "r"(x));
    80005206:	10479073          	csrw	sie,a5
  asm volatile("csrw pmpaddr0, %0" : : "r"(x));
    8000520a:	57fd                	li	a5,-1
    8000520c:	83a9                	srli	a5,a5,0xa
    8000520e:	3b079073          	csrw	pmpaddr0,a5
  asm volatile("csrw pmpcfg0, %0" : : "r"(x));
    80005212:	47bd                	li	a5,15
    80005214:	3a079073          	csrw	pmpcfg0,a5
  asm volatile("csrr %0, 0x30a" : "=r"(x));
    80005218:	30a027f3          	csrr	a5,0x30a
  w_menvcfg(r_menvcfg() | MENVCFG_ADUE);
    8000521c:	4705                	li	a4,1
    8000521e:	1776                	slli	a4,a4,0x3d
    80005220:	8fd9                	or	a5,a5,a4
  asm volatile("csrw 0x30a, %0" : : "r"(x));
    80005222:	30a79073          	csrw	0x30a,a5
  timerinit();
    80005226:	f63ff0ef          	jal	80005188 <timerinit>
  asm volatile("csrr %0, mhartid" : "=r"(x));
    8000522a:	f14027f3          	csrr	a5,mhartid
  w_tp(id);
    8000522e:	2781                	sext.w	a5,a5
  asm volatile("mv tp, %0" : : "r"(x));
    80005230:	823e                	mv	tp,a5
  asm volatile("mret");
    80005232:	30200073          	mret
}
    80005236:	60a2                	ld	ra,8(sp)
    80005238:	6402                	ld	s0,0(sp)
    8000523a:	0141                	addi	sp,sp,16
    8000523c:	8082                	ret

000000008000523e <consolewrite>:
// user write() system calls to the console go here.
// uses sleep() and UART interrupts.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    8000523e:	7119                	addi	sp,sp,-128
    80005240:	fc86                	sd	ra,120(sp)
    80005242:	f8a2                	sd	s0,112(sp)
    80005244:	f4a6                	sd	s1,104(sp)
    80005246:	0100                	addi	s0,sp,128
  char buf[32]; // move batches from user space to uart.
  int i = 0;

  while (i < n) {
    80005248:	06c05a63          	blez	a2,800052bc <consolewrite+0x7e>
    8000524c:	f0ca                	sd	s2,96(sp)
    8000524e:	ecce                	sd	s3,88(sp)
    80005250:	e8d2                	sd	s4,80(sp)
    80005252:	e4d6                	sd	s5,72(sp)
    80005254:	e0da                	sd	s6,64(sp)
    80005256:	fc5e                	sd	s7,56(sp)
    80005258:	f862                	sd	s8,48(sp)
    8000525a:	f466                	sd	s9,40(sp)
    8000525c:	8aaa                	mv	s5,a0
    8000525e:	8b2e                	mv	s6,a1
    80005260:	8a32                	mv	s4,a2
  int i = 0;
    80005262:	4481                	li	s1,0
    int nn = sizeof(buf);
    if (nn > n - i)
    80005264:	02000c13          	li	s8,32
    80005268:	02000c93          	li	s9,32
      nn = n - i;
    if (either_copyin(buf, user_src, src + i, nn) == -1)
    8000526c:	5bfd                	li	s7,-1
    8000526e:	a035                	j	8000529a <consolewrite+0x5c>
    if (nn > n - i)
    80005270:	0009099b          	sext.w	s3,s2
    if (either_copyin(buf, user_src, src + i, nn) == -1)
    80005274:	86ce                	mv	a3,s3
    80005276:	01648633          	add	a2,s1,s6
    8000527a:	85d6                	mv	a1,s5
    8000527c:	f8040513          	addi	a0,s0,-128
    80005280:	d28fc0ef          	jal	800017a8 <either_copyin>
    80005284:	03750e63          	beq	a0,s7,800052c0 <consolewrite+0x82>
      break;
    uartwrite(buf, nn);
    80005288:	85ce                	mv	a1,s3
    8000528a:	f8040513          	addi	a0,s0,-128
    8000528e:	786000ef          	jal	80005a14 <uartwrite>
    i += nn;
    80005292:	009904bb          	addw	s1,s2,s1
  while (i < n) {
    80005296:	0144da63          	bge	s1,s4,800052aa <consolewrite+0x6c>
    if (nn > n - i)
    8000529a:	409a093b          	subw	s2,s4,s1
    8000529e:	0009079b          	sext.w	a5,s2
    800052a2:	fcfc57e3          	bge	s8,a5,80005270 <consolewrite+0x32>
    800052a6:	8966                	mv	s2,s9
    800052a8:	b7e1                	j	80005270 <consolewrite+0x32>
    800052aa:	7906                	ld	s2,96(sp)
    800052ac:	69e6                	ld	s3,88(sp)
    800052ae:	6a46                	ld	s4,80(sp)
    800052b0:	6aa6                	ld	s5,72(sp)
    800052b2:	6b06                	ld	s6,64(sp)
    800052b4:	7be2                	ld	s7,56(sp)
    800052b6:	7c42                	ld	s8,48(sp)
    800052b8:	7ca2                	ld	s9,40(sp)
    800052ba:	a819                	j	800052d0 <consolewrite+0x92>
  int i = 0;
    800052bc:	4481                	li	s1,0
    800052be:	a809                	j	800052d0 <consolewrite+0x92>
    800052c0:	7906                	ld	s2,96(sp)
    800052c2:	69e6                	ld	s3,88(sp)
    800052c4:	6a46                	ld	s4,80(sp)
    800052c6:	6aa6                	ld	s5,72(sp)
    800052c8:	6b06                	ld	s6,64(sp)
    800052ca:	7be2                	ld	s7,56(sp)
    800052cc:	7c42                	ld	s8,48(sp)
    800052ce:	7ca2                	ld	s9,40(sp)
  }

  return i;
}
    800052d0:	8526                	mv	a0,s1
    800052d2:	70e6                	ld	ra,120(sp)
    800052d4:	7446                	ld	s0,112(sp)
    800052d6:	74a6                	ld	s1,104(sp)
    800052d8:	6109                	addi	sp,sp,128
    800052da:	8082                	ret

00000000800052dc <consoleread>:
// user_dst indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    800052dc:	711d                	addi	sp,sp,-96
    800052de:	ec86                	sd	ra,88(sp)
    800052e0:	e8a2                	sd	s0,80(sp)
    800052e2:	e4a6                	sd	s1,72(sp)
    800052e4:	e0ca                	sd	s2,64(sp)
    800052e6:	fc4e                	sd	s3,56(sp)
    800052e8:	f852                	sd	s4,48(sp)
    800052ea:	f456                	sd	s5,40(sp)
    800052ec:	f05a                	sd	s6,32(sp)
    800052ee:	1080                	addi	s0,sp,96
    800052f0:	8aaa                	mv	s5,a0
    800052f2:	8a2e                	mv	s4,a1
    800052f4:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    800052f6:	00060b1b          	sext.w	s6,a2
  acquire(&cons.lock);
    800052fa:	00020517          	auipc	a0,0x20
    800052fe:	41650513          	addi	a0,a0,1046 # 80025710 <cons>
    80005302:	0c9000ef          	jal	80005bca <acquire>
  while (n > 0) {
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while (cons.r == cons.w) {
    80005306:	00020497          	auipc	s1,0x20
    8000530a:	40a48493          	addi	s1,s1,1034 # 80025710 <cons>
      if (killed(myproc())) {
        release(&cons.lock);
        return -1;
      }
      sleep_prepare(&cons.r);
    8000530e:	00020917          	auipc	s2,0x20
    80005312:	49a90913          	addi	s2,s2,1178 # 800257a8 <cons+0x98>
  while (n > 0) {
    80005316:	0d305463          	blez	s3,800053de <consoleread+0x102>
    while (cons.r == cons.w) {
    8000531a:	0984a783          	lw	a5,152(s1)
    8000531e:	09c4a703          	lw	a4,156(s1)
    80005322:	0af71963          	bne	a4,a5,800053d4 <consoleread+0xf8>
      if (killed(myproc())) {
    80005326:	a75fb0ef          	jal	80000d9a <myproc>
    8000532a:	af8fc0ef          	jal	80001622 <killed>
    8000532e:	e925                	bnez	a0,8000539e <consoleread+0xc2>
      sleep_prepare(&cons.r);
    80005330:	854a                	mv	a0,s2
    80005332:	89cfc0ef          	jal	800013ce <sleep_prepare>
      release(&cons.lock);
    80005336:	8526                	mv	a0,s1
    80005338:	11f000ef          	jal	80005c56 <release>
      sleep();
    8000533c:	8cefc0ef          	jal	8000140a <sleep>
      acquire(&cons.lock);
    80005340:	8526                	mv	a0,s1
    80005342:	089000ef          	jal	80005bca <acquire>
    while (cons.r == cons.w) {
    80005346:	0984a783          	lw	a5,152(s1)
    8000534a:	09c4a703          	lw	a4,156(s1)
    8000534e:	fcf70ce3          	beq	a4,a5,80005326 <consoleread+0x4a>
    80005352:	ec5e                	sd	s7,24(sp)
    }

    c = cons.buf[cons.r++ % INPUT_BUF_SIZE];
    80005354:	00020717          	auipc	a4,0x20
    80005358:	3bc70713          	addi	a4,a4,956 # 80025710 <cons>
    8000535c:	0017869b          	addiw	a3,a5,1
    80005360:	08d72c23          	sw	a3,152(a4)
    80005364:	07f7f693          	andi	a3,a5,127
    80005368:	9736                	add	a4,a4,a3
    8000536a:	01874703          	lbu	a4,24(a4)
    8000536e:	00070b9b          	sext.w	s7,a4

    if (c == C('D')) { // end-of-file
    80005372:	4691                	li	a3,4
    80005374:	04db8663          	beq	s7,a3,800053c0 <consoleread+0xe4>
      }
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    80005378:	fae407a3          	sb	a4,-81(s0)
    if (either_copyout(user_dst, dst, &cbuf, 1) == -1)
    8000537c:	4685                	li	a3,1
    8000537e:	faf40613          	addi	a2,s0,-81
    80005382:	85d2                	mv	a1,s4
    80005384:	8556                	mv	a0,s5
    80005386:	bd6fc0ef          	jal	8000175c <either_copyout>
    8000538a:	57fd                	li	a5,-1
    8000538c:	04f50863          	beq	a0,a5,800053dc <consoleread+0x100>
      break;

    dst++;
    80005390:	0a05                	addi	s4,s4,1
    --n;
    80005392:	39fd                	addiw	s3,s3,-1

    if (c == '\n') {
    80005394:	47a9                	li	a5,10
    80005396:	04fb8d63          	beq	s7,a5,800053f0 <consoleread+0x114>
    8000539a:	6be2                	ld	s7,24(sp)
    8000539c:	bfad                	j	80005316 <consoleread+0x3a>
        release(&cons.lock);
    8000539e:	00020517          	auipc	a0,0x20
    800053a2:	37250513          	addi	a0,a0,882 # 80025710 <cons>
    800053a6:	0b1000ef          	jal	80005c56 <release>
        return -1;
    800053aa:	557d                	li	a0,-1
    }
  }
  release(&cons.lock);

  return target - n;
}
    800053ac:	60e6                	ld	ra,88(sp)
    800053ae:	6446                	ld	s0,80(sp)
    800053b0:	64a6                	ld	s1,72(sp)
    800053b2:	6906                	ld	s2,64(sp)
    800053b4:	79e2                	ld	s3,56(sp)
    800053b6:	7a42                	ld	s4,48(sp)
    800053b8:	7aa2                	ld	s5,40(sp)
    800053ba:	7b02                	ld	s6,32(sp)
    800053bc:	6125                	addi	sp,sp,96
    800053be:	8082                	ret
      if (n < target) {
    800053c0:	0009871b          	sext.w	a4,s3
    800053c4:	01677a63          	bgeu	a4,s6,800053d8 <consoleread+0xfc>
        cons.r--;
    800053c8:	00020717          	auipc	a4,0x20
    800053cc:	3ef72023          	sw	a5,992(a4) # 800257a8 <cons+0x98>
    800053d0:	6be2                	ld	s7,24(sp)
    800053d2:	a031                	j	800053de <consoleread+0x102>
    800053d4:	ec5e                	sd	s7,24(sp)
    800053d6:	bfbd                	j	80005354 <consoleread+0x78>
    800053d8:	6be2                	ld	s7,24(sp)
    800053da:	a011                	j	800053de <consoleread+0x102>
    800053dc:	6be2                	ld	s7,24(sp)
  release(&cons.lock);
    800053de:	00020517          	auipc	a0,0x20
    800053e2:	33250513          	addi	a0,a0,818 # 80025710 <cons>
    800053e6:	071000ef          	jal	80005c56 <release>
  return target - n;
    800053ea:	413b053b          	subw	a0,s6,s3
    800053ee:	bf7d                	j	800053ac <consoleread+0xd0>
    800053f0:	6be2                	ld	s7,24(sp)
    800053f2:	b7f5                	j	800053de <consoleread+0x102>

00000000800053f4 <consputc>:
{
    800053f4:	1141                	addi	sp,sp,-16
    800053f6:	e406                	sd	ra,8(sp)
    800053f8:	e022                	sd	s0,0(sp)
    800053fa:	0800                	addi	s0,sp,16
  if (c == BACKSPACE) {
    800053fc:	10000793          	li	a5,256
    80005400:	00f50863          	beq	a0,a5,80005410 <consputc+0x1c>
    uartputc_sync(c);
    80005404:	696000ef          	jal	80005a9a <uartputc_sync>
}
    80005408:	60a2                	ld	ra,8(sp)
    8000540a:	6402                	ld	s0,0(sp)
    8000540c:	0141                	addi	sp,sp,16
    8000540e:	8082                	ret
    uartputc_sync('\b');
    80005410:	4521                	li	a0,8
    80005412:	688000ef          	jal	80005a9a <uartputc_sync>
    uartputc_sync(' ');
    80005416:	02000513          	li	a0,32
    8000541a:	680000ef          	jal	80005a9a <uartputc_sync>
    uartputc_sync('\b');
    8000541e:	4521                	li	a0,8
    80005420:	67a000ef          	jal	80005a9a <uartputc_sync>
    80005424:	b7d5                	j	80005408 <consputc+0x14>

0000000080005426 <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    80005426:	1101                	addi	sp,sp,-32
    80005428:	ec06                	sd	ra,24(sp)
    8000542a:	e822                	sd	s0,16(sp)
    8000542c:	e426                	sd	s1,8(sp)
    8000542e:	1000                	addi	s0,sp,32
    80005430:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    80005432:	00020517          	auipc	a0,0x20
    80005436:	2de50513          	addi	a0,a0,734 # 80025710 <cons>
    8000543a:	790000ef          	jal	80005bca <acquire>

  switch (c) {
    8000543e:	47d5                	li	a5,21
    80005440:	08f48f63          	beq	s1,a5,800054de <consoleintr+0xb8>
    80005444:	0297c563          	blt	a5,s1,8000546e <consoleintr+0x48>
    80005448:	47a1                	li	a5,8
    8000544a:	0ef48463          	beq	s1,a5,80005532 <consoleintr+0x10c>
    8000544e:	47c1                	li	a5,16
    80005450:	10f49563          	bne	s1,a5,8000555a <consoleintr+0x134>
  case C('P'): // Print process list.
    procdump();
    80005454:	ba0fc0ef          	jal	800017f4 <procdump>
      }
    }
    break;
  }

  release(&cons.lock);
    80005458:	00020517          	auipc	a0,0x20
    8000545c:	2b850513          	addi	a0,a0,696 # 80025710 <cons>
    80005460:	7f6000ef          	jal	80005c56 <release>
}
    80005464:	60e2                	ld	ra,24(sp)
    80005466:	6442                	ld	s0,16(sp)
    80005468:	64a2                	ld	s1,8(sp)
    8000546a:	6105                	addi	sp,sp,32
    8000546c:	8082                	ret
  switch (c) {
    8000546e:	07f00793          	li	a5,127
    80005472:	0cf48063          	beq	s1,a5,80005532 <consoleintr+0x10c>
    if (c != 0 && cons.e - cons.r < INPUT_BUF_SIZE) {
    80005476:	00020717          	auipc	a4,0x20
    8000547a:	29a70713          	addi	a4,a4,666 # 80025710 <cons>
    8000547e:	0a072783          	lw	a5,160(a4)
    80005482:	09872703          	lw	a4,152(a4)
    80005486:	9f99                	subw	a5,a5,a4
    80005488:	07f00713          	li	a4,127
    8000548c:	fcf766e3          	bltu	a4,a5,80005458 <consoleintr+0x32>
      c = (c == '\r') ? '\n' : c;
    80005490:	47b5                	li	a5,13
    80005492:	0cf48763          	beq	s1,a5,80005560 <consoleintr+0x13a>
      consputc(c);
    80005496:	8526                	mv	a0,s1
    80005498:	f5dff0ef          	jal	800053f4 <consputc>
      cons.buf[cons.e++ % INPUT_BUF_SIZE] = c;
    8000549c:	00020797          	auipc	a5,0x20
    800054a0:	27478793          	addi	a5,a5,628 # 80025710 <cons>
    800054a4:	0a07a683          	lw	a3,160(a5)
    800054a8:	0016871b          	addiw	a4,a3,1
    800054ac:	0007061b          	sext.w	a2,a4
    800054b0:	0ae7a023          	sw	a4,160(a5)
    800054b4:	07f6f693          	andi	a3,a3,127
    800054b8:	97b6                	add	a5,a5,a3
    800054ba:	00978c23          	sb	s1,24(a5)
      if (c == '\n' || c == C('D') || cons.e - cons.r == INPUT_BUF_SIZE) {
    800054be:	47a9                	li	a5,10
    800054c0:	0cf48563          	beq	s1,a5,8000558a <consoleintr+0x164>
    800054c4:	4791                	li	a5,4
    800054c6:	0cf48263          	beq	s1,a5,8000558a <consoleintr+0x164>
    800054ca:	00020797          	auipc	a5,0x20
    800054ce:	2de7a783          	lw	a5,734(a5) # 800257a8 <cons+0x98>
    800054d2:	9f1d                	subw	a4,a4,a5
    800054d4:	08000793          	li	a5,128
    800054d8:	f8f710e3          	bne	a4,a5,80005458 <consoleintr+0x32>
    800054dc:	a07d                	j	8000558a <consoleintr+0x164>
    800054de:	e04a                	sd	s2,0(sp)
    while (cons.e != cons.w &&
    800054e0:	00020717          	auipc	a4,0x20
    800054e4:	23070713          	addi	a4,a4,560 # 80025710 <cons>
    800054e8:	0a072783          	lw	a5,160(a4)
    800054ec:	09c72703          	lw	a4,156(a4)
           cons.buf[(cons.e - 1) % INPUT_BUF_SIZE] != '\n') {
    800054f0:	00020497          	auipc	s1,0x20
    800054f4:	22048493          	addi	s1,s1,544 # 80025710 <cons>
    while (cons.e != cons.w &&
    800054f8:	4929                	li	s2,10
    800054fa:	02f70863          	beq	a4,a5,8000552a <consoleintr+0x104>
           cons.buf[(cons.e - 1) % INPUT_BUF_SIZE] != '\n') {
    800054fe:	37fd                	addiw	a5,a5,-1
    80005500:	07f7f713          	andi	a4,a5,127
    80005504:	9726                	add	a4,a4,s1
    while (cons.e != cons.w &&
    80005506:	01874703          	lbu	a4,24(a4)
    8000550a:	03270263          	beq	a4,s2,8000552e <consoleintr+0x108>
      cons.e--;
    8000550e:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    80005512:	10000513          	li	a0,256
    80005516:	edfff0ef          	jal	800053f4 <consputc>
    while (cons.e != cons.w &&
    8000551a:	0a04a783          	lw	a5,160(s1)
    8000551e:	09c4a703          	lw	a4,156(s1)
    80005522:	fcf71ee3          	bne	a4,a5,800054fe <consoleintr+0xd8>
    80005526:	6902                	ld	s2,0(sp)
    80005528:	bf05                	j	80005458 <consoleintr+0x32>
    8000552a:	6902                	ld	s2,0(sp)
    8000552c:	b735                	j	80005458 <consoleintr+0x32>
    8000552e:	6902                	ld	s2,0(sp)
    80005530:	b725                	j	80005458 <consoleintr+0x32>
    if (cons.e != cons.w) {
    80005532:	00020717          	auipc	a4,0x20
    80005536:	1de70713          	addi	a4,a4,478 # 80025710 <cons>
    8000553a:	0a072783          	lw	a5,160(a4)
    8000553e:	09c72703          	lw	a4,156(a4)
    80005542:	f0f70be3          	beq	a4,a5,80005458 <consoleintr+0x32>
      cons.e--;
    80005546:	37fd                	addiw	a5,a5,-1
    80005548:	00020717          	auipc	a4,0x20
    8000554c:	26f72423          	sw	a5,616(a4) # 800257b0 <cons+0xa0>
      consputc(BACKSPACE);
    80005550:	10000513          	li	a0,256
    80005554:	ea1ff0ef          	jal	800053f4 <consputc>
    80005558:	b701                	j	80005458 <consoleintr+0x32>
    if (c != 0 && cons.e - cons.r < INPUT_BUF_SIZE) {
    8000555a:	ee048fe3          	beqz	s1,80005458 <consoleintr+0x32>
    8000555e:	bf21                	j	80005476 <consoleintr+0x50>
      consputc(c);
    80005560:	4529                	li	a0,10
    80005562:	e93ff0ef          	jal	800053f4 <consputc>
      cons.buf[cons.e++ % INPUT_BUF_SIZE] = c;
    80005566:	00020797          	auipc	a5,0x20
    8000556a:	1aa78793          	addi	a5,a5,426 # 80025710 <cons>
    8000556e:	0a07a703          	lw	a4,160(a5)
    80005572:	0017069b          	addiw	a3,a4,1
    80005576:	0006861b          	sext.w	a2,a3
    8000557a:	0ad7a023          	sw	a3,160(a5)
    8000557e:	07f77713          	andi	a4,a4,127
    80005582:	97ba                	add	a5,a5,a4
    80005584:	4729                	li	a4,10
    80005586:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    8000558a:	00020797          	auipc	a5,0x20
    8000558e:	22c7a123          	sw	a2,546(a5) # 800257ac <cons+0x9c>
        wakeup(&cons.r);
    80005592:	00020517          	auipc	a0,0x20
    80005596:	21650513          	addi	a0,a0,534 # 800257a8 <cons+0x98>
    8000559a:	ea1fb0ef          	jal	8000143a <wakeup>
    8000559e:	bd6d                	j	80005458 <consoleintr+0x32>

00000000800055a0 <consoleinit>:

void
consoleinit(void)
{
    800055a0:	1141                	addi	sp,sp,-16
    800055a2:	e406                	sd	ra,8(sp)
    800055a4:	e022                	sd	s0,0(sp)
    800055a6:	0800                	addi	s0,sp,16
  initlock(&cons.lock, "cons");
    800055a8:	00002597          	auipc	a1,0x2
    800055ac:	14858593          	addi	a1,a1,328 # 800076f0 <etext+0x6f0>
    800055b0:	00020517          	auipc	a0,0x20
    800055b4:	16050513          	addi	a0,a0,352 # 80025710 <cons>
    800055b8:	59c000ef          	jal	80005b54 <initlock>

  uartinit();
    800055bc:	400000ef          	jal	800059bc <uartinit>

  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    800055c0:	00017797          	auipc	a5,0x17
    800055c4:	fb878793          	addi	a5,a5,-72 # 8001c578 <devsw>
    800055c8:	00000717          	auipc	a4,0x0
    800055cc:	d1470713          	addi	a4,a4,-748 # 800052dc <consoleread>
    800055d0:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    800055d2:	00000717          	auipc	a4,0x0
    800055d6:	c6c70713          	addi	a4,a4,-916 # 8000523e <consolewrite>
    800055da:	ef98                	sd	a4,24(a5)
}
    800055dc:	60a2                	ld	ra,8(sp)
    800055de:	6402                	ld	s0,0(sp)
    800055e0:	0141                	addi	sp,sp,16
    800055e2:	8082                	ret

00000000800055e4 <printint>:

static char digits[] = "0123456789abcdef";

static void
printint(long long xx, int base, int sign)
{
    800055e4:	7139                	addi	sp,sp,-64
    800055e6:	fc06                	sd	ra,56(sp)
    800055e8:	f822                	sd	s0,48(sp)
    800055ea:	0080                	addi	s0,sp,64
  char buf[20];
  int i;
  unsigned long long x;

  if (sign && (sign = (xx < 0)))
    800055ec:	c219                	beqz	a2,800055f2 <printint+0xe>
    800055ee:	08054063          	bltz	a0,8000566e <printint+0x8a>
    x = -xx;
  else
    x = xx;
    800055f2:	4881                	li	a7,0
    800055f4:	fc840693          	addi	a3,s0,-56

  i = 0;
    800055f8:	4781                	li	a5,0
  do {
    buf[i++] = digits[x % base];
    800055fa:	00002617          	auipc	a2,0x2
    800055fe:	25e60613          	addi	a2,a2,606 # 80007858 <digits>
    80005602:	883e                	mv	a6,a5
    80005604:	2785                	addiw	a5,a5,1
    80005606:	02b57733          	remu	a4,a0,a1
    8000560a:	9732                	add	a4,a4,a2
    8000560c:	00074703          	lbu	a4,0(a4)
    80005610:	00e68023          	sb	a4,0(a3)
  } while ((x /= base) != 0);
    80005614:	872a                	mv	a4,a0
    80005616:	02b55533          	divu	a0,a0,a1
    8000561a:	0685                	addi	a3,a3,1
    8000561c:	feb773e3          	bgeu	a4,a1,80005602 <printint+0x1e>

  if (sign)
    80005620:	00088a63          	beqz	a7,80005634 <printint+0x50>
    buf[i++] = '-';
    80005624:	1781                	addi	a5,a5,-32
    80005626:	97a2                	add	a5,a5,s0
    80005628:	02d00713          	li	a4,45
    8000562c:	fee78423          	sb	a4,-24(a5)
    80005630:	0028079b          	addiw	a5,a6,2

  while (--i >= 0)
    80005634:	02f05963          	blez	a5,80005666 <printint+0x82>
    80005638:	f426                	sd	s1,40(sp)
    8000563a:	f04a                	sd	s2,32(sp)
    8000563c:	fc840713          	addi	a4,s0,-56
    80005640:	00f704b3          	add	s1,a4,a5
    80005644:	fff70913          	addi	s2,a4,-1
    80005648:	993e                	add	s2,s2,a5
    8000564a:	37fd                	addiw	a5,a5,-1
    8000564c:	1782                	slli	a5,a5,0x20
    8000564e:	9381                	srli	a5,a5,0x20
    80005650:	40f90933          	sub	s2,s2,a5
    consputc(buf[i]);
    80005654:	fff4c503          	lbu	a0,-1(s1)
    80005658:	d9dff0ef          	jal	800053f4 <consputc>
  while (--i >= 0)
    8000565c:	14fd                	addi	s1,s1,-1
    8000565e:	ff249be3          	bne	s1,s2,80005654 <printint+0x70>
    80005662:	74a2                	ld	s1,40(sp)
    80005664:	7902                	ld	s2,32(sp)
}
    80005666:	70e2                	ld	ra,56(sp)
    80005668:	7442                	ld	s0,48(sp)
    8000566a:	6121                	addi	sp,sp,64
    8000566c:	8082                	ret
    x = -xx;
    8000566e:	40a00533          	neg	a0,a0
  if (sign && (sign = (xx < 0)))
    80005672:	4885                	li	a7,1
    x = -xx;
    80005674:	b741                	j	800055f4 <printint+0x10>

0000000080005676 <printk>:
}

// Print to the console.
int
printk(char *fmt, ...)
{
    80005676:	7131                	addi	sp,sp,-192
    80005678:	fc86                	sd	ra,120(sp)
    8000567a:	f8a2                	sd	s0,112(sp)
    8000567c:	e8d2                	sd	s4,80(sp)
    8000567e:	0100                	addi	s0,sp,128
    80005680:	8a2a                	mv	s4,a0
    80005682:	e40c                	sd	a1,8(s0)
    80005684:	e810                	sd	a2,16(s0)
    80005686:	ec14                	sd	a3,24(s0)
    80005688:	f018                	sd	a4,32(s0)
    8000568a:	f41c                	sd	a5,40(s0)
    8000568c:	03043823          	sd	a6,48(s0)
    80005690:	03143c23          	sd	a7,56(s0)
  va_list ap;
  int i, cx, c0, c1, c2;
  char *s;

  if (panicking == 0)
    80005694:	00005797          	auipc	a5,0x5
    80005698:	c3c7a783          	lw	a5,-964(a5) # 8000a2d0 <panicking>
    8000569c:	c3a1                	beqz	a5,800056dc <printk+0x66>
    acquire(&pr.lock);

  va_start(ap, fmt);
    8000569e:	00840793          	addi	a5,s0,8
    800056a2:	f8f43423          	sd	a5,-120(s0)
  for (i = 0; (cx = fmt[i] & 0xff) != 0; i++) {
    800056a6:	000a4503          	lbu	a0,0(s4)
    800056aa:	28050763          	beqz	a0,80005938 <printk+0x2c2>
    800056ae:	f4a6                	sd	s1,104(sp)
    800056b0:	f0ca                	sd	s2,96(sp)
    800056b2:	ecce                	sd	s3,88(sp)
    800056b4:	e4d6                	sd	s5,72(sp)
    800056b6:	e0da                	sd	s6,64(sp)
    800056b8:	f862                	sd	s8,48(sp)
    800056ba:	f466                	sd	s9,40(sp)
    800056bc:	f06a                	sd	s10,32(sp)
    800056be:	ec6e                	sd	s11,24(sp)
    800056c0:	4981                	li	s3,0
    if (cx != '%') {
    800056c2:	02500a93          	li	s5,37
    c1 = c2 = 0;
    if (c0)
      c1 = fmt[i + 1] & 0xff;
    if (c1)
      c2 = fmt[i + 2] & 0xff;
    if (c0 == 'd') {
    800056c6:	06400b13          	li	s6,100
      printint(va_arg(ap, int), 10, 1);
    } else if (c0 == 'l' && c1 == 'd') {
    800056ca:	06c00c13          	li	s8,108
      printint(va_arg(ap, uint64), 10, 1);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
      printint(va_arg(ap, uint64), 10, 1);
      i += 2;
    } else if (c0 == 'u') {
    800056ce:	07500c93          	li	s9,117
      printint(va_arg(ap, uint64), 10, 0);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
      printint(va_arg(ap, uint64), 10, 0);
      i += 2;
    } else if (c0 == 'x') {
    800056d2:	07800d13          	li	s10,120
      printint(va_arg(ap, uint64), 16, 0);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
      printint(va_arg(ap, uint64), 16, 0);
      i += 2;
    } else if (c0 == 'p') {
    800056d6:	07000d93          	li	s11,112
    800056da:	a01d                	j	80005700 <printk+0x8a>
    acquire(&pr.lock);
    800056dc:	00020517          	auipc	a0,0x20
    800056e0:	0dc50513          	addi	a0,a0,220 # 800257b8 <pr>
    800056e4:	4e6000ef          	jal	80005bca <acquire>
    800056e8:	bf5d                	j	8000569e <printk+0x28>
      consputc(cx);
    800056ea:	d0bff0ef          	jal	800053f4 <consputc>
      continue;
    800056ee:	84ce                	mv	s1,s3
  for (i = 0; (cx = fmt[i] & 0xff) != 0; i++) {
    800056f0:	0014899b          	addiw	s3,s1,1
    800056f4:	013a07b3          	add	a5,s4,s3
    800056f8:	0007c503          	lbu	a0,0(a5)
    800056fc:	20050b63          	beqz	a0,80005912 <printk+0x29c>
    if (cx != '%') {
    80005700:	ff5515e3          	bne	a0,s5,800056ea <printk+0x74>
    i++;
    80005704:	0019849b          	addiw	s1,s3,1
    c0 = fmt[i + 0] & 0xff;
    80005708:	009a07b3          	add	a5,s4,s1
    8000570c:	0007c903          	lbu	s2,0(a5)
    if (c0)
    80005710:	20090b63          	beqz	s2,80005926 <printk+0x2b0>
      c1 = fmt[i + 1] & 0xff;
    80005714:	0017c783          	lbu	a5,1(a5)
    c1 = c2 = 0;
    80005718:	86be                	mv	a3,a5
    if (c1)
    8000571a:	c789                	beqz	a5,80005724 <printk+0xae>
      c2 = fmt[i + 2] & 0xff;
    8000571c:	009a0733          	add	a4,s4,s1
    80005720:	00274683          	lbu	a3,2(a4)
    if (c0 == 'd') {
    80005724:	03690963          	beq	s2,s6,80005756 <printk+0xe0>
    } else if (c0 == 'l' && c1 == 'd') {
    80005728:	05890363          	beq	s2,s8,8000576e <printk+0xf8>
    } else if (c0 == 'u') {
    8000572c:	0d990663          	beq	s2,s9,800057f8 <printk+0x182>
    } else if (c0 == 'x') {
    80005730:	11a90d63          	beq	s2,s10,8000584a <printk+0x1d4>
    } else if (c0 == 'p') {
    80005734:	15b90663          	beq	s2,s11,80005880 <printk+0x20a>
      printptr(va_arg(ap, uint64));
    } else if (c0 == 'c') {
    80005738:	06300793          	li	a5,99
    8000573c:	18f90563          	beq	s2,a5,800058c6 <printk+0x250>
      consputc(va_arg(ap, uint));
    } else if (c0 == 's') {
    80005740:	07300793          	li	a5,115
    80005744:	18f90b63          	beq	s2,a5,800058da <printk+0x264>
      if ((s = va_arg(ap, char *)) == 0)
        s = "(null)";
      for (; *s; s++)
        consputc(*s);
    } else if (c0 == '%') {
    80005748:	03591b63          	bne	s2,s5,8000577e <printk+0x108>
      consputc('%');
    8000574c:	02500513          	li	a0,37
    80005750:	ca5ff0ef          	jal	800053f4 <consputc>
    80005754:	bf71                	j	800056f0 <printk+0x7a>
      printint(va_arg(ap, int), 10, 1);
    80005756:	f8843783          	ld	a5,-120(s0)
    8000575a:	00878713          	addi	a4,a5,8
    8000575e:	f8e43423          	sd	a4,-120(s0)
    80005762:	4605                	li	a2,1
    80005764:	45a9                	li	a1,10
    80005766:	4388                	lw	a0,0(a5)
    80005768:	e7dff0ef          	jal	800055e4 <printint>
    8000576c:	b751                	j	800056f0 <printk+0x7a>
    } else if (c0 == 'l' && c1 == 'd') {
    8000576e:	01678f63          	beq	a5,s6,8000578c <printk+0x116>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    80005772:	03878b63          	beq	a5,s8,800057a8 <printk+0x132>
    } else if (c0 == 'l' && c1 == 'u') {
    80005776:	09978e63          	beq	a5,s9,80005812 <printk+0x19c>
    } else if (c0 == 'l' && c1 == 'x') {
    8000577a:	0fa78563          	beq	a5,s10,80005864 <printk+0x1ee>
    } else if (c0 == 0) {
      break;
    } else {
      // Print unknown % sequence to draw attention.
      consputc('%');
    8000577e:	8556                	mv	a0,s5
    80005780:	c75ff0ef          	jal	800053f4 <consputc>
      consputc(c0);
    80005784:	854a                	mv	a0,s2
    80005786:	c6fff0ef          	jal	800053f4 <consputc>
    8000578a:	b79d                	j	800056f0 <printk+0x7a>
      printint(va_arg(ap, uint64), 10, 1);
    8000578c:	f8843783          	ld	a5,-120(s0)
    80005790:	00878713          	addi	a4,a5,8
    80005794:	f8e43423          	sd	a4,-120(s0)
    80005798:	4605                	li	a2,1
    8000579a:	45a9                	li	a1,10
    8000579c:	6388                	ld	a0,0(a5)
    8000579e:	e47ff0ef          	jal	800055e4 <printint>
      i += 1;
    800057a2:	0029849b          	addiw	s1,s3,2
    800057a6:	b7a9                	j	800056f0 <printk+0x7a>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    800057a8:	06400793          	li	a5,100
    800057ac:	02f68863          	beq	a3,a5,800057dc <printk+0x166>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
    800057b0:	07500793          	li	a5,117
    800057b4:	06f68d63          	beq	a3,a5,8000582e <printk+0x1b8>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
    800057b8:	07800793          	li	a5,120
    800057bc:	fcf691e3          	bne	a3,a5,8000577e <printk+0x108>
      printint(va_arg(ap, uint64), 16, 0);
    800057c0:	f8843783          	ld	a5,-120(s0)
    800057c4:	00878713          	addi	a4,a5,8
    800057c8:	f8e43423          	sd	a4,-120(s0)
    800057cc:	4601                	li	a2,0
    800057ce:	45c1                	li	a1,16
    800057d0:	6388                	ld	a0,0(a5)
    800057d2:	e13ff0ef          	jal	800055e4 <printint>
      i += 2;
    800057d6:	0039849b          	addiw	s1,s3,3
    800057da:	bf19                	j	800056f0 <printk+0x7a>
      printint(va_arg(ap, uint64), 10, 1);
    800057dc:	f8843783          	ld	a5,-120(s0)
    800057e0:	00878713          	addi	a4,a5,8
    800057e4:	f8e43423          	sd	a4,-120(s0)
    800057e8:	4605                	li	a2,1
    800057ea:	45a9                	li	a1,10
    800057ec:	6388                	ld	a0,0(a5)
    800057ee:	df7ff0ef          	jal	800055e4 <printint>
      i += 2;
    800057f2:	0039849b          	addiw	s1,s3,3
    800057f6:	bded                	j	800056f0 <printk+0x7a>
      printint(va_arg(ap, uint32), 10, 0);
    800057f8:	f8843783          	ld	a5,-120(s0)
    800057fc:	00878713          	addi	a4,a5,8
    80005800:	f8e43423          	sd	a4,-120(s0)
    80005804:	4601                	li	a2,0
    80005806:	45a9                	li	a1,10
    80005808:	0007e503          	lwu	a0,0(a5)
    8000580c:	dd9ff0ef          	jal	800055e4 <printint>
    80005810:	b5c5                	j	800056f0 <printk+0x7a>
      printint(va_arg(ap, uint64), 10, 0);
    80005812:	f8843783          	ld	a5,-120(s0)
    80005816:	00878713          	addi	a4,a5,8
    8000581a:	f8e43423          	sd	a4,-120(s0)
    8000581e:	4601                	li	a2,0
    80005820:	45a9                	li	a1,10
    80005822:	6388                	ld	a0,0(a5)
    80005824:	dc1ff0ef          	jal	800055e4 <printint>
      i += 1;
    80005828:	0029849b          	addiw	s1,s3,2
    8000582c:	b5d1                	j	800056f0 <printk+0x7a>
      printint(va_arg(ap, uint64), 10, 0);
    8000582e:	f8843783          	ld	a5,-120(s0)
    80005832:	00878713          	addi	a4,a5,8
    80005836:	f8e43423          	sd	a4,-120(s0)
    8000583a:	4601                	li	a2,0
    8000583c:	45a9                	li	a1,10
    8000583e:	6388                	ld	a0,0(a5)
    80005840:	da5ff0ef          	jal	800055e4 <printint>
      i += 2;
    80005844:	0039849b          	addiw	s1,s3,3
    80005848:	b565                	j	800056f0 <printk+0x7a>
      printint(va_arg(ap, uint32), 16, 0);
    8000584a:	f8843783          	ld	a5,-120(s0)
    8000584e:	00878713          	addi	a4,a5,8
    80005852:	f8e43423          	sd	a4,-120(s0)
    80005856:	4601                	li	a2,0
    80005858:	45c1                	li	a1,16
    8000585a:	0007e503          	lwu	a0,0(a5)
    8000585e:	d87ff0ef          	jal	800055e4 <printint>
    80005862:	b579                	j	800056f0 <printk+0x7a>
      printint(va_arg(ap, uint64), 16, 0);
    80005864:	f8843783          	ld	a5,-120(s0)
    80005868:	00878713          	addi	a4,a5,8
    8000586c:	f8e43423          	sd	a4,-120(s0)
    80005870:	4601                	li	a2,0
    80005872:	45c1                	li	a1,16
    80005874:	6388                	ld	a0,0(a5)
    80005876:	d6fff0ef          	jal	800055e4 <printint>
      i += 1;
    8000587a:	0029849b          	addiw	s1,s3,2
    8000587e:	bd8d                	j	800056f0 <printk+0x7a>
    80005880:	fc5e                	sd	s7,56(sp)
      printptr(va_arg(ap, uint64));
    80005882:	f8843783          	ld	a5,-120(s0)
    80005886:	00878713          	addi	a4,a5,8
    8000588a:	f8e43423          	sd	a4,-120(s0)
    8000588e:	0007b983          	ld	s3,0(a5)
  consputc('0');
    80005892:	03000513          	li	a0,48
    80005896:	b5fff0ef          	jal	800053f4 <consputc>
  consputc('x');
    8000589a:	07800513          	li	a0,120
    8000589e:	b57ff0ef          	jal	800053f4 <consputc>
    800058a2:	4941                	li	s2,16
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    800058a4:	00002b97          	auipc	s7,0x2
    800058a8:	fb4b8b93          	addi	s7,s7,-76 # 80007858 <digits>
    800058ac:	03c9d793          	srli	a5,s3,0x3c
    800058b0:	97de                	add	a5,a5,s7
    800058b2:	0007c503          	lbu	a0,0(a5)
    800058b6:	b3fff0ef          	jal	800053f4 <consputc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    800058ba:	0992                	slli	s3,s3,0x4
    800058bc:	397d                	addiw	s2,s2,-1
    800058be:	fe0917e3          	bnez	s2,800058ac <printk+0x236>
    800058c2:	7be2                	ld	s7,56(sp)
    800058c4:	b535                	j	800056f0 <printk+0x7a>
      consputc(va_arg(ap, uint));
    800058c6:	f8843783          	ld	a5,-120(s0)
    800058ca:	00878713          	addi	a4,a5,8
    800058ce:	f8e43423          	sd	a4,-120(s0)
    800058d2:	4388                	lw	a0,0(a5)
    800058d4:	b21ff0ef          	jal	800053f4 <consputc>
    800058d8:	bd21                	j	800056f0 <printk+0x7a>
      if ((s = va_arg(ap, char *)) == 0)
    800058da:	f8843783          	ld	a5,-120(s0)
    800058de:	00878713          	addi	a4,a5,8
    800058e2:	f8e43423          	sd	a4,-120(s0)
    800058e6:	0007b903          	ld	s2,0(a5)
    800058ea:	00090d63          	beqz	s2,80005904 <printk+0x28e>
      for (; *s; s++)
    800058ee:	00094503          	lbu	a0,0(s2)
    800058f2:	de050fe3          	beqz	a0,800056f0 <printk+0x7a>
        consputc(*s);
    800058f6:	affff0ef          	jal	800053f4 <consputc>
      for (; *s; s++)
    800058fa:	0905                	addi	s2,s2,1
    800058fc:	00094503          	lbu	a0,0(s2)
    80005900:	f97d                	bnez	a0,800058f6 <printk+0x280>
    80005902:	b3fd                	j	800056f0 <printk+0x7a>
        s = "(null)";
    80005904:	00002917          	auipc	s2,0x2
    80005908:	df490913          	addi	s2,s2,-524 # 800076f8 <etext+0x6f8>
      for (; *s; s++)
    8000590c:	02800513          	li	a0,40
    80005910:	b7dd                	j	800058f6 <printk+0x280>
    80005912:	74a6                	ld	s1,104(sp)
    80005914:	7906                	ld	s2,96(sp)
    80005916:	69e6                	ld	s3,88(sp)
    80005918:	6aa6                	ld	s5,72(sp)
    8000591a:	6b06                	ld	s6,64(sp)
    8000591c:	7c42                	ld	s8,48(sp)
    8000591e:	7ca2                	ld	s9,40(sp)
    80005920:	7d02                	ld	s10,32(sp)
    80005922:	6de2                	ld	s11,24(sp)
    80005924:	a811                	j	80005938 <printk+0x2c2>
    80005926:	74a6                	ld	s1,104(sp)
    80005928:	7906                	ld	s2,96(sp)
    8000592a:	69e6                	ld	s3,88(sp)
    8000592c:	6aa6                	ld	s5,72(sp)
    8000592e:	6b06                	ld	s6,64(sp)
    80005930:	7c42                	ld	s8,48(sp)
    80005932:	7ca2                	ld	s9,40(sp)
    80005934:	7d02                	ld	s10,32(sp)
    80005936:	6de2                	ld	s11,24(sp)
    }
  }
  va_end(ap);

  if (panicking == 0)
    80005938:	00005797          	auipc	a5,0x5
    8000593c:	9987a783          	lw	a5,-1640(a5) # 8000a2d0 <panicking>
    80005940:	c799                	beqz	a5,8000594e <printk+0x2d8>
    release(&pr.lock);

  return 0;
}
    80005942:	4501                	li	a0,0
    80005944:	70e6                	ld	ra,120(sp)
    80005946:	7446                	ld	s0,112(sp)
    80005948:	6a46                	ld	s4,80(sp)
    8000594a:	6129                	addi	sp,sp,192
    8000594c:	8082                	ret
    release(&pr.lock);
    8000594e:	00020517          	auipc	a0,0x20
    80005952:	e6a50513          	addi	a0,a0,-406 # 800257b8 <pr>
    80005956:	300000ef          	jal	80005c56 <release>
  return 0;
    8000595a:	b7e5                	j	80005942 <printk+0x2cc>

000000008000595c <panic>:

void
panic(char *s)
{
    8000595c:	1101                	addi	sp,sp,-32
    8000595e:	ec06                	sd	ra,24(sp)
    80005960:	e822                	sd	s0,16(sp)
    80005962:	e426                	sd	s1,8(sp)
    80005964:	e04a                	sd	s2,0(sp)
    80005966:	1000                	addi	s0,sp,32
    80005968:	84aa                	mv	s1,a0
  panicking = 1;
    8000596a:	4905                	li	s2,1
    8000596c:	00005797          	auipc	a5,0x5
    80005970:	9727a223          	sw	s2,-1692(a5) # 8000a2d0 <panicking>
  printk("panic: ");
    80005974:	00002517          	auipc	a0,0x2
    80005978:	d8c50513          	addi	a0,a0,-628 # 80007700 <etext+0x700>
    8000597c:	cfbff0ef          	jal	80005676 <printk>
  printk("%s\n", s);
    80005980:	85a6                	mv	a1,s1
    80005982:	00002517          	auipc	a0,0x2
    80005986:	d8650513          	addi	a0,a0,-634 # 80007708 <etext+0x708>
    8000598a:	cedff0ef          	jal	80005676 <printk>
  panicked = 1; // freeze uart output from other CPUs
    8000598e:	00005797          	auipc	a5,0x5
    80005992:	9327af23          	sw	s2,-1730(a5) # 8000a2cc <panicked>
  for (;;)
    80005996:	a001                	j	80005996 <panic+0x3a>

0000000080005998 <printkinit>:
    ;
}

void
printkinit(void)
{
    80005998:	1141                	addi	sp,sp,-16
    8000599a:	e406                	sd	ra,8(sp)
    8000599c:	e022                	sd	s0,0(sp)
    8000599e:	0800                	addi	s0,sp,16
  initlock(&pr.lock, "pr");
    800059a0:	00002597          	auipc	a1,0x2
    800059a4:	d7058593          	addi	a1,a1,-656 # 80007710 <etext+0x710>
    800059a8:	00020517          	auipc	a0,0x20
    800059ac:	e1050513          	addi	a0,a0,-496 # 800257b8 <pr>
    800059b0:	1a4000ef          	jal	80005b54 <initlock>
}
    800059b4:	60a2                	ld	ra,8(sp)
    800059b6:	6402                	ld	s0,0(sp)
    800059b8:	0141                	addi	sp,sp,16
    800059ba:	8082                	ret

00000000800059bc <uartinit>:
extern volatile int panicking; // from printk.c
extern volatile int panicked;  // from printk.c

void
uartinit(void)
{
    800059bc:	1141                	addi	sp,sp,-16
    800059be:	e406                	sd	ra,8(sp)
    800059c0:	e022                	sd	s0,0(sp)
    800059c2:	0800                	addi	s0,sp,16
  // disable interrupts.
  WriteReg(IER, 0x00);
    800059c4:	100007b7          	lui	a5,0x10000
    800059c8:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>

  // special mode to set baud rate.
  WriteReg(LCR, LCR_BAUD_LATCH);
    800059cc:	10000737          	lui	a4,0x10000
    800059d0:	f8000693          	li	a3,-128
    800059d4:	00d701a3          	sb	a3,3(a4) # 10000003 <_entry-0x6ffffffd>

  // LSB for baud rate of 38.4K.
  WriteReg(0, 0x03);
    800059d8:	468d                	li	a3,3
    800059da:	10000637          	lui	a2,0x10000
    800059de:	00d60023          	sb	a3,0(a2) # 10000000 <_entry-0x70000000>

  // MSB for baud rate of 38.4K.
  WriteReg(1, 0x00);
    800059e2:	000780a3          	sb	zero,1(a5)

  // leave set-baud mode,
  // and set word length to 8 bits, no parity.
  WriteReg(LCR, LCR_EIGHT_BITS);
    800059e6:	00d701a3          	sb	a3,3(a4)

  // reset and enable FIFOs.
  WriteReg(FCR, FCR_FIFO_ENABLE | FCR_FIFO_CLEAR);
    800059ea:	10000737          	lui	a4,0x10000
    800059ee:	461d                	li	a2,7
    800059f0:	00c70123          	sb	a2,2(a4) # 10000002 <_entry-0x6ffffffe>

  // enable transmit and receive interrupts.
  WriteReg(IER, IER_TX_ENABLE | IER_RX_ENABLE);
    800059f4:	00d780a3          	sb	a3,1(a5)

  initsleeplock(&tx_lock, "uart");
    800059f8:	00002597          	auipc	a1,0x2
    800059fc:	d2058593          	addi	a1,a1,-736 # 80007718 <etext+0x718>
    80005a00:	00020517          	auipc	a0,0x20
    80005a04:	dd050513          	addi	a0,a0,-560 # 800257d0 <tx_lock>
    80005a08:	b31fd0ef          	jal	80003538 <initsleeplock>
}
    80005a0c:	60a2                	ld	ra,8(sp)
    80005a0e:	6402                	ld	s0,0(sp)
    80005a10:	0141                	addi	sp,sp,16
    80005a12:	8082                	ret

0000000080005a14 <uartwrite>:
// transmit buf[] to the uart. it blocks if the
// uart is busy, so it cannot be called from
// interrupts, only from write() system calls.
void
uartwrite(char buf[], int n)
{
    80005a14:	7139                	addi	sp,sp,-64
    80005a16:	fc06                	sd	ra,56(sp)
    80005a18:	f822                	sd	s0,48(sp)
    80005a1a:	f04a                	sd	s2,32(sp)
    80005a1c:	e456                	sd	s5,8(sp)
    80005a1e:	0080                	addi	s0,sp,64
    80005a20:	8aaa                	mv	s5,a0
    80005a22:	892e                	mv	s2,a1
  acquiresleep(&tx_lock);
    80005a24:	00020517          	auipc	a0,0x20
    80005a28:	dac50513          	addi	a0,a0,-596 # 800257d0 <tx_lock>
    80005a2c:	b43fd0ef          	jal	8000356e <acquiresleep>

  int i = 0;
  while (i < n) {
    80005a30:	05205963          	blez	s2,80005a82 <uartwrite+0x6e>
    80005a34:	f426                	sd	s1,40(sp)
    80005a36:	ec4e                	sd	s3,24(sp)
    80005a38:	e852                	sd	s4,16(sp)
    80005a3a:	e05a                	sd	s6,0(sp)
  int i = 0;
    80005a3c:	4481                	li	s1,0
    sleep_prepare(&tx_chan);
    80005a3e:	00005a17          	auipc	s4,0x5
    80005a42:	896a0a13          	addi	s4,s4,-1898 # 8000a2d4 <tx_chan>
    if (ReadReg(LSR) & LSR_TX_IDLE) {
    80005a46:	100009b7          	lui	s3,0x10000
    80005a4a:	0995                	addi	s3,s3,5 # 10000005 <_entry-0x6ffffffb>
      WriteReg(THR, buf[i]);
    80005a4c:	10000b37          	lui	s6,0x10000
    80005a50:	a811                	j	80005a64 <uartwrite+0x50>
    80005a52:	009a87b3          	add	a5,s5,s1
    80005a56:	0007c783          	lbu	a5,0(a5)
    80005a5a:	00fb0023          	sb	a5,0(s6) # 10000000 <_entry-0x70000000>
      i += 1;
    80005a5e:	2485                	addiw	s1,s1,1
  while (i < n) {
    80005a60:	0124dd63          	bge	s1,s2,80005a7a <uartwrite+0x66>
    sleep_prepare(&tx_chan);
    80005a64:	8552                	mv	a0,s4
    80005a66:	969fb0ef          	jal	800013ce <sleep_prepare>
    if (ReadReg(LSR) & LSR_TX_IDLE) {
    80005a6a:	0009c783          	lbu	a5,0(s3)
    80005a6e:	0207f793          	andi	a5,a5,32
    80005a72:	f3e5                	bnez	a5,80005a52 <uartwrite+0x3e>
    } else {
      sleep();
    80005a74:	997fb0ef          	jal	8000140a <sleep>
    80005a78:	b7e5                	j	80005a60 <uartwrite+0x4c>
    80005a7a:	74a2                	ld	s1,40(sp)
    80005a7c:	69e2                	ld	s3,24(sp)
    80005a7e:	6a42                	ld	s4,16(sp)
    80005a80:	6b02                	ld	s6,0(sp)
    }
  }

  releasesleep(&tx_lock);
    80005a82:	00020517          	auipc	a0,0x20
    80005a86:	d4e50513          	addi	a0,a0,-690 # 800257d0 <tx_lock>
    80005a8a:	b39fd0ef          	jal	800035c2 <releasesleep>
}
    80005a8e:	70e2                	ld	ra,56(sp)
    80005a90:	7442                	ld	s0,48(sp)
    80005a92:	7902                	ld	s2,32(sp)
    80005a94:	6aa2                	ld	s5,8(sp)
    80005a96:	6121                	addi	sp,sp,64
    80005a98:	8082                	ret

0000000080005a9a <uartputc_sync>:
// interrupts, for use by kernel printk() and
// to echo characters. it spins waiting for the uart's
// output register to be empty.
void
uartputc_sync(int c)
{
    80005a9a:	1101                	addi	sp,sp,-32
    80005a9c:	ec06                	sd	ra,24(sp)
    80005a9e:	e822                	sd	s0,16(sp)
    80005aa0:	e426                	sd	s1,8(sp)
    80005aa2:	1000                	addi	s0,sp,32
    80005aa4:	84aa                	mv	s1,a0
  if (panicking == 0)
    80005aa6:	00005797          	auipc	a5,0x5
    80005aaa:	82a7a783          	lw	a5,-2006(a5) # 8000a2d0 <panicking>
    80005aae:	cf95                	beqz	a5,80005aea <uartputc_sync+0x50>
    push_off();

  if (panicked) {
    80005ab0:	00005797          	auipc	a5,0x5
    80005ab4:	81c7a783          	lw	a5,-2020(a5) # 8000a2cc <panicked>
    80005ab8:	ef85                	bnez	a5,80005af0 <uartputc_sync+0x56>
    for (;;)
      ;
  }

  // wait for UART to set Transmit Holding Empty in LSR.
  while ((ReadReg(LSR) & LSR_TX_IDLE) == 0)
    80005aba:	10000737          	lui	a4,0x10000
    80005abe:	0715                	addi	a4,a4,5 # 10000005 <_entry-0x6ffffffb>
    80005ac0:	00074783          	lbu	a5,0(a4)
    80005ac4:	0207f793          	andi	a5,a5,32
    80005ac8:	dfe5                	beqz	a5,80005ac0 <uartputc_sync+0x26>
    ;
  WriteReg(THR, c);
    80005aca:	0ff4f513          	zext.b	a0,s1
    80005ace:	100007b7          	lui	a5,0x10000
    80005ad2:	00a78023          	sb	a0,0(a5) # 10000000 <_entry-0x70000000>

  if (panicking == 0)
    80005ad6:	00004797          	auipc	a5,0x4
    80005ada:	7fa7a783          	lw	a5,2042(a5) # 8000a2d0 <panicking>
    80005ade:	cb91                	beqz	a5,80005af2 <uartputc_sync+0x58>
    pop_off();
}
    80005ae0:	60e2                	ld	ra,24(sp)
    80005ae2:	6442                	ld	s0,16(sp)
    80005ae4:	64a2                	ld	s1,8(sp)
    80005ae6:	6105                	addi	sp,sp,32
    80005ae8:	8082                	ret
    push_off();
    80005aea:	0aa000ef          	jal	80005b94 <push_off>
    80005aee:	b7c9                	j	80005ab0 <uartputc_sync+0x16>
    for (;;)
    80005af0:	a001                	j	80005af0 <uartputc_sync+0x56>
    pop_off();
    80005af2:	118000ef          	jal	80005c0a <pop_off>
}
    80005af6:	b7ed                	j	80005ae0 <uartputc_sync+0x46>

0000000080005af8 <uartintr>:
// handle a uart interrupt, raised because input has
// arrived, or the uart is ready for more output, or
// both. called from devintr().
void
uartintr(void)
{
    80005af8:	1101                	addi	sp,sp,-32
    80005afa:	ec06                	sd	ra,24(sp)
    80005afc:	e822                	sd	s0,16(sp)
    80005afe:	e426                	sd	s1,8(sp)
    80005b00:	e04a                	sd	s2,0(sp)
    80005b02:	1000                	addi	s0,sp,32
  ReadReg(ISR); // acknowledge the interrupt
    80005b04:	100007b7          	lui	a5,0x10000
    80005b08:	0789                	addi	a5,a5,2 # 10000002 <_entry-0x6ffffffe>
    80005b0a:	0007c783          	lbu	a5,0(a5)

  if (ReadReg(LSR) & LSR_TX_IDLE) {
    80005b0e:	100007b7          	lui	a5,0x10000
    80005b12:	0795                	addi	a5,a5,5 # 10000005 <_entry-0x6ffffffb>
    80005b14:	0007c783          	lbu	a5,0(a5)
    80005b18:	0207f793          	andi	a5,a5,32
    80005b1c:	ef99                	bnez	a5,80005b3a <uartintr+0x42>
  if (ReadReg(LSR) & LSR_RX_READY) {
    80005b1e:	100004b7          	lui	s1,0x10000
    80005b22:	0495                	addi	s1,s1,5 # 10000005 <_entry-0x6ffffffb>
    return ReadReg(RHR);
    80005b24:	10000937          	lui	s2,0x10000
  if (ReadReg(LSR) & LSR_RX_READY) {
    80005b28:	0004c783          	lbu	a5,0(s1)
    80005b2c:	8b85                	andi	a5,a5,1
    80005b2e:	cf89                	beqz	a5,80005b48 <uartintr+0x50>
    return ReadReg(RHR);
    80005b30:	00094503          	lbu	a0,0(s2) # 10000000 <_entry-0x70000000>
  // read and process incoming characters, if any.
  while (1) {
    int c = uartgetc();
    if (c == -1)
      break;
    consoleintr(c);
    80005b34:	8f3ff0ef          	jal	80005426 <consoleintr>
  while (1) {
    80005b38:	bfc5                	j	80005b28 <uartintr+0x30>
    wakeup(&tx_chan);
    80005b3a:	00004517          	auipc	a0,0x4
    80005b3e:	79a50513          	addi	a0,a0,1946 # 8000a2d4 <tx_chan>
    80005b42:	8f9fb0ef          	jal	8000143a <wakeup>
    80005b46:	bfe1                	j	80005b1e <uartintr+0x26>
  }
}
    80005b48:	60e2                	ld	ra,24(sp)
    80005b4a:	6442                	ld	s0,16(sp)
    80005b4c:	64a2                	ld	s1,8(sp)
    80005b4e:	6902                	ld	s2,0(sp)
    80005b50:	6105                	addi	sp,sp,32
    80005b52:	8082                	ret

0000000080005b54 <initlock>:
#include "proc.h"
#include "defs.h"

void
initlock(struct spinlock *lk, char *name)
{
    80005b54:	1141                	addi	sp,sp,-16
    80005b56:	e422                	sd	s0,8(sp)
    80005b58:	0800                	addi	s0,sp,16
  lk->name = name;
    80005b5a:	e50c                	sd	a1,8(a0)
  lk->locked = 0;
    80005b5c:	00052023          	sw	zero,0(a0)
  lk->cpu = 0;
    80005b60:	00053823          	sd	zero,16(a0)
}
    80005b64:	6422                	ld	s0,8(sp)
    80005b66:	0141                	addi	sp,sp,16
    80005b68:	8082                	ret

0000000080005b6a <holding>:
// Interrupts must be off.
int
holding(struct spinlock *lk)
{
  int r;
  r = (lk->locked && lk->cpu == mycpu());
    80005b6a:	411c                	lw	a5,0(a0)
    80005b6c:	e399                	bnez	a5,80005b72 <holding+0x8>
    80005b6e:	4501                	li	a0,0
  return r;
}
    80005b70:	8082                	ret
{
    80005b72:	1101                	addi	sp,sp,-32
    80005b74:	ec06                	sd	ra,24(sp)
    80005b76:	e822                	sd	s0,16(sp)
    80005b78:	e426                	sd	s1,8(sp)
    80005b7a:	1000                	addi	s0,sp,32
  r = (lk->locked && lk->cpu == mycpu());
    80005b7c:	6904                	ld	s1,16(a0)
    80005b7e:	a00fb0ef          	jal	80000d7e <mycpu>
    80005b82:	40a48533          	sub	a0,s1,a0
    80005b86:	00153513          	seqz	a0,a0
}
    80005b8a:	60e2                	ld	ra,24(sp)
    80005b8c:	6442                	ld	s0,16(sp)
    80005b8e:	64a2                	ld	s1,8(sp)
    80005b90:	6105                	addi	sp,sp,32
    80005b92:	8082                	ret

0000000080005b94 <push_off>:
// it takes two pop_off()s to undo two push_off()s.  Also, if interrupts
// are initially off, then push_off, pop_off leaves them off.

void
push_off(void)
{
    80005b94:	1101                	addi	sp,sp,-32
    80005b96:	ec06                	sd	ra,24(sp)
    80005b98:	e822                	sd	s0,16(sp)
    80005b9a:	e426                	sd	s1,8(sp)
    80005b9c:	1000                	addi	s0,sp,32
  __asm__ __volatile__("csrrc %0, sstatus, %1" : "=r"(x) : "rK"(x) : "memory");
    80005b9e:	100174f3          	csrrci	s1,sstatus,2
  // disable interrupts to prevent an involuntary context
  // switch while using mycpu().
  uint64 flags = rc_sstatus(SSTATUS_SIE);
  int old = !!(flags & SSTATUS_SIE);

  if (mycpu()->noff == 0)
    80005ba2:	9dcfb0ef          	jal	80000d7e <mycpu>
    80005ba6:	5d3c                	lw	a5,120(a0)
    80005ba8:	cb99                	beqz	a5,80005bbe <push_off+0x2a>
    mycpu()->intena = old;
  mycpu()->noff += 1;
    80005baa:	9d4fb0ef          	jal	80000d7e <mycpu>
    80005bae:	5d3c                	lw	a5,120(a0)
    80005bb0:	2785                	addiw	a5,a5,1
    80005bb2:	dd3c                	sw	a5,120(a0)
}
    80005bb4:	60e2                	ld	ra,24(sp)
    80005bb6:	6442                	ld	s0,16(sp)
    80005bb8:	64a2                	ld	s1,8(sp)
    80005bba:	6105                	addi	sp,sp,32
    80005bbc:	8082                	ret
    mycpu()->intena = old;
    80005bbe:	9c0fb0ef          	jal	80000d7e <mycpu>
  int old = !!(flags & SSTATUS_SIE);
    80005bc2:	8085                	srli	s1,s1,0x1
    80005bc4:	8885                	andi	s1,s1,1
    mycpu()->intena = old;
    80005bc6:	dd64                	sw	s1,124(a0)
    80005bc8:	b7cd                	j	80005baa <push_off+0x16>

0000000080005bca <acquire>:
{
    80005bca:	1101                	addi	sp,sp,-32
    80005bcc:	ec06                	sd	ra,24(sp)
    80005bce:	e822                	sd	s0,16(sp)
    80005bd0:	e426                	sd	s1,8(sp)
    80005bd2:	1000                	addi	s0,sp,32
    80005bd4:	84aa                	mv	s1,a0
  push_off(); // disable interrupts to avoid deadlock.
    80005bd6:	fbfff0ef          	jal	80005b94 <push_off>
  if (holding(lk))
    80005bda:	8526                	mv	a0,s1
    80005bdc:	f8fff0ef          	jal	80005b6a <holding>
  while (__atomic_exchange_n(&lk->locked, 1, __ATOMIC_ACQUIRE) != 0)
    80005be0:	4705                	li	a4,1
  if (holding(lk))
    80005be2:	ed11                	bnez	a0,80005bfe <acquire+0x34>
  while (__atomic_exchange_n(&lk->locked, 1, __ATOMIC_ACQUIRE) != 0)
    80005be4:	87ba                	mv	a5,a4
    80005be6:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    80005bea:	2781                	sext.w	a5,a5
    80005bec:	ffe5                	bnez	a5,80005be4 <acquire+0x1a>
  lk->cpu = mycpu();
    80005bee:	990fb0ef          	jal	80000d7e <mycpu>
    80005bf2:	e888                	sd	a0,16(s1)
}
    80005bf4:	60e2                	ld	ra,24(sp)
    80005bf6:	6442                	ld	s0,16(sp)
    80005bf8:	64a2                	ld	s1,8(sp)
    80005bfa:	6105                	addi	sp,sp,32
    80005bfc:	8082                	ret
    panic("acquire");
    80005bfe:	00002517          	auipc	a0,0x2
    80005c02:	b2250513          	addi	a0,a0,-1246 # 80007720 <etext+0x720>
    80005c06:	d57ff0ef          	jal	8000595c <panic>

0000000080005c0a <pop_off>:

void
pop_off(void)
{
    80005c0a:	1141                	addi	sp,sp,-16
    80005c0c:	e406                	sd	ra,8(sp)
    80005c0e:	e022                	sd	s0,0(sp)
    80005c10:	0800                	addi	s0,sp,16
  struct cpu *c = mycpu();
    80005c12:	96cfb0ef          	jal	80000d7e <mycpu>
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80005c16:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80005c1a:	8b89                	andi	a5,a5,2
  if (intr_get())
    80005c1c:	e38d                	bnez	a5,80005c3e <pop_off+0x34>
    panic("pop_off - interruptible");
  if (c->noff < 1)
    80005c1e:	5d3c                	lw	a5,120(a0)
    80005c20:	02f05563          	blez	a5,80005c4a <pop_off+0x40>
    panic("pop_off");
  c->noff -= 1;
    80005c24:	37fd                	addiw	a5,a5,-1
    80005c26:	0007871b          	sext.w	a4,a5
    80005c2a:	dd3c                	sw	a5,120(a0)
  if (c->noff == 0 && c->intena)
    80005c2c:	e709                	bnez	a4,80005c36 <pop_off+0x2c>
    80005c2e:	5d7c                	lw	a5,124(a0)
    80005c30:	c399                	beqz	a5,80005c36 <pop_off+0x2c>
  __asm__ __volatile__("csrs sstatus, %0" ::"rK"(x) : "memory");
    80005c32:	10016073          	csrsi	sstatus,2
    intr_on();
}
    80005c36:	60a2                	ld	ra,8(sp)
    80005c38:	6402                	ld	s0,0(sp)
    80005c3a:	0141                	addi	sp,sp,16
    80005c3c:	8082                	ret
    panic("pop_off - interruptible");
    80005c3e:	00002517          	auipc	a0,0x2
    80005c42:	aea50513          	addi	a0,a0,-1302 # 80007728 <etext+0x728>
    80005c46:	d17ff0ef          	jal	8000595c <panic>
    panic("pop_off");
    80005c4a:	00002517          	auipc	a0,0x2
    80005c4e:	af650513          	addi	a0,a0,-1290 # 80007740 <etext+0x740>
    80005c52:	d0bff0ef          	jal	8000595c <panic>

0000000080005c56 <release>:
{
    80005c56:	1101                	addi	sp,sp,-32
    80005c58:	ec06                	sd	ra,24(sp)
    80005c5a:	e822                	sd	s0,16(sp)
    80005c5c:	e426                	sd	s1,8(sp)
    80005c5e:	1000                	addi	s0,sp,32
    80005c60:	84aa                	mv	s1,a0
  if (!holding(lk))
    80005c62:	f09ff0ef          	jal	80005b6a <holding>
    80005c66:	cd11                	beqz	a0,80005c82 <release+0x2c>
  lk->cpu = 0;
    80005c68:	0004b823          	sd	zero,16(s1)
  __atomic_store_n(&lk->locked, 0, __ATOMIC_RELEASE);
    80005c6c:	0310000f          	fence	rw,w
    80005c70:	0004a023          	sw	zero,0(s1)
  pop_off();
    80005c74:	f97ff0ef          	jal	80005c0a <pop_off>
}
    80005c78:	60e2                	ld	ra,24(sp)
    80005c7a:	6442                	ld	s0,16(sp)
    80005c7c:	64a2                	ld	s1,8(sp)
    80005c7e:	6105                	addi	sp,sp,32
    80005c80:	8082                	ret
    panic("release");
    80005c82:	00002517          	auipc	a0,0x2
    80005c86:	ac650513          	addi	a0,a0,-1338 # 80007748 <etext+0x748>
    80005c8a:	cd3ff0ef          	jal	8000595c <panic>
	...

0000000080006000 <_trampoline>:
    80006000:	14051073          	csrw	sscratch,a0
    80006004:	02000537          	lui	a0,0x2000
    80006008:	357d                	addiw	a0,a0,-1 # 1ffffff <_entry-0x7e000001>
    8000600a:	0536                	slli	a0,a0,0xd
    8000600c:	02153423          	sd	ra,40(a0)
    80006010:	02253823          	sd	sp,48(a0)
    80006014:	02353c23          	sd	gp,56(a0)
    80006018:	04453023          	sd	tp,64(a0)
    8000601c:	04553423          	sd	t0,72(a0)
    80006020:	04653823          	sd	t1,80(a0)
    80006024:	04753c23          	sd	t2,88(a0)
    80006028:	f120                	sd	s0,96(a0)
    8000602a:	f524                	sd	s1,104(a0)
    8000602c:	fd2c                	sd	a1,120(a0)
    8000602e:	e150                	sd	a2,128(a0)
    80006030:	e554                	sd	a3,136(a0)
    80006032:	e958                	sd	a4,144(a0)
    80006034:	ed5c                	sd	a5,152(a0)
    80006036:	0b053023          	sd	a6,160(a0)
    8000603a:	0b153423          	sd	a7,168(a0)
    8000603e:	0b253823          	sd	s2,176(a0)
    80006042:	0b353c23          	sd	s3,184(a0)
    80006046:	0d453023          	sd	s4,192(a0)
    8000604a:	0d553423          	sd	s5,200(a0)
    8000604e:	0d653823          	sd	s6,208(a0)
    80006052:	0d753c23          	sd	s7,216(a0)
    80006056:	0f853023          	sd	s8,224(a0)
    8000605a:	0f953423          	sd	s9,232(a0)
    8000605e:	0fa53823          	sd	s10,240(a0)
    80006062:	0fb53c23          	sd	s11,248(a0)
    80006066:	11c53023          	sd	t3,256(a0)
    8000606a:	11d53423          	sd	t4,264(a0)
    8000606e:	11e53823          	sd	t5,272(a0)
    80006072:	11f53c23          	sd	t6,280(a0)
    80006076:	140022f3          	csrr	t0,sscratch
    8000607a:	06553823          	sd	t0,112(a0)
    8000607e:	00853103          	ld	sp,8(a0)
    80006082:	02053203          	ld	tp,32(a0)
    80006086:	01053283          	ld	t0,16(a0)
    8000608a:	00053303          	ld	t1,0(a0)
    8000608e:	12000073          	sfence.vma
    80006092:	18031073          	csrw	satp,t1
    80006096:	12000073          	sfence.vma
    8000609a:	9282                	jalr	t0

000000008000609c <userret>:
    8000609c:	0000100f          	fence.i
    800060a0:	12000073          	sfence.vma
    800060a4:	18051073          	csrw	satp,a0
    800060a8:	12000073          	sfence.vma
    800060ac:	02000537          	lui	a0,0x2000
    800060b0:	357d                	addiw	a0,a0,-1 # 1ffffff <_entry-0x7e000001>
    800060b2:	0536                	slli	a0,a0,0xd
    800060b4:	02853083          	ld	ra,40(a0)
    800060b8:	03053103          	ld	sp,48(a0)
    800060bc:	03853183          	ld	gp,56(a0)
    800060c0:	04053203          	ld	tp,64(a0)
    800060c4:	04853283          	ld	t0,72(a0)
    800060c8:	05053303          	ld	t1,80(a0)
    800060cc:	05853383          	ld	t2,88(a0)
    800060d0:	7120                	ld	s0,96(a0)
    800060d2:	7524                	ld	s1,104(a0)
    800060d4:	7d2c                	ld	a1,120(a0)
    800060d6:	6150                	ld	a2,128(a0)
    800060d8:	6554                	ld	a3,136(a0)
    800060da:	6958                	ld	a4,144(a0)
    800060dc:	6d5c                	ld	a5,152(a0)
    800060de:	0a053803          	ld	a6,160(a0)
    800060e2:	0a853883          	ld	a7,168(a0)
    800060e6:	0b053903          	ld	s2,176(a0)
    800060ea:	0b853983          	ld	s3,184(a0)
    800060ee:	0c053a03          	ld	s4,192(a0)
    800060f2:	0c853a83          	ld	s5,200(a0)
    800060f6:	0d053b03          	ld	s6,208(a0)
    800060fa:	0d853b83          	ld	s7,216(a0)
    800060fe:	0e053c03          	ld	s8,224(a0)
    80006102:	0e853c83          	ld	s9,232(a0)
    80006106:	0f053d03          	ld	s10,240(a0)
    8000610a:	0f853d83          	ld	s11,248(a0)
    8000610e:	10053e03          	ld	t3,256(a0)
    80006112:	10853e83          	ld	t4,264(a0)
    80006116:	11053f03          	ld	t5,272(a0)
    8000611a:	11853f83          	ld	t6,280(a0)
    8000611e:	7928                	ld	a0,112(a0)
    80006120:	10200073          	sret
	...
