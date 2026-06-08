--==========================================================================================================================
-- CIVILIZATIONEVENTS
--==========================================================================================================================
-- Turn off the default civ event
CREATE TABLE IF NOT EXISTS CivilizationEvents(FileName);

INSERT INTO CivilizationEvents (FileName) VALUES ('CIVILIZATION_JFD_AMERICA_ROOSEVELT');

--------------------------------
-- Events
--------------------------------

INSERT INTO Events
			(Type,								EventClass,					Description,											Help,											NumChoices,	RandomChance,	RandomChanceDelta,	MinimumNationalPopulation,	EventAudio,			EventCooldown,	IsOneShot,	RequiredEra,		RequiredCiv)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE',	'EVENT_CLASS_CIV_SPECIFIC',	'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION',	'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP',	6,			75,				50,					60,							'AS2D_EVENT_ECIV',	0,				0,			'ERA_CLASSICAL',	'CIVILIZATION_JFD_AMERICA_ROOSEVELT'
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

--------------------------------
-- EventChoices
--------------------------------

INSERT INTO EventChoices
			(Type, Description, Help, FreeGreatPeople, EventDuration, IsOneShot)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_1', 'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION_CHOICE_1', 'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP_CHOICE_1', 1, 200, 0
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoices
			(Type, Description, Help, EventDuration, IsOneShot, RequiredAnywhereBuildingClass)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_2', 'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION_CHOICE_2', 'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP_CHOICE_2', -1, 1, 'BUILDINGCLASS_STABLE'
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoices
			(Type, Description, Help, EventDuration, IsOneShot, MinimumNationalPopulation, RequiresWarMinor)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3', 'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION_CHOICE_3', 'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP_CHOICE_3', -1, 1, 100, 1
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoices
			(Type, Description, Help, EventDuration, IsOneShot, RequiredAnywhereBuildingClass, UnitClassRequired)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_4', 'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION_CHOICE_4', 'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP_CHOICE_4', -1, 1, 'BUILDINGCLASS_STOCKYARD', 'UNITCLASS_CAVALRY'
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoices
			(Type, Description, Help, EventDuration, IsOneShot, RequiredAnywhereBuildingClass)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_5', 'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION_CHOICE_5', 'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP_CHOICE_5', -1, 1, 'BUILDINGCLASS_POLICE_STATION'
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoices
			(Type, Description, Help, EventDuration, IsOneShot, RequiresWar, UnitClassRequired, EventBuildingClassGlobal)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_6', 'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION_CHOICE_6', 'TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP_CHOICE_6', -1, 1, 1, 'UNITCLASS_ATOMIC_BOMB', 'BUILDINGCLASS_AMERICA_UE_DUMMY'
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

--------------------------------
-- Event_ParentEvents
--------------------------------

INSERT INTO Event_ParentEvents
			(EventChoiceType, EventType)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_1', 'EVENT_JFD_AMERICA_ROOSEVELT_UE'
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO Event_ParentEvents
			(EventChoiceType, EventType)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_2', 'EVENT_JFD_AMERICA_ROOSEVELT_UE'
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO Event_ParentEvents
			(EventChoiceType, EventType)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3', 'EVENT_JFD_AMERICA_ROOSEVELT_UE'
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO Event_ParentEvents
			(EventChoiceType, EventType)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_4', 'EVENT_JFD_AMERICA_ROOSEVELT_UE'
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO Event_ParentEvents
			(EventChoiceType, EventType)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_5', 'EVENT_JFD_AMERICA_ROOSEVELT_UE'
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO Event_ParentEvents
			(EventChoiceType, EventType)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_6', 'EVENT_JFD_AMERICA_ROOSEVELT_UE'
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

--------------------------------
-- EventChoice_CityUnhappinessNeedMod
--------------------------------

INSERT INTO EventChoice_CityUnhappinessNeedMod
			(EventChoiceType, YieldType, Yield)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3', 'YIELD_GOLD', 10
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoice_CityUnhappinessNeedMod
			(EventChoiceType, YieldType, Yield)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_4', 'YIELD_SCIENCE', 10
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoice_CityUnhappinessNeedMod
			(EventChoiceType, YieldType, Yield)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_5', 'YIELD_PRODUCTION', 10
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

--------------------------------
-- EventChoice_ResourceQuantity
--------------------------------

--INSERT INTO EventChoice_ResourceQuantity -- REMOVED: Disabled reduction in horses, because it made this choice feel like a malus
--			(EventChoiceType, ResourceType, Quantity)
--SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3', 'RESOURCE_HORSE', -4
--WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoice_ResourceQuantity
			(EventChoiceType, ResourceType, Quantity)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3', 'RESOURCE_GOLD', 1
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoice_ResourceQuantity
			(EventChoiceType, ResourceType, Quantity)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3', 'RESOURCE_FUR', 1
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoice_ResourceQuantity
			(EventChoiceType, ResourceType, Quantity)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_5', 'RESOURCE_SUGAR', 2
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

