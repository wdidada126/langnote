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
  %$t2 = load i32, i32* %$v0
  %$t3 = add i32 %$t2, 1
  store i32 %$t3, i32* %$v0
  %$t4 = load i32, i32* %$v0
  %$t5 = srem i32 %$t4, 2
  %$2 = icmp ne i32 %$t5, 0
  br i1 %$2, label %$if_then_4, label %$if_else_5

$while_end_3:
  %$t12 = load i32, i32* %$v1
  ret i32 %$t12

$if_then_4:
  br label %$while_cond_1

$if_else_5:
  br label %$if_end_6

$if_end_6:
  %$t6 = load i32, i32* %$v1
  %$t7 = load i32, i32* %$v0
  %$3 = icmp sgt i32 %$t7, 2
  %$t8 = zext i1 %$3 to i32
  store i32 0, i32* %$v2
  %$4 = icmp ne i32 %$t8, 0
  br i1 %$4, label %$sc_rhs_7, label %$sc_end_8

$sc_rhs_7:
  call void @rhs_tick()
  %$5 = icmp ne i32 7, 0
  %$t9 = zext i1 %$5 to i32
  store i32 %$t9, i32* %$v2
  br label %$sc_end_8

$sc_end_8:
  %$t10 = load i32, i32* %$v2
  %$t11 = add i32 %$t6, %$t10
  store i32 %$t11, i32* %$v1
  br label %$while_cond_1
}
