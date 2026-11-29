---
title: Microsoft｜從原型到上線
---

# Microsoft｜從原型到上線

院內助理在測試時能找到檢查申請流程，一上線卻讀不到指引。可能是部署身分拿不到權限，也可能是助理選錯工具。**這門課從設計任務開始，一路做到部署、驗證和維護。** 原課以新進開發者的入職助理示範。各堂頁面也用院內流程查詢助理作對照。

[![從部署前的任務與工具驗證，走到部署後的冒煙測試，以及營運期間的資料與工具治理。](/clinical/figures/production-checks.webp)](/clinical/figures/production-checks.webp)

## 第 1 堂｜把使用情境拆成任務、工具、成果

把一個籠統的需求拆成可獨立驗收的任務，寫下每項的輸入、工具和合格結果。

[閱讀第 1 堂｜設計任務與驗收](./microsoft-design.md)

## 第 2 堂｜把各個角色先跑通

先用 DevUI 測個別助理和工具，再接上負責分流的協調者。

[閱讀第 2 堂｜實作角色與交接](./microsoft-development.md)

## 第 3 堂｜用三層機制看品質

用冒煙測試確認服務可達，用 trace 找問題發生的位置，用評估量化品質。

[閱讀第 3 堂｜評估與追蹤](./microsoft-evaluations.md)

## 第 4 堂｜部署後實際送請求

部署成功後送出真正的請求，確認託管助理和它的工具都能回應。

[閱讀第 4 堂｜部署與上線測試](./microsoft-deployment.md)

## 第 5 堂｜問清楚資料落在哪裡

沿著一次請求確認程式在哪跑、各份資料存在哪裡，以及誰可以讀取。

[閱讀第 5 堂｜執行環境與資料治理](./microsoft-hosted-governance.md)

## 第 6 堂｜共用工具也要能分開授權

用共用入口提供工具，依助理分開授權，測過新版再切換正式入口。

[閱讀第 6 堂｜Toolbox 權限與版本](./microsoft-toolbox.md)

## 第 7 堂｜何時要跨服務委派

把完整任務交給獨立服務時，約定要送的資料、如何追蹤進度及如何接收產物。

[閱讀第 7 堂｜A2A 與跨服務委派](./microsoft-a2a.md)

## 對照原課

本章依七堂官方 GitHub 文字講義與程式整理。概念可直接閱讀，部署範例才需 Azure 資源。院內例子和測試題是課程概念的延伸。前四堂另有繁中翻譯。 [完整官方課程版本](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/8c4367c3df7138fa869c386fda70f9de89f23c75) · [繁中教材](https://github.com/microsoft/Building-AI-Agents-From-Zero-To-Production/tree/main/translations/zh-TW)

[官方發課公告](https://techcommunity.microsoft.com/blog/AzureDevCommunityBlog/building-ai-agents-from-zero-to-production/4536529)
