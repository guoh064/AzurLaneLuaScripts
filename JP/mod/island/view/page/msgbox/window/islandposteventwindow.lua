slot0 = class("IslandPostEventWindow", import(".IslandBaseMsgboxWindow"))

slot0.getUIName = function(slot0)
	return "IslandPostEventboxUI"
end

slot0.OnLoaded = function(slot0)
	slot0.titleTxt = slot0._tf:Find("title/Text"):GetComponent(typeof(Text))
	slot0.descTxt = slot0._tf:Find("title/desc"):GetComponent(typeof(Text))
	slot0.icon = slot0._tf:Find("title/icon_bg/icon"):GetComponent(typeof(Image))
	slot0.bigIcon = slot0._tf:Find("frame/ico"):GetComponent(typeof(Image))
	slot0.itemsList = UIItemList.New(slot0._tf:Find("frame/items"), slot0._tf:Find("frame/items/tpl"))
	slot0.additionList = UIItemList.New(slot0._tf:Find("frame/addition"), slot0._tf:Find("frame/addition/tpl"))
	slot0.closeBtn = slot0._tf:Find("frame/btns/close")
	slot0.openBtn = slot0._tf:Find("frame/btns/open")

	setText(slot0._tf:Find("title/event/Text"), i18n("island_post_event_label"))
	setText(slot0._tf:Find("frame/btns/close/Text"), i18n("island_post_event_close_label"))
	setText(slot0._tf:Find("frame/btns/open/Text"), i18n("island_post_event_open_label"))
	setText(slot0._tf:Find("frame/title/Text"), i18n("island_post_event_addition_label"))

	slot0.animation = slot0._tf:GetComponent(typeof(Animation))
	slot0.dftAniEvent = slot0._tf:GetComponent(typeof(DftAniEvent))
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		if not slot0_1.isSwitch then
			slot0_1:Switch()

			return
		end

		triggerButton(slot0_1.closeBtn)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.openBtn, function ()
		local slot0
		slot0 = slot0_1.settings.onYes

		slot0_1:Hide()

		if slot0 then
			slot0()
		end
	end, SFX_PANEL)
end

slot0.Switch = function(slot0)
	if slot0.isAnimating then
		return
	end

	slot0.isAnimating = true

	slot0.animation:Play("switch")
end

slot0.OnShow = function(slot0_1)
	local slot1
	slot0_1.dftAniEvent:SetEndEvent(function ()
		slot0_1.isSwitch = true
		slot0_1.isAnimating = false
	end)

	slot0_1.isSwitch = false
	slot0_1.isAnimating = false
	slot1 = slot0_1.settings.rest
	slot0_1.config = pg.island_manage_event[slot1:GetEventInfo()]

	slot0_1:UpdateTitle(slot1)
	slot0_1:UpdateMainView(slot1)

	if not slot0_1.settings.isNew then
		triggerButton(slot0_1._tf)
	end

	if slot0_1.settings.blur then
		slot0_1:BlurPanel()
	end

	if slot0_1.settings.isNew then
		getProxy(SettingsProxy):RecordIslandRestEvet()
	end
end

slot0.BlurPanel = function(slot0)
	slot0.view.viewComponent:BlurPanel(slot0.view._tf)
end

slot0.UnBlurPanel = function(slot0)
	slot0.view.viewComponent:UnOverlayPanel(slot0.view._tf, pg.UIMgr.GetInstance().OverlayMain)
end

slot0.UpdateTitle = function(slot0, slot1)
	slot0.titleTxt.text = slot0.config.name
	slot0.descTxt.text = string.gsub(slot0.config.desc, "$1", slot1:getConfig("name"))
	slot0.icon.sprite = GetSpriteFromAtlas("ui/islandpostmsgboxui_atlas", "icon" .. slot0.config.id)
end

slot0.UpdateMainView = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1 = slot0_1:WarpItemInfo(slot1)

	slot0_1.itemsList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateCustomDrop(slot2, Drop.New({
				count = 0,
				type = DROP_TYPE_ISLAND_ITEM,
				id = slot2_1[slot1 + 1].id
			}))
		end
	end)
	slot0_1.itemsList:align(#slot2_1)

	slot3_1 = slot0_1:WarpAdditionInfo()

	slot0_1.additionList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setText(slot2:Find("Text"), slot3_1[slot1 + 1][1])
			setText(slot2:Find("value"), "+" .. slot3_1[slot1 + 1][2] .. "%")
		end
	end)
	slot0_1.additionList:align(#slot3_1)
	LoadSpriteAsync("island/islandrestevent/" .. ((slot1:getConfig("aera_group") or 1) .. slot0_1.config.id), function (slot0)
		if IsNil(slot0_1.bigIcon) then
			return
		end

		slot0_1.bigIcon.sprite = slot0
	end)
end

slot0.WarpItemInfo = function(slot0, slot1)
	local slot2, slot11
	slot2 = {}
	slot3, slot4 = slot1:GetEventInfo()
	slot5 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot9 = "item_id"

	for slot9, slot10 in ipairs(slot1:getConfig(slot9)) do
		slot11 = slot5:GetItemById(slot10[1])
		slot11 = slot11 or IslandItem.New({
			id = slot10[1]
		})

		if slot11 and slot4[slot11.id] then
			table.insert(slot2, slot11)
		end
	end

	return slot2
end

slot0.WarpAdditionInfo = function(slot0)
	slot1 = {}

	table.insert(slot1, {
		i18n("island_addition_influence"),
		slot0.config.influence_bonus
	})
	table.insert(slot1, {
		i18n("island_addition_sale"),
		slot0.config.event_effect[1][1]
	})

	return slot1
end

slot0.OnHide = function(slot0)
	if slot0.settings.onHide then
		slot0.settings.onHide()

		slot0.settings.onHide = nil
	end

	if slot0.dftAniEvent then
		slot0.dftAniEvent:SetEndEvent(nil)
	end

	if slot0.settings.blur then
		slot0:UnBlurPanel()
	end
end

return slot0
