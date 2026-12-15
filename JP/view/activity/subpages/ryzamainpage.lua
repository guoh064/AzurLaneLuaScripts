local slot0_0
slot0_0 = class("RyzaMainPage", import(".TemplatePage.PreviewTemplatePage"))

slot0_0.OnFirstFlush = function(slot0)
	local slot1
	slot0_0.super.OnFirstFlush(slot0)

	slot1 = slot0.btnList
	slot0.mountainBtn = slot1:Find("mountain")

	onButton(slot0, slot0.mountainBtn, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.RYZA_URBAN_AREA)
	end, SFX_PANEL)
end

return slot0_0
