--==========================================================================================================================	
-- BUILDINGS
--==========================================================================================================================	
-- Buildings
------------------------------	
INSERT INTO Buildings 	
			(Type, 							BuildingClass, Cost, GoldMaintenance, 	PrereqTech, Description, 							Civilopedia, 							Help, 											Strategy,										XBuiltTriggersIdeologyChoice,	TrainedFreePromotion,			SpecialistType, SpecialistCount, ArtDefineTag,	MinAreaSize, ConquestProb, HurryCostModifier, PortraitIndex, 	IconAtlas,							NoUnhappfromXSpecialists)
SELECT		('BUILDING_JFD_ARMS_FACTORY'),	BuildingClass, Cost, GoldMaintenance, 	PrereqTech, ('TXT_KEY_BUILDING_JFD_ARMS_FACTORY'), ('TXT_KEY_CIV5_BUILDINGS_FACTORY_TEXT'), ('TXT_KEY_BUILDING_JFD_ARMS_FACTORY_HELP'), 	('TXT_KEY_BUILDING_JFD_ARMS_FACTORY_STRATEGY'),	XBuiltTriggersIdeologyChoice,	'PROMOTION_JFD_ARMS_FACTORY',	SpecialistType, SpecialistCount, ArtDefineTag,	MinAreaSize, ConquestProb, HurryCostModifier, 2, 				('JFD_AMERICA_ROOSEVELT_ATLAS'),	NoUnhappfromXSpecialists+1
FROM Buildings WHERE (Type = 'BUILDING_FACTORY');

-- Change Slater Mill's icon

UPDATE Buildings SET IconAtlas = 'JFD_AMERICA_ROOSEVELT_FOR_VP_ATLAS' WHERE Type = 'BUILDING_SLATER_MILL';
UPDATE Buildings SET PortraitIndex = '1' WHERE Type = 'BUILDING_SLATER_MILL';
------------------------------	
-- Building_Flavors
------------------------------		
INSERT INTO Building_Flavors 	
			(BuildingType, 					FlavorType, Flavor)
SELECT		('BUILDING_JFD_ARMS_FACTORY'),	FlavorType, Flavor
FROM Building_Flavors WHERE (BuildingType = 'BUILDING_FACTORY');	
------------------------------	
-- Building_ClassesNeededInCity
------------------------------		
INSERT INTO Building_ClassesNeededInCity 	
			(BuildingType, 					BuildingClassType)
SELECT		('BUILDING_JFD_ARMS_FACTORY'),	BuildingClassType
FROM Building_ClassesNeededInCity WHERE (BuildingType = 'BUILDING_FACTORY');	
------------------------------	
-- Building_YieldChanges
------------------------------		
INSERT INTO Building_YieldChanges 	
			(BuildingType, 					YieldType, Yield)
SELECT		('BUILDING_JFD_ARMS_FACTORY'),	YieldType, Yield
FROM Building_YieldChanges WHERE (BuildingType = 'BUILDING_FACTORY');	
------------------------------	
-- Building_YieldModifiers
------------------------------		
INSERT INTO Building_YieldModifiers 	
			(BuildingType, 					YieldType, Yield)
SELECT		('BUILDING_JFD_ARMS_FACTORY'),	YieldType, Yield
FROM Building_YieldModifiers WHERE (BuildingType = 'BUILDING_FACTORY');	
------------------------------	
-- Building_ResourceQuantityRequirements
------------------------------
-- Does not require coal
/*INSERT INTO Building_ResourceQuantityRequirements 	
			(BuildingType, 					ResourceType, Cost)
SELECT		('BUILDING_JFD_ARMS_FACTORY'),	ResourceType, Cost
FROM Building_ResourceQuantityRequirements WHERE (BuildingType = 'BUILDING_FACTORY');*/
------------------------------	
-- Building_DomainProductionModifiers
------------------------------	
INSERT INTO Building_DomainProductionModifiers 	
			(BuildingType, 					DomainType,		Modifier)
VALUES		('BUILDING_JFD_ARMS_FACTORY',	'DOMAIN_AIR',	25),
			('BUILDING_JFD_ARMS_FACTORY',	'DOMAIN_LAND',	25),
			('BUILDING_JFD_ARMS_FACTORY',	'DOMAIN_SEA',	25);
------------------------------	
-- Building_YieldChangesPerPop (NEW)
------------------------------		
INSERT INTO Building_YieldChangesPerPop 	
			(BuildingType, YieldType, Yield)
SELECT		('BUILDING_JFD_ARMS_FACTORY'), YieldType, Yield
FROM Building_YieldChangesPerPop WHERE (BuildingType = 'BUILDING_FACTORY');	
------------------------------	
-- Building_SpecialistYieldChangesLocal (NEW)
------------------------------		
INSERT INTO Building_SpecialistYieldChangesLocal 	
			(BuildingType, SpecialistType, YieldType, Yield)
