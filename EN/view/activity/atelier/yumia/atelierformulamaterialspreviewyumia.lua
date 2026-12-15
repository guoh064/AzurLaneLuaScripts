local slot0_0
slot0_0 = class("AtelierFormulaMaterialsYumiaPreview", import("view.activity.Atelier.base.AtelierFormulaMaterialsPreview"))

slot0_0.InitCustom = function(slot0)
	setText(slot0._tf:Find("Frame/closeText"), i18n("yumia_atelier_tip13"))
	setText(slot0._tf:Find("Frame/Text"), i18n("yumia_atelier_tip11"))
	setText(slot0._tf:Find("Frame/Text_1"), i18n("yumia_atelier_tip12"))
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("BG"), function ()
		slot0_1:HideMaterialsPreview(true)
	end, SFX_CANCEL)
end

slot0_0.ShowMaterialsPreview = function(slot0_1, slot1)
	local slot2, slot11, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot12_1, slot13_1
	slot2 = GetComponent(slot0_1._tf, typeof(Animation))

	slot2:Play("Anim_AtelierCompositeYumiaUI_FormulaMaterialPreview_In")
	setActive(slot0_1._go, true)

	slot3_1 = pg.UIMgr.GetInstance()

	slot3_1:BlurPanel(slot0_1._tf)

	slot3_1 = slot0_1.activity
	slot3_1 = slot3_1:GetItems()
	slot4_1 = slot0_1.activity
	slot4_1 = slot4_1:GetFormulas()[slot0_1.contextData.formulaId]
	slot5_1 = AtelierMaterial.bindConfigTable()
	slot6_1 = {}
	slot7_1 = {}
	slot8_1 = {}

	slot9_1 = function(slot0)
		local slot1
		slot1 = slot8_1[slot0:GetConfigID()]
		slot1 = slot1 or Clone(slot3_1[slot0:GetConfigID()])

		assert(slot1, "Using Unexist material")

		slot1.count = slot1.count - 1
		slot8_1[slot0:GetConfigID()] = slot1
	end

	_.each(slot1, function (slot0)
		local slot2, slot3
		slot2 = slot0.Data:GetLimitItemID()

		if slot2 ~= 0 then
			slot3 = slot8_1[slot2]
			slot3 = slot3 or slot3_1[slot2]

			if slot3 and slot3.count > 0 then
				slot6_1[slot2] = (slot6_1[slot2] or 0) + 1

				slot9_1(slot3)
			else
				slot7_1[slot2] = (slot7_1[slot2] or 0) + 1
			end
		end
	end)

	slot10_1 = function(slot0)
		local slot1, slot2, slot8
		if slot0.Instance then
			if slot0.Data:GetLimitItemID() == 0 then
				slot6_1[slot0.Instance:GetConfigID()] = (slot6_1[slot0.Instance:GetConfigID()] or 0) + 1

				slot9_1(slot0.Instance)
			end

			return
		end

		slot1 = slot0.Data
		slot2 = nil

		for slot6, slot7 in ipairs(slot5_1.all) do
			slot8 = slot8_1[slot7]
			slot8 = slot8 or slot3_1[slot7] or AtelierMaterial.New({
				configId = slot7
			})

			if slot8:IsNormal() and slot1:CanUseMaterial(slot8, slot4_1, slot0_1.contextData.versionIndex) then
				slot2 = slot2 or slot7

				if slot8.count > 0 then
					slot6_1[slot2] = (slot6_1[slot2] or 0) + 1

					slot9_1(slot8)

					return
				end
			end
		end

		if slot2 then
			slot7_1[slot2] = (slot7_1[slot2] or 0) + 1
		else
			assert(false, string.format("节点 %s 找不到合适的材料", slot1:GetConfigID()))
		end
	end

	_.each(slot1, function (slot0)
		if slot0.Data:GetType() == AtelierFormulaCircle.TYPE.NORMAL then
			slot10_1(slot0)
		end
	end)
	_.each(slot1, function (slot0)
		if slot0.Data:GetType() == AtelierFormulaCircle.TYPE.ANY then
			slot10_1(slot0)
		end
	end)
	_.each(slot1, function (slot0)
		if slot0.Data:GetType() == AtelierFormulaCircle.TYPE.ELEMENT_CATEGORY then
			slot10_1(slot0)
		end
	end)
	_.each(slot1, function (slot0)
		if slot0.Data:GetType() == AtelierFormulaCircle.TYPE.CATEGORY then
			slot10_1(slot0)
		end
	end)
	_.each(slot1, function (slot0)
		if slot0.Data:GetType() == AtelierFormulaCircle.TYPE.ELEMENT then
			slot10_1(slot0)
		end
	end)
	_.each(slot1, function (slot0)
		if slot0.Data:GetType() == AtelierFormulaCircle.TYPE.NONE then
			slot10_1(slot0)
		end
	end)

	slot11 = function(slot0, slot1)
		return slot0 < slot1
	end

	slot12_1 = {}

	for slot16, slot17 in pairs(slot6_1) do
		table.insert(slot12_1, slot16)
	end

	slot13_1 = {}

	for slot17, slot18 in pairs(slot7_1) do
		table.insert(slot13_1, slot17)
	end

	table.sort(slot12_1, slot11)
	table.sort(slot13_1, slot11);
	(function ()
		local slot0
		slot0 = slot0_1._tf:Find("Frame/Scroll/Content")

		setActive(slot0.parent, #slot12_1 > 0)

		if #slot12_1 == 0 then
			return
		end

		table.Foreach(CustomIndexLayer.Clone2Full(slot0, #slot12_1), function (slot0, slot1)
			local slot2, slot3_3
			slot2 = slot12_1[slot0]
			slot3_3 = AtelierMaterial.New({
				configId = slot2
			})
			slot3_3.count = slot6_1[slot2]

			slot0_1._parentClass:UpdateRyzaItem(slot1, slot3_3, true)
			onButton(slot0_1, slot1, function ()
				slot0_1._parentClass:ShowItemDetail(slot3_3)
			end, SFX_PANEL)
		end)
	end)();
	(function ()
		local slot0
		slot0 = slot0_1._tf:Find("Frame/LackScroll/Content")

		setActive(slot0.parent, #slot13_1 > 0)

		if #slot13_1 == 0 then
			return
		end

		table.Foreach(CustomIndexLayer.Clone2Full(slot0, #slot13_1), function (slot0, slot1)
			local slot2, slot3_3
			slot2 = slot13_1[slot0]
			slot3_3 = AtelierMaterial.New({
				configId = slot2
			})
			slot3_3.count = slot7_1[slot2]

			slot0_1._parentClass:UpdateRyzaItem(slot1, slot3_3, true)
			onButton(slot0_1, slot1, function ()
				slot0_1._parentClass:ShowItemDetail(slot3_3)
			end, SFX_PANEL)
		end)
	end)()
	slot0_1:AddTimer(#slot12_1, #slot13_1)
end

slot0_0.HideMaterialsPreview = function(slot0_1, slot1)
	local slot2_1
	if not isActive(slot0_1._go) then
		return
	end

	slot2_1 = GetComponent(slot0_1._tf, typeof(Animation))

	slot2_1:Play("Anim_AtelierCompositeYumiaUI_FormulaMaterialPreview_Out")
	pg.UIMgr.GetInstance():LoadingOn(false)

	if not slot1 then
		slot0_1:StopCloseTimer()
		pg.UIMgr.GetInstance():LoadingOff()
		slot0_1:StopTimer()
		slot0_0.super.HideMaterialsPreview(slot0_1)

		return
	end

	slot0_1.closeTimer = FrameTimer.New(function ()
		if not slot2_1:IsPlaying("Anim_AtelierCompositeYumiaUI_FormulaMaterialPreview_Out") then
			slot0_1:StopCloseTimer()
			pg.UIMgr.GetInstance():LoadingOff()
			slot0_1:StopTimer()
			slot0_0.super.HideMaterialsPreview(slot0_1)
		end
	end, 1, -1)

	slot0_1.closeTimer:Start()

	return true
end

slot0_0.StopCloseTimer = function(slot0)
	if slot0.closeTimer then
		slot0.closeTimer:Stop()

		slot0.closeTimer = nil
	end
end

slot0_0.AddTimer = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1, slot5_1
	slot3 = 0
	slot4_1 = slot0_1._tf:Find("Frame/Scroll/Content")
	slot5_1 = slot0_1._tf:Find("Frame/LackScroll/Content")
	slot0_1.timer = FrameTimer.New(function ()
		local slot0, slot1, slot2, slot3
		slot0 = 0

		for slot4 = 0, slot4_1.childCount - 1 do
			if slot4_1:GetChild(slot4).gameObject.activeSelf then
				slot0 = slot0 + 1
			end
		end

		slot1 = math.min(slot0, math.min(slot1_1, 8))
		slot2 = 0

		for slot6 = 0, slot5_1.childCount - 1 do
			if slot5_1:GetChild(slot6).gameObject.activeSelf then
				slot2 = slot2 + 1
			end
		end

		slot3 = math.min(slot2, math.min(slot2_1, 8))

		if slot1 <= slot1_1 and slot3 <= slot2_1 then
			slot0_1:StopTimer()
			slot0_1:AddTimer2()
		end
	end, 1, -1)

	slot0_1.timer:Start()
end

slot0_0.AddTimer2 = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1, slot5_1
	slot1_1 = slot0_1._tf:Find("Frame/Scroll/Content")
	slot2_1 = slot0_1._tf:Find("Frame/LackScroll/Content")
	slot3_1 = slot1_1.childCount
	slot4_1 = slot2_1.childCount

	for slot8 = 0, slot3_1 - 1 do
		SetComponentEnabled(slot1_1:GetChild(slot8), typeof(Animation), false)

		GetComponent(slot1_1:GetChild(slot8), typeof(CanvasGroup)).alpha = 0
	end

	for slot8 = 0, slot4_1 - 1 do
		SetComponentEnabled(slot2_1:GetChild(slot8), typeof(Animation), false)

		GetComponent(slot2_1:GetChild(slot8), typeof(CanvasGroup)).alpha = 0
	end

	slot5_1 = 0
	slot0_1.timer = Timer.New(function ()
		local slot0
		if slot3_1 <= slot5_1 and slot4_1 <= slot5_1 then
			slot0_1:StopTimer()

			return
		end

		if slot5_1 < slot3_1 then
			slot0 = GetComponent(slot1_1:GetChild(slot5_1), typeof(Animation))
			slot0.enabled = true

			slot0:Stop()
			slot0:Play("Anim_AtelierStoreYumiaUI_Tpl_In")
		end

		if slot5_1 < slot4_1 then
			slot0 = GetComponent(slot2_1:GetChild(slot5_1), typeof(Animation))
			slot0.enabled = true

			slot0:Stop()
			slot0:Play("Anim_AtelierStoreYumiaUI_Tpl_In")
		end

		slot5_1 = slot5_1 + 1
	end, 0.08, -1)

	slot0_1.timer:Start()
end

slot0_0.StopTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

return slot0_0
