BEGIN TRANSACTION;
CREATE TABLE `crm_activity` (
	`id` text PRIMARY KEY NOT NULL,
	`email` text NOT NULL,
	`name` text NOT NULL,
	`action` text NOT NULL,
	`kind` text NOT NULL,
	`entity_id` text NOT NULL,
	`label` text NOT NULL,
	`at` text NOT NULL
);
INSERT INTO "crm_activity" VALUES('04b2eacc-6801-4879-8cce-a5660370faee','ahmed.lingovato2025@gmail.com','Ahmed SALEH','access','media','e0d8e88f-a528-4337-9665-960a4721a59d','ENGLISH B1 COVER.png','2026-11-10T12:27:22.884Z');
INSERT INTO "crm_activity" VALUES('112f517b-1719-4ce1-bd00-1e57b3c25cf1','ahmed.lingovato2025@gmail.com','Ahmed SALEH','create','sales_order','5b6abc18-c32b-4615-811e-69db9d40c2ac','ب','2026-11-10T02:56:31.944Z');
INSERT INTO "crm_activity" VALUES('2a51f107-8702-4bb2-bf69-ede695db00fe','ahmed.lingovato2025@gmail.com','Ahmed SALEH','access','media','e0d8e88f-a528-4337-9665-960a4721a59d','ENGLISH B1 COVER.png','2026-11-10T02:39:21.353Z');
INSERT INTO "crm_activity" VALUES('2c1423f0-4e25-4daf-a6c0-34f86e5a3418','ahmed.lingovato2025@gmail.com','Ahmed SALEH','access','media','e0d8e88f-a528-4337-9665-960a4721a59d','ENGLISH B1 COVER.png','2026-11-11T12:53:26.657Z');
INSERT INTO "crm_activity" VALUES('2edc0491-c226-4819-bc2a-02ae09fb4fb9','ahmed.lingovato2025@gmail.com','Ahmed SALEH','access','media','e0d8e88f-a528-4337-9665-960a4721a59d','ENGLISH B1 COVER.png','2026-11-10T03:02:16.919Z');
INSERT INTO "crm_activity" VALUES('354fd6c1-4b3b-453a-a761-1f295dbac4f8','ahmed.lingovato2025@gmail.com','Ahmed SALEH','access','media','e0d8e88f-a528-4337-9665-960a4721a59d','ENGLISH B1 COVER.png','2026-11-10T03:22:25.220Z');
INSERT INTO "crm_activity" VALUES('409a88a8-82f4-4b70-b5bd-2fd294feb0ae','ahmed.lingovato2025@gmail.com','Ahmed SALEH','create','hr_order','01fc20b4b978c8af924cdcc4002ebfeb','ahmed','2026-11-11T12:24:47.467Z');
INSERT INTO "crm_activity" VALUES('47b3cc02-705f-4143-b7da-d2cdebbb3712','ahmed.lingovato2025@gmail.com','Ahmed SALEH','access','media','e0d8e88f-a528-4337-9665-960a4721a59d','ENGLISH B1 COVER.png','2026-11-10T02:39:33.572Z');
INSERT INTO "crm_activity" VALUES('533cff12-8a32-4b49-884f-4b879ba3b25f','ahmed.lingovato2025@gmail.com','Ahmed SALEH','update','sales_order','5b6abc18-c32b-4615-811e-69db9d40c2ac','ب','2026-11-10T02:58:03.030Z');
INSERT INTO "crm_activity" VALUES('56ae8a95-9bab-4807-bce1-690a802ce3d9','ahmed.lingovato2025@gmail.com','Ahmed SALEH','access','media','e0d8e88f-a528-4337-9665-960a4721a59d','ENGLISH B1 COVER.png','2026-11-10T01:21:52.015Z');
INSERT INTO "crm_activity" VALUES('9dc5ab3d-39b0-47a4-85be-485e8111b5ea','ahmed.lingovato2025@gmail.com','Ahmed SALEH','access','media','e0d8e88f-a528-4337-9665-960a4721a59d','ENGLISH B1 COVER.png','2026-11-10T03:22:39.378Z');
INSERT INTO "crm_activity" VALUES('b8313590-db3d-42df-82b7-cc424d0e1b33','ahmed.lingovato2025@gmail.com','Ahmed SALEH','access','media','e0d8e88f-a528-4337-9665-960a4721a59d','ENGLISH B1 COVER.png','2026-11-10T12:27:53.310Z');
CREATE TABLE `crm_attendance` (
	`id` text PRIMARY KEY NOT NULL,
	`email` text NOT NULL,
	`name` text NOT NULL,
	`check_in` text NOT NULL,
	`check_out` text,
	`open_key` text,
	`location` text NOT NULL
);
INSERT INTO "crm_attendance" VALUES('76c9d3da-10ee-46bd-8697-e5054f93c497','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-04T03:44:07.752Z','2026-11-04T03:44:48.109Z',NULL,'{"status":"unavailable"}');
INSERT INTO "crm_attendance" VALUES('88ad1d7f-0262-4c2d-9cc6-085d3a7ca05f','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T02:15:33.634Z',NULL,'ahmed.lingovato2025@gmail.com','{"status":"denied"}');
INSERT INTO "crm_attendance" VALUES('b7aa40d1-0125-41d3-a5ee-164297bed446','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-04T03:44:51.105Z','2026-11-04T03:45:16.029Z',NULL,'{"status":"denied"}');
CREATE TABLE `crm_book_stock` (
	`id` text PRIMARY KEY NOT NULL,
	`title` text NOT NULL,
	`quantity` integer NOT NULL,
	`enabled` integer NOT NULL,
	`version` integer DEFAULT 0 NOT NULL
);
INSERT INTO "crm_book_stock" VALUES('dc0ff4b2-1498-4fa9-9e44-e62925edda61','Lingo English 1',5,1,0);
CREATE TABLE `crm_daily_admissions` (
	`id` text PRIMARY KEY NOT NULL,
	`email` text NOT NULL,
	`day` text NOT NULL,
	`admitted_at` text NOT NULL
);
CREATE TABLE `crm_hr_cvs` (
	`applicant_id` text PRIMARY KEY NOT NULL,
	`filename` text NOT NULL,
	`storage_key` text NOT NULL,
	`size` integer NOT NULL,
	`created_at` text NOT NULL
);
CREATE TABLE `crm_hr_records` (
	`id` text PRIMARY KEY NOT NULL,
	`kind` text NOT NULL,
	`data` text NOT NULL,
	`created_at` text NOT NULL,
	`updated_at` text NOT NULL
);
INSERT INTO "crm_hr_records" VALUES('01fc20b4b978c8af924cdcc4002ebfeb','order','{"id":"01fc20b4b978c8af924cdcc4002ebfeb","kind":"order","name":"ahmed","phone":"0444444","date":"2026-11-11","address":"rrrrrrrrrrrrrrrr","items":"rrrrrrr","amount":300,"status":"not_received"}','2026-11-11T12:24:47.467Z','2026-11-11T12:24:47.467Z');
CREATE TABLE `crm_login_policy` (
	`id` text PRIMARY KEY NOT NULL,
	`enabled` integer NOT NULL,
	`start` text NOT NULL,
	`end` text NOT NULL,
	`updated_by` text NOT NULL,
	`updated_at` text NOT NULL
);
CREATE TABLE `crm_pdf_files` (
	`id` text PRIMARY KEY NOT NULL,
	`name` text NOT NULL,
	`filename` text NOT NULL,
	`storage_key` text NOT NULL,
	`size` integer NOT NULL,
	`uploaded_by` text NOT NULL,
	`created_at` text NOT NULL
, `kind` text DEFAULT 'pdf' NOT NULL, `mime_type` text DEFAULT 'application/pdf' NOT NULL);
INSERT INTO "crm_pdf_files" VALUES('01aa6409-059c-48e1-9798-2af3d3aa0fca','Invoice - 0002','Invoice - 0002.pdf','crm-pdfs/01aa6409-059c-48e1-9798-2af3d3aa0fca.pdf',32903,'jonexr3@outlook.com','2026-11-03T00:13:38.505Z','pdf','application/pdf');
INSERT INTO "crm_pdf_files" VALUES('09f4f8c1-fb63-4604-a56e-ea4b892e56b1','lekcjia 1.1','lekcjia 1.1.mp4','crm-media/09f4f8c1-fb63-4604-a56e-ea4b892e56b1.mp4',38298125,'jonexr3@outlook.com','2026-11-03T00:41:24.915Z','video','video/mp4');
INSERT INTO "crm_pdf_files" VALUES('e0d8e88f-a528-4337-9665-960a4721a59d','ENGLISH B1 COVER','ENGLISH B1 COVER.png','crm-media/e0d8e88f-a528-4337-9665-960a4721a59d.png',1759250,'ahmed.lingovato2025@gmail.com','2026-11-03T01:14:42.479Z','image','image/png');
CREATE TABLE `crm_records` (
	`id` text PRIMARY KEY NOT NULL,
	`kind` text NOT NULL,
	`data` text NOT NULL
);
INSERT INTO "crm_records" VALUES('5b6abc18-c32b-4615-811e-69db9d40c2ac','sales_order','{"id":"5b6abc18-c32b-4615-811e-69db9d40c2ac","kind":"sales_order","name":"ب","details":"ااا","orderType":"books","languages":["es"],"country":"EG","region":"BNS","regionOther":"","address":"اا","phone":"ي","amount":999.99,"notes":"","date":"2026-11-10","agent":""}');
INSERT INTO "crm_records" VALUES('7694523a6668254ed68e06efdb0d969c','product','{"id":"7694523a6668254ed68e06efdb0d969c","kind":"product","name":"كورس اللغة الإيطالية A1","agent":"","role":"sales","enabled":false,"stage":"جديد","source":"الموقع الإلكتروني","type":"كورس مسجل","value":650,"date":"2026-11-02","time":"10:00","language":"الإيطالية","created":"2026-11-02"}');
CREATE TABLE `crm_work_presence` (
	`id` text PRIMARY KEY NOT NULL,
	`email` text NOT NULL,
	`name` text NOT NULL,
	`started` text NOT NULL,
	`seen` text NOT NULL,
	`ended` text
);
INSERT INTO "crm_work_presence" VALUES('00d91a1f-e10a-4bae-bc5c-f48f0ad11e0e','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T03:25:23.776Z','2026-11-10T03:25:32.941Z',NULL);
INSERT INTO "crm_work_presence" VALUES('042bd8c0-37e1-4253-a8e8-22224505d773','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-11T13:06:36.711Z','2026-11-11T13:07:30.299Z',NULL);
INSERT INTO "crm_work_presence" VALUES('0576254c-d8b6-4c74-8eba-3538a0267a72','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T03:11:52.397Z','2026-11-10T03:11:59.863Z',NULL);
INSERT INTO "crm_work_presence" VALUES('06456851-0ea3-4967-a0f7-eae1c090d1b3','jonexr3@outlook.com','AccountHub','2026-11-10T02:25:03.391Z','2026-11-10T02:25:03.391Z',NULL);
INSERT INTO "crm_work_presence" VALUES('0bad0118-a31d-4802-b486-605627645128','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T02:54:35.540Z','2026-11-10T02:58:41.807Z',NULL);
INSERT INTO "crm_work_presence" VALUES('111f576b-9434-472a-a155-e04cac1007a8','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T02:54:33.031Z','2026-11-10T02:54:33.031Z',NULL);
INSERT INTO "crm_work_presence" VALUES('14fe5cbc-743c-462a-b301-261a69488a0a','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T12:45:06.020Z','2026-11-10T12:45:06.020Z',NULL);
INSERT INTO "crm_work_presence" VALUES('21d65277-2029-456e-98f2-a30b390c0f50','jonexr3@outlook.com','AccountHub','2026-11-10T03:05:25.917Z','2026-11-10T03:05:25.917Z',NULL);
INSERT INTO "crm_work_presence" VALUES('2691f098-57f4-4373-96f1-0e33ec922889','jonexr3@outlook.com','AccountHub','2026-11-10T02:25:16.191Z','2026-11-10T02:25:16.191Z',NULL);
INSERT INTO "crm_work_presence" VALUES('29ada761-1cab-4b0d-a37f-4e2c34dd0978','jonexr3@outlook.com','AccountHub','2026-11-10T02:53:14.175Z','2026-11-10T02:53:14.175Z',NULL);
INSERT INTO "crm_work_presence" VALUES('2c18c6be-d444-4a2f-a63c-6483d46d6927','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T03:19:15.305Z','2026-11-10T03:20:32.925Z',NULL);
INSERT INTO "crm_work_presence" VALUES('3047f348-e0f4-4776-a345-dd69be43fd99','jonexr3@outlook.com','AccountHub','2026-11-10T02:53:17.250Z','2026-11-10T02:53:17.250Z',NULL);
INSERT INTO "crm_work_presence" VALUES('3fbd52eb-b1a1-49c6-846d-c296acc29339','jonexr3@outlook.com','AccountHub','2026-11-10T02:53:06.349Z','2026-11-10T02:53:06.349Z',NULL);
INSERT INTO "crm_work_presence" VALUES('4c4cf494-be6d-4523-bf4c-1f932b89834e','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-11T13:15:29.561Z','2026-11-11T13:16:08.232Z',NULL);
INSERT INTO "crm_work_presence" VALUES('563c5c1a-1150-417d-8642-de75ade23bb9','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T03:12:02.919Z','2026-11-10T03:13:10.409Z',NULL);
INSERT INTO "crm_work_presence" VALUES('57a92355-fa45-408a-a026-1a9f1465a122','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T02:44:31.674Z','2026-11-10T02:44:36.206Z',NULL);
INSERT INTO "crm_work_presence" VALUES('702d681a-5450-48c4-9a90-f81ab232a37f','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-11T12:53:19.401Z','2026-11-11T13:00:46.473Z',NULL);
INSERT INTO "crm_work_presence" VALUES('71892b20-a6c0-453c-89d3-0039675431cb','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-11T13:32:12.884Z','2026-11-11T13:33:27.740Z',NULL);
INSERT INTO "crm_work_presence" VALUES('737d66b5-3bc6-4308-bd58-4c0d2baf7fe6','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T12:58:40.873Z','2026-11-10T13:07:43.088Z',NULL);
INSERT INTO "crm_work_presence" VALUES('8a50d9f9-4dcf-497d-87bf-0293f7de4764','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-11T13:36:00.919Z','2026-11-11T13:36:16.523Z',NULL);
INSERT INTO "crm_work_presence" VALUES('8b6af741-d5eb-4283-b4af-fc052daaf8f7','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T12:27:12.181Z','2026-11-10T12:41:12.122Z',NULL);
INSERT INTO "crm_work_presence" VALUES('94969727-85f8-47c3-a43b-8c9f45865112','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T02:39:19.899Z','2026-11-10T02:40:31.398Z',NULL);
INSERT INTO "crm_work_presence" VALUES('949e7e10-3277-4854-8e4b-eb81725d889e','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-11T12:13:01.865Z','2026-11-11T12:26:31.572Z',NULL);
INSERT INTO "crm_work_presence" VALUES('9c550cf2-6e9d-4e51-b013-a5a759c949f9','jonexr3@outlook.com','AccountHub','2026-11-10T03:01:58.219Z','2026-11-10T03:01:58.219Z',NULL);
INSERT INTO "crm_work_presence" VALUES('a079e5ad-fba1-4774-8c2a-64bc0a3a6a1b','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-11T13:18:14.249Z','2026-11-11T13:18:27.065Z',NULL);
INSERT INTO "crm_work_presence" VALUES('a3297442-1928-42b7-8dc5-a54bf9494a3f','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T03:02:06.651Z','2026-11-10T03:03:30.256Z',NULL);
INSERT INTO "crm_work_presence" VALUES('bdd9d63a-eee2-41f3-b063-cf012749e195','jonexr3@outlook.com','AccountHub','2026-11-10T02:25:32.280Z','2026-11-10T02:25:32.280Z',NULL);
INSERT INTO "crm_work_presence" VALUES('c8d42a1d-9280-4e72-8a44-b8a7dd2065c7','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T02:44:46.585Z','2026-11-10T02:45:09.824Z',NULL);
INSERT INTO "crm_work_presence" VALUES('ca855914-d27e-4508-be29-e451a2176c5b','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-11T13:13:04.015Z','2026-11-11T13:13:04.015Z',NULL);
INSERT INTO "crm_work_presence" VALUES('cc32d6e6-0000-4dcc-8a3f-c9f27add4ebf','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T03:22:12.422Z','2026-11-10T03:22:32.990Z',NULL);
INSERT INTO "crm_work_presence" VALUES('cfbfd594-019e-44fc-a7ac-1fd0900f34a0','jonexr3@outlook.com','AccountHub','2026-11-10T02:54:28.326Z','2026-11-10T02:54:28.326Z',NULL);
INSERT INTO "crm_work_presence" VALUES('d1aa2a6e-a1e6-4a40-b8dd-72ae82d9f53b','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-11T12:26:40.626Z','2026-11-11T12:31:49.940Z',NULL);
INSERT INTO "crm_work_presence" VALUES('d643efb1-89a9-4f56-a5d3-90aadc73b314','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T02:49:04.629Z','2026-11-10T02:49:09.894Z',NULL);
INSERT INTO "crm_work_presence" VALUES('d95df5ce-106c-4ba2-ae1b-4867c5359357','jonexr3@outlook.com','AccountHub','2026-11-10T02:34:44.676Z','2026-11-10T02:34:44.676Z',NULL);
INSERT INTO "crm_work_presence" VALUES('de56feee-4200-406c-91ad-dab55879fe78','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-11T13:26:20.720Z','2026-11-11T13:30:13.689Z',NULL);
INSERT INTO "crm_work_presence" VALUES('e2954367-d5e5-4476-869f-f500f98ea5c5','jonexr3@outlook.com','AccountHub','2026-11-10T03:11:53.094Z','2026-11-10T03:11:53.094Z',NULL);
INSERT INTO "crm_work_presence" VALUES('ec185136-bf41-45ac-a392-c42531f45abc','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-11T13:21:03.339Z','2026-11-11T13:24:10.657Z',NULL);
INSERT INTO "crm_work_presence" VALUES('ed674e1c-13a0-40d0-a404-38227ce46b6f','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T03:01:58.464Z','2026-11-10T03:02:00.906Z',NULL);
INSERT INTO "crm_work_presence" VALUES('eec8e60b-d2d2-46ab-af64-d6e7bfbe696f','jonexr3@outlook.com','AccountHub','2026-11-10T02:44:32.089Z','2026-11-10T02:44:38.055Z',NULL);
INSERT INTO "crm_work_presence" VALUES('f157bb43-a74a-42d2-9f1c-b6303e9a8dd1','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-11T12:36:36.647Z','2026-11-11T12:36:36.647Z',NULL);
INSERT INTO "crm_work_presence" VALUES('ffb7e37b-80c5-48ce-9016-942e7a380a07','ahmed.lingovato2025@gmail.com','Ahmed SALEH','2026-11-10T02:34:57.055Z','2026-11-10T02:36:58.034Z',NULL);
CREATE UNIQUE INDEX `crm_attendance_open_key_unique` ON `crm_attendance` (`open_key`);
CREATE INDEX `crm_activity_email_at` ON `crm_activity` (`email`,`at`);
CREATE INDEX `crm_activity_at` ON `crm_activity` (`at`);
CREATE INDEX `crm_attendance_email_in` ON `crm_attendance` (`email`,`check_in`);
CREATE INDEX `crm_admissions_day` ON `crm_daily_admissions` (`day`);
CREATE UNIQUE INDEX `crm_book_stock_title_unique` ON `crm_book_stock` (`title`);
CREATE INDEX `crm_presence_seen` ON `crm_work_presence` (`seen`);
CREATE TRIGGER crm_stock_dispatch_insert AFTER INSERT ON crm_hr_records
WHEN NEW.kind='order' AND COALESCE(json_extract(NEW.data,'$.dispatched'),0)=1
BEGIN

 SELECT CASE WHEN EXISTS (
  SELECT 1 FROM json_each(NEW.data, '$.books') AS line
  LEFT JOIN crm_book_stock AS b ON b.id=json_extract(line.value,'$.bookId')
  WHERE b.id IS NULL OR b.enabled=0 OR b.quantity<json_extract(line.value,'$.quantity')
 ) THEN RAISE(ABORT,'STOCK_UNAVAILABLE') END;
 UPDATE crm_book_stock SET quantity=quantity-(
  SELECT json_extract(line.value,'$.quantity') FROM json_each(NEW.data,'$.books') AS line
  WHERE json_extract(line.value,'$.bookId')=crm_book_stock.id
 ),version=version+1 WHERE id IN (
  SELECT json_extract(value,'$.bookId') FROM json_each(NEW.data,'$.books')
 );