VALUES		('BUILDING_JFD_ARMS_FACTORY', 'SPECIALIST_ENGINEER', 'YIELD_PRODUCTION', 1),
			('BUILDING_JFD_ARMS_FACTORY', 'SPECIALIST_MERCHANT', 'YIELD_GOLD', 1),
			('BUILDING_JFD_ARMS_FACTORY', 'SPECIALIST_SCIENTIST', 'YIELD_SCIENCE', 1);
------------------------------	
-- Building_YieldFromUnitProduction (NEW)
------------------------------		
INSERT INTO Building_YieldFromUnitProduction 	
			(BuildingType, YieldType, Yield)
VALUES		('BUILDING_JFD_ARMS_FACTORY', 'YIELD_GOLD', 25);
------------------------------	
-- Building_ImprovementYieldChanges (NEW)
------------------------------	
INSERT INTO Building_ImprovementYieldChanges 	
			(BuildingType, ImprovementType, YieldType, Yield)
SELECT		('BUILDING_JFD_ARMS_FACTORY'), ImprovementType, YieldType, Yield
FROM Building_ImprovementYieldChanges WHERE (BuildingType = 'BUILDING_FACTORY');
------------------------------	
-- Building_YieldFromInternalTR (NEW)
------------------------------	
INSERT INTO Building_YieldFromInternalTR 	
			(BuildingType, YieldType, Yield)
SELECT		('BUILDING_JFD_ARMS_FACTORY'), YieldType, Yield
FROM Building_YieldFromInternalTR WHERE (BuildingType = 'BUILDING_FACTORY');
------------------------------	
-- Building_YieldFromInternalTREnd (NEW)
------------------------------	
INSERT INTO Building_YieldFromInternalTREnd 	
			(BuildingType, YieldType, Yield)
SELECT		('BUILDING_JFD_ARMS_FACTORY'), YieldType, Yield
FROM Building_YieldFromInternalTREnd WHERE (BuildingType = 'BUILDING_FACTORY');

------------------------------	
-- Building_BuildingClassYieldChanges (NEW)
------------------------------	
INSERT INTO Building_BuildingClassYieldChanges 	
			(BuildingType, BuildingClassType, YieldType, YieldChange)
SELECT		('BUILDING_JFD_ARMS_FACTORY'), BuildingClassType, YieldType, YieldChange
FROM Building_BuildingClassYieldChanges WHERE (BuildingType = 'BUILDING_FACTORY');
--==========================================================================================================================	
-- LEADERS
--==========================================================================================================================	
-- Leaders
--------------------------------			
INSERT INTO Leaders
			(Type, 						Description, 						Civilopedia, 							CivilopediaTag, 								ArtDefineTag, 			VictoryCompetitiveness, WonderCompetitiveness, 	MinorCivCompetitiveness, 	Boldness, 	DiploBalance, 	WarmongerHate, 	DenounceWillingness, 	DoFWillingness, Loyalty, 	Neediness, 	Forgiveness, 	Chattiness, Meanness, 	IconAtlas, 						PortraitIndex)
VALUES		('LEADER_JFD_ROOSEVELT', 	'TXT_KEY_LEADER_JFD_ROOSEVELT', 	'TXT_KEY_LEADER_JFD_ROOSEVELT_PEDIA', 	'TXT_KEY_CIVILOPEDIA_LEADERS_JFD_ROOSEVELT', 	'Roosevelt_Scene.xml',	8, 						6, 						2, 							6, 			7, 				6, 				8, 						6, 				6, 			6, 			5, 				5, 			2, 			'JFD_AMERICA_ROOSEVELT_ATLAS', 	1);
--------------------------------	
-- Leader_MajorCivApproachBiases
--------------------------------						
INSERT INTO Leader_MajorCivApproachBiases 
			(LeaderType, 				MajorCivApproachType, 				Bias)
VALUES		('LEADER_JFD_ROOSEVELT', 	'MAJOR_CIV_APPROACH_WAR', 			7),
			('LEADER_JFD_ROOSEVELT', 	'MAJOR_CIV_APPROACH_HOSTILE', 		2),
			('LEADER_JFD_ROOSEVELT', 	'MAJOR_CIV_APPROACH_DECEPTIVE', 	8),
			('LEADER_JFD_ROOSEVELT', 	'MAJOR_CIV_APPROACH_GUARDED', 		6),
			('LEADER_JFD_ROOSEVELT', 	'MAJOR_CIV_APPROACH_AFRAID', 		3),
			('LEADER_JFD_ROOSEVELT', 	'MAJOR_CIV_APPROACH_FRIENDLY', 		6),
			('LEADER_JFD_ROOSEVELT', 	'MAJOR_CIV_APPROACH_NEUTRAL', 		6);
