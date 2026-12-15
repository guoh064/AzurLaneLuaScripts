local slot0_0
slot0_0 = class("ActivityBossAmatsukazeScene", import(".ActivityBossGoriziaScene"))

slot0_0.getUIName = function(slot0)
	return "ActivityBossAmatsukazeUI"
end

slot0_0.init = function(slot0_1)
	slot0_0.super.init(slot0_1)
	onButton(slot0_1, slot0_1.top:Find("TopPage/top/btn_back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.top:Find("TopPage/top/btn_home"), function ()
		slot0_1.event:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
	setText(slot0_1.top:Find("TopPage/top/deco/Text"), i18n("event_worldboss_0827_title"))
	setText(slot0_1.top:Find("TopPage/top/deco/Text/Text_1"), i18n("event_worldboss_0827_title_en"))
	setText(slot0_1.top:Find("ticket/Desc"), i18n("word_special_challenge_ticket"))
end

return slot0_0
