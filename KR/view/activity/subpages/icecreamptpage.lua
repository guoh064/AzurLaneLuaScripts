local slot0_0
slot0_0 = class("IcecreamPTPage", import(".TemplatePage.PtTemplatePage"))
slot0_0.FADE_TIME = 0.5
slot0_0.SHOW_TIME = 1
slot0_0.FADE_OUT_TIME = 0.5
slot0_0.Menu_Ani_Open_Time = 0.5
slot0_0.Menu_Ani_Close_Time = 0.3
slot0_0.PosList = {
	188,
	70,
	-55,
	-178
}
slot0_0.Icecream_Save_Tag_Pre = "Icecream_Tag_"

slot0_0.OnDataSetting = function(slot0)
	slot0_0.super.OnDataSetting(slot0)

	slot0.specialPhaseList = slot0.activity:getConfig("config_data")
	slot0.selectedList = slot0:getSelectedList()
	slot0.curSelectOrder = 0
	slot0.curSelectIndex = 0
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	slot0:findUI()
	slot0:initMainPanel()
	slot0:addListener()
	slot0:initSD()
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2, slot3 = slot0.ptData:GetLevelProgress()

	setText(slot0.step, slot1)

	if isActive(slot0.specialTF) then
		setActive(slot0.specialTF, false)
	end

	slot0:updateIcecream()
	slot0:updateMainSelectPanel()
	setActive(slot0.openBtn, slot0:isFinished())
	setActive(slot0.shareBtn, slot0:isFinished())
end

slot0_0.OnDestroy = function(slot0)
	if slot0.spine then
		slot0.spine.transform.localScale = Vector3.one

		pg.PoolMgr.GetInstance():ReturnSpineChar("salatuojia_8", slot0.spine)

		slot0.spine = nil
	end

	if slot0.shareGo then
		PoolMgr.GetInstance():ReturnUI("IcecreamSharePage", slot0.shareGo)

		slot0.shareGo = nil
	end
end

slot0_0.findUI = function(slot0)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18
	slot0.shareBtn = slot0.bg:Find("Logo/share_btn")
	slot0.icecreamTF = slot0.bg:Find("Icecream")
	slot0.openBtn = slot0.bg:Find("open_btn")
	slot0.helpBtn = slot0.bg:Find("help_btn")
	slot0.specialTF = slot0._tf:Find("Special")
	slot0.backBG = slot0.specialTF:Find("BG")
	slot0.menuTF = slot0.specialTF:Find("Menu")
	slot0.mainPanel = slot0.menuTF:Find("MainPanel")
	slot0.mainToggleTFList = {}

	for slot4 = 1, 4 do
		slot0.mainToggleTFList[slot4] = slot0.mainPanel:GetChild(slot4 - 1)
	end

	slot0.secondPanel = slot0.menuTF:Find("SecondList")
	slot0.selectBtn = slot0.menuTF:Find("SelectBtn")
	slot0.mainPanelCG = GetComponent(slot0.mainPanel, "CanvasGroup")
	slot0.secondPanelCG = GetComponent(slot0.secondPanel, "CanvasGroup")
	slot0.selectBtnImg = GetComponent(slot0.selectBtn, "Image")
	slot0.resTF = slot0._tf:Find("Res")
	slot2 = slot0.resTF:Find("1/2")
	slot3 = slot0.resTF:Find("1/3")
	slot4 = slot0.resTF:Find("2/1/1")
	slot5 = slot0.resTF:Find("2/1/2")
	slot6 = slot0.resTF:Find("2/1/3")
	slot7 = slot0.resTF:Find("2/2/1")
	slot8 = slot0.resTF:Find("2/2/2")
	slot9 = slot0.resTF:Find("2/2/3")
	slot10 = slot0.resTF:Find("2/3/1")
	slot11 = slot0.resTF:Find("2/3/2")
	slot12 = slot0.resTF:Find("2/3/3")
	slot13 = slot0.resTF:Find("3/1")
	slot14 = slot0.resTF:Find("3/2")
	slot15 = slot0.resTF:Find("3/3")
	slot16 = slot0.resTF:Find("4/1")
	slot17 = slot0.resTF:Find("4/2")
	slot18 = slot0.resTF:Find("4/3")
	slot0.iconTable = {
		["1"] = {
			slot0.resTF:Find("1/1"),
			slot2,
			slot3
		},
		["21"] = {
			slot4,
			slot5,
			slot6
		},
		["22"] = {
			slot7,
			slot8,
			slot9
		},
		["23"] = {
			slot10,
			slot11,
			slot12
		},
		["3"] = {
			slot13,
			slot14,
			slot15
		},
		["4"] = {
			slot16,
			slot17,
			slot18
		}
	}
	slot0.icecreamResTF = slot0._tf:Find("Icecream")
	slot0.mainToggleSelectedTF = {}
	slot0.mainToggleUnlockTF = {}

	for slot22, slot23 in ipairs(slot0.mainToggleTFList) do
		slot0.mainToggleSelectedTF[slot22] = slot23:GetChild(1)
		slot0.mainToggleUnlockTF[slot22] = slot23:GetChild(0)
	end
