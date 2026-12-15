local slot0_0
slot0_0 = class("RivalInfoLayer", import("..base.BaseUI"))
slot0_0.TYPE_DISPLAY = 1
slot0_0.TYPE_BATTLE = 2

slot0_0.getUIName = function(slot0)
	return "RivalInfoUI"
end

slot0_0.setRival = function(slot0, slot1)
	slot0.rivalVO = slot1
end

slot0_0.didEnter = function(slot0_1)
	pg.UIMgr.GetInstance():LoadingOn()
	onButton(slot0_1, findTF(slot0_1._tf, "bg"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot0_1.shipCardTpl = slot0_1._tf:Find("ShipCardTpl")
	slot0_1.startBtn = findTF(slot0_1._tf, "ships_container/start_btn")

	setActive(slot0_1.startBtn, false)
	setActive(findTF(slot0_1._tf, "info/title_miex"), slot0_1.contextData.type == slot0_1.TYPE_BATTLE)
	onButton(slot0_1, slot0_1.startBtn, function ()
		slot0_1:emit(RivalInfoMediator.START_BATTLE)
	end, SFX_CONFIRM)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	slot0_1:initRivalInfo()

	slot0_1.isRealName = false
	slot0_1.realNameToggle = slot0_1._tf:Find("info/real_name")

	onToggle(slot0_1, slot0_1.realNameToggle, function (slot0)
		slot0_1.isRealName = slot0

		slot0_1:UpdateNames()
	end, SFX_PANEL)
	setActive(slot0_1.realNameToggle, SettingsConst.GetConfigSettingsActivate(SettingsConst.DisplayCustomShipName))
end

slot0_0.UpdateNames = function(slot0)
	local slot7
	for slot4, slot5 in pairs(slot0.names) do
		slot7 = slot5[2]

		setText(findTF(slot5[1], "content/info/name_mask/name"), slot0.isRealName and slot7:GetDefaultName() or slot7:getName())
	end
end

slot0_0.initRivalInfo = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot11, slot12, slot13, slot1_1, slot9_1, slot10_1
	setText(findTF(slot0_1._tf, "info/name/container/name"), slot0_1.rivalVO.name)
	setText(findTF(slot0_1._tf, "info/name/container/lv"), "Lv." .. slot0_1.rivalVO.level)
	setActive(findTF(slot0_1._tf, "info/rank"), slot0_1.rivalVO.rank ~= nil)
	setActive(findTF(slot0_1._tf, "info/medal"), slot0_1.rivalVO.rank ~= nil)
	setActive(findTF(slot0_1._tf, "info/medal/Text"), slot0_1.rivalVO.rank ~= nil)

	if slot0_1.rivalVO.rank then
		local slot2_1, slot3_1
		setText(findTF(slot0_1._tf, "info/rank/container/value"), slot0_1.rivalVO.rank)

		slot1 = SeasonInfo.getMilitaryRank(slot0_1.rivalVO.score, slot0_1.rivalVO.rank)
		slot2_1 = findTF(slot0_1._tf, "info/medal")
		slot2_1 = slot2_1:GetComponent(typeof(Image))
		slot3_1 = findTF(slot0_1._tf, "info/medal/Text")
		slot3_1 = slot3_1:GetComponent(typeof(Image))
		slot4 = SeasonInfo.getEmblem(slot0_1.rivalVO.score, slot0_1.rivalVO.rank)

		LoadSpriteAsync("emblem/" .. slot4, "", function (slot0)
			slot2_1.sprite = slot0

			slot3_1:SetNativeSize()
		end)
		LoadSpriteAsync("emblem/n_" .. slot4, "", function (slot0)
			slot3_1.sprite = slot0

			slot3_1:SetNativeSize()
		end)
	end

	slot0_1.names = {}

	slot1_1 = function(slot0, slot1)
		flushShipCard(slot0, slot1)
		setScrollText(findTF(slot0, "content/info/name_mask/name"), slot1:GetColorName(getProxy(PlayerProxy):getRawData():ShouldCheckCustomName() and slot1:GetDefaultName() or slot1:getName()))
	end

	slot2 = function(slot0, slot1, slot2, slot3)
		local slot4
		slot4 = cloneTplTo(slot0_1.shipCardTpl, slot2)

		setActive(slot4, true)

		slot4.localScale = Vector3(1.1, 1.1, 1)

		setActive(slot4:Find("content"), slot3 ~= nil)
		setActive(slot4:Find("empty"), slot3 == nil)

		if slot3 then
			slot1_1(slot4, slot3)
			table.insert(slot0_1.names, {
				slot4,
				slot3
			})
		end
	end

	slot3 = slot0_1._tf:Find("ships_container/ships/main")
	slot4 = #slot0_1.rivalVO.mainShips

	for slot8 = 1, 3 do
		slot2(slot4, slot8, slot3, slot0_1.rivalVO.mainShips[slot8])
	end

	slot5 = slot0_1._tf:Find("ships_container/ships/vanguard")
	slot6 = #slot0_1.rivalVO.vanguardShips

	for slot10_1 = 1, 3 do
		slot2(slot6, slot10_1, slot5, slot0_1.rivalVO.vanguardShips[slot10_1])
	end

	slot7 = slot0_1._tf
	slot7 = slot7:Find("ships_container/main_comprehensive")
	slot8 = slot0_1._tf
	slot8 = slot8:Find("ships_container/vanguard_comprehensive")
	slot9_1 = slot0_1._tf
	slot9_1 = slot9_1:Find("ships_container/main_comprehensive/Text")
	slot10_1 = slot0_1._tf
	slot10_1 = slot10_1:Find("ships_container/vanguard_comprehensive/Text")
	slot11 = slot0_1.rivalVO
	slot12 = slot0_1.rivalVO
	slot12 = slot12:GetGearScoreSum(TeamType.Vanguard)
	slot13 = LeanTween.value(go(slot9_1), 0, slot11:GetGearScoreSum(TeamType.Main), 0.5)

	slot13:setOnUpdate(System.Action_float(function (slot0)
		setText(slot9_1, math.floor(slot0))
	end))

	slot13 = LeanTween.value(go(slot10_1), 0, slot12, 0.5)
	slot13 = slot13:setOnUpdate(System.Action_float(function (slot0)
		setText(slot10_1, math.floor(slot0))
	end))

	slot13:setOnComplete(System.Action(function ()
		setActive(slot0_1.startBtn, slot0_1.contextData.type == slot0_1.TYPE_BATTLE)
		pg.UIMgr.GetInstance():LoadingOff()
	end))
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance().UIMain)
end

return slot0_0
