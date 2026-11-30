declare void @putint(i32)

declare void @putch(i32)

declare void @starttime()

declare void @stoptime()

define i32 @main() {
$entry:
  call void @starttime()
  %$t0 = sub i32 0, 2147483647
  %$t1 = sub i32 %$t0, 1
  call void @putint(i32 %$t1)
  call void @putch(i32 32)
  call void @putint(i32 2147483647)
  call void @putch(i32 10)
  call void @stoptime()
  ret i32 0
}
