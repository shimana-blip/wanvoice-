-- コパイロット講習を BA から独立した種別「Copilot」にする
-- 対象DB: ihpngacdpoynygfyxgup（東京）のみ。適用済み（2026-12-11）。
--
-- 背景：今後コパイロット講習が増えるため、BA と混ぜずに推移などで分けて見たい。
--       過去の福岡のコパイロット講習（7/31 Day1・8/21 Day2）は種別 BA で登録されていた。
--
-- 変えるのは kind と display_name だけ。event_id は運営の声・アンケートとの紐付けに使っているので変えない。
--
-- ロールバック：
--   update public.events set kind = 'BA', display_name = '福岡 コパイロットBA'
--    where event_id in ('260731_福岡_BA_コパイロット', '260821_福岡_BA_コパイロット');

update public.events
   set kind = 'Copilot', display_name = '福岡 Copilot'
 where event_id in ('260731_福岡_BA_コパイロット', '260821_福岡_BA_コパイロット')
   and kind = 'BA';
