local slot0, slot1, slot2_0, slot3_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleDataFunction
slot2_0 = slot0.Battle.BattleConfig
slot3_0 = class("BattleYumiaManaView")
slot0.Battle.BattleYumiaManaView = slot3_0
slot3_0.__name = "BattleYumiaManaView"
slot3_0.TIPS_DURATION = 5

slot3_0.Ctor = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0._tf = slot1
	slot0._go = slot1.gameObject

	slot0:init()
end

slot3_0.init = function(slot0_1)
	slot0_1._apCap = slot2_0.FLEET_ATTR_CAP[slot0_1:GetAttrName()]
	slot0_1._count = findTF(slot0_1._tf, "count")
	slot0_1._progress = findTF(slot0_1._tf, "progress")
	slot0_1._countText = slot0_1._count:GetComponent(typeof(Text))

	SetActive(slot0_1._tf, true)

	slot0_1._barVector = rtf(slot0_1._progress).sizeDelta

	slot0_1:UpdateMana(0)
	setText(findTF(slot0_1._tf, "tips/text"), i18n("yumia_mana_battle_tip"))
	setText(findTF(slot0_1._tf, "tips/text_shade"), i18n("yumia_mana_battle_tip"))
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:showTips()
	end)
end

slot3_0.UpdateMana = function(slot0, slot1)
	setText(slot0._count, slot1)

	slot0._barVector.x = slot1
	rtf(slot0._progress).sizeDelta = slot0._barVector
end

slot3_0.GetAttrName = function(slot0)
	return slot2_0.YUMIA_MANA_NAME
end

slot3_0.showTips = function(slot0_1)
	if LeanTween.isTweening(slot0_1._go) then
		return
	end

	SetActive(slot0_1._tf:Find("tips"), true)
	LeanTween.delayedCall(slot0_1._go, slot3_0.TIPS_DURATION, System.Action(function ()
		SetActive(slot0_1._tf:Find("tips"), false)
	end))
end

slot3_0.Dispose = function(slot0)
	LeanTween.cancel(slot0._go)
	pg.DelegateInfo.Dispose(slot0)

	slot0._count = nil
	slot0._progress = nil
	slot0._countText = nil
	slot0._tf = nil
end
