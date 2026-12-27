USE `lab_loan`;

INSERT INTO `members` (`staff_no`, `full_name`, `email`) VALUES
('STF001', 'Aisyah Rahman', 'aisyah@example.com'),
('STF002', 'Luqman Hakim', 'luqman@example.com'),
('STF003', 'Tan Mei Ling', 'meiling@example.com');

INSERT INTO `categories` (`category_name`) VALUES
('Laptop & Tablet'),
('Networking'),
('Audio Visual');

INSERT INTO `items` (`category_id`, `item_code`, `item_name`, `total_qty`, `available_qty`) VALUES
(1, 'ITM-001', 'ThinkPad E14', 5, 4),
(2, 'ITM-002', 'TP-Link Router', 3, 3),
(3, 'ITM-003', 'HDMI Projector', 2, 1);

INSERT INTO `loans` (`member_id`, `item_id`, `loan_date`, `due_date`, `return_date`, `status`) VALUES
(1, 1, '2026-12-20', '2026-12-27', NULL, 'borrowed'),
(2, 3, '2026-12-18', '2026-12-25', '2026-12-24', 'returned');