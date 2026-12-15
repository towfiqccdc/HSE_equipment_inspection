-- "Overall view" group first in the report: crane whole view, forklift overall front and rear.
update public.checklist_items set section_en='Overall view', section_zh='整机外观', sort=25 where equipment_type='crane' and key='crane_whole';
insert into public.checklist_items (equipment_type,key,sort,kind,required,section_en,section_zh,label_en,label_zh,hint_en,hint_zh,first_only) values
('forklift','overall_front',25,'photo',true,'Overall view','整机外观','Overall front','整体正面','Whole forklift from the front, plate or tag number visible.','叉车正面整体入镜，需能看到编号牌。',false),
('forklift','overall_rear',26,'photo',true,'Overall view','整机外观','Overall rear','整体背面','Whole forklift from the rear.','叉车背面整体入镜。',false)
on conflict (equipment_type,key) do nothing;
