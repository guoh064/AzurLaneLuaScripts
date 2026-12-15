local slot0_0, slot1_0
slot0_0 = class("SSSSMedalCollectionView", import("..TemplateMV.MedalCollectionTemplateView"))
slot1_0 = {
	"qvzhu",
	"qingxvn",
	"zhongxvn",
	"zhanlie",
	"hangmu",
	"jinghua"
}
slot0_0.INDEX_CONVERT = {
	1,
	4,
	3,
	5,
	6,
	2
}

slot0_0.getUIName = function(slot0)
	return "SSSSMedalCollectionUI"
end

slot0_0.init = function(slot0)
	slot0:FindUI()

	slot0.loader = AutoLoader.New()
end

slot0_0.FindUI = function(slot0)
	slot1 = slot0._tf:Find("Top")
	slot0.backBtn = slot1:Find("BackBtn")
	slot0.helpBtn = slot1:Find("HelpBtn")
	slot0.progressText = slot1:Find("ProgressText")
	slot0.slots = {}

	for slot5 = 1, 6 do
		slot0.slots[slot5] = {
			char = slot0._tf:Find("Desk/Slot" .. slot5 .. "/Char"),
			point = slot0._tf:Find("Desk/Slot" .. slot5 .. "/Point"),
			pointEffect = slot0._tf:Find("Desk/Slot" .. slot5 .. "/Dengguang"),
			selected = slot0._tf:Find("Desk/Slot" .. slot5 .. "/Selected"),
			saoguang = slot0._tf:Find("Desk/Slot" .. slot5 .. "/Saoguang")
		}
	end

	slot0.medalTF = slot0._tf:Find("Desk/Slot8")
	slot0.infoArea1 = slot0._tf:Find("Desk/Info/Area1")
	slot0.infoArea2 = slot0._tf:Find("Desk/Info/Area2")
	slot0.infoIcon = slot0.infoArea1:Find("Unlock/Icon")
end

slot0_0.didEnter = function(slot0)
	slot0_0.super.didEnter(slot0)
	slot0:AddListener()

	slot0.contextData.GKIndex = slot0.contextData.GKIndex or 1

	slot0:UpdateView()
end

slot0_0.AddListener = function(slot0_1)
	local slot7, slot4_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.ssss_medal_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.infoArea1, function ()
		local slot1
		slot1 = slot0_1.allIDList[2 * slot0_0.INDEX_CONVERT[slot0_1.contextData.GKIndex] - 1]

		if not table.contains(slot0_1.activeIDList, slot1) and table.contains(slot0_1.activatableIDList, slot1) then
			slot0_1:emit(MedalCollectionTemplateMediator.MEMORYBOOK_UNLOCK, {
				id = slot1,
				actId = slot0_1.activityData.id
			})
		end
	end, SFX_PANEL)

	slot4_1 = function()
		local slot1
		slot1 = slot0_1.allIDList[2 * slot0_0.INDEX_CONVERT[slot0_1.contextData.GKIndex]]

		if not table.contains(slot0_1.activeIDList, slot1) and table.contains(slot0_1.activatableIDList, slot1) then
			slot0_1:emit(MedalCollectionTemplateMediator.MEMORYBOOK_UNLOCK, {
				id = slot1,
				actId = slot0_1.activityData.id
			})
		end
	end

	onButton(slot0_1, slot0_1.infoArea2, slot4_1, SFX_PANEL)

	for slot4_1 = 1, 6 do
		slot7 = slot0_1._tf

		onButton(slot0_1, slot7:Find("Desk/Slot" .. slot4_1 .. "/Click"), function ()
			slot0_1.contextData.GKIndex = slot4_1

			slot0_1:UpdateView()
		end, SFX_PANEL)
	end
end

slot0_0.UpdateAfterSubmit = function(slot0, slot1)
	local slot2
	slot0_0.super.UpdateAfterSubmit(slot0, slot1)

	slot2 = table.indexof(slot0_0.INDEX_CONVERT, math.floor((table.indexof(slot0.allIDList, slot1) + 1) / 2))

	SetCompomentEnabled(slot0.slots[slot2].char, typeof(Image), false)
	slot0:UpdateView()
	setActive(slot0.slots[slot2].saoguang, false)
	setActive(slot0.slots[slot2].saoguang, true)
end

slot0_0.UpdateAfterFinalMedal = function(slot0)
	slot0_0.super.UpdateAfterFinalMedal(slot0)
	slot0:UpdateView()
end

