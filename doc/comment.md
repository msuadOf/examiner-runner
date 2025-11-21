# comment(锐评)
个人主观看法...带有在看代码时候的怨气，难免会有偏颇，如有冒犯，还请联系删除
## 前言
代码就一坨
论文《examiner》和《examiner-pro》中都只说了一作的作者仓库[https://github.com/valour01/examiner/](https://github.com/valour01/examiner/)
但实际上是
《examiner》-> [https://github.com/valour01/examiner/](https://github.com/valour01/examiner/)
《examiner-pro》 -> [https://github.com/ZXXYy/ExaminerPro](https://github.com/ZXXYy/ExaminerPro)
其中，《examiner》应该是一作原作者写的代码，《examiner-pro》的代码应该是二作/共一的浙大的phd写的
虽然examiner-pro的胶水python写的也挺屎的，但相比于examiner的代码，简直是一股清流
## examiner
examiner/test-generator从[mra_tools](https://github.com/alastairreid/mra_tools)/bin改出来的，添加了一些符号执行来生成testcase的逻辑。
但是，tmd你连文件名都不改？？一个文件2k行代码也就算了，不写start up脚本或者文档也就算了，你tmd改完人家的代码，加了不符合文件名的逻辑还啥也不说；目录分类也是一坨，diff-engine目录下放着test-case
## args
`--altslicesyntax`: 如果启用了替代切片语法模式（alt_slice_syntax 为 True），则将提取出的 ASL 伪代码中所有使用 <...> 表示的位片选操作符，通过 patchSlices 函数转换为使用 [...] 表示。