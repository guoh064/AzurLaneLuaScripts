local slot0, slot1_0, slot2_0
slot0 = class("AirForceOfDragonEmperyUI", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "AirForceOfDragonEmperyUI"
end

slot1_0 = {
	"J-20",
	"J-10",
	"J-15",
	"FC-1",
	"FC-31"
}
slot2_0 = {
	"fighterplane_J20_tip",
	"fighterplane_J10_tip",
	"fighterplane_J15_tip",
	"fighterplane_FC1_tip",
	"fighterplane_FC31_tip"
}

slot0.init = function(slot0)
	slot0.itemList = {}
	slot4 = "List"

	for slot4 = 0, slot0._tf:Find(slot4).childCount - 1 do
		slot5 = slot0._tf:Find("List"):GetChild(slot4)

		setImageAlpha(slot5:Find("Button"), 0.5)
		table.insert(slot0.itemList, slot5)
	end

	slot0.currentNameImage = slot0._tf:Find("FighterName")
	slot0.currentFighterImage = slot0._tf:Find("FighterImage")
	slot0.currentFighterDesc = slot0._tf:Find("FighterProgress")

	setImageAlpha(slot0.currentNameImage, 0)
	setImageAlpha(slot0.currentFighterImage, 0)

	slot0.BattleTimes = slot0._tf:Find("BattleTimes")
end

slot0.SetActivityData = function(slot0, slot1)
	slot0.activity = slot1
end

slot0.GetFighterData = function(slot0, slot1)
	return slot0.activity:getKVPList(1, slot1) or 0, slot0.activity:getKVPList(2, slot1) == 1
end

slot0.GetActivityProgress = function(slot0)
	local slot3, slot4
	slot1 = slot0.activity:GetMaxProgress()
	slot2 = slot0.activity:GetPerDayCount()
	slot3 = 0
	slot4 = slot0.activity:GetLevelCount()

	for slot8 = 1, slot4 do
		slot3 = slot3 + (slot0.activity:getKVPList(1, slot8) or 0)
	end

	slot5 = pg.TimeMgr.GetInstance()

	return slot3, math.min((slot5:DiffDay(slot0.activity.data1, slot5:GetServerTime()) + 1) * slot2, slot1)
end

slot0.didEnter = function(slot0_1)
	local slot1, slot3, slot5, slot4_1
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("Back"), function ()
		slot0_1:closeView()
	end, SOUND_BACK)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.fighterplane_help.tip
		})
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	slot4_1 = function()
		local slot2, slot3, slot0_2
		slot0_2 = slot0_1.contextData.index

		slot2 = function()
			local slot1, slot2, slot3
			slot1 = slot0_1.activity:getConfig("config_client").stages
			slot2 = math.floor(#slot1 / slot0_1.activity:GetLevelCount())
			slot3 = slot2 * (slot0_2 - 1) + 1

			slot0_1:emit(AirForceOfDragonEmperyMediator.ON_BATTLE, slot1[math.random(slot3, math.min(slot3 + slot2 - 1, #slot1))])
		end

		if slot0_1.activity:GetPerLevelProgress() <= slot0_1:GetFighterData(slot0_2) then
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				content = i18n("fighterplane_complete_tip"),
				onYes = slot2
			})
		else
			slot2()
		end
	end

	slot5 = SFX_FIGHTER_BATTLE

	onButton(slot0_1, slot3:Find("Battle"), slot4_1, slot5)

	for slot4_1, slot5 in ipairs(slot0_1.itemList) do
		onButton(slot0_1, slot5, function ()
			slot0_1:SwitchIndex(slot4_1)
		end, SFX_FIGHTER_SWITCH)
	end

	slot1 = getProxy(PlayerProxy):getRawData()
	slot0_1.contextData.index = nil

	slot0_1:SwitchIndex(slot0_1.contextData.index or PlayerPrefs.GetInt("AirFightIndex_" .. slot1.id, 1))
	slot0_1:UpdateView()
end

slot0.willExit = function(slot0)
	PlayerPrefs.SetInt("AirFightIndex_" .. getProxy(PlayerProxy):getRawData().id, slot0.contextData.index)
	PlayerPrefs.Save()
	LeanTween.cancel(go(slot0.currentNameImage))
	LeanTween.cancel(go(slot0.currentFighterImage))
	LeanTween.cancel(go(slot0.currentFighterDesc:Find("Desc/Text")))
	LeanTween.cancel(go(slot0.currentFighterDesc:Find("Progress")))
end

slot0.UpdateView = function(slot0)
	for slot4, slot5 in ipairs(slot0.itemList) do
		slot6, slot7 = slot0:GetFighterData(slot4)
		slot8 = slot0.itemList[slot4]

		UIItemList.StaticAlign(slot8:Find("Progress"), slot8:Find("Progress"):GetChild(0), slot6)
	end

	slot0:UpdateFighter(slot0.contextData.index)

	slot1, slot2 = slot0:GetActivityProgress()

	setText(slot0.BattleTimes, slot2 - slot1)
	slot0:CheckActivityUpdate()
end

slot0.SwitchIndex = function(slot0_1, slot1_1)
	local slot2, slot6, slot5_1, slot7_1, slot8_1
	if slot1_1 == nil or slot1_1 == slot0_1.contextData.index then
		return
	end

	if slot0_1.contextData.index then
		slot2 = slot0_1.itemList[slot0_1.contextData.index]

		setActive(slot2:Find("Selected"), false)
		setImageAlpha(slot2:Find("Button"), 0.5)
	end

	slot0_1.contextData.index = slot1_1
	slot2 = slot0_1.itemList[slot0_1.contextData.index]

	setActive(slot2:Find("Selected"), true)
	setImageAlpha(slot2:Find("Button"), 1)
	slot0_1:UpdateFighter(slot1_1);
	(function ()
		local slot0_2, slot1_2, slot2_2, slot3_2, slot4_2, slot5_2
		slot0_2 = nil
		slot1_2 = slot0_1.currentFighterImage:GetComponent(typeof(Image))
		slot2_2 = tf(slot0_1.currentFighterImage)

		LeanTween.cancel(go(slot0_1.currentFighterImage))

		slot3_2 = nil
		slot4_2 = slot0_1.currentNameImage:GetComponent(typeof(Image))
		slot5_2 = tf(slot0_1.currentNameImage)

		LeanTween.cancel(go(slot0_1.currentNameImage))
		parallelAsync({
			function (slot0)
				local slot1
				slot1 = slot1_2.color.a

				if slot1 < 0.05 then
					slot0()

					return
				end

				LeanTween.alpha(slot2_2, 0, slot1 * 0.2):setOnComplete(System.Action(slot0))
			end,
			function (slot0)
				local slot1
				slot1 = slot4_2.color.a

				if slot1 < 0.05 then
					slot0()

					return
				end

				LeanTween.alpha(slot5_2, 0, slot1 * 0.2):setOnComplete(System.Action(slot0))
			end,
			function (slot0_3)
				slot0_1._loader:RemoveInst(slot0_1.currentFighterImage)
				slot0_1._loader:RegisterInst(slot0_1.currentFighterImage, slot0_1._loader:GetAsset("ui/AirForceOfDragonEmperyUI_atlas", slot1_0[slot1_1], typeof(Sprite), true, function (slot0)
					slot0_2 = slot0

					slot0_3()
				end))
			end,
			function (slot0_3)
				slot0_1._loader:RemoveInst(slot0_1.currentNameImage)
				slot0_1._loader:RegisterInst(slot0_1.currentNameImage, slot0_1._loader:GetAsset("ui/AirForceOfDragonEmperyUI_atlas", slot1_0[slot1_1] .. "_BG", typeof(Sprite), true, function (slot0)
					slot3_2 = slot0

					slot0_3()
				end))
			end
		}, function ()
			slot1_2.enabled = true
			slot1_2.sprite = slot0_2

			LeanTween.alpha(slot2_2, 1, 0.2)

			slot4_2.enabled = true
			slot4_2.sprite = slot3_2

			LeanTween.alpha(slot5_2, 1, 0.2)
		end)
	end)();
	(function ()
		local slot0
		slot0 = slot0_1.currentFighterDesc:Find("Desc/Text")

		LeanTween.cancel(slot0)
		slot0:GetComponent("ScrollText"):SetText(i18n(slot2_0[slot1_1]))
		LeanTween.textAlpha(slot0, 1, 0.5):setFrom(0)
	end)()

	slot5_1, slot6 = slot0_1:GetFighterData(slot1_1)
	slot7_1 = slot0_1.currentFighterDesc:Find("Progress")
	slot8_1 = slot0_1.activity:GetPerLevelProgress()

	UIItemList.StaticAlign(slot7_1, slot7_1:GetChild(0), slot8_1, function (slot0, slot1, slot2)
		if not slot0 == UIItemList.EventUpdate then
			return
		end

		setActive(slot2:GetChild(0), slot1 + 1 <= slot5_1)

		slot2:GetChild(0).localScale = Vector3(0, 1, 1)
	end)
	LeanTween.cancel(go(slot7_1))
	LeanTween.value(go(slot7_1), 0, 1, slot8_1 * 0.2):setOnUpdate(System.Action_float(function (slot0)
		for slot4 = 0, 2 do
			slot7_1:GetChild(slot4):GetChild(0).localScale = Vector3(math.clamp(slot8_1 * slot0 - slot4, 0, 1), 1, 1)
		end
	end))
	slot0_1._loader:GetImageSprite("ui/AirForceOfDragonEmperyUI_atlas", slot1_0[slot1_1] .. "_Text", slot0_1.currentFighterDesc:Find("Name"), true)
end

slot0.UpdateFighter = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7_1
	slot2, slot3 = slot0_1:GetFighterData(slot1)
	slot4 = slot0_1.itemList[slot1]
	slot7_1 = slot4:Find("Progress")

	UIItemList.StaticAlign(slot4:Find("Progress"), slot7_1:GetChild(0), slot2)

	slot5 = slot0_1.currentFighterDesc
	slot6 = slot0_1.activity
	slot6 = slot6:getConfig("config_client").awards[slot1]
	slot7_1 = {
		type = slot6[1],
		id = slot6[2],
		count = slot6[3]
	}

	updateDrop(slot5:Find("Item"), slot7_1)
	setActive(slot5:Find("ItemMask"), slot3)
	onButton(slot0_1, slot5:Find("Item"), function ()
		slot0_1:emit(BaseUI.ON_DROP, slot7_1)
	end, SFX_PANEL)
end

slot0.CheckActivityUpdate = function(slot0)
	local slot2
	slot1 = slot0.activity:GetPerLevelProgress()
	slot2 = slot0.activity:GetLevelCount()

	for slot6 = 1, slot2 do
		slot7, slot8 = slot0:GetFighterData(slot6)

		if slot1 <= slot7 and not slot8 then
			slot0:emit(AirForceOfDragonEmperyMediator.ON_ACTIVITY_OPREATION, {
				cmd = 2,
				activity_id = slot0.activity.id,
				arg1 = slot6
			})

			return
		end
	end
end

return slot0