slot0_0.UpdateView = function(slot0_1)
	local slot1, slot7
	for slot4 = 1, 6 do
		local slot5_1, slot6_1
		slot5_1 = 0
		slot6_1 = false
		slot7 = slot0_0.INDEX_CONVERT[slot4]

		_.each({
			slot0_1.allIDList[2 * slot7 - 1],
			slot0_1.allIDList[2 * slot7]
		}, function (slot0)
			if table.contains(slot0_1.activeIDList, slot0) then
				slot5_1 = slot5_1 + 1
			elseif table.contains(slot0_1.activatableIDList, slot0) then
				slot6_1 = true
			end
		end)
		slot0_1.loader:GetSpriteQuiet("ui/SSSSMedalCollectionUI_atlas", slot5_1 == 2 and "point_green" or "point_red", slot0_1.slots[slot4].point)
		SetCompomentEnabled(slot0_1.slots[slot4].point, typeof(Animator), false)
		setActive(slot0_1.slots[slot4].pointEffect, slot6_1)

		if not slot6_1 then
			setImageColor(slot0_1.slots[slot4].point, Color(1, 1, 1))
		end

		setActive(slot0_1.slots[slot4].char, slot5_1 ~= 0)

		if slot5_1 == 1 then
			slot0_1.loader:GetSpriteQuiet("ui/SSSSMedalCollectionUI_atlas", "baimo_" .. slot1_0[slot7], slot0_1.slots[slot4].char)
		elseif slot5_1 == 2 then
			slot0_1.loader:GetSpriteQuiet("ui/SSSSMedalCollectionUI_atlas", "wancheng_" .. slot1_0[slot7], slot0_1.slots[slot4].char)
		end

		setActive(slot0_1.slots[slot4].selected, slot4 == slot0_1.contextData.GKIndex)
	end

	slot1 = #slot0_1.activeIDList == #slot0_1.allIDList and slot0_1.activityData.data1 == 1

	setActive(slot0_1.medalTF:Find("Lock"), not slot1)
	setActive(slot0_1.medalTF:Find("Unlock"), slot1)
	slot0_1:UpdateInfo()
	setText(slot0_1.progressText, i18n("ssssmedal_tip", #slot0_1.activeIDList))
end

slot0_0.UpdateInfo = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_0.INDEX_CONVERT[slot0_1.contextData.GKIndex];

	(function ()
		local slot0, slot1, slot2, slot3, slot4
		slot0 = slot0_1.allIDList[2 * slot1_1 - 1]
		slot1 = table.contains(slot0_1.activeIDList, slot0)
		slot2 = not slot1 and table.contains(slot0_1.activatableIDList, slot0)
		slot3 = not slot1 and not slot2
		slot4 = slot0_1.infoArea1

		setActive(slot4:Find("Lock"), slot3)
		setActive(slot4:Find("Unlockable"), slot2)
		setActive(slot4:Find("Unlock"), slot1)

		if slot1 then
			setText(slot4:Find("Unlock/TextName"), i18n("ssssmedal_name") .. i18n("ssssmedal_name" .. slot1_1))
			setText(slot4:Find("Unlock/TextDetail"), i18n("ssssmedal_belonging") .. i18n("ssssmedal_belonging" .. (slot1_1 == 6 and 2 or 1)))
			slot0_1.loader:GetSpriteQuiet("ui/SSSSMedalCollectionUI_atlas", "icon_" .. slot1_0[slot1_1], slot0_1.infoIcon)
		elseif slot3 then
			setText(slot4:Find("Lock/BG/TextTip"), slot0_1.activityData:getConfig("config_client").unlock_desc[2 * slot1_1 - 1])
		end
	end)();
	(function ()
		local slot0, slot1, slot2, slot3, slot4
		slot0 = slot0_1.allIDList[2 * slot1_1]
		slot1 = table.contains(slot0_1.activeIDList, slot0)
		slot2 = not slot1 and table.contains(slot0_1.activatableIDList, slot0)
		slot3 = not slot1 and not slot2
		slot4 = slot0_1.infoArea2

		setActive(slot4:Find("Lock"), slot3)
		setActive(slot4:Find("Unlockable"), slot2)
		setActive(slot4:Find("Unlock"), slot1)

		if slot1 then
			setText(slot4:Find("Unlock"), i18n("ssssmedal_desc" .. slot1_1))
		elseif slot3 then
			setText(slot4:Find("Lock"), slot0_1.activityData:getConfig("config_client").unlock_desc[2 * slot1_1])
		end
	end)()
end

slot0_0.willExit = function(slot0)
	slot0.loader:Clear()
end

return slot0_0
