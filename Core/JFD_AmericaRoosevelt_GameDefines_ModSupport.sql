--=======================================================================================================================
-- Bingle's Civ IV Traits
--=======================================================================================================================
-- Leader_SharedTraits
------------------------------	
CREATE TABLE IF NOT EXISTS 
    Leader_SharedTraits (
    LeaderType          text    REFERENCES Leaders(Type)        default null,
    TraitOne            text    REFERENCES Policies(Type)       default null,
    TraitTwo            text    REFERENCES Policies(Type)       default null);
     
INSERT OR REPLACE INTO Leader_SharedTraits
            (LeaderType,				TraitOne,                  TraitTwo)
VALUES      ('LEADER_JFD_ROOSEVELT',	'POLICY_CHARISMATIC_X',		'POLICY_FINANCIAL_X');
------------------------------	
-- Leaders
------------------------------	
UPDATE Leaders 
SET Description = (CASE WHEN EXISTS(SELECT Type FROM Policies WHERE Type = 'POLICY_PHILOSOPHICAL_X' )
	THEN 'Roosevelt [ICON_HAPPINESS_1][ICON_TRADE]'
	ELSE 'TXT_KEY_LEADER_JFD_ROOSEVELT' END) 
WHERE Type = 'LEADER_JFD_ROOSEVELT';

CREATE TRIGGER CivIVTraitsAmericaRoosevelt
AFTER INSERT ON Leaders WHEN 'ICON_CITY_STATE' = NEW.Type
BEGIN
	UPDATE Leaders 
	SET Description = (CASE WHEN EXISTS(SELECT Type FROM Policies WHERE Type = 'POLICY_PHILOSOPHICAL_X' )
		THEN 'Roosevelt [ICON_HAPPINESS_1][ICON_TRADE]]'
		ELSE 'TXT_KEY_LEADER_JFD_ROOSEVELT' END) 
	WHERE Type = 'LEADER_JFD_ROOSEVELT';
END;		
--==========================================================================================================================
-- BrutalSamurai's Ethnic Units/Gedemon's R.E.D.
--==========================================================================================================================
-- Civilizations
------------------------------	
UPDATE Civilizations 
SET ArtStyleSuffix = (CASE WHEN EXISTS(SELECT ArtStyleSuffix FROM Civilizations WHERE ArtStyleSuffix = '_AMERICA' )
	THEN '_AMERICA'
	ELSE '_EURO' END) 
WHERE Type = 'CIVILIZATION_JFD_AMERICA_ROOSEVELT';
--==========================================================================================================================
-- Gedemon's YnAEMP
--==========================================================================================================================
-- Civilizations_YagemStartPosition (Earth Giant)
------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilizations_YagemStartPosition(Type, X, Y, AltX, AltY);
INSERT INTO Civilizations_YagemStartPosition
			(Type,									X,	Y)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'),	X,	Y
FROM Civilizations_YagemStartPosition WHERE (Type = 'CIVILIZATION_AMERICA');
------------------------------------------------------------	
-- Civilizations_YahemStartPosition (Earth Huge)
------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilizations_YahemStartPosition(Type, X, Y, AltX, AltY);
INSERT INTO Civilizations_YahemStartPosition
			(Type,									X,	Y)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'),	X,	Y
FROM Civilizations_YahemStartPosition WHERE (Type = 'CIVILIZATION_AMERICA');
------------------------------------------------------------	
-- Civilizations_CordiformStartPosition (Earth Standard)
------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilizations_CordiformStartPosition(Type, X, Y, AltX, AltY);
INSERT INTO Civilizations_CordiformStartPosition
			(Type,									X,	Y)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'),	X,	Y
FROM Civilizations_CordiformStartPosition WHERE (Type = 'CIVILIZATION_AMERICA');
------------------------------------------------------------	
-- Civilizations_GreatestEarthStartPosition (Earth Greatest)
------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilizations_GreatestEarthStartPosition(Type, X, Y, AltX, AltY);
INSERT INTO Civilizations_GreatestEarthStartPosition
			(Type,									X,	Y)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'),	X,	Y
