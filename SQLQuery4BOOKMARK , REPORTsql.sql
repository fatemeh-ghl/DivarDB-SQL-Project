-- =============================================
CREATE TABLE Bookmarks (
    user_id         INT                             NOT NULL,
    listing_id      INT                             NOT NULL,
    saved_at        DATETIME2       DEFAULT GETDATE()NOT NULL,

    CONSTRAINT PK_Bookmarks           PRIMARY KEY (user_id, listing_id),
    CONSTRAINT FK_Bookmarks_user      FOREIGN KEY (user_id)
                                      REFERENCES  Users(user_id)
                                      ON DELETE CASCADE,
    CONSTRAINT FK_Bookmarks_listing   FOREIGN KEY (listing_id)
                                      REFERENCES  Listings(listing_id)
                                      ON DELETE CASCADE
);

-- =============================================
-- جدول 10: گزارش تخلفات
-- =============================================
CREATE TABLE Reports (
    report_id           INT             IDENTITY(1,1)   NOT NULL,
    reporter_user_id    INT                             NOT NULL,
    reported_listing_id INT                                 NULL,
    reported_user_id    INT                                 NULL,
    reason              NVARCHAR(20)                    NOT NULL,
    description         NVARCHAR(MAX)                       NULL,
    resolution_status   NVARCHAR(10)    DEFAULT 'pending'NOT NULL,
    reported_at         DATETIME2       DEFAULT GETDATE()NOT NULL,

    CONSTRAINT PK_Reports                 PRIMARY KEY (report_id),
    CONSTRAINT FK_Reports_reporter        FOREIGN KEY (reporter_user_id)
                                          REFERENCES  Users(user_id),
    CONSTRAINT FK_Reports_listing         FOREIGN KEY (reported_listing_id)
                                          REFERENCES  Listings(listing_id),
    CONSTRAINT FK_Reports_reported_user   FOREIGN KEY (reported_user_id)
                                          REFERENCES  Users(user_id),
    CONSTRAINT CK_Reports_reason          CHECK       (reason IN (
                                              'spam', 'fraud',
                                              'inappropriate', 'duplicate'
                                          )),
    CONSTRAINT CK_Reports_status          CHECK       (resolution_status IN (
                                              'pending', 'resolved', 'rejected'
                                          )),
    CONSTRAINT CK_Reports_target          CHECK       (
                                              reported_listing_id IS NOT NULL
                                              OR reported_user_id IS NOT NULL
                                          )
);