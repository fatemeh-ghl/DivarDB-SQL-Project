-- =============================================
-- جدول 12: اعلان‌های هوشمند
-- =============================================
CREATE TABLE SmartNotifications (
    notification_id     INT             IDENTITY(1,1)       NOT NULL,
    user_id             INT                                 NOT NULL,
    source_listing_id   INT                                 NOT NULL,
    matched_listing_id  INT                                 NOT NULL,
    notification_type   NVARCHAR(20)                        NOT NULL,
    old_value           BIGINT                                  NULL,
    new_value           BIGINT                                  NULL,
    is_sent             BIT             DEFAULT 0           NOT NULL,
    created_at          DATETIME2       DEFAULT GETDATE()   NOT NULL,

    CONSTRAINT PK_SmartNotifications          PRIMARY KEY (notification_id),
    CONSTRAINT FK_SN_user                     FOREIGN KEY (user_id)
                                              REFERENCES  Users(user_id)
                                              ON DELETE CASCADE,
    CONSTRAINT FK_SN_source_listing           FOREIGN KEY (source_listing_id)
                                              REFERENCES  Listings(listing_id),
    CONSTRAINT FK_SN_matched_listing          FOREIGN KEY (matched_listing_id)
                                              REFERENCES  Listings(listing_id),
    CONSTRAINT CK_SN_notification_type        CHECK       (notification_type IN (
                                                  'price_change', 'status_sold'
                                              )),
    CONSTRAINT CK_SN_different_listings       CHECK       (source_listing_id <> matched_listing_id)
);

CREATE INDEX IX_SN_user_sent       ON SmartNotifications (user_id, is_sent, created_at DESC);
CREATE INDEX IX_SN_matched_listing ON SmartNotifications (matched_listing_id);

GO

-- =============================================
-- تشخیص تغییر قیمت یا وضعیت آگهی
-- و ثبت اعلان هوشمند برای کاربران واجد شرایط
-- =============================================
CREATE OR ALTER TRIGGER TR_Listings_SmartNotify
ON Listings
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- فقط اگر قیمت یا وضعیت تغییر کرده باشد
    IF NOT (UPDATE(price) OR UPDATE(status))
        RETURN;