local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0 = class("NewBattleResultPlayerAniamtion")

slot0.Ctor = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot0.playerLv = slot1
	slot0.playerExp = slot2
	slot0.playerExpBar = slot3
	slot0.newPlayer = slot4
	slot0.oldPlayer = slot5
end

slot0.SetUp = function(slot0_1, slot1)
	parallelAsync({
		function (slot0)
			slot0_1:LevelAnimation(slot0)
		end,
		function (slot0)
			slot0_1:ExpAnimation(slot0)
		end,
		function (slot0)
			slot0_1:ExpBarAnimation(slot0)
		end
	}, slot1)
end

slot0.LevelAnimation = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot0_1.oldPlayer.level
	slot3 = slot0_1.newPlayer.level

	if slot2 == slot3 then
		slot0_1.playerLv.text = "Lv." .. slot3

		slot1()

		return
	end

	LeanTween.value(slot0_1.playerLv.gameObject, slot2, slot3, 1.5):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.playerLv.text = "Lv." .. math.ceil(slot0)
	end)):setOnComplete(System.Action(slot1))
end

slot0.ExpAnimation = function(slot0_1, slot1)
	LeanTween.value(slot0_1.playerExp.gameObject, 0, NewBattleResultUtil.GetPlayerExpOffset(slot0_1.oldPlayer, slot0_1.newPlayer), 1.5):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.playerExp.text = "+" .. math.ceil(slot0)
	end)):setOnComplete(System.Action(slot1))
end

slot1_0 = function(slot0_1, slot1)
	local slot4_1
	slot4_1 = getConfigFromLevel1(pg.user_level, slot0_1.newPlayer.level).exp_interval

	LeanTween.value(slot0_1.playerExpBar.gameObject, slot0_1.oldPlayer.exp, slot0_1.newPlayer.exp, 1.5):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.playerExpBar.fillAmount = slot0 / slot4_1
	end)):setOnComplete(System.Action(slot1))
end

slot2_0 = function(slot0_1, slot1)
	LeanTween.value(slot0_1.playerExpBar.gameObject, slot0_1.oldPlayer.exp / getConfigFromLevel1(pg.user_level, slot0_1.oldPlayer.level).exp_interval, 1, 1):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.playerExpBar.fillAmount = slot0
	end)):setOnComplete(System.Action(slot1))
end

slot3_0 = function(slot0_1, slot1)
	LeanTween.value(slot0_1.playerExpBar.gameObject, 0, slot0_1.newPlayer.exp / getConfigFromLevel1(pg.user_level, slot0_1.newPlayer.level).exp_interval, 1):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.playerExpBar.fillAmount = slot0
	end)):setOnComplete(System.Action(slot1))
end

slot4_0 = function(slot0_1, slot1)
	LeanTween.value(slot0_1.playerExpBar.gameObject, 0, 1, 1):setOnUpdate(System.Action_float(function (slot0)
		slot0_1.playerExpBar.fillAmount = slot0
	end)):setRepeat(slot0_1.newPlayer.level - (slot0_1.oldPlayer.level + 1)):setOnComplete(System.Action(slot1))
end

slot5_0 = function(slot0_1, slot1)
	local slot4
	slot4 = {}

	table.insert(slot4, function (slot0)
		slot2_0(slot0_1, slot0)
	end)

	if slot0_1.oldPlayer.level + 1 ~= slot0_1.newPlayer.level then
		table.insert(slot4, function (slot0)
			slot4_0(slot0_1, slot0)
		end)
	end

	table.insert(slot4, function (slot0)
		slot3_0(slot0_1, slot0)
	end)
	seriesAsync(slot4, slot1)
end

slot0.ExpBarAnimation = function(slot0, slot1)
	if slot0.oldPlayer.level == slot0.newPlayer.level then
		slot1_0(slot0, slot1)
	else
		slot5_0(slot0, slot1)
	end
end

slot0.Dispose = function(slot0)
	local slot6
	for slot4, slot5 in ipairs({
		"playerLv",
		"playerExp",
		"playerExpBar"
	}) do
		slot6 = slot0[slot5].gameObject

		if LeanTween.isTweening(slot6) then
			LeanTween.cancel(slot6)
		end
	end
end

return slot0
