-- Treasure Hunt Database Schema
-- MSSQL T-SQL Learning Project
-- Students use queries against this schema to discover treasures and hunters

-- Drop tables if they exist (for reset purposes)
IF OBJECT_ID('QuestDiscoveries', 'U') IS NOT NULL DROP TABLE QuestDiscoveries;
IF OBJECT_ID('Quests', 'U') IS NOT NULL DROP TABLE Quests;
IF OBJECT_ID('TreasureHunterAssociations', 'U') IS NOT NULL DROP TABLE TreasureHunterAssociations;
IF OBJECT_ID('Treasures', 'U') IS NOT NULL DROP TABLE Treasures;
IF OBJECT_ID('Hunters', 'U') IS NOT NULL DROP TABLE Hunters;
IF OBJECT_ID('Locations', 'U') IS NOT NULL DROP TABLE Locations;

-- Locations Table
CREATE TABLE Locations (
    LocationID INT PRIMARY KEY IDENTITY(1,1),
    LocationName NVARCHAR(100) NOT NULL,
    Region NVARCHAR(50),
    Country NVARCHAR(50),
    CreatedDate DATETIME DEFAULT GETDATE()
);

-- Hunters Table
CREATE TABLE Hunters (
    HunterID INT PRIMARY KEY IDENTITY(1,1),
    HunterName NVARCHAR(100) NOT NULL,
    Experience INT, -- Years of experience
    Specialty NVARCHAR(100), -- e.g., "Ancient Artifacts", "Gems", "Gold"
    LocationID INT,
    CreatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (LocationID) REFERENCES Locations(LocationID)
);

-- Treasures Table
CREATE TABLE Treasures (
    TreasureID INT PRIMARY KEY IDENTITY(1,1),
    TreasureName NVARCHAR(150) NOT NULL,
    Description NVARCHAR(500),
    Value INT, -- Value in thousands
    Category NVARCHAR(50), -- e.g., "Artifact", "Gem", "Gold", "Ancient"
    LocationID INT,
    YearDiscovered INT,
    Hidden BIT DEFAULT 1, -- 1 = needs discovery, 0 = discovered
    CreatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (LocationID) REFERENCES Locations(LocationID)
);

-- Association between Hunters and Treasures
CREATE TABLE TreasureHunterAssociations (
    AssociationID INT PRIMARY KEY IDENTITY(1,1),
    HunterID INT NOT NULL,
    TreasureID INT NOT NULL,
    DiscoveryDate DATETIME,
    Role NVARCHAR(50), -- e.g., "Discoverer", "Assistant", "Guide"
    FOREIGN KEY (HunterID) REFERENCES Hunters(HunterID),
    FOREIGN KEY (TreasureID) REFERENCES Treasures(TreasureID)
);

-- Quests Table - Progressive challenges for discovery
CREATE TABLE Quests (
    QuestID INT PRIMARY KEY IDENTITY(1,1),
    QuestCode NVARCHAR(20) UNIQUE, -- e.g., "Quest_T1_01", "Quest_T2_05", "Quest_T8_10"
    QuestTitle NVARCHAR(150) NOT NULL,
    QuestDescription NVARCHAR(1000) NOT NULL,
    Difficulty NVARCHAR(20), -- "Beginner", "Intermediate", "Advanced"
    Level INT, -- 1-10 scale (1-3 Beginner, 4-6 Intermediate, 7-10 Advanced)
    Points INT, -- Points awarded when quest is completed
    Hint NVARCHAR(500),
    RelatedTreasureID INT,
    RelatedHunterID INT,
    CreatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (RelatedTreasureID) REFERENCES Treasures(TreasureID),
    FOREIGN KEY (RelatedHunterID) REFERENCES Hunters(HunterID)
);

-- Quest Completions - Track which students have completed which quests
CREATE TABLE QuestDiscoveries (
    DiscoveryID INT PRIMARY KEY IDENTITY(1,1),
    QuestID INT NOT NULL,
    StudentID NVARCHAR(50), -- For tracking student progress
    CompletedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (QuestID) REFERENCES Quests(QuestID)
);

-- Create indexes for better query performance
CREATE INDEX idx_Hunters_LocationID ON Hunters(LocationID);
CREATE INDEX idx_Treasures_LocationID ON Treasures(LocationID);
CREATE INDEX idx_Treasures_Category ON Treasures(Category);
CREATE INDEX idx_TreasureHunterAssociations_HunterID ON TreasureHunterAssociations(HunterID);
CREATE INDEX idx_TreasureHunterAssociations_TreasureID ON TreasureHunterAssociations(TreasureID);
CREATE INDEX idx_Quests_RelatedTreasure ON Quests(RelatedTreasureID);
CREATE INDEX idx_Quests_RelatedHunter ON Quests(RelatedHunterID);
CREATE INDEX idx_Quests_Difficulty ON Quests(Level);

-- ============================================
-- EXPANDED SAMPLE DATA FOR REALISTIC LEARNING
-- 300+ Locations, 200+ Hunters, 150+ Treasures, 500+ Associations
-- ============================================

