# Python数据处理A — 课程作业

**学号**：20244081112　**姓名**：杨俊堃　**课程**：Python数据处理A

本仓库收录 Python数据处理A 课程的作业 Notebook 与实验报告。

## 内容

| 文件 | 说明 |
|---|---|
| `20244081112_杨俊堃_hw01.ipynb` | 作业1：Data Types, Functions and Conditionals |
| `20244081112_杨俊堃_hw02.ipynb` | 作业2：列表，字典和类 |
| `20244081112_杨俊堃_hw03.ipynb` | 作业3：NumPy、Matplotlib 与 pandas |
| `20244081112_杨俊堃_hw04.ipynb` | 作业4：正则表达式与结构化网页数据 |
| `20244081112_杨俊堃_hw05.ipynb` | 作业5：UNIX/Linux 命令与文件处理 |
| `20244081112_杨俊堃_hw06.ipynb` | 作业6：SQL 数据库 |
| `20244081112_杨俊堃_exp01.ipynb` | 实验报告01：Python数据处理A |
| `20244081112_杨俊堃_exp02.ipynb` | 实验报告02：NumPy、SciPy、Matplotlib 与 pandas 数据处理 |
| `20244081112_杨俊堃_exp03.ipynb` | 实验报告03：正则表达式与网络结构化数据 |
| `20244081112_杨俊堃_exp05.ipynb` | 实验报告05：Docker 中的 PostgreSQL 联调记录（现场检查，不提交） |
| `20244081112_杨俊堃_exp07.ipynb` | 实验报告07：PyTorch CUDA 与 TensorBoard 现场检查（现场检查，不提交） |
| `20244081112_杨俊堃_exp08.ipynb` | 实验报告08：PySpark 集群节点检查（现场检查，不提交） |
| `iris.csv` | 作业3 的输入数据（UCI Iris，150 行，第 35、38 行含题面所述错误值） |
| `iris_corrected.csv` | 作业3 输出的更正与扩展数据，由 Notebook 生成 |
| `Chinook_Sqlite.sqlite` | 作业6 使用的 Chinook SQLite 示例数据库（11 张表） |
| `big10.db` | 作业6 热身题生成的 SQLite 数据库，由 Notebook 自动重建 |
| `hw05_data/` | 作业5 在 WSL Ubuntu 中生成的文本、分割文件与 Shell 脚本产物 |
| `student_utils.py` | 实验4 第7题要求的工具模块，由 Notebook 自动生成 |
| `exp01_data/` | 实验4 的文件读写产物，由 Notebook 自动生成 |

## 作业1 要点

- **热身函数**：`say_hi` / `goat_pad` / `print_n`
- **欧几里得算法**：`gcd`，并分析参数为负数时的符号行为，给出 `gcd_safe` 修正版
- **自然常数 e 的近似**：`euler_limit`（伯努利极限式）、`euler_infinite_sum`（级数前 n 项）、`euler_approx`（精度 ϵ 控制）、`print_euler_sum_table`
- **整数性质**：`is_power_of_2`、`is_power(b, n)`，仅使用 `//` 与 `%`，不使用 `math.sqrt`

## 作业2 要点

- **字符串**：`is_palindrome`（忽略空格与大小写）、`is_abecedarian`（忽略空格后单调不减）、`remove_vowels`（仅 a/e/i/o/u）
- **列表**：`list_reverse` 检查类型并返回新列表；`is_sorted` 用迭代器**只遍历一次**，复杂度 O(n)
- **元组向量**：`vec_scalar_mult`、`vec_inner_product`（返回 `float`）、`check_valid_mx`、`mx_vec_mult`。类型错误抛 `TypeError`，长度/维度不一致抛 `ValueError`
- **`Vector` 类**：`dim` 与 `elements` 为实例属性；比较运算符按元组字典序，维度不同抛异常；`dot()` 求内积；支持 `2*v`、`v*2` 与逐元素 `v*w`

## 作业3 要点

| 部分 | 内容与结论 |
|---|---|
| 半圆定律 | `wigner_density` 用 `numpy.sqrt` 实现半圆密度；`generate_wigner` 生成方差 $1/n$ 的对称 Wigner 矩阵，非整数抛 `TypeError`、非正数抛 `ValueError`；`get_spectrum` 用 `eigvalsh` 取升序特征值；$n=100,200,500,1000$ 的标准化直方图显示 $n\approx200$ 起拟合较好，KS 统计量 $D$ 从 0.0220 降到 0.0030 |
| 生命游戏 | `is_valid_board` 校验二维 0/1 数组；`gol_step` 用 8 次 `np.roll` 计数邻居并实现环绕边界；`draw_gol_board` 以黑/白方格显示。横闪灯周期为 2，2×2 方块稳定，滑翔机每 4 步平移一格 |
| pandas | 读入 150×5 的 `iris.csv`；用 `.loc` 更正索引 34、37 两行；新增 `Petal.Ratio`、`Sepal.Ratio`；保存 `iris_corrected.csv`；按 `Species` 一次聚合五个统计量（setosa 花瓣长宽比均值约 6.91，萼片比约 1.47） |

