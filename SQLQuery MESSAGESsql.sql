-- =============================================
-- جدول 8: پیام‌های خصوصی
-- =============================================
CREATE TABLE Messages (
    message_id      INT             IDENTITY(1,1)   NOT NULL,
    listing_id      INT                             NOT NULL,
    sender_id       INT                             NOT NULL,
    receiver_id     INT                             NOT NULL,
    body            NVARCHAR(MAX)                   NOT NULL,
    is_read         BIT             DEFAULT 0       NOT NULL,
    sent_at         DATETIME2       DEFAULT GETDATE()NOT NULL,

    CONSTRAINT PK_Messages            PRIMARY KEY (message_id),
    CONSTRAINT FK_Messages_listing    FOREIGN KEY (listing_id)
                                      REFERENCES  Listings(listing_id),
    CONSTRAINT FK_Messages_sender     FOREIGN KEY (sender_id)
                                      REFERENCES  Users(user_id),
    CONSTRAINT FK_Messages_receiver   FOREIGN KEY (receiver_id)
                                      REFERENCES  Users(user_id),
    CONSTRAINT CK_Messages_diff_users CHECK       (sender_id <> receiver_id)
);

CREATE INDEX IX_Messages_listing_sent ON Messages (listing_id, sent_at DESC);
CREATE INDEX IX_Messages_receiver     ON Messages (receiver_id, is_read);