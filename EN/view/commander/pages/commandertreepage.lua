slot0 = class("CommanderTreePage", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "CommanderTreeUI"
end

slot0.OnInit = function(slot0_1)
	slot0_1.treePanel = slot0_1._tf
	slot0_1.treeList = UIItemList.New(slot0_1.treePanel:Find("bg/frame/bg/talents"), slot0_1.treePanel:Find("bg/frame/bg/talents/telent"))
	slot0_1.treeTalentDesTxt = slot0_1.treePanel:Find("bg/frame/bg/desc/Text"):GetComponent(typeof(Text))
	slot0_1.treePanelCloseBtn = slot0_1.treePanel:Find("bg/frame/close_btn")

	setActive(slot0_1.treePanel, false)
	onButton(slot0_1, slot0_1.treePanel, function ()
		slot0_1:closeTreePanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.treePanelCloseBtn, function ()
		slot0_1:closeTreePanel()
	end, SFX_PANEL)
	setText(slot0_1._tf:Find("Text"), i18n("commander_choice_talent_4"))
end

slot0.Show = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	setActive(slot0_1.treePanel, true)
	slot0_1.treePanel:SetAsLastSibling()

	slot2_1 = function(slot0)
		slot0_1.treeTalentDesTxt.text = slot0:getConfig("desc")
	end

	slot3_1 = slot1_1:getTalentList()

	slot0_1.treeList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = CommanderTalent.New({
				origin = false,
				id = slot3_1[slot1 + 1]
			})

			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot2_1(slot3_2)
				end
			end, SFX_PANEL)
			setText(slot2:Find("name"), slot3_2:getConfig("name"))
			triggerToggle(slot2, slot1_1.id == slot3_2.id)
			setActive(slot2:Find("curr"), slot1_1.id == slot3_2.id)
			setActive(slot2:Find("arr"), slot1 ~= #slot3_1 - 1)
			GetImageSpriteFromAtlasAsync("CommanderTalentIcon/" .. slot3_2:getConfig("icon"), "", slot2)
		end
	end)
	slot0_1.treeList:align(#slot3_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.Hide = function(slot0)
	slot0:closeTreePanel()
end

slot0.closeTreePanel = function(slot0)
	setActive(slot0.treePanel, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0.OnDestroy = function(slot0)
end

return slot0