FROM Civilizations_GreatestEarthStartPosition WHERE (Type = 'CIVILIZATION_AMERICA');
------------------------------------------------------------	
-- Civilizations_NorthAtlanticStartPosition (North Atlantic)
------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilizations_NorthAtlanticStartPosition(Type, X, Y, AltX, AltY);
INSERT INTO Civilizations_NorthAtlanticStartPosition
			(Type,									X,	Y)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'),	X,	Y
FROM Civilizations_NorthAtlanticStartPosition WHERE (Type = 'CIVILIZATION_AMERICA');
------------------------------------------------------------	
-- Civilizations_AmericasStartPosition (Americas)
------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilizations_AmericasStartPosition(Type, X, Y, AltX, AltY);
INSERT INTO Civilizations_AmericasStartPosition
			(Type,									X,	Y)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'),	X,	Y
FROM Civilizations_AmericasStartPosition WHERE (Type = 'CIVILIZATION_AMERICA');
------------------------------------------------------------	
-- Civilizations_YagemRequestedResource (Earth Giant)
------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilizations_YagemRequestedResource(Type, Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4);
INSERT INTO Civilizations_YagemRequestedResource
			(Type, 									Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'),	Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4
FROM Civilizations_YagemRequestedResource WHERE (Type = 'CIVILIZATION_AMERICA');
------------------------------------------------------------	
-- Civilizations_YahemRequestedResource (Earth Huge)
------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilizations_YahemRequestedResource(Type, Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4);
INSERT INTO Civilizations_YahemRequestedResource
			(Type, 									Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'),	Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4
FROM Civilizations_YahemRequestedResource WHERE (Type = 'CIVILIZATION_AMERICA');
------------------------------------------------------------	
-- Civilizations_GreatestEarthRequestedResource (Earth Greatest)
------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilizations_GreatestEarthRequestedResource(Type, Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4);
INSERT INTO Civilizations_GreatestEarthRequestedResource
			(Type, 									Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'),	Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4
FROM Civilizations_GreatestEarthRequestedResource WHERE (Type = 'CIVILIZATION_AMERICA');
------------------------------------------------------------	
-- Civilizations_AmericasRequestedResource (Americas)
------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilizations_AmericasRequestedResource(Type, Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4);
INSERT INTO Civilizations_AmericasRequestedResource
			(Type, 									Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'),	Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4
FROM Civilizations_AmericasRequestedResource WHERE (Type = 'CIVILIZATION_AMERICA');
------------------------------------------------------------	
-- Civilizations_NorthAtlanticRequestedResource (North Atlantic)
------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilizations_NorthAtlanticRequestedResource(Type, Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4);
INSERT INTO Civilizations_NorthAtlanticRequestedResource
			(Type, 									Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'),	Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4
FROM Civilizations_NorthAtlanticRequestedResource WHERE (Type = 'CIVILIZATION_AMERICA');
--==========================================================================================================================
-- Hazel's Map Labels
--==========================================================================================================================
-- ML_CivCultures
------------------------------	
CREATE TABLE IF NOT EXISTS ML_CivCultures (ID INTEGER PRIMARY KEY AUTOINCREMENT, CivType TEXT, CultureType TEXT, CultureEra TEXT DEFAULT 'ANY');
INSERT INTO ML_CivCultures
			(CivType,								CultureType,		CultureEra)
VALUES		('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'BRITISH',			'ANY'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'FIRST_AMERICANS',	'ANY'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'SPANISH',			'MODERN');
--==========================================================================================================================
-- JFD's Cultural Diversity
--==========================================================================================================================
-- Civilization_JFD_CultureTypes
------------------------------	
CREATE TABLE IF NOT EXISTS 
Civilization_JFD_CultureTypes (
	CivilizationType 							text 	REFERENCES Civilizations(Type) 		default null,
	CultureType 								text										default null,
	SplashScreenTag								text										default	null,
	SoundtrackTag								text										default	null,
	UnitDialogueTag								text										default	null);

INSERT OR REPLACE INTO Civilization_JFD_CultureTypes
			(CivilizationType,						CultureType,		SplashScreenTag,	SoundtrackTag,	UnitDialogueTag) -- JJ: Added UnitDialogueTag
VALUES		('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'JFD_Colonial',		'JFD_Colonial',		'JFD_Colonial',	'AS2D_SOUND_JFD_AMERICAN');
------------------------------	
-- Civilizations
------------------------------	
UPDATE Civilizations 
SET SoundtrackTag = (CASE WHEN EXISTS(SELECT SoundtrackTag FROM Civilizations WHERE SoundtrackTag = 'JFD_Colonial' )
	THEN 'JFD_Colonial'
	ELSE 'America' END) 
WHERE Type = 'CIVILIZATION_JFD_AMERICA_ROOSEVELT';
--==========================================================================================================================
-- JFD's Exploration Continued Expanded
--==========================================================================================================================
-- Civilization_JFD_ColonialCityNames
------------------------------	
CREATE TABLE IF NOT EXISTS 
Civilization_JFD_ColonialCityNames (
	CivilizationType 							text 	REFERENCES Civilizations(Type) 		default null,
	ColonyName 									text										default null,
	LinguisticType								text										default	null,
	CultureType									text										default	null);

INSERT OR REPLACE INTO Civilization_JFD_ColonialCityNames
			(CivilizationType, 						ColonyName,										LinguisticType)
VALUES		('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	null,											'JFD_Germanic'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	null,											'JFD_Latinate'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'TXT_KEY_COLONY_NAME_JFD_AMERICA_ROOSEVELT_01',	null),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'TXT_KEY_COLONY_NAME_JFD_AMERICA_ROOSEVELT_02',	null),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'TXT_KEY_COLONY_NAME_JFD_AMERICA_ROOSEVELT_03',	null),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'TXT_KEY_COLONY_NAME_JFD_AMERICA_ROOSEVELT_04',	null),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'TXT_KEY_COLONY_NAME_JFD_AMERICA_ROOSEVELT_05',	null),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'TXT_KEY_COLONY_NAME_JFD_AMERICA_ROOSEVELT_06',	null),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'TXT_KEY_COLONY_NAME_JFD_AMERICA_ROOSEVELT_07',	null),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'TXT_KEY_COLONY_NAME_JFD_AMERICA_ROOSEVELT_08',	null),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'TXT_KEY_COLONY_NAME_JFD_AMERICA_ROOSEVELT_09',	null),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'TXT_KEY_COLONY_NAME_JFD_AMERICA_ROOSEVELT_10',	null),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'TXT_KEY_COLONY_NAME_JFD_AMERICA_ROOSEVELT_11',	null),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'TXT_KEY_COLONY_NAME_JFD_AMERICA_ROOSEVELT_12',	null);
------------------------------	
-- Civilization_JFD_RevolutionaryCivilizationsToSpawn
------------------------------	
CREATE TABLE IF NOT EXISTS 
Civilization_JFD_RevolutionaryCivilizationsToSpawn (
	CivilizationType 							text 	REFERENCES Civilizations(Type) 		default null,
	RevolutionaryCivilizationType 				text 	REFERENCES Civilizations(Type) 		default null);
	
INSERT INTO Civilization_JFD_RevolutionaryCivilizationsToSpawn
			(CivilizationType,						RevolutionaryCivilizationType)
VALUES		('CIVILIZATION_AMERICA',				'CIVILIZATION_JFD_AMERICA_ROOSEVELT'),
			('CIVILIZATION_ENGLAND',				'CIVILIZATION_JFD_AMERICA_ROOSEVELT'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT',	'CIVILIZATION_AMERICA');

INSERT INTO Civilization_JFD_RevolutionaryCivilizationsToSpawn
			(CivilizationType,						RevolutionaryCivilizationType)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'),	('CIVILIZATION_JFD_AMERICA_LINCOLN')
WHERE EXISTS (SELECT Type FROM Civilizations WHERE Type = 'CIVILIZATION_JFD_AMERICA_LINCOLN');

INSERT INTO Civilization_JFD_RevolutionaryCivilizationsToSpawn
			(CivilizationType,						RevolutionaryCivilizationType)
SELECT		('CIVILIZATION_JFD_GREAT_BRITAIN'),		('CIVILIZATION_JFD_AMERICA_ROOSEVELT')
WHERE EXISTS (SELECT Type FROM Civilizations WHERE Type = 'CIVILIZATION_JFD_GREAT_BRITAIN');

INSERT INTO Civilization_JFD_RevolutionaryCivilizationsToSpawn
			(CivilizationType,						RevolutionaryCivilizationType)
SELECT		('CIVILIZATION_JFD_AMERICA_HENRY'),		('CIVILIZATION_JFD_AMERICA_ROOSEVELT')
WHERE EXISTS (SELECT Type FROM Civilizations WHERE Type = 'CIVILIZATION_JFD_AMERICA_HENRY');
--==========================================================================================================================	
-- JFD's Piety & Prestige
--==========================================================================================================================			
-- Flavors
------------------------------	
INSERT OR REPLACE INTO Flavors 
			(Type)
VALUES		('FLAVOR_JFD_RELIGIOUS_INTOLERANCE');
------------------------------
-- Leader_Flavors
------------------------------
INSERT INTO Leader_Flavors
			(LeaderType,				FlavorType,								Flavor)
VALUES		('LEADER_JFD_ROOSEVELT',	'FLAVOR_JFD_RELIGIOUS_INTOLERANCE',		0);
--==========================================================================================================================
-- Sukritact's Decisions
--==========================================================================================================================
-- DecisionsAddin_Support
------------------------------
CREATE TABLE IF NOT EXISTS DecisionsAddin_Support(FileName);
INSERT INTO DecisionsAddin_Support (FileName) VALUES ('JFD_AmericaRoosevelt_Decisions.lua');
------------------------------
-- Policies
------------------------------
INSERT INTO Policies 
			(Type,									Description) 
VALUES		('POLICY_JFD_EMERGENCY_RELIEF_ADMIN',	'TXT_KEY_DECISIONS_JFD_AMERICA_ROOSEVELT_EMERGENCY_RELIEF_ADMINISTRATION'),
			('POLICY_JFD_ARSENAL_OF_DEMOCRACY',		'TXT_KEY_DECISIONS_JFD_AMERICA_ROOSEVELT_ARSENAL_OF_DEMOCRACY');
------------------------------
-- Policy_YieldModifiers
------------------------------
INSERT INTO Policy_YieldModifiers
			(PolicyType, 							YieldType, 		Yield)
VALUES		('POLICY_JFD_EMERGENCY_RELIEF_ADMIN', 	'YIELD_GOLD', 	10);
------------------------------
-- Policy_ImprovementYieldChanges -- JJ: Buff yields.
------------------------------
INSERT INTO Policy_ImprovementYieldChanges
			(PolicyType, 							ImprovementType, 					YieldType, 			Yield)
VALUES		('POLICY_JFD_ARSENAL_OF_DEMOCRACY', 	'IMPROVEMENT_MANUFACTORY', 			'YIELD_PRODUCTION', 3),
			('POLICY_JFD_EMERGENCY_RELIEF_ADMIN', 	'IMPROVEMENT_CUSTOMS_HOUSE', 		'YIELD_FOOD',		2),
			('POLICY_JFD_EMERGENCY_RELIEF_ADMIN', 	'IMPROVEMENT_CUSTOMS_HOUSE', 		'YIELD_GOLD',		2);
			-- IMPROVEMENT_CUSTOMS_HOUSE_VENICE rows removed: improvement no longer exists in VP (v17).
--==========================================================================================================================
-- Sukritact's Events
--==========================================================================================================================
-- EventsAddin_Support (DISABLED) (events do not use lua in VP)
------------------------------
--CREATE TABLE IF NOT EXISTS EventsAddin_Support(FileName);
--INSERT INTO EventsAddin_Support (FileName) VALUES ('JFD_AmericaRoosevelt_Events.lua');
--==========================================================================================================================
-- Tomatekh's Historical Religions
--==========================================================================================================================
-- Civilization_Religions
------------------------------
UPDATE Civilization_Religions 
SET ReligionType = 
( CASE WHEN EXISTS(SELECT Type FROM Religions WHERE Type = 'RELIGION_CHRISTIAN_ANGLICANISM' )
	THEN 'RELIGION_CHRISTIAN_ANGLICANISM'
	ELSE ( CASE WHEN EXISTS(SELECT Type FROM Religions WHERE Type = 'RELIGION_PROTESTANTISM' )
	THEN 'RELIGION_PROTESTANTISM'
	ELSE 'RELIGION_CHRISTIANITY' END ) END
) WHERE CivilizationType = 'CIVILIZATION_JFD_AMERICA_ROOSEVELT';

CREATE TRIGGER ReligionRoosevelt
AFTER INSERT ON Religions WHEN 'RELIGION_CHRISTIAN_ANGLICANISM' = NEW.Type
BEGIN
	UPDATE Civilization_Religions 
	SET ReligionType = 
	( CASE WHEN EXISTS(SELECT Type FROM Religions WHERE Type = 'RELIGION_CHRISTIAN_ANGLICANISM' )
		THEN 'RELIGION_CHRISTIAN_ANGLICANISM'
		ELSE ( CASE WHEN EXISTS(SELECT Type FROM Religions WHERE Type = 'RELIGION_PROTESTANTISM' )
		THEN 'RELIGION_PROTESTANTISM'
		ELSE 'RELIGION_CHRISTIANITY' END ) END
	) WHERE CivilizationType = 'CIVILIZATION_JFD_AMERICA_ROOSEVELT';
END;
--==========================================================================================================================
-- MORE UNIQUE COMPONENTS FOR VP (now integrated into Vox Populi)
--==========================================================================================================================
-- The standalone "More Unique Components for VP" mod is now blocked/integrated by VP (VP <Blocks> id 259c3593-...).
-- VP is a hard dependency that loads first, so America's 4UC kit always exists. The old EXISTS(UNIT_AMERICA_MONITOR)
-- guards and the load-order trigger are therefore removed, and Roosevelt's Hermitage wonder is remapped from the
-- obsolete BUILDING_MOMA to VP's current America Hermitage replacement, BUILDING_INDEPENDENCE_HALL.
--==========================================================================================================================
-- UNITS
--==========================================================================================================================
-- Units
--------------------------------
INSERT INTO Units
			(Class, 	Type, 				PrereqTech, GoodyHutUpgradeUnitClass, Combat, Cost, FaithCost, RequiresFaithPurchaseEnabled, Moves, CombatClass, Domain, DefaultUnitAI, Description, 				Civilopedia, 						Strategy, 								Help, 								Pillage, MilitarySupport, MilitaryProduction, IgnoreBuildingDefense, Mechanized, AirUnitCap, AdvancedStartCost, RangedCombatLimit, CombatLimit, XPValueAttack, XPValueDefense, UnitArtInfo, 				UnitFlagIconOffset, UnitFlagAtlas,					PortraitIndex, 	IconAtlas,								MoveRate, PurchaseCooldown, BaseLandAirDefense)
SELECT		Class,		'UNIT_JFD_SHERMAN',	PrereqTech, GoodyHutUpgradeUnitClass, Combat, Cost, FaithCost, RequiresFaithPurchaseEnabled, Moves, CombatClass, Domain, DefaultUnitAI, 'TXT_KEY_UNIT_JFD_SHERMAN',	'TXT_KEY_CIV5_JFD_SHERMAN_TEXT', 	'TXT_KEY_UNIT_JFD_SHERMAN_STRATEGY', 	'TXT_KEY_UNIT_HELP_JFD_SHERMAN',	Pillage, MilitarySupport, MilitaryProduction, IgnoreBuildingDefense, Mechanized, AirUnitCap, AdvancedStartCost, RangedCombatLimit, CombatLimit, XPValueAttack, XPValueDefense, 'ART_DEF_UNIT_JFD_SHERMAN', 	0,					'JFD_UNIT_FLAG_SHERMAN_ATLAS',	2, 				'JFD_AMERICA_ROOSEVELT_FOR_VP_ATLAS',	MoveRate, PurchaseCooldown, BaseLandAirDefense
FROM Units WHERE (Type = 'UNIT_TANK');
--------------------------------
-- UnitGameplay2DScripts
--------------------------------
INSERT INTO UnitGameplay2DScripts
		(UnitType,			SelectionSound, FirstSelectionSound)
SELECT	'UNIT_JFD_SHERMAN',	SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE UnitType = 'UNIT_TANK';
--------------------------------
-- Unit_AITypes
--------------------------------
INSERT INTO Unit_AITypes
		(UnitType,			UnitAIType)
SELECT	'UNIT_JFD_SHERMAN',	UnitAIType
FROM Unit_AITypes WHERE UnitType = 'UNIT_TANK';
--------------------------------
-- Unit_ClassUpgrades
--------------------------------
INSERT INTO Unit_ClassUpgrades
		(UnitType,			UnitClassType)
SELECT	'UNIT_JFD_SHERMAN',	UnitClassType
FROM Unit_ClassUpgrades WHERE UnitType = 'UNIT_TANK';
--------------------------------
-- Unit_ResourceQuantityRequirements
--------------------------------
INSERT INTO Unit_ResourceQuantityRequirements
		(UnitType, 				ResourceType)
SELECT	'UNIT_JFD_SHERMAN', 	ResourceType
FROM Unit_ResourceQuantityRequirements WHERE UnitType = 'UNIT_TANK';
--------------------------------
-- Unit_Flavors
--------------------------------
INSERT INTO Unit_Flavors
		(UnitType, 				FlavorType, Flavor)
SELECT	'UNIT_JFD_SHERMAN',		FlavorType, Flavor+1
FROM Unit_Flavors WHERE UnitType = 'UNIT_TANK';
--------------------------------
-- Unit_FreePromotions
--------------------------------
INSERT INTO Unit_FreePromotions
		(UnitType, 				PromotionType)
SELECT	'UNIT_JFD_SHERMAN',		PromotionType
FROM Unit_FreePromotions WHERE UnitType = 'UNIT_TANK';

INSERT INTO Unit_FreePromotions
		(UnitType,				PromotionType)
VALUES	('UNIT_JFD_SHERMAN',	'PROMOTION_SENTRY'),
		('UNIT_JFD_SHERMAN',	'PROMOTION_MARCH');
--==========================================================================================================================
-- CIVILIZATION
--==========================================================================================================================
-- Civilization_UnitClassOverrides
--------------------------------
INSERT INTO Civilization_UnitClassOverrides
		(CivilizationType, UnitClassType, UnitType)
VALUES	('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 'UNITCLASS_TANK', 'UNIT_JFD_SHERMAN');
--------------------------------
-- Civilization_BuildingClassOverrides
--------------------------------
INSERT INTO Civilization_BuildingClassOverrides
		(CivilizationType, BuildingClassType, BuildingType)
VALUES	('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 'BUILDINGCLASS_HERMITAGE', 'BUILDING_INDEPENDENCE_HALL');
--==========================================================================================================================
-- UNIQUE UNIT LINE (NEW)
--==========================================================================================================================
/*INSERT INTO Trait_FreePromotionUnitClass
		(TraitType, UnitClassType, PromotionType)
SELECT	'TRAIT_JFD_AMERICA_ROOSEVELT','UNITCLASS_FIGHTER','PROMOTION_JFD_MUSTANG'
WHERE EXISTS (SELECT * FROM Trait_FreePromotionUnitClass WHERE TraitType ='TRAIT_CARNIVAL' AND UnitClassType = 'UNITCLASS_PATHFINDER' );

INSERT INTO Trait_FreePromotionUnitClass
		(TraitType, UnitClassType, PromotionType)
SELECT	'TRAIT_JFD_AMERICA_ROOSEVELT','UNITCLASS_JET_FIGHTER','PROMOTION_JFD_MUSTANG'
WHERE EXISTS (SELECT * FROM Trait_FreePromotionUnitClass WHERE TraitType ='TRAIT_CARNIVAL' AND UnitClassType = 'UNITCLASS_PATHFINDER' );*/

INSERT INTO Trait_FreePromotionUnitCombats (TraitType, UnitCombatType, PromotionType)
SELECT	'TRAIT_JFD_AMERICA_ROOSEVELT','UNITCOMBAT_FIGHTER','PROMOTION_JFD_MUSTANG'
WHERE EXISTS (SELECT * FROM Trait_FreePromotionUnitClass WHERE TraitType ='TRAIT_CARNIVAL' AND UnitClassType = 'UNITCLASS_PATHFINDER' );

INSERT INTO Trait_FreePromotionUnitCombats (TraitType, UnitCombatType, PromotionType)
SELECT	'TRAIT_JFD_AMERICA_ROOSEVELT','UNITCOMBAT_FIGHTER','PROMOTION_GAIN_EXPERIENCE'
WHERE EXISTS (SELECT * FROM Trait_FreePromotionUnitClass WHERE TraitType ='TRAIT_CARNIVAL' AND UnitClassType = 'UNITCLASS_PATHFINDER' );
--==========================================================================================================================
-- MORE UNIQUE COMPONENTS FOR VP + UNIQUE UNIT LINE (NEW)
--==========================================================================================================================
INSERT INTO Trait_FreePromotionUnitCombats (TraitType, UnitCombatType, PromotionType)
SELECT	'TRAIT_JFD_AMERICA_ROOSEVELT','UNITCOMBAT_MOUNTED','PROMOTION_SENTRY'
WHERE EXISTS (SELECT * FROM Trait_FreePromotionUnitClass WHERE TraitType ='TRAIT_CARNIVAL' AND UnitClassType = 'UNITCLASS_PATHFINDER' );

INSERT INTO Trait_FreePromotionUnitCombats (TraitType, UnitCombatType, PromotionType)
SELECT	'TRAIT_JFD_AMERICA_ROOSEVELT','UNITCOMBAT_MOUNTED','PROMOTION_MARCH'
WHERE EXISTS (SELECT * FROM Trait_FreePromotionUnitClass WHERE TraitType ='TRAIT_CARNIVAL' AND UnitClassType = 'UNITCLASS_PATHFINDER' );

INSERT INTO Trait_FreePromotionUnitCombats (TraitType, UnitCombatType, PromotionType)
SELECT	'TRAIT_JFD_AMERICA_ROOSEVELT','UNITCOMBAT_ARMOR','PROMOTION_SENTRY'
WHERE EXISTS (SELECT * FROM Trait_FreePromotionUnitClass WHERE TraitType ='TRAIT_CARNIVAL' AND UnitClassType = 'UNITCLASS_PATHFINDER' );

INSERT INTO Trait_FreePromotionUnitCombats (TraitType, UnitCombatType, PromotionType)
SELECT	'TRAIT_JFD_AMERICA_ROOSEVELT','UNITCOMBAT_ARMOR','PROMOTION_MARCH'
WHERE EXISTS (SELECT * FROM Trait_FreePromotionUnitClass WHERE TraitType ='TRAIT_CARNIVAL' AND UnitClassType = 'UNITCLASS_PATHFINDER' );
--==========================================================================================================================
--==========================================================================================================================
--==========================================================================================================================
--==========================================================================================================================