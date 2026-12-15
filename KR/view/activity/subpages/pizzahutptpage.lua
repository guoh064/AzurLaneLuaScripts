local slot0_0
slot0_0 = class("PizzahutPTPage", import(".TemplatePage.PtTemplatePage"))
slot0_0.FADE_TIME = 0.5
slot0_0.SHOW_TIME = 1
slot0_0.FADE_OUT_TIME = 0.5
slot0_0.Menu_Ani_Open_Time = 0.5
slot0_0.Menu_Ani_Close_Time = 0.3
slot0_0.PosList = {
	-256,
	-150,
	-50,
	55,
	160,
	263
}
slot0_0.Pizza_Save_Tag_Pre = "Pizza_Tag_"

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

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3
	slot0_0.super.OnUpdateFlush(slot0_1)

	slot1, slot2, slot3 = slot0_1.ptData:GetResProgress()

	setText(slot0_1.progress, (slot3 >= 1 and setColorStr(slot1, "#947D80FF") or slot1) .. "/" .. slot2)
	slot0_1:updatePizza()
	slot0_1:updateMainSelectPanel()
	setActive(slot0_1.openBtn, slot0_1:isFinished())
	setActive(slot0_1.shareBtn, slot0_1:isFinished())
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.spine then
		slot0.spine.transform.localScale = Vector3.one

		pg.PoolMgr.GetInstance():ReturnSpineChar("chuixue_6", slot0.spine)

		slot0.spine = nil
	end

	if slot0.shareGo then
		PoolMgr.GetInstance():ReturnUI("PizzahutSharePage", slot0.shareGo)

		slot0.shareGo = nil
	end
end

slot0_0.findUI = function(slot0)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot25, slot26, slot27, slot28, slot29, slot30
	slot0.shareBtn = slot0.bg:Find("share_btn")
	slot0.empty = slot0.bg:Find("empty")
	slot0.pizzaTF = slot0.bg:Find("Pizza")
	slot0.openBtn = slot0.bg:Find("open_btn")
	slot0.helpBtn = slot0.bg:Find("help_btn")
	slot0.specialTF = slot0._tf:Find("Special")
	slot0.backBG = slot0.specialTF:Find("BG")
	slot0.closeBtn = slot0.specialTF:Find("CloseBtn")
	slot0.menuTF = slot0.specialTF:Find("Menu")
	slot0.mainPanel = slot0.menuTF:Find("MainPanel")
	slot0.mainToggleTFList = {}

	for slot4 = 1, 6 do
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
	slot13 = slot0.resTF:Find("3/1/1")
	slot14 = slot0.resTF:Find("3/1/2")
	slot15 = slot0.resTF:Find("3/1/3")
	slot16 = slot0.resTF:Find("3/2/1")
	slot17 = slot0.resTF:Find("3/2/2")
	slot18 = slot0.resTF:Find("3/2/3")
	slot19 = slot0.resTF:Find("3/3/1")
	slot20 = slot0.resTF:Find("3/3/2")
	slot21 = slot0.resTF:Find("3/3/3")
	slot22 = slot0.resTF:Find("4/1")
	slot23 = slot0.resTF:Find("4/2")
	slot24 = slot0.resTF:Find("4/3")
	slot25 = slot0.resTF:Find("5/1")
	slot26 = slot0.resTF:Find("5/2")
	slot27 = slot0.resTF:Find("5/3")
	slot28 = slot0.resTF:Find("6/1")
	slot29 = slot0.resTF:Find("6/2")
	slot30 = slot0.resTF:Find("6/3")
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
		["311"] = {
			slot13
		},
		["312"] = {
			slot14
		},
		["313"] = {
			slot15
		},
		["321"] = {
			slot16
		},
		["322"] = {
			slot17
		},
		["323"] = {
			slot18
		},
		["331"] = {
			slot19
		},
		["332"] = {
			slot20
		},
		["333"] = {
			slot21
		},
		["4"] = {
			slot22,
			slot23,
			slot24
		},
		["5"] = {
			slot25,
			slot26,
			slot27
		},
		["6"] = {
			slot28,
			slot29,
			slot30
		}
	}
	slot0.pizzaResTF = slot0._tf:Find("Pizza")
	slot0.mainToggleSelectedTF = {}

	for slot34, slot35 in ipairs(slot0.mainToggleTFList) do
		slot0.mainToggleSelectedTF[slot34] = slot35:GetChild(0)
	end

	slot0.selectedIconResTF = slot0._tf:Find("SelectedIcon")
