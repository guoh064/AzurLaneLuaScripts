local slot0_0
slot0_0 = class("NewYearShrinePage2024", import(".NewYearShrinePage"))
slot0_0.GO_MINI_GAME_ID = 62
slot0_0.GO_BACKHILL_SCENE = SCENE.NEWYEAR_BACKHILL_2024

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	onButton(slot0, slot0.goBtn, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot0_0.GO_MINI_GAME_ID, {
			callback = function ()
				local slot0
				slot0 = Context.New()

				SCENE.SetSceneInfo(slot0, slot0_0.GO_BACKHILL_SCENE)
				getProxy(ContextProxy):PushContext2Prev(slot0)
			end
		})
	end, SFX_PANEL)
end

return slot0_0
