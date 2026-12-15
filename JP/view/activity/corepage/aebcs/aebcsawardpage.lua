slot0 = class("AEBCSAwardPage", import("view.activity.CorePage.BRS.HeiYanAwardPage"))

slot0.InitData = function(slot0_1)
	for slot4_1, slot5 in ipairs(slot0_1.table_Top) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1.pageIndex = slot4_1

				SetActive(slot0_1.bg_1, slot4_1 == 1)
				SetActive(slot0_1.bg_2, slot4_1 ~= 1)
				slot0_1:OnAnimation(slot4_1)
				slot0_1:DataList(slot4_1)
			end
		end, SFX_PANEL)
	end
end

slot0.OnAnimation = function(slot0, slot1)
	if slot1 ~= 1 then
		slot0.bg_2:GetComponent(typeof(Animation)):Play("AEBCSAwardPage_list_in")
	end
end

slot0.OnUpdateItem = function(slot0_1, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = slot0_1.showDataList[slot1 + 1]
	slot4 = slot2:Find("icon_mask/icon")

	updateDrop(slot4, {
		type = slot3_1.config.type,
		id = slot3_1.config.drop_id
	})
	onButton(slot0_1, slot4, function ()
		local slot0
		slot0 = {
			type = MSGBOX_TYPE_LIKN_COLLECT_GUIDE,
			show_type = Msgbox4LinkCollectGuide.SHOW_TYPE_LIMIT,
			drop_type = slot3_1.config.type,
			drop_id = slot3_1.config.drop_id,
			count = slot3_1.count,
			count_limit = slot3_1.config.count,
			skipable_list = slot3_1.config.link_params
		}

		slot0_1:selectBoxbg(slot0)
		slot0_1:updateBoxPanel(slot0)
		slot0_1:showBoxPanel(true)
	end, SFX_PANEL)
	slot0_1.super.OnUpdateItem(slot0_1, slot1, slot2)
end

slot0.UpdateView = function(slot0)
	for slot4 = 1, #slot0.table_Top do
		setText(slot0.table_Top[slot4]:Find("Label"), slot0:OnGetCount(slot4) .. "/" .. slot0:OnCount(slot4))
		setText(slot0.table_Top[slot4]:Find("type_image/name"), i18n("danmachi_award_" .. slot4))
	end

	triggerToggle(slot0.table_Top[slot0.pageIndex or 1], true)
end

slot0.selectBoxbg = function(slot0, slot1)
	if table.getCount(slot1.skipable_list) > 1 then
		setImageSprite(slot0.boxTF:Find("Panel/BG"), LoadSprite("ui/AEBCSAwardPage_atlas", "box_bg1"), true)
	elseif table.getCount(slot1.skipable_list) == 1 then
		setImageSprite(slot0.boxTF:Find("Panel/BG"), LoadSprite("ui/AEBCSAwardPage_atlas", "box_bg2"), true)
	end
end

slot0.RefreshCountText = function(slot0, slot1, slot2)
	setText(slot2:Find("owner/number"), slot1.count .. "/" .. slot1.config.count)
end

slot0.showBoxPanel = function(slot0, slot1)
	setActive(slot0.boxTF, slot1)

	if slot1 == true then
		pg.UIMgr.GetInstance():BlurPanel(slot0.boxTF)
	else
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.boxTF, slot0._tf)
	end
end

slot0.OnDestroy = function(slot0)
	slot0:showBoxPanel(false)
end

return slot0
