define i32 @compiled_main() {
$entry:
  %$0 = icmp eq i32 29, 33
  %$t0 = zext i1 %$0 to i32
  %$t1 = srem i32 %$t0, 997
  %$t2 = mul i32 73, 17
  %$t3 = srem i32 %$t2, 997
  %$t4 = mul i32 %$t1, %$t3
  %$t5 = srem i32 %$t4, 997
  %$t6 = add i32 68, 23
  %$t7 = srem i32 %$t6, 997
  %$t8 = mul i32 %$t7, 64
  %$t9 = srem i32 %$t8, 997
  %$1 = icmp sgt i32 %$t5, %$t9
  %$t10 = zext i1 %$1 to i32
  %$t11 = srem i32 %$t10, 997
  ret i32 %$t11
}
