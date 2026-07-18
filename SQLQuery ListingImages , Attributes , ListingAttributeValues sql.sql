
-- =============================================
CREATE TABLE ListingImages (
    image_id        INT             IDENTITY(1,1)   NOT NULL,
    listing_id      INT                             NOT NULL,
    file_path       NVARCHAR(MAX)                   NOT NULL,
    sort_order      TINYINT         DEFAULT 0       NOT NULL,

    CONSTRAINT PK_ListingImages       PRIMARY KEY (image_id),
    CONSTRAINT FK_ListingImages_lst   FOREIGN KEY (listing_id)
                                      REFERENCES  Listings(listing_id)
                                      ON DELETE CASCADE
);

-- =============================================
-- جدول 6: ویژگی‌های پویا
-- =============================================
CREATE TABLE Attributes (
    attribute_id        INT             IDENTITY(1,1)   NOT NULL,
    category_id         INT                             NOT NULL,
    attribute_name      NVARCHAR(100)                   NOT NULL,
    attribute_type      NVARCHAR(20)                    NOT NULL,
    is_required         BIT             DEFAULT 0       NOT NULL,
    validation_rules    NVARCHAR(MAX)                       NULL,   -- JSON
    depends_on_id       INT                                 NULL,   -- خودارجاع
    depends_on_value    NVARCHAR(255)                       NULL,

    CONSTRAINT PK_Attributes              PRIMARY KEY (attribute_id),
    CONSTRAINT FK_Attributes_category     FOREIGN KEY (category_id)
                                          REFERENCES  Categories(category_id),
    CONSTRAINT FK_Attributes_parent       FOREIGN KEY (depends_on_id)
                                          REFERENCES  Attributes(attribute_id),
    CONSTRAINT CK_Attributes_type        CHECK       (attribute_type IN (
                                              'numeric', 'text', 'select',
                                              'multiselect', 'boolean', 'date'
                                          ))
);

-- =============================================
-- جدول 7: مقادیر ویژگی‌های آگهی
-- =============================================
CREATE TABLE ListingAttributeValues (
    id              INT             IDENTITY(1,1)   NOT NULL,
    listing_id      INT                             NOT NULL,
    attribute_id    INT                             NOT NULL,
    value           NVARCHAR(MAX)                       NULL,   -- JSON

    CONSTRAINT PK_ListingAttrVals         PRIMARY KEY (id),
    CONSTRAINT FK_LAV_listing             FOREIGN KEY (listing_id)
                                          REFERENCES  Listings(listing_id)
                                          ON DELETE CASCADE,
    CONSTRAINT FK_LAV_attribute           FOREIGN KEY (attribute_id)
                                          REFERENCES  Attributes(attribute_id),
    CONSTRAINT UQ_LAV_listing_attr        UNIQUE      (listing_id, attribute_id)
);