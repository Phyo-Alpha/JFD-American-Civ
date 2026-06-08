-- JFD_AmericaRooseveltDecisions
-- Author: JFD
--=======================================================================================================================
print("JFD's United States (Roosevelt) Decisions: loaded")
--==========================================================================================================================
-- Includes
--==========================================================================================================================
include("NewSaveUtils.lua"); MY_MOD_NAME = "JFD_AmericaRoosevelt";
--==========================================================================================================================
-- MapModData
--==========================================================================================================================
local MapModData		= MapModData
MapModData.g_Properties	= MapModData.g_Properties or {}
g_Properties			= MapModData.g_Properties;
--=======================================================================================================================
-- UTILITIES
--=======================================================================================================================
-- JFD_GetNumFriends
--------------------------------------------------------------------------------------------------------------------------
function JFD_GetNumFriends(playerID)	
	local player = Players[playerID]
	local numFriends = 0
	for iPlayer = 0, GameDefines.MAX_MAJOR_CIVS-1, 1 do
		local otherPlayer = Players[iPlayer]
		if (otherPlayer:IsAlive() and otherPlayer ~= player) then
			if Teams[player:GetTeam()]:IsHasMet(otherPlayer:GetTeam()) then
				if otherPlayer:IsDoF(playerID) then
					numFriends = numFriends + 1
				end
			end
		end
	end

	return numFriends
end

--------------------------------------------------------------------------------------------------------------------------
-- JFD_GetNumCityStateAllies (NEW) -- JJ: Adapted version of JFD_GetNumFriends to check for city state allies
--------------------------------------------------------------------------------------------------------------------------
function JFD_GetNumCityStateAllies(playerID)	
	local player = Players[playerID]
	local numAllies = 0
	for iPlayer = GameDefines.MAX_MAJOR_CIVS, GameDefines.MAX_MINOR_CIVS, 1 do -- loops through all minor civs
		local otherPlayer = Players[iPlayer]
		if (otherPlayer:IsAlive()) then
			if Teams[player:GetTeam()]:IsHasMet(otherPlayer:GetTeam()) then
				if otherPlayer:GetAlly() == player then
					numAllies = numAllies + 1
				end
			end
		end
	end

	return numAllies
end
--------------------------------------------------------------------------------------------------------------------------
-- JFD_GetRandom
--------------------------------------------------------------------------------------------------------------------------
function JFD_GetRandom(lower, upper)
    return Game.Rand((upper + 1) - lower, "") + lower
end
------------------------------------------------------------------------------------------------------------------------
-- JFD_SendWorldEvent
------------------------------------------------------------------------------------------------------------------------
function JFD_SendWorldEvent(playerID, description)
	local player = Players[playerID]
	local playerTeam = Teams[player:GetTeam()]
	local activePlayer = Players[Game.GetActivePlayer()]
	if (not player:IsHuman()) and playerTeam:IsHasMet(activePlayer:GetTeam()) then
		Players[Game.GetActivePlayer()]:AddNotification(NotificationTypes["NOTIFICATION_DIPLOMACY_DECLARATION"], description, "[COLOR_POSITIVE_TEXT]World Events[ENDCOLOR]", -1, -1)
	end
end 
--=======================================================================================================================
-- Civ Specific Decisions
--=======================================================================================================================
-- Globals
--------------------------------------------------------------------------------------------------------------------------
local civilisationID	= GameInfoTypes["CIVILIZATION_JFD_AMERICA_ROOSEVELT"]
local mathCeil			= math.ceil
-------------------------------------------------------------------------------------------------------------------------
-- America (Roosevelt): Declare America the Arsenal of Democracy
-------------------------------------------------------------------------------------------------------------------------
local buildingAssemblyPlantID		= GameInfoTypes["BUILDING_JFD_ARMS_FACTORY"]
local policyArsenalOfDemocracyID	= GameInfoTypes["POLICY_JFD_ARSENAL_OF_DEMOCRACY"]
local techIndustrialisationID		= GameInfoTypes["TECH_INDUSTRIALIZATION"]

