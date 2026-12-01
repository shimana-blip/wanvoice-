-- 種別の表記ゆれ「映像」と「映像制作」を「映像制作」に揃える
-- 対象DB: ihpngacdpoynygfyxgup（東京）のみ。
--
-- 背景：Wan!Voice の回登録で種別の選択肢が BA / ADV / 体験会 しかなく、
--       映像制作コースの回は「その他」から手入力されていたため、表記が分かれていた。
--       Wan!Sync の推移では種別で絞り込むので、同じコースは同じ種別にしておく。
--
-- 変えるのは kind と display_name だけ。event_id（例：261009_東京_映像_NA）は
-- 運営の声・アンケートとの紐付けに使っているので変えない。
--
-- ロールバック：
--   update public.events set kind = '映像',
--          display_name = replace(display_name, '映像制作', '映像')
--    where event_id in (<下の select で控えた event_id>);

begin;

-- 適用前に対象を確認する（控えておく）
select event_id, kind, display_name from public.events where kind = '映像';

update public.events
   set kind = '映像制作',
       display_name = case
         when display_name like '%映像制作%' then display_name
         else replace(display_name, '映像', '映像制作')
       end
 where kind = '映像';

commit;