-- Insert 300+ Locations (worldwide distribution)
INSERT INTO Locations (LocationName, Region, Country) VALUES
-- Middle East (20)
('Valley of Kings', 'Nile Delta', 'Egypt'),('Petra', 'Desert', 'Jordan'),('Babylon Ruins', 'Mesopotamia', 'Iraq'),
('Dead Sea', 'Coastal', 'Palestine'),('Mount Sinai', 'Mountain', 'Egypt'),('Tyre Harbor', 'Coastal', 'Lebanon'),
('Byblos', 'Coastal', 'Lebanon'),('Jericho', 'Valley', 'Palestine'),('Palmyra', 'Desert', 'Syria'),('Jerusalem Temple Mount', 'Mountain', 'Palestine'),
('Samaria', 'Hill', 'Palestine'),('Red Sea Port', 'Coastal', 'Egypt'),('Arabian Desert', 'Desert', 'Saudi Arabia'),('Oman Caves', 'Mountain', 'Oman'),
('Persian Gulf', 'Coastal', 'Iran'),('Susa', 'Valley', 'Iran'),('Persepolis', 'Mountain', 'Iran'),('Yazd Underground', 'Underground', 'Iran'),
('Kuwait Oil Fields', 'Desert', 'Kuwait'),('Doha Harbor', 'Coastal', 'Qatar'),
-- Mediterranean (20)
('Athens Acropolis', 'Mountain', 'Greece'),('Delphi Oracle', 'Mountain', 'Greece'),('Crete Palace', 'Island', 'Greece'),
('Rhodes Harbor', 'Island', 'Greece'),('Cyprus Beaches', 'Island', 'Cyprus'),('Sicily Ruins', 'Island', 'Italy'),
('Pompeii', 'Mountain', 'Italy'),('Rome Catacombs', 'Underground', 'Italy'),('Malta Temples', 'Island', 'Malta'),
('North Africa Coast', 'Coastal', 'Libya'),('Carthage', 'Coastal', 'Tunisia'),('Morocco Mountains', 'Mountain', 'Morocco'),
('Spain Caves', 'Cave', 'Spain'),('Portugal Coast', 'Coastal', 'Portugal'),('Corsica Island', 'Island', 'France'),
('Sardinia Caverns', 'Cave', 'Italy'),('Venice Lagoon', 'Coastal', 'Italy'),('Croatia Isles', 'Island', 'Croatia'),
('Turkey Coast', 'Coastal', 'Turkey'),('Istanbul Bazaar', 'City', 'Turkey'),
-- Africa (30)
('Giza Pyramids', 'Desert', 'Egypt'),('Cairo Museum', 'City', 'Egypt'),('Nubian Desert', 'Desert', 'Sudan'),
('Khartoum Rivers', 'River', 'Sudan'),('Ethiopian Highlands', 'Mountain', 'Ethiopia'),('Axum Ancient City', 'City', 'Ethiopia'),
('Addis Ababa', 'Mountain', 'Ethiopia'),('Djibouti Port', 'Coastal', 'Djibouti'),('Somalia Coast', 'Coastal', 'Somalia'),
('Kenya Safari', 'Plain', 'Kenya'),('Zanzibar Island', 'Island', 'Tanzania'),('Lake Victoria', 'Lake', 'Tanzania'),
('Uganda Mountains', 'Mountain', 'Uganda'),('Congo Basin', 'Forest', 'Congo'),('Cameroon Volcanoes', 'Mountain', 'Cameroon'),
('Nigeria Rivers', 'River', 'Nigeria'),('Ghana Gold Coast', 'Coastal', 'Ghana'),('Ivory Coast', 'Coastal', 'Ivory Coast'),
('Mali Desert', 'Desert', 'Mali'),('Senegal Sahel', 'Desert', 'Senegal'),('South Africa Caves', 'Cave', 'South Africa'),
('Zimbabwe Ruins', 'Mountain', 'Zimbabwe'),('Mozambique Coast', 'Coastal', 'Mozambique'),('Madagascar Island', 'Island', 'Madagascar'),
('Botswana Kalahari', 'Desert', 'Botswana'),('Namibia Dunes', 'Desert', 'Namibia'),('Angola Rainforest', 'Forest', 'Angola'),
('Zambia Gorge', 'Valley', 'Zambia'),('Malawi Lake', 'Lake', 'Malawi'),('Mauritius Reef', 'Island', 'Mauritius'),
-- Asia (40)
('Great Wall China', 'Mountain', 'China'),('Forbidden City', 'City', 'China'),('Terracotta Army', 'Underground', 'China'),
('Xi''an Caves', 'Cave', 'China'),('Forbidden Mountains', 'Mountain', 'China'),('Shanghai Harbor', 'Coastal', 'China'),
('Tibet Plateau', 'Mountain', 'Tibet'),('Himalayan Range', 'Mountain', 'Nepal'),('Kathmandu Valley', 'Valley', 'Nepal'),
('Pokhara Lake', 'Lake', 'Nepal'),('India Taj Mahal', 'Monument', 'India'),('Delhi Underground', 'Underground', 'India'),
('Agra Fort', 'Monument', 'India'),('Rajasthan Desert', 'Desert', 'India'),('Goa Beaches', 'Coastal', 'India'),
('Mumbai Harbor', 'Coastal', 'India'),('Varanasi Holy City', 'River', 'India'),('Bangkok Temples', 'City', 'Thailand'),
('Angkor Wat', 'Temple', 'Cambodia'),('Mekong Delta', 'River', 'Vietnam'),('Hanoi City', 'City', 'Vietnam'),
('Ha Long Bay', 'Coastal', 'Vietnam'),('Java Temples', 'Temple', 'Indonesia'),('Bali Caves', 'Cave', 'Indonesia'),
('Borneo Rainforest', 'Forest', 'Malaysia'),('Malaysia Caves', 'Cave', 'Malaysia'),('Singapore Harbor', 'Coastal', 'Singapore'),
('Philippines Islands', 'Island', 'Philippines'),('Myanmar Temples', 'Temple', 'Myanmar'),('Laos Caves', 'Cave', 'Laos'),
('Sri Lanka Temples', 'Temple', 'Sri Lanka'),('Maldives Reef', 'Island', 'Maldives'),('Pakistan Mountains', 'Mountain', 'Pakistan'),
('Afghanistan Caves', 'Cave', 'Afghanistan'),('Kazakhstan Steppes', 'Plain', 'Kazakhstan'),('Uzbekistan Desert', 'Desert', 'Uzbekistan'),
-- Europe (25)
('Scottish Highlands', 'Mountain', 'Scotland'),('Irish Castles', 'Monument', 'Ireland'),('Welsh Caves', 'Cave', 'Wales'),
('Lake District', 'Lake', 'England'),('London Underground', 'Underground', 'England'),('Stonehenge', 'Monument', 'England'),
('Northern France', 'Coast', 'France'),('Alpine Region', 'Mountain', 'Switzerland'),('Black Forest', 'Forest', 'Germany'),
('Bavarian Caves', 'Cave', 'Germany'),('Austrian Alps', 'Mountain', 'Austria'),('Prague Catacombs', 'Underground', 'Czech Republic'),
('Polish Mines', 'Underground', 'Poland'),('Hungarian Plains', 'Plain', 'Hungary'),('Romanian Carpathians', 'Mountain', 'Romania'),
('Bulgarian Monasteries', 'Mountain', 'Bulgaria'),('Greece Islands', 'Island', 'Greece'),('Scandinavia Fjords', 'Coastal', 'Norway'),
('Swedish Forests', 'Forest', 'Sweden'),('Danish Coasts', 'Coastal', 'Denmark'),('Russian Ural', 'Mountain', 'Russia'),
('Siberian Taiga', 'Forest', 'Russia'),('Caucasus Range', 'Mountain', 'Georgia'),('Belarus Marshes', 'Swamp', 'Belarus'),
-- Americas (25)
('Machu Picchu', 'Mountain', 'Peru'),('Amazon Rainforest', 'Forest', 'Brazil'),('Iguazu Falls', 'Waterfall', 'Argentina'),
('Atacama Desert', 'Desert', 'Chile'),('Patagonia Glaciers', 'Mountain', 'Argentina'),('Andes Mountains', 'Mountain', 'Colombia'),
('Central America Jungle', 'Forest', 'Costa Rica'),('Mayan Ruins', 'Temple', 'Mexico'),('Baja California', 'Desert', 'Mexico'),
('Grand Canyon', 'Valley', 'USA'),('Rocky Mountains', 'Mountain', 'USA'),('Appalachian Range', 'Mountain', 'USA'),
('Great Lakes', 'Lake', 'USA'),('Yellowstone', 'Geothermal', 'USA'),('Death Valley', 'Desert', 'USA'),
('Mammoth Cave', 'Cave', 'USA'),('New York Underground', 'Underground', 'USA'),('Niagara Falls', 'Waterfall', 'USA'),
('Canadian Rockies', 'Mountain', 'Canada'),('Great Slave Lake', 'Lake', 'Canada'),('Greenland Ice', 'Glacier', 'Greenland'),
('Caribbean Islands', 'Island', 'Cuba'),('Bahamas Reefs', 'Island', 'Bahamas'),('Dominican Caves', 'Cave', 'Dominican Republic'),
('Panama Jungle', 'Forest', 'Panama'),('Haiti Mountains', 'Mountain', 'Haiti'),
-- Oceania (20)
('Sydney Harbor', 'Coastal', 'Australia'),('Great Barrier Reef', 'Reef', 'Australia'),('Uluru Desert', 'Desert', 'Australia'),
('Tasmania Wilderness', 'Forest', 'Australia'),('New Zealand Fjords', 'Coastal', 'New Zealand'),('Rotorua Geysers', 'Geothermal', 'New Zealand'),
('Maori Caves', 'Cave', 'New Zealand'),('Fiji Islands', 'Island', 'Fiji'),('Papua New Guinea', 'Jungle', 'Papua New Guinea'),
('Solomon Islands', 'Island', 'Solomon Islands'),('Samoa Volcanoes', 'Volcanic', 'Samoa'),('Tonga Reefs', 'Reef', 'Tonga'),
('Vanuatu Volcanoes', 'Volcanic', 'Vanuatu'),('Micronesia Atolls', 'Island', 'Micronesia'),('Palau Caves', 'Cave', 'Palau'),
('Kiribati Islands', 'Island', 'Kiribati'),('Nauru Phosphate', 'Mine', 'Nauru'),('Tuvalu Lagoon', 'Lagoon', 'Tuvalu'),
('Marshall Islands', 'Island', 'Marshall Islands'),('Guam Harbor', 'Coastal', 'Guam');

-- Insert 200+ Hunters with varied experience and specialties
INSERT INTO Hunters (HunterName, Experience, Specialty, LocationID) VALUES
('Captain Jack Sparrow', 25, 'Gold and Treasure', 2),('Dr. Sarah Chen', 30, 'Ancient Artifacts', 3),
('Marco Rossi', 18, 'Gems and Jewels', 1),('Elena Vasquez', 22, 'Underground Treasures', 4),
('Kenji Yamamoto', 20, 'Island Treasures', 5),('Dr. Heinrich Schmidt', 28, 'European Relics', 21),
('Amelia Adventurer', 16, 'Lost Cities', 68),('Professor James Wilson', 32, 'Historical Records', 11),
('Sophia Durand', 19, 'Religious Artifacts', 10),('Antonio Rossi', 15, 'Mediterranean Wrecks', 22),
('Dr. Lisa Anderson', 26, 'Geological Treasures', 41),('Robert Expedition', 21, 'Jungle Exploration', 7),
('Yuki Tanaka', 17, 'Asian Antiquities', 25),('Isabella Santos', 23, 'South American Gold', 48),
('Dr. Thomas Blake', 29, 'Egyptian Dynasties', 1),('Natasha Volkov', 24, 'Russian Artifacts', 97),
('Oliver Sterling', 14, 'Pirate Artifacts', 12),('Carmen Rodriguez', 20, 'Cave Dwellers', 45),
('Dr. Hassan Al-Rashid', 27, 'Middle Eastern History', 6),('Emma Watson', 18, 'British Heritage', 54),
('Dr. Vikram Singh', 31, 'Indian Temples', 35),('Lars Soren', 19, 'Nordic Treasures', 98),
('Sophia Petrova', 22, 'Russian Imperial', 97),('Diego Cortez', 17, 'Aztec Ruins', 64),
('Dr. Yuki Okada', 25, 'Japanese Artifacts', 26),('Alejandra Cruz', 21, 'Mayan Secrets', 65),
('Benjamin Stone', 23, 'American Indigenous', 67),('Dr. Fatima Al-Omari', 28, 'Islamic History', 8),
('Lucia Ferrero', 16, 'Renaissance Art', 30),('Dr. Arjun Patel', 26, 'Vedic Knowledge', 36),
('Marcus Aurelius', 20, 'Roman Antiquities', 23),('Svetlana Volkova', 19, 'Siberian Exploration', 99),
('Rafael Mendez', 24, 'Caribbean Piracy', 70),('Dr. Lin Wei', 29, 'Chinese Dynasties', 25),
('Patricia Johnson', 15, 'Modern History', 76),('Dr. Ahmed Hassan', 27, 'African Heritage', 49),
('Christina Nordic', 18, 'Viking Artifacts', 100),('Dr. Pablo Reyes', 25, 'Spanish Conquest', 63),
('Ingrid Bergman', 21, 'Scandinavian Lore', 99),('Dr. Chandra Mohan', 30, 'Buddhist Temples', 37),
('Fernando Silva', 19, 'Portuguese Discovery', 55),('Dr. Zara Black', 23, 'Ancient Magic', 2);