所有随机过程固定种子 `2024`；图表直接在 Notebook 中显示。`iris.csv` 为 UCI Iris 原始数据（`iris.data` 版本），第 35、38 行的错误值与题面完全对应，`bezdekIris.data` 的更正结果也与题面一致。

## 作业4 要点

| 部分 | 内容与结论 |
|---|---|
| 正则 1–4 | 仅 ASCII 字母数字检查、`ab*`、`ab+`、`a.*b`（`re.DOTALL`）整串匹配 |
| 正则 5–7 | IP 前导零删除（全零段保留一个 0）、单次替换交换空格/下划线、`yyyy-mm-dd` → `dd-mm-yyyy` |
| 正则 8–12 | 找出 a/e 开头单词、`Road` → `Rd`、长度 ≥ 4 的单词、删除非字母数字、循环删除嵌套括号及内部内容 |
| 网页检索 | `requests` + `BeautifulSoup(..., "html.parser")`；`retrieve_climate_table` 与 `list_climate_table_row_names` |
| 实测页面 | 2026-12-15 访问 USClimateData（Madison、Boston）与 Weather2Travel（Madison、Harbin）；维基百科连接超时，按题面要求改用可访问页面并说明了异常 |
| 异常测试 | 无气候表格返回 `None`；404 抛 `HTTPError`；无效域名抛 `RequestException`；非字符串抛 `TypeError` |

## 作业5 要点

本作业使用 Python `subprocess` 在 **WSL2 Ubuntu 24.04（Linux）** 中运行 Shell 命令与脚本，产物位于 `hw05_data/`：

| 部分 | 内容与结果 |
|---|---|
| 文件分割与统计 | `wget` 获取 Moby Dick 文本（22655 行）；`split mobydick.txt` 默认生成 23 个 `xaa`…`xaw` 文件，每个 1000 行、最后一个 655 行；`wc -l` 验证小文件行数合计等于原文件；`split mobydick.txt part-` 生成并列出 23 个 `part-*` 文件 |
| 自动化文本处理 | `grep Mountains` 提取 6 行到 `mobydick.Lines-with-Mountains.txt`；`echo` + `cat` 显示；`sed 's/Mountains/Hills/g'` 替换保存为 `mobydick.Lines-with-Hills.txt` 并显示 |
| 文件行处理 | `file_row_processing.sh` 使用 `set -euo pipefail` 与 `input_text`/`rows_file`/`output_file` 变量；从 `rows.txt` 的 6 个行号提取对应行，输出到终端和 `post_processing_file.txt`，统计 `Processed lines: 6` |

## 作业6 要点

| 题目 | 内容与结果 |
|---|---|
| 热身 1 | 用 `sqlite3` 创建 `big10.db` 及表 `t_big10west`（`ID`、`University`、`City`、`State`、`Founded` 五列，7 行） |
| 热身 2 | `big10_correction` 保存 `UPDATE` 语句，把 ID 707 威斯康星大学的 `Founded` 由 1849 更正为 1848 |
| 1 | `n_tables = 11`（查询 `sqlite_master`，排除 `sqlite_*` 内部表） |
| 2 | `table_names` 为按名称排序的 11 个字符串表名列表 |
| 3 | `list_album_ids_by_letter`：按 `Album.Title` 首字符匹配，忽略大小写，`a`/`A` 均返回 32 个 `AlbumId`；非法类型抛 `TypeError`，长度不为 1 抛 `ValueError` |
| 4 | `list_song_ids_by_album_letter`：连接 `Track` 与 `Album`，按所属专辑标题首字符匹配，`a`/`A` 均返回 369 个 `TrackId` |
| 5 | `total_cost_by_album_letter`：累加匹配歌曲的 `Track.UnitPrice`，`a`/`A` 均为 `366.31` |

所有函数都附带正常输入、大小写等价、通配符字符和非法输入的测试用例。

## 实验报告01 要点

覆盖五个实验：基本运算与字符串、函数与控制流、列表字典元组与统计、文件读写与异常处理、类与对象复制。

