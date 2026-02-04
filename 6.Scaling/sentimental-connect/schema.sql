CREATE TABLE `users` (
    `id` INT AUTO_INCREMENT,
    `first_name` VARCHAR(32) NOT NULL,
    `last_name` VARCHAR(32) NOT NULL,
    `username` VARCHAR(32) NOT NULL UNIQUE,
    `password` VARCHAR(32) NOT NULL,
    PRIMARY KEY(`id`)
);

CREATE TABLE `schools` (
    `id` INT AUTO_INCREMENT,
    `name` VARCHAR(32) NOT NULL,
    `type` ENUM('Primary', 'Secondary', 'Higher Education') NOT NULL,
    `year` YEAR NOT NULL,
    `city` VARCHAR(32) NOT NULL,
    `state` VARCHAR(32) NOT NULL,
    `country` VARCHAR(32) NOT NULL,
    PRIMARY KEY(`id`)
);

CREATE TABLE `companies` (
    `id` INT AUTO_INCREMENT,
    `name` VARCHAR(32) NOT NULL,
    `industry` VARCHAR(32) NOT NULL,
    `city` VARCHAR(32) NOT NULL,
    `state` VARCHAR(32) NOT NULL,
    `country` VARCHAR(32) NOT NULL,
    PRIMARY KEY(`id`)
);

CREATE TABLE `user_connections` (
    `user_1` INT,
    `user_2` INT,
    PRIMARY KEY(`user_1`, `user_2`),
    FOREIGN KEY(`user_1`) REFERENCES `users`(`id`),
    FOREIGN KEY(`user_2`) REFERENCES `users`(`id`)
);

CREATE TABLE `school_connections` (
    `school_id` INT,
    `user_id` INT,
    `program` VARCHAR(64) NOT NULL,
    `start_date` DATE NOT NULL,
    `end_date` DATE NOT NULL,
    FOREIGN KEY(`school_id`) REFERENCES `schools`(`id`),
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`)
);

CREATE TABLE `company_connections` (
    `company_id` INT,
    `user_id` INT,
    `role` VARCHAR(64) NOT NULL,
    `start_date` DATE NOT NULL,
    `end_date` DATE NOT NULL,
    FOREIGN KEY(`company_id`) REFERENCES `companies`(`id`),
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`)
);
