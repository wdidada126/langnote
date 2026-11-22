declare void @abort()

define i32 @compiled_main() {
$entry:
  %$v0 = alloca i32
  %$v1 = alloca i32
  %$v2 = alloca i32
  %$t0 = sub i32 0, 3
  store i32 %$t0, i32* %$v0
  store i32 7, i32* %$v1
  %$t1 = load i32, i32* %$v0
  store i32 1, i32* %$v2
  %$0 = icmp ne i32 %$t1, 0
  br i1 %$0, label %$sc_end_2, label %$sc_rhs_1

$sc_end_2:
  %$t5 = load i32, i32* %$v2
  ret i32 %$t5

$sc_rhs_1:
  call void @abort()
  %$t2 = load i32, i32* %$v1
  %$t3 = add i32 %$t2, 3
  %$1 = icmp ne i32 %$t3, 0
  %$t4 = zext i1 %$1 to i32
  store i32 %$t4, i32* %$v2
  br label %$sc_end_2
}