实验4 的数据文件中含三条故意设置的坏数据，程序会逐行捕获异常并跳过，最终统计结果：
**有效记录 6 条、无效记录 3 条，平均分 76.67，及格率 83.33%**。

## 实验报告02 要点

| 实验 | 内容与结论 |
|---|---|
| 1 | ndarray 的 `dtype`/`shape`/`ndim`；`reshape` 要求元素总数不变；布尔索引 `\|` 与 `&` 必须加括号，否则会触发数组真值歧义 |
| 2 | 1000 个 $N(70, 10)$ 成绩并用 `np.clip` 限制到 [0, 100]；不放回抽样与按大小加权抽样；`permutation` 返回副本、`shuffle` 原地修改；缺失 3 个值后 `mean` 变 `nan`，须用 `nanmean` |
| 3 | 线性方程组解为 $(2, 3)$；$x^2-2=0$ 的正负根由初值决定；$f(x)=x+\frac{2}{x+2}$ 的极小点为 $-2+\sqrt{2}\approx-0.5858$；两组样本 t 检验 $p\approx5.7\times10^{-12}$，拒绝原假设 |
| 4 | 以 `Name` 为行索引并计算 `Total`/`Average`；`loc`/`iloc`；`mean(axis=0/1)`；`apply`/`agg`/`rank`；`groupby` + `transform('mean')`；`filter` 保留 A、B 两组；协方差与皮尔森相关系数；用 `io.StringIO` 做内存中的 CSV 往返 |

实验2 的图表用 Matplotlib 直接在 Notebook 内显示，**未保存任何文件**；所有随机过程固定种子 `2024`，结果可复现。

## 实验报告03 要点

| 实验 | 内容与结论 |
|---|---|
| 1 | `\d+`、`\s+`、`\bcat\b` 的基础匹配；选择分支区分大小写；交替分支**最左优先**，把短分支写在前面会在 `aaaa` 上得到四个 `a`，把 `aaa` 写在前面则得到 `['aaa', 'a']`；`*`、`+`、`?`、`{2}`、`{1,2}` 五个量词的匹配差异 |
| 2 | 捕获组提取邮箱用户名与域名；`\b(\w+)\s+\1\b` 用后向引用找出 `cat cat`、`bird bird`；`re.sub()` 把三种日期分隔符统一转成“月-日-年”；把两种电话格式统一为 `(123) 456-7890` |
| 3 | 用 `BeautifulSoup(html_doc, "html.parser")` 构建解析树；`find_all()` 取得两个 `class="course"` 段落和两个链接；`get_text()` 对比整页、单段落、单链接的文本差异 |

本实验只解析题面内嵌的 HTML 字符串，不访问网络；所有匹配结果与解析结果均在 Notebook 中输出。

## 实验报告05 要点

实验 05 为**现场检查型**实验，题面要求两到三人一组连接小伙伴电脑 Docker 容器中的 PostgreSQL，并明确**不提交 ipynb**。本仓库中的 `exp05` Notebook 仅作本机联调记录：

| 项目 | 内容 |
|---|---|
| 服务器端 | WSL2 Ubuntu 中的 Docker Engine 运行 `postgres:16`，容器名 `exp05-postgres`，端口映射 `5432:5432` |
| 数据库参数 | 数据库 `testdb`、用户 `admin`、密码 `123456` |
| 客户端 | `psycopg2` 连接后展示 `SELECT version()`、创建 `students` 表、插入 `("Tom", 95.5)` 并查询全表 |
| 输出 | `PostgreSQL 16.16 ...` 版本信息与 `(1, 'Tom', 95.5)` 记录 |
| 现场检查 | 把 `HOST` 改为小伙伴电脑的可达 IP（如 `100.64.157.109`）后重新运行 |

容器带 `--restart unless-stopped`，WSL 重启后会自动拉起。启动命令：

```bash
docker run -d --name exp05-postgres --restart unless-stopped \
  -e POSTGRES_DB=testdb -e POSTGRES_USER=admin -e POSTGRES_PASSWORD=123456 \
  -p 5432:5432 postgres:16
```

> 本机联调通过 `127.0.0.1:5432` 完成；若要让小伙伴从 Tailscale 连接本机的这个容器，还需要在 Windows 防火墙中放行 TCP 5432。

## 实验报告07 要点

实验 07 为**现场检查型**实验，题面要求在配有 NVIDIA 显卡的电脑上现场运行唯一的 Python 代码框，由老师核对显卡名称、每轮输出和 TensorBoard 曲线，并明确**不提交 ipynb 文件**。本仓库中的 `exp07` Notebook 只收录题面代码框，未纳入版本提交：

