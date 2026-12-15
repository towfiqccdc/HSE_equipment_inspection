-- Checklist regrouped so the inspector finishes one area before moving on; documents only on a new machine; check kind on each inspection.
alter table public.checklist_items add column if not exists first_only boolean not null default false;
alter table public.inspections add column if not exists check_kind text not null default 'new';
alter table public.inspections drop constraint if exists inspections_check_kind_check;
alter table public.inspections add constraint inspections_check_kind_check check (check_kind in ('new','periodic'));
delete from public.checklist_items;
insert into public.checklist_items (equipment_type, key, sort, kind, required, section_en, section_zh, label_en, label_zh, hint_en, hint_zh, first_only) values
('crane','crane_docs',10,'photo',true,'Papers','文件','Crane documents','吊车文件','Registration, inspection certificate and insurance. Dates must be readable.','登记证、检验证书及保险，日期必须清晰。',true),
('crane','driver_docs',20,'photo',true,'Papers','文件','Driver documents','司机证件','Licence and operator certificate. Dates must be readable.','驾驶证及操作证，日期必须清晰。',true),
('crane','crane_whole',30,'photo',true,'Walk around the machine','绕机一圈（车外）','Crane whole view','吊车整体外观','Whole crane in one frame, plate or tag number visible.','整机入镜，需能看到编号牌。',false),
('crane','tyres',40,'photo',true,'Walk around the machine','绕机一圈（车外）','Tyres','轮胎','All tyres, including wear, cuts and bulges.','所有轮胎，注意磨损、割伤和鼓包。',false),
('crane','outriggers_all',50,'photo',true,'Walk around the machine','绕机一圈（车外）','Outriggers (all sides)','支腿（各侧）','All sides, extended and set on firm ground.','各侧支腿，伸出并稳固支撑于坚实地面。',false),
('crane','indicator_lights',60,'photo',true,'Walk around the machine','绕机一圈（车外）','Indicator lights (all sides)','指示灯（各侧）','Front, rear, left and right. Take a couple of photos.','前、后、左、右各侧，请拍多张照片。',false),
('crane','mirrors',70,'photo',true,'Walk around the machine','绕机一圈（车外）','Mirrors','后视镜','Both sides. Not cracked, clean and set correctly.','两侧后视镜，无裂纹、清洁、角度正确。',false),
('crane','battery',80,'photo',true,'Engine and hoses','发动机与管路','Battery','蓄电池','Secure, terminals clean and tight, no leaks.','固定牢靠，接线柱清洁紧固，无泄漏。',false),
('crane','pressure_pipes',90,'photo',true,'Engine and hoses','发动机与管路','All pressure pipes without leak','所有压力管路无泄漏','Hydraulic hoses and fittings. No oil leaks, cuts or bulges.','液压软管和接头，无漏油、割伤或鼓包。',false),
('crane','hook_block',100,'photo',true,'Boom, hook and rope','吊臂、吊钩与钢丝绳','Hook block','吊钩组','Hook, no cracks, no twisting, no excess opening.','吊钩无裂纹、无扭曲、开口无变大。',false),
('crane','hook_sheave',110,'photo',true,'Boom, hook and rope','吊臂、吊钩与钢丝绳','Hook block sheave','吊钩滑轮','Sheave turns freely, no damage or wear.','滑轮转动灵活，无损坏和磨损。',false),
('crane','latch_main',120,'photo',true,'Boom, hook and rope','吊臂、吊钩与钢丝绳','Safety latch (main hook)','安全舌片（主钩）','Present, springs back and closes the hook mouth.','齐全，能自动回弹并封住钩口。',false),
('crane','latch_aux',130,'photo',true,'Boom, hook and rope','吊臂、吊钩与钢丝绳','Safety latch (auxiliary hook)','安全舌片（副钩）','Present, springs back and closes the hook mouth.','齐全，能自动回弹并封住钩口。',false),
('crane','rope_drum',140,'photo',true,'Boom, hook and rope','吊臂、吊钩与钢丝绳','Wire rope and drum','钢丝绳与卷筒','Rope wound evenly, no broken wires, kinks or crushing.','钢丝绳排列整齐，无断丝、扭结或压扁。',false),
('crane','anti_two_block',150,'photo',true,'Boom, hook and rope','吊臂、吊钩与钢丝绳','Anti-two-block device','防过卷装置','Weight and switch in place. Test if it can be done safely.','重锤和开关到位，条件允许时测试。',false),
('crane','load_chart',160,'photo',true,'Inside the cab','驾驶室内','Load chart','载荷表','Chart as fitted in the cab. Must be readable.','驾驶室内载荷表，内容必须清晰可读。',false),
('crane','windscreen',170,'photo',true,'Inside the cab','驾驶室内','Windscreen and wipers','挡风玻璃与雨刮','Clear glass, wipers working.','玻璃清晰，雨刮正常。',false),
('crane','seat_belt',180,'photo',true,'Inside the cab','驾驶室内','Operator seat and seat belt','操作员座椅与安全带','Seat secure, belt works and latches.','座椅牢固，安全带可正常锁止。',false),
('crane','lmi',190,'photo',true,'Inside the cab','驾驶室内','Load Moment Indicator (LMI)','力矩限制器（LMI）','Display works, no error message.','显示正常，无故障提示。',false),
('crane','alarm',200,'photo',true,'Inside the cab','驾驶室内','Warning alarm / buzzer','警报器 / 蜂鸣器','Horn and reverse alarm sound.','喇叭和倒车警报正常发声。',false),
('crane','brake',210,'photo',true,'Inside the cab','驾驶室内','Brake','制动','Service brake and parking brake hold the machine.','行车制动和驻车制动均能制动。',false),
('crane','extinguisher',220,'photo',true,'Inside the cab','驾驶室内','Fire extinguisher','灭火器','Full gauge, in date, pin and seal in place.','压力正常、在有效期内，保险销和铅封完好。',false),
('crane','first_aid',230,'photo',true,'Inside the cab','驾驶室内','First-aid kit','急救箱','Present and stocked.','齐全，药品充足。',false),
('forklift','forklift_docs',10,'photo',true,'Papers','文件','Forklift documents','叉车文件','Registration, inspection certificate and insurance. Dates must be readable.','登记证、检验证书及保险，日期必须清晰。',true),
('forklift','operator_docs',20,'photo',true,'Papers','文件','Operator documents','操作员证件','Licence and operator certificate. Dates must be readable.','驾驶证及操作证，日期必须清晰。',true),
('forklift','tires',30,'photo',true,'Walk around the machine','绕机一圈（车外）','Tires','轮胎','All tires, including wear, cuts and bulges.','所有轮胎，注意磨损、割伤和鼓包。',false),
('forklift','lights',40,'photo',true,'Walk around the machine','绕机一圈（车外）','Lights','灯光','Front and rear, all working.','前后灯光均正常。',false),
('forklift','mast',50,'photo',true,'Walk around the machine','绕机一圈（车外）','Mast structure','门架结构','Mast, rails and welds. No cracks or bends.','门架、导轨及焊缝，无裂纹或变形。',false),
('forklift','forks',60,'photo',true,'Walk around the machine','绕机一圈（车外）','Forks and extensions','货叉及加长叉','Both forks, no cracks or bends, heel not worn.','两侧货叉无裂纹、弯曲，叉根无磨损。',false),
('forklift','slings',70,'photo',true,'Walk around the machine','绕机一圈（车外）','Slings / chokers / chains','吊环 / 链条','Lift chains and any slings. No rust, stretch or damage.','起升链条及吊索，无锈蚀、拉长或损坏。',false),
('forklift','engine',80,'photo',true,'Engine and hydraulics','发动机与液压','Engine / motor','发动机 / 马达','Oil level, no leaks, mounted firmly.','机油位正常，无泄漏，固定牢靠。',false),
('forklift','cooling',90,'photo',true,'Engine and hydraulics','发动机与液压','Cooling system','冷却系统','Coolant level, radiator and hoses, no leaks.','冷却液位、散热器和管路，无泄漏。',false),
('forklift','battery',100,'photo',true,'Engine and hydraulics','发动机与液压','Battery condition','蓄电池状况','Secure, terminals clean and tight.','固定牢靠，接线柱清洁紧固。',false),
('forklift','hydraulic',110,'photo',true,'Engine and hydraulics','发动机与液压','Hydraulic system','液压系统','Hoses, cylinders and fittings. No oil leaks.','软管、油缸和接头，无漏油。',false),
('forklift','transmission',120,'photo',true,'Engine and hydraulics','发动机与液压','Transmission','传动系统','No oil leaks, no unusual noise.','无漏油，无异响。',false),
('forklift','seat',130,'photo',true,'Operator seat','操作员座位（车内及功能测试）','Seat','座位','Seat secure and adjustable.','座椅牢固，可正常调节。',false),
('forklift','seat_belt',140,'photo',true,'Operator seat','操作员座位（车内及功能测试）','Seat belt','安全带','Works and latches.','可正常锁止。',false),
('forklift','extinguisher',150,'photo',true,'Operator seat','操作员座位（车内及功能测试）','Fire extinguisher','灭火器','Full gauge, in date, pin and seal in place.','压力正常、在有效期内，保险销和铅封完好。',false),
('forklift','indicators',160,'photo',true,'Operator seat','操作员座位（车内及功能测试）','Indicators (dashboard)','仪表','All dashboard lights and gauges work.','仪表盘指示灯和仪表均正常。',false),
('forklift','fuel_gauge',170,'photo',true,'Operator seat','操作员座位（车内及功能测试）','Fuel gauge','油压表','Gauge works and reads correctly.','仪表工作正常，读数准确。',false),
('forklift','gears',180,'photo',true,'Operator seat','操作员座位（车内及功能测试）','Gears','挡位','All gears engage, including reverse.','各挡位（含倒挡）正常挂入。',false),
('forklift','steering',190,'photo',true,'Operator seat','操作员座位（车内及功能测试）','Steering','方向盘','No excess play, turns smoothly.','无过大间隙，转向灵活。',false),
('forklift','brakes',200,'photo',true,'Operator seat','操作员座位（车内及功能测试）','Brakes','刹车','Service brake and parking brake hold the machine.','行车制动和驻车制动均能制动。',false),
('forklift','horn',210,'photo',true,'Operator seat','操作员座位（车内及功能测试）','Horn / alarm','喇叭 / 警报','Horn sounds.','喇叭正常发声。',false),
('forklift','backup_alarm',220,'photo',true,'Operator seat','操作员座位（车内及功能测试）','Backup alarm','倒车喇叭','Sounds when reversing.','倒车时正常发声。',false);

