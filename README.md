# FIRST_WATCHFACE

Garmin Connect IQ Watch Face 練習專案
本專案用於理解 **Garmin 錶面架構、資源系統（XML / XSD）、以及 View 與 Layout 的資料流關係**，而非僅套用官方範例。

---

## 一、專案目的

* 熟悉 Garmin Connect IQ Watch Face 的基本結構
* 理解 `layout.xml`（靜態 UI）與 `View.mc`（動態邏輯）的責任分工
* 建立可擴充的錶面設計與資料更新基礎
* 釐清 XML Schema（XSD）在專案中的實際角色

---

## 二、專案整體架構概念

Garmin Watch Face 採用 **靜態 UI 與動態邏輯分離** 的設計方式，主要由三個核心檔案組成：

| 檔案           | 角色   | 說明          |
| ------------ | ---- | ----------- |
| `App.mc`     | 應用入口 | 決定啟動哪個 View |
| `View.mc`    | 動態邏輯 | 取得系統資料並更新畫面 |
| `layout.xml` | 靜態版型 | 定義 UI 元件與位置 |

此設計可確保：

* 低功耗（由系統控制更新節奏）
* UI 與邏輯分離
* 跨裝置一致性

---

## 三、layout.xml 說明

### 1. layout.xml 的用途

`layout.xml` 僅負責「畫面結構」，包含：

* 有哪些 UI 元件（label / bitmap / drawable）
* 元件的位置（x / y）
* 外觀設定（font / color）

**不包含任何邏輯或資料運算。**

---

### 2. `<layout>` 標籤中的 XML Schema 宣告

```xml
<layout
  xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
  xsi:noNamespaceSchemaLocation="https://developer.garmin.com/downloads/connect-iq/resources.xsd">
```

這些網址的用途為：

* 宣告 XML Schema（XSD）
* 供 **IDE 與編譯器在編譯前驗證 XML 語法**
* 確保使用的標籤與屬性符合 Garmin 規範

重要說明：

* ❌ 不會在錶面執行時使用
* ❌ 不會實際連線下載
* ✅ 僅在「撰寫 / 編譯階段」發揮作用

可將 XSD 視為 **XML 版的型別定義（Type Definition）**。

---

## 四、resources.xsd 的角色

`resources.xsd` 是 Garmin Connect IQ 的 **資源語法規格書**，定義了：

* 哪些 XML 標籤是合法的（layout / label / bitmap…）
* 每個標籤可使用哪些屬性
* 各屬性允許的值範圍（center / left / right…）

實務使用原則：

* ❌ 不需完整閱讀
* ❌ 不是教學文件
* ✅ 當不確定 XML 能否這樣寫時，用來查規格

---

## 五、FIRST_WATCHFACEView.mc 說明

### 1. View.mc 的角色

`FIRST_WATCHFACEView.mc` 負責：

* 向系統取得即時資料（時間等）
* 格式化資料
* 將資料更新至 layout.xml 定義的 UI 元件

一句話總結：

> **View.mc = 將系統資料轉成 UI 顯示內容**

---

### 2. onLayout(dc)

```monkeyc
function onLayout(dc as Dc) as Void {
    setLayout(Rez.Layouts.WatchFace(dc));
}
```

用途：

* 掛載 `layout.xml` 中 `id="WatchFace"` 的版型
* 若未呼叫 `setLayout`，畫面將不會顯示

---

### 3. onUpdate(dc) 的資料更新流程

```monkeyc
function onUpdate(dc as Dc) as Void {
    var clockTime = System.getClockTime();
    var timeString = Lang.format(
        "$1$:$2$",
        [clockTime.hour, clockTime.min.format("%02d")]
    );

    var view = View.findDrawableById("TimeLabel") as Text;
    view.setText(timeString);

    View.onUpdate(dc);
}
```

流程說明：

1. 取得系統時間
2. 格式化顯示字串
3. 透過 `id` 找到 layout 中對應的 label
4. 更新文字內容
5. 呼叫父類 `onUpdate` 觸發重繪

---

## 六、layout 與 View 的資料流關係

```
System（時間）
   ↓
View.mc（onUpdate）
   ↓
findDrawableById("TimeLabel")
   ↓
setText(...)
   ↓
layout.xml 的 <label id="TimeLabel">
```

關鍵原則：

* layout 與 View **僅透過 id 連結**
* layout 管「位置與外觀」
* View 管「內容與更新時機」

---

## 七、為什麼 Garmin 不允許在 XML 寫邏輯？

原因為 **低功耗與系統控管**：

* Watch Face 更新頻率由系統控制
* 邏輯集中於 View，可在 sleep 狀態停止運作
* XML 僅作為靜態資源描述

---

## 八、新手常見誤解整理

| 誤解                  | 正解             |
| ------------------- | -------------- |
| XML 裡的網址會連線         | ❌ 僅為 Schema 識別 |
| layout.xml 可以寫邏輯    | ❌ 只能定義 UI      |
| View.onUpdate 可以刪   | ❌ 刪除後畫面不會更新    |
| resources.xsd 要全部看懂 | ❌ 僅需查用到的部分     |

---

## 九、目前專案狀態

目前專案已完成：

* 基本 Watch Face 架構
* 靜態 layout 與動態 View 串接
* 即時時間顯示
* 清楚的 UI / 邏輯分層設計

---

## 十、後續可擴充方向

* 日期顯示（DateLabel）
* 12 / 24 小時制切換
* 電量顯示
* 多版型 / 主題設計
* Sleep / Wake 低功耗最佳化

---