--------------------------------	
-- Leader_MajorCivApproachBiases
--------------------------------						
INSERT INTO Leader_MinorCivApproachBiases 
			(LeaderType, 				MinorCivApproachType, 				Bias)
VALUES		('LEADER_JFD_ROOSEVELT', 	'MINOR_CIV_APPROACH_IGNORE', 		6),
			('LEADER_JFD_ROOSEVELT', 	'MINOR_CIV_APPROACH_FRIENDLY', 		8),
			('LEADER_JFD_ROOSEVELT', 	'MINOR_CIV_APPROACH_PROTECTIVE', 	8),
			('LEADER_JFD_ROOSEVELT', 	'MINOR_CIV_APPROACH_CONQUEST', 		4);
--------------------------------	
-- Leader_Flavors
--------------------------------						
INSERT INTO Leader_Flavors 
			(LeaderType, 				FlavorType, 						Flavor)
VALUES		('LEADER_JFD_ROOSEVELT', 	'FLAVOR_OFFENSE', 					7),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_DEFENSE', 					5),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_CITY_DEFENSE', 				4),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_MILITARY_TRAINING', 		7),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_RECON', 					7),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_RANGED', 					6),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_MOBILE', 					8),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_NAVAL', 					5), -- originally 4
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_NAVAL_RECON', 				5), -- originally 4
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_NAVAL_GROWTH', 				5), -- originally 4
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_NAVAL_TILE_IMPROVEMENT', 	5), -- originally 4
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_AIR', 						7), -- originally 3
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_EXPANSION', 				7), -- originally 6
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_GROWTH', 					6),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_TILE_IMPROVEMENT', 			5),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_INFRASTRUCTURE', 			8),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_PRODUCTION', 				8),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_GOLD', 						6),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_SCIENCE', 					4),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_CULTURE', 					5),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_HAPPINESS', 				6),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_GREAT_PEOPLE', 				6),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_WONDER', 					4),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_RELIGION', 					2),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_DIPLOMACY', 				5),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_SPACESHIP', 				3),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_WATER_CONNECTION', 			3),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_NUKE', 						12),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_USE_NUKE', 					12),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_ESPIONAGE', 				6),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_AIRLIFT', 					3),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_I_TRADE_DESTINATION', 		5),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_I_TRADE_ORIGIN', 			5),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_I_SEA_TRADE_ROUTE', 		5),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_I_LAND_TRADE_ROUTE', 		5),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_ARCHAEOLOGY', 				5),
			('LEADER_JFD_ROOSEVELT', 	'FLAVOR_AIR_CARRIER', 				8); -- originally 5
--------------------------------	
-- Leader_Traits
--------------------------------	
INSERT INTO Leader_Traits 
			(LeaderType, 				TraitType)
VALUES		('LEADER_JFD_ROOSEVELT', 	'TRAIT_JFD_AMERICA_ROOSEVELT');
--==========================================================================================================================	
-- TRAITS
--==========================================================================================================================	
-- Traits
--------------------------------	
INSERT INTO Traits 
			(Type, 								Description, 							ShortDescription/*,								PolicyGEorGM*/)
VALUES		('TRAIT_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_TRAIT_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_TRAIT_JFD_AMERICA_ROOSEVELT_SHORT'/*,	10*/);

INSERT INTO Trait_YieldChangesPerImprovementBuilt
			(TraitType, ImprovementType, YieldType, Yield)
VALUES		('TRAIT_JFD_AMERICA_ROOSEVELT', 'IMPROVEMENT_ACADEMY', 'YIELD_CULTURE', 1),
			('TRAIT_JFD_AMERICA_ROOSEVELT', 'IMPROVEMENT_ACADEMY', 'YIELD_SCIENCE', 1),
			('TRAIT_JFD_AMERICA_ROOSEVELT', 'IMPROVEMENT_MANUFACTORY', 'YIELD_CULTURE', 1),
			('TRAIT_JFD_AMERICA_ROOSEVELT', 'IMPROVEMENT_MANUFACTORY', 'YIELD_PRODUCTION', 1),
			('TRAIT_JFD_AMERICA_ROOSEVELT', 'IMPROVEMENT_CUSTOMS_HOUSE', 'YIELD_CULTURE', 1),
			('TRAIT_JFD_AMERICA_ROOSEVELT', 'IMPROVEMENT_CUSTOMS_HOUSE', 'YIELD_GOLD', 1);
			-- IMPROVEMENT_CUSTOMS_HOUSE_VENICE rows removed: improvement no longer exists in VP (v17). Venice no longer builds customs houses.