end

slot0_0.addListener = function(slot0_1)
	local slot1
	if IsUnityEditor then
		slot1 = slot0_1.bg

		onButton(slot0_1, slot1:Find("Logo"), function ()
			for slot3 = 1, 4 do
				PlayerPrefs.SetInt(slot0_0.Icecream_Save_Tag_Pre .. slot3, 0)
			end
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot7
		slot0, slot1, slot2 = slot0_1.ptData:GetLevelProgress()
		slot3 = table.indexof(slot0_1.specialPhaseList, slot0, 1)

		if slot3 then
			slot0_1:openMainPanel(slot3)
		else
			slot4 = {}
			slot5 = slot0_1.ptData:GetAward()
			slot7 = getProxy(PlayerProxy):getData()

			if slot5.type == DROP_TYPE_RESOURCE and slot5.id == PlayerConst.ResGold and slot7:GoldMax(slot5.count) then
				table.insert(slot4, function (slot0)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						content = i18n("gold_max_tip_title") .. i18n("award_max_warning"),
						onYes = slot0
					})
				end)
			end

			seriesAsync(slot4, function ()
				local slot0, slot1
				slot0, slot1 = slot0_1.ptData:GetResProgress()

				slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
					cmd = 1,
					activity_id = slot0_1.ptData:GetId(),
					arg1 = slot1
				})
			end)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.openBtn, function ()
		slot0_1:openMainPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.icecream_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shareBtn, function ()
		slot0_1:share()
	end, SFX_PANEL)
end

slot0_0.initMainPanel = function(slot0_1)
	local slot5, slot4_1
	slot4_1 = function()
		slot0_1:closeSpecial()

		if slot0_1:isFinished() then
			setActive(slot0_1.openBtn, true)
		end
	end

	slot5 = SFX_CANCEL

	onButton(slot0_1, slot0_1.backBG, slot4_1, slot5)

	for slot4_1, slot5 in ipairs(slot0_1.mainToggleTFList) do
		onToggle(slot0_1, slot5, function (slot0)
			local slot1, slot2, slot3, slot10
			if slot0 == true then
				slot0_1.curSelectOrder = slot4_1
				slot1 = slot0_0.PosList[slot4_1]

				setLocalPosition(slot0_1.secondPanel, {
					y = slot1
				})
				setLocalPosition(slot0_1.selectBtn, {
					y = slot1
				})

				slot2 = nil

				if slot4_1 == 1 then
					slot2 = slot0_1.iconTable["1"]
				elseif slot4_1 == 2 then
					slot2 = slot0_1.iconTable[2 .. slot0_1.selectedList[1]]
				elseif slot4_1 == 3 then
					slot2 = slot0_1.iconTable["3"]
				elseif slot4_1 == 4 then
					slot2 = slot0_1.iconTable["4"]
				end

				slot3 = {}

				for slot7_2 = 1, 3 do
					slot3[slot7_2] = slot0_1.secondPanel:GetChild(slot7_2)
				end

				for slot7_2 = 1, 3 do
					slot10 = slot3[slot7_2]

					setImageSprite(slot10:Find("icon"), getImageSprite(slot2[slot7_2]), true)
					onToggle(slot0_1, slot3[slot7_2], function (slot0)
						local slot1
						if slot0 == true then
							slot1 = Clone(slot0_1.selectedList)
							slot1[slot0_1.curSelectOrder] = slot7_2

							slot0_1:updateIcecream(slot1)
							slot0_1:openSelectBtn()

							slot0_1.curSelectIndex = slot7_2
						else
							setActive(slot0_1.selectBtn, false)

							slot0_1.curSelectIndex = 0
						end
					end, SFX_PANEL)
				end

				for slot7 = 1, 3 do
					triggerToggle(slot3[slot7], false)
				end

				slot0_1:openSecondPanel()
				setActive(slot0_1.selectBtn, false)
			else
				slot0_1.curSelectOrder = 0

				setActive(slot0_1.secondPanel, false)
				setActive(slot0_1.selectBtn, false)
			end

			slot0_1:updateMainSelectPanel()
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.selectBtn, function ()
		local slot0, slot1
		if not slot0_1:isFinished() then
			if slot0_1.curSelectIndex then
				slot0, slot1 = slot0_1.ptData:GetResProgress()

				slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
					cmd = 1,
					activity_id = slot0_1.ptData:GetId(),
					arg1 = slot1,
					arg2 = slot0_1.curSelectIndex,
					callback = function ()
						slot0_1.selectedList[slot0_1.curSelectOrder] = slot0_1.curSelectIndex

						slot0_1:closeSpecial()
					end
				})
			end
		else
			slot0_1:changeIndexSelect()
			slot0_1:updateIcecream()
			slot0_1:updateMainSelectPanel()
		end
	end, SFX_PANEL)
