CREATE TABLE Users (
    user_id         INT             IDENTITY(1,1)   NOT NULL,
    mobile          NVARCHAR(11)                    NOT NULL,
    full_name       NVARCHAR(100)                       NULL,
    email           NVARCHAR(100)                       NULL,
    password_hash   NVARCHAR(255)                   NOT NULL,
    profile_picture NVARCHAR(MAX)                       NULL,
    rating          DECIMAL(2,1)    DEFAULT 0.0     NOT NULL,
    is_verified     BIT             DEFAULT 0       NOT NULL,
    account_status  NVARCHAR(10)    DEFAULT 'active'NOT NULL,
    registered_at   DATETIME2       DEFAULT GETDATE()NOT NULL,
    last_login      DATETIME2                           NULL,

    CONSTRAINT PK_Users               PRIMARY KEY (user_id),
    CONSTRAINT UQ_Users_mobile        UNIQUE      (mobile),
    CONSTRAINT UQ_Users_email         UNIQUE      (email),
    CONSTRAINT CK_Users_rating        CHECK       (rating >= 0.0 AND rating <= 5.0),
    CONSTRAINT CK_Users_status        CHECK       (account_status IN ('active', 'blocked', 'inactive'))
);

-- =============================================
-- جدول 2: دسته‌بندی‌ها
-- =============================================
CREATE TABLE Categories (
    category_id     INT             IDENTITY(1,1)   NOT NULL,
    parent_id       INT                                 NULL,
    name            NVARCHAR(100)                   NOT NULL,
    slug            NVARCHAR(100)                   NOT NULL,
    level           TINYINT                         NOT NULL,
    icon            NVARCHAR(255)                       NULL,
    sort_order      INT             DEFAULT 0       NOT NULL,

    CONSTRAINT PK_Categories          PRIMARY KEY (category_id),
    CONSTRAINT UQ_Categories_slug     UNIQUE      (slug),
    CONSTRAINT FK_Categories_parent   FOREIGN KEY (parent_id)
                                      REFERENCES  Categories(category_id),
    CONSTRAINT CK_Categories_level    CHECK       (level IN (1, 2, 3))
);

-- =============================================
-- جدول 3: شهرها
-- =============================================
CREATE TABLE Cities (
    city_id         INT             IDENTITY(1,1)   NOT NULL,
    province_name   NVARCHAR(50)                    NOT NULL,
    city_name       NVARCHAR(50)                    NOT NULL,
    latitude        DECIMAL(10,8)                       NULL,
    longitude       DECIMAL(11,8)                       NULL,

    CONSTRAINT PK_Cities              PRIMARY KEY (city_id)
);