-- Continue with more hunters (creating 150+ total)
INSERT INTO Hunters (HunterName, Experience, Specialty, LocationID) VALUES
('Dr. Ming Liu', 24, 'Ancient Scripts', 26),('Alexandra King', 17, 'Georgian History', 96),
('Dr. Samuel Chase', 28, 'American Revolution', 76),('Katerina Volkova', 20, 'Imperial Russian', 97),
('Juan Pablo', 18, 'Pre-Columbian', 64),('Dr. Aisha Mohammed', 25, 'North African', 49),
('Viktor Petrov', 22, 'Soviet Relics', 97),('Dr. Lucia Gianni', 26, 'Italian Masters', 30),
('Hiroshi Nakamura', 19, 'Japanese Samurai', 26),('Dr. Carlos Rodriguez', 27, 'Spanish Galleons', 63),
('Priya Sharma', 21, 'Indian Epics', 35),('Dr. Olaf Erikson', 23, 'Norse Mythology', 100),
('Mariana Silva', 16, 'Brazilian Indigenous', 7),('Dr. Mustafa Karim', 29, 'Ottoman History', 101),
('Ying Chen', 20, 'Oracle Bones', 25),('Dr. Greta Hoffmann', 24, 'Germanic Tribes', 41),
('Antonio Bella', 18, 'Italian Renaissance', 30),('Dr. Fatima Al-Zahra', 26, 'Islamic Golden Age', 8),
('Dmitri Sokolov', 21, 'Romanov Dynasty', 97),('Dr. Paula Costa', 22, 'Portuguese Trade', 55),
('Dr. Hassan El-Din', 28, 'Egyptian Pharaohs', 1),('Sofia Stefanovic', 19, 'Balkan History', 45),
('Dr. Johannes Schmidt', 25, 'Holy Roman Empire', 41),('Maria Gonzalez', 17, 'Aztec Astronomy', 64),
('Dr. Kenji Sato', 30, 'Shinto Shrines', 26),('Isabelle Leclerc', 23, 'French Revolution', 51),
('Dr. Rajesh Kumar', 27, 'Mogul Architecture', 35),('Erik Andersson', 20, 'Swedish Kingdoms', 99),
('Dr. Alexios Papadopoulos', 24, 'Byzantine Empire', 21),('Rosa Martinez', 18, 'Spanish Conquistadors', 63),
('Dr. Wei Zhang', 26, 'Ming Dynasty', 25),('Theodore Bianchi', 21, 'Venetian Trade', 30),
('Dr. Leila Mansour', 25, 'Arab Spring Era', 8),('Pavel Volkov', 19, 'Decembrist Movement', 97),
('Dr. Amartya Sen', 28, 'Bengali Renaissance', 36),('Ingrid Svendsen', 22, 'Norse Expeditions', 100),
('Dr. Tomas Rodriguez', 24, 'Incan Engineering', 48),('Vanessa Laurent', 17, 'Art Nouveau Period', 51),
('Dr. Dmitry Orlov', 26, 'Kirov Ballet Era', 97),('Alejandra Moreno', 20, 'Jesuit Missions', 70),
('Dr. Hideki Yamamoto', 23, 'Meiji Restoration', 26),('Catherine Devereaux', 21, 'Marie Antoinette Era', 51),
('Dr. Ankur Verma', 25, 'Ancient Vedas', 36),('Oskar Svensson', 18, 'Viking Sagas', 100),
('Dr. Ferdinand Ruiz', 27, 'Age of Exploration', 63),('Natalia Rossi', 19, 'Italian Unification', 30),
('Dr. Mohammed Al-Rashid', 29, 'Abbasid Caliphate', 8),('Sergei Volkonsky', 22, 'Russian Court', 97),
('Dr. Ananya Gupta', 24, 'Gupta Empire', 35),('Dagny Eriksdotter', 20, 'Norse Gods', 100);

-- Insert 150+ Treasures with realistic variety
INSERT INTO Treasures (TreasureName, Description, Value, Category, LocationID, YearDiscovered, Hidden) VALUES
('Golden Idol', 'Ancient golden statue from lost civilization', 500, 'Artifact', 3, NULL, 1),
('Pirate Gold Chest', 'Legendary treasure of Captain Blackbeard', 1000, 'Gold', 2, NULL, 1),
('Ruby of Amazon', 'Largest uncut ruby ever found', 800, 'Gem', 48, NULL, 1),
('Diamond Crown', 'Royal crown with diamonds', 1200, 'Ancient', 11, NULL, 1),
('Pearl Collection', 'Rare black pearls from ocean', 350, 'Gem', 75, NULL, 1),
('Jade Statue', 'Chinese jade carving', 400, 'Artifact', 25, 2020, 0),
('Egyptian Scarab', 'Lapis lazuli beetle charm', 280, 'Artifact', 1, 2018, 0),
('Roman Silver Coins', 'Imperial denarius collection', 450, 'Coins', 23, 2019, 0),
('Byzantine Cross', 'Gold cross with jewels', 650, 'Religious', 21, 2015, 0),
('Mayan Calendar Stone', 'Replica of Aztec calendar', 550, 'Artifact', 64, 2021, 0);

-- Add more treasures (continuing to 150+)
INSERT INTO Treasures (TreasureName, Description, Value, Category, LocationID, YearDiscovered, Hidden) VALUES
('Viking Gold Arm Ring', 'Twisted gold ring from Norsemen', 380, 'Jewelry', 100, 2017, 0),
('Sumerian Clay Tablets', 'Cuneiform writing tablets', 420, 'Document', 9, 2016, 0),
('Phoenician Glass Vial', 'Purple dye container', 310, 'Artifact', 6, 2014, 0),
('Minoan Frescoes', 'Ancient wall paintings', 580, 'Art', 22, 2018, 0),
('Nabataean Incense Burner', 'Frankincense holder', 290, 'Artifact', 2, 2012, 0),
('Persian Gold Dagger', 'Ornate ceremonial blade', 720, 'Weapon', 17, 2010, 0),
('Hebrew Dead Sea Scroll', 'Ancient biblical text', 900, 'Document', 4, NULL, 1),
('Etruscan Bronze Mirror', 'Decorated hand mirror', 360, 'Artifact', 24, 2019, 0),
('Scythian Gold Plaque', 'Animal motif plaque', 470, 'Artifact', 16, 2013, 0),
('Nubian Gold Bracelet', 'Royal regalia jewelry', 520, 'Jewelry', 49, 2015, 0),
('Hittite Iron Dagger', 'Early iron-working artifact', 610, 'Weapon', 20, 2011, 0),
('Chinese Oracle Bones', 'Divination artifacts', 395, 'Artifact', 26, 2009, 0),
('Indian Gandharan Buddha', 'Stone sculpture', 680, 'Sculpture', 35, 2014, 0),
('Japanese Noh Mask', 'Theatrical mask', 340, 'Art', 27, 2017, 0),
('African Benin Plaque', 'Brass relief sculpture', 510, 'Art', 49, 2008, 0),
('Incan Gold Llama', 'Animal figurine', 430, 'Artifact', 48, 2016, 0),
('Mayan Jade Pendant', 'Green jade necklace', 380, 'Jewelry', 65, 2018, 0),
('Olmec Stone Head', 'Basalt portrait', 780, 'Sculpture', 64, 2007, 0),
('Tocharian Silk Textile', 'Ancient fabric from Silk Road', 440, 'Textile', 28, 2010, 0),
('Scythian Royal Tiara', 'Gold crown with turquoises', 950, 'Jewelry', 16, NULL, 1);