end

slot0_0.openMainPanel = function(slot0_1, slot1_1)
	local slot2
	slot0_1.selectedList = slot0_1:getSelectedList()

	setActive(slot0_1.displayBtn, false)
	setActive(slot0_1.slider, false)
	setActive(slot0_1.awardTF, false)
	setActive(slot0_1.progress, false)

	for slot5 = 1, 4 do
		triggerToggle(slot0_1.mainToggleTFList[slot5], false)

		GetComponent(slot0_1.mainToggleTFList[slot5], "Toggle").interactable = slot0_1:isFinished()
	end

	slot0_1:updateMainSelectPanel()
	setActive(slot0_1.specialTF, true)

	slot2 = LeanTween.value(go(slot0_1.mainPanel), 0, 1, slot0_0.Menu_Ani_Open_Time)
	slot2 = slot2:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.mainPanelCG.alpha = slot0
	end))

	slot2:setOnComplete(System.Action(function ()
		slot0_1.mainPanelCG.alpha = 1
	end))

	slot2 = LeanTween.value(go(slot0_1.mainPanel), -391, -271, slot0_0.Menu_Ani_Open_Time)
	slot2 = slot2:setOnUpdate(System.Action_float(function (slot0)
		setLocalPosition(slot0_1.mainPanel, {
			x = slot0
		})
	end))

	slot2:setOnComplete(System.Action(function ()
		setLocalPosition(slot0_1.mainPanel, {
			x = -271
		})

		if slot1_1 and slot1_1 > 0 then
			triggerToggle(slot0_1.mainToggleTFList[slot1_1], true)
		end
	end))
end

slot0_0.closeMainPanel = function(slot0_1)
	local slot1
	slot1 = LeanTween.value(go(slot0_1.mainPanel), 1, 0, slot0_0.Menu_Ani_Close_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.mainPanelCG.alpha = slot0
	end))

	slot1:setOnComplete(System.Action(function ()
		slot0_1.mainPanelCG.alpha = 0

		setActive(slot0_1.specialTF, false)
	end))

	slot1 = LeanTween.value(go(slot0_1.mainPanel), -271, -391, slot0_0.Menu_Ani_Close_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		setLocalPosition(slot0_1.mainPanel, {
			x = slot0
		})
	end))

	slot1:setOnComplete(System.Action(function ()
		setLocalPosition(slot0_1.mainPanel, {
			x = -391
		})
		setActive(slot0_1.specialTF, false)
		slot0_1:updateIcecream()
		setActive(slot0_1.displayBtn, true)
		setActive(slot0_1.slider, true)
		setActive(slot0_1.awardTF, true)
		setActive(slot0_1.progress, true)
	end))
end

slot0_0.openSecondPanel = function(slot0_1)
	local slot1
	setActive(slot0_1.secondPanel, true)

	slot1 = LeanTween.value(go(slot0_1.secondPanel), 0, 1, slot0_0.Menu_Ani_Open_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.secondPanelCG.alpha = slot0
	end))

	slot1:setOnComplete(System.Action(function ()
		slot0_1.secondPanelCG.alpha = 1
	end))

	slot1 = LeanTween.value(go(slot0_1.secondPanel), -646, -213, slot0_0.Menu_Ani_Open_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		setLocalPosition(slot0_1.secondPanel, {
			x = slot0
		})
	end))

	slot1:setOnComplete(System.Action(function ()
		setLocalPosition(slot0_1.secondPanel, {
			x = -213
		})
	end))
end

