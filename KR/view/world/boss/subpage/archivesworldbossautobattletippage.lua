local slot0_0
slot0_0 = class("ArchivesWorldBossAutoBattleTipPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "ArchivesWorldBossAutoBattleTipUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("window/top/close")
	slot0.startBtn = slot0._tf:Find("window/btns/start")
	slot0.cancelBtn = slot0._tf:Find("window/btns/cancel")

	setText(slot0._tf:Find("window/top/title"), i18n("world_boss_title_auto_battle"))
	setText(slot0._tf:Find("window/msg_panel/highest_damage/label"), i18n("world_boss_title_highest_damge"))
	setText(slot0._tf:Find("window/msg_panel/label"), i18n("world_boss_title_estimation"))
	setText(slot0._tf:Find("window/msg_panel/battle_cnt/label"), i18n("world_boss_title_battle_cnt"))
	setText(slot0._tf:Find("window/msg_panel/oil/label"), i18n("world_boss_title_consume_oil_cnt"))
	setText(slot0._tf:Find("window/msg_panel/time/label"), i18n("world_boss_title_spend_time"))
	setText(slot0._tf:Find("window/btns/cancel/pic"), i18n("word_cancel"))
	setText(slot0._tf:Find("window/btns/start/pic"), i18n("word_start"))

	slot0.highestDamageTxt = slot0._tf:Find("window/msg_panel/highest_damage/Text"):GetComponent(typeof(Text))
	slot0.battleCntTxt = slot0._tf:Find("window/msg_panel/battle_cnt/Text"):GetComponent(typeof(Text))
	slot0.oilTxt = slot0._tf:Find("window/msg_panel/oil/Text"):GetComponent(typeof(Text))
	slot0.timeTxt = slot0._tf:Find("window/msg_panel/time/Text"):GetComponent(typeof(Text))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.startBtn, function ()
		if slot0_1.OnYes then
			slot0_1.OnYes()
		end

		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.highestDamageTxt.text = slot1.highestDamage
	slot0.battleCntTxt.text = slot1.autoBattleCnt > 100 and ">100" or slot1.autoBattleCnt
	slot0.oilTxt.text = slot1.oil
	slot0.timeTxt.text = slot1.time .. "MIN"
	slot0.OnYes = slot1.onYes
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	slot0.OnYes = nil
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
