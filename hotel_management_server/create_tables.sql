-- 创建用户表
CREATE TABLE IF NOT EXISTS "user" (
    "id" bigserial PRIMARY KEY,
    "username" text NOT NULL,
    "password" text NOT NULL,
    "realName" text NOT NULL,
    "phone" text NOT NULL,
    "email" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- 创建员工表
CREATE TABLE IF NOT EXISTS "employee" (
    "id" bigserial PRIMARY KEY,
    "username" text NOT NULL,
    "password" text NOT NULL,
    "realName" text NOT NULL,
    "phone" text NOT NULL,
    "email" text,
    "position" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- 创建客房类型表
CREATE TABLE IF NOT EXISTS "room_type" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "description" text,
    "price" double precision NOT NULL,
    "maxOccupancy" bigint NOT NULL,
    "area" double precision,
    "facilities" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- 创建客房表
CREATE TABLE IF NOT EXISTS "room" (
    "id" bigserial PRIMARY KEY,
    "roomNumber" text NOT NULL,
    "roomTypeId" bigint NOT NULL,
    "status" text NOT NULL,
    "floor" bigint,
    "description" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- 创建预订表
CREATE TABLE IF NOT EXISTS "reservation" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint,
    "roomId" bigint NOT NULL,
    "checkInDate" timestamp without time zone NOT NULL,
    "checkOutDate" timestamp without time zone NOT NULL,
    "status" text NOT NULL,
    "guestName" text NOT NULL,
    "guestPhone" text NOT NULL,
    "notes" text,
    "totalPrice" double precision NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- 创建入住表
CREATE TABLE IF NOT EXISTS "check_in" (
    "id" bigserial PRIMARY KEY,
    "reservationId" bigint NOT NULL,
    "roomId" bigint NOT NULL,
    "checkInTime" timestamp without time zone NOT NULL,
    "checkOutTime" timestamp without time zone,
    "status" text NOT NULL,
    "actualGuests" bigint NOT NULL,
    "notes" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- 创建酒店信息表
CREATE TABLE IF NOT EXISTS "hotel_info" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "address" text NOT NULL,
    "phone" text NOT NULL,
    "email" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