--------------------------------
-- EventChoice_ResourceYieldChange
--------------------------------

INSERT INTO EventChoice_ResourceYieldChange
			(EventChoiceType, ResourceType, YieldType, YieldChange)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_2', 'RESOURCE_HORSE', 'YIELD_CULTURE', 1 UNION ALL
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_2', 'RESOURCE_HORSE', 'YIELD_GOLD', 1
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

--------------------------------
-- EventChoice_ImprovementYieldChange
--------------------------------

INSERT INTO EventChoice_ImprovementYieldChange
			(EventChoiceType, ImprovementType, YieldType, YieldChange)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3', 'IMPROVEMENT_TRADING_POST', 'YIELD_TOURISM', 1 UNION ALL
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_5', 'IMPROVEMENT_TRADING_POST', 'YIELD_GOLD', 2 UNION ALL
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_4', 'IMPROVEMENT_PASTURE', 'YIELD_FOOD', 1 UNION ALL
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_4', 'IMPROVEMENT_PASTURE', 'YIELD_CULTURE', 1
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

--------------------------------
-- EventChoiceFlavors
--------------------------------

INSERT INTO EventChoiceFlavors
			(EventChoiceType, FlavorType, Flavor)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_1', 'FLAVOR_GREAT_PEOPLE', 5
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoiceFlavors
			(EventChoiceType, FlavorType, Flavor)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_2', 'FLAVOR_CULTURE', 5
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoiceFlavors
			(EventChoiceType, FlavorType, Flavor)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_2', 'FLAVOR_GOLD', 5
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoiceFlavors
			(EventChoiceType, FlavorType, Flavor)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3', 'FLAVOR_CULTURE', 6
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoiceFlavors
			(EventChoiceType, FlavorType, Flavor)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3', 'FLAVOR_HAPPINESS', 4
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoiceFlavors
			(EventChoiceType, FlavorType, Flavor)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_4', 'FLAVOR_CULTURE', 5
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoiceFlavors
			(EventChoiceType, FlavorType, Flavor)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_4', 'FLAVOR_GROWTH', 5
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoiceFlavors
			(EventChoiceType, FlavorType, Flavor)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_5', 'FLAVOR_GOLD', 10
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoiceFlavors
			(EventChoiceType, FlavorType, Flavor)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_6', 'FLAVOR_CULTURE', 5
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoiceFlavors
			(EventChoiceType, FlavorType, Flavor)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_6', 'FLAVOR_GOLD', 5
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

--------------------------------
-- EventChoice_Notification
--------------------------------

INSERT INTO EventChoice_Notification
			(EventChoiceType, NotificationType, Description, ShortDescription, IsWorldEvent)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_1', 'NOTIFICATION_GENERIC', 'TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_1', 'TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_1_S', 1
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoice_Notification
			(EventChoiceType, NotificationType, Description, ShortDescription, IsWorldEvent)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_2', 'NOTIFICATION_GENERIC', 'TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_2', 'TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_2_S', 1
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoice_Notification
			(EventChoiceType, NotificationType, Description, ShortDescription, IsWorldEvent)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3', 'NOTIFICATION_GENERIC', 'TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3', 'TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3_S', 1
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoice_Notification
			(EventChoiceType, NotificationType, Description, ShortDescription, IsWorldEvent)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_4', 'NOTIFICATION_GENERIC', 'TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_4', 'TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_4_S', 1
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoice_Notification
			(EventChoiceType, NotificationType, Description, ShortDescription, IsWorldEvent)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_5', 'NOTIFICATION_GENERIC', 'TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_5', 'TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_5_S', 1
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

INSERT INTO EventChoice_Notification
			(EventChoiceType, NotificationType, Description, ShortDescription, IsWorldEvent)
SELECT		'EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_6', 'NOTIFICATION_GENERIC', 'TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_6', 'TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_6_S', 1
WHERE EXISTS (SELECT * FROM Events WHERE Type ='EVENT_AMERICA_UE');

--------------------------------
-- Language_en_US
--------------------------------

INSERT INTO Language_en_US
			(Tag, Text)
