-- CreateTable
CREATE TABLE `users` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(120) NOT NULL,
    `username` VARCHAR(80) NOT NULL,
    `email` VARCHAR(160) NULL,
    `passwordHash` VARCHAR(255) NOT NULL,
    `phone` VARCHAR(30) NOT NULL,
    `isDonor` BOOLEAN NOT NULL DEFAULT false,
    `bloodGroup` VARCHAR(5) NOT NULL,
    `city` VARCHAR(80) NOT NULL DEFAULT 'Lahore',
    `area` VARCHAR(160) NOT NULL DEFAULT 'Model Town & Surrounds',
    `shortArea` VARCHAR(80) NOT NULL DEFAULT 'Model Town',
    `donorIdCode` VARCHAR(24) NULL,
    `available` BOOLEAN NOT NULL DEFAULT false,
    `online` BOOLEAN NOT NULL DEFAULT true,
    `seenLabel` VARCHAR(60) NOT NULL DEFAULT 'Available Now',
    `replyLabel` VARCHAR(40) NOT NULL DEFAULT '< 15 mins',
    `lastConfirmedAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `lastAvailabilityUpdate` DATETIME(3) NULL,
    `deactivatedAt` DATETIME(3) NULL,
    `strictPhoneShielding` BOOLEAN NOT NULL DEFAULT true,
    `matchingRadiusKm` INTEGER NOT NULL DEFAULT 10,
    `safetyFlags` INTEGER NOT NULL DEFAULT 0,
    `restrictedUntil` DATETIME(3) NULL,
    `agreementAccepted` BOOLEAN NOT NULL DEFAULT false,
    `agreementVersion` VARCHAR(20) NULL,
    `agreementAcceptedAt` DATETIME(3) NULL,
    `ageVerified` BOOLEAN NOT NULL DEFAULT false,
    `ageVerifiedAt` DATETIME(3) NULL,
    `dateOfBirth` DATETIME(3) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `users_username_key`(`username`),
    UNIQUE INDEX `users_email_key`(`email`),
    UNIQUE INDEX `users_donorIdCode_key`(`donorIdCode`),
    INDEX `users_bloodGroup_available_idx`(`bloodGroup`, `available`),
    INDEX `users_city_idx`(`city`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `blood_requests` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `code` VARCHAR(24) NOT NULL,
    `requesterId` INTEGER NOT NULL,
    `bloodGroup` VARCHAR(5) NOT NULL,
    `hospital` VARCHAR(160) NOT NULL,
    `city` VARCHAR(80) NOT NULL DEFAULT 'Lahore',
    `area` VARCHAR(160) NOT NULL,
    `radius` INTEGER NOT NULL DEFAULT 10,
    `requiredDate` DATETIME(3) NOT NULL,
    `units` INTEGER NOT NULL DEFAULT 1,
    `urgency` ENUM('STANDARD', 'URGENT', 'EMERGENCY') NOT NULL DEFAULT 'URGENT',
    `contactPhone` VARCHAR(30) NOT NULL,
    `message` TEXT NULL,
    `status` ENUM('OPEN', 'CLOSED') NOT NULL DEFAULT 'OPEN',
    `closureReason` ENUM('FULFILLED', 'CANCELLED', 'EXPIRED') NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `blood_requests_code_key`(`code`),
    INDEX `blood_requests_status_bloodGroup_idx`(`status`, `bloodGroup`),
    INDEX `blood_requests_requesterId_idx`(`requesterId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `request_responses` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `requestId` INTEGER NOT NULL,
    `donorId` INTEGER NOT NULL,
    `donorResponse` ENUM('PENDING', 'ACCEPTED', 'DECLINED') NOT NULL DEFAULT 'PENDING',
    `requesterDecision` ENUM('NONE', 'APPROVED', 'REJECTED') NOT NULL DEFAULT 'NONE',
    `distanceKm` DOUBLE NULL,
    `respondedAt` DATETIME(3) NULL,
    `decidedAt` DATETIME(3) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `request_responses_donorId_donorResponse_idx`(`donorId`, `donorResponse`),
    UNIQUE INDEX `request_responses_requestId_donorId_key`(`requestId`, `donorId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `chat_invitations` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `senderId` INTEGER NOT NULL,
    `recipientId` INTEGER NOT NULL,
    `status` ENUM('PENDING', 'ACCEPTED', 'REJECTED', 'RESTRICTED') NOT NULL DEFAULT 'PENDING',
    `rejectedAt` DATETIME(3) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `chat_invitations_recipientId_status_idx`(`recipientId`, `status`),
    UNIQUE INDEX `chat_invitations_senderId_recipientId_key`(`senderId`, `recipientId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `conversations` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userAId` INTEGER NOT NULL,
    `userBId` INTEGER NOT NULL,
    `restrictedById` INTEGER NULL,
    `requiresReinvite` BOOLEAN NOT NULL DEFAULT false,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `conversations_userAId_idx`(`userAId`),
    INDEX `conversations_userBId_idx`(`userBId`),
    UNIQUE INDEX `conversations_userAId_userBId_key`(`userAId`, `userBId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `conversation_messages` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `conversationId` INTEGER NOT NULL,
    `senderId` INTEGER NOT NULL,
    `text` VARCHAR(1000) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `conversation_messages_conversationId_createdAt_idx`(`conversationId`, `createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `notifications` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userId` INTEGER NOT NULL,
    `type` VARCHAR(40) NOT NULL DEFAULT 'REQUEST_MATCH',
    `reference` VARCHAR(120) NOT NULL DEFAULT '',
    `title` VARCHAR(160) NOT NULL,
    `description` VARCHAR(255) NOT NULL,
    `route` VARCHAR(80) NOT NULL DEFAULT '/requests',
    `unread` BOOLEAN NOT NULL DEFAULT true,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `notifications_userId_unread_idx`(`userId`, `unread`),
    UNIQUE INDEX `notifications_userId_type_reference_key`(`userId`, `type`, `reference`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `safety_reports` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `targetUserId` INTEGER NOT NULL,
    `reporterId` INTEGER NOT NULL,
    `category` ENUM('FALSE_DONOR_INFO', 'HARASSMENT', 'INAPPROPRIATE_CONTENT', 'SUSPICIOUS_ACTIVITY') NOT NULL DEFAULT 'SUSPICIOUS_ACTIVITY',
    `reason` TEXT NOT NULL,
    `evidence` TEXT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `safety_reports_targetUserId_idx`(`targetUserId`),
    UNIQUE INDEX `safety_reports_targetUserId_reporterId_key`(`targetUserId`, `reporterId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `restriction_records` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userId` INTEGER NOT NULL,
    `reason` TEXT NOT NULL,
    `startsAt` DATETIME(3) NOT NULL,
    `expiresAt` DATETIME(3) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `restriction_records_userId_expiresAt_idx`(`userId`, `expiresAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `blood_requests` ADD CONSTRAINT `blood_requests_requesterId_fkey` FOREIGN KEY (`requesterId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `request_responses` ADD CONSTRAINT `request_responses_requestId_fkey` FOREIGN KEY (`requestId`) REFERENCES `blood_requests`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `request_responses` ADD CONSTRAINT `request_responses_donorId_fkey` FOREIGN KEY (`donorId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `chat_invitations` ADD CONSTRAINT `chat_invitations_senderId_fkey` FOREIGN KEY (`senderId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `chat_invitations` ADD CONSTRAINT `chat_invitations_recipientId_fkey` FOREIGN KEY (`recipientId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `conversations` ADD CONSTRAINT `conversations_userAId_fkey` FOREIGN KEY (`userAId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `conversations` ADD CONSTRAINT `conversations_userBId_fkey` FOREIGN KEY (`userBId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `conversations` ADD CONSTRAINT `conversations_restrictedById_fkey` FOREIGN KEY (`restrictedById`) REFERENCES `users`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `conversation_messages` ADD CONSTRAINT `conversation_messages_conversationId_fkey` FOREIGN KEY (`conversationId`) REFERENCES `conversations`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `conversation_messages` ADD CONSTRAINT `conversation_messages_senderId_fkey` FOREIGN KEY (`senderId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `notifications` ADD CONSTRAINT `notifications_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `safety_reports` ADD CONSTRAINT `safety_reports_targetUserId_fkey` FOREIGN KEY (`targetUserId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `safety_reports` ADD CONSTRAINT `safety_reports_reporterId_fkey` FOREIGN KEY (`reporterId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `restriction_records` ADD CONSTRAINT `restriction_records_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;
