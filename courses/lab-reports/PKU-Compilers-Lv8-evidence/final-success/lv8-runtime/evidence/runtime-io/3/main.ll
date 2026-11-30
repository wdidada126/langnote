declare void @putint(i32)

declare void @putch(i32)

define void @__sysy_function_0(i32 %$arg0) {
$entry:
  %$v0 = alloca i32
  store i32 %$arg0, i32* %$v0
  %$t0 = load i32, i32* %$v0
  %$0 = icmp ne i32 %$t0, 0
  br i1 %$0, label %$if_then_1, label %$if_else_2

$if_then_1:
  %$t1 = load i32, i32* %$v0
  call void @putint(i32 %$t1)
  call void @putch(i32 32)
  %$t2 = load i32, i32* %$v0
  %$t3 = sub i32 %$t2, 1
  call void @__sysy_function_0(i32 %$t3)
  br label %$if_end_3

$if_else_2:
  br label %$if_end_3

$if_end_3:
  ret void
}

define i32 @main() {
$entry:
  call void @__sysy_function_0(i32 4)
  call void @putch(i32 10)
  ret i32 0
}
