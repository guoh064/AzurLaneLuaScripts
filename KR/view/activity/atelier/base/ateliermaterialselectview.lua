slot0 = class("AtelierMaterialSelectView", import("view.base.BasePanel"))

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject
	slot0._tf = slot1
	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0.Init = function(slot0_1)
	slot0_1.BG = slot0_1._tf:Find("BG")
	slot0_1.candicatesRect = GetComponent(slot0_1._tf:Find("Frame/List"), "LScrollRect")

	setActive(slot0_1._tf:Find("Frame/Item"), false)

	slot0_1.candicatesRect.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateCandicateItem(slot0 + 1, slot1)
	end

	setActive(slot0_1._go, false)
	slot0_1:InitCustom()
end

slot0.InitCustom = function(slot0)
	setText(slot0._tf:Find("Frame/Item"):Find("IconBG/Lack/Text"), i18n("ryza_ui_show_acess"))
end

slot0.SetContextData = function(slot0, slot1)
	slot0.contextData = slot1
end

slot0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.BG, function ()
		slot0_1:CloseCandicatePanel()
	end, SFX_CANCEL)
end

slot0.UpdateCandicateItem = function(slot0_1, slot1, slot2)
	local slot3, slot4_1, slot5_1
	slot3 = tf(slot2)
	slot4_1 = slot0_1.candicates[slot1]

	slot0_1._parentClass:UpdateRyzaItem(slot3:Find("IconBG"), slot4_1, true)

	slot5_1 = slot4_1.count <= 0

	setActive(slot3:Find("IconBG/Lack"), slot5_1)
	onButton(slot0_1, slot3, function ()
		if slot5_1 then
			slot4_1 = CreateShell(slot4_1)
			slot4_1.count = false

			slot0_1._parentClass:ShowItemDetail(slot4_1)
		else
			slot0_1._parentClass:OnSelectMaterial(slot0_1.nodeTarget, slot4_1)
			slot0_1:HideCandicatePanel()
		end
	end, SFX_PANEL)
end

slot0.ShowCandicatePanel = function(slot0, slot1, slot2, slot3)
	slot4 = slot0._tf:Find("Target")
	slot5 = tf(Instantiate(slot1))

	SetComponentEnabled(slot5, typeof(Button), false)
	removeAllChildren(slot0._tf:Find("Target"))
	setParent(slot5, slot4)
	setAnchoredPosition(slot5, Vector2.zero)
	slot0:HideNodeLinks(slot5)

	slot6 = slot0._parentClass.layerFormulaDetailPanel

	setAnchoredPosition(slot0._parentClass.scrollView:Find("Content"), slot4.anchoredPosition - (slot1.anchoredPosition + slot0._parentClass.scrollView.anchoredPosition))
	pg.UIMgr.GetInstance():BlurPanel(slot0._parentClass.top)
	setActive(slot0._go, true)
	SetComponentEnabled(slot0._parentClass.scrollView, typeof(ScrollRect), false)

	slot0.nodeTarget = slot2

	slot0:PlayBgAnimation()
	slot0:UpdateCandicatePanel(slot3)
end

slot0.CloseCandicatePanel = function(slot0_1)
	slot0_1:StopBgAnimation(function ()
		slot0_1:HideCandicatePanel()
	end)
end

slot0.HideCandicatePanel = function(slot0)
	if not isActive(slot0._go) then
		return
	end

	pg.UIMgr.GetInstance():OverlayPanel(slot0._parentClass.top)
	slot0._parentClass.painting:SetSiblingIndex(1)
	setActive(slot0._go, false)
	removeAllChildren(slot0._tf:Find("Target"))
	SetComponentEnabled(slot0._parentClass.scrollView, typeof(ScrollRect), true)

	slot0.candicateTarget = nil

	return true
end

slot0.UpdateCandicatePanel = function(slot0_1, slot1_1)
	local slot4, slot2_1, slot3_1
	slot0_1.candicates = {}
	slot2_1 = slot0_1.activity:GetItems()
	slot3_1 = slot0_1.activity:GetFormulas()[slot0_1.contextData.formulaId]
	slot4 = _.map(pg.activity_ryza_item.all, function (slot0_2)
		local slot1
		slot1 = slot2_1[slot0_2]
		slot1 = slot1 or AtelierMaterial.New({
			configId = slot0_2
		})

		if slot1:IsShow() ~= 0 and slot0_1.nodeTarget.Data:CanUseMaterial(slot1, slot3_1, slot0_1.contextData.versionIndex) then
			if slot2_1[slot0_2] then
				slot1 = AtelierMaterial.New({
					configId = slot0_2,
					count = slot2_1[slot0_2].count
				})
				slot1.count = _.reduce(slot1_1, slot1.count, function (slot0, slot1)
					if slot1.Instance and slot1.Instance:GetConfigID() == slot0_2 then
						slot0 = slot0 - 1
					end

					return slot0
				end)
			end

			return slot1
		end
	end)

	table.sort(slot4, function (slot0, slot1)
		if slot0.count * slot1.count == 0 and slot0.count - slot1.count ~= 0 then
			return slot0.count < slot1.count
		else
			return slot0:GetConfigID() < slot1:GetConfigID()
		end
	end)
	_.each(slot4, function (slot0)
		local slot4
		slot4 = 1

		for slot4 = 1, math.max(slot0.count, slot4) do
			table.insert(slot0_1.candicates, slot0)
		end
	end)
	slot0_1.candicatesRect:SetTotalCount(#slot0_1.candicates, 0)
end

slot0.willExit = function(slot0)
	slot0:detach()
end

slot0.HideNodeLinks = function(slot0, slot1)
	for slot5 = 1, 6 do
		setActive(slot1:Find("Links"):GetChild(slot5 - 1), false)
	end
end

slot0.PlayBgAnimation = function(slot0)
	local slot1, slot2
	slot1 = slot0._tf:Find("TargetBG")
	slot1.localRotation = Quaternion.identity
	slot2 = slot0.nodeTarget.Data:GetType() == AtelierFormulaCircle.TYPE.BASE and 300 or 245

	setSizeDelta(slot1, {
		x = slot2,
		y = slot2
	})
	GetComponent(slot1, typeof(Animator)):SetBool("Selecting", true)
end

slot0.StopBgAnimation = function(slot0_1, slot1_1)
	local slot2_1
	slot0_1._parentClass:LoadingOn()

	slot2_1 = GetComponent(slot0_1._tf:Find("TargetBG"), typeof(DftAniEvent))

	slot2_1:SetEndEvent(function ()
		slot0_1._parentClass:LoadingOff()
		slot1_1()
		slot2_1:SetEndEvent(nil)
	end)
	GetComponent(slot0_1._tf:Find("TargetBG"), typeof(Animator)):SetBool("Selecting", false)
end

return slot0