INSERT INTO Trait_GreatPersonProgressFromPolicyUnlock
			(TraitType, GreatPersonType, Value)
VALUES
			('TRAIT_JFD_AMERICA_ROOSEVELT', 'GREATPERSON_SCIENTIST', 35),
			('TRAIT_JFD_AMERICA_ROOSEVELT', 'GREATPERSON_ENGINEER', 35),
			('TRAIT_JFD_AMERICA_ROOSEVELT', 'GREATPERSON_MERCHANT', 35);

--UPDATE Traits
--SET Description = 'TXT_KEY_TRAIT_JFD_AMERICA',	PlotBuyCostModifier = 0
--WHERE Type = 'TRAIT_RIVER_EXPANSION';
--------------------------------	
-- Trait_ImprovementYieldChanges
--------------------------------
-- NEW: Culture from Landmarks
/*INSERT INTO Trait_ImprovementYieldChanges
			(TraitType, 						ImprovementType,		YieldType,			Yield)
VALUES		('TRAIT_JFD_AMERICA_ROOSEVELT', 	'IMPROVEMENT_LANDMARK',	'YIELD_CULTURE',	5);

INSERT INTO Trait_ImprovementYieldChanges 
			(TraitType, 						ImprovementType,	YieldType,			Yield)
SELECT		('TRAIT_JFD_AMERICA_ROOSEVELT'), 	Type,				('YIELD_CULTURE'),	5
FROM Improvements WHERE CreatedByGreatPerson = 1;

CREATE TRIGGER JFD_ImprovementsYieldChangesAmericaRoosevelt
AFTER INSERT ON Improvements WHEN 1 = NEW.CreatedByGreatPerson
BEGIN
	INSERT INTO Trait_ImprovementYieldChanges 
			(TraitType, 						ImprovementType,	YieldType,			Yield)
	SELECT	('TRAIT_JFD_AMERICA_ROOSEVELT'), 	NEW.Type,			('YIELD_CULTURE'),	5
	FROM Improvements WHERE CreatedByGreatPerson = 1;
END;*/
--==========================================================================================================================	
-- PROMOTIONS
--==========================================================================================================================	
-- UnitPromotions
------------------------------
INSERT INTO UnitPromotions 
			(Type, 							EmbarkDefenseModifier, 	ExtraNavalMovement, 	Description, 							Help, 										Sound, 				CannotBeChosen, PortraitIndex, 	IconAtlas, 			PediaType, 		PediaEntry)
VALUES		('PROMOTION_JFD_ARMS_FACTORY', 	50,						3,						'TXT_KEY_PROMOTION_JFD_ARMS_FACTORY', 	'TXT_KEY_PROMOTION_JFD_ARMS_FACTORY_HELP',	'AS2D_IF_LEVELUP', 	1, 				59, 			'ABILITY_ATLAS', 	'PEDIA_SHARED', 'TXT_KEY_PROMOTION_JFD_ARMS_FACTORY');

INSERT INTO UnitPromotions 
			(Type, 						RangeChange,	AirInterceptRangeChange,	Description, 						Help, 									Sound, 				CannotBeChosen, PortraitIndex, 	IconAtlas, 			PediaType, 	PediaEntry)
VALUES		('PROMOTION_JFD_MUSTANG', 	2,				2,							'TXT_KEY_PROMOTION_JFD_MUSTANG', 	'TXT_KEY_PROMOTION_JFD_MUSTANG_HELP',	'AS2D_IF_LEVELUP', 	1, 				34, 			'PROMOTION_ATLAS', 	'PEDIA_AIR', 'TXT_KEY_PROMOTION_JFD_MUSTANG');

/*UPDATE UnitPromotions SET IsNearbyPromotion = 1, NearbyRange = 0 WHERE Type = 'PROMOTION_JFD_MUSTANG';*/ -- Obsolete because AddedFromNearbyPromotion is gone.
/* Broken by 20/5/2018 (AddedFromNearbyPromotion is removed)
INSERT INTO UnitPromotions 
			(Type, 								 	CombatPercent,	AddedFromNearbyPromotion,	Description, 									Help, 												Sound, 				CannotBeChosen, PortraitIndex, 	IconAtlas, 			PediaType, 		PediaEntry)
VALUES		('PROMOTION_JFD_SUPPORTED_BY_MUSTANG', 	25,				'PROMOTION_JFD_MUSTANG',	'TXT_KEY_PROMOTION_JFD_SUPPORTED_BY_MUSTANG', 	'TXT_KEY_PROMOTION_JFD_SUPPORTED_BY_MUSTANG_HELP',	'AS2D_IF_LEVELUP', 	1, 				59, 			'ABILITY_ATLAS', 	'PEDIA_SHARED', 'TXT_KEY_PROMOTION_JFD_SUPPORTED_BY_MUSTANG');
*/
INSERT INTO UnitPromotions
			(Type, Description, Help, Sound, CannotBeChosen, CombatPercent, PortraitIndex, IconAtlas, PediaType, PediaEntry)