create or replace function public.admin_save_checklist(p_type text, p_items jsonb)
returns void language plpgsql security definer set search_path = '' as
$fn$
declare
  v_a record; v_it jsonb; v_i int := 0; v_key text; v_keep text[] := '{}'; v_label text; v_sec text; v_lzh text;
begin
  select * into v_a from app.actor();
  if v_a.urole is distinct from 'admin' then raise exception 'Only an admin can edit the checklist'; end if;
  if p_type is null or p_type not in ('crane','forklift') then raise exception 'Choose crane or forklift'; end if;
  if p_items is null or jsonb_typeof(p_items) <> 'array' then raise exception 'Invalid list'; end if;
  if jsonb_array_length(p_items) = 0 then raise exception 'The checklist cannot be empty'; end if;
  if jsonb_array_length(p_items) > 80 then raise exception 'Too many items (80 at most)'; end if;
  for v_it in select x from jsonb_array_elements(p_items) as x loop
    v_i := v_i + 1;
    v_label := left(btrim(coalesce(v_it->>'label_en', '')), 120);
    if v_label = '' then raise exception 'Every item needs an English name (item %)', v_i; end if;
    v_lzh := coalesce(nullif(left(btrim(coalesce(v_it->>'label_zh', '')), 120), ''), v_label);
    v_sec := coalesce(nullif(left(btrim(coalesce(v_it->>'section_en', '')), 80), ''), 'General');
    v_key := nullif(btrim(coalesce(v_it->>'key', '')), '');
    if v_key is not null and not exists (select 1 from public.checklist_items where equipment_type = p_type and key = v_key) then v_key := null; end if;
    if v_key is null then v_key := 'c_' || substr(md5(random()::text || clock_timestamp()::text), 1, 8); end if;
    v_keep := v_keep || v_key;
    insert into public.checklist_items (equipment_type, key, sort, kind, required, section_en, section_zh, label_en, label_zh, hint_en, hint_zh,
                                        reading_label_en, reading_label_zh, reading_unit, active, first_only)
    values (p_type, v_key, v_i * 10, 'photo', true, v_sec, coalesce(nullif(left(btrim(coalesce(v_it->>'section_zh', '')), 80), ''), v_sec),
            v_label, v_lzh, nullif(left(btrim(coalesce(v_it->>'hint_en', '')), 300), ''), nullif(left(btrim(coalesce(v_it->>'hint_zh', '')), 300), ''),
            nullif(left(btrim(coalesce(v_it->>'reading_label_en', '')), 60), ''), nullif(left(btrim(coalesce(v_it->>'reading_label_zh', '')), 60), ''),
            nullif(left(btrim(coalesce(v_it->>'reading_unit', '')), 12), ''), coalesce((v_it->>'active')::boolean, true), coalesce((v_it->>'first_only')::boolean, false))
    on conflict (equipment_type, key) do update set
      sort = excluded.sort, section_en = excluded.section_en, section_zh = excluded.section_zh, label_en = excluded.label_en, label_zh = excluded.label_zh,
      hint_en = excluded.hint_en, hint_zh = excluded.hint_zh, reading_label_en = excluded.reading_label_en, reading_label_zh = excluded.reading_label_zh,
      reading_unit = excluded.reading_unit, active = excluded.active, first_only = excluded.first_only;
  end loop;
  delete from public.checklist_items where equipment_type = p_type and not (key = any (v_keep));