END;
CREATE TRIGGER crm_stock_dispatch_update AFTER UPDATE OF data ON crm_hr_records
WHEN NEW.kind='order' AND COALESCE(json_extract(NEW.data,'$.dispatched'),0)=1 AND COALESCE(json_extract(OLD.data,'$.dispatched'),0)=0
BEGIN

 SELECT CASE WHEN EXISTS (
  SELECT 1 FROM json_each(NEW.data, '$.books') AS line
  LEFT JOIN crm_book_stock AS b ON b.id=json_extract(line.value,'$.bookId')
  WHERE b.id IS NULL OR b.enabled=0 OR b.quantity<json_extract(line.value,'$.quantity')
 ) THEN RAISE(ABORT,'STOCK_UNAVAILABLE') END;
 UPDATE crm_book_stock SET quantity=quantity-(
  SELECT json_extract(line.value,'$.quantity') FROM json_each(NEW.data,'$.books') AS line
  WHERE json_extract(line.value,'$.bookId')=crm_book_stock.id
 ),version=version+1 WHERE id IN (
  SELECT json_extract(value,'$.bookId') FROM json_each(NEW.data,'$.books')
 );

END;
CREATE TRIGGER crm_stock_lock_dispatched_lines BEFORE UPDATE OF data ON crm_hr_records
WHEN OLD.kind='order' AND COALESCE(json_extract(OLD.data,'$.dispatched'),0)=1 AND json_extract(OLD.data,'$.books') IS NOT json_extract(NEW.data,'$.books')
BEGIN
 SELECT RAISE(ABORT,'STOCK_LOCKED');
END;
CREATE TRIGGER crm_stock_restore AFTER UPDATE OF data ON crm_hr_records
WHEN OLD.kind='order' AND COALESCE(json_extract(OLD.data,'$.dispatched'),0)=1 AND COALESCE(json_extract(NEW.data,'$.dispatched'),0)=0
BEGIN

 UPDATE crm_book_stock SET quantity=quantity+(
  SELECT json_extract(line.value,'$.quantity') FROM json_each(OLD.data,'$.books') AS line
  WHERE json_extract(line.value,'$.bookId')=crm_book_stock.id
 ),version=version+1 WHERE id IN (
  SELECT json_extract(value,'$.bookId') FROM json_each(OLD.data,'$.books')
 );

END;
COMMIT;