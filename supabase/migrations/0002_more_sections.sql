alter table public.sections drop constraint sections_name_check;
alter table public.sections add constraint sections_name_check check (name in ('about','evidence','work','quiz','interview','scenes','learn','seen','trial','scores','market','report','standards','radar','presence','results'));
