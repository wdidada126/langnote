declare i32 @getch()

declare void @putch(i32)

define i32 @main() {
$entry:
  %$v0 = alloca i32
  %$v1 = alloca i32
  %$t0 = call i32 @getch()
  store i32 %$t0, i32* %$v0
  br label %$while_cond_1

$while_cond_1:
  %$t1 = load i32, i32* %$v0
  %$0 = icmp ne i32 %$t1, 10
  %$t2 = zext i1 %$0 to i32
  store i32 0, i32* %$v1
  %$1 = icmp ne i32 %$t2, 0
  br i1 %$1, label %$sc_rhs_4, label %$sc_end_5

$sc_rhs_4:
  %$t3 = load i32, i32* %$v0
  %$t4 = sub i32 0, 1
  %$2 = icmp ne i32 %$t3, %$t4
  %$t5 = zext i1 %$2 to i32
  %$3 = icmp ne i32 %$t5, 0
  %$t6 = zext i1 %$3 to i32
  store i32 %$t6, i32* %$v1
  br label %$sc_end_5

$sc_end_5:
  %$t7 = load i32, i32* %$v1
  %$4 = icmp ne i32 %$t7, 0
  br i1 %$4, label %$while_body_2, label %$while_end_3

$while_body_2:
  %$t8 = load i32, i32* %$v0
  call void @putch(i32 %$t8)
  %$t9 = call i32 @getch()
  store i32 %$t9, i32* %$v0
  br label %$while_cond_1

$while_end_3:
  call void @putch(i32 10)
  ret i32 0
}
