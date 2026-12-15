slot0 = class("AtelierFormulaMaterialsPreview", import("view.base.BasePanel"))

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject
	slot0._tf = slot1
	slot0._parentClass = slot2

	slot0:attach(slot2)
	setActive(slot0._go, false)
	slot0:Init()
end

slot0.Init = function(slot0)
	slot0:InitCustom()
end

slot0.InitCustom = function(slot0)
	setText(slot0._tf:Find("Frame/Text"), i18n("ryza_tip_item_access"))
end

slot0.SetContextData = function(slot0, slot1)
	slot0.contextData = slot1
end

slot0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0.didEnter = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("BG"), function ()
		slot0_1:HideMaterialsPreview()
	end, SFX_CANCEL)
end

slot0.ShowMaterialsPreview = function(slot0_1, slot1)
	local slot10, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	setActive(slot0_1._go, true)

	slot2_1 = pg.UIMgr.GetInstance()

	slot2_1:BlurPanel(slot0_1._tf)

	slot2_1 = slot0_1.activity
	slot2_1 = slot2_1:GetItems()
	slot3_1 = slot0_1.activity
	slot3_1 = slot3_1:GetFormulas()[slot0_1.contextData.formulaId]
	slot4_1 = AtelierMaterial.bindConfigTable()
	slot5_1 = {}
	slot6_1 = {}
	slot7_1 = {}

	slot8_1 = function(slot0)
		local slot1
		slot1 = slot7_1[slot0:GetConfigID()]
		slot1 = slot1 or Clone(slot2_1[slot0:GetConfigID()])

		assert(slot1, "Using Unexist material")

		slot1.count = slot1.count - 1
		slot7_1[slot0:GetConfigID()] = slot1
	end

	_.each(slot1, function (slot0)
		local slot2, slot3, slot4
		slot2 = slot0.Data:GetLimitItemID()

		if slot2 ~= 0 then
			slot3 = slot7_1[slot2]
			slot3 = slot3 or slot2_1[slot2]

			if slot3 and slot3.count > 0 then
				slot4 = AtelierMaterial.New({
					configId = slot2
				})
				slot4.count = false

				table.insert(slot5_1, slot4)
				slot8_1(slot3)
			else
				slot4 = AtelierMaterial.New({
					configId = slot2
				})
				slot4.count = false

				table.insert(slot6_1, slot4)
			end
		end
	end)

	slot9_1 = function(slot0)
		local slot1, slot2, slot3, slot8, slot9
		if slot0.Instance then
			slot1 = AtelierMaterial.New({
				configId = slot0.Instance:GetConfigID()
			})
			slot1.count = false

			table.insert(slot5_1, slot1)
			slot8_1(slot0.Instance)

			return
		end

		slot1 = slot0.Data
		slot2 = nil

		for slot6, slot7 in ipairs(slot4_1.all) do
			slot8 = slot7_1[slot7]
			slot8 = slot8 or slot2_1[slot7] or AtelierMaterial.New({
				configId = slot7
			})

			if slot8:IsNormal() and slot1:CanUseMaterial(slot8, slot3_1, slot0_1.contextData.versionIndex) then
				slot2 = slot2 or slot7

				if slot8.count > 0 then
					slot9 = AtelierMaterial.New({
						configId = slot7
					})
					slot9.count = false

					table.insert(slot5_1, slot9)
					slot8_1(slot8)

					return
				end
			end
		end

		slot3 = AtelierMaterial.New({
			configId = slot2
		})
		slot3.count = false

		table.insert(slot6_1, slot3)
	end

	_.each(slot1, function (slot0)
		if slot0.Data:GetType() == AtelierFormulaCircle.TYPE.NORMAL then
			slot9_1(slot0)
		end
	end)
	_.each(slot1, function (slot0)
		if slot0.Data:GetType() == AtelierFormulaCircle.TYPE.ANY then
			slot9_1(slot0)
		end
	end)
	_.each(slot1, function (slot0)
		if slot0.Data:GetType() == AtelierFormulaCircle.TYPE.ELEMENT_CATEGORY then
			slot9_1(slot0)
		end
	end)
	_.each(slot1, function (slot0)
		if slot0.Data:GetType() == AtelierFormulaCircle.TYPE.CATEGORY then
			slot9_1(slot0)
		end
	end)
	_.each(slot1, function (slot0)
		if slot0.Data:GetType() == AtelierFormulaCircle.TYPE.ELEMENT then
			slot9_1(slot0)
		end
	end)
	_.each(slot1, function (slot0)
		if slot0.Data:GetType() == AtelierFormulaCircle.TYPE.NONE then
			slot9_1(slot0)
		end
	end)

	slot10 = function(slot0, slot1)
		return slot0:GetConfigID() < slot1:GetConfigID()
	end

	table.sort(slot5_1, slot10)
	table.sort(slot6_1, slot10);
	(function ()
		local slot0
		slot0 = slot0_1._tf:Find("Frame/Scroll/Content/Owned/List")

		setActive(slot0.parent, #slot5_1 > 0)

		if #slot5_1 == 0 then
			return
		end

		table.Foreach(CustomIndexLayer.Clone2Full(slot0, #slot5_1), function (slot0, slot1)
			local slot3, slot2_3
			slot2_3 = slot5_1[slot0]
			slot3 = slot0_1._parentClass

			slot3:UpdateRyzaItem(slot1:Find("IconBG"), slot2_3, true)
			onButton(slot0_1, slot1, function ()
				slot0_1._parentClass:ShowItemDetail(slot2_3)
			end, SFX_PANEL)
		end)
	end)();
	(function ()
		local slot0
		slot0 = slot0_1._tf:Find("Frame/Scroll/Content/Lack/List")

		setActive(slot0.parent, #slot6_1 > 0)

		if #slot6_1 == 0 then
			return
		end

		table.Foreach(CustomIndexLayer.Clone2Full(slot0, #slot6_1), function (slot0, slot1)
			local slot3, slot2_3
			slot2_3 = slot6_1[slot0]
			slot3 = slot0_1._parentClass

			slot3:UpdateRyzaItem(slot1:Find("IconBG"), slot2_3, true)
			onButton(slot0_1, slot1, function ()
				slot0_1._parentClass:ShowItemDetail(slot2_3)
			end, SFX_PANEL)
		end)
	end)()
end

slot0.HideMaterialsPreview = function(slot0)
	if not isActive(slot0._go) then
		return
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentClass._tf)
	setActive(slot0._go, false)

	return true
end

slot0.willExit = function(slot0)
	slot0:detach()
end

return slot0
