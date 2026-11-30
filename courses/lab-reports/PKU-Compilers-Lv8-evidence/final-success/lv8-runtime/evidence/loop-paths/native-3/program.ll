declare void @rhs_tick()

define i32 @compiled_main() {
$entry:
  %$v0 = alloca i32
  %$v1 = alloca i32
  %$v2 = alloca i32
  store i32 0, i32* %$v0
  store i32 0, i32* %$v1
  br label %$while_cond_1

$while_cond_1:
  %$t0 = load i32, i32* %$v0
  %$0 = icmp slt i32 %$t0, 3
  %$t1 = zext i1 %$0 to i32
  store i32 1, i32* %$v2
  %$1 = icmp ne i32 %$t1, 0
  br i1 %$1, label %$sc_end_5, label %$sc_rhs_4

$sc_end_5:
  %$t5 = load i32, i32* %$v2
  %$2 = icmp ne i32 %$t5, 0
  br i1 %$2, label %$while_body_2, label %$while_end_3

$sc_rhs_4:
  call void @rhs_tick()
  %$t2 = load i32, i32* %$v0
  %$3 = icmp slt i32 %$t2, 5
  %$t3 = zext i1 %$3 to i32
  %$4 = icmp ne i32 %$t3, 0
  %$t4 = zext i1 %$4 to i32
  store i32 %$t4, i32* %$v2
  br label %$sc_end_5

$while_body_2:
  %$t6 = load i32, i32* %$v1
  %$t7 = load i32, i32* %$v0
  %$t8 = add i32 %$t6, %$t7
  store i32 %$t8, i32* %$v1
  %$t9 = load i32, i32* %$v0
  %$t10 = add i32 %$t9, 1
  store i32 %$t10, i32* %$v0
  br label %$while_cond_1

$while_end_3:
  %$t11 = load i32, i32* %$v1
  ret i32 %$t11
}
