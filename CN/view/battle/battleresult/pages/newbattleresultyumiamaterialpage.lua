local slot0_0
slot0_0 = class("NewBattleResultYumiaMaterialPage", import("view.base.BaseSubView"))
slot0_0.YUMIA_MATERIAL_DROP_TYPE_LIST = {
	DROP_TYPE_RYZA_DROP
}

slot0_0.NeedShowYumiaMaterailDrop = function(slot0)
	if not slot0 then
		return false
	end

	for slot4, slot5 in ipairs(slot0) do
		if table.contains(slot0_0.YUMIA_MATERIAL_DROP_TYPE_LIST, slot5.type) then
			return true
		end
	end

	return false
end

slot0_0.getUIName = function(slot0)
	return "NewBattleResultYumiaRewardPages"
end

slot0_0.OnLoaded = function(slot0)
	slot0.parentTr = slot0._tf.parent
	slot0.itemContainer = slot0._tf:Find("item/container")
	slot0.itemTpl = slot0._tf:Find("item/tpl")
	slot0.confirmBtn = slot0._tf:Find("confirm_btn")
	slot0.lineTxt = slot0._tf:Find("words/text")

	setText(slot0.confirmBtn:Find("text"), i18n("word_ok"))
end

slot0_0.SetUp = function(slot0_1, slot1_1)
	slot0_1:Show()
	seriesAsync({
		function (slot0)
			slot0_1:playAnima("Anim_NewBattleResultYumiaRewardPages_In")
			slot0_1:UpdateItem()
			slot0_1:UpdateLine()
			slot0_1:RegisterEvent(slot0)
		end
	}, function ()
		slot0_1:Clear()
		slot0_1:Destroy()
		slot1_1()
	end)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)

	slot0.parentTr:GetComponent(typeof(Image)).enabled = false

	SetActive(slot0.parentTr:Find("Effect"), false)
end

slot0_0.dropFilter = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0) do
		if table.contains(slot0_0.YUMIA_MATERIAL_DROP_TYPE_LIST, slot6.type) then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0_0.playAnima = function(slot0, slot1, slot2_1)
	local slot3, slot4
	slot3 = slot0._tf
	slot3 = slot3:GetComponent(typeof(Animation))

	slot3:Play(slot1)

	slot4 = slot0._tf
	slot4 = slot4:GetComponent(typeof(DftAniEvent))

	slot4:SetEndEvent(function ()
		slot2_1()
	end)
end

slot0_0.UpdateItem = function(slot0, slot1)
	local slot2, slot13, slot14, slot3_1, slot4_1
	slot2 = slot0_0.dropFilter
	slot3_1 = slot0.contextData.drops or {}
	slot3_1 = {}

	for slot7, slot8 in ipairs(slot2(slot3_1)) do
		for slot12 = 1, slot8.count do
			slot13 = Drop.New({
				count = 1,
				type = slot8.type,
				id = slot8.id
			})
			slot14 = cloneTplTo(slot0.itemTpl, slot0.itemContainer)

			setActive(slot14, false)
			table.insert(slot3_1, slot14)
			updateDrop(slot14:Find("IconTpl"), slot13)
		end
	end

	slot4_1 = 1
	slot0.timer = Timer.New(function ()
		local slot0
		slot0 = slot3_1[slot4_1]

		setActive(slot0, true)
		slot0:GetComponent(typeof(Animation)):Play("Anim_NewBattleResultYumiaRewardPages_Tpl_In")

		slot4_1 = slot4_1 + 1
	end, 0.08, #slot3_1)

	slot0.timer:Start()
end

slot0_0.UpdateLine = function(slot0)
	local slot1, slot4, slot5, slot6, slot7, slot8
	slot1 = slot0_0.dropFilter(slot0.contextData.drops or {})
	slot4 = AtelierMaterial.New({
		configId = slot1[math.random(#slot1)].id
	}):GetVoices()

	if slot4 and #slot4 > 0 then
		slot5 = slot4[math.random(#slot4)]
		slot6, slot7, slot8 = ShipWordHelper.GetWordAndCV(slot5[1], slot5[2], nil, PLATFORM_CODE ~= PLATFORM_US)

		if slot7 then
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot7)
		end

		setText(slot0.lineTxt, slot8)
	end
end

slot0_0.RegisterEvent = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.exited then
		return
	end

	slot2 = function()
		slot0_1:playAnima("Anim_NewBattleResultYumiaRewardPages_Out", slot1_1)
	end

	onButton(slot0_1, slot0_1._tf, slot2, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, slot2, SFX_PANEL)

	if slot0_1.contextData.autoSkipFlag then
		triggerButton(slot0_1._tf)
	end
end

slot0_0.Clear = function(slot0)
	removeOnButton(slot0._tf)
	removeOnButton(slot0.confirmBtn)
end

slot0_0.OnDestroy = function(slot0)
	slot0.exited = true

	if slot0:isShowing() then
		slot0:Hide()
	end

	if slot0.timer then
		slot0.timer:Stop()
	end

	slot0.parentTr:GetComponent(typeof(Image)).enabled = true

	SetActive(slot0.parentTr:Find("Effect"), true)
end

return slot0_0