slot0_0.closeSecondPanel = function(slot0_1)
	local slot1
	slot1 = LeanTween.value(go(slot0_1.secondPanel), 1, 0, slot0_0.Menu_Ani_Close_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.secondPanelCG.alpha = slot0
	end))

	slot1:setOnComplete(System.Action(function ()
		slot0_1.secondPanelCG.alpha = 0

		setActive(slot0_1.secondPanel, false)
	end))

	slot1 = LeanTween.value(go(slot0_1.secondPanel), -213, -646, slot0_0.Menu_Ani_Close_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		setLocalPosition(slot0_1.secondPanel, {
			x = slot0
		})
	end))

	slot1:setOnComplete(System.Action(function ()
		setLocalPosition(slot0_1.secondPanel, {
			x = -646
		})
		setActive(slot0_1.secondPanel, false)
		slot0_1:closeMainPanel()
	end))
end

slot0_0.openSelectBtn = function(slot0_1)
	local slot1
	setLocalPosition(slot0_1.selectBtn, {
		x = 287
	})
	setActive(slot0_1.selectBtn, true)

	slot1 = LeanTween.value(go(slot0_1.selectBtn), 0, 1, slot0_0.Menu_Ani_Open_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		setImageAlpha(slot0_1.selectBtn, slot0)
	end))

	slot1:setOnComplete(System.Action(function ()
		setImageAlpha(slot0_1.selectBtn, 1)
	end))
end

slot0_0.closeSelectBtn = function(slot0_1)
	local slot1
	slot1 = LeanTween.value(go(slot0_1.selectBtn), 1, 0, slot0_0.Menu_Ani_Close_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		setImageAlpha(slot0_1.selectBtn, slot0)
	end))

	slot1:setOnComplete(System.Action(function ()
		setImageAlpha(slot0_1.selectBtn, 0)
		setActive(slot0_1.selectBtn, false)
	end))
end

slot0_0.closeSpecial = function(slot0)
	slot0:closeSelectBtn()
	slot0:closeSecondPanel()
end

slot0_0.updateIcecream = function(slot0, slot1)
	local slot2, slot3, slot5, slot6, slot7, slot8
	slot2 = slot1 or slot0.selectedList

	setActive(slot0.icecreamTF, slot2[1] > 0)

	slot3 = slot0.icecreamTF:Find("1")
	slot4 = slot3:Find("Taste")
	slot5 = slot0.icecreamTF:Find("2")
	slot6 = slot0.icecreamTF:Find("3")
	slot7 = slot0.icecreamTF:Find("4")
	slot8 = slot2[1] and slot2[1] > 0

	if slot8 then
		for slot12, slot13 in pairs(slot2) do
			if slot13 > 0 and slot12 > 1 then
				slot8 = false
			end
		end
	end

	setActive(slot3, slot8)
	setActive(slot5, slot2[2] and slot2[2] > 0)
	setActive(slot6, slot2[3] and slot2[3] > 0)
	setActive(slot7, slot2[4] and slot2[4] > 0)

	if slot8 then
		setImageSprite(slot4, getImageSprite(slot0.icecreamResTF:Find("1_" .. slot2[1])), true)
	end

	if slot2[2] and slot2[2] > 0 then
		setImageSprite(slot5, getImageSprite(slot0.icecreamResTF:Find("2_" .. slot2[1] .. slot2[2])), true)
	end

	if slot2[3] and slot2[3] > 0 then
		setImageSprite(slot6, getImageSprite(slot0.icecreamResTF:Find("3_" .. slot2[3])), true)
	end

	if slot2[4] and slot2[4] > 0 then
		setImageSprite(slot7, getImageSprite(slot0.icecreamResTF:Find("4_" .. slot2[4])), true)
	end
end

