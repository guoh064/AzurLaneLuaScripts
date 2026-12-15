local slot0_0
slot0_0 = class("Dorm3dRoomMediator", import("view.dorm3d.Core.Dorm3dBaseMediator"))
slot0_0.TRIGGER_FAVOR = "Dorm3dRoomMediator.TRIGGER_FAVOR"
slot0_0.FAVOR_LEVEL_UP = "Dorm3dRoomMediator.FAVOR_LEVEL_UP"
slot0_0.TALKING_EVENT_FINISH = "Dorm3dRoomMediator.TALKING_EVENT_FINISH"
slot0_0.DO_TALK = "Dorm3dRoomMediator.DO_TALK"
slot0_0.COLLECTION_ITEM = "Dorm3dRoomMediator.COLLECTION_ITEM"
slot0_0.OPEN_FURNITURE_SELECT = "Dorm3dRoomMediator.OPEN_FURNITURE_SELECT"
slot0_0.OPEN_LEVEL_LAYER = "Dorm3dRoomMediator.OPEN_LEVEL_LAYER"
slot0_0.OPEN_GIFT_LAYER = "Dorm3dRoomMediator.OPEN_GIFT_LAYER"
slot0_0.OPEN_CAMERA_LAYER = "Dorm3dRoomMediator.OPEN_CAMERA_LAYER"
slot0_0.OPEN_DROP_LAYER = "Dorm3dRoomMediator.OPEN_DROP_LAYER"
slot0_0.OPEN_COLLECTION_LAYER = "Dorm3dRoomMediator.OPEN_COLLECTION_LAYER"
slot0_0.OPEN_INVITE_WINDOW = "Dorm3dRoomMediator.OPEN_INVITE_WINDOW"
slot0_0.OPEN_ACCOMPANY_WINDOW = "Dorm3dRoomMediator.OPEN_ACCOMPANY_WINDOW"
slot0_0.OPEN_MINIGAME_WINDOW = "Dorm3dRoomMediator.OPEN_MINIGAME_WINDOW"
slot0_0.OPEN_SKIN_SELECT_LAYER = "Dorm3dRoomMediator.OPEN_SKIN_SELECT_LAYER"
slot0_0.OPEN_SETTING_LAYER = "Dorm3dRoomMediator.OPEN_SETTING_LAYER"
slot0_0.ON_LEVEL_UP_FINISH = "Dorm3dRoomMediator.ON_LEVEL_UP_FINISH"
slot0_0.ON_CLICK_FURNITURE_SLOT = "Dorm3dRoomMediator.ON_CLICK_FURNITURE_SLOT"
slot0_0.OTHER_DO_TALK = "Dorm3dRoomMediator.OTHER_DO_TALK"
slot0_0.OTHER_POP_UNLOCK = "Dorm3dRoomMediator.OTHER_POP_UNLOCK"
slot0_0.CHAMGE_TIME_RELOAD_SCENE = "Dorm3dRoomMediator.CHAMGE_TIME_RELOAD_SCENE"
slot0_0.GUIDE_CLICK_LADY = "Dorm3dRoomMediator.GUIDE_CLICK_LADY"
slot0_0.GUIDE_CHECK_GUIDE = "Dorm3dRoomMediator.GUIDE_CHECK_GUIDE"
slot0_0.GUIDE_CHECK_LEVEL_UP = "Dorm3dRoomMediator.GUIDE_CHECK_LEVEL_UP"
slot0_0.Camera_Pinch_Value_Change = "Dorm3dRoomMediator.Camera_Pinch_Value_Change"
slot0_0.ENTER_VOLLEYBALL = "Dorm3dRoomMediator.ENTER_VOLLEYBALL"
slot0_0.ENTER_DANCE = "Dorm3dRoomMediator.ENTER_DANCE"
slot0_0.ENTER_CARWASH = "Dorm3dRoomMediator.ENTER_CARWASH"
slot0_0.ON_DROP_CLIENT = "Dorm3dRoomMediator.ON_DROP_CLIENT"
slot0_0.UPDATE_FAVOR_DISPLAY = "Dorm3dRoomMediator.UPDATE_FAVOR_DISPLAY"
slot0_0.ADD_EXTRA_SYSTEM_FURNITURE_SLIDE = "Dorm3dRoomMediator.ADD_EXTRA_SYSTEM_FURNITURE_SLIDE"
slot0_0.REMOVE_EXTRA_SYSTEM = "Dorm3dRoomMediator.REMOVE_EXTRA_SYSTEM"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.TRIGGER_FAVOR, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.APARTMENT_TRIGGER_FAVOR, {
			groupId = slot1,
			triggerId = slot2
		})
	end)
	slot0_1:bind(slot0_0.FAVOR_LEVEL_UP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.APARTMENT_LEVEL_UP, {
			groupId = slot1
		})
	end)
	slot0_1:bind(slot0_0.TALKING_EVENT_FINISH, function (slot0, slot1, slot2)
		slot0_1:sendNotification(slot1, slot2)
	end)
	slot0_1:bind(slot0_0.OPEN_FURNITURE_SELECT, function (slot0, slot1, slot2_2)
		slot0_1:addSubLayers(Context.New({
			mediator = Dorm3dFurnitureSelectMediator,
			viewComponent = Dorm3dFurnitureSelectLayer,
			data = slot1,
			onRemoved = function ()
				slot0_1.viewComponent:InitExtraSystem({
					SlideExtraSystem
				})
				slot0_1.viewComponent:TempHideUI(false, slot2_2)

				slot0_1.viewComponent.isInFurnitureSelect = false
			end
		}), nil, function ()
			slot0_1.viewComponent:TempHideUI(true)
		end)
	end)
	slot0_1:bind(slot0_0.ON_CLICK_FURNITURE_SLOT, function (slot0, slot1)
		slot0_1:sendNotification(slot0, slot1)
	end)
	slot0_1:bind(slot0_0.OPEN_LEVEL_LAYER, function (slot0, slot1, slot2_2)
		slot0_1:addSubLayers(Context.New({
			viewComponent = Dorm3dLevelLayer,
			mediator = Dorm3dLevelMediator,
			data = slot1,
			onRemoved = function ()
				slot0_1.viewComponent:SetAllBlackbloardValue("inLockLayer", false)
				slot0_1.viewComponent:TempHideUI(false, slot2_2)
			end
		}), nil, function ()
			slot0_1.viewComponent:SetAllBlackbloardValue("inLockLayer", true)
			slot0_1.viewComponent:TempHideUI(true)
		end)
	end)
	slot0_1:bind(slot0_0.OPEN_GIFT_LAYER, function (slot0, slot1, slot2_2)
		slot0_1:addSubLayers(Context.New({
			viewComponent = Dorm3dGiftLayer,
			mediator = Dorm3dGiftMediator,
			data = slot1,
			onRemoved = function ()
				slot0_1.viewComponent:SetAllBlackbloardValue("inLockLayer", false)
				slot0_1.viewComponent:TempHideUI(false, slot2_2)
			end
		}), nil, function ()
			slot0_1.viewComponent:SetAllBlackbloardValue("inLockLayer", true)
			slot0_1.viewComponent:TempHideUI(true)
		end)
	end)
	slot0_1:bind(slot0_0.OPEN_CAMERA_LAYER, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(Context.New({
			viewComponent = Dorm3dPhotoLayer,
			mediator = Dorm3dPhotoMediator,
			data = {
				groupId = slot2,
				view = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_DROP_LAYER, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			viewComponent = Dorm3dAwardInfoLayer,
			mediator = Dorm3dAwardInfoMediator,
			data = {
				items = slot1
			},
			onRemoved = slot2
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_COLLECTION_LAYER, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = Dorm3dCollectionLayer,
			mediator = Dorm3dCollectionMediator,
			data = {
				roomId = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_INVITE_WINDOW, function (slot0, slot1, slot2, slot3_2)
		slot0_1:addSubLayers(Context.New({
			viewComponent = Dorm3dInviteLayer,
			mediator = Dorm3dInviteMediator,
			data = {
				roomId = slot1,
				groupIds = slot2
			},
			onRemoved = function ()
				slot0_1.viewComponent:SetAllBlackbloardValue("inLockLayer", false)
				slot0_1.viewComponent:TempHideUI(false, slot3_2)
			end
		}), nil, function ()
			slot0_1.viewComponent:SetAllBlackbloardValue("inLockLayer", true)
			slot0_1.viewComponent:TempHideUI(true)
		end)
	end)
	slot0_1:bind(slot0_0.OPEN_SKIN_SELECT_LAYER, function (slot0, slot1, slot2, slot3, slot4_2, slot5)
		local slot6, slot10
		slot6 = slot0_1
		slot10 = {
			groupId = slot1,
			ladyEnv = slot2,
			onSwitchSkin = slot3
		}

		slot6:addSubLayers(Context.New({
			viewComponent = Dorm3dSkinSelectLayer,
			mediator = Dorm3dSkinSelectMediator,
			data = slot10,
			onRemoved = slot5 and slot4_2 or function ()
				slot0_1.viewComponent:SetAllBlackbloardValue("inLockLayer", false)
				slot0_1.viewComponent:TempHideUI(false, slot4_2)
			end
		}), nil, not slot5 and function ()
			slot0_1.viewComponent:SetAllBlackbloardValue("inLockLayer", true)
			slot0_1.viewComponent:TempHideUI(true)
		end)
	end)
	slot0_1:bind(slot0_0.OPEN_ACCOMPANY_WINDOW, function (slot0, slot1, slot2_2)
		slot0_1:addSubLayers(Context.New({
			viewComponent = Dorm3dAccompanyLayer,
			mediator = Dorm3dAccompanyMediator,
			data = slot1,
			onRemoved = function ()
				slot0_1.viewComponent:SetAllBlackbloardValue("inLockLayer", false)
				slot0_1.viewComponent:TempHideUI(false, slot2_2)
			end
		}), nil, function ()
			slot0_1.viewComponent:SetAllBlackbloardValue("inLockLayer", true)
			slot0_1.viewComponent:TempHideUI(true)
		end)
	end)
	slot0_1:bind(slot0_0.OPEN_MINIGAME_WINDOW, function (slot0, slot1_2, slot2)
		slot0_1:addSubLayers(Context.New({
			viewComponent = switch(slot1_2.minigameId, {
				[67] = function ()
					return EatFoodLayer
				end,
				[70] = function ()
					return NengDaiScheduleGameView
				end,
				[75] = function ()
					return RPSGameLayer
				end
			}, function ()
				assert(false, "without dorm minigame config in id:" .. slot1_2.minigameId)
			end),
			mediator = Dorm3dMiniGameMediator,
			data = slot1_2,
			onRemoved = slot2
		}))
	end)
	slot0_1:bind(slot0_0.ADD_EXTRA_SYSTEM_FURNITURE_SLIDE, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = FurnitureSlideExtraLayer,
			mediator = FurnitureSlideExtraMediator,
			data = slot1
		}))
	end)
	slot0_1:bind(slot0_0.REMOVE_EXTRA_SYSTEM, function (slot0, slot1)
		slot0_1:removeSubLayers(slot1)
	end)
	slot0_1:bind(slot0_0.DO_TALK, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.APARTMENT_DO_TALK, {
			talkId = slot1,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.COLLECTION_ITEM, function (slot0, slot1)
		slot0_1:sendNotification(GAME.APARTMENT_COLLECTION_ITEM, slot1)
	end)
	slot0_1:bind(slot0_0.Camera_Pinch_Value_Change, function (slot0, slot1)
		slot0_1:sendNotification(Dorm3dPhotoMediator.Camera_Pinch_Value_Change, {
			value = slot1
		})
	end)
	slot0_1:bind(Dorm3dPhotoMediator.CAMERA_LIFT_CHANGED, function (slot0, slot1)
		slot0_1:sendNotification(Dorm3dPhotoMediator.CAMERA_LIFT_CHANGED, {
			value = slot1
		})
	end)
	slot0_1:bind(Dorm3dPhotoMediator.CAMERA_STICK_MOVE, function (slot0, slot1)
		slot0_1:sendNotification(Dorm3dPhotoMediator.CAMERA_STICK_MOVE, slot1)
	end)
	slot0_1:bind(slot0_0.ENTER_VOLLEYBALL, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DORM3D_VOLLEYBALL, {
			groupId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ENTER_DANCE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DORM3D_DANCE, {
			groupId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ENTER_CARWASH, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DORM3D_CAR_WASH, {
			groupId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_DROP_CLIENT, function (slot0, slot1)
		pg.NewStyleMsgboxMgr.GetInstance():Show(pg.NewStyleMsgboxMgr.TYPE_DROP_CLIENT, slot1)
	end)
	slot0_1:bind(slot0_0.OPEN_SETTING_LAYER, function (slot0)
		slot0_1:addSubLayers(Context.New({
			viewComponent = Dorm3dSettingScene,
			mediator = NewSettingsMediator
		}))
	end)
	slot0_1.viewComponent:SetRoom(getProxy(ApartmentProxy):getRoom(slot0_1.contextData.roomId))

	if slot0_1.viewComponent.room:isPersonalRoom() then
		slot0_1.viewComponent:SetApartment(getProxy(ApartmentProxy):getApartment(slot0_1.contextData.groupIds[1]))
	end

	Dorm3dFurniture.RecordLastTimelimitShopFurniture()
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.APARTMENT_TRIGGER_FAVOR_DONE] = function (slot0, slot1)
			slot0.viewComponent:PopFavorTrigger(slot1:getBody())
		end,
		[GAME.APARTMENT_LEVEL_UP_DONE] = function (slot0_2, slot1)
			local slot2_2
			slot2_2 = slot1:getBody()

			seriesAsync({
				function (slot0)
					slot0_2.viewComponent:SetAllBlackbloardValue("inLockLayer", true)
					slot0_2.viewComponent:PopFavorLevelUp(slot2_2.apartment, slot2_2.award, slot0)
				end
			}, function ()
				slot0_2.viewComponent:SetAllBlackbloardValue("inLockLayer", false)
				slot0_2.viewComponent:CheckQueue()
				slot0_2:sendNotification(slot0_0.ON_LEVEL_UP_FINISH)
			end)
		end,
		[STORY_EVENT.TEST] = function (slot0, slot1)
			slot0.viewComponent:TalkingEventHandle(slot1:getBody())
		end,
		[ApartmentProxy.UPDATE_APARTMENT] = function (slot0, slot1)
			local slot2, slot3
			slot2 = slot1:getBody()
			slot3 = slot0.viewComponent.apartment

			if slot3 and slot3:GetConfigID() == slot2:GetConfigID() then
				slot0.viewComponent:SetApartment(slot2)
			end
		end,
		[slot0_0.OTHER_DO_TALK] = function (slot0_2, slot1)
			local slot3, slot2_2
			slot2_2 = slot1:getBody()
			slot0_2.viewComponent.inReplayTalk = true
			slot3 = slot0_2.viewComponent

			slot3:DoTalk(slot2_2.talkId, function ()
				slot0_2.viewComponent.inReplayTalk = false

				existCall(slot2_2.callback)
			end)
		end,
		[slot0_0.OTHER_POP_UNLOCK] = function (slot0, slot1)
			slot0.viewComponent:AddUnlockDisplay(slot1:getBody())
		end,
		[GAME.APARTMENT_DO_TALK_DONE] = function (slot0, slot1)
			slot0.viewComponent:UpdateBtnState()
		end,
		[GAME.APARTMENT_COLLECTION_ITEM_DONE] = function (slot0, slot1)
			slot2 = slot1:getBody()

			slot0:addSubLayers(Context.New({
				viewComponent = Dorm3dCollectAwardLayer,
				mediator = Dorm3dCollectAwardMediator,
				data = {
					itemId = slot2.itemId,
					isNew = slot2.isNew
				}
			}))
			slot0.viewComponent:UpdateBtnState()
		end,
		[slot0_0.CHAMGE_TIME_RELOAD_SCENE] = function (slot0_2, slot1)
			slot0_2.contextData.timeIndex = slot1:getBody().timeIndex

			slot0_2.viewComponent:SwitchDayNight(slot0_2.contextData.timeIndex)
			onNextTick(function ()
				slot0_2.viewComponent:RefreshSlots()
			end)
			slot0_2.viewComponent:emit(CollectionSystem.UPDATE_CONTACT_STATE, slot0_2.contextData.timeIndex)
		end,
		[GAME.APARTMENT_GIVE_GIFT_DONE] = function (slot0, slot1)
			local slot2, slot3
			slot2 = slot1:getBody()

			slot0.viewComponent:PlayHeartFX(slot2.groupId)
			slot0.viewComponent:UpdateBtnState()

			slot3 = getProxy(Dorm3dChatProxy)

			slot3:TriggerEvent({
				{
					value = 1,
					event_type = slot0.contextData.timeIndex == 1 and 113 or 118,
					ship_id = slot2.groupId
				}
			})
		end,
		[slot0_0.GUIDE_CLICK_LADY] = function (slot0, slot1)
			warning("this.GUIDE_CLICK_LADY")
			slot0.viewComponent:EnterWatchMode()
		end,
		[slot0_0.GUIDE_CHECK_GUIDE] = function (slot0, slot1)
			slot0.viewComponent:CheckGuide()
		end,
		[slot0_0.GUIDE_CHECK_LEVEL_UP] = function (slot0, slot1)
			slot0.viewComponent:CheckLevelUp()
		end,
		[ApartmentProxy.UPDATE_ROOM] = function (slot0, slot1)
			local slot2
			slot2 = slot1:getBody()

			if slot2:GetConfigID() == slot0.viewComponent.room:GetConfigID() then
				slot0.viewComponent:SetRoom(slot2)
			end
		end,
		[Dorm3dInviteMediator.ON_DORM] = function (slot0, slot1)
			slot0:sendNotification(GAME.CHANGE_SCENE, SCENE.DORM3D_ROOM, slot1:getBody())
		end,
		[Dorm3dMiniGameMediator.OPERATION] = function (slot0, slot1)
			slot0.viewComponent:HandleGameNotification(Dorm3dMiniGameMediator.OPERATION, slot1:getBody())
		end,
		[ApartmentProxy.ZERO_HOUR_REFRESH] = function (slot0, slot1)
			slot2 = slot1:getBody()

			slot0.viewComponent:UpdateFavorDisplay()
		end,
		[slot0_0.UPDATE_FAVOR_DISPLAY] = function (slot0, slot1)
			slot0.viewComponent:UpdateFavorDisplay()
		end,
		[ApartmentProxy.UPDATE_ROOM_INVITE_LIST] = function (slot0, slot1)
			local slot2
			slot2 = slot1:getBody()

			for slot6, slot7 in ipairs(slot2.addIds) do
				table.insert(slot0.contextData.groupIds, slot7)
			end

			slot0.viewComponent:LoadCharacterAdditionally(slot2.addIds, slot2.callback)
		end
	}
end

slot0_0.remove = function(slot0)
end

return slot0_0
