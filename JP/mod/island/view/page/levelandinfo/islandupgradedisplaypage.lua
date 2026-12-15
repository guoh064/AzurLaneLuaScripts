local slot1, slot2, slot0_0
slot0_0 = class("IslandUpgradeDisplayPage", import("...base.IslandBasePage"))
slot1 = 1
slot2 = 2

slot0_0.getUIName = function(slot0)
	return "IslandCommonUpgradeDisplayUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.onlnyLevelTr = slot0._tf:Find("small")
	slot0.dropPanelTr = slot0._tf:Find("module")
	slot0.unlockUIList = UIItemList.New(slot0.dropPanelTr:Find("Board/Content/award/content"), slot0.dropPanelTr:Find("Board/Content/award/content/tpl"))
	slot0.canvasGroup = GetOrAddComponent(slot0._tf, typeof(CanvasGroup))

	setText(slot0._tf:Find("module/tip"), i18n("island_3Dshop_close"))
	setText(slot0._tf:Find("small/tip"), i18n("island_3Dshop_close"))
	GetComponent(slot0._tf:Find("module/bg/Top/title"), "Image"):SetNativeSize()
	GetComponent(slot0._tf:Find("module/bg/Top/title/title_item"), "Image"):SetNativeSize()
	GetComponent(slot0._tf:Find("module/bg/Top/star"), "Image"):SetNativeSize()
	GetComponent(slot0._tf:Find("module/bg/Top/star/title_item"), "Image"):SetNativeSize()
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		local slot0
		slot0 = slot0_1

		slot0:PlayExitAnimation(function ()
			local slot0
			slot0 = slot0_1.callback

			slot0_1:Hide()

			if slot0 then
				slot0()
			end
		end)
	end, SFX_PANEL)
end

slot0_0.PlayExitAnimation = function(slot0_1, slot1_1)
	local slot2, slot3_1
	slot2 = slot0_1.targetTr
	slot2 = slot2:GetComponent(typeof(Animation))
	slot3_1 = slot0_1.targetTr
	slot3_1 = slot3_1:GetComponent(typeof(DftAniEvent))
	slot0_1.canvasGroup.blocksRaycasts = false

	slot3_1:SetEndEvent(function ()
		slot3_1:SetEndEvent(nil)

		slot0_1.canvasGroup.blocksRaycasts = true

		slot1_1()
	end)

	if slot0_1.targetTr == slot0_1.onlnyLevelTr then
		slot2:Play("anim_Island_commonget_onlylv_out")
	else
		slot2:Play("anim_Island_commonget_single_out")
	end
end

slot0_0.Show = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot0_0.super.Show(slot0)

	slot0.callback = slot2
	slot3 = slot0:GetIsland()
	slot4 = slot1 and #slot1 > 0

	if slot4 then
		slot0:CommonSettings(slot3, slot0.dropPanelTr)
		slot0:UpdateUnlockList(slot1)
	else
		slot0:CommonSettings(slot3, slot0.onlnyLevelTr)
	end

	setActive(slot0.onlnyLevelTr, not slot4)
	setActive(slot0.dropPanelTr, slot4)

	slot0.targetTr = slot4 and slot0.dropPanelTr or slot0.onlnyLevelTr
	slot5 = slot0.targetTr:GetComponent(typeof(Animation))

	if slot0.targetTr == slot0.onlnyLevelTr then
		slot5:Play("anim_Island_commonget_onlylv_in")
	else
		slot5:Play("anim_Island_commonget_single_in")
	end

	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0.callback = nil

	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnShow = function(slot0)
	slot0.canvasGroup.interactable = true
	slot0.canvasGroup.blocksRaycasts = true
end

slot0_0.OnHide = function(slot0)
	slot0.canvasGroup.interactable = false
	slot0.canvasGroup.blocksRaycasts = false
end

slot0_0.CommonSettings = function(slot0, slot1, slot2)
	slot3 = slot1:GetLevel()

	setText(slot2:Find("Board/Top/LV/prev/prev_1"), "<size=50>" .. slot3 - 1 .. "</size>")
	setText(slot2:Find("Board/Top/LV/next/next_1"), "<size=50>" .. slot3 .. "</size>")
end

slot0_0.UpdateUnlockList = function(slot0, slot1_1)
	slot0.unlockUIList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1_1[slot1 + 1]

			updateCustomDrop(slot2, slot3)
			setText(slot2:Find("icon_bg/name_bg/Text"), shortenString(slot3:getConfigTable().unlock_text, 5))
			GetImageSpriteFromAtlasAsync("ui/islandupgradedisplayui_atlas", "ability_type" .. slot3:getConfigTable().show_type, slot2:Find("icon_bg/type"))
		end
	end)
	slot0.unlockUIList:align(#slot1_1)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
