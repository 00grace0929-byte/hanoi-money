# 河內六人旅遊記帳｜GitHub Pages + Supabase

網站： https://00grace0929-byte.github.io/hanoi-money/

## 已整合功能
- 保留原版 Excel 行前已結清費用明細（唯讀），不列入 NT$39,000 旅途中共同基金扣款。
- NT$39,000 共同基金，輸入現場實際換得 VND，自動計算匯率、支出、剩餘金額與使用率。
- 六人姓名設定、指定分攤成員、每人分帳統計。
- 新增／刪除旅途中消費、CSV 匯出、JSON 備份與匯入。
- 收據可直接使用手機相機拍攝，或從相簿選取；也可以不拍照、手動輸入。
- 可選擇使用瀏覽器端 Tesseract.js 英文 OCR 擷取收據文字並猜測金額；辨識後需人工核對再儲存。
- 收據照片上傳 Supabase 私有 Storage bucket；帳目資料存放於 Supabase Postgres JSONB。
- Supabase Realtime 即時更新，六位旅伴共用同一帳號登入。

## 一、Supabase 設定
1. 建立 Supabase 專案。
2. 開啟 SQL Editor，將本儲存庫的 `supabase.sql` 全文貼上執行。
3. 到 Project Settings > API，取得 Project URL 與公開 anon / publishable key。
   - 網站只使用公開 anon / publishable key。
   - 絕不可把 service_role / secret key 放入網站或 GitHub。
4. 到 Authentication > Users，建立一組專供六位旅伴共用的 Email / Password。
5. 建議關閉不需要的公開註冊，只讓旅伴使用這組共用帳號。
6. 六位旅伴在網站「基金設定」填入 URL、公開 key、共用 Email 和密碼，按「登入並同步」。

## 二、GitHub Pages 設定
1. 確認 `index.html`、`supabase.sql`、`README.md` 位於 repository 根目錄。
2. GitHub repository > Settings > Pages。
3. Build and deployment 選擇 Deploy from a branch。
4. Branch 選 main，資料夾選 /(root)，按 Save。
5. 等待 GitHub Pages 部署完成，開啟上方網站網址。

## 拍照與辨識說明
- 在 iPhone 開啟網站，新增開銷時點選收據照片欄位，可開啟相機拍攝或從相簿挑選。
- 按「辨識收據文字」可執行瀏覽器端 OCR。此版使用英文辨識模型，不是雲端 AI，也不保證能辨識越南文、手寫字或模糊照片。
- OCR 只會協助填入可能的項目與金額；使用者仍須核對，並按「儲存開銷」才會入帳。
- 登入雲端時，照片上傳到 Supabase Storage 私有 bucket；未登入時，照片暫存在目前裝置的本機資料中。建議拍照記帳前先完成雲端登入。
- 照片使用一年期 signed URL 顯示；若長期保存，需重新產生 signed URL。

## 使用限制與注意事項
- 雲端同步使用整份帳本 JSON 更新，屬簡易最後寫入優先；多人同時修改可能發生覆蓋。建議一人完成一筆後確認同步，再由下一人操作。
- 六人共用同一登入帳號，任何持有帳號密碼的人都可查看、修改及刪除帳本與收據。
- 行前已結清費用明細沿用原 Excel 匯入的靜態唯讀內容，不會重複扣除共同基金。
