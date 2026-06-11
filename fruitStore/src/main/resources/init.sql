-- =============================================
-- FruitShop Database Init Script
-- =============================================

USE fruitshop;

-- 회원
CREATE TABLE IF NOT EXISTS user (
    user_id     CHAR(4)         NOT NULL,
    user_name   VARCHAR(15)     NOT NULL,
    email       VARCHAR(50)     NOT NULL UNIQUE,
    userpwd     VARCHAR(150)    NOT NULL,
    phone       VARCHAR(15),
    gender      INT,
    signout     TINYINT         NOT NULL DEFAULT 0,
    PRIMARY KEY (user_id)
);

-- 카테고리
CREATE TABLE IF NOT EXISTS product_category (
    category_id CHAR(5)         NOT NULL,
    name        VARCHAR(100)    NOT NULL,
    PRIMARY KEY (category_id)
);

-- 알러지
CREATE TABLE IF NOT EXISTS allergy (
    allergy_id  CHAR(4)         NOT NULL,
    name        VARCHAR(100)    NOT NULL,
    PRIMARY KEY (allergy_id)
);

-- 가게
CREATE TABLE IF NOT EXISTS store (
    store_id    CHAR(4)         NOT NULL,
    name        VARCHAR(100)    NOT NULL,
    address     TEXT,
    `desc`      TEXT,
    PRIMARY KEY (store_id)
);

-- 가게 이미지
CREATE TABLE IF NOT EXISTS store_image (
    product_image_id    CHAR(4)         NOT NULL,
    url                 VARCHAR(100)    NOT NULL,
    is_main             TINYINT(1)      NOT NULL DEFAULT 0,
    store_id            CHAR(4)         NOT NULL,
    PRIMARY KEY (product_image_id),
    FOREIGN KEY (store_id) REFERENCES store(store_id)
);

-- 상품
CREATE TABLE IF NOT EXISTS product (
    product_id  CHAR(4)         NOT NULL,
    name        VARCHAR(100)    NOT NULL,
    `desc`      TEXT,
    price       INT             NOT NULL,
    isSoldout   TINYINT         NOT NULL DEFAULT 0,
    category_id CHAR(5)         NOT NULL,
    store_id    CHAR(4)         NOT NULL,
    PRIMARY KEY (product_id),
    FOREIGN KEY (category_id) REFERENCES product_category(category_id),
    FOREIGN KEY (store_id)    REFERENCES store(store_id)
);

-- 상품 이미지
CREATE TABLE IF NOT EXISTS product_image (
    product_image_id    CHAR(4)         NOT NULL,
    url                 VARCHAR(100)    NOT NULL,
    is_main             TINYINT(1)      NOT NULL DEFAULT 0,
    product_id          CHAR(4)         NOT NULL,
    PRIMARY KEY (product_image_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

-- 상품 알러지 (중간 테이블)
CREATE TABLE IF NOT EXISTS product_allergy (
    product_id  CHAR(4)     NOT NULL,
    allergy_id  CHAR(4)     NOT NULL,
    PRIMARY KEY (product_id, allergy_id),
    FOREIGN KEY (product_id)  REFERENCES product(product_id),
    FOREIGN KEY (allergy_id)  REFERENCES allergy(allergy_id)
);

-- 주문
CREATE TABLE IF NOT EXISTS `order` (
    order_id        CHAR(4)         NOT NULL,
    user_id         CHAR(4)         NOT NULL,
    store_id        CHAR(4)         NOT NULL,
    total_amount    INT             NOT NULL,
    status          VARCHAR(20)     NOT NULL DEFAULT 'PENDING',
    created_at      DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (order_id),
    FOREIGN KEY (user_id)  REFERENCES user(user_id),
    FOREIGN KEY (store_id) REFERENCES store(store_id)
);

-- 주문 상세
CREATE TABLE IF NOT EXISTS order_detail (
    order_detail_id CHAR(4)     NOT NULL,
    price           INT         NOT NULL,
    count           INT         NOT NULL,
    order_id        CHAR(4)     NOT NULL,
    product_id      CHAR(4)     NOT NULL,
    PRIMARY KEY (order_detail_id),
    FOREIGN KEY (order_id)   REFERENCES `order`(order_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

-- 결제
CREATE TABLE IF NOT EXISTS payment (
    payment_id  CHAR(4)         NOT NULL,
    amount      INT             NOT NULL,
    createdAt   DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    user_id     CHAR(4)         NOT NULL,
    order_id    CHAR(4)         NOT NULL UNIQUE,
    pay_method  VARCHAR(50),
    impUid      VARCHAR(100),
    status      VARCHAR(20)     NOT NULL DEFAULT 'READY',
    PRIMARY KEY (payment_id),
    FOREIGN KEY (user_id)  REFERENCES user(user_id),
    FOREIGN KEY (order_id) REFERENCES `order`(order_id)
);
