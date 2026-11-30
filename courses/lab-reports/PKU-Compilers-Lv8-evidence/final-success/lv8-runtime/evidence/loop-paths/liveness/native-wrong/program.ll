define i32 @compiled_main() {
$entry:
  %$v0 = alloca i32
  store i32 0, i32* %$v0
  br label %$while_cond_1

$while_cond_1:
  %$t0 = load i32, i32* %$v0
  %$0 = icmp slt i32 %$t0, 3
  %$t1 = zext i1 %$0 to i32
  %$1 = icmp ne i32 %$t1, 0
  br i1 %$1, label %$while_cond_1, label %$while_end_3

$while_end_3:
  %$t4 = load i32, i32* %$v0
  ret i32 %$t4
}
