#---------------------------------
# V0
#---------------------------------


# MacBook 防止自動睡眠（Keep Awake）指令速查表

適用於長時間執行開發任務，例如 Claude Code、Codex、Background Agents、大型下載或長時間腳本。

## 1. 啟動：防止 Mac 自動睡眠

```
# 防止 Mac 因閒置進入睡眠（推薦）
caffeinate -i

# 防止螢幕自動關閉
caffeinate -d

# 同時防止 Mac 睡眠與螢幕關閉
caffeinate -di
```

## 2. 啟動：設定保持喚醒時間

```
# 保持喚醒 1 小時
caffeinate -i -t 3600

# 保持喚醒 2 小時
caffeinate -i -t 7200

# 保持喚醒 4 小時
caffeinate -i -t 14400

# 保持喚醒 8 小時
caffeinate -i -t 28800
```

## 3. 停止：關閉 Caffeinate

```
# 方法一：在執行 caffeinate 的 Terminal 按下
Ctrl + C

# 方法二：從另一個 Terminal 停止所有 caffeinate 程序
pkill caffeinate
```

## 4. 檢查：目前執行狀態

```
# 查看目前執行中的 caffeinate 程序
pgrep -fl caffeinate

# 查看詳細程序資訊
ps aux | grep '[c]affeinate'
```

## 5. 常用指令速查表

| 操作             | 指令                       |
| -------------- | ------------------------ |
| 防止 Mac 自動睡眠    | `caffeinate -i`          |
| 防止螢幕自動關閉       | `caffeinate -d`          |
| 同時防止 Mac 和螢幕睡眠 | `caffeinate -di`         |
| 保持喚醒 2 小時      | `caffeinate -i -t 7200`  |
| 保持喚醒 8 小時      | `caffeinate -i -t 28800` |
| 檢查執行狀態         | `pgrep -fl caffeinate`   |
| 停止目前程序         | `Ctrl + C`               |
| 停止所有程序         | `pkill caffeinate`       |

## 6. 推薦日常使用流程

### Step 1. 啟動

```
caffeinate -i
```

讓 Mac 在背景持續執行任務，不因閒置而進入睡眠。

### Step 2. 確認狀態

開啟另一個 Terminal：

```
pgrep -fl caffeinate
```

### Step 3. 停止

```
pkill caffeinate
```

或回到原本的 Terminal 按 `Ctrl + C`。

## 7. 注意事項

- `caffeinate -i` 允許螢幕正常關閉，但防止系統因閒置而睡眠。
- 適合長時間執行 Claude Code、Codex、AI Agent 等背景任務。
- 不需要安裝任何第三方軟體。
- 長時間使用會增加耗電量及可能的發熱。
- 不建議長時間讓 MacBook 在電池供電下保持喚醒。
- 合上 MacBook 上蓋後，`caffeinate -i` 不保證系統持續運作。

## 8. 推薦設定

**日常開發最推薦：**

```
caffeinate -i
```

**如果只是需要執行固定時間的任務：**

```
# 例如：執行 4 小時
caffeinate -i -t 14400
```

不需要時記得停止，避免不必要的電力消耗。

補充結合任務執行的指令範例新增前景與背景執行方式整理成一頁快速操作版








#-------------------------------------------------





#---------------------------------
# V1
#---------------------------------


### 一、 讓 MacBook 不休眠的方法

#### 1. 使用內建指令 `caffeinate`（最推薦、免裝軟體）

macOS 內建的終端機指令，關掉視窗就會恢復原狀，不會動到系統預設值。

* **一直不休眠（直到你按 `Ctrl + C` 或關閉視窗）：**
```bash
caffeinate -d

```


*(參數 `-d` 代表防止螢幕休眠，`-i` 防止系統閒置休眠，`-s` 在插電時防止系統休眠)*
* **指定時間不休眠（例如 1 小時 = 3600 秒）：**
```bash
caffeinate -t 3600

```


* **跟著某個指令跑（跑完自動恢復正常休眠）：**
```bash
caffeinate -i python your_script.py

```



