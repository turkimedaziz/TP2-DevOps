
CREATE DATABASE IF NOT EXISTS gestion_projets CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gestion_projets;

CREATE TABLE IF NOT EXISTS Projet (
                                      id INT AUTO_INCREMENT PRIMARY KEY,
                                      nom_projet VARCHAR(200) NOT NULL,
    description TEXT,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    budget DECIMAL(15, 2) NOT NULL,
    responsable VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


INSERT INTO Projet (nom_projet, description, date_debut, date_fin, budget, responsable) VALUES
    ('Site Web E-commerce', 'Développement d\'une plateforme de vente en ligne', '2025-01-15', '2025-06-30', 75000.00, 'Marie Martin'),
('Application Mobile', 'Application de gestion de tâches pour iOS et Android', '2025-02-01', '2025-08-31', 120000.00, 'Ahmed Ben Ali'),
('Migration Cloud', 'Migration de l\'infrastructure vers AWS', '2025-03-01', '2025-12-31', 200000.00, 'Sophie Dubois');
SELECT * FROM Projet;