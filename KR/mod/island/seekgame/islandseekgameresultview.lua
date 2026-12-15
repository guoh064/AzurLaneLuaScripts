local slot0_0
slot0_0 = class("IslandSeekGameResultView", import("Mod.Island.Core.View.IslandASynLoadSubView"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0.uiName = slot2

	slot0_0.super.Ctor(slot0, slot1)
end

slot0_0.GetUIName = function(slot0)
	return slot0.uiName
end

slot0_0.FirstFlush = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1._tf
	slot0_1.animation = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1._tf
	slot1 = slot1:GetComponent(typeof(DftAniEvent))
	slot3 = slot0_1._tf

	setText(slot3:Find("Text"), i18n("island_seek_game_tip"))
	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.clickableTime and pg.TimeMgr.GetInstance():GetServerTime() < slot0_1.clickableTime then
			return
		end

		if slot0_1.playAnimation then
			return
		end

		slot0_1.playAnimation = true

		slot0_1:GetView():RestartGame()
		slot0_1.animation:Play("anim_IslandSeekGameUI_out")
	end, SFX_PANEL)
	slot1:SetEndEvent(function (slot0)
		slot0_1:Hide()

		slot0_1.playAnimation = false
	end)

	slot0_1.aniDft = slot1
end

slot0_0.Flush = function(slot0)
	slot0.animation:Play("anim_IslandSeekGameUI_in")

	slot0.clickableTime = pg.island_set.seek_game_reset_cd.key_value_int + pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.OnDestroy = function(slot0)
	if slot0.aniDft then
		slot0.aniDft:SetEndEvent(nil)
	end
end

return slot0_0
