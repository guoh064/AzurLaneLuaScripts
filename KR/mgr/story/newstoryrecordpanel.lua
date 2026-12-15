local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0
slot0 = class("NewStoryRecordPanel")
slot1_0 = 0
slot2_0 = 1
slot3_0 = 2
slot4_0 = 3
slot5_0 = 4
slot6_0 = 5
slot7_0 = 10

slot0.GetUIName = function(slot0)
	return "NewStoryRecordUI"
end

slot0.Ctor = function(slot0)
	slot0.state = slot1_0
end

slot0.Load = function(slot0_1)
	local slot1
	slot0_1.state = slot2_0
	slot0_1.parentTF = slot0_1:GetParent()
	slot1 = ResourceMgr.Inst

	slot1:getAssetAsync("ui/" .. slot0_1:GetUIName(), "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1
		slot1 = Object.Instantiate(slot0, slot0_1.parentTF)

		if slot0_1:IsLoading() then
			slot0_1.state = slot3_0

			slot0_1:Init(slot1)
		end
	end), true, true)
end

slot0.GetParent = function(slot0)
	return pg.NewStoryMgr.GetInstance().frontTr
end

slot0.IsEmptyOrUnload = function(slot0)
	return slot0.state == slot1_0 or slot0.state == slot6_0
end

slot0.IsLoading = function(slot0)
	return slot0.state == slot2_0
end

slot0.IsShowing = function(slot0)
	return slot0.state == slot4_0
end

slot0.CanOpen = function(slot0)
	return slot0.state == slot1_0 or slot0.state == slot5_0 or slot0.state == slot6_0
end