| 项目 | 内容 |
|---|---|
| 运行环境 | 需要支持 CUDA 的 `torch`、`torchvision` 和 `tensorboard`；首次运行自动下载 FashionMNIST 到 `data/` |
| 设备检查 | `assert torch.cuda.is_available()` 在不支持 CUDA 的环境中直接报错；通过后打印显卡名称与 `torch.version.cuda` |
| 数据集 | FashionMNIST：训练集 60000 张、测试集 10000 张，28×28 灰度图，经 `transforms.ToTensor()` 读入；`DataLoader` 批大小 256（打乱）/ 512 |
| 模型与训练 | `Flatten → Linear(784, 128) → ReLU → Linear(128, 10)` 移至 `cuda`；`CrossEntropyLoss` + `Adam(lr=0.001)`，训练 5 个 epoch，每轮结束后在测试集上计算准确率 |
| TensorBoard | `SummaryWriter("runs/exp07_<时间戳>")` 记录 `Loss/train` 与 `Accuracy/test` 两个标量，每轮 `flush()`，结束后 `close()`；查看命令 `tensorboard --logdir=runs`（默认 <http://localhost:6006>） |
| 本机限制 | 本机为 HP ProBook 440 G11（Intel Core Ultra 5 125H + Intel Arc 集成显卡），**没有 NVIDIA 显卡**，`torch.cuda.is_available()` 为 `False`，无法在本机完成 CUDA 现场检查 |
| 本机 CPU 验证 | 仅为验证代码逻辑，把设备选择改为 CPU 后完整跑通 5 个 epoch（Python 3.9、torch 2.3.0+cpu、torchvision 0.18.0+cpu）：train loss 0.6741 → 0.3629，test accuracy 82.54% → 86.20%；用 TensorBoard `EventAccumulator` 回读事件文件，确认 `Loss/train`、`Accuracy/test` 各有 5 个 step 已写入 |
| 现场核对 | 在配有 NVIDIA 显卡的机器上打开 Notebook 运行该代码框，确认打印显卡名称与 CUDA 版本、5 轮 loss/accuracy 输出，再用 TensorBoard 查看两条曲线 |

## 实验报告08 要点

实验 08 为**现场检查型**实验，题面要求在现场的 Spark Standalone 开发容器（Dev Container）中运行唯一的 Python 代码框，并明确**不提交 ipynb 文件**。本仓库中的 `exp08` Notebook 仅作本机验证记录，未纳入版本提交：

| 项目 | 内容 |
|---|---|
| 集群拓扑 | 1 个 Master（`spark-master:7077`，Web UI `8080`）+ 2 个 Worker（`spark-worker-1`、`spark-worker-2`） |
| 连接地址 | `SparkSession.builder.master("spark://spark-master:7077").appName("CheckWorkerCount")` |
| 等待注册 | `wait_for_executors(expected=2, timeout=60, interval=2)` 轮询 Driver UI 的 `/api/v1/applications/<app_id>/executors`，直到非 Driver 的 Executor 数达到 2 |
| 信息展示 | `get_cluster_info` 打印 Executor 数量、记录总数，以及每个 Executor 的 ID、Host、Active、内存、核数和 Driver 的 Host、核数 |
| 断言 | 恰好 2 个 Executor、1 个 Driver，随后 `spark.stop()` |
| 本机验证 | WSL2 Ubuntu 24.04 + OpenJDK 17 + PySpark 4.3.0；输出 `Executor/Driver 记录总数: 3`，两个 Executor 分别位于 `spark-worker-1`、`spark-worker-2`，均为 `Active: True`、2 核；Master Web UI 的 Worker 列表显示两个 Worker 均存活 |
| 现场核对 | 在开发容器内重启内核并运行代码框，确认输出两个 Executor 与一个 Driver；如需核对 Worker，转发 8080 端口后打开 <http://localhost:8080/> |

## 运行环境

独立 conda 虚拟环境（Python 3.9），未使用 base 环境。

```bash
conda create -n exp01 python=3.9 ipykernel notebook jupyterlab numpy pandas scipy matplotlib beautifulsoup4
conda activate exp01
jupyter lab
```

打开的 Notebook 使用的内核为 `Python 3 (exp01)`。执行前请重启内核并运行全部代码，
`exp01_data/`、`student_utils.py` 与 `iris_corrected.csv` 会自动重新生成。

## 备注

课程讲义文件未包含在本仓库中。
