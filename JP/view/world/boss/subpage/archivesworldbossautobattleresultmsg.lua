local slot0_0
slot0_0 = class("ArchivesWorldBossAutoBattleResultMsg", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "ArchivesWorldBossAutoBattleResultUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("window/top/close")
	slot0.confirmBtn = slot0._tf:Find("window/btns/start")

	setText(slot0._tf:Find("window/top/title"), i18n("world_boss_title_auto_battle"))
	setText(slot0._tf:Find("window/msg_panel/label"), i18n("world_boss_archives_auto_battle_reusle_title"))
	setText(slot0._tf:Find("window/msg_panel/battle_cnt/label"), i18n("world_boss_title_battle_cnt"))
	setText(slot0._tf:Find("window/msg_panel/damage/label"), i18n("world_boss_title_total_damage"))
	setText(slot0._tf:Find("window/msg_panel/oil/label"), i18n("world_boss_title_consume_oil_cnt"))
	setText(slot0._tf:Find("window/btns/start/pic"), i18n("text_confirm"))

	slot0.battleCntTxt = slot0._tf:Find("window/msg_panel/battle_cnt/Text"):GetComponent(typeof(Text))
	slot0.damageTxt = slot0._tf:Find("window/msg_panel/damage/Text"):GetComponent(typeof(Text))
	slot0.oilTxt = slot0._tf:Find("window/msg_panel/oil/Text"):GetComponent(typeof(Text))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0.battleCntTxt.text = slot1.battleCnt
	slot0.damageTxt.text = slot1.damage
	slot0.oilTxt.text = slot1.oil

	slot0_0.super.Show(slot0)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
