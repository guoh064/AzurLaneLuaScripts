slot0 = class("AtelierBuffLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "AtelierBuffUI"
end

slot0.SetActivity = function(slot0, slot1)
	local slot2_1, slot3_1
	slot0.activity = slot1
	slot2_1 = slot1:GetItems()
	slot3_1 = AtelierMaterial.bindConfigTable()
	slot0.buffItems = _.map(_.filter(slot3_1.all, function (slot0)
		return slot3_1[slot0].type == AtelierMaterial.TYPE.STRENGTHEN
	end), function (slot0)
		return slot2_1[slot0] or AtelierMaterial.New({
			configId = slot0
		})
	end)
end

slot0.init = function(slot0_1)
	slot0_1.slotTfs = _.map({
		1,
		2,
		3,
		4,
		5
	}, function (slot0)
		return slot0_1._tf:Find("Panel"):GetChild(slot0)
	end)
	slot0_1.effectList = slot0_1._tf:Find("Effects/ScrollView/Viewport/Content")

	setText(slot0_1._tf:Find("Items/List"):GetChild(0):Find("Max/Text"), i18n("ryza_tip_control_buff_limit"))
	setText(slot0_1._tf:Find("Items/List"):GetChild(0):Find("Min/Text"), i18n("ryza_tip_control_buff_not_obtain"))
	setText(slot0_1._tf:Find("Top/Tips"), i18n("ryza_tip_control"))
	setText(slot0_1._tf:Find("Effects/Total"), i18n("ryza_tip_control_buff"))
end

slot0.didEnter = function(slot0_1)
	slot0_1.buffItemTFs = CustomIndexLayer.Clone2Full(slot0_1._tf:Find("Items/List"), #slot0_1.buffItems)

	onButton(slot0_1, slot0_1._tf:Find("Top/Back"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("Top/Home"), function ()
		slot0_1:quickExitFunc()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("Top/Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.ryza_control_help_tip.tip
		})
	end, SFX_PANEL)
	table.Foreach(slot0_1.slotTfs, function (slot0_2, slot1)
		onButton(slot0_1, slot1, function ()
			slot0_1.contextData.selectIndex = slot0_2

			slot0_1:UpdateView()
		end, SFX_PANEL)
	end)
	table.Foreach(slot0_1.buffItemTFs, function (slot0_2, slot1)
		onButton(slot0_1, slot1, function ()
			local slot2, slot3, slot0_3, slot1_3
			slot0_3 = slot0_1.buffItems[slot0_2]

			if not slot0_1.contextData.selectIndex then
				slot0_1:emit(AtelierMaterialDetailMediator.SHOW_DETAIL, slot0_3)

				return
			end

			slot1_3 = slot0_1.activity:GetSlots()
			slot2 = slot1_3[slot0_1.contextData.selectIndex]

			slot3 = function(slot0, slot1)
				local slot2, slot3
				if slot0_3.count < slot1 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_control_buff_not_obtain_tip"))

					return
				end

				slot2 = Clone(slot1_3)
				slot3 = slot2[slot0_1.contextData.selectIndex]
				slot3[1] = slot0
				slot3[2] = slot1

				slot0_1:emit(GAME.UPDATE_ATELIER_BUFF, slot2)
			end

			if slot2[1] == slot0_3:GetConfigID() then
				if slot2[2] < #slot0_3:GetBuffs() then
					slot3(slot2[1], slot2[2] + 1)
				end

				return
			end

			if _.detect(slot1_3, function (slot0)
				return slot0[1] == slot0_3:GetConfigID()
			end) then
				return
			end

			slot3(slot0_3:GetConfigID(), 1)
		end, SFX_PANEL)
	end)
	slot0_1:UpdateView()
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1._tf)

	if PlayerPrefs.GetInt("first_enter_ryza_buff_" .. getProxy(PlayerProxy):getRawData().id, 0) == 0 then
		triggerButton(slot0_1._tf:Find("Top/Help"))
		PlayerPrefs.SetInt("first_enter_ryza_buff_" .. getProxy(PlayerProxy):getRawData().id, 1)
	end
end

slot0.UpdateView = function(slot0_1)
	local slot2, slot4, slot1_1, slot3_1
	slot1_1 = slot0_1.activity:GetSlots()
	slot2 = _.all(slot1_1, function (slot0)
		return slot0[1] > 0
	end)

	setActive(slot0_1._tf:Find("Panel/Full"), slot2)

	slot0_1.slotFull = slot2

	table.Foreach(slot0_1.slotTfs, function (slot0, slot1)
		slot0_1:UpdateSlot(slot1, slot0)
	end)

	slot3_1 = slot0_1.contextData.selectIndex
	slot3_1 = slot3_1 and slot1_1[slot0_1.contextData.selectIndex]

	table.Foreach(slot0_1.buffItems, function (slot0, slot1_2)
		local slot2, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot15
		slot2 = slot0_1.buffItemTFs[slot0]

		slot6 = function(slot0)
			return slot0[1] == slot1_2:GetConfigID()
		end

		slot4 = _.detect(slot1_1, slot6)
		slot5 = #slot1_2:GetBuffs()
		slot6 = slot4 and slot5 <= slot4[2]
		slot7 = slot1_2.count == 0 or slot4 and slot4[2] < slot5 and slot4[2] == slot1_2.count
		slot8 = slot4 and table.indexof(slot1_1, slot4) == slot0_1.contextData.selectIndex
		slot9 = slot3_1 and not slot6 and slot4 and not slot8
		slot10 = slot3_1 and not slot4 and not slot7

		if not slot7 then
			slot11 = slot3_1

			if slot11 then
				if not slot10 or slot3_1[1] ~= 0 then
					if slot8 then
						if slot4[2] >= slot5 then
							slot11 = false
						end
					end
				else
					slot11 = true
				end
			end
		end

		slot12 = slot10 or slot11

		setActive(slot2:Find("Min"), false)

		if slot7 then
			setActive(slot2:Find("Min"), true)
			setText(slot2:Find("Min/Text"), i18n("ryza_tip_control_buff_not_obtain"))
		elseif slot9 then
			setActive(slot2:Find("Min"), true)
			setText(slot2:Find("Min/Text"), i18n("ryza_tip_control_buff_already_active_tip"))
		end

		setActive(slot2:Find("Avaliable"), slot12)

		if slot11 then
			setText(slot2:Find("Avaliable/Text"), i18n("ryza_tip_control_buff_upgrade"))
		elseif slot10 then
			setText(slot2:Find("Avaliable/Text"), i18n("ryza_tip_control_buff_replace"))
		end

		setActive(slot2:Find("Max"), slot6)
		setScrollText(slot2:Find("Name/Text"), slot1_2:GetName())

		slot13 = slot1_2.count

		if slot4 then
			slot13 = slot13 - slot4[2]
		end

		slot15 = slot2:Find("Icon")

		updateDrop(slot15, {
			type = DROP_TYPE_RYZA_DROP,
			id = slot1_2:GetConfigID(),
			count = slot13
		})
	end)

	slot4 = _.map(slot1_1, function (slot0)
		local slot1, slot2, slot4
		if slot0[1] == 0 or slot0[2] == 0 then
			return
		end

		slot1 = slot0_1.activity:GetItems()[slot0[1]]

		assert(slot1)

		slot1 = slot1 or AtelierMaterial.New({
			configId = slot0[1]
		})
		slot2 = slot1:GetBuffs()

		if not slot2 then
			return
		end

		slot4 = CommonBuff.New({
			id = slot2[math.min(#slot2, slot0[2])]
		})

		return "【" .. slot4:getConfig("name") .. "】:" .. slot4:getConfig("desc")
	end)

	for slot9, slot10 in ipairs(CustomIndexLayer.Clone2Full(slot0_1.effectList, #slot4)) do
		setText(slot10, slot4[slot9])
	end
end

slot0.PlayFullEffect = function(slot0)
	slot0:LoadingOn()
end

slot0.UpdateSlot = function(slot0, slot1, slot2)
	local slot4, slot5, slot7, slot8, slot10
	slot3 = slot0.activity:GetSlots()[slot2]
	slot4 = slot3[1]
	slot5 = slot3[2]
	slot7 = slot0.contextData.selectIndex == slot2
	slot8 = slot4 > 0 or slot7

	setActive(slot1:Find("Avaliable"), slot8)
	setActive(slot1:Find("Link"), slot8)
	setActive(slot1:Find("LinkActive"), slot7)
	setActive(slot1:Find("Diamond"), slot4 > 0)

	slot9 = false

	if slot8 then
		setActive(slot1:Find("Avaliable/Selecting"), slot7)
		setActive(slot1:Find("Avaliable/Item"), slot4 > 0)
		setActive(slot1:Find("Avaliable/Item"):GetChild(2), slot0.slotFull)
		setActive(slot1:Find("Avaliable/Image"), slot4 == 0)

		if slot4 > 0 then
			slot10 = AtelierMaterial.New({
				configId = slot4
			})
			slot9 = #slot10:GetBuffs() == slot5
			slot12 = CommonBuff.New({
				id = slot10:GetBuffs()[math.min(#slot10:GetBuffs(), slot5)]
			})

			slot0._loader:GetImageSprite(slot12:getConfig("icon"), "", slot1:Find("Avaliable/Item/Image"))
			setText(slot1:Find("Avaliable/Item/Name/Text"), slot12:getConfig("name"))
		end
	end

	setActive(slot1:Find("Link/3"), slot9)
	setActive(slot1:Find("Link/1"), not slot9 and slot5 > 0)
end

slot0.OnUpdateAtelierBuff = function(slot0)
	slot0:UpdateView()
	slot0:PlayLevelUpAnim()
end

slot0.PlayLevelUpAnim = function(slot0)
	local slot1, slot4, slot2_1, slot3_1
	slot0:CleanTween()

	slot1 = slot0.slotTfs[slot0.contextData.selectIndex]
	slot2_1 = slot1:Find("Avaliable/LevelUp/Image")

	setActive(slot2_1.parent, true)

	slot3_1 = slot2_1.anchoredPosition.y

	setImageAlpha(slot2_1, 0)

	slot4 = LeanTween.value(go(slot1), 0, 2, 2)
	slot4 = slot4:setOnUpdate(System.Action_float(function (slot0)
		slot0 = math.clamp(slot0, 0, 1)

		setImageAlpha(slot2_1, slot0)
		setAnchoredPosition(slot2_1, {
			y = slot3_1 + 20 * (slot0 - 1)
		})
	end))
	slot0.tweenId = slot4:setOnComplete(System.Action(function ()
		setAnchoredPosition(slot2_1, {
			y = slot3_1
		})
		setActive(slot2_1.parent, false)
	end)).id
end

slot0.CleanTween = function(slot0)
	if not slot0.tweenId then
		return
	end

	LeanTween.cancel(slot0.tweenId, true)
end

slot0.LoadingOn = function(slot0)
	if slot0.animating then
		return
	end

	slot0.animating = true

	pg.UIMgr.GetInstance():LoadingOn(false)
end

slot0.LoadingOff = function(slot0)
	if not slot0.animating then
		return
	end

	pg.UIMgr.GetInstance():LoadingOff()

	slot0.animating = false
end

slot0.willExit = function(slot0)
	slot0:CleanTween()
	slot0:LoadingOff()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