end

slot0_0.addListener = function(slot0_1)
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
	onButton(slot0_1, slot0_1.openBtn, function ()
		slot0_1:openMainPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.pizzahut_help.tip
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
			local slot1, slot2, slot3, slot6, slot10
			slot0_1.curSelectOrder = slot4_1

			if slot0 == true then
				slot1 = slot0_0.PosList[slot4_1]

				setLocalPosition(slot0_1.secondPanel, {
					x = slot1
				})
				setLocalPosition(slot0_1.selectBtn, {
					x = slot1
				})

				slot2 = nil

				if slot4_1 == 1 then
					slot2 = slot0_1.iconTable["1"]
				elseif slot4_1 == 2 then
					slot2 = slot0_1.iconTable[2 .. slot0_1.selectedList[1]]
				elseif slot4_1 == 3 then
					slot2 = slot0_1.iconTable[3 .. slot0_1.selectedList[1] .. slot0_1.selectedList[2]]
				elseif slot4_1 >= 4 and slot4_1 <= 6 then
					slot2 = slot0_1.iconTable[tostring(slot4_1)]
				end

				slot3 = {}

				for slot7_2 = 1, 3 do
					slot3[slot7_2] = slot0_1.secondPanel:GetChild(slot7_2 - 1)
				end

				if #slot2 == 1 then
					local slot7_2
					setActive(slot3[2], false)
					setActive(slot3[3], false)

					slot6 = slot3[1]

					setImageSprite(slot6:Find("icon"), getImageSprite(slot2[1]), true)
					onToggle(slot0_1, slot3[1], function (slot0)
						if slot0 == true then
							slot0_1:openSelectBtn()

							slot0_1.curSelectIndex = 1
						end
					end, SFX_PANEL)

					slot7_2 = true

					triggerToggle(slot3[1], slot7_2)
				else
					setActive(slot3[2], true)
					setActive(slot3[3], true)

					for slot7_2 = 1, 3 do
						slot10 = slot3[slot7_2]

						setImageSprite(slot10:Find("icon"), getImageSprite(slot2[slot7_2]), true)
						onToggle(slot0_1, slot3[slot7_2], function (slot0)
							if slot0 == true then
								slot0_1:openSelectBtn()

								slot0_1.curSelectIndex = slot7_2
							else
								setActive(slot0_1.selectBtn, false)

								slot0_1.curSelectIndex = 0
							end
						end, SFX_PANEL)
					end
				end

				for slot7 = 1, 3 do
					triggerToggle(slot3[slot7], false)
				end

				slot0_1:openSecondPanel()
				setActive(slot0_1.selectBtn, false)
			else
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
			slot0_1:updatePizza()
			slot0_1:updateMainSelectPanel()
		end
	end, SFX_PANEL)
end

