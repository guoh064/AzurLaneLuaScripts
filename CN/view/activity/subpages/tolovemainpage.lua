local slot0_0
slot0_0 = class("ToLoveMainPage", import(".TemplatePage.PreviewTemplatePage"))
slot0_0.CHARIMG_NUM = 6

slot0_0.OnInit = function(slot0)
	slot0.super.OnInit(slot0)

	slot0.charImg = slot0.bg:Find("character/Image")
	slot0.skinShop = slot0.bg:Find("btn_list/skinshop")
	slot0.build = slot0.bg:Find("btn_list/build")
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1, slot3, slot4, slot6
	slot0_1.buildLinkId = slot0_1.activity:getConfig("config_client").build_linkId
	slot0_1.skinLinkId = slot0_1.activity:getConfig("config_client").skin_linkId

	slot0_1:initBtn()

	slot0_1.btnFuncList.activity = function(slot0)
		onButton(slot0_1, slot0, function ()
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TOLOVE_COLLAB_BACKHILL)
		end)
	end

	eachChild(slot0_1.btnList, function (slot0)
		slot0_1.btnFuncList[slot0.name](slot0)
	end)

	slot1 = getProxy(ActivityProxy):getActivityById(slot0_1.buildLinkId)

	if not slot1 or slot1:isEnd() then
		setActive(slot0_1.build:Find("time"), false)
	else
		setActive(slot0_1.build:Find("time"), slot1.stopTime - pg.TimeMgr.GetInstance():GetServerTime() < 86400)
		setText(slot0_1.build:Find("time/Text"), i18n("tolovemainpage_build_countdown"))
	end

	slot3, slot4 = pg.TimeMgr.GetInstance():inTime(ShopConst.GetShopConfig(slot0_1.skinLinkId).time)

	if slot3 then
		slot6 = pg.TimeMgr.GetInstance():Table2ServerTime(slot4) - pg.TimeMgr.GetInstance():GetServerTime()

		setActive(slot0_1.skinShop:Find("time"), slot6 < 86400)
		setText(slot0_1.skinShop:Find("time/Text"), i18n("tolovemainpage_skin_countdown", math.floor(slot6 / 3600)))
	else
		setActive(slot0_1.skinShop, false)
	end

	GetImageSpriteFromAtlasAsync("ui/activityuipage/tolovemainpage_atlas", "character_" .. math.random(1, slot0_0.CHARIMG_NUM), slot0_1.charImg)
end

return slot0_0
