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
  %$0 = icmp slt i32 %$t0, 6
  %$t1 = zext i1 %$0 to i32
  %$1 = icmp ne i32 %$t1, 0
  br i1 %$1, label %$while_body_2, label %$while_end_3

$while_body_2:
  %$t2 = load i32, i32* %$v1
  %$t3 = load i32, i32* %$v0
  %$t4 = srem i32 %$t3, 2
  store i32 0, i32* %$v2
  %$2 = icmp ne i32 %$t4, 0
  br i1 %$2, label %$sc_rhs_4, label %$sc_end_5

$while_end_3:
  %$t10 = load i32, i32* %$v1
  ret i32 %$t10

$sc_rhs_4:
  call void @rhs_tick()
  %$3 = icmp ne i32 7, 0
  %$t5 = zext i1 %$3 to i32
  store i32 %$t5, i32* %$v2
  br label %$sc_end_5

$sc_end_5:
  %$t6 = load i32, i32* %$v2
  %$t7 = add i32 %$t2, %$t6
  store i32 %$t7, i32* %$v1
  %$t8 = load i32, i32* %$v0
  %$t9 = add i32 %$t8, 1
  store i32 %$t9, i32* %$v0
  br label %$while_cond_1
}