VALUES		('PROMOTION_JFD_DISGRUNTLED_VETERANS', 'TXT_KEY_PROMOTION_JFD_DISGRUNTLED_VETERANS', 'TXT_KEY_PROMOTION_JFD_DISGRUNTLED_VETERANS_HELP', 'AS2D_IF_LEVELUP', 1, -10, 57, 'PROMOTION_ATLAS', 'PEDIA_SHARED', 'PROMOTION_JFD_DISGRUNTLED_VETERANS');
------------------------------	
-- UnitPromotions_UnitCombats
------------------------------	
INSERT INTO UnitPromotions_UnitCombats
			(PromotionType,					UnitCombatType)
VALUES		('PROMOTION_JFD_ARMS_FACTORY',	'UNITCOMBAT_ARMOR'),
			('PROMOTION_JFD_ARMS_FACTORY',	'UNITCOMBAT_SIEGE'),
			('PROMOTION_JFD_ARMS_FACTORY',	'UNITCOMBAT_RECON'),
			('PROMOTION_JFD_ARMS_FACTORY',	'UNITCOMBAT_ARCHER'),
			('PROMOTION_JFD_ARMS_FACTORY',	'UNITCOMBAT_MOUNTED'),
			('PROMOTION_JFD_ARMS_FACTORY',	'UNITCOMBAT_MELEE'),
			('PROMOTION_JFD_ARMS_FACTORY',	'UNITCOMBAT_GUN'),
			('PROMOTION_JFD_ARMS_FACTORY',	'UNITCOMBAT_HELICOPTER'),
			('PROMOTION_JFD_SUPPORTED_BY_MUSTANG','UNITCOMBAT_BOMBER'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_ARMOR'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_SIEGE'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_RECON'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_ARCHER'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_MOUNTED'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_MELEE'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_GUN'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_HELICOPTER'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_NAVALRANGED'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_FIGHTER'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_BOMBER'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_NAVALMELEE'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_SUBMARINE'),
			('PROMOTION_JFD_DISGRUNTLED_VETERANS',	'UNITCOMBAT_CARRIER');
--==========================================================================================================================
-- UNITS
--==========================================================================================================================
-- Units
------------------------------	
--UPDATE Units -- Removed changes to Washington
--SET Cost = Cost-30, FaithCost = FaithCost-60
--WHERE Type = 'UNIT_AMERICAN_MINUTEMAN';

INSERT INTO Units 	
			(Class, 	Type, 					PrereqTech, RangedCombat,		Range, AirInterceptRange,	Special, Combat, Cost,	FaithCost, RequiresFaithPurchaseEnabled, Moves, Immobile, CombatClass, Domain, DefaultUnitAI, Description, 					Civilopedia, 						Strategy, 								Help, 								Pillage, MilitarySupport, MilitaryProduction, IgnoreBuildingDefense, Mechanized, AirUnitCap, AdvancedStartCost, RangedCombatLimit, CombatLimit, XPValueDefense, UnitArtInfo, 					UnitFlagIconOffset, UnitFlagAtlas,						PortraitIndex, 	IconAtlas,								MoveRate, PurchaseCooldown)
SELECT		Class,		('UNIT_JFD_MUSTANG'),	PrereqTech, RangedCombat+10,	Range, AirInterceptRange,	Special, Combat, Cost,	FaithCost, RequiresFaithPurchaseEnabled, Moves, Immobile, CombatClass, Domain, DefaultUnitAI, ('TXT_KEY_UNIT_JFD_MUSTANG'),	('TXT_KEY_CIV5_JFD_MUSTANG_TEXT'), 	('TXT_KEY_UNIT_JFD_MUSTANG_STRATEGY'), 	('TXT_KEY_UNIT_HELP_JFD_MUSTANG'),	Pillage, MilitarySupport, MilitaryProduction, IgnoreBuildingDefense, Mechanized, AirUnitCap, AdvancedStartCost, RangedCombatLimit, CombatLimit, XPValueDefense, ('ART_DEF_UNIT_JFD_MUSTANG'), 	0,					('JFD_UNIT_FLAG_MUSTANG_ATLAS'),	0, 				('JFD_AMERICA_ROOSEVELT_FOR_VP_ATLAS'),	MoveRate, PurchaseCooldown
FROM Units WHERE (Type = 'UNIT_FIGHTER');
--------------------------------	
-- UnitGameplay2DScripts
--------------------------------		
INSERT INTO UnitGameplay2DScripts 	
			(UnitType, 				SelectionSound, FirstSelectionSound)
SELECT		('UNIT_JFD_MUSTANG'),	SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE (UnitType = 'UNIT_FIGHTER');
--------------------------------	
-- Unit_AITypes
--------------------------------		
INSERT INTO Unit_AITypes 	
			(UnitType, 				UnitAIType)
SELECT		('UNIT_JFD_MUSTANG'),	UnitAIType
FROM Unit_AITypes WHERE (UnitType = 'UNIT_FIGHTER');
--------------------------------	
-- Unit_ResourceQuantityRequirements
--------------------------------		
INSERT INTO Unit_ResourceQuantityRequirements 	
			(UnitType, 				ResourceType)
SELECT		('UNIT_JFD_MUSTANG'),	ResourceType
FROM Unit_ResourceQuantityRequirements WHERE (UnitType = 'UNIT_FIGHTER');
--------------------------------	
-- Unit_ClassUpgrades
--------------------------------		
INSERT INTO Unit_ClassUpgrades 	
			(UnitType, 				UnitClassType)
SELECT		('UNIT_JFD_MUSTANG'), 	UnitClassType
FROM Unit_ClassUpgrades WHERE (UnitType = 'UNIT_FIGHTER');
--------------------------------	
-- Unit_Flavors
--------------------------------	
INSERT INTO Unit_Flavors 	
			(UnitType, 				FlavorType, 		Flavor)
VALUES		('UNIT_JFD_MUSTANG',	'FLAVOR_OFFENSE',	10),
			('UNIT_JFD_MUSTANG',	'FLAVOR_DEFENSE',	10),
			('UNIT_JFD_MUSTANG',	'FLAVOR_AIR',		15),
			('UNIT_JFD_MUSTANG',	'FLAVOR_ANTIAIR',	20);
	
--INSERT INTO Unit_Flavors 	
--			(UnitType, 				FlavorType, Flavor)
--SELECT		('UNIT_JFD_MUSTANG'),	FlavorType, Flavor
--FROM Unit_Flavors WHERE (UnitType = 'UNIT_FIGHTER');
------------------------------
-- Unit_FreePromotions
------------------------------
--DELETE FROM Unit_FreePromotions WHERE UnitType = 'UNIT_AMERICAN_MINUTEMAN' AND PromotionType = 'PROMOTION_GOLDEN_AGE_POINTS'; -- Removed changes to Washington

INSERT INTO Unit_FreePromotions 	
			(UnitType, 				PromotionType)
SELECT		('UNIT_JFD_MUSTANG'),	PromotionType
FROM Unit_FreePromotions WHERE (UnitType = 'UNIT_FIGHTER');

INSERT INTO Unit_FreePromotions
			(UnitType, 				PromotionType)
VALUES		('UNIT_JFD_MUSTANG',	'PROMOTION_JFD_MUSTANG'),
			('UNIT_JFD_MUSTANG',	'PROMOTION_GAIN_EXPERIENCE'),
			('UNIT_JFD_MUSTANG',	'PROMOTION_DOGFIGHTING_1');
--==========================================================================================================================	
-- CIVILIZATIONS
--==========================================================================================================================	
-- Civilizations
--------------------------------		
INSERT INTO Civilizations 	
			(Type, 										Description,								ShortDescription, 									Adjective, 	Civilopedia, 	CivilopediaTag,	DefaultPlayerColor, 					ArtDefineTag, ArtStyleType, ArtStyleSuffix, ArtStylePrefix, IconAtlas, 							PortraitIndex, 	AlphaIconAtlas, 						SoundtrackTag, 	MapImage, 							DawnOfManQuote, 							DawnOfManImage)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'), 	('TXT_KEY_CIV_JFD_AMERICA_ROOSEVELT_DESC'),	('TXT_KEY_CIV_JFD_AMERICA_ROOSEVELT_SHORT_DESC'),	Adjective,	Civilopedia, 	CivilopediaTag, ('PLAYERCOLOR_JFD_AMERICA_ROOSEVELT'), 	ArtDefineTag, ArtStyleType, ArtStyleSuffix, ArtStylePrefix, ('JFD_AMERICA_ROOSEVELT_ATLAS'), 	0, 				('JFD_AMERICA_ROOSEVELT_ALPHA_ATLAS'), 	('America'), 	('AmericaRooseveltMap512.dds'),		('TXT_KEY_CIV5_DOM_JFD_ROOSEVELT_TEXT'), 	('DOM_Roosevelt.dds')
FROM Civilizations WHERE (Type = 'CIVILIZATION_AMERICA');
--------------------------------	
-- Civilization_CityNames
--------------------------------	
DELETE FROM Civilization_CityNames WHERE CivilizationType = 'CIVILIZATION_AMERICA';
INSERT INTO Civilization_CityNames 
			(CivilizationType, 						CityName)
VALUES		('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_01'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_02'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_03'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_04'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_05'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_06'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_07'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_08'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_09'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_10'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_11'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_12'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_13'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_14'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_15'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_16'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_17'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_18'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_19'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_20'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_21'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_22'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_23'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_24'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_25'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_26'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_27'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_28'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_29'),
			('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'TXT_KEY_CITY_NAME_JFD_AMERICA_ROOSEVELT_30'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_01'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_02'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_03'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_04'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_05'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_06'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_07'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_08'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_09'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_10'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_11'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_12'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_13'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_14'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_15'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_16'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_17'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_18'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_19'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_20'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_21'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_22'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_23'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_24'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_25'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_26'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_27'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_28'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_29'),
			('CIVILIZATION_AMERICA', 				'TXT_KEY_CITY_NAME_JFD_AMERICA_30');	
--------------------------------	
-- Civilization_FreeBuildingClasses
--------------------------------			
INSERT INTO Civilization_FreeBuildingClasses 
			(CivilizationType, 						BuildingClassType)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'), BuildingClassType
FROM Civilization_FreeBuildingClasses WHERE (CivilizationType = 'CIVILIZATION_AMERICA');
--------------------------------	
-- Civilization_FreeTechs
--------------------------------		
INSERT INTO Civilization_FreeTechs 
			(CivilizationType, 						TechType)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'), TechType
FROM Civilization_FreeTechs WHERE (CivilizationType = 'CIVILIZATION_AMERICA');
--------------------------------	
-- Civilization_FreeUnits
--------------------------------		
INSERT INTO Civilization_FreeUnits 
			(CivilizationType, 						UnitClassType, Count, UnitAIType)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'), UnitClassType, Count, UnitAIType
FROM Civilization_FreeUnits WHERE (CivilizationType = 'CIVILIZATION_AMERICA');
--------------------------------	
-- Civilization_Leaders
--------------------------------		
INSERT INTO Civilization_Leaders 
			(CivilizationType, 						LeaderheadType)
VALUES		('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'LEADER_JFD_ROOSEVELT');
--------------------------------	
-- Civilization_UnitClassOverrides 
--------------------------------	
--DELETE FROM Civilization_UnitClassOverrides WHERE UnitType = 'UNIT_AMERICAN_B17';	
--INSERT INTO Civilization_UnitClassOverrides 
--			(CivilizationType, 						UnitClassType, 				UnitType)
--VALUES		('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'UNITCLASS_BOMBER', 		'UNIT_AMERICAN_B17');

INSERT INTO Civilization_UnitClassOverrides 
			(CivilizationType, 						UnitClassType, 			UnitType)
VALUES		('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'UNITCLASS_FIGHTER', 	'UNIT_JFD_MUSTANG');
--------------------------------	
-- Civilization_BuildingClassOverrides 
--------------------------------	
INSERT INTO Civilization_BuildingClassOverrides 
			(CivilizationType, 						BuildingClassType, 			BuildingType)
VALUES		('CIVILIZATION_JFD_AMERICA_ROOSEVELT', 	'BUILDINGCLASS_FACTORY', 	'BUILDING_JFD_ARMS_FACTORY');
--------------------------------	
-- Civilization_Religions
--------------------------------		
INSERT INTO Civilization_Religions 
			(CivilizationType, 						ReligionType)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'), ReligionType
FROM Civilization_Religions WHERE (CivilizationType = 'CIVILIZATION_AMERICA');
--------------------------------	
-- Civilization_SpyNames
--------------------------------	
INSERT INTO Civilization_SpyNames 
			(CivilizationType, 						SpyName)
SELECT		('CIVILIZATION_JFD_AMERICA_ROOSEVELT'), SpyName
FROM Civilization_SpyNames WHERE (CivilizationType = 'CIVILIZATION_AMERICA');
--------------------------------	
-- Civilization_Start_Region_Avoid
--------------------------------	
INSERT INTO Civilization_Start_Region_Avoid 
			(CivilizationType, 			RegionType)
VALUES		('CIVILIZATION_AMERICA', 	'REGION_HILLS');
--==========================================================================================================================
-- EVENTS
--==========================================================================================================================
-- Events (NEW)
--------------------------------
INSERT INTO Events
		(Type, EventClass, Description, Help, EventArt, RandomChance, RandomChanceDelta, IsOneShot, NumChoices, RequiredCiv)
VALUES	('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN', 'EVENT_CLASS_CIV_SPECIFIC', 'TXT_KEY_PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN', 'TXT_KEY_PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_HELP', null, 5, 2, 1, 2, 'CIVILIZATION_JFD_AMERICA_ROOSEVELT'),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION', 'EVENT_CLASS_CIV_SPECIFIC', 'TXT_KEY_PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION', 'TXT_KEY_PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_HELP', null, 2, 1, 1, 2, 'CIVILIZATION_JFD_AMERICA_ROOSEVELT');

UPDATE Events SET RequiredEra = 'ERA_POSTMODERN', MinimumNumberCities = 1, HasMetAMajorCiv = 1 WHERE Type = 'PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN';
UPDATE Events SET RequiredEra = 'ERA_MODERN', MinimumNumberCities = 1, RequiresIdeology = 1 WHERE Type = 'PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION';
--------------------------------
-- Event_MinimumStartYield (NEW)
--------------------------------
INSERT INTO Event_MinimumStartYield
		(EventType, YieldType, Yield)
VALUES	('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN', 'YIELD_GOLD', 500),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION', 'YIELD_GOLD', 500),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION', 'YIELD_GOLDEN_AGE_POINTS', 500);

--------------------------------
-- EventChoices (NEW)
--------------------------------
INSERT INTO EventChoices
		(Type, Description, Help, IsOneShot, EventDuration)
VALUES	('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_CHOICE_1', 'TXT_KEY_PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_OUTCOME_1', 'TXT_KEY_PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_OUTCOME_RESULT_1', 0, -1),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_CHOICE_2', 'TXT_KEY_PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_OUTCOME_2', 'TXT_KEY_PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_OUTCOME_RESULT_2', 0, -1),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_1', 'TXT_KEY_PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_OUTCOME_1', 'TXT_KEY_PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_OUTCOME_RESULT_1', 0, -1),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_2', 'TXT_KEY_PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_OUTCOME_2', 'TXT_KEY_PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_OUTCOME_RESULT_2', 0, -1);

UPDATE EventChoices SET CapitalEffectOnly = 1 WHERE Type = 'PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_CHOICE_1';
UPDATE EventChoices SET EventDuration = 10, Expires = 1, EventPromotion = 'PROMOTION_JFD_DISGRUNTLED_VETERANS' WHERE Type = 'PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_1';
UPDATE EventChoices SET EventDuration = 10, Expires = 1, WLTKDTurns = 10 WHERE Type = 'PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_2';

--------------------------------
-- Event_ParentEvents (NEW)
--------------------------------
INSERT INTO Event_ParentEvents
		(EventChoiceType, EventType)
VALUES	('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_CHOICE_1', 'PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN'),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_CHOICE_2', 'PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN'),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_1', 'PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION'),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_2', 'PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION');

--------------------------------
-- EventChoice_MinimumStartYield (NEW)
--------------------------------
INSERT INTO EventChoice_MinimumStartYield
		(EventChoiceType, YieldType, Yield)
VALUES	('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_CHOICE_1', 'YIELD_GOLD', 500),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_1', 'YIELD_GOLDEN_AGE_POINTS', 500),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_2' , 'YIELD_GOLD', 500);

