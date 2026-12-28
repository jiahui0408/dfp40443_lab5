USE `lab_loan`;

DELETE FROM `maintenance`;
DELETE FROM `loan_items`;
DELETE FROM `loans`;
DELETE FROM `equipment`;
DELETE FROM `categories`;

INSERT INTO `categories` (`id`, `name`) VALUES
  (1, 'Laptop & Tablet'),
  (2, 'Networking'),
  (3, 'Audio Visual');

INSERT INTO `equipment` (`id`, `category_id`, `code`, `name`, `quantity`, `status`) VALUES
  (1, 1, 'EQP-001', 'ThinkPad E14', 5, 'available'),
  (2, 2, 'EQP-002', 'TP-Link Router', 3, 'available'),
  (3, 3, 'EQP-003', 'HDMI Projector', 2, 'available');

INSERT INTO `loans` (`id`, `borrower_name`, `staff_no`, `loan_date`, `due_date`, `returned_at`, `status`) VALUES
  (1, 'Aisyah Rahman', 'STF001', '2026-12-20', '2026-12-27', NULL, 'borrowed'),
  (2, 'Luqman Hakim', 'STF002', '2026-12-18', '2026-12-25', '2026-12-25 14:30:00', 'returned');

INSERT INTO `loan_items` (`loan_id`, `equipment_id`, `quantity`) VALUES
  (1, 1, 1),
  (2, 3, 1);

INSERT INTO `maintenance` (`id`, `equipment_id`, `maintenance_date`, `issue_desc`, `cost`, `status`) VALUES
  (1, 1, '2026-12-10', 'Battery calibration and thermal paste check', 85.00, 'completed'),
  (2, 3, '2026-12-15', 'Lamp filter cleaning and lens alignment', 120.00, 'completed');