#### 2. 使用系統設定（長期固定需求）

* 前往 **系統設定 (System Settings)** > **電池 (Battery)** > **選項 (Options)**。
* 開啟「**當顯示器關閉時，防止使用電源轉接器時自動進入睡眠**」。
* 另外在 **鎖定畫面 (Lock Screen)** 中，將「使用電源轉接器時，在非使用狀態下關閉顯示器」改為「永不」（或你希望的時間）。

#### 3. 第三方工具（選單列一鍵開關）

如果你常需要切換，可以裝免費的 **Amphetamine**（App Store 下載）或 **KeepingYouAwake**（開源、介面就是把 `caffeinate` 包裝成咖啡杯圖示），點一下選單列就能切換，還能設定「特定 App 開啟時才不休眠」或「電量低於多少自動取消」。

#### 4. 闔蓋（Clamshell 模式）仍不休眠

* **正常方式：** 插上電源 + 外接螢幕 + 外接鍵盤/滑鼠，闔上蓋子系統就會繼續運作。
* **進階方式（強制闔蓋不休眠）：** 不建議日常使用，但可用 `sudo pmset -a disablesleep 1` 開啟，用完**務必**改回 `sudo pmset -a disablesleep 0`。


#---------------------------------
# V2
#---------------------------------



1. 最推薦：使用 Terminal 的 caffeinate
macOS 內建 caffeinate，不需要安裝任何軟體。

方法 A：暫時防止 Mac 睡眠

打開 Terminal，執行：
caffeinate -d


效果：
- 防止螢幕自動進入睡眠。
- 防止系統進入 Idle Sleep。
- 持續生效，直到你手動停止。
停止方式：按 Control + C。

方法 B：只防止系統睡眠（推薦）
caffeinate -i


效果：
- Mac 不會因為閒置而進入睡眠。
- 螢幕仍然可以正常關閉。
- 比 caffeinate -d 更省電。
方法 C：設定固定時間

例如，保持 Mac 不睡眠 8 小時：
caffeinate -i -t 28800


28800 秒 = 8 小時
2. 使用 macOS 系統設定
arloor.com


前往：
1. 打開 System Settings（系統設定）
2. 選擇 Battery（電池）
3. 找到 Options（選項）
4. 開啟類似以下的設定：
Prevent automatic sleeping on power adapter when the display is off

不同 macOS 版本的選項名稱可能略有不同。

這個方式適合長期使用電源供應器時，避免 Mac 自動睡眠。
3. 三種方法比較
方法	螢幕會關閉嗎？	Mac 會睡眠嗎？
caffeinate -i	可以	不會因閒置睡眠
caffeinate -d	不會自動關閉	不會
系統設定	可以	依設定而定
4. 有什麼副作用？
有，主要有以下幾點：
影響	說明
耗電增加	不睡眠會持續消耗電力
溫度提高	背景程式持續執行，可能增加發熱
電池壽命	長期高溫、頻繁充放電可能加速電池老化
隱私風險	Mac 持續運作，背景服務仍可能存取資料
系統更新	部分更新或維護流程可能受到影響
特別注意：
- caffeinate -i 不代表 CPU 永遠滿載，只是避免 Idle Sleep。
- 不建議長期讓 MacBook 關閉睡眠、又一直使用電池供電。
- 如果接上外接螢幕、下載大型檔案或執行 AI Agent，保持不睡眠通常很有用。
5. 我的建議
如果你的目的是讓 MacBook 長時間執行 Claude Code、Codex、Background Agent 或其他開發任務，我會建議：
# Keep Mac awake, but allow display to turn off
caffeinate -i


這樣可以兼顧：
- Background tasks 持續執行。
- 螢幕可以關閉，減少耗電。
- 不需要安裝第三方工具。
另外，如果你想讓 MacBook 合上螢幕（Close Lid）後也繼續執行任務，caffeinate 本身並不能保證做到這件事，那是另一種情境，通常需要外接電源與螢幕等條件。

 
