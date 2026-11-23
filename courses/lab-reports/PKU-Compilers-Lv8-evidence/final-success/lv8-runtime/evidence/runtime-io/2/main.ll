declare void @putint(i32)

declare void @putch(i32)

define i32 @__sysy_function_0(i32 %$arg0) {
$entry:
  %$v0 = alloca i32
  store i32 %$arg0, i32* %$v0
  %$t0 = load i32, i32* %$v0
  call void @putint(i32 %$t0)
  call void @putch(i32 32)
  %$t1 = load i32, i32* %$v0
  ret i32 %$t1
}

define i32 @main() {
$entry:
  %$v0 = alloca i32
  %$v1 = alloca i32
  %$v2 = alloca i32
  %$v3 = alloca i32
  %$v4 = alloca i32
  %$v5 = alloca i32
  store i32 0, i32* %$v0
  store i32 1, i32* %$v1
  %$t0 = load i32, i32* %$v0
  store i32 0, i32* %$v2
  %$0 = icmp ne i32 %$t0, 0
  br i1 %$0, label %$sc_rhs_1, label %$sc_end_2

$sc_rhs_1:
  %$t1 = call i32 @__sysy_function_0(i32 1)
  %$1 = icmp ne i32 %$t1, 0
  %$t2 = zext i1 %$1 to i32
  store i32 %$t2, i32* %$v2
  br label %$sc_end_2

$sc_end_2:
  %$t3 = load i32, i32* %$v2
  %$t4 = load i32, i32* %$v1
  store i32 1, i32* %$v3
  %$2 = icmp ne i32 %$t4, 0
  br i1 %$2, label %$sc_end_4, label %$sc_rhs_3

$sc_end_4:
  %$t7 = load i32, i32* %$v3
  %$t8 = load i32, i32* %$v1
  store i32 0, i32* %$v4
  %$3 = icmp ne i32 %$t8, 0
  br i1 %$3, label %$sc_rhs_5, label %$sc_end_6

$sc_rhs_3:
  %$t5 = call i32 @__sysy_function_0(i32 2)
  %$4 = icmp ne i32 %$t5, 0
  %$t6 = zext i1 %$4 to i32
  store i32 %$t6, i32* %$v3
  br label %$sc_end_4

$sc_rhs_5:
  %$t9 = call i32 @__sysy_function_0(i32 3)
  %$5 = icmp ne i32 %$t9, 0
  %$t10 = zext i1 %$5 to i32
  store i32 %$t10, i32* %$v4
  br label %$sc_end_6

$sc_end_6:
  %$t11 = load i32, i32* %$v4
  %$t12 = load i32, i32* %$v0
  store i32 1, i32* %$v5
  %$6 = icmp ne i32 %$t12, 0
  br i1 %$6, label %$sc_end_8, label %$sc_rhs_7

$sc_end_8:
  %$t15 = load i32, i32* %$v5
  call void @putch(i32 10)
  ret i32 0

$sc_rhs_7:
  %$t13 = call i32 @__sysy_function_0(i32 4)
  %$7 = icmp ne i32 %$t13, 0
  %$t14 = zext i1 %$7 to i32
  store i32 %$t14, i32* %$v5
  br label %$sc_end_8
}