local Decisions_ArsenalOfDemocracy = {}
	Decisions_ArsenalOfDemocracy.Name = "TXT_KEY_DECISIONS_JFD_AMERICA_ROOSEVELT_ARSENAL_OF_DEMOCRACY"
	Decisions_ArsenalOfDemocracy.Desc = "TXT_KEY_DECISIONS_JFD_AMERICA_ROOSEVELT_ARSENAL_OF_DEMOCRACY_DESC"
	HookDecisionCivilizationIcon(Decisions_ArsenalOfDemocracy, "CIVILIZATION_JFD_AMERICA_ROOSEVELT")
	Decisions_ArsenalOfDemocracy.CanFunc = (
	function(player)
		if player:GetCivilizationType() ~= civilisationID then return false, false end
		if load(player, "Decisions_ArsenalOfDemocracy") == true then
			Decisions_ArsenalOfDemocracy.Desc = Locale.ConvertTextKey("TXT_KEY_DECISIONS_JFD_AMERICA_ROOSEVELT_ARSENAL_OF_DEMOCRACY_ENACTED_DESC")
			return false, false, true 
		end
		
		local cultureCost = mathCeil(200 * iMod * ((Game.GetGameTurn()/100)+1)) -- mathCeil(player:GetNextPolicyCost() * iMod) -- JJ: Culture cost reduced, and scales with game turns
		Decisions_ArsenalOfDemocracy.Desc = Locale.ConvertTextKey("TXT_KEY_DECISIONS_JFD_AMERICA_ROOSEVELT_ARSENAL_OF_DEMOCRACY_DESC", cultureCost)
		
		if player:GetNumResourceAvailable(iMagistrate, false) < 1 											then return true, false end
		if ((JFD_GetNumCityStateAllies(player:GetID()) < 1) and (JFD_GetNumFriends(player:GetID()) < 1))	then return true, false end
		if player:GetJONSCulture() < cultureCost 															then return true, false end
		if (not Teams[player:GetTeam()]:IsHasTech(techIndustrialisationID)) 								then return true, false end
		
		return true, true
	end
	)
	
	Decisions_ArsenalOfDemocracy.DoFunc = (
	function(player)
		local cultureCost = mathCeil(200 * iMod * ((Game.GetGameTurn()/100)+1)) -- mathCeil(player:GetNextPolicyCost() * iMod) -- JJ: Culture cost reduced, and scales with game turns
		player:ChangeJONSCulture(-cultureCost)
		player:ChangeNumResourceTotal(iMagistrate, -1)
		player:SetNumFreePolicies(1)
		player:SetNumFreePolicies(0)
		player:SetHasPolicy(policyArsenalOfDemocracyID, true)
		save(player, "Decisions_ArsenalOfDemocracy", true)
		JFD_SendWorldEvent(player:GetID(), Locale.ConvertTextKey("TXT_KEY_JFD_WORLD_EVENTS_AMERICA_ROOSEVELT_ARSENAL_OF_DEMOCRACY"))
	end
	)
	
	Decisions_ArsenalOfDemocracy.Monitors = {}
	Decisions_ArsenalOfDemocracy.Monitors[GameEvents.DeclareWar] =  (
	function(teamID, otherTeamID)
		local player = Players[Teams[otherTeamID]:GetLeaderID()]
		if (player:GetCivilizationType() ~= civilisationID and player:IsEverAlive()) then return end
		if load(player, "Decisions_ArsenalOfDemocracy") == true then
			local iEra = player:GetCurrentEra() -- JJ: New, this is the VP era scaling
			if iEra == 0 then
				iEra = 1
			end
			for city in player:Cities() do
				if city:IsHasBuilding(buildingAssemblyPlantID) then
					city:ChangeProduction(15 * iEra * iMod)
				end
			end
		end
	end
	)
	
Decisions_AddCivilisationSpecific(civilisationID, "Decisions_ArsenalOfDemocracy", Decisions_ArsenalOfDemocracy)
-------------------------------------------------------------------------------------------------------------------------
-- America (Roosevelt): Create the Emergency Relief Administration
-------------------------------------------------------------------------------------------------------------------------
local buildingStockExchangeID		= GameInfoTypes["BUILDING_STOCK_EXCHANGE"]
local policyEmergencyReliefFundID	= GameInfoTypes["POLICY_JFD_EMERGENCY_RELIEF_ADMIN"]
local techElectricityID				= GameInfoTypes["TECH_ELECTRICITY"]

local Decisions_EmergencyReliefAdmin = {}
	Decisions_EmergencyReliefAdmin.Name = "TXT_KEY_DECISIONS_JFD_AMERICA_ROOSEVELT_EMERGENCY_RELIEF_ADMINISTRATION"
	Decisions_EmergencyReliefAdmin.Desc = "TXT_KEY_DECISIONS_JFD_AMERICA_ROOSEVELT_EMERGENCY_RELIEF_ADMINISTRATION_DESC"
	HookDecisionCivilizationIcon(Decisions_EmergencyReliefAdmin, "CIVILIZATION_JFD_AMERICA_ROOSEVELT")
	Decisions_EmergencyReliefAdmin.CanFunc = (
	function(player)
		if player:GetCivilizationType() ~= civilisationID then return false, false end
		if load(player, "Decisions_EmergencyReliefAdmin") == true then
			--local goldInvested = GetPersistentProperty("JFD_EmergencyReliefFund") or 10
			Decisions_EmergencyReliefAdmin.Desc = Locale.ConvertTextKey("TXT_KEY_DECISIONS_JFD_AMERICA_ROOSEVELT_EMERGENCY_RELIEF_ADMINISTRATION_ENACTED_DESC")
			return false, false, true
		end
		
		--Decisions_EmergencyReliefAdmin.Desc = Locale.ConvertTextKey("TXT_KEY_DECISIONS_JFD_AMERICA_ROOSEVELT_EMERGENCY_RELIEF_ADMINISTRATION_DESC")
		
		local goldCost = mathCeil(600 * iMod * ((Game.GetGameTurn()/100)+1)) -- JJ: These two lines are new
		Decisions_EmergencyReliefAdmin.Desc = Locale.ConvertTextKey("TXT_KEY_DECISIONS_JFD_AMERICA_ROOSEVELT_EMERGENCY_RELIEF_ADMINISTRATION_DESC", goldCost)

		if player:GetNumResourceAvailable(iMagistrate, false) < 1 	then return true, false end
		if player:GetGold() < goldCost then return true, false end
		if (not Teams[player:GetTeam()]:IsHasTech(techElectricityID))	then return true, false end

		return true, true
	end
	)
	
	Decisions_EmergencyReliefAdmin.DoFunc = (
	function(player)
		player:ChangeNumResourceTotal(iMagistrate, -1)
		player:SetNumFreePolicies(1)
		player:SetNumFreePolicies(0)
		player:SetHasPolicy(policyEmergencyReliefFundID, true)
		--if player:IsActivePlayer() then -- JJ: Get rid of the popup window and stop requiring the player to decide a gold amount (AI does not understand)
		--	LuaEvents.JFD_ShowChooseEmergencyReliefFundGoldPopup()
		--else
		local goldCost = mathCeil(600 * iMod * ((Game.GetGameTurn()/100)+1)) -- mathCeil(player:GetGold() * 20/100) -- JJ: Constant gold cost now
		player:ChangeGold(-goldCost)
		--end
		save(player, "Decisions_EmergencyReliefAdmin", true)
		JFD_SendWorldEvent(player:GetID(), Locale.ConvertTextKey("TXT_KEY_JFD_WORLD_EVENTS_AMERICA_ROOSEVELT_EMERGENCY_RELIEF_FUND"))
	end
	)
	
	Decisions_EmergencyReliefAdmin.Monitors = {}
	Decisions_EmergencyReliefAdmin.Monitors[GameEvents.DeclareWar] =  (
	function(teamID, otherTeamID)
		local warPlayer = Players[Teams[teamID]:GetLeaderID()]
		local player = Players[Teams[otherTeamID]:GetLeaderID()]
		if (player:GetCivilizationType() ~= civilisationID and player:IsEverAlive()) then return end
		if load(player, "Decisions_EmergencyReliefAdmin") == true then
			--local goldInvested = GetPersistentProperty("JFD_EmergencyReliefFund") or (player:GetCalculateGoldRate() * 20 / 100) -- JJ: Got rid of the gold decision mechanic
			local iEra = player:GetCurrentEra() -- JJ: New, this is the VP era scaling
			if iEra == 0 then
				iEra = 1
			end
			for city in player:Cities() do -- JJ: Count number of cities the player has
				if city:IsHasBuilding(buildingStockExchangeID) then
					player:ChangeGold(30 * iMod * iEra)
				end
			end
			--if player:IsActivePlayer() then -- JJ: Removed
			--	player:AddNotification(NotificationTypes["NOTIFICATION_GENERIC"], Locale.ConvertTextKey("TXT_KEY_JFD_EMERGENCY_RELIEF_FUND_RETURN", goldInvested, warPlayer:GetCivilizationShortDescription()), Locale.ConvertTextKey("TXT_KEY_JFD_EMERGENCY_RELIEF_FUND_SHORT"), -1, -1)
			--end
		end
	end
	)
	
Decisions_AddCivilisationSpecific(civilisationID, "Decisions_EmergencyReliefAdmin", Decisions_EmergencyReliefAdmin)
--=======================================================================================================================
--=======================================================================================================================
