slot0 = class("SnapshotSceneMediator", import("..base.ContextMediator"))

slot0.register = function(slot0_1)
	slot0_1:bind(SnapshotScene.SELECT_CHAR_PANEL, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = SnapshotSelectCharMediator,
			viewComponent = SnapshotSelectCharLayer
		}))
	end)
	slot0_1:bind(SnapshotScene.SHARE_PANEL, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = SnapshotShareMediator,
			viewComponent = SnapshotShareLayer,
			data = {
				photoTex = slot1,
				photoData = slot2
			}
		}))
	end)
end

slot0.listNotificationInterests = function(slot0)
	return {
		SnapshotSelectCharMediator.SELECT_CHAR,
		PERMISSION_GRANTED,
		PERMISSION_REJECT,
		PERMISSION_NEVER_REMIND
	}
end

slot0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == SnapshotSelectCharMediator.SELECT_CHAR then
		if pg.ship_skin_template[slot3] then
			slot0.viewComponent.contextData.propose = getProxy(BayProxy):getGroupPropose(pg.ship_skin_template[slot3].ship_group)
		end

		slot0.viewComponent:setSkin(slot3)
	elseif PERMISSION_GRANTED == slot2 then
		if slot3 == ANDROID_RECORD_AUDIO_PERMISSION then
			slot0.viewComponent:changeToTakeVideo()
		end
	elseif PERMISSION_REJECT == slot2 then
		if slot3 == ANDROID_RECORD_AUDIO_PERMISSION then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				content = i18n("apply_permission_record_audio_tip3"),
				onYes = function ()
					ApplyPermission({
						ANDROID_RECORD_AUDIO_PERMISSION
					})
				end
			})
		end
	elseif PERMISSION_NEVER_REMIND and slot3 == ANDROID_RECORD_AUDIO_PERMISSION then
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			content = i18n("apply_permission_record_audio_tip2"),
			onYes = function ()
				OpenDetailSetting()
			end
		})
	end
end

return slot0
