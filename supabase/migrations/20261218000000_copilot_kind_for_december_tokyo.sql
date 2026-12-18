-- 12月の東京（青山）のコパイロット講習を種別「Copilot」にする
-- 対象DB: ihpngacdpoynygfyxgup（東京）のみ。適用済み（2026-12-18）。
--
-- 背景：コパイロット講習は 2026-12-11 に BA から独立した種別 Copilot にしたが、
--       12/14・15・17・18 の回は種別 BA で登録されていた（使用AIはコパイロット）。
--
-- 変えるのは kind と display_name だけ。event_id は変えない。
--
-- ロールバック：
--   update public.events set kind = 'BA', display_name = '東京 BA（青山）'
--    where event_id in ('261214_東京_BA_コパイロット', '261215_東京_BA_コパイロット',
--                       '261217_東京_BA_コパイロット', '261218_東京_BA_コパイロット');

update public.events
   set kind = 'Copilot', display_name = '東京 Copilot（青山）'
 where event_id in ('261214_東京_BA_コパイロット', '261215_東京_BA_コパイロット', '261217_東京_BA_コパイロット', '261218_東京_BA_コパイロット')
   and kind = 'BA';
