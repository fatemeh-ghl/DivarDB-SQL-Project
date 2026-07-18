

INSERT INTO ListingImages
(listing_id,file_path,sort_order)
VALUES
(1,'img/ap1.jpg',1),
(2,'img/iphone13.jpg',1),
(3,'img/s24.jpg',1),
(4,'img/villa1.jpg',1),
(5,'img/207.jpg',1),
(6,'img/santafe.jpg',1),
(7,'img/ap-rasht.jpg',1),
(8,'img/mobile.jpg',1),
(9,'img/villa-ahvaz.jpg',1),
(10,'img/ap-kerman.jpg',1);
GO

INSERT INTO Attributes
(
category_id,
attribute_name,
attribute_type,
is_required
)
VALUES
(2,N'متراژ','numeric',1),
(2,N'تعداد اتاق','numeric',1),
(5,N'برند','select',1),
(5,N'حافظه','numeric',1),
(8,N'سال ساخت','numeric',1),
(8,N'رنگ','text',0),
(3,N'استخر','boolean',0),
(3,N'تعداد طبقات','numeric',0),
(9,N'کارکرد','numeric',1),
(10,N'دو دیفرانسیل','boolean',0);
GO


INSERT INTO ListingAttributeValues
(listing_id,attribute_id,value)
VALUES
(1,1,'80'),
(1,2,'2'),
(2,3,'Apple'),
(2,4,'256'),
(4,7,'true'),
(5,5,'1401'),
(5,6,N'سفید'),
(6,10,'true'),
(7,1,'90'),
(9,8,'2');
GO

INSERT INTO Messages
(listing_id,sender_id,receiver_id,body)
VALUES
(1,2,1,N'سلام هنوز موجوده؟'),
(1,1,2,N'بله موجوده'),
(2,3,2,N'قیمت آخر؟'),
(2,2,3,N'توافقی'),
(4,5,4,N'بازدید امکان دارد؟'),
(5,6,5,N'بیمه دارد؟'),
(6,7,6,N'کارشناسی شده؟'),
(7,8,7,N'فروخته شده؟'),
(8,9,8,N'چند وقت کار کرده؟'),
(9,10,9,N'آدرس دقیق؟');
GO

INSERT INTO Bookmarks
(user_id,listing_id)
VALUES
(1,2),
(1,5),
(2,1),
(3,4),
(4,6),
(5,3),
(6,8),
(7,9),
(8,10),
(9,1);
GO

INSERT INTO Reports
(
reporter_user_id,
reported_listing_id,
reported_user_id,
reason,
description,
resolution_status
)
VALUES
(1,2,NULL,'spam',N'آگهی تکراری','pending'),
(2,3,NULL,'fraud',N'قیمت غیرواقعی','pending'),
(3,NULL,4,'inappropriate',N'رفتار نامناسب','resolved'),
(4,5,NULL,'duplicate',N'تکراری','pending'),
(5,6,NULL,'spam',N'اسپم','rejected'),
(6,NULL,7,'fraud',N'مشکوک','pending'),
(7,8,NULL,'duplicate',N'چند بار ثبت شده','resolved'),
(8,9,NULL,'inappropriate',N'محتوا نامناسب','pending'),
(9,NULL,10,'spam',N'پیام مزاحم','pending'),
(10,1,NULL,'fraud',N'اطلاعات اشتباه','pending');
GO