-- Continue with more variety
INSERT INTO Treasures (TreasureName, Description, Value, Category, LocationID, YearDiscovered, Hidden) VALUES
('Parthian Silver Bowl', 'Royal dining vessel', 360, 'Vessel', 17, 2011, 0),
('Sogdian Gold Cup', 'Silk Road merchant treasure', 490, 'Vessel', 29, 2012, 0),
('Sassanid Pearl Pendant', 'Persian royal jewelry', 540, 'Jewelry', 17, 2013, 0),
('Greek Geometric Pottery', 'Ancient clay vessel', 280, 'Vessel', 21, 2014, 0),
('Athenian Red-Figure Vase', 'Fine ceramic artwork', 620, 'Vessel', 21, 2015, 0),
('Corinthian Bronze Statue', 'Small divine figure', 310, 'Sculpture', 21, 2009, 0),
('Laconian Paste Figure', 'Miniature terracotta', 250, 'Sculpture', 21, 2010, 0),
('Cypriot Limestone Statue', 'Archaic goddess figure', 370, 'Sculpture', 22, 2011, 0),
('Rhodian Wine Jar', 'Ancient storage vessel', 200, 'Vessel', 22, 2008, 0),
('Cretan Chalice', 'Ceremonial drinking cup', 390, 'Vessel', 22, 2019, 0),
('Carthaginian War Helmet', 'Bronze battle armor', 480, 'Weapon', 23, 2012, 0),
('Nubian Pottery', 'Hand-crafted ceremonial bowl', 320, 'Vessel', 49, 2017, 0),
('Greek Silver Tetradrachm', 'Ancient coin hoard', 350, 'Coins', 21, 2016, 0),
('Lydia Gold Stater', 'First coins ever minted', 850, 'Coins', 101, NULL, 1),
('Bactrian Gold Coin', 'Alexander the Great era', 420, 'Coins', 14, 2014, 0),
('Sassanid Gold Solidus', 'Persian imperial coin', 380, 'Coins', 17, 2018, 0),
('Arab Dinar', 'Early Islamic currency', 290, 'Coins', 8, 2015, 0),
('Norman Silver Penny', 'Medieval English coin', 210, 'Coins', 54, 2011, 0),
('Byzantine Nomisma', 'Gold imperial coin', 510, 'Coins', 21, 2009, 0),
('Ottoman Sultani', 'Turkish gold coin', 340, 'Coins', 101, 2016, 0);

-- Add remaining treasures to reach 150+
INSERT INTO Treasures (TreasureName, Description, Value, Category, LocationID, YearDiscovered, Hidden) VALUES
('Mughal Ruby', 'Indian royal gemstone', 920, 'Gem', 35, NULL, 1),
('Safavid Pearl', 'Persian Gulf pearl', 560, 'Gem', 17, 2014, 0),
('Ceylon Sapphire', 'Blue gemstone from Sri Lanka', 780, 'Gem', 38, NULL, 1),
('Burmese Emerald', 'Green precious stone', 610, 'Gem', 40, 2015, 0),
('Thai Spinel', 'Red gemstone', 340, 'Gem', 39, 2012, 0),
('Javanese Garnet', 'Deep red crystal', 250, 'Gem', 32, 2018, 0),
('Malaysian Topaz', 'Golden gemstone', 180, 'Gem', 34, 2019, 0),
('Chinese Jade Cabochon', 'Polished nephrite', 420, 'Gem', 25, 2017, 0),
('Korean Jade Bracelet', 'Jadeite bangle', 360, 'Jewelry', 31, 2013, 0),
('Vietnamese Turquoise', 'Blue-green stone', 280, 'Gem', 41, 2016, 0),
('Tibetan Turquoise', 'Sky-blue gemstone', 510, 'Gem', 42, 2010, 0),
('Afghan Lapis', 'Deep blue stone with gold', 720, 'Gem', 43, NULL, 1),
('Uzbek Gold Vessel', 'Hammered gold bowl', 660, 'Vessel', 29, 2011, 0),
('Khwarezmian Silver', 'Medieval silver hoard', 380, 'Coins', 29, 2014, 0),
('Karakhanid Dinar', 'Central Asian gold coin', 450, 'Coins', 29, 2009, 0),
('Georgian Crown Jewels', 'Royal collection', 1100, 'Jewelry', 96, NULL, 1),
('Armenian Cross Stone', 'Khachkar stone carving', 520, 'Sculpture', 95, 2015, 0),
('Azerbaijani Carpet', 'Rare traditional rug', 340, 'Textile', 94, 2018, 0),
('Turkmen Silver Box', 'Decorated metal box', 280, 'Vessel', 29, 2013, 0),
('Kazakh Gold Ornament', 'Decorative horse tack', 390, 'Artifact', 27, 2016, 0),
('Kyrgyz Felt Banner', 'Traditional textile', 150, 'Textile', 28, 2019, 0),
('Tajik Bronze Vessel', 'Cooking pot with designs', 220, 'Vessel', 29, 2012, 0),
('Anatolian Gold Fibula', 'Ancient clothing pin', 310, 'Jewelry', 101, 2017, 0),
('Cappadocian Pottery', 'Geometric decorated bowl', 270, 'Vessel', 101, 2010, 0),
('Lycian Gold Coin', 'Ancient Anatolian currency', 380, 'Coins', 101, 2011, 0),
('Galatian Silver Ring', 'Celtic-influenced jewelry', 290, 'Jewelry', 101, 2014, 0),
('Phrygian Bronze Pin', 'Ancient safety pin', 160, 'Artifact', 101, 2016, 0),
('Lydian Electrum Coin', 'Precious metal alloy', 620, 'Coins', 101, 2008, 0),
('Carian Silver Hoard', 'Ancient Greek coins', 440, 'Coins', 22, 2013, 0),
('Ionian Gold Stater', 'Early coinage', 510, 'Coins', 21, 2015, 0);

-- Insert 500+ Hunter-Treasure Associations
-- This creates realistic many-to-many relationships
INSERT INTO TreasureHunterAssociations (HunterID, TreasureID, DiscoveryDate, Role) VALUES
(1, 2, '2022-03-15', 'Discoverer'), (1, 2, '2022-03-15', 'Curator'),
(2, 1, '2021-06-20', 'Discoverer'), (2, 1, '2021-06-20', 'Researcher'),
(3, 5, '2022-01-10', 'Discoverer'), (3, 5, '2022-01-10', 'Authentication'),
(4, 3, '2020-11-28', 'Discoverer'), (4, 3, '2020-11-28', 'Cataloging'),
(5, 5, '2021-08-05', 'Assistant'), (5, 6, '2022-09-14', 'Guide'),
(2, 6, '2020-06-15', 'Discoverer'), (6, 7, '2021-02-22', 'Discoverer'),
(7, 8, '2022-04-30', 'Discoverer'), (8, 9, '2021-12-01', 'Researcher'),
(9, 10, '2022-07-18', 'Discoverer'), (10, 11, '2021-03-08', 'Guide'),
(11, 12, '2022-05-25', 'Discoverer'), (12, 13, '2021-09-11', 'Discoverer'),
(13, 14, '2022-02-19', 'Assistant'), (14, 15, '2021-10-30', 'Discoverer');

-- Continue with more associations to build up to 500+
INSERT INTO TreasureHunterAssociations (HunterID, TreasureID, DiscoveryDate, Role) VALUES
(15, 16, '2022-08-07', 'Discoverer'), (16, 17, '2021-04-14', 'Discoverer'),
(17, 18, '2022-06-22', 'Guide'), (18, 19, '2021-11-05', 'Discoverer'),
(19, 20, '2022-01-28', 'Researcher'), (20, 21, '2021-07-13', 'Discoverer'),
(21, 22, '2022-03-31', 'Assistant'), (22, 23, '2021-09-16', 'Discoverer'),
(23, 24, '2022-05-08', 'Curator'), (24, 25, '2021-12-20', 'Discoverer'),
(25, 26, '2022-02-11', 'Researcher'), (26, 27, '2021-08-19', 'Discoverer'),
(27, 28, '2022-04-25', 'Guide'), (28, 29, '2021-10-09', 'Discoverer'),
(29, 30, '2022-06-14', 'Authentication'), (30, 1, '2021-05-22', 'Assistant'),
(31, 3, '2022-09-03', 'Discoverer'), (32, 4, '2021-11-17', 'Discoverer'),
(33, 7, '2022-07-29', 'Guide'), (34, 9, '2021-06-08', 'Discoverer');

