# 河內六人旅遊記帳（GitHub Pages + Supabase）

## 已包含
- 共同基金 NT$39,000；輸入實際換得 VND 後計算剩餘金額與參考匯率。
- 六位旅伴、消費新增/刪除、分帳對象、付款人、CSV 匯出與 JSON 備份。
- 收據可用手機相機拍攝或從相簿選取。
- 可選擇 OCR（Tesseract.js 英文辨識）擷取收據文字並猜測金額；辨識結果必須人工核對。
- 收據圖片上傳 Supabase Storage 私有 bucket，帳目資料存 Supabase Postgres JSONB。
- Supabase Realtime 同步更新。

## 部署步驟
1. 在 Supabase 建立專案。
2. SQL Editor 執行本資料夾的 `supabase.sql`。
3. 到 Project Settings > API 複製 Project URL 與 anon/public publishable key。不要使用 service_role key。
4. Authentication > Users 建立一組共用 Email/Password。六位旅伴使用同一帳號登入。
5. Database > Publications 將 `public.trip_state` 加入 `supabase_realtime`。
6. 將 `index.html` 放在 GitHub repository 根目錄的 main 分支。
7. GitHub > Settings > Pages > Deploy from a branch > main > /(root) > Save。
8. 開啟網站，輸入 Supabase URL、公開 anon key、共用帳號與密碼。

## 網站網址
https://00grace0929-byte.github.io/hanoi-money/

## 重要注意
- 此版本建立的是新的空白消費帳本；原始 Excel 的行前已結清明細尚未匯入，行前費用區會明確顯示此狀態，避免誤以為已帶入。
- 本版 OCR 使用瀏覽器端 Tesseract.js 英文辨識，不是雲端 AI，也不保證能正確讀取越南文收據；請務必核對金額。可手動輸入及保存照片。
- 共用帳號代表六人共享同一登入身分；請只分享給旅伴。Storage policy 允許已登入使用者讀取此 bucket 中的收據。
- 即時同步採整份 JSON 狀態更新，屬簡易最後寫入優先；多人同時編輯可能互相覆蓋。建議一人完成一筆後稍候同步成功，再由下一人操作。
- 收據採私有 bucket，程式產生一年期 signed URL 顯示照片；若需更嚴格權限管理，應改為每次讀取時重新產生短效 signed URL。
- GitHub Pages 是公開網站；請勿把 Supabase service_role key、密碼或私人資訊寫入程式碼。
