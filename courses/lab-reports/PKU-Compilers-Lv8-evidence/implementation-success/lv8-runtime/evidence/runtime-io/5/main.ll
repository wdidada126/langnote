@__sysy_global_0 = global i32 0

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

define void @__sysy_function_0() {
$entry:
  %$t0 = call i32 @getint()
  store i32 %$t0, i32* @__sysy_global_0
  ret void
}

define i32 @__sysy_function_1(i32 %$arg0) {
$entry:
  %$v0 = alloca i32
  store i32 %$arg0, i32* %$v0
  %$t0 = load i32, i32* %$v0
  %$t1 = mul i32 %$t0, 2
  ret i32 %$t1
}

define i32 @main() {
$entry:
  call void @__sysy_function_0()
  %$t0 = load i32, i32* @__sysy_global_0
  %$t1 = call i32 @__sysy_function_1(i32 %$t0)
  call void @putint(i32 %$t1)
  call void @putch(i32 10)
  ret i32 0
}
