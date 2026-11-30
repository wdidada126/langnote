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
  %$0 = icmp slt i32 %$t0, 8
  %$t1 = zext i1 %$0 to i32
  %$1 = icmp ne i32 %$t1, 0
  br i1 %$1, label %$while_body_2, label %$while_end_3

$while_body_2:
  %$t2 = load i32, i32* %$v0
  %$2 = icmp eq i32 %$t2, 3
  %$t3 = zext i1 %$2 to i32
  %$3 = icmp ne i32 %$t3, 0
  br i1 %$3, label %$if_then_4, label %$if_else_5

$while_end_3:
  %$t12 = load i32, i32* %$v1
  ret i32 %$t12

$if_then_4:
  br label %$while_end_3

$if_else_5:
  br label %$if_end_6

$if_end_6:
  %$t4 = load i32, i32* %$v1
  %$t5 = load i32, i32* %$v0
  %$t6 = srem i32 %$t5, 2
  store i32 1, i32* %$v2
  %$4 = icmp ne i32 %$t6, 0
  br i1 %$4, label %$sc_end_8, label %$sc_rhs_7

$sc_end_8:
  %$t8 = load i32, i32* %$v2
  %$t9 = add i32 %$t4, %$t8
  store i32 %$t9, i32* %$v1
  %$t10 = load i32, i32* %$v0
  %$t11 = add i32 %$t10, 1
  store i32 %$t11, i32* %$v0
  br label %$while_cond_1

$sc_rhs_7:
  call void @rhs_tick()
  %$5 = icmp ne i32 0, 0
  %$t7 = zext i1 %$5 to i32
  store i32 %$t7, i32* %$v2
  br label %$sc_end_8
}