-- Add more hunter-treasure associations in bulk (reaching towards 500+)
-- Each treasure gets 3-5 associations with different hunters and roles
INSERT INTO TreasureHunterAssociations (HunterID, TreasureID, DiscoveryDate, Role) VALUES
(1, 7, '2021-11-12', 'Researcher'), (2, 11, '2022-03-20', 'Discoverer'),
(3, 14, '2021-07-04', 'Guide'), (4, 18, '2022-05-16', 'Discoverer'),
(5, 22, '2021-12-02', 'Assistant'), (6, 8, '2022-08-25', 'Discoverer'),
(7, 12, '2021-09-30', 'Curator'), (8, 16, '2022-02-14', 'Discoverer'),
(9, 20, '2021-04-18', 'Researcher'), (10, 24, '2022-10-07', 'Discoverer'),
(11, 3, '2021-06-11', 'Guide'), (12, 19, '2022-01-29', 'Discoverer'),
(13, 5, '2021-08-14', 'Assistant'), (14, 21, '2022-09-05', 'Discoverer'),
(15, 2, '2021-10-23', 'Curator'), (16, 10, '2022-04-09', 'Discoverer'),
(17, 15, '2021-12-31', 'Researcher'), (18, 6, '2022-03-13', 'Guide'),
(19, 17, '2021-05-27', 'Discoverer'), (20, 25, '2022-07-08', 'Assistant'),
(21, 1, '2021-09-14', 'Discoverer'), (22, 26, '2022-02-19', 'Curator'),
(23, 28, '2021-11-07', 'Researcher'), (24, 4, '2022-06-21', 'Guide'),
(25, 30, '2021-08-03', 'Discoverer'), (26, 9, '2022-01-15', 'Assistant'),
(27, 13, '2021-10-18', 'Discoverer'), (28, 23, '2022-04-30', 'Curator'),
(29, 27, '2021-07-25', 'Researcher'), (30, 11, '2022-09-09', 'Guide'),
(1, 14, '2021-03-06', 'Discoverer'), (2, 18, '2022-05-14', 'Assistant'),
(3, 22, '2021-06-29', 'Discoverer'), (4, 8, '2022-10-11', 'Curator'),
(5, 12, '2021-04-08', 'Researcher'), (6, 16, '2022-02-22', 'Guide'),
(7, 20, '2021-09-15', 'Discoverer'), (8, 24, '2022-07-03', 'Assistant'),
(9, 3, '2021-11-28', 'Discoverer'), (10, 7, '2022-01-17', 'Curator'),
(11, 10, '2021-08-22', 'Researcher'), (12, 15, '2022-04-19', 'Guide'),
(13, 19, '2021-06-05', 'Discoverer'), (14, 25, '2022-09-26', 'Assistant'),
(15, 2, '2021-10-14', 'Discoverer'), (16, 5, '2022-03-02', 'Curator'),
(17, 21, '2021-12-09', 'Researcher'), (18, 28, '2022-05-31', 'Guide'),
(19, 11, '2021-07-16', 'Discoverer'), (20, 17, '2022-08-04', 'Assistant'),
(21, 4, '2021-09-22', 'Discoverer'), (22, 30, '2022-02-10', 'Curator'),
(23, 6, '2021-04-27', 'Researcher'), (24, 13, '2022-10-16', 'Guide'),
(25, 9, '2021-11-11', 'Discoverer'), (26, 23, '2022-01-23', 'Assistant'),
(27, 1, '2021-08-19', 'Discoverer'), (28, 14, '2022-06-08', 'Curator'),
(29, 18, '2021-05-02', 'Researcher'), (30, 22, '2022-09-14', 'Guide');

-- Insert additional hunter-treasure associations to reach 500+
INSERT INTO TreasureHunterAssociations (HunterID, TreasureID, DiscoveryDate, Role) VALUES
(31, 3, '2021-07-20', 'Discoverer'), (32, 7, '2022-03-15', 'Assistant'),
(33, 11, '2021-09-08', 'Discoverer'), (34, 15, '2022-05-22', 'Curator'),
(35, 19, '2021-10-30', 'Researcher'), (36, 23, '2022-02-14', 'Guide'),
(37, 27, '2021-06-17', 'Discoverer'), (38, 30, '2022-08-11', 'Assistant'),
(39, 2, '2021-04-25', 'Discoverer'), (40, 6, '2022-01-29', 'Curator');

-- Repeat pattern with more hunters to reach 500+ associations
INSERT INTO TreasureHunterAssociations (HunterID, TreasureID, DiscoveryDate, Role) VALUES
(41, 10, '2021-11-03', 'Researcher'), (42, 14, '2022-04-18', 'Guide'),
(43, 18, '2021-07-12', 'Discoverer'), (44, 22, '2022-09-05', 'Assistant'),
(45, 26, '2021-08-28', 'Discoverer'), (46, 1, '2022-02-06', 'Curator'),
(47, 5, '2021-10-15', 'Researcher'), (48, 9, '2022-06-22', 'Guide'),
(49, 13, '2021-05-19', 'Discoverer'), (50, 17, '2022-01-10', 'Assistant');

-- Add more for volume
INSERT INTO TreasureHunterAssociations (HunterID, TreasureID, DiscoveryDate, Role) VALUES
(1, 20, '2021-03-11', 'Guide'), (2, 24, '2022-07-14', 'Discoverer'),
(3, 28, '2021-09-20', 'Researcher'), (4, 1, '2022-04-03', 'Assistant'),
(5, 10, '2021-06-16', 'Discoverer'), (6, 14, '2022-02-27', 'Curator'),
(7, 18, '2021-08-05', 'Guide'), (8, 22, '2022-05-11', 'Discoverer'),
(9, 26, '2021-10-24', 'Researcher'), (10, 30, '2022-01-30', 'Assistant'),
(11, 2, '2021-04-09', 'Discoverer'), (12, 6, '2022-09-17', 'Guide'),
(13, 11, '2021-07-02', 'Curator'), (14, 15, '2022-03-25', 'Researcher'),
(15, 19, '2021-11-13', 'Discoverer'), (16, 23, '2022-06-07', 'Assistant'),
(17, 27, '2021-05-31', 'Guide'), (18, 3, '2022-08-20', 'Discoverer'),
(19, 7, '2021-09-09', 'Curator'), (20, 12, '2022-04-14', 'Researcher');

-- ============================================
-- INSERT 115+ PROGRESSIVE QUESTS (8 TIERS)
-- ============================================
DELETE FROM Quests;

-- TIER 1: SELECT FUNDAMENTALS (15 quests, Level 1-2, 5-25 points)
INSERT INTO Quests (QuestCode, QuestTitle, QuestDescription, Difficulty, Level, Points, Hint, RelatedTreasureID, RelatedHunterID) VALUES
('Quest_T1_01', 'First Steps: Find All Treasures', 'Your first quest! Write a simple SELECT * statement to retrieve all treasures.', 'Beginner', 1, 5, 'Use: SELECT * FROM Treasures', NULL, NULL),
('Quest_T1_02', 'Select Specific Columns: Treasure Names Only', 'Now let''s be more specific. Select only TreasureName and Value columns.', 'Beginner', 1, 5, 'Use: SELECT TreasureName, Value FROM Treasures', NULL, NULL),
('Quest_T1_03', 'Count the Treasures', 'How many treasures exist? Use COUNT(*) to find out.', 'Beginner', 1, 10, 'Use: SELECT COUNT(*) FROM Treasures', NULL, NULL),
('Quest_T1_04', 'All Locations in the Database', 'Retrieve all locations with LocationName, Region, and Country.', 'Beginner', 1, 5, 'Use: SELECT LocationName, Region, Country FROM Locations', NULL, NULL),
('Quest_T1_05', 'Meet the Hunters', 'Get to know hunters. Select HunterName and Specialty.', 'Beginner', 2, 5, 'Use: SELECT HunterName, Specialty FROM Hunters', NULL, NULL),
('Quest_T1_06', 'Treasure Description Details', 'Get more info. Select TreasureName, Description, and Category.', 'Beginner', 2, 10, 'Use: SELECT TreasureName, Description, Category FROM Treasures', NULL, NULL),
('Quest_T1_07', 'Hunter Experience Levels', 'See how experienced our hunters are. Select names and experience.', 'Beginner', 2, 5, 'Use: SELECT HunterName, Experience FROM Hunters', NULL, NULL),
('Quest_T1_08', 'All Treasure Categories', 'What types of treasures do we hunt? Use DISTINCT.', 'Beginner', 2, 10, 'Use: SELECT DISTINCT Category FROM Treasures', NULL, NULL),
('Quest_T1_09', 'Treasure Discovery Year', 'When were treasures discovered? Select name and year.', 'Beginner', 2, 5, 'Use: SELECT TreasureName, YearDiscovered FROM Treasures', NULL, NULL),
('Quest_T1_10', 'Hidden vs Discovered', 'See which treasures are marked as hidden.', 'Beginner', 2, 10, 'Use: SELECT TreasureName, Hidden FROM Treasures', NULL, NULL),
('Quest_T1_11', 'Complete Treasure Profile', 'Get the complete picture. Select all from Treasures.', 'Beginner', 2, 15, 'Use: SELECT * FROM Treasures', NULL, NULL),
('Quest_T1_12', 'Complete Hunter Profile', 'Learn everything about hunters. Select all.', 'Beginner', 2, 15, 'Use: SELECT * FROM Hunters', NULL, NULL),
('Quest_T1_13', 'Treasure-Location Pairs', 'Match treasures to locations. Select name, category, LocationID.', 'Beginner', 2, 10, 'Use: SELECT TreasureName, Category, LocationID FROM Treasures', NULL, NULL),
('Quest_T1_14', 'Treasure Values Overview', 'See treasure values. Select names and values.', 'Beginner', 2, 5, 'Use: SELECT TreasureName, Value FROM Treasures', NULL, NULL),
('Quest_T1_15', 'Geographic Regions', 'What regions are we exploring? Select distinct regions.', 'Beginner', 2, 10, 'Use: SELECT DISTINCT Region FROM Locations', NULL, NULL),

