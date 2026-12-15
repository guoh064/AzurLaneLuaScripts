local slot0_0
slot0_0 = class("NieRAutomataCoreActivityUI", import("view.activity.CorePage.CoreAdaptActivityMainScene"))

slot0_0.getUIName = function(slot0)
	return "NieRAutomataCoreActivityUI"
end

slot0_0.optionsPath = {
	"adapt/TopPage/top/btn_home"
}

slot0_0.CustomInit = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1._tf
	slot0_1.resTime = slot1:Find("adapt/TopPage/top/time/Text")

	setActive(slot0_1.upper, true)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/shopbtn"), function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP)
	end, SFX_PANEL)
end

slot0_0.GetButtonNameText = function(slot0, slot1)
	return i18n(slot1:getConfig("title_res_tag"))
end

slot0_0.OnClickBtn = function(slot0, slot1, slot2)
	slot0:refreshTime(getProxy(ActivityProxy):getActivityById(slot2))
end

slot0_0.refreshTime = function(slot0, slot1)
	slot2 = slot1.stopTime - pg.TimeMgr.GetInstance():GetServerTime()

	setText(slot0.resTime, i18n("nier_core_countdown", math.floor(slot2 / 86400), math.floor(slot2 % 86400 / 3600)))
end

slot0_0.UpdateAdapt = function(slot0)
	slot0_0.super.UpdateAdapt(slot0)
end

return slot0_0