VALUES		('TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_1_S', '{3_PlayerName} receives a Unique Event for {1_CivShortDescription}.'),
			('TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_1', '{3_PlayerName} invests in a incredible invention!'),
			('TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_2_S', '{3_PlayerName} receives a Unique Event for {1_CivShortDescription}.'),
			('TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_2', '{3_PlayerName} has released horses back into the wild.[NEWLINE][NEWLINE]+1 [ICON_CULTURE] Culture and +1 [ICON_GOLD] Gold on [ICON_RES_HORSE] Horses.'),
			('TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3_S', '{3_PlayerName} receives a Unique Event for {1_CivShortDescription}.'),
			('TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_3', '{3_PlayerName} has sparked massive internal migration![NEWLINE][NEWLINE]Free copy of [ICON_RES_GOLD] Gold and [ICON_RES_FUR] Fur. +1 [ICON_TOURISM] Tourism on Villages. +10% [ICON_HAPPINESS_3] Poverty to Cities.'),
			('TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_4_S', '{3_PlayerName} receives a Unique Event for {1_CivShortDescription}.'),
			('TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_4', '{3_PlayerName} subsidises ranches across the Empire.[NEWLINE][NEWLINE]+1 [ICON_CULTURE] Culture and +2 [ICON_GOLD] Gold on Pastures. +10% [ICON_HAPPINESS_3] Illiteracy to Cities.'),
			('TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_5_S', '{3_PlayerName} receives a Unique Event for {1_CivShortDescription}.'),
			('TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_5', '{3_PlayerName} bans alcohol, leading to an instantaneous rise in Crime and partying![NEWLINE][NEWLINE]Free 2 copies of [ICON_RES_SUGAR] Sugar. +2 [ICON_GOLD] Gold on Villages. +10% [ICON_HAPPINESS_3] Crime to Cities.'),
			('TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_6_S', '{3_PlayerName} receives a Unique Event for {1_CivShortDescription}.'),
			('TXT_KEY_NOTIFICATION_EVENT_JFD_AMERICA_ROOSEVELT_UE_CHOICE_6', '{3_PlayerName} has experienced a popular musical awakening.[NEWLINE][NEWLINE]Each City generates +2 [ICON_GOLD] Gold and [ICON_TOURISM] Tourism to Musician''s Guilds.'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION', 'Out of Many, One'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP', 'A pioneer has approached the treasury seeking financial and legal backing for a daring enterprise.[NEWLINE][NEWLINE]What can this do for our country?'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP_CHOICE_1', 'Receive a Great Person of your choice.'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP_CHOICE_2', 'Gain +1 [ICON_CULTURE] Culture and +1 [ICON_GOLD] Gold on all sources of [ICON_RES_HORSE] Horse..'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP_CHOICE_3', 'Receive a copy of both the [ICON_RES_GOLD] Gold and [ICON_RES_FUR] Furs Luxury Resources. All Villages produce +1 [ICON_TOURISM] Tourism. However, all Cities have their [ICON_GOLD] Poverty thresholds increased by 10%.'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP_CHOICE_4', 'Gain +1 [ICON_CULTURE] Culture and +1 [ICON_FOOD] Food on Pastures. However, all Cities have their [ICON_RESEARCH] Illiteracy thresholds increased by 10%.'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP_CHOICE_5', 'Receive two copies of the [ICON_RES_SUGAR] Sugar Luxury Resource. All Villages produce +2 [ICON_GOLD] Gold. However, all Cities have their [ICON_STRENGTH] Crime thresholds increased by 10%.'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_HELP_CHOICE_6', 'For every City owned, [ICON_GREAT_MUSICIAN] Musician''s Guilds gain +2 [ICON_GOLD] Gold and +2 [ICON_TOURISM] Tourism.'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION_CHOICE_1','*It is an idea of brilliance!*[NEWLINE]I''d like the record to show that this has the full support of the American government.'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION_CHOICE_2','*The presentation details how wild Horses, hunted to near extinction, could be repopulated. The long term benefits are significant*[NEWLINE]We must secure the ecological and cultural heritage of our children.'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION_CHOICE_3','*Population density is identified as highly irregular. Encouraging resettlement could increase our prosperity tenfold!*[NEWLINE]The conflicts with our neighbours are pointless when we can find all we need here, at home.'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION_CHOICE_4','*The scheme seeks to utilise our veterans, whose many practical skills are going to waste in the cities, to stimulate the agricultural sector*[NEWLINE]This plan is both elegant and timely. Integrating these men into urban society would be a nightmare.'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION_CHOICE_5','*The benefits of a dry state have been made clear*[NEWLINE]We must prevent temptation from corrupting good Americans. If there''s a small bit of bootlegging as a result, well... business is business.'),
			('TXT_KEY_EVENT_JFD_AMERICA_ROOSEVELT_UE_DESCRIPTION_CHOICE_6','*This entrepreneur believes the music industry could become unthinkably profitable, and requests legal assistance to aid his vision*[NEWLINE]I don''t see why the emergency law against public gatherings can''t be relaxed for this remote ''music fair''. If all the hoppies are sitting in some field, they can''t be protesting the war!');