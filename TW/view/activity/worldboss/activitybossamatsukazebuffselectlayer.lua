local slot0_0
slot0_0 = class("ActivityBossAmatsukazeBuffSelectLayer", import(".ActivityBossBuffSelectLayerTemplate"))

slot0_0.getUIName = function(slot0)
	return "ActivityBossAmatsukazeBuffSelectUI"
end

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)
	setText(slot0.top:Find("TopPage/top/deco/Text"), i18n("event_worldboss_0827_title"))
	setText(slot0.top:Find("TopPage/top/deco/Text/Text_1"), i18n("event_worldboss_0827_title_en"))
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	slot0_0.super.didEnter(slot0_1)

	slot3 = slot0_1.top

	onButton(slot0_1, slot3:Find("TopPage/top/btn_back"), function ()
		slot0_1:closeView()
	end, SOUND_BACK)

	slot3 = slot0_1.top

	onButton(slot0_1, slot3:Find("TopPage/top/btn_home"), function ()
		slot0_1.event:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
end

return slot0_0
