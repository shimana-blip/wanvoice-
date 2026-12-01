-- 10/9 映像制作（青山）の二重登録を整理する
-- 対象DB: ihpngacdpoynygfyxgup（東京）のみ。適用済み（2026-12-01）。
--
-- 同じ回が2つ登録されていた：
--   261009_東京_映像_NA        … 運営の声 48件・表記ゆれ対応表 1件が紐付く（残す）
--   261009_東京_映像制作_CODEX … どこからも参照されていない空の登録（削除）
-- 削除前に feedbacks / survey_responses / survey_imports / actions / session_alias の
-- いずれからも参照がないことを確認済み。念のため条件にも入れている。
--
-- ロールバック：
--   insert into public.events (event_id, date, area, kind, ai, venue, display_name)
--   values ('261009_東京_映像制作_CODEX', '2026-10-09', '東京', '映像制作', 'CODEX', '青山', '東京 映像制作（青山）');

delete from public.events e
 where e.event_id = '261009_東京_映像制作_CODEX'
   and not exists (select 1 from public.feedbacks where event_id = e.event_id)
   and not exists (select 1 from public.survey_responses where event_id = e.event_id)
   and not exists (select 1 from public.survey_imports where event_id = e.event_id)
   and not exists (select 1 from public.actions where event_id = e.event_id)
   and not exists (select 1 from public.session_alias where event_id = e.event_id);