slot0_0.updateMainSelectPanel = function(slot0)
	for slot4 = 1, 4 do
		setActive(slot0.mainToggleUnlockTF[slot4], slot0.selectedList[slot4] and slot0.selectedList[slot4] > 0)
	end

	if slot0.curSelectOrder > 0 then
		setActive(slot0.mainToggleUnlockTF[slot0.curSelectOrder], true)
	end

	if slot0.selectedList[1] and slot0.selectedList[1] > 0 then
		setImageSprite(slot0.mainToggleSelectedTF[1], getImageSprite(slot0.iconTable["1"][slot0.selectedList[1]]), true)
		setActive(slot0.mainToggleSelectedTF[1], true)
	else
		setActive(slot0.mainToggleSelectedTF[1], false)
	end

	if slot0.selectedList[2] and slot0.selectedList[2] > 0 then
		setImageSprite(slot0.mainToggleSelectedTF[2], getImageSprite(slot0.iconTable[2 .. slot0.selectedList[1]][slot0.selectedList[2]]), true)
		setActive(slot0.mainToggleSelectedTF[2], true)
	else
		setActive(slot0.mainToggleSelectedTF[2], false)
	end

	if slot0.selectedList[3] and slot0.selectedList[3] > 0 then
		setImageSprite(slot0.mainToggleSelectedTF[3], getImageSprite(slot0.iconTable["3"][slot0.selectedList[3]]), true)
		setActive(slot0.mainToggleSelectedTF[3], true)
	else
		setActive(slot0.mainToggleSelectedTF[3], false)
	end

	if slot0.selectedList[4] and slot0.selectedList[4] > 0 then
		setImageSprite(slot0.mainToggleSelectedTF[4], getImageSprite(slot0.iconTable["4"][slot0.selectedList[4]]), true)
		setActive(slot0.mainToggleSelectedTF[4], true)
	else
		setActive(slot0.mainToggleSelectedTF[4], false)
	end
end

slot0_0.isFinished = function(slot0)
	return #slot0.activity.data2_list == 4
end

slot0_0.changeIndexSelect = function(slot0)
	slot0.selectedList[slot0.curSelectOrder] = slot0.curSelectIndex

	PlayerPrefs.SetInt(slot0_0.Icecream_Save_Tag_Pre .. slot0.curSelectOrder, slot0.curSelectIndex)
end

slot0_0.getSelectedList = function(slot0)
	local slot6
	slot0.selectedList = {
		0,
		0,
		0,
		0
	}

	for slot4, slot5 in ipairs(slot0.activity.data2_list) do
		slot0.selectedList[slot4] = slot5
	end

	if slot0:isFinished() then
		for slot4 = 1, 4 do
			slot6 = PlayerPrefs.GetInt(slot0_0.Icecream_Save_Tag_Pre .. slot4, 0)

			if slot6 > 0 then
				slot0.selectedList[slot4] = slot6
			end
		end
	end

	slot0:saveSelectedList()

	return slot0.selectedList
end

slot0_0.saveSelectedList = function(slot0)
	for slot4 = 1, 4 do
		PlayerPrefs.SetInt(slot0_0.Icecream_Save_Tag_Pre .. slot4, slot0.selectedList[slot4])
	end
end

slot0_0.share = function(slot0_1)
	local slot1
	slot1 = PoolMgr.GetInstance()

	slot1:GetUI("IcecreamSharePage", false, function (slot0)
		local slot3, slot7, slot8, slot9, slot12, slot13
		SetParent(slot0, GameObject.Find("UICamera/Canvas/UIMain"), false)

		slot0_1.shareGo = slot0
		slot3 = slot0:Find("IcecreamContainer")

		setText(slot0:Find("PlayerName"), i18n("icecream_make_tip", getProxy(PlayerProxy):getData().name))

		slot7 = getProxy(PlayerProxy):getRawData()
		slot8 = getProxy(UserProxy):getRawData()
		slot9 = getProxy(ServerProxy):getRawData()[slot8 and slot8.server or 0]
		slot12 = slot0:Find("deck")

		setText(slot12:Find("name/value"), slot7 and slot7.name or "")
		setText(slot12:Find("server/value"), slot9 and slot9.name or "")
		setText(slot12:Find("lv/value"), slot7.level)

		slot13 = cloneTplTo(slot0_1.icecreamTF, slot3)

		setLocalPosition(tf(slot13), {
			x = 0,
			y = 0
		})
		setLocalScale(tf(slot13), {
			x = 1.4,
			y = 1.4
		})
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeIcecream)

		if slot0_1.shareGo then
			PoolMgr.GetInstance():ReturnUI("IcecreamSharePage", slot0_1.shareGo)

			slot0_1.shareGo = nil
		end
	end)
end

slot0_0.initSD = function(slot0_1)
	slot0_1.sdContainer = slot0_1.bg:Find("sdcontainer")
	slot0_1.spine = nil
	slot0_1.spineLRQ = GetSpineRequestPackage.New("salatuojia_8", function (slot0)
		local slot1
		SetParent(slot0, slot0_1.sdContainer)

		slot0_1.spine = slot0
		slot0_1.spine.transform.localScale = Vector3.one
		slot1 = slot0_1.spine:GetComponent("SpineAnimUI")

		if slot1 then
			slot1:SetAction("stand", 0)
		end

		slot0_1.spineLRQ = nil
	end):Start()

	setActive(slot0_1.sdContainer, true)
end

return slot0_0
