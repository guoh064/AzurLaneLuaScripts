slot0 = class("WuQiFittingDisplayPage", import("view.base.BaseActivityPage"))
slot0.blueprintGroupId = 39904

slot0.OnInit = function(slot0)
	slot0.btnClick = slot0._tf:Find("bg/click_area")
	slot0.rtAnim = slot0._tf:Find("bg/CircleBlue02")
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	slot1 = slot0_1.rtAnim
	slot1 = slot1:GetComponent(typeof(DftAniEvent))

	slot1:SetEndEvent(function (slot0)
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SHIPBLUEPRINT, {
			shipGroupId = slot0_1.blueprintGroupId
		})
	end)
	onButton(slot0_1, slot0_1.btnClick, function ()
		local slot0, slot1
		slot0, slot1 = pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getData().level, "TechnologyMediator")

		if not slot0 then
			pg.TipsMgr.GetInstance():ShowTips(slot1)

			return
		end

		setActive(slot0_1.rtAnim, true)
	end, SFX_PANEL)
end

return slot0