slot0.Init = function(slot0_1, slot1)
	local slot2
	slot0_1._go = slot1
	slot0_1._tf = slot1.transform
	slot0_1.pageAnim = slot0_1._tf:GetComponent(typeof(Animation))
	slot0_1.pageAniEvent = slot0_1._tf:GetComponent(typeof(DftAniEvent))
	slot0_1.container = slot0_1._tf:Find("content")
	slot2 = slot0_1._tf
	slot0_1.tpl = slot2:Find("content/tpl")
	slot0_1.cg = GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup))
	slot0_1.tplPools = {
		slot0_1.tpl
	}
	slot0_1.closeBtn = slot0_1._tf:Find("adapt/close")
	slot0_1.bgImage = slot0_1._tf:GetComponent(typeof(Image))
	slot0_1.scrollrect = slot0_1._tf:GetComponent(typeof(ScrollRect))
	slot0_1.contentSizeFitter = slot0_1._tf:Find("content"):GetComponent(typeof(ContentSizeFitter))

	onButton(nil, slot0_1.closeBtn, function ()
		setButtonEnabled(slot0_1.closeBtn, false)
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.state = slot4_0

	slot0_1:UpdateAll()
end

slot0.UpdateAll = function(slot0_1)
	slot0_1.cg.blocksRaycasts = false

	seriesAsync({
		function (slot0)
			slot0_1.cg.alpha = 0

			slot0_1:UpdateList(slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1.cg.alpha = 1

			slot0_1:PlayAnimation(slot0)
		end
	}, function ()
		slot0_1.cg.blocksRaycasts = true

		slot0_1:BlurPanel()
	end)
end

slot8_0 = function(slot0_1)
	setActive(slot0_1._tf, true)
	setButtonEnabled(slot0_1.closeBtn, true)
	slot0_1.pageAniEvent:SetEndEvent(function ()
		slot0_1.pageAniEvent:SetEndEvent(nil)
	end)
	slot0_1.pageAnim:Play("anim_storyrecordUI_record_in")

	slot0_1.state = slot4_0

	slot0_1:UpdateAll()
end

slot0.Show = function(slot0, slot1)
	slot0.recorder = slot1
	slot0.displays = slot1:GetContentList()

	if slot0:IsEmptyOrUnload() then
		slot0:Load()
	elseif not slot0:IsLoading() then
		slot8_0(slot0)
	end
end

slot9_0 = function(slot0)
	local slot1
	slot1 = nil
	slot2 = false

	if #slot0.tplPools <= 0 then
		slot1 = Object.Instantiate(slot0.tpl, slot0.tpl.parent)
	else
		slot2 = true
		slot1 = table.remove(slot0.tplPools, 1)
	end

	GetOrAddComponent(slot1, typeof(CanvasGroup)).alpha = 1

	return slot1, slot2
end

slot10_0 = function(slot0, slot1)
	setActive(slot1, false)

	GetOrAddComponent(slot1, typeof(CanvasGroup)).alpha = 1

	if #slot0.tplPools >= 5 and slot1 ~= slot0.tpl then
		Object.Destroy(slot1.gameObject)
	else
		table.insert(slot0.tplPools, slot1)
	end
end

slot0.UpdateList = function(slot0_1, slot1)
	local slot2, slot3, slot4_1, slot5_1
	if not slot0_1:IsShowing() then
		return
	end

	slot2 = slot0_1.displays
	slot3 = {}
	slot4_1 = 1
	slot0_1.usingTpls = {}
	slot5_1 = #slot2 < slot7_0 and #slot2 or slot7_0

	for slot9_1, slot10_1 in ipairs(slot2) do
		local slot11_1
		slot11_1 = #slot2

		table.insert(slot3, function (slot0)
			local slot1, slot2, slot3
			slot1, slot2 = slot9_0(slot0_1)

			if not slot2 then
				slot4_1 = slot4_1 + 1
			end

			slot0_1:UpdateRecord(slot1, slot10_1)
			table.insert(slot0_1.usingTpls, slot1)
			tf(slot1):SetAsLastSibling()

			if slot4_1 % 5 == 0 then
				slot4_1 = 1

				onNextTick(slot0)
			else
				slot0()
			end

			slot3 = slot1:GetComponent(typeof(Animation))

			if slot9_1 + slot5_1 <= slot11_1 then
				setActive(slot1, true)
				slot3:Play("anim_storyrecordUI_tql_reset")
			else
				GetOrAddComponent(slot1, typeof(CanvasGroup)).alpha = 0

				setActive(slot1, true)
			end
		end)
	end

	table.insert(slot3, function (slot0_2)
		onDelayTick(function ()
			slot0_1.contentSizeFitter.enabled = false
			slot0_1.contentSizeFitter.enabled = true

			scrollToBottom(slot0_1._tf)
			slot0_2()
		end, 0.05)
	end)
	seriesAsync(slot3, slot1)
end

slot0.PlayAnimation = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot0_1.displays

	if #slot2 < slot7_0 then
		slot3_1 = #slot2

		if not slot3_1 then
			slot3_1 = slot7_0
		end
	end

	slot4 = {}

	for slot8_1 = 1, slot3_1 do
		table.insert(slot4, function (slot0_2)
			local slot2, slot3
			slot2 = slot0_1.usingTpls[#slot0_1.usingTpls - slot3_1 + slot8_1]
			slot3 = slot2:GetComponent(typeof(Animation))

			slot3:Play("anim_storyrecordUI_tpl_in")
			onDelayTick(function ()
				slot0_2()
			end, 0.033)
		end)
	end

	seriesAsync(slot4)
	slot1()
end

slot0.UpdateIcon = function(slot0, slot1, slot2)
	GetImageSpriteFromAtlasAsync("SquareIcon/" .. slot1.icon, "", slot2:Find("Image"))
end

slot0.UpdateRecord = function(slot0, slot1, slot2)
	local slot3, slot5, slot6, slot7, slot8, slot4_1
	GetOrAddComponent(slot1, typeof(CanvasGroup)).alpha = 1
	slot3 = slot1:Find("icon")

	setActive(slot3, slot2.icon)

	if slot2.icon then
		slot0:UpdateIcon(slot2, slot3)
	end

	if slot2.name and slot2.nameColor then
		slot1:Find("name"):GetComponent(typeof(Outline)).effectColor = Color.NewHex(string.gsub(slot2.nameColor, "#", ""))

		setText(slot1:Find("name"), setColorStr(slot2.name, slot2.nameColor))
	else
		setText(slot1:Find("name"), slot2.name or "")
	end

	slot4_1 = slot2.list
	slot5 = UIItemList.New(slot1:Find("content"), slot1:Find("content/Text"))

	slot5:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setText(slot2, slot4_1[slot1 + 1])
		end
	end)
	slot5:align(#slot4_1)
	setActive(slot1:Find("player"), slot2.icon == nil and slot2.isPlayer)

	slot6 = slot2.icon == nil and slot2.name == nil
	slot7 = slot5.container:GetComponent(typeof(UnityEngine.UI.HorizontalOrVerticalLayoutGroup))
	slot8 = UnityEngine.RectOffset.New()
	slot8.left = 170
	slot8.right = 0
	slot8.top = slot6 and 25 or 90
	slot8.bottom = slot6 and 25 or 50
	slot7.padding = slot8
end

slot0.OnHide = function(slot0)
	slot0:Clear()
	slot0:UnblurPanel()
	setActive(slot0._tf, false)
	setButtonEnabled(slot0.closeBtn, true)

	slot0.state = slot5_0
end

slot0.Hide = function(slot0_1)
	if slot0_1:IsShowing() then
		slot0_1.pageAniEvent:SetEndEvent(nil)
		slot0_1.pageAniEvent:SetEndEvent(function ()
			slot0_1:OnHide()
		end)
		slot0_1.pageAnim:Play("anim_storyrecordUI_record_out")
	end
end

slot0.BlurPanel = function(slot0)
	local slot1, slot6
	setParent(pg.NewStoryMgr.GetInstance()._tf, pg.UIMgr.GetInstance().UIMain)

	slot1 = pg.UIMgr.GetInstance().OverlayMain
	slot0.hideNodes = {}

	for slot5 = 1, slot1.childCount do
		slot6 = slot1:GetChild(slot5 - 1)

		if isActive(slot6) then
			table.insert(slot0.hideNodes, slot6)
			setActive(slot6, false)
		end
	end

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.UnblurPanel = function(slot0)
	setParent(pg.NewStoryMgr.GetInstance()._tf, pg.UIMgr.GetInstance().OverlayToast)

	if slot0.hideNodes and #slot0.hideNodes > 0 then
		for slot4, slot5 in ipairs(slot0.hideNodes) do
			setActive(slot5, true)
		end
	end

	slot0.hideNodes = {}

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.parentTF)
end

slot0.Clear = function(slot0)
	for slot4, slot5 in ipairs(slot0.usingTpls) do
		slot10_0(slot0, slot5)
	end

	slot0.usingTpls = {}
end

slot0.Unload = function(slot0)
	if slot2_0 < slot0.state then
		slot0.state = slot6_0

		if not IsNil(slot0.closeBtn) then
			removeOnButton(slot0.closeBtn)
		end

		Object.Destroy(slot0._go)

		slot0._go = nil
		slot0._tf = nil
		slot0.container = nil
		slot0.tpl = nil
	end
end

slot0.Dispose = function(slot0)
	slot0:Hide()
	slot0:Unload()
end

return slot0