end
$fn$;
revoke all on function public.admin_save_checklist(text, jsonb) from public, anon;
grant execute on function public.admin_save_checklist(text, jsonb) to authenticated;


create or replace function public.save_inspection(p_data jsonb)
returns uuid language plpgsql security definer set search_path = '' as
$fn$
declare
  v_a record; v_id uuid; v_type text; v_c public.checklist_items%rowtype; v_in jsonb; v_o jsonb;
  v_sev text; v_files text[]; v_file text; v_out jsonb := '[]'::jsonb; v_oth jsonb := '[]'::jsonb;
  v_critical boolean := false; v_brand text; v_kind text; v_date date; v_cert date; v_n int := 0;
begin
  select * into v_a from app.actor();
  if v_a.urole is null or v_a.urole not in ('hse','admin') then raise exception 'Only HSE can save an inspection'; end if;
  if p_data is null or jsonb_typeof(p_data) <> 'object' then raise exception 'Invalid data'; end if;
  begin v_id := (p_data->>'id')::uuid; exception when others then raise exception 'Invalid inspection id'; end;
  if exists (select 1 from public.inspections where id = v_id) then
    if exists (select 1 from public.inspections where id = v_id and created_by = v_a.uid) then return v_id; end if;
    raise exception 'This inspection id is already used';
  end if;
  v_type := p_data->>'type';
  if v_type is null or v_type not in ('crane','forklift') then raise exception 'Choose crane or forklift'; end if;
  v_kind := coalesce(nullif(p_data->>'check_kind', ''), 'new');
  if v_kind not in ('new','periodic') then raise exception 'Invalid check type'; end if;
  v_brand := left(btrim(coalesce(p_data->>'brand', '')), 80);
  if v_brand = '' then raise exception 'Enter the brand of the machine'; end if;
  begin v_date := coalesce(nullif(p_data->>'inspected_on', '')::date, app.today()); exception when others then raise exception 'Invalid inspection date'; end;
  begin v_cert := nullif(p_data->>'cert_expiry', '')::date; exception when others then raise exception 'Invalid certificate date'; end;

  for v_c in select * from public.checklist_items where equipment_type = v_type and active and (v_kind = 'new' or not first_only) order by sort loop
    v_in := null;
    select x into v_in from jsonb_array_elements(case when jsonb_typeof(p_data->'items') = 'array' then p_data->'items' else '[]'::jsonb end) as x where x->>'key' = v_c.key limit 1;
    v_sev := v_in->>'sev';
    if v_sev is null or v_sev not in ('ok','minor','major','critical','na') then raise exception 'Rate every checklist item: %', v_c.label_en; end if;
    if v_sev = 'critical' then v_critical := true; end if;
    select coalesce(array_agg(fe.val), '{}'::text[]) into v_files
      from jsonb_array_elements_text(case when jsonb_typeof(v_in->'files') = 'array' then v_in->'files' else '[]'::jsonb end) as fe(val);
    if coalesce(array_length(v_files, 1), 0) > 8 then raise exception 'Too many files for: %', v_c.label_en; end if;
    foreach v_file in array v_files loop
      if v_file not like (v_id::text || '/%') or position('..' in v_file) > 0 then raise exception 'Invalid file reference'; end if;
      if not exists (select 1 from storage.objects o where o.bucket_id = 'inspection-photos' and o.name = v_file
                     and ((o.metadata->>'mimetype') like 'image/%' or (o.metadata->>'mimetype') like 'video/%')) then
        raise exception 'File missing or wrong type for: %', v_c.label_en;
      end if;
    end loop;
    v_out := v_out || jsonb_build_array(jsonb_build_object(
      'key', v_c.key, 'kind', v_c.kind, 'section_en', v_c.section_en, 'section_zh', v_c.section_zh,
      'label_en', v_c.label_en, 'label_zh', v_c.label_zh,
      'sev', v_sev, 'note', left(btrim(coalesce(v_in->>'note', '')), 500),
      'reading', nullif(left(btrim(coalesce(v_in->>'reading', '')), 20), ''),
      'reading_label_en', v_c.reading_label_en, 'reading_label_zh', v_c.reading_label_zh, 'reading_unit', v_c.reading_unit,
      'files', to_jsonb(v_files)));
  end loop;

  if jsonb_typeof(p_data->'others') = 'array' then
    for v_o in select x from jsonb_array_elements(p_data->'others') as x loop
      if left(btrim(coalesce(v_o->>'note', '')), 500) = '' then continue; end if;
      v_n := v_n + 1;
      if v_n > 20 then raise exception 'Too many observations in Others'; end if;
      v_sev := v_o->>'sev';
      if v_sev is null or v_sev not in ('minor','major','critical') then raise exception 'Choose a severity for each observation in Others'; end if;
      if v_sev = 'critical' then v_critical := true; end if;
      select coalesce(array_agg(fe.val), '{}'::text[]) into v_files
        from jsonb_array_elements_text(case when jsonb_typeof(v_o->'files') = 'array' then v_o->'files' else '[]'::jsonb end) as fe(val);
      if coalesce(array_length(v_files, 1), 0) > 8 then raise exception 'Too many files in Others'; end if;
      foreach v_file in array v_files loop
        if v_file not like (v_id::text || '/%') or position('..' in v_file) > 0 then raise exception 'Invalid file reference'; end if;
        if not exists (select 1 from storage.objects o where o.bucket_id = 'inspection-photos' and o.name = v_file
                       and ((o.metadata->>'mimetype') like 'image/%' or (o.metadata->>'mimetype') like 'video/%')) then
          raise exception 'File missing or wrong type in Others';
        end if;
      end loop;
      v_oth := v_oth || jsonb_build_array(jsonb_build_object('sev', v_sev, 'note', left(btrim(v_o->>'note'), 500), 'files', to_jsonb(v_files)));
    end loop;
  end if;

  insert into public.inspections (id, created_by, inspector_name, equipment_type, brand, model, capacity, location, inspected_on, cert_expiry, check_kind,
                                  items, others, comment)
  values (v_id, v_a.uid, coalesce(nullif(left(btrim(coalesce(p_data->>'inspector', '')), 120), ''), nullif(v_a.uname, ''), 'HSE'),
          v_type, v_brand, nullif(left(btrim(coalesce(p_data->>'model', '')), 80), ''), nullif(left(btrim(coalesce(p_data->>'capacity', '')), 80), ''),
          nullif(left(btrim(coalesce(p_data->>'location', '')), 120), ''), v_date, v_cert, v_kind, v_out, v_oth,
          nullif(left(btrim(coalesce(p_data->>'comment', '')), 2000), ''));
  return v_id;
end
$fn$;

revoke all on function public.save_inspection(jsonb) from public, anon;
grant execute on function public.save_inspection(jsonb) to authenticated;
