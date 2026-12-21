# 任意进制转换接口草案

建议导入名为 `num_base`。以下为讨论用伪签名，未承诺 K ABI。

```text
convert_base(src: const u8[:], from_base: i64, to_base: i64, out: u8[>..]&) -> i64
parse_base(src: const u8[:], radix: i64, out: i64&) -> i64
format_base(val: i64, radix: i64, out: u8[>..]&) -> i64
format_base_lower(val: i64, radix: i64, out: u8[>..]&) -> i64
is_valid_in_base(src: const u8[:], radix: i64) -> bool
digit_count(val: i64, radix: i64) -> i64
base_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 带精度的数值，首个夹具使用「为任意进制转换构造最小有效带精度的数值，调用 convert_base。对照组覆盖零、最小正数和边界值」 |
| 成功 | 返回数值与精度信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。溢出或精度不足时显式报告 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
