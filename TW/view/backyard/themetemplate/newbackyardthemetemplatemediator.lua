local slot0_0
slot0_0 = class("NewBackYardThemeTemplateMediator", import("...base.ContextMediator"))
slot0_0.FETCH_ALL_THEME = "NewBackYardThemeTemplateMediator:FETCH_ALL_THEME"
slot0_0.ON_CHARGE = "NewBackYardThemeTemplateMediator:ON_CHARGE"
slot0_0.ON_SHOPPING = "NewBackYardShopMediator:ON_SHOPPING"
slot0_0.ON_LIKE_THEME = "NewBackYardThemeTemplateMediator:ON_LIKE_THEME"
slot0_0.ON_COLECT_THEME = "NewBackYardThemeTemplateMediator:ON_COLECT_THEME"
slot0_0.ON_APPLY_TEMPLATE = "NewBackYardThemeTemplateMediator:ON_APPLY_TEMPLATE"
slot0_0.ON_UPLOAD_TEMPLATE = "NewBackYardThemeTemplateMediator:ON_UPLOAD_TEMPLATE"
slot0_0.ON_CANCEL_UPLOAD_TEMPLATE = "NewBackYardThemeTemplateMediator:ON_CANCEL_UPLOAD_TEMPLATE"
slot0_0.ON_DELETE_TEMPLATE = "NewBackYardThemeTemplateMediator:ON_DELETE_TEMPLATE"
slot0_0.GET_TEMPLATE_PLAYERINFO = "NewBackYardThemeTemplateMediator:GET_TEMPLATE_PLAYERINFO"
slot0_0.ON_DISPLAY_PLAYER_INFO = "NewBackYardThemeTemplateMediator:ON_DISPLAY_PLAYER_INFO"
slot0_0.ON_SEARCH = "NewBackYardThemeTemplateMediator:ON_SEARCH"
slot0_0.ON_REFRESH = "NewBackYardThemeTemplateMediator:ON_REFRESH"
slot0_0.ON_GET_THEMPLATE_DATA = "NewBackYardThemeTemplateMediator:ON_GET_THEMPLATE_DATA"
slot0_0.ON_GET_SPCAIL_TYPE_TEMPLATE = "NewBackYardThemeTemplateMediator:ON_GET_SPCAIL_TYPE_TEMPLATE"
slot0_0.GO_DECORATION = "NewBackYardThemeTemplateMediator:GO_DECORATION"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GO_DECORATION, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COURTYARD, {
			openDecoration = true
		})
	end)
	slot0_1:bind(slot0_0.ON_GET_SPCAIL_TYPE_TEMPLATE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.BACKYARD_GET_SPECIFIED_TYPE_TEMPLATE, {
			type = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_GET_THEMPLATE_DATA, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.BACKYARD_GET_THEME_TEMPLATE_DATA, {
			templateId = slot1,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_REFRESH, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:sendNotification(GAME.BACKYARD_REFRESH_SHOP_TEMPLATE, {
			timeType = slot3,
			type = slot1,
			page = slot2,
			force = slot4
		})
	end)
	slot0_1:bind(slot0_0.ON_SEARCH, function (slot0, slot1, slot2)
		if slot1 == BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM or slot1 == BackYardConst.THEME_TEMPLATE_TYPE_COLLECTION then
			slot0_1.viewComponent:SearchKeyChange(slot2)
		elseif slot1 == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
			slot0_1:sendNotification(GAME.BACKYARD_SEARCH_THEME_TEMPLATE, {
				str = slot2
			})
		end
	end)
	slot0_1:bind(slot0_0.ON_SHOPPING, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.BUY_FURNITURE, {
			furnitureIds = slot1,
			type = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_DISPLAY_PLAYER_INFO, function (slot0, slot1, slot2, slot3)
		slot0_1.contextData.pos = slot2
		slot0_1.contextData.themeName = slot3

		slot0_1:sendNotification(GAME.FRIEND_SEARCH, {
			type = SearchFriendCommand.SEARCH_TYPE_RESUME,
			keyword = slot1
		})
	end)
	slot0_1:bind(slot0_0.GET_TEMPLATE_PLAYERINFO, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.BACKYARD_GET_THEME_TEMPLATE_PLAYE_INFO, {
			type = slot1,
			templateId = slot2.id,
			userId = slot2:GetUserId()
		})
	end)
	slot0_1:bind(slot0_0.ON_UPLOAD_TEMPLATE, function (slot0, slot1)
		local slot2
		slot2 = getProxy(PlayerProxy):getData()

		if not slot2:CanUploadBackYardThemeTemplate() then
			slot0_1.contextData.msgBox:ExecuteAction("SetUp", {
				hideNo = true,
				content = i18n("backyard_theme_ban_upload_tip", slot2:GetBanUploadBackYardThemeTemplateTime())
			})

			return
		end

		if BackYardConst.MAX_UPLOAD_THEME_CNT <= getProxy(DormProxy):GetUploadThemeTemplateCnt() then
			slot0_1.contextData.msgBox:ExecuteAction("SetUp", {
				hideNo = true,
				content = i18n("backyard_theme_upload_over_maxcnt")
			})

			return
		end

		slot0_1:sendNotification(GAME.BACKYARD_UPLOAD_THEME_TEMPLATE, {
			templateId = slot1.id
		})
	end)
	slot0_1:bind(slot0_0.ON_CANCEL_UPLOAD_TEMPLATE, function (slot0, slot1_2)
		slot0_1.contextData.msgBox:ExecuteAction("SetUp", {
			content = i18n("backyard_theme_cancel_template_upload_tip"),
			onYes = function ()
				slot0_1:sendNotification(GAME.BACKYARD_UNLOAD_THEME_TEMPLATE, {
					templateId = slot1_2.id
				})
			end
		})
	end)
	slot0_1:bind(slot0_0.ON_DELETE_TEMPLATE, function (slot0, slot1_2)
		slot0_1.contextData.msgBox:ExecuteAction("SetUp", {
			content = i18n("backyard_theme_delete_themplate_tip"),
			onYes = function ()
				slot0_1:sendNotification(GAME.BACKYARD_DELETE_THEME_TEMPLATE, {
					templateId = slot1_2.id
				})
			end
		})
	end)
	slot0_1:bind(slot0_0.ON_APPLY_TEMPLATE, function (slot0, slot1_2, slot2)
		local slot4
		slot4 = function()
			slot0_1:sendNotification(GAME.BACKYARD_APPLY_THEME_TEMPLATE, {
				template = slot1_2
			})
		end

		if not slot1_2:OwnThemeTemplateFurniture() then
			slot0_1.contextData.msgBox:ExecuteAction("SetUp", {
				type = BackYardThemeTemplateMsgBox.TYPE_IMAGE,
				content = i18n("backyard_theme_apply_tip1"),
				srpiteName = slot1_2:GetTextureIconName(),
				md5 = slot1_2:GetIconMd5(),
				confirmTxt = i18n("backyard_theme_word_buy"),
				cancelTxt = i18n("backyard_theme_word_apply"),
				onYes = slot2,
				onCancel = slot4
			})

			return
		end

		slot4()
	end)
	slot0_1:bind(slot0_0.ON_LIKE_THEME, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.BACKYARD_LIKE_THEME_TEMPLATE, {
			templateId = slot1.id,
			uploadTime = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_COLECT_THEME, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.BACKYARD_COLLECT_THEME_TEMPLATE, {
			templateId = slot1.id,
			isCancel = slot2,
			uploadTime = slot3
		})
	end)
	slot0_1:bind(slot0_0.ON_CHARGE, function (slot0, slot1)
		if slot1 == PlayerConst.ResDiamond then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CHARGE, {
				wrap = ChargeScene.TYPE_DIAMOND
			})
		elseif slot1 == PlayerConst.ResDormMoney then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.EVENT)
		end
	end)
	slot0_1:bind(slot0_0.FETCH_ALL_THEME, function (slot0, slot1_2)
		slot0_1:sendNotification(GAME.GET_ALL_BACKYARD_THEME_TEMPLATE, {
			callback = function (slot0, slot1, slot2)
				slot0_1.viewComponent:SetShopThemeTemplate(slot0)
				slot0_1.viewComponent:SetCustomThemeTemplate(slot1)
				slot0_1.viewComponent:SetCollectionThemeTemplate(slot2)
				slot1_2()
			end
		})
	end)
	slot0_1.viewComponent:SetDorm(getProxy(DormProxy):getData())
	slot0_1.viewComponent:SetPlayer(getProxy(PlayerProxy):getData())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		GAME.FRIEND_SEARCH_DONE,
		GAME.BACKYARD_REFRESH_SHOP_TEMPLATE_DONE,
		GAME.BACKYARD_GET_SPECIFIED_TYPE_TEMPLATE_DONE,
		GAME.BUY_FURNITURE_DONE,
		GAME.BACKYARD_APPLY_THEME_TEMPLATE_DONE,
		GAME.BACKYARD_SEARCH_THEME_TEMPLATE_DONE,
		GAME.BACKYARD_SEARCH_THEME_TEMPLATE_ERRO,
		GAME.BACKYARD_UNLOAD_THEME_TEMPLATE_DONE,
		GAME.BACKYARD_DELETE_THEME_TEMPLATE_DONE,
		GAME.BACKYARD_UPLOAD_THEME_TEMPLATE_DONE,
		DormProxy.THEME_TEMPLATE_UPDATED,
		DormProxy.DORM_UPDATEED,
		DormProxy.THEME_TEMPLATE_DELTETED,
		DormProxy.COLLECTION_THEME_TEMPLATE_ADDED,
		DormProxy.COLLECTION_THEME_TEMPLATE_DELETED,
		DormProxy.SHOP_THEME_TEMPLATE_DELETED,
		GAME.BACKYARD_REFRESH_SHOP_TEMPLATE_ERRO
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot6, slot7
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
	slot4 = slot1:getType()

	if slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:PlayerUpdated(slot3)
	elseif slot2 == DormProxy.THEME_TEMPLATE_UPDATED then
		slot5 = getProxy(DormProxy)
		slot6 = slot3.type
		slot7 = slot3.template

		if slot6 == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
			slot0.viewComponent:ShopThemeTemplateUpdate(slot7)
		elseif slot6 == BackYardConst.THEME_TEMPLATE_TYPE_COLLECTION then
			slot0.viewComponent:CollectionThemeTemplateUpdate(slot7)
		elseif slot6 == BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM then
			slot0.viewComponent:CustomThemeTemplateUpdate(slot7)
		end
	elseif slot2 == GAME.FRIEND_SEARCH_DONE then
		if slot3.list[1] then
			slot0:addSubLayers(Context.New({
				viewComponent = FriendInfoLayer,
				mediator = FriendInfoMediator,
				data = {
					backyardView = true,
					friend = slot3.list[1],
					pos = slot0.contextData.pos,
					msg = slot0.contextData.themeName,
					groupName = slot0.viewComponent:getGroupName()
				}
			}))

			slot0.contextData.pos = nil
			slot0.contextData.themeName = nil
		end
	elseif slot2 == GAME.BACKYARD_REFRESH_SHOP_TEMPLATE_DONE then
		if slot3.existNew then
			BackYardThemeTempalteUtil.ClearAllCacheAsyn()
		end

		slot0.viewComponent:OnShopTemplatesUpdated(getProxy(DormProxy):GetShopThemeTemplates())
	elseif slot2 == DormProxy.DORM_UPDATEED then
		slot0.viewComponent:UpdateDorm(getProxy(DormProxy):getData())
	elseif slot2 == GAME.BUY_FURNITURE_DONE then
		slot0.viewComponent:FurnituresUpdated(slot4)
	elseif slot2 == GAME.BACKYARD_APPLY_THEME_TEMPLATE_DONE then
		slot0:sendNotification(GAME.GO_SCENE, SCENE.COURTYARD)
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_theme_apply_success"))
	elseif slot2 == GAME.BACKYARD_SEARCH_THEME_TEMPLATE_DONE then
		slot0.viewComponent:ShopSearchKeyChange(slot3.template)
	elseif slot2 == GAME.BACKYARD_SEARCH_THEME_TEMPLATE_ERRO then
		slot0.viewComponent:ClearShopSearchKey()
	elseif slot2 == GAME.BACKYARD_UNLOAD_THEME_TEMPLATE_DONE then
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_theme_unload_success"))
	elseif slot2 == DormProxy.THEME_TEMPLATE_DELTETED then
		slot0.viewComponent:DeleteCustomThemeTemplate(slot3.templateId)
	elseif slot2 == GAME.BACKYARD_DELETE_THEME_TEMPLATE_DONE then
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_theme_delete_success"))
	elseif slot2 == GAME.BACKYARD_UPLOAD_THEME_TEMPLATE_DONE then
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_theme_upload_success"))
	elseif slot2 == DormProxy.COLLECTION_THEME_TEMPLATE_ADDED then
		slot0.viewComponent:AddCollectionThemeTemplate(slot3.template)
	elseif slot2 == DormProxy.COLLECTION_THEME_TEMPLATE_DELETED then
		slot0.viewComponent:DeleteCollectionThemeTemplate(slot3.id)
	elseif slot2 == DormProxy.SHOP_THEME_TEMPLATE_DELETED then
		slot0.viewComponent:DeleteShopThemeTemplate(slot3.id)
	elseif slot2 == GAME.BACKYARD_REFRESH_SHOP_TEMPLATE_ERRO then
		slot0.viewComponent:OnShopTemplatesErro()
	end
end

return slot0_0
