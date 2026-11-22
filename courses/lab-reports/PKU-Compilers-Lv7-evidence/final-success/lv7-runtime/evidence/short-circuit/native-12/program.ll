declare void @abort()

define i32 @compiled_main() {
$entry:
  %$v0 = alloca i32
  %$v1 = alloca i32
  %$v2 = alloca i32
  %$v3 = alloca i32
  %$v4 = alloca i32
  store i32 1, i32* %$v0
  store i32 0, i32* %$v1
  store i32 7, i32* %$v2
  %$t0 = load i32, i32* %$v0
  store i32 0, i32* %$v3
  %$0 = icmp ne i32 %$t0, 0
  br i1 %$0, label %$sc_rhs_1, label %$sc_end_2

$sc_rhs_1:
  call void @abort()
  %$t1 = load i32, i32* %$v1
  %$1 = icmp ne i32 %$t1, 0
  %$t2 = zext i1 %$1 to i32
  store i32 %$t2, i32* %$v3
  br label %$sc_end_2

$sc_end_2:
  %$t3 = load i32, i32* %$v3
  store i32 1, i32* %$v4
  %$2 = icmp ne i32 %$t3, 0
  br i1 %$2, label %$sc_end_4, label %$sc_rhs_3

$sc_end_4:
  %$t6 = load i32, i32* %$v4
  ret i32 %$t6

$sc_rhs_3:
  %$t4 = load i32, i32* %$v2
  %$3 = icmp ne i32 %$t4, 0
  %$t5 = zext i1 %$3 to i32
  store i32 %$t5, i32* %$v4
  br label %$sc_end_4
}
