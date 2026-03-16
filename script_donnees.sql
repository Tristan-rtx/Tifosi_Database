USE tifosi;

-- Marques
INSERT INTO marque (id_marque, nom_marque) VALUES 
(1, 'Coca-cola'), (2, 'Cristalline'), (3, 'Monster'), (4, 'Pepsico');

-- Boissons
INSERT INTO boisson (id_boisson, nom_boisson, id_marque) VALUES 
(1, 'Coca-cola zéro', 1), (2, 'Coca-cola original', 1), (3, 'Fanta citron', 1), 
(4, 'Fanta orange', 1), (5, 'Capri-sun', 1), (6, 'Pepsi', 4), 
(7, 'Pepsi Max Zéro', 4), (8, 'Lipton zéro citron', 4), (12, 'Eau de source', 2);

-- Ingrédients
INSERT INTO ingredient (id_ingredient, nom_ingredient) VALUES 
(1, 'Ail'), (5, 'Base Tomate'), (7, 'Champignon'), (9, 'Cresson'), (16, 'Olive noire'), (18, 'Parmesan'), (20, 'Poivre'), (22, 'Raclette'), (25, 'Mozarella');

-- Focaccias
INSERT INTO focaccia (id_focaccia, nom_focaccia, prix_focaccia) VALUES 
(1, 'Mozaccia', 9.80), (2, 'Gorgonzollaccia', 10.80), (3, 'Raclaccia', 8.90), (4, 'Emmentalaccia', 9.80);

-- Exemple de liaisons (Composition de la Raclaccia d'après votre fichier)
-- Raclaccia (ID 3) : Base tomate (5), raclette (22), cresson (9), ail (1), champignon (7), parmesan (18), poivre (20)
INSERT INTO comprendre (id_focaccia, id_ingredient) VALUES 
(3, 5), (3, 22), (3, 9), (3, 1), (3, 7), (3, 18), (3, 20);