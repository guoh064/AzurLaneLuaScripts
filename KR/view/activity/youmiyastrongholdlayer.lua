local slot0_0, slot1_0, slot2_0
slot0_0 = class("YoumiyaStrongholdLayer", import("view.base.BaseUI"))
slot1_0 = pg.activity_ryza_furniture
slot2_0 = pg.furniture_data_template

slot0_0.getUIName = function(slot0)
	return "YoumiyaStrongholdUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot9, slot10
	slot0_1.adapt = slot0_1._tf:Find("adapt")
	slot0_1.backBtn = slot0_1.adapt:Find("backBtn")
	slot0_1.homeBtn = slot0_1.adapt:Find("homeBtn")
	slot0_1.desc = slot0_1.adapt:Find("desc/text")
	slot0_1.res = slot0_1.adapt:Find("res")
	slot0_1.strongholdPage = slot0_1._tf:Find("pages/strongholdPage")
	slot0_1.detailPage = slot0_1._tf:Find("pages/detailPage")
	slot0_1.makeFurniturePanel = slot0_1._tf:Find("pages/makeFurniturePanel")
	slot0_1.awardList = UIItemList.New(slot0_1.detailPage:Find("detail/awardList"), slot0_1.detailPage:Find("detail/awardList/stage"))
	slot0_1.isOnMake = false
	slot4 = "yumia_stronghold_2"

	setText(slot0_1.desc, i18n(slot4))

	for slot4 = 1, 3 do
		slot9 = "/comfort/text"

		setText(slot0_1.strongholdPage:Find(slot4 .. slot9), i18n("yumia_stronghold_3"))

		slot5 = slot0_1.detailPage:Find("detail/stronghold/furnitures/" .. slot4)

		for slot9 = 1, slot5.childCount do
			slot10 = slot5:Find(slot9)

			for slot14 = 0, slot10.childCount - 1 do
				setText(slot10:GetChild(slot14):Find("comfort/comf/text"), i18n("yumia_stronghold_3"))
			end
		end

		setText(slot0_1.detailPage:Find("info/" .. slot4 .. "/comfort/text"), i18n("yumia_stronghold_3"))
	end

	slot2 = slot0_1.detailPage

	setText(slot2:Find("detail/progress/Root/text"), i18n("yumia_stronghold_4"))

	slot2 = slot0_1.detailPage

	setText(slot2:Find("detail/awardTitle/text"), i18n("yumia_stronghold_5"))

	slot2 = slot0_1.detailPage

	setText(slot2:Find("detail/awardList/stage/got/text"), i18n("yumia_stronghold_6"))

	slot2 = slot0_1.makeFurniturePanel

	setText(slot2:Find("panel/complete/root/text"), i18n("yumia_stronghold_7"))

	slot2 = slot0_1.makeFurniturePanel

	setText(slot2:Find("panel/comfort/title"), i18n("yumia_stronghold_3"))

	slot2 = slot0_1.makeFurniturePanel

	setText(slot2:Find("panel/consume/title"), i18n("yumia_stronghold_8"))

	slot2 = slot0_1.makeFurniturePanel

	setText(slot2:Find("panel/consume/text"), i18n("yumia_stronghold_9"))

	slot2 = slot0_1.makeFurniturePanel

	setText(slot2:Find("panel/makeBtn/text"), i18n("yumia_stronghold_10"))

	slot1 = pg.CameraFixMgr.GetInstance()
	slot0_1.camEventId = slot1:bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function (slot0, slot1)
		slot0_1:UpdateAdapt()
	end)
	slot1 = slot0_1._tf.rect.height

	if slot1 > 1440 then
		slot0_1.adapt:GetComponent(typeof(RectTransform)).sizeDelta = Vector2(0, 1440 - slot1)
		slot0_1.makeFurniturePanel:GetComponent(typeof(RectTransform)).sizeDelta = Vector2(0, 1440 - slot1)
	end

	slot2 = pg.UIMgr.GetInstance()

	slot2:BlurPanel(slot0_1._tf, false)

	slot2 = slot0_1._tf
	slot2 = slot2:GetComponent(typeof(DftAniEvent))

	slot2:SetTriggerEvent(function ()
		for slot3 = 0, 2 do
			slot0_1.strongholdPage:GetChild(slot3):GetComponent(typeof(Animation)):Play("Anim_YoumiyaStrongholdUI_Strongholdpage01_In")
		end
	end)

	slot3 = slot0_1.detailPage
	slot3 = slot3:GetComponent(typeof(DftAniEvent))

	slot3:SetTriggerEvent(function ()
		local slot4, slot5
		for slot3 = 0, 2 do
			slot4 = slot0_1.detailPage:Find("info"):GetChild(slot3)
			slot5 = slot4:GetComponent(typeof(Animation))

			if isActive(slot4) then
				slot5:Play("Anim_YoumiyaStrongholdUI_Strongholdpage01_In")
			end
		end
	end)
	slot3:SetEndEvent(function ()
		local slot4, slot9
		for slot3 = 1, 3 do
			slot4 = slot0_1.detailPage:Find("detail/stronghold/furnitures/" .. slot3)

			for slot8 = 1, slot4.childCount do
				slot9 = slot4:Find(slot8)

				for slot13 = 0, slot9.childCount - 1 do
					setActive(slot9:GetChild(slot13):Find("comfort/icon/VX"), true)
				end
			end
		end
	end)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:InitData()
	slot0_1:UpdateAdapt()
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:GoBack()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_CANCEL)
	setActive(slot0_1.strongholdPage, true)
	setActive(slot0_1.detailPage, false)
	setActive(slot0_1.makeFurniturePanel, false)
	slot0_1:RefreshView()
