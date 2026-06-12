-- =====================================================
-- ЗВІТ ДО ПРАКТИЧНОЇ РОБОТИ №5
-- Проєктування та нормалізація бази даних блогу (3NF)
-- Виконав: студент групи (впишіть вашу групу сюди)
-- =====================================================

-- -----------------------------------------------------
-- 1. Створення таблиці авторів (Authors)
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `authors` (
    `id` INTEGER PRIMARY KEY AUTOINCREMENT,
    `name` VARCHAR(100) NOT NULL,
    `email` VARCHAR(150) NOT NULL UNIQUE,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------------
-- 2. Створення таблиці категорій (Categories & Subcategories)
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `categories` (
    `id` INTEGER PRIMARY KEY AUTOINCREMENT,
    `name` VARCHAR(100) NOT NULL,
    `slug` VARCHAR(100) NOT NULL UNIQUE,
    `parent_id` INTEGER DEFAULT NULL,
    FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL
);

-- -----------------------------------------------------
-- 3. Створення таблиці постів (Posts)
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `posts` (
    `id` INTEGER PRIMARY KEY AUTOINCREMENT,
    `category_id` INTEGER NOT NULL,
    `author_id` INTEGER NOT NULL,
    `title` VARCHAR(255) NOT NULL,
    `content` TEXT NOT NULL,
    `type` VARCHAR(20) NOT NULL CHECK(`type` IN ('article', 'video')),
    `reading_time` INT DEFAULT NULL,
    `video_url` VARCHAR(255) DEFAULT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
    FOREIGN KEY (`author_id`) REFERENCES `authors` (`id`) ON DELETE CASCADE
);

-- -----------------------------------------------------
-- 4. Створення індексів для оптимізації запитів
-- -----------------------------------------------------
CREATE INDEX IF NOT EXISTS `idx_posts_category` ON `posts` (`category_id`);
CREATE INDEX IF NOT EXISTS `idx_posts_author` ON `posts` (`author_id`);
CREATE INDEX IF NOT EXISTS `idx_categories_parent` ON `categories` (`parent_id`);


-- =====================================================
-- НАПОВНЕННЯ БАЗИ ДАНИХ ТЕСТОВИМИ ДАНИМИ (DML)
-- =====================================================

-- Наповнення авторів
INSERT INTO `authors` (`name`, `email`) VALUES
('Сабрія', 'sabriya@example.com'),
('Програміст А', 'student.a@example.com'),
('Адмін', 'admin@blog.com');

-- Наповнення дерева категорій та підкатегорій
INSERT INTO `categories` (`id`, `name`, `slug`, `parent_id`) VALUES
(1, 'Програмування', 'programming', NULL),
(2, 'Веб-дизайн', 'web-design', NULL),
(3, 'PHP', 'php', 1),
(4, 'Python', 'python', 1),
(5, 'Figma UI/UX', 'figma-ui-ux', 2);

-- Наповнення постів з попередніх практичних
INSERT INTO `posts` (`category_id`, `author_id`, `title`, `content`, `type`, `reading_time`, `video_url`) VALUES
(3, 1, 'Вступ до PHP 8', 'PHP 8 додає багато крутих штук, таких як JIT, match вирази та строгу типізацію типів.', 'article', 5, NULL),
(1, 3, 'Огляд Git та GitHub', 'У цьому відео ми розбираємося, як синхронізувати PyCharm з хмарою.', 'video', NULL, 'https://www.youtube.com/watch?v=dQw4w9WgXcQ'),
(3, 2, 'Уроки ООП на практиці', 'Класний гайд про інтерфейси, інкапсуляцію та магію поліморфізму в PHP.', 'article', 12, NULL);


-- =====================================================
-- ДЕМОНСТРАЦІЙНИЙ ЗАПИТ ДЛЯ ПЕРЕВІРКИ ЗВ'ЯЗКІВ (JOIN)
-- =====================================================
-- SELECT
--     p.title AS 'Назва поста',
--     p.type AS 'Тип матеріалу',
--     a.name AS 'Автор',
--     sub.name AS 'Підкатегорія',
--     parent.name AS 'Головна搬категорія'
-- FROM posts p
-- JOIN authors a ON p.author_id = a.id
-- JOIN categories sub ON p.category_id = sub.id
-- LEFT JOIN categories parent ON sub.parent_id = parent.id;