slot0_0.openMainPanel = function(slot0_1, slot1_1)
	local slot2
	slot0_1.selectedList = slot0_1:getSelectedList()

	setActive(slot0_1.openBtn, false)

	for slot5 = 1, 6 do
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

	slot2 = LeanTween.value(go(slot0_1.mainPanel), -640, 0, slot0_0.Menu_Ani_Open_Time)
	slot2 = slot2:setOnUpdate(System.Action_float(function (slot0)
		setLocalPosition(slot0_1.mainPanel, {
			x = slot0
		})
	end))

	slot2:setOnComplete(System.Action(function ()
		setLocalPosition(slot0_1.mainPanel, {
			x = 0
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

	slot1 = LeanTween.value(go(slot0_1.mainPanel), 0, -640, slot0_0.Menu_Ani_Close_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		setLocalPosition(slot0_1.mainPanel, {
			x = slot0
		})
	end))

	slot1:setOnComplete(System.Action(function ()
		setLocalPosition(slot0_1.mainPanel, {
			x = -640
		})
		setActive(slot0_1.specialTF, false)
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

	slot1 = LeanTween.value(go(slot0_1.secondPanel), -530, -60, slot0_0.Menu_Ani_Open_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		setLocalPosition(slot0_1.secondPanel, {
			y = slot0
		})
	end))

	slot1:setOnComplete(System.Action(function ()
		setLocalPosition(slot0_1.secondPanel, {
			y = -60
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

	slot1 = LeanTween.value(go(slot0_1.secondPanel), -60, -530, slot0_0.Menu_Ani_Close_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		setLocalPosition(slot0_1.secondPanel, {
			y = slot0
		})
	end))

	slot1:setOnComplete(System.Action(function ()
		setLocalPosition(slot0_1.secondPanel, {
			y = -530
		})
		setActive(slot0_1.secondPanel, false)
		slot0_1:closeMainPanel()
	end))
end

slot0_0.openSelectBtn = function(slot0_1)
	local slot1
	setActive(slot0_1.selectBtn, true)

	slot1 = LeanTween.value(go(slot0_1.selectBtn), 0, 1, slot0_0.Menu_Ani_Open_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		setImageAlpha(slot0_1.selectBtn, slot0)
	end))

	slot1:setOnComplete(System.Action(function ()
		setImageAlpha(slot0_1.selectBtn, 1)
	end))

	slot1 = LeanTween.value(go(slot0_1.selectBtn), -145, -210, slot0_0.Menu_Ani_Open_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		setLocalPosition(slot0_1.selectBtn, {
			y = slot0
		})
	end))

	slot1:setOnComplete(System.Action(function ()
		setLocalPosition(slot0_1.selectBtn, {
			y = -210
		})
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

	slot1 = LeanTween.value(go(slot0_1.selectBtn), -210, -145, slot0_0.Menu_Ani_Close_Time)
	slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
		setLocalPosition(slot0_1.selectBtn, {
			y = slot0
		})
	end))

	slot1:setOnComplete(System.Action(function ()
		setLocalPosition(slot0_1.selectBtn, {
			y = -145
		})
		setActive(slot0_1.selectBtn, false)
	end))
end

slot0_0.closeSpecial = function(slot0)
	slot0:closeSelectBtn()
	slot0:closeSecondPanel()
end

slot0_0.updatePizza = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6
	setActive(slot0.empty, slot0.selectedList[1] == 0)
	setActive(slot0.pizzaTF, slot0.selectedList[1] > 0)

	slot1 = slot0.pizzaTF:Find("PizzaPan")
	slot2 = slot0.pizzaTF:Find("PizzaSauce")
	slot3 = slot0.pizzaTF:Find("PizzaCheese")
	slot4 = slot0.pizzaTF:Find("EX1")
	slot5 = slot0.pizzaTF:Find("EX2")
	slot6 = slot0.pizzaTF:Find("EX3")

	setActive(slot1, slot0.selectedList[1] and slot0.selectedList[1] > 0)
	setActive(slot2, slot0.selectedList[2] and slot0.selectedList[2] > 0)
	setActive(slot3, slot0.selectedList[3] and slot0.selectedList[3] > 0)
	setActive(slot4, slot0.selectedList[4] and slot0.selectedList[4] > 0)
	setActive(slot5, slot0.selectedList[5] and slot0.selectedList[5] > 0)
	setActive(slot6, slot0.selectedList[6] and slot0.selectedList[6] > 0)

	if slot0.selectedList[1] and slot0.selectedList[1] > 0 then
		setImageSprite(slot1, getImageSprite(slot0._tf:Find(tostring(slot0.selectedList[1]), slot0.pizzaResTF)), true)
	end

	if slot0.selectedList[2] and slot0.selectedList[2] > 0 then
		setImageSprite(slot2, getImageSprite(slot0.pizzaResTF:Find(slot0.selectedList[1] .. slot0.selectedList[2])), true)
	end

	if slot0.selectedList[3] and slot0.selectedList[3] > 0 then
		setImageSprite(slot3, getImageSprite(slot0.pizzaResTF:Find(slot0.selectedList[1] .. slot0.selectedList[2] .. slot0.selectedList[3])), true)
	end

	if slot0.selectedList[4] and slot0.selectedList[4] > 0 then
		setImageSprite(slot4, getImageSprite(slot0.pizzaResTF:Find(4 .. slot0.selectedList[4])), true)
	end

	if slot0.selectedList[5] and slot0.selectedList[5] > 0 then
		setImageSprite(slot5, getImageSprite(slot0.pizzaResTF:Find(5 .. slot0.selectedList[5])), true)
	end

	if slot0.selectedList[6] and slot0.selectedList[6] > 0 then
		setImageSprite(slot6, getImageSprite(slot0.pizzaResTF:Find(6 .. slot0.selectedList[6])), true)
	end
end

slot0_0.updateMainSelectPanel = function(slot0)
	if slot0.selectedList[1] and slot0.selectedList[1] > 0 then
		setImageSprite(slot0.mainToggleSelectedTF[1], getImageSprite(slot0._tf:Find(tostring(slot0.selectedList[1]), slot0.selectedIconResTF)), true)
		setActive(slot0.mainToggleSelectedTF[1], true)
	end

	if slot0.selectedList[2] and slot0.selectedList[2] > 0 then
		setImageSprite(slot0.mainToggleSelectedTF[2], getImageSprite(slot0.selectedIconResTF:Find(slot0.selectedList[1] .. slot0.selectedList[2])), true)
		setActive(slot0.mainToggleSelectedTF[2], true)
	end

	if slot0.selectedList[3] and slot0.selectedList[3] > 0 then
		setImageSprite(slot0.mainToggleSelectedTF[3], getImageSprite(slot0.selectedIconResTF:Find(slot0.selectedList[1] .. slot0.selectedList[2] .. slot0.selectedList[3])), true)
		setActive(slot0.mainToggleSelectedTF[3], true)
	end

	if slot0.selectedList[4] and slot0.selectedList[4] > 0 then
		setImageSprite(slot0.mainToggleSelectedTF[4], getImageSprite(slot0.selectedIconResTF:Find(4 .. slot0.selectedList[4])), true)
		setActive(slot0.mainToggleSelectedTF[4], true)
	end

	if slot0.selectedList[5] and slot0.selectedList[5] > 0 then
		setImageSprite(slot0.mainToggleSelectedTF[5], getImageSprite(slot0.selectedIconResTF:Find(5 .. slot0.selectedList[5])), true)
		setActive(slot0.mainToggleSelectedTF[5], true)
	end

	if slot0.selectedList[6] and slot0.selectedList[6] > 0 then
		setImageSprite(slot0.mainToggleSelectedTF[6], getImageSprite(slot0.selectedIconResTF:Find(6 .. slot0.selectedList[6])), true)
		setActive(slot0.mainToggleSelectedTF[6], true)
	end
end

slot0_0.isFinished = function(slot0)
	return #slot0.activity.data2_list == 6
end

slot0_0.changeIndexSelect = function(slot0)
	slot0.selectedList[slot0.curSelectOrder] = slot0.curSelectIndex

	PlayerPrefs.SetInt(slot0_0.Pizza_Save_Tag_Pre .. slot0.curSelectOrder, slot0.curSelectIndex)
end

slot0_0.getSelectedList = function(slot0)
	local slot6
	slot0.selectedList = {
		0,
		0,
		0,
		0,
		0,
		0
	}

	for slot4, slot5 in ipairs(slot0.activity.data2_list) do
		slot0.selectedList[slot4] = slot5
	end

	if slot0:isFinished() then
		for slot4 = 1, 6 do
			slot6 = PlayerPrefs.GetInt(slot0_0.Pizza_Save_Tag_Pre .. slot4, 0)

			if slot6 > 0 then
				slot0.selectedList[slot4] = slot6
			end
		end
	end

	slot0:saveSelectedList()

	return slot0.selectedList
end

slot0_0.saveSelectedList = function(slot0)
	for slot4 = 1, 6 do
		PlayerPrefs.SetInt(slot0_0.Pizza_Save_Tag_Pre .. slot4, slot0.selectedList[slot4])
	end
end

slot0_0.share = function(slot0_1)
	local slot1
	slot1 = PoolMgr.GetInstance()

	slot1:GetUI("PizzahutSharePage", false, function (slot0)
		local slot3, slot7, slot8, slot9, slot12, slot13
		SetParent(slot0, GameObject.Find("UICamera/Canvas/UIMain"), false)

		slot0_1.shareGo = slot0
		slot3 = slot0:Find("PizzaContainer")

		setText(slot0:Find("PlayerName"), getProxy(PlayerProxy):getData().name)

		slot7 = getProxy(PlayerProxy):getRawData()
		slot8 = getProxy(UserProxy):getRawData()
		slot9 = getProxy(ServerProxy):getRawData()[slot8 and slot8.server or 0]
		slot12 = slot0:Find("deck")

		setText(slot12:Find("name/value"), slot7 and slot7.name or "")
		setText(slot12:Find("server/value"), slot9 and slot9.name or "")
		setText(slot12:Find("lv/value"), slot7.level)

		slot13 = cloneTplTo(slot0_1.pizzaTF, slot3)

		setLocalPosition(tf(slot13), {
			x = 0,
			y = 0
		})
		setLocalScale(tf(slot13), {
			x = 1.4,
			y = 1.4
		})
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypePizzahut)

		if slot0_1.shareGo then
			PoolMgr.GetInstance():ReturnUI("PizzahutSharePage", slot0_1.shareGo)

			slot0_1.shareGo = nil
		end
	end)
end

slot0_0.initSD = function(slot0_1)
	slot0_1.sdContainer = slot0_1.bg:Find("sdcontainer")
	slot0_1.spine = nil
	slot0_1.spineLRQ = GetSpineRequestPackage.New("chuixue_6", function (slot0)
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

slot0_0.showBubble = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = nil

	if not slot1 then
		if isActive(slot0_1.battleBtn) then
			slot2 = i18n("sofmapsd_1")
		elseif isActive(slot0_1.getBtn) then
			slot2 = i18n("sofmapsd_2")
		elseif isActive(slot0_1.gotBtn) then
			slot2 = i18n("sofmapsd_4")
		end
	else
		slot2 = slot1
	end

	setText(slot0_1.bubbleText, slot2)

	slot3_1 = function(slot0)
		slot0_1.bubbleCG.alpha = slot0

		setLocalScale(slot0_1.bubble, Vector3.one * slot0)
	end

	slot4_1 = function()
		local slot0
		slot0 = LeanTween.value(go(slot0_1.bubble), 1, 0, slot0_0.FADE_OUT_TIME)
		slot0 = slot0:setOnUpdate(System.Action_float(slot3_1))

		slot0:setOnComplete(System.Action(function ()
			setActive(slot0_1.bubble, false)
		end))
	end

	LeanTween.cancel(go(slot0_1.bubble))
	setActive(slot0_1.bubble, true)

	slot5 = LeanTween.value(go(slot0_1.bubble), 0, 1, slot0_0.FADE_TIME)
	slot5 = slot5:setOnUpdate(System.Action_float(slot3_1))

	slot5:setOnComplete(System.Action(function ()
		LeanTween.delayedCall(go(slot0_1.bubble), slot0_0.SHOW_TIME, System.Action(slot4_1))
	end))
end

return slot0_0
