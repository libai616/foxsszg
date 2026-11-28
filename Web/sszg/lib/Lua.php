<?php
/**
 * Lua 表编码器
 * 客户端要求返回 Lua 代码格式：loadstring("return " .. response)
 *
 * 输出格式参考原 role.php：
 *   {['msg'] = [[info]], ['data'] = {['server_list'] = {[1] = {['srv_id'] = [[dev_1]], ...}}}}
 *   整数直接写数字，字符串用 [[...]] 长括号
 */
class Lua
{
    /**
     * @param array  $arr     关联/索引数组
     * @param int    $indent  缩进层级
     */
    public static function encode(array $arr, int $indent = 0): string
    {
        $pad  = str_repeat('  ', $indent);
        $pad2 = str_repeat('  ', $indent + 1);
        if (!$arr) return '{}';

        $lines = ["{"];
        // 判断是否为「纯索引数组」（键为 0..n-1 连续整数）
        // Lua 数组下标从 1 开始，纯索引数组必须 +1，否则客户端遍历会漏项
        $isSeq = array_is_list($arr);
        foreach ($arr as $k => $v) {
            if ($isSeq) {
                $key = '[' . ($k + 1) . ']';      // 0-based => 1-based
            } elseif (is_int($k)) {
                $key = '[' . $k . ']';            // 稀疏整数键保持原样
            } else {
                $key = "['" . $k . "']";
            }
            $lines[] = $pad2 . $key . ' = ' . self::val($v, $indent + 1) . ',';
        }
        $lines[] = $pad . '}';
        return implode("\n", $lines);
    }

    private static function val($v, int $indent): string
    {
        if (is_int($v))    return (string)$v;
        if (is_float($v))  return rtrim(rtrim(sprintf('%.8F', $v), '0'), '.') ?: '0';
        if (is_bool($v))   return $v ? 'true' : 'false';
        if ($v === null)   return 'nil';
        if (is_array($v))  return self::encode($v, $indent);
        // 字符串：用 [[...]] 长括号；若内容含 ]] 则退回引号转义
        $s = (string)$v;
        if (strpos($s, ']]') === false) {
            return '[[' . $s . ']]';
        }
        return '"' . addcslashes($s, "\\\"\n\r\t") . '"';
    }

    /** 编码为完整可执行 Lua 代码（含 return） */
    public static function toLuaReturn(array $arr): string
    {
        return self::encode($arr);
    }
}