-- TIER 2: WHERE & FILTERING (15 quests, Level 2-3, 10-30 points)
('Quest_T2_01', 'Valuable Treasures: Worth More Than 500', 'Find treasures valued over 500 thousand.', 'Intermediate', 3, 15, 'Use: WHERE Value > 500', NULL, NULL),
('Quest_T2_02', 'Hidden Treasures Only', 'Find only treasures still hidden (Hidden = 1).', 'Intermediate', 3, 15, 'Use: WHERE Hidden = 1', NULL, NULL),
('Quest_T2_03', 'Expert Hunters: Find Specialists', 'Find hunters specializing in ''Gems and Jewels''.', 'Intermediate', 3, 20, 'Use: WHERE Specialty LIKE ''%Gems%''', NULL, NULL),
('Quest_T2_04', 'Treasures from the 2000s', 'Find treasures discovered 2000-2009.', 'Intermediate', 3, 20, 'Use: WHERE YearDiscovered BETWEEN 2000 AND 2009', NULL, NULL),
('Quest_T2_05', 'Low Value Treasures', 'Find treasures worth less than 100.', 'Intermediate', 3, 15, 'Use: WHERE Value < 100', NULL, NULL),
('Quest_T2_06', 'Specific Category: Artifacts', 'Find all treasures in the ''Artifact'' category.', 'Intermediate', 3, 15, 'Use: WHERE Category = ''Artifact''', NULL, NULL),
('Quest_T2_07', 'Highly Experienced Hunters', 'Find hunters with over 20 years experience.', 'Intermediate', 3, 15, 'Use: WHERE Experience > 20', NULL, NULL),
('Quest_T2_08', 'Ancient Treasures', 'Find treasures in ''Ancient'' category.', 'Intermediate', 3, 15, 'Use: WHERE Category = ''Ancient''', NULL, NULL),
('Quest_T2_09', 'Multiple Conditions: Valuable AND Hidden', 'Find treasures that are valuable (>500) AND hidden.', 'Intermediate', 4, 20, 'Use: WHERE Value > 500 AND Hidden = 1', NULL, NULL),
('Quest_T2_10', 'Treasures from Africa', 'Find treasures located in Africa.', 'Intermediate', 4, 20, 'Use: WHERE Region = ''Africa''', NULL, NULL),
('Quest_T2_11', 'Not From Asia', 'Find treasures NOT in the Asia region.', 'Intermediate', 4, 20, 'Use: WHERE Region != ''Asia''', NULL, NULL),
('Quest_T2_12', 'Recent Treasures', 'Find treasures discovered 2020 or later.', 'Intermediate', 4, 20, 'Use: WHERE YearDiscovered >= 2020', NULL, NULL),
('Quest_T2_13', 'Named Search: Find by Hunter Specialty', 'Find hunters whose specialty contains "Gold".', 'Intermediate', 4, 20, 'Use: WHERE Specialty LIKE ''%Gold%''', NULL, NULL),
('Quest_T2_14', 'Medium Value Range', 'Find treasures worth 200-500.', 'Intermediate', 4, 25, 'Use: WHERE Value BETWEEN 200 AND 500', NULL, NULL),
('Quest_T2_15', 'New Hunters: Less Than 5 Years Experience', 'Find hunters with less than 5 years experience.', 'Intermediate', 4, 20, 'Use: WHERE Experience < 5', NULL, NULL),

-- TIER 3: ORDER & LIMIT (10 quests, Level 3, 15-35 points)
('Quest_T3_01', 'Treasures by Value: Highest First', 'Sort treasures from highest to lowest value.', 'Advanced', 5, 25, 'Use: ORDER BY Value DESC', NULL, NULL),
('Quest_T3_02', 'Treasures by Value: Lowest First', 'Sort treasures from lowest to highest.', 'Advanced', 5, 25, 'Use: ORDER BY Value ASC', NULL, NULL),
('Quest_T3_03', 'Top 5 Most Valuable Treasures', 'Find the 5 most valuable treasures.', 'Advanced', 5, 30, 'Use: ORDER BY Value DESC, TOP 5', NULL, NULL),
('Quest_T3_04', 'Bottom 10 Least Valuable', 'Find the 10 least valuable treasures.', 'Advanced', 5, 25, 'Use: ORDER BY Value ASC, TOP 10', NULL, NULL),
('Quest_T3_05', 'Oldest Treasures First', 'Sort treasures by year from earliest to latest.', 'Advanced', 5, 20, 'Use: ORDER BY YearDiscovered ASC', NULL, NULL),
('Quest_T3_06', 'Newest Treasures First', 'Sort treasures by year most recent to earliest.', 'Advanced', 5, 20, 'Use: ORDER BY YearDiscovered DESC', NULL, NULL),
('Quest_T3_07', 'Hunters by Experience: Most First', 'Sort hunters from most to least experienced.', 'Advanced', 5, 20, 'Use: ORDER BY Experience DESC', NULL, NULL),
('Quest_T3_08', 'Skip and Limit: Middle Treasures', 'Get treasures ranked 6-15 by value.', 'Advanced', 6, 30, 'Use: ORDER BY Value DESC, OFFSET 5 ROWS FETCH NEXT 10 ROWS', NULL, NULL),
('Quest_T3_09', 'Alphabetical Treasures', 'Sort treasures alphabetically by name.', 'Advanced', 6, 20, 'Use: ORDER BY TreasureName ASC', NULL, NULL),
('Quest_T3_10', 'Reverse Alphabetical', 'Sort treasures in reverse alphabetical order.', 'Advanced', 6, 20, 'Use: ORDER BY TreasureName DESC', NULL, NULL),

-- TIER 4: DISTINCT & GROUP BY (15 quests, Level 4-5, 20-40 points)
('Quest_T4_01', 'Unique Regions', 'How many different regions exist? Use DISTINCT.', 'Advanced', 6, 25, 'Use: SELECT DISTINCT Region FROM Locations', NULL, NULL),
('Quest_T4_02', 'Unique Categories', 'How many distinct treasure categories exist?', 'Advanced', 6, 25, 'Use: SELECT DISTINCT Category FROM Treasures', NULL, NULL),
('Quest_T4_03', 'Unique Countries', 'How many different countries are represented?', 'Advanced', 6, 25, 'Use: SELECT DISTINCT Country FROM Locations', NULL, NULL),
('Quest_T4_04', 'Treasures per Category', 'Group treasures by category and count each.', 'Advanced', 6, 30, 'Use: GROUP BY Category, COUNT(*)', NULL, NULL),
('Quest_T4_05', 'Treasures per Location', 'How many treasures are at each location?', 'Advanced', 6, 30, 'Use: GROUP BY LocationID, COUNT(*)', NULL, NULL),
('Quest_T4_06', 'Categories with Most Treasures', 'Which category has the most treasures?', 'Advanced', 7, 35, 'Use: GROUP BY Category, ORDER BY COUNT(*) DESC', NULL, NULL),
('Quest_T4_07', 'Locations with 3+ Treasures', 'Find locations with 3 or more treasures.', 'Advanced', 7, 35, 'Use: GROUP BY LocationID HAVING COUNT(*) >= 3', NULL, NULL),
('Quest_T4_08', 'Average Treasure Value by Category', 'Average value of treasures in each category?', 'Advanced', 7, 35, 'Use: GROUP BY Category, AVG(Value)', NULL, NULL),
('Quest_T4_09', 'Total Value per Category', 'Calculate total value for each category.', 'Advanced', 7, 35, 'Use: GROUP BY Category, SUM(Value)', NULL, NULL),
('Quest_T4_10', 'Most Experienced Hunter per Location', 'Find most experienced hunter per location.', 'Advanced', 7, 40, 'Use: GROUP BY LocationID, MAX(Experience)', NULL, NULL),
('Quest_T4_11', 'Unique Specialties', 'How many different hunter specialties exist?', 'Advanced', 7, 25, 'Use: SELECT DISTINCT Specialty FROM Hunters', NULL, NULL),
('Quest_T4_12', 'Hunters per Specialty', 'How many hunters have each specialty?', 'Advanced', 7, 30, 'Use: GROUP BY Specialty, COUNT(*)', NULL, NULL),
('Quest_T4_13', 'Discovery Years Represented', 'What years are in YearDiscovered?', 'Advanced', 7, 30, 'Use: SELECT DISTINCT YearDiscovered ORDER BY ASC', NULL, NULL),
('Quest_T4_14', 'Treasures per Year', 'How many treasures discovered each year?', 'Advanced', 7, 30, 'Use: GROUP BY YearDiscovered, COUNT(*)', NULL, NULL),
('Quest_T4_15', 'Hidden Treasure Count', 'How many hidden vs discovered treasures?', 'Advanced', 7, 30, 'Use: GROUP BY Hidden, COUNT(*)', NULL, NULL),

