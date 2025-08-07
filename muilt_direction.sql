create user &&user identified by "999";

grant create table ,create sequence,create   procedure , UNLIMITED TABLESPACE TO &user;

grant create session to &user;
grant create   trigger to &user;
grant create view to &user;
-----------------------------------------------------
create table object_types(object_type_id number primary key,object_type_name varchar2(200)); ;
--alter table object_types rename column object_name to object_type_name;
create table forms(form_id number primary key,form_name varchar2(200));
create table objects(object_id varchar2(200) primary key,object_type_id references object_types(object_type_id));
create table languages(language_id number primary key,language_name varchar2(100));
create table properties(property_id number primary key,property_name varchar2(200));

create table form_object(form_object_id number primary key,form_id number references forms(form_id),
object_id varchar2(200) references objects(object_id ),
unique(form_id,object_id));

drop table object_properties;

create table object_properties(language_id number references languages(language_id),
property_id number references properties(property_id),
value varchar2(200),form_object_id number references form_object(form_object_id)
);
create table forms_languages(language_id number references languages(language_id),
form_id number references forms(form_id) ,config varchar2(200),
primary key (language_id,form_id));


declare
v_char varchar(120);
begin
select to_char(577, '99G999D99',q'[NLS_LANGUAGE='GERMAN']') into v_char from dual;
end;

insert into object_types values(0,'canvas');
insert into object_types values(1,'page');
insert into object_types values(2,'item');
insert into object_types values(3,'block');

insert into properties values(1505,'label');
insert into properties values(1550,'prompt_text');

insert into forms values(0,'test_direction');


insert into languages values(0,'English');
insert into languages values(1,'??????');

truncate table languages;
drop table forms_languages;
drop table object_properties;
insert into objects values('EMPLOYEE_PAGE',1);
insert into objects values('DEPARTMENT_PAGE',1);

insert into objects values('EMPLOYEES_BLK.FIRST_NAME',2);
insert into objects values('EMPLOYEES_BLK.LAST_NAME',2);
insert into objects values('EMPLOYEES_BLK.EMAIL',2);
insert into objects values('EMPLOYEES_BLK.PHONE_NUMBER',2);
insert into objects values('EMPLOYEES_BLK.HIRE_DATE',2);
insert into objects values('EMPLOYEES_BLK.EMPLOYEE_ID',2);
insert into objects values('DEPARTMENTS_BLK.DEPARTMENT_ID',2);
insert into objects values('DEPARTMENTS_BLK.DEPARTMENT_NAME',2);
insert into objects values('DEPARTMENTS_BLK.MANAGER_ID',2);
insert into objects values('DEPARTMENTS_BLK.LOCATION_ID',2);
insert into objects values('CONTROL_BLK.CHOOSE_LANGUAGE',2);
COMMIT;
declare
ind number:=0;
begin
    for i in (select * from objects)
    loop
        insert into form_object values(ind,0,i.object_id);
        ind:=ind+1;
    end loop;
 end;
 
 insert into form_object values(12,0,'CONTROL_BLK.CHOOSE_LANGUAGE');
 desc form_object;
 select * from form_object;
 
 
 
 truncate table form_object;
--alter table languages drop column direction;


declare
type t_char is table of varchar2(200);
v_t1 t_char:=t_char('first name','last name','email','phone','hire date','employee id','department id'
,'department name','manager id','location id','employee page','department page');
v_t2 t_char:=t_char('الاسم الاول','الاسم الاخر','البريد الاليكتروني','رقم الهاتف','تاريخ التعين','تسلسل الموظف','تسلسل القسم'
,'اسم القسم','تسلسل المدير','تسلسل الموقع','صفحة الموظف','صفحة القسم');
begin
for i in (select OT.OBJECT_TYPE_ID,FO.FORM_OBJECT_ID from form_object fo,objects o,object_types ot where FO.OBJECT_ID=O.OBJECT_ID and O.OBJECT_TYPE_ID=OT.OBJECT_TYPE_ID )
loop
 if(i.object_type_id=1)then
    null;
    insert into object_properties values(0,1505,v_t1(i.form_object_id+1),i.form_object_id);
  elsif(i.object_type_id=2)then
    insert into object_properties values(0,1550,v_t1(i.form_object_id+1),i.form_object_id);
  end if;
  
end loop;

for i in (select OT.OBJECT_TYPE_ID,FO.FORM_OBJECT_ID  from form_object fo,objects o,object_types ot where FO.OBJECT_ID=O.OBJECT_ID and O.OBJECT_TYPE_ID=OT.OBJECT_TYPE_ID )
loop
 if(i.object_type_id=1)then
    null;
    insert into object_properties values(1,1505,v_t2(i.form_object_id+1),i.form_object_id);
  elsif(i.object_type_id=2)then
    insert into object_properties values(1,1550,v_t2(i.form_object_id+1),i.form_object_id);
  end if;
  
end loop;

end;

insert into object_properties values(0,1505,'choose language',12);
insert into object_properties values(1,1505,'ااختار اللغة',12);
  commit;                
select * from object_properties;
 -- delete from object_properties where form_object_id=12;
select fo.OBJECT_ID,p.property_id,p.property_name ,ot.object_type_name,op.value from object_properties op ,form_object fo
,properties p ,objects o
,object_types ot 
where language_id=1 and op.form_object_id=fo.form_object_id and op.property_id=p.property_id
and o.object_id=fo.object_id and o.object_type_id=ot.object_type_id;

select '??????'from dual;
    SELECT VALUE FROM V$NLS_PARAMETERS WHERE PARAMETER = 'NLS_CHARACTERSET';


truncate table object_properties;

ALTER SESSION SET NLS_LANGUAGE = 'ARABIC';

alter session set NLS_CHARACTERSET= 'AL16UTF16';
  desc object_properties;
  COMMIT;
  
   SELECT PARAMETER, VALUE
    FROM NLS_DATABASE_PARAMETERS
    WHERE PARAMETER IN ('NLS_CHARACTERSET', 'NLS_NCHAR_CHARACTERSET');
    
    SELECT NAME, VALUE$
    FROM SYS.PROPS$
    WHERE NAME LIKE '%CHARACTERSET%';
    
    
    ALTER DATABASE CHARACTER SET INTERNAL_USE AR8MSWIN1256;
            STARTUP RESTRICT;
commit;

GRANT SELECT ,UPDATE,DELETE ,INSERT ON  HR.departments TO MUILTDIRECTIONS;

GRANT SELECT ,UPDATE,DELETE ,INSERT ON  HR.employees TO MUILTDIRECTIONS;

select * from forms_languages;
insert into forms_languages values(0,0,'en');
insert into forms_languages values(1,0,'ar');

commit;

select l.language_id,config,language_name ,f.form_id,f.form_name  from forms_languages fl ,languages l,forms f where fl.language_id=l.language_id and f.form_id=fl.form_id;

select l.language_id, config , language_name , f.form_id , f.form_name ||'/'||language_name choose  from forms_languages fl , languages l , forms f
 where fl.language_id = l.language_id and f.form_id = fl.form_id