end

slot0_0.UpdateAdapt = function(slot0)
	slot3 = pg.CameraFixMgr.GetInstance()
	slot0._tf:GetComponent(typeof(AspectRatioFitter)).aspectRatio = math.clamp(slot3.currentWidth / slot3.currentHeight, 1.3333333333333333, 2.1666666666666665)

	setSizeDelta(slot0._tf:Find("adapt"), {
		x = 0,
		y = 0
	})
end

slot0_0.InitData = function(slot0)
	local slot5
	slot0.activityProxy = getProxy(ActivityProxy)
	slot0.allFurnitureCount = {
		0,
		0,
		0
	}
	slot0.allComfortCount = {
		0,
		0,
		0
	}

	for slot4 = 1, 3 do
		slot5 = slot1_0.get_id_list_by_type[slot4]
		slot0.allFurnitureCount[slot4] = #slot5

		for slot9, slot10 in ipairs(slot5) do
			slot0.allComfortCount[slot4] = slot0.allComfortCount[slot4] + slot1_0[slot10].com_add
		end
	end

	slot0.awardInfos = pg.activity_template[ActivityConst.YUMIA_BASE_ACT_ID].config_client.rewards
end

slot0_0.RefreshData = function(slot0)
	slot0.items = slot0.activityProxy:getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK):GetItems()
	slot0.activity = slot0.activityProxy:getActivityById(ActivityConst.YUMIA_BASE_ACT_ID)
	slot0.okFurnitureIds = slot0.activity:getData1List()
	slot0.gotAwardIndex = {
		0,
		0,
		0
	}

	for slot5 = 1, 3 do
		slot0.gotAwardIndex[slot5] = slot0.activity:getKVPList(1, slot5)
	end

	slot0.furnitureCount = {
		0,
		0,
		0
	}
	slot0.comfortCount = {
		0,
		0,
		0
	}

	for slot5 = 1, 3 do
		for slot10, slot11 in ipairs(slot1_0.get_id_list_by_type[slot5]) do
			if table.contains(slot0.okFurnitureIds, slot11) then
				slot0.furnitureCount[slot5] = slot0.furnitureCount[slot5] + 1
				slot0.comfortCount[slot5] = slot0.comfortCount[slot5] + slot1_0[slot11].com_add
			end
		end
	end
end

slot0_0.SetRes = function(slot0, slot1)
	local slot15
	slot2 = getProxy(PlayerProxy):getRawData()
	slot3 = {
		{
			138,
			slot0:GetItemCount(138)
		},
		{
			139,
			slot0:GetItemCount(139)
		},
		{
			140,
			slot0:GetItemCount(140)
		},
		{
			141,
			slot0:GetItemCount(141)
		}
	}
	slot7 = 6
	slot3[5] = {
		6,
		slot0:GetItemCount(slot7)
	}

	for slot7 = 0, slot1.childCount - 1 do
		setActive(slot1:GetChild(slot7), false)
	end

	for slot7, slot8 in ipairs(slot3) do
		slot9 = slot8[1]
		slot10 = slot8[2]

		for slot14 = 0, slot1.childCount - 1 do
			slot15 = slot1:GetChild(slot14)

			if slot15.name == tostring(slot9) then
				setActive(slot15, true)
				setText(slot15:Find("Text"), slot10)

				break
			end
		end
	end
end

slot0_0.RefreshView = function(slot0_1)
	local slot5, slot6, slot7, slot11, slot13
	slot0_1:RefreshData()
	slot0_1:SetRes(slot0_1.res)
	slot0_1:SetDetailPage()

	for slot4_1 = 1, 3 do
		slot5 = slot0_1.strongholdPage
		slot5 = slot5:GetChild(slot4_1 - 1)

		setText(slot5:Find("root/name"), i18n("yumia_base_name_" .. slot4_1))
		setText(slot5:Find("comfort/count2/count1"), slot0_1.comfortCount[slot4_1])
		setText(slot5:Find("comfort/count2"), "/" .. slot0_1.allComfortCount[slot4_1])

		slot11 = "comfort/icon"

		GetImageSpriteFromAtlasAsync("ui/CourtyardUI_atlas", "express_" .. slot0_1:GetComfortableLevel(slot0_1.comfortCount[slot4_1]), slot5:Find(slot11))
		onButton(slot0_1, slot5, function ()
			slot0_1:EnterDetailPage(slot4_1)
		end, SFX_PANEL)

		slot6 = false
		slot7 = slot0_1.awardInfos[slot4_1]

		for slot11 = 1, #slot7 do
			slot13 = slot7[slot11][2]

			if slot7[slot11][1] <= slot0_1.comfortCount[slot4_1] and slot0_1.gotAwardIndex[slot4_1] < slot11 then
				slot6 = true

				break
			end
		end

		setActive(slot5:Find("tip"), slot6)
	end

	if slot0_1.strongholdIndex then
		slot0_1:EnterDetailPage(slot0_1.strongholdIndex)
	end
end

slot0_0.SetDetailPage = function(slot0_1)
	local slot3, slot5, slot6, slot10, slot11, slot12, slot17, slot19
	for slot4 = 1, 3 do
		setText(slot0_1.detailPage:Find("info/" .. slot4 .. "/root/name"), i18n("yumia_base_name_" .. slot4))
		setText(slot0_1.detailPage:Find("info/" .. slot4 .. "/comfort/count2/count1"), slot0_1.comfortCount[slot4])
		setText(slot0_1.detailPage:Find("info/" .. slot4 .. "/comfort/count2"), "/" .. slot0_1.allComfortCount[slot4])

		slot10 = "info/" .. slot4 .. "/comfort/icon"

		GetImageSpriteFromAtlasAsync("ui/CourtyardUI_atlas", "express_" .. slot0_1:GetComfortableLevel(slot0_1.comfortCount[slot4]), slot0_1.detailPage:Find(slot10))

		slot5 = slot0_1.detailPage:Find("detail/stronghold/furnitures/" .. slot4)
		slot6 = false

		for slot10 = 0, slot5.childCount - 1 do
			slot11 = slot5:GetChild(slot10)
			slot12 = true

			for slot16 = 0, slot11.childCount - 1 do
				local slot18_1
				slot17 = slot11:GetChild(slot16)
				slot18_1 = tonumber(slot17.name)
				slot19 = table.contains(slot0_1.okFurnitureIds, slot18_1)

				setActive(slot17:Find("fur"), slot19)
				setActive(slot17:Find("lockFur"), not slot19)
				setActive(slot17:Find("comfort"), not slot19)
				setText(slot17:Find("comfort/comf/count"), slot1_0[slot18_1].com_add)

				if not slot19 then
					slot12 = false

					onButton(slot0_1, slot17, function ()
						slot0_1:ShowMakePanel(slot18_1)
					end, SFX_PANEL)
				else
					removeOnButton(slot17)
				end
			end

			setActive(slot11, not slot6)

			if not slot6 and not slot12 then
				slot6 = true
			end
		end
	end

	slot3 = slot0_1.detailPage

	onButton(slot0_1, slot3:Find("leftChange"), function ()
		slot0_1:EnterDetailPage(slot0_1.strongholdIndex - 1 == 0 and 3 or slot0_1.strongholdIndex - 1)
	end, SFX_PANEL)

	slot3 = slot0_1.detailPage

	onButton(slot0_1, slot3:Find("rightChange"), function ()
		slot0_1:EnterDetailPage(slot0_1.strongholdIndex + 1 == 4 and 1 or slot0_1.strongholdIndex + 1)
	end, SFX_PANEL)
end

slot0_0.EnterDetailPage = function(slot0_1, slot1_1)
	local slot5, slot6, slot7, slot2_1, slot3_1, slot4_1
	slot0_1.strongholdIndex = slot1_1

	setActive(slot0_1.strongholdPage, false)
	setActive(slot0_1.detailPage, true)

	for slot5 = 1, 3 do
		setActive(slot0_1.detailPage:Find("info/" .. slot5), slot5 == slot1_1)
	end

	slot5 = "/"

	setText(slot0_1.detailPage:Find("detail/progress/countBg/furnitureCount"), slot0_1.furnitureCount[slot1_1] .. slot5 .. slot0_1.allFurnitureCount[slot1_1])

	for slot5 = 1, 3 do
		setActive(slot0_1.detailPage:Find("detail/stronghold/furnitures/" .. slot5), slot5 == slot1_1)
	end

	slot2_1 = false
	slot3_1 = 0
	slot4_1 = slot0_1.awardInfos[slot1_1]

	slot0_1.awardList:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			local slot5_2
			slot3 = slot4_1[slot1 + 1][1]
			slot4 = slot4_1[slot1 + 1][2]
			slot5_2 = {
				type = slot4[1],
				id = slot4[2],
				count = slot4[3]
			}

			updateDrop(slot2:Find("award"), slot5_2)
			onButton(slot0_1, slot2:Find("award"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot5_2)
			end, SFX_PANEL)
			setText(slot2:Find("comfort"), slot3)
			setActive(slot2:Find("got"), slot1 < slot0_1.gotAwardIndex[slot1_1])
			setActive(slot2:Find("canGet"), slot3 <= slot0_1.comfortCount[slot1_1] and slot0_1.gotAwardIndex[slot1_1] <= slot1)

			if slot3 <= slot0_1.comfortCount[slot1_1] and slot0_1.gotAwardIndex[slot1_1] <= slot1 then
				slot2_1 = true
				slot3_1 = slot1 + 1
			end
		end
	end)
	slot0_1.awardList:align(#slot4_1)
	setActive(slot0_1.detailPage:Find("detail/allGetBtn/VX"), slot2_1)

	if slot2_1 then
		slot6 = slot0_1.detailPage

		setGray(slot6:Find("detail/allGetBtn"), false, false)

		slot7 = slot0_1.detailPage

		onButton(slot0_1, slot7:Find("detail/allGetBtn"), function ()
			slot0_1:emit(YoumiyaStrongholdMediator.GET_AWARD, slot1_1, slot3_1)
		end, SFX_PANEL)
	else
		setGray(slot0_1.detailPage:Find("detail/allGetBtn"), true, false)
		removeOnButton(slot0_1.detailPage:Find("detail/allGetBtn"))
	end

	if isActive(slot0_1.makeFurniturePanel) then
		triggerButton(slot0_1.makeFurniturePanel:Find("panel/closeBtn"))
	end
end

slot0_0.ShowMakePanel = function(slot0_1, slot1_1)
	local slot3, slot6, slot7, slot9, slot11, slot12, slot13, slot2_1, slot4_1, slot5_1, slot8_1
	setActive(slot0_1.makeFurniturePanel, true)

	slot2_1 = slot1_0[slot1_1]
	slot3 = slot2_0[slot2_1.fur_id]
	slot4_1 = slot0_1.makeFurniturePanel:GetComponent(typeof(Animation))
	slot5_1 = slot0_1.makeFurniturePanel:GetComponent(typeof(DftAniEvent))

	onButton(slot0_1, slot0_1.makeFurniturePanel:Find("panel/closeBtn"), function ()
		if slot0_1.isOnMake then
			return
		end

		slot5_1:SetEndEvent(function ()
			setActive(slot0_1.makeFurniturePanel, false)
		end)
		slot4_1:Play("Anim_YoumiyaStrongholdUI_makeFurniture_Out")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		triggerButton(slot0_1.makeFurniturePanel:Find("panel/closeBtn"))
	end, SFX_PANEL)
	setText(slot0_1.makeFurniturePanel:Find("panel/name"), slot3.name)

	slot6, slot7 = HXSet.autoHxShiftPath("furnitures/" .. slot3.picture, "")
	slot8_1 = slot0_1.makeFurniturePanel:Find("panel/icon"):GetComponent(typeof(Image))

	GetSpriteFromAtlasAsync(slot6, slot7, function (slot0)
		local slot1, slot2, slot3
		slot8_1.sprite = slot0

		slot8_1:SetNativeSize()

		slot1 = slot8_1.sprite.rect.width
		slot2 = slot8_1.sprite.rect.height
		slot3 = slot2 <= slot1 and 300 / slot1
		slot3 = slot3 or 300 / slot2
		slot0_1.makeFurniturePanel:Find("panel/icon").localScale = Vector3(slot3, slot3, 1)
	end)
	setText(slot0_1.makeFurniturePanel:Find("panel/comfort/count"), slot2_1.com_add)
	setText(slot0_1.makeFurniturePanel:Find("panel/desc"), slot3.describe)
	setActive(slot0_1.makeFurniturePanel:Find("panel/complete"), false)

	slot13 = SFX_PANEL

	onButton(slot0_1, slot0_1.makeFurniturePanel:Find("panel/consume/goBtn"), function ()
		slot0_1:emit(YoumiyaStrongholdMediator.YOUMIA_GO_SCENE, SCENE.ATELIER_COMPOSITE, {
			activityID = 50043,
			versionIndex = 2
		})
	end, slot13)
	slot0_1:SetConsumeList(slot2_1.material)

	slot9 = true

	for slot13, slot14 in ipairs(slot2_1.material) do
		if slot0_1:GetItemCount(slot14[2]) < slot14[3] then
			slot9 = false
		end
	end

	if slot9 then
		slot11 = slot0_1.makeFurniturePanel

		setGray(slot11:Find("panel/makeBtn"), false, true)

		slot12 = slot0_1.makeFurniturePanel

		onButton(slot0_1, slot12:Find("panel/makeBtn"), function ()
			slot0_1.isOnMake = true

			slot5_1:SetTriggerEvent(function ()
				slot0_1:emit(YoumiyaStrongholdMediator.MAKE_FURNITURE, slot1_1, slot2_1.material)

				slot0_1.isOnMake = false

				triggerButton(slot0_1.makeFurniturePanel:Find("panel/closeBtn"))
			end)
			setActive(slot0_1.makeFurniturePanel:Find("panel/complete"), true)
			slot0_1.makeFurniturePanel:GetComponent(typeof(Animation)):Play("Anim_YoumiyaStrongholdUI_makeFurniture_Complete")
			removeOnButton(slot0_1.makeFurniturePanel:Find("panel/makeBtn"))
		end, SFX_PANEL)
	else
		setGray(slot0_1.makeFurniturePanel:Find("panel/makeBtn"), true, true)
		removeOnButton(slot0_1.makeFurniturePanel:Find("panel/makeBtn"))
	end
end

slot0_0.SetConsumeList = function(slot0, slot1)
	local slot2, slot3, slot9, slot15
	slot2 = slot0.makeFurniturePanel:Find("panel/consume/consumeList")
	slot3 = {}

	for slot7, slot8 in ipairs(slot1) do
		table.insert(slot3, {
			slot8[2],
			slot8[3]
		})
	end

	for slot7 = 0, slot2.childCount - 1 do
		setActive(slot2:GetChild(slot7), false)
	end

	for slot7, slot8 in ipairs(slot3) do
		slot9 = slot8[1]
		slot10 = slot8[2]

		for slot14 = 0, slot2.childCount - 1 do
			slot15 = slot2:GetChild(slot14)

			if slot15.name == tostring(slot9) then
				setActive(slot15, true)
				setText(slot15:Find("count1"), slot0:GetItemCount(slot9))
				setText(slot15:Find("count2"), "/" .. slot10)

				break
			end
		end
	end
end

slot0_0.GetComfortableLevel = function(slot0, slot1)
	if slot1 < 30 then
		return 1
	elseif slot1 >= 30 and slot1 < 68 then
		return 2
	else
		return 3
	end
end

slot0_0.GetItemCount = function(slot0, slot1)
	slot2 = 0

	if slot1 == 6 then
		slot2 = getProxy(PlayerProxy):getRawData():getResource(PlayerConst.ResDormMoney)
	elseif slot0.items[slot1] then
		slot2 = slot0.items[slot1].count
	end

	return slot2
end

slot0_0.GoBack = function(slot0)
	local slot5, slot10
	if isActive(slot0.detailPage) then
		setActive(slot0.strongholdPage, true)
		setActive(slot0.detailPage, false)

		slot0.strongholdIndex = nil

		if isActive(slot0.makeFurniturePanel) then
			triggerButton(slot0.makeFurniturePanel:Find("panel/closeBtn"))
		end

		for slot4 = 1, 3 do
			slot5 = slot0.detailPage:Find("detail/stronghold/furnitures/" .. slot4)

			for slot9 = 1, slot5.childCount do
				slot10 = slot5:Find(slot9)

				for slot14 = 0, slot10.childCount - 1 do
					setActive(slot10:GetChild(slot14):Find("comfort/icon/VX"), false)
				end
			end
		end

		return
	end

	slot0:closeView()
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.camEventId then
		pg.CameraFixMgr.GetInstance():disconnect(slot0.camEventId)

		slot0.camEventId = nil
	end
end

slot0_0.onBackPressed = function(slot0)
	slot0:GoBack()
end

slot0_0.ShouldShowTip = function()
	local slot1, slot2, slot3, slot4, slot5, slot6, slot11, slot12, slot18
	slot1 = pg.activity_template[ActivityConst.YUMIA_BASE_ACT_ID].config_client.rewards
	slot2 = getProxy(ActivityProxy):getActivityById(ActivityConst.YUMIA_BASE_ACT_ID)
	slot3 = slot2:getData1List()
	slot4 = {
		0,
		0,
		0
	}

	for slot8 = 1, 3 do
		slot4[slot8] = slot2:getKVPList(1, slot8)
	end

	slot5 = {
		0,
		0,
		0
	}

	for slot9 = 1, 3 do
		for slot14, slot15 in ipairs(slot1_0.get_id_list_by_type[slot9]) do
			if table.contains(slot3, slot15) then
				slot5[slot9] = slot5[slot9] + slot1_0[slot15].com_add
			end
		end
	end

	slot6 = false

	for slot10 = 1, 3 do
		slot11 = false
		slot12 = slot1[slot10]

		for slot16 = 1, #slot12 do
			slot18 = slot12[slot16][2]

			if slot12[slot16][1] <= slot5[slot10] and slot4[slot10] < slot16 then
				slot11 = true

				break
			end
		end

		if slot11 then
			slot6 = true

			break
		end
	end

	return slot6
end

return slot0_0