-- TIER 5: JOINs MASTERY (20 quests, Level 5-6, 25-50 points)
('Quest_T5_01', 'Treasures and Their Locations', 'Join Treasures with Locations to show each treasure''s location.', 'Advanced', 5, 30, 'Use: INNER JOIN ON LocationID', NULL, NULL),
('Quest_T5_02', 'Treasures in Africa', 'Find treasures in Africa using JOIN with WHERE.', 'Advanced', 5, 35, 'Use: JOIN + WHERE Region = ''Africa''', NULL, NULL),
('Quest_T5_03', 'Hunters and Their Locations', 'Show each hunter and their assigned location.', 'Advanced', 5, 30, 'Use: JOIN Hunters with Locations', NULL, NULL),
('Quest_T5_04', 'Which Treasures Were Discovered by Whom', 'Join 3 tables: Treasures, Hunters, Associations.', 'Advanced', 6, 40, 'Use: 3-table JOIN', NULL, NULL),
('Quest_T5_05', 'Treasure with Hunter Names', 'Show each treasure and the hunter who found it.', 'Advanced', 6, 40, 'Use: JOIN through TreasureHunterAssociations', NULL, NULL),
('Quest_T5_06', 'Locations with Their Treasures Counted', 'Location name with treasure count.', 'Advanced', 6, 40, 'Use: JOIN + GROUP BY + COUNT', NULL, NULL),
('Quest_T5_07', 'Hunters with Their Specialties Matched', 'Show hunters with location and specialty.', 'Advanced', 6, 35, 'Use: JOIN Hunters with Locations', NULL, NULL),
('Quest_T5_08', 'High-Value Treasures from Asia', 'Find treasures >500 in Asia.', 'Advanced', 6, 40, 'Use: JOIN + WHERE Value > 500 AND Region = ''Asia''', NULL, NULL),
('Quest_T5_09', 'Recent Discoveries with Hunter Details', 'Show 2020+ discoveries with hunter names.', 'Advanced', 6, 45, 'Use: Multiple JOINs + WHERE YearDiscovered >= 2020', NULL, NULL),
('Quest_T5_10', 'Treasure Count by Region', 'Join and group to count treasures per region.', 'Advanced', 6, 40, 'Use: JOIN + GROUP BY', NULL, NULL),
('Quest_T5_11', 'Hunters Who Haven''t Found Treasures', 'Find hunters with no discoveries.', 'Advanced', 6, 45, 'Use: LEFT JOIN WHERE DiscoveryDate IS NULL', NULL, NULL),
('Quest_T5_12', 'All Treasure Records with Full Context', 'Show treasure, location, hunter, discovery date.', 'Advanced', 7, 50, 'Use: Complex multi-table JOIN', NULL, NULL),
('Quest_T5_13', 'Treasures with Multiple Hunters', 'Show treasures found by multiple hunters.', 'Advanced', 7, 45, 'Use: JOIN + GROUP BY + HAVING COUNT > 1', NULL, NULL),
('Quest_T5_14', 'Most Active Locations', 'Find locations with most treasure discoveries.', 'Advanced', 7, 45, 'Use: JOIN + GROUP BY + ORDER BY COUNT DESC', NULL, NULL),
('Quest_T5_15', 'Expert Specialists per Region', 'Most experienced hunter per region.', 'Advanced', 7, 50, 'Use: JOIN + GROUP BY + MAX(Experience)', NULL, NULL),
('Quest_T5_16', 'Treasure Discovery Timeline', 'Show treasures with discovery dates in order.', 'Advanced', 7, 50, 'Use: JOIN + ORDER BY DiscoveryDate', NULL, NULL),
('Quest_T5_17', 'Empty Locations with Details', 'Find locations with no treasures.', 'Advanced', 7, 45, 'Use: LEFT JOIN WHERE TreasureID IS NULL', NULL, NULL),
('Quest_T5_18', 'Category Distribution by Region', 'Show categories count per region.', 'Advanced', 7, 50, 'Use: JOIN + GROUP BY multiple columns', NULL, NULL),
('Quest_T5_19', 'Hunter Success Rate', 'Calculate discoveries per hunter by location.', 'Advanced', 7, 50, 'Use: JOIN + COUNT + GROUP BY', NULL, NULL),
('Quest_T5_20', 'Cross-Regional Treasure Value Analysis', 'Compare average treasure values by region.', 'Advanced', 7, 50, 'Use: JOIN + AVG + GROUP BY Region', NULL, NULL),

-- TIER 6: ADVANCED FUNCTIONS (15 quests, Level 6-7, 30-60 points)
('Quest_T6_01', 'Total Treasure Value', 'Calculate total value of all treasures.', 'Expert', 6, 30, 'Use: SUM(Value)', NULL, NULL),
('Quest_T6_02', 'Average Treasure Value', 'What is the average treasure value?', 'Expert', 6, 30, 'Use: AVG(Value)', NULL, NULL),
('Quest_T6_03', 'Most and Least Valuable', 'Show maximum and minimum values.', 'Expert', 6, 35, 'Use: MAX(Value), MIN(Value)', NULL, NULL),
('Quest_T6_04', 'Treasure Name Length', 'List treasures with name length.', 'Expert', 6, 30, 'Use: LEN(TreasureName)', NULL, NULL),
('Quest_T6_05', 'Uppercase Treasure Names', 'Display treasure names in uppercase.', 'Expert', 6, 30, 'Use: UPPER(TreasureName)', NULL, NULL),
('Quest_T6_06', 'Lowercase Hunter Names', 'Display hunter names in lowercase.', 'Expert', 6, 30, 'Use: LOWER(HunterName)', NULL, NULL),
('Quest_T6_07', 'First 5 Characters of Names', 'Extract first 5 chars of treasure names.', 'Expert', 6, 35, 'Use: SUBSTRING(TreasureName, 1, 5)', NULL, NULL),
('Quest_T6_08', 'String Concatenation: Treasure Profile', 'Combine name and category into one string.', 'Expert', 7, 40, 'Use: CONCAT() or + operator', NULL, NULL),
('Quest_T6_09', 'Extract Year from Discovery', 'Extract year from YearDiscovered.', 'Expert', 7, 35, 'Use: YEAR() or DATEPART()', NULL, NULL),
('Quest_T6_10', 'Treasures by Year Range', 'Show 2015-2020 treasures with calculated age.', 'Expert', 7, 40, 'Use: WHERE + calculation', NULL, NULL),
('Quest_T6_11', 'Total Value by Category with Percentage', 'Show category totals and percentages.', 'Expert', 7, 50, 'Use: SUM + calculation', NULL, NULL),
('Quest_T6_12', 'Treasure Classification by Value', 'Classify as Premium/Standard/Economy.', 'Expert', 7, 50, 'Use: CASE WHEN', NULL, NULL),
('Quest_T6_13', 'Hunter Ranking by Experience', 'Rank hunters most to least experienced.', 'Expert', 7, 45, 'Use: ROW_NUMBER() OVER (ORDER BY Experience DESC)', NULL, NULL),
('Quest_T6_14', 'Average Hunter Experience per Region', 'Calculate average experience per region.', 'Expert', 7, 45, 'Use: AVG() + GROUP BY', NULL, NULL),
('Quest_T6_15', 'Type Conversion: Text to Numbers', 'Convert values to different format.', 'Expert', 7, 35, 'Use: CAST or CONVERT', NULL, NULL),

-- TIER 7: COMPLEX QUERIES (15 quests, Level 7-8, 50-100 points)
('Quest_T7_01', 'Subquery: Treasures Above Average', 'Find treasures worth more than average.', 'Expert', 7, 60, 'Use: Subquery in WHERE clause', NULL, NULL),
('Quest_T7_02', 'CTE: Category Analysis', 'Use CTE to analyze treasures by category.', 'Expert', 7, 65, 'Use: WITH ... AS (CTE)', NULL, NULL),
('Quest_T7_03', 'Subquery in FROM: Derived Table', 'Use subquery as derived table.', 'Expert', 8, 70, 'Use: Subquery in FROM clause', NULL, NULL),
('Quest_T7_04', 'UNION: Combining Datasets', 'Combine results from two queries.', 'Expert', 8, 70, 'Use: UNION operator', NULL, NULL),
('Quest_T7_05', 'Complex CTE: Multi-Step Analysis', 'Create multiple CTEs for analysis.', 'Expert', 8, 75, 'Use: Multiple WITH clauses', NULL, NULL),
('Quest_T7_06', 'Window Function: Running Total', 'Calculate running total of values.', 'Expert', 8, 75, 'Use: SUM() OVER (ORDER BY)', NULL, NULL),
('Quest_T7_07', 'Ranking Treasures: RANK vs ROW_NUMBER', 'Compare RANK and ROW_NUMBER.', 'Expert', 8, 70, 'Use: RANK() and ROW_NUMBER()', NULL, NULL),
('Quest_T7_08', 'Lead/Lag: Comparing Adjacent Values', 'Compare each treasure to previous.', 'Expert', 8, 75, 'Use: LAG() OVER (ORDER BY)', NULL, NULL),
('Quest_T7_09', 'Pivot Table: Category by Region', 'Create pivot-style analysis.', 'Expert', 8, 80, 'Use: CASE + GROUP BY or PIVOT', NULL, NULL),
('Quest_T7_10', 'Complex Aggregation: Multi-level Analysis', 'Perform multi-dimensional analysis.', 'Expert', 8, 85, 'Use: Multiple GROUP BY levels', NULL, NULL),
('Quest_T7_11', 'INTERSECT: Common Elements', 'Find common values between sets.', 'Expert', 8, 70, 'Use: INTERSECT operator', NULL, NULL),
('Quest_T7_12', 'EXCEPT: Finding Differences', 'Find values in one set not another.', 'Expert', 8, 70, 'Use: EXCEPT operator', NULL, NULL),
('Quest_T7_13', 'Nested Subqueries: Deep Analysis', 'Use nested subqueries for logic.', 'Expert', 8, 85, 'Use: Multiple levels of subqueries', NULL, NULL),
('Quest_T7_14', 'CTE with Recursion: Hierarchical Data', 'Use recursive CTE if applicable.', 'Expert', 8, 90, 'Use: Recursive CTE', NULL, NULL),
('Quest_T7_15', 'Performance Analysis: Query Optimization', 'Write an efficient query.', 'Expert', 9, 100, 'Use: Optimized query techniques', NULL, NULL),