--------------------------------
-- EventChoice_EventCostYield (NEW)
--------------------------------
INSERT INTO EventChoice_EventCostYield
		(EventChoiceType, YieldType, Yield)
VALUES	('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_CHOICE_1', 'YIELD_GOLD', 500),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_1', 'YIELD_GOLDEN_AGE_POINTS', 500),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_2' , 'YIELD_GOLD', 500);

--------------------------------
-- EventChoice_FreeUnitClasses (NEW)
--------------------------------
INSERT INTO EventChoice_FreeUnitClasses
		(EventChoiceType, UnitClassType, Quantity)
VALUES	('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_CHOICE_1', 'UNITCLASS_SCIENTIST', 1);

--------------------------------
-- EventChoiceFlavors (NEW)
--------------------------------
INSERT INTO EventChoiceFlavors
		(EventChoiceType, FlavorType, Flavor)
VALUES	('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_CHOICE_1', 'FLAVOR_GOLD', -5),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_CONCERNED_CITIZEN_CHOICE_1', 'FLAVOR_SCIENCE', 5),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_1', 'FLAVOR_CULTURE', -1),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_1', 'FLAVOR_PRODUCTION', -1),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_1', 'FLAVOR_OFFENSE', -2),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_1', 'FLAVOR_DEFENSE', -2),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_2', 'FLAVOR_GOLD', -5),
		('PLAYER_EVENT_JFD_AMERICA_ROOSEVELT_ARMY_COMPENSATION_CHOICE_2', 'FLAVOR_GROWTH', 5);
--==========================================================================================================================
--==========================================================================================================================