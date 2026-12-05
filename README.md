# 壹楷書體 YA-Kaishotai

一款開源中文字體，基於 FONTWORKS 出品字體 Klee One 衍生。

## 項目簡介

Fontworks將Klee One字體開源後，網絡上逐漸有不同的字體愛好者基於它製作了多種按各地標準手寫字形製作的字體。
它們的設計各有側重點。其中，我特別喜歡「舊字形」，[霞鶩文楷TC](https://github.com/lxgw/LxgwWenKaiTC) 和 [Y式筆書體](https://github.com/Steve-Yuu/YshiPen-Shuti) 都很美，但還是有點（我主觀地覺得）不足之處，例如：

- 霞鶩文楷TC：
  - 將 Unicode 中事實分離但可被認同的異碼字進行了字圖合併（如「真」歸併到「眞」、「為」歸併到「爲」、「緒」歸併到「緖」等），導致無法區分。
  - 草花頭作兩十連接之形
- Y式筆書體：
  - 同樣對異碼字進行了字圖合併
  - 有些字形「舊」得過了頭，例如：
    - 把「於」字左下的兩頓點跟隨「冬」字那樣改成「冫」。實際上，兩個部件的來源並不相同。
    - 把「並」字下部改成像「虛」字的下部。實際上，兩個部件的來源並不相同。
    - 把「𤇾」（如「榮」字）的簡體寫法的上部改成兩十的草花頭，令它與真正的草花頭不能區分。
  - 有些字形對香港人而言（其實只得我如似覺得？）不太目安，例如「黃」字中間從「田」不從「由」。

是以我嘗試以「述而不作」的方式，以Y式筆書體為基礎，再從另外六款字體取出合用的字形來代替，再以霞鶩文楷補全缺字。

另一款（**Y**et-**A**nother）**楷書**字**體**，就此產生。

"**YA**"在**港式**日文中可解作「一」。（不要質疑，香港有一間著名的連鎖日式百貨公司的名稱裏也有這個 YA/一 的。）
 
壹即是一，一即是壹，壹不異一，一不異壹。

「壹」亦是對本字體及其各上游字體的終極源頭 Klee **One** 的致敬。

講到尾，這個東西不就是無關緊要、浪費時間、唔知整來做乜的「一kaai2」無謂嘢嗎？

## 字體預覽

TODO

## 授權信息

本字體是基於 SIL Open Font License 1.1 改造的 FONTWORKS 開發併發布的 [Klee](https://github.com/fontworks-fonts/Klee) 開源項目。Klee 是 FONTWORKS 的商標。

### 許可

- 這款字體無論是個人還是企業都可以自由商用，無需付費，也無需知會或者標明原作者。
- 這款字體可以自由傳播、分享，或者將字體安裝於系統、軟件或APP中也是允許的，可以與任何軟件捆綁再分發以及／或一併銷售。
- 這款字體可以自由修改、改造，製作衍生字體。修改或改造後的字體也必須同樣以 [SIL OFL](https://openfontlicense.org) 公開。

### 限制

- 在製作衍生字體時，字體名稱不可使用原有字體的「保留名稱」。本字體保留名稱「壹楷書體」「壹楷书体」「YA-Kaishotai」，基於本字體二次衍生的字體，名稱不可出現「壹楷書體」「壹楷书体」或「YA-Kaishotai」字樣；而在沒有對字體源代碼進行修改的情況下，重新編譯出來的字體，可以繼續使用本字體的保留名稱「壹楷書體」「壹楷书体」「YA-Kaishotai」。
- 根據 [SIL Open Font License 1.1](https://openfontlicense.org)「許可與條件」中第 1 條的規定， **禁止單獨出售字體文件(OTF/TTF文件)的行為。**
- 該字體不可在 [SIL Open Font License 1.1](https://openfontlicense.org) 以外的授權許可下發行。

## 鳴謝
- [FONTWORKS 株式會社](http://fontworks.co.jp)：提供原版開源字體 Klee；[開發者 GitHub 主頁](https://github.com/fontworks-fonts/)
- [Steve-Yuu](https://github.com/Steve-Yuu)：提供被用作本字體之基礎的 [Y式筆書體](https://github.com/Steve-Yuu/YshiPen-Shuti)
- [lxgw](https://github.com/lxgw)：提供基於 Klee 補全大量漢字的 [霞鶩文楷TC](https://github.com/lxgw/LxgwWenKaiTC)、[霞鶩文楷KR](https://github.com/lxgw/LxgwWenKaiTC)、[霞鶩文楷](https://github.com/lxgw/LxgwWenKai)
- [BridgeRiver](https://github.com/BridgeRiver)：提供部份日式字形的 [大橋和楷書體](https://github.com/BridgeRiver/BRWakaishotai)
- [GuiWonder](https://github.com/GuiWonder)：提供部份傳統字形的 [月星楷](https://github.com/GuiWonder/MoonStarsKai)
- [ItMarki](https://github.com/ItMarki)：提供部份字形的[芫茜雅楷](https://github.com/ItMarki/jyunsaikaai)
- [unifan](https://github.com/821869798)：提供字體裁剪工具 [FontSubset](https://github.com/821869798/fontsubset)
- [nowar-fonts](https://github.com/nowar-fonts/Warcraft-Font-Merger)：提供魔獸世界字體合併/補全工具 [Warcraft-Font-Merger](https://github.com/nowar-fonts/Warcraft-Font-Merger)
- [漢典](https://zdic.net)：提供 [漢字部件索引工具](https://zdic.net/zd/hanseeker)