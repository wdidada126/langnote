declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

define i32 @main() {
$entry:
  %$v0 = alloca i32
  %$v1 = alloca i32
  %$t0 = call i32 @getint()
  store i32 %$t0, i32* %$v0
  %$t1 = call i32 @getint()
  store i32 %$t1, i32* %$v1
  %$t2 = load i32, i32* %$v0
  %$t3 = mul i32 %$t2, 17
  %$t4 = load i32, i32* %$v1
  %$t5 = add i32 %$t3, %$t4
  call void @putint(i32 %$t5)
  call void @putch(i32 32)
  %$t6 = load i32, i32* %$v0
  %$t7 = load i32, i32* %$v1
  %$t8 = sub i32 %$t6, %$t7
  call void @putint(i32 %$t8)
  call void @putch(i32 10)
  ret i32 0
}