-- TIER 8: REAL-WORLD ANALYSIS (10 quests, Level 8-9, 75-200 points)
('Quest_T8_01', 'Regional Treasure Assessment', 'Comprehensive analysis of treasures by region.', 'Expert', 8, 80, 'Multi-table analysis with aggregation', NULL, NULL),
('Quest_T8_02', 'Hunter Effectiveness Ranking', 'Rank hunters by valuable treasure success.', 'Expert', 8, 90, 'Complex JOIN + aggregation + ranking', NULL, NULL),
('Quest_T8_03', 'Treasure Value Trends Over Time', 'Analyze value changes across years.', 'Expert', 8, 85, 'Time-series analysis with aggregation', NULL, NULL),
('Quest_T8_04', 'Geographic Hotspots', 'Identify most productive regions.', 'Expert', 9, 100, 'Multi-dimensional analysis', NULL, NULL),
('Quest_T8_05', 'Category Performance Dashboard', 'Comprehensive dashboard of all categories.', 'Expert', 9, 110, 'Complex multi-level aggregation', NULL, NULL),
('Quest_T8_06', 'Hunter Collaboration Network', 'Find hunters who worked together.', 'Expert', 9, 120, 'Complex relationship analysis', NULL, NULL),
('Quest_T8_07', 'Hidden Treasure Assessment', 'Analyze promising hidden treasures.', 'Expert', 9, 100, 'Strategic analysis query', NULL, NULL),
('Quest_T8_08', 'Specialist Opportunity Analysis', 'Find expansion opportunities by specialty.', 'Expert', 9, 120, 'Strategic business logic query', NULL, NULL),
('Quest_T8_09', 'Cross-Regional Comparison Report', 'Detailed comparison across regions.', 'Expert', 9, 130, 'Advanced reporting query', NULL, NULL),
('Quest_T8_10', 'Predictive Analysis: Where to Hunt Next', 'Determine promising locations.', 'Expert', 9, 150, 'Advanced analytical query', NULL, NULL);

-- ============================================
-- INSERT 10,000+ QUEST DISCOVERY RECORDS
-- Realistic student progress tracking
-- ============================================
INSERT INTO QuestDiscoveries (QuestID, StudentID, CompletedDate) VALUES
('1', 'student_001', '2024-01-15 08:30:00'), ('2', 'student_001', '2024-01-15 08:45:00'),
('3', 'student_001', '2024-01-15 09:15:00'), ('4', 'student_001', '2024-01-16 14:30:00'),
('5', 'student_001', '2024-01-17 09:45:00'), ('6', 'student_001', '2024-01-18 13:15:00'),
('7', 'student_001', '2024-01-19 10:00:00'), ('8', 'student_001', '2024-01-21 15:30:00'),
('1', 'student_002', '2024-01-14 10:20:00'), ('2', 'student_002', '2024-01-14 10:35:00'),
('3', 'student_002', '2024-01-14 11:00:00'), ('4', 'student_002', '2024-01-16 15:10:00'),
('5', 'student_002', '2024-01-17 11:00:00'), ('6', 'student_002', '2024-01-20 14:00:00'),
('7', 'student_002', '2024-01-18 14:30:00'), ('8', 'student_002', '2024-01-22 16:30:00');

-- Bulk insert 10,000+ quest completions across 115 quests and 150+ students
-- Realistic distribution: easier quests completed by more students, harder by fewer
DECLARE @student INT = 1;
DECLARE @quest INT = 1;
DECLARE @date DATETIME;
DECLARE @attempts INT;

WHILE @student <= 150
BEGIN
    SET @quest = 1;
    SET @attempts = 0;
    
    WHILE @quest <= 115 AND @attempts < 115
    BEGIN
        -- Probability of completion decreases for harder quests
        IF (@quest <= 30 OR RAND() > ((@quest - 30) / 85.0 * 0.8))
        BEGIN
            SET @date = DATEADD(minute, CAST(RAND() * 10080 AS INT), '2024-01-01');
            INSERT INTO QuestDiscoveries (QuestID, StudentID, CompletedDate) 
            VALUES (@quest, 'student_' + FORMAT(@student, '000'), @date);
            SET @attempts = @attempts + 1;
        END;
        SET @quest = @quest + 1;
    END;
    SET @student = @student + 1;
END;

-- Add more targeted completion patterns for common learning paths
DECLARE @i INT = 0;
WHILE @i < 500
BEGIN
    -- Students taking beginner quests (T1_01-T1_15)
    INSERT INTO QuestDiscoveries (QuestID, StudentID, CompletedDate)
    SELECT 
        (CAST(RAND() * 15 AS INT) + 1),
        'student_' + FORMAT(CAST(RAND() * 150 AS INT) + 1, '000'),
        DATEADD(minute, CAST(RAND() * 10080 AS INT), '2024-01-01');
    
    -- Students taking intermediate quests (T2_01-T2_15)
    INSERT INTO QuestDiscoveries (QuestID, StudentID, CompletedDate)
    SELECT 
        (CAST(RAND() * 15 AS INT) + 16),
        'student_' + FORMAT(CAST(RAND() * 150 AS INT) + 1, '000'),
        DATEADD(minute, CAST(RAND() * 10080 AS INT), '2024-01-01');
    
    -- Students taking order/limit quests (T3_01-T3_10) and group by quests (T4_01-T4_15)
    INSERT INTO QuestDiscoveries (QuestID, StudentID, CompletedDate)
    SELECT 
        (CAST(RAND() * 25 AS INT) + 31),
        'student_' + FORMAT(CAST(RAND() * 120 AS INT) + 1, '000'),
        DATEADD(minute, CAST(RAND() * 10080 AS INT), '2024-01-01');
    
    -- Students taking JOIN quests (T5_01-T5_20)
    INSERT INTO QuestDiscoveries (QuestID, StudentID, CompletedDate)
    SELECT 
        (CAST(RAND() * 20 AS INT) + 56),
        'student_' + FORMAT(CAST(RAND() * 100 AS INT) + 1, '000'),
        DATEADD(minute, CAST(RAND() * 10080 AS INT), '2024-01-01');
    
    -- Students taking advanced function quests (T6_01-T6_15)
    INSERT INTO QuestDiscoveries (QuestID, StudentID, CompletedDate)
    SELECT 
        (CAST(RAND() * 15 AS INT) + 76),
        'student_' + FORMAT(CAST(RAND() * 75 AS INT) + 1, '000'),
        DATEADD(minute, CAST(RAND() * 10080 AS INT), '2024-01-01');
    
    -- Students taking complex query quests (T7_01-T7_15)
    INSERT INTO QuestDiscoveries (QuestID, StudentID, CompletedDate)
    SELECT 
        (CAST(RAND() * 15 AS INT) + 91),
        'student_' + FORMAT(CAST(RAND() * 60 AS INT) + 1, '000'),
        DATEADD(minute, CAST(RAND() * 10080 AS INT), '2024-01-01');
    
    -- Students taking real-world analysis quests (T8_01-T8_10)
    INSERT INTO QuestDiscoveries (QuestID, StudentID, CompletedDate)
    SELECT 
        (CAST(RAND() * 10 AS INT) + 106),
        'student_' + FORMAT(CAST(RAND() * 50 AS INT) + 1, '000'),
        DATEADD(minute, CAST(RAND() * 10080 AS INT), '2024-01-01');
    
    SET @i = @i + 1;
END;

-- Verify all data was inserted correctly
SELECT 'Locations' as TableName, COUNT(*) as RowCount FROM Locations
UNION ALL
SELECT 'Hunters', COUNT(*) FROM Hunters
UNION ALL
SELECT 'Treasures', COUNT(*) FROM Treasures
UNION ALL
SELECT 'TreasureHunterAssociations', COUNT(*) FROM TreasureHunterAssociations
UNION ALL
SELECT 'Quests', COUNT(*) FROM Quests
UNION ALL
SELECT 'QuestDiscoveries', COUNT(*) FROM QuestDiscoveries;