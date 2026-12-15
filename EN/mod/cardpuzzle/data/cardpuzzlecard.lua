local slot0_0
slot0_0 = class("CardPuzzleCard", BaseVO)
slot0_0.CARD_TYPE = {
	ATTACK = 1,
	ABILITY = 3,
	TACTIC = 2
}

slot0_0.CreateByNetData = function(slot0)
	local slot1
	slot1 = {}

	for slot5 = 1, slot0.num do
		table.insert(slot1, slot0_0.New({
			configId = slot0.id
		}))
	end

	return slot1
end

slot0_0.bindConfigTable = function(slot0)
	return pg.card_template
end

slot0_0.GetIconPath = function(slot0)
	return slot0_0.GetCardIconPath(slot0:getConfig("icon"))
end

slot0_0.GetConfigId = function(slot0)
	return slot0.configId
end

slot0_0.GetName = function(slot0)
	return slot0:getConfig("name")
end

slot0_0.GetCost = function(slot0)
	return slot0:getConfig("cost")
end

slot0_0.GetType = function(slot0)
	return slot0:getConfig("card_type")
end

slot0_0.GetDesc = function(slot0)
	return slot0:getConfig("discript")
end

slot0_0.GetRarity = function(slot0)
	return slot0:getConfig("rarity")
end

slot0_0.GetEffects = function(slot0)
	return {
		{
			keywords = {}
		}
	}
end

slot0_0.GetKeywords = function(slot0)
	return slot0_0.GetCardKeyWord(slot0:getConfig("label"))
end

slot0_0.GetCardKeyWord = function(slot0)
	return _.map(slot0, function (slot0)
		return pg.puzzle_card_affix[slot0]
	end)
end

slot0_0.GetCardIconPath = function(slot0)
	return "RogueCards/" .. slot0
end

return slot0_0
