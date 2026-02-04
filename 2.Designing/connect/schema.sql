CREATE TABLE "users" (
    "id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "username" TEXT NOT NULL UNIQUE,
    "password" TEXT NOT NULL,
    PRIMARY KEY("id")
);

CREATE TABLE "schools" (
    "id" INTEGER,
    "name" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "year" INTEGER NOT NULL,
    "city" TEXT NOT NULL,
    "state" TEXT NOT NULL,
    "country" TEXT NOT NULL,
    PRIMARY KEY("id")
);

CREATE TABLE "companies" (
    "id" INTEGER,
    "name" TEXT NOT NULL,
    "industry" TEXT NOT NULL,
    "city" TEXT NOT NULL,
    "state" TEXT NOT NULL,
    "country" TEXT NOT NULL
);

CREATE TABLE "user_connections" (
    "user_1" INTEGER,
    "user_2" INTEGER,
    PRIMARY KEY("user_1", "user_2"),
    FOREIGN KEY("user_1") REFERENCES "users"("id"),
    FOREIGN KEY("user_2") REFERENCES "users"("id")
);

CREATE TABLE "school_connections" (
    "school_id" INTEGER,
    "user_id" INTEGER,
    "program" TEXT NOT NULL,
    "start_date" NUMERIC NOT NULL,
    "end_date" NUMERIC NOT NULL,
    FOREIGN KEY("school_id") REFERENCES "schools"("id"),
    FOREIGN KEY("user_id") REFERENCES "users"("id")
);

CREATE TABLE "company_connections" (
    "company_id" INTEGER,
    "user_id" INTEGER,
    "role" TEXT NOT NULL,
    "start_date" NUMERIC NOT NULL,
    "end_date" NUMERIC NOT NULL,
    FOREIGN KEY("company_id") REFERENCES "companies"("id"),
    FOREIGN KEY("user_id") REFERENCES "users"("id")
);
