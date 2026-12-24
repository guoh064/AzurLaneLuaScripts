local slot0_0
slot0_0 = class("ContextMediator", pm.Mediator)

slot0_0.Ctor = function(slot0, slot1)
	slot0:initNotificationHandleDic()
	slot0_0.super.Ctor(slot0, nil, slot1)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleElse = nil
	slot0.handleDic = nil
end

slot0_0.listNotificationInterests = function(slot0)
	if slot0.handleDic then
		return underscore.keys(slot0.handleDic)
	else
		return slot0_0.super.listNotificationInterests(slot0)
	end
end

slot0_0.handleNotification = function(slot0, slot1)
	if slot0.handleDic then
		switch(slot1:getName(), slot0.handleDic, slot0.handleElse, slot0, slot1)
	else
		slot0_0.super.handleNotification(slot0, slot1)
	end
end

slot0_0.onRegister = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1
	slot0_1.event = {}

	slot0_1:bind(BaseUI.ON_BACK_PRESSED, function (slot0, slot1)
		slot0_1:onBackPressed(slot1)
	end)
	slot0_1:bind(BaseUI.AVALIBLE, function (slot0, slot1)
		slot0_1:onUIAvalible()
	end)
	slot0_1:bind(BaseUI.ON_BACK, function (slot0, slot1_2, slot2)
		if slot2 and slot2 > 0 then
			pg.UIMgr.GetInstance():LoadingOn(false)
			LeanTween.delayedCall(slot2, System.Action(function ()
				pg.UIMgr.GetInstance():LoadingOff()
				slot0_1:sendNotification(GAME.GO_BACK, nil, slot1_2)
			end))
		else
			slot0_1:sendNotification(GAME.GO_BACK, nil, slot1_2)
		end
	end)
	slot0_1:bind(BaseUI.ON_RETURN, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_BACK, slot1)
	end)
	slot0_1:bind(BaseUI.ON_HOME, function (slot0)
		local slot2, slot3
		slot2 = getProxy(ContextProxy):getCurrentContext()

		if slot2.mediator == NewMainMediator then
			for slot6 = #slot2.children, 1, -1 do
				slot0_1:sendNotification(GAME.REMOVE_LAYERS, {
					context = slot2.children[slot6]
				})
			end

			return
		end

		slot3 = slot2:retriveLastChild()

		if slot3 and slot3 ~= slot2 then
			slot0_1:sendNotification(GAME.REMOVE_LAYERS, {
				onHome = true,
				context = slot3
			})
		end

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.MAINUI)
	end)
	slot0_1:bind(BaseUI.ON_CLOSE, function (slot0)
		local slot3
		slot3 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(slot0_1.class)

		if slot3 then
			slot0_1:sendNotification(GAME.REMOVE_LAYERS, {
				context = slot3
			})
		end
	end)
	slot0_1:bind(BaseUI.ON_AWARD, function (slot0, slot1_2)
		local slot2
		slot2 = {}

		if _.all(slot1_2.items, function (slot0)
			return slot0.type == DROP_TYPE_ICON_FRAME or slot0.type == DROP_TYPE_CHAT_FRAME or slot0.type == DROP_TYPE_LIVINGAREA_COVER
		end) then
			table.insert(slot2, function (slot0)
				onNextTick(slot0)
			end)
		else
			table.insert(slot2, function (slot0)
				slot0_1:addSubLayers(Context.New({
					mediator = AwardInfoMediator,
					viewComponent = AwardInfoLayer,
					data = setmetatable({
						removeFunc = slot0,
						auto = slot1_2.auto
					}, {
						__index = slot1_2
					})
				}))
			end)
		end

		seriesAsync(slot2, slot1_2.removeFunc)
	end)

	slot1_1 = function(slot0, slot1)
		local slot2_2, slot3_2, slot4_2, slot5_2
		slot2_2 = getProxy(BayProxy)
		slot3_2 = slot2_2:getNewShip(true)
		slot4_2 = {}

		for slot8, slot9 in pairs(slot3_2) do
			if slot9:isMetaShip() then
				local slot11_2
				slot11_2 = slot4_2

				table.insert(slot11_2, slot9.configId)
			end
		end

		slot5_2 = #slot3_2

		underscore.each(slot0, function (slot0)
			local slot1, slot2, slot3, slot4
			if slot0.type == DROP_TYPE_OPERATION then
				table.insert(slot3_2, slot2_2:getShipById(slot0.count))
			elseif slot0.type == DROP_TYPE_VITEM and slot0:getConfig("virtual_type") == 17 then
				table.insert(slot3_2, slot2_2:getShipById(getProxy(ActivityProxy):getActivityById(slot0:getConfig("link_id")).data2))
			elseif slot0.type == DROP_TYPE_SHIP then
				slot1 = slot0.configId
				slot1 = slot1 or slot0.id

				if Ship.isMetaShipByConfigID(slot1) then
					slot2 = table.indexof(slot4_2, slot1)

					if slot2 then
						table.remove(slot4_2, slot2)

						slot5_2 = slot5_2 - 1
					else
						slot3 = Ship.New({
							configId = slot1
						})
						slot4 = getProxy(BayProxy):getMetaTransItemMap(slot3.configId)

						if slot4 then
							slot3:setReMetaSpecialItemVO(slot4)
						end

						table.insert(slot3_2, slot3)
					end
				else
					slot5_2 = slot5_2 - 1
				end
			end
		end)

		slot3_2 = underscore.rest(slot3_2, slot5_2 + 1)

		if (pg.gameset.award_ship_limit and pg.gameset.award_ship_limit.key_value or 20) >= #slot3_2 then
			for slot10, slot11_2 in ipairs(slot3_2) do
				table.insert(slot1, function (slot0)
					slot0_1:addSubLayers(Context.New({
						mediator = NewShipMediator,
						viewComponent = NewShipLayer,
						data = {
							ship = slot11_2
						},
						onRemoved = slot0
					}))
				end)
			end
		end
	end

	slot2_1 = function(slot0, slot1)
		for slot5, slot6_2 in ipairs(slot0) do
			if slot6_2.type == DROP_TYPE_SKIN and pg.ship_skin_template[slot6_2.id].skin_type ~= ShipSkin.SKIN_TYPE_REMAKE then
				table.insert(slot1, function (slot0)
					slot0_1:addSubLayers(Context.New({
						mediator = NewSkinMediator,
						viewComponent = NewSkinLayer,
						data = {
							skinId = slot6_2.id
						},
						onRemoved = slot0
					}))
				end)
			end

			if slot6_2.type == DROP_TYPE_SKIN_TIMELIMIT then
				if slot6_2.count > 0 and not getProxy(ShipSkinProxy):hasNonLimitSkin(slot6_2.id) then
					table.insert(slot1, function (slot0)
						slot0_1:addSubLayers(Context.New({
							mediator = NewSkinMediator,
							viewComponent = NewSkinLayer,
							data = {
								timeLimit = true,
								skinId = slot6_2.id
							},
							onRemoved = slot0
						}))
					end)
				else
					table.insert(slot1, function (slot0)
						pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))
						slot0()
					end)
				end
			end
		end
	end

	slot3_1 = function(slot0, slot1)
		local slot2
		slot2 = 0

		for slot6, slot7 in ipairs(slot0) do
			local slot8_2
			slot8_2 = slot7.type

			if slot8_2 == DROP_TYPE_COMMANDER_CAT then
				slot2 = slot2 + 1
			end
		end

		if slot2 == 0 then
			return
		end

		for slot7, slot8_2 in ipairs(getProxy(CommanderProxy):GetNewestCommander(slot2)) do
			table.insert(slot1, function (slot0)
				slot0_1:addSubLayers(Context.New({
					viewComponent = NewCommanderScene,
					mediator = NewCommanderMediator,
					data = {
						commander = slot8_2,
						onExit = slot0
					}
				}))
			end)
		end
	end

	slot4_1 = function(slot0, slot1)
		local slot2_2
		slot2_2 = {}

		for slot6, slot7 in ipairs(slot0) do
			if slot7.type == DROP_TYPE_CG and slot7.isNew and not table.contains(slot2_2, slot7.id) then
				table.insert(slot2_2, slot7.id)
			end
		end

		if #slot2_2 == 0 then
			return
		end

		table.insert(slot1, function (slot0)
			slot0_1:addSubLayers(Context.New({
				mediator = NewCgSkinMediator,
				viewComponent = NewCgSkinLayer,
				data = {
					cg_list = slot2_2
				},
				onRemoved = slot0
			}))
		end)
	end

	slot0_1:bind(BaseUI.ON_ACHIEVE, function (slot0, slot1_2, slot2)
		local slot3_2
		slot3_2 = {}

		if #slot1_2 > 0 then
			table.insert(slot3_2, function (slot0)
				slot0_1.viewComponent:emit(BaseUI.ON_AWARD, {
					items = slot1_2,
					removeFunc = slot0
				})
			end)
			table.insert(slot3_2, function (slot0)
				slot1_1(slot1_2, slot3_2)
				slot2_1(slot1_2, slot3_2)
				slot4_1(slot1_2, slot3_2)
				slot3_1(slot1_2, slot3_2)
				slot0()
			end)
		end

		seriesAsyncExtend(slot3_2, slot2)
	end)
	slot0_1:bind(BaseUI.ON_ACHIEVE_AUTO, function (slot0, slot1_2, slot2_2, slot3)
		local slot4_2
		slot4_2 = {}

		if #slot1_2 > 0 then
			table.insert(slot4_2, function (slot0)
				local slot5
				slot5 = slot2_2

				slot0_1.viewComponent:emit(BaseUI.ON_AWARD, {
					items = slot1_2,
					removeFunc = slot0,
					auto = slot5 or 2
				})
			end)
			table.insert(slot4_2, function (slot0)
				slot1_1(slot1_2, slot4_2)
				slot2_1(slot1_2, slot4_2)
				slot4_1(slot1_2, slot4_2)
				slot3_1(slot1_2, slot4_2)
				slot0()
			end)
		end

		seriesAsyncExtend(slot4_2, slot3)
	end)
	slot0_1:bind(BaseUI.ON_WORLD_ACHIEVE, function (slot0, slot1_2)
		local slot2_2, slot3_2
		slot2_2 = {}
		slot3_2 = slot1_2.items

		if #slot3_2 > 0 then
			table.insert(slot2_2, function (slot0)
				slot0_1.viewComponent:emit(BaseUI.ON_AWARD, setmetatable({
					removeFunc = slot0
				}, {
					__index = slot1_2
				}))
			end)
			table.insert(slot2_2, function (slot0)
				slot1_1(slot3_2, slot2_2)
				slot2_1(slot3_2, slot2_2)
				slot4_1(slot3_2, slot2_2)
				slot3_1(slot3_2, slot2_2)
				slot0()
			end)
		end

		seriesAsyncExtend(slot2_2, slot1_2.removeFunc)
	end)
	slot0_1:bind(BaseUI.ON_SHIP_EXP, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			mediator = ShipExpMediator,
			viewComponent = ShipExpLayer,
			data = slot1,
			onRemoved = slot2
		}))
	end)
	slot0_1:bind(BaseUI.ON_SPWEAPON, function (slot0, slot1)
		slot1.type = defaultValue(slot1.type, SpWeaponInfoLayer.TYPE_DEFAULT)

		slot0_1:addSubLayers(Context.New({
			mediator = SpWeaponInfoMediator,
			viewComponent = SpWeaponInfoLayer,
			data = slot1,
			onRemoved = slot1 and slot1.onRemoved or nil
		}))
	end)
	slot0_1:bind(BaseUI.ON_ADD_SUBLAYER, function (slot0, slot1)
		slot0_1:addSubLayers(slot1)
	end)
	slot0_1:bind(BaseUI.ON_GO_SCENE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, slot2)
	end)
	slot0_1:commonBind()
	slot0_1:register()
end

slot0_0.commonBind = function(slot0_1)
	slot0_0.CommonBindDic = slot0_0.CommonBindDic or {
		[BaseUI.ON_DROP] = function (slot0, slot1, slot2, slot3)
			local slot4
			if slot2.type == DROP_TYPE_EQUIP then
				slot0:addSubLayers(Context.New({
					mediator = EquipmentInfoMediator,
					viewComponent = EquipmentInfoLayer,
					data = {
						equipmentId = slot2:getConfig("id"),
						type = EquipmentInfoMediator.TYPE_DISPLAY,
						onRemoved = slot3
					}
				}))
			elseif slot2.type == DROP_TYPE_SPWEAPON then
				slot0:addSubLayers(Context.New({
					mediator = SpWeaponInfoMediator,
					viewComponent = SpWeaponInfoLayer,
					data = {
						spWeaponConfigId = slot2:getConfig("id"),
						type = SpWeaponInfoLayer.TYPE_DISPLAY,
						onRemoved = slot3
					}
				}))
			elseif slot2.type == DROP_TYPE_EQUIPMENT_SKIN then
				slot0:addSubLayers(Context.New({
					mediator = EquipmentSkinMediator,
					viewComponent = EquipmentSkinLayer,
					data = {
						skinId = slot2:getConfig("id"),
						mode = EquipmentSkinLayer.DISPLAY
					}
				}))
			elseif slot2.type == DROP_TYPE_EMOJI then
				slot0:addSubLayers(Context.New({
					mediator = ContextMediator,
					viewComponent = EmojiInfoLayer,
					data = {
						id = slot2.cfg.id
					}
				}))
			elseif slot2.type == DROP_TYPE_COMBAT_UI_STYLE and not slot2.notPlay then
				slot0:addSubLayers(Context.New({
					mediator = CombatSkinInfoMediator,
					viewComponent = CombatSkinInfoLayer,
					data = {
						skinID = slot2:getConfig("id")
					}
				}))
			elseif slot2.type == DROP_TYPE_VITEM and slot2:getConfig("type") == Item.PUZZLA_TYPE and slot2:getConfig("virtual_type") == VIRTUAL_DROP_TYPE_SKIN_COUPON then
				slot0:addSubLayers(Context.New({
					mediator = ItemInfoMediator,
					viewComponent = ItemInfoLayer,
					data = {
						drop = Drop.New({
							type = DROP_TYPE_ITEM,
							id = slot2.id
						})
					},
					onRemoved = slot3
				}))
			else
				slot4 = pg.MsgboxMgr.GetInstance()

				slot4:ShowMsgBox({
					type = MSGBOX_TYPE_SINGLE_ITEM,
					drop = slot2,
					onNo = slot3,
					onYes = slot3
				})
			end
		end,
		[BaseUI.ON_DROP_LIST] = function (slot0_2, slot1, slot2_2)
			local slot3
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				hideNo = true,
				type = MSGBOX_TYPE_ITEM_BOX,
				items = slot2_2.itemList,
				content = slot2_2.content,
				item2Row = slot2_2.item2Row,
				itemFunc = function (slot0)
					slot0_2.viewComponent:emit(BaseUI.ON_DROP, slot0, function ()
						slot0_2.viewComponent:emit(BaseUI.ON_DROP_LIST, slot2_2)
					end)
				end
			})
		end,
		[BaseUI.ON_DROP_LIST_OWN] = function (slot0_2, slot1, slot2_2)
			local slot3
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				hideNo = true,
				type = MSGBOX_TYPE_DROP_ITEM_ESKIN,
				items = slot2_2.itemList,
				content = slot2_2.content,
				item2Row = slot2_2.item2Row,
				itemFunc = function (slot0)
					slot0_2.viewComponent:emit(BaseUI.ON_DROP, slot0, function ()
						slot0_2.viewComponent:emit(BaseUI.ON_DROP_LIST, slot2_2)
					end)
				end
			})
		end,
		[BaseUI.ON_ITEM] = function (slot0, slot1, slot2, slot3)
			slot0:addSubLayers(Context.New({
				mediator = ItemInfoMediator,
				viewComponent = ItemInfoLayer,
				data = {
					drop = Drop.New({
						type = DROP_TYPE_ITEM,
						id = slot2
					}),
					confirmCall = slot3
				}
			}))
		end,
		[BaseUI.ON_ITEM_EXTRA] = function (slot0, slot1, slot2, slot3)
			slot0:addSubLayers(Context.New({
				mediator = ItemInfoMediator,
				viewComponent = ItemInfoLayer,
				data = {
					drop = Drop.New({
						type = DROP_TYPE_ITEM,
						id = slot2,
						extra = slot3
					})
				}
			}))
		end,
		[BaseUI.ON_SHIP] = function (slot0, slot1, slot2)
			slot0:addSubLayers(Context.New({
				mediator = ItemInfoMediator,
				viewComponent = ItemInfoLayer,
				data = {
					drop = Drop.New({
						type = DROP_TYPE_SHIP,
						id = slot2
					})
				}
			}))
		end,
		[BaseUI.ON_EQUIPMENT] = function (slot0, slot1, slot2)
			slot2.type = defaultValue(slot2.type, EquipmentInfoMediator.TYPE_DEFAULT)

			slot0:addSubLayers(Context.New({
				mediator = EquipmentInfoMediator,
				viewComponent = EquipmentInfoLayer,
				data = slot2,
				onRemoved = slot2 and slot2.onRemoved or nil
			}))
		end,
		[BaseUI.ON_NEW_DROP] = function (slot0, slot1, slot2)
			pg.NewStyleMsgboxMgr.GetInstance():Show(pg.NewStyleMsgboxMgr.TYPE_DROP, slot2)
		end,
		[BaseUI.ON_NEW_STYLE_DROP] = function (slot0, slot1, slot2)
			local slot3, slot4
			slot3 = pg.NewStyleMsgboxMgr.TYPE_COMMON_DROP
			slot4 = slot2

			if slot2.useDeepShow then
				pg.NewStyleMsgboxMgr.GetInstance():DeepShow(slot3, slot4)
			else
				pg.NewStyleMsgboxMgr.GetInstance():Show(slot3, slot4)
			end
		end,
		[BaseUI.ON_NEW_STYLE_ITEMS] = function (slot0_2, slot1, slot2)
			local slot3, slot4
			slot3 = pg.NewStyleMsgboxMgr.TYPE_COMMON_ITEMS
			slot4 = setmetatable(slot2, {
				__index = {
					btnList = {
						{
							type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.confirm,
							name = i18n("msgbox_text_confirm"),
							sound = SFX_CONFIRM
						}
					},
					items = slot2.itemList,
					content = slot2.content,
					itemFunc = function (slot0)
						slot0_2.viewComponent:emit(BaseUI.ON_NEW_STYLE_DROP, {
							useDeepShow = true,
							drop = slot0
						})
					end
				}
			})

			if slot2.useDeepShow then
				pg.NewStyleMsgboxMgr.GetInstance():DeepShow(slot3, slot4)
			else
				pg.NewStyleMsgboxMgr.GetInstance():Show(slot3, slot4)
			end
		end
	}

	for slot4, slot5_1 in pairs(slot0_0.CommonBindDic) do
		slot0_1:bind(slot4, function (...)
			return slot5_1(slot0_1, ...)
		end)
	end
end

slot0_0.register = function(slot0)
end

slot0_0.onUIAvalible = function(slot0)
end

slot0_0.setContextData = function(slot0, slot1)
	slot0.contextData = slot1
end

slot0_0.bind = function(slot0, slot1, slot2)
	slot0.viewComponent.event:connect(slot1, slot2)
	table.insert(slot0.event, {
		event = slot1,
		callback = slot2
	})
end

slot0_0.onRemove = function(slot0)
	slot0:remove()

	for slot4, slot5 in ipairs(slot0.event) do
		slot0.viewComponent.event:disconnect(slot5.event, slot5.callback)
	end

	slot0.event = {}
end

slot0_0.remove = function(slot0)
end

slot0_0.addSubLayers = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6
	assert(isa(slot1, Context), "should be an instance of Context")

	slot5 = slot0:GetContext()

	if slot2 then
		while slot5.parent do
			slot5 = slot5.parent
		end
	end

	slot6 = {
		parentContext = slot5,
		context = slot1,
		callback = slot3
	}

	if slot4 then
		slot6 = table.merge(slot6, slot4) or slot6
	end

	slot0:sendNotification(GAME.LOAD_LAYERS, slot6)
end

slot0_0.GetContext = function(slot0)
	return getProxy(ContextProxy):getCurrentContext():getContextByMediator(slot0.class)
end

slot0_0.blockEvents = function(slot0)
	if slot0.event then
		for slot4, slot5 in ipairs(slot0.event) do
			slot0.viewComponent.event:block(slot5.event, slot5.callback)
		end
	end
end

slot0_0.unblockEvents = function(slot0)
	if slot0.event then
		for slot4, slot5 in ipairs(slot0.event) do
			slot0.viewComponent.event:unblock(slot5.event, slot5.callback)
		end
	end
end

slot0_0.onBackPressed = function(slot0, slot1)
	local slot3, slot4
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	slot2 = getProxy(ContextProxy)

	if slot1 then
		slot3 = slot2:getContextByMediator(slot0.class).parent

		if slot3 then
			slot4 = pg.m02:retrieveMediator(slot3.mediator.__cname)

			if slot4 and slot4.viewComponent then
				slot4.viewComponent:onBackPressed()
			end
		end
	else
		slot0.viewComponent:closeView()
	end
end

slot0_0.removeSubLayers = function(slot0, slot1, slot2)
	local slot4, slot5
	assert(isa(slot1, slot0_0), "should be a ContextMediator Class")

	slot4 = getProxy(ContextProxy):getContextByMediator(slot0.class or slot0)

	if not slot4 then
		return
	end

	slot5 = slot4:getContextByMediator(slot1)

	if not slot5 then
		return
	end

	slot0:sendNotification(GAME.REMOVE_LAYERS, {
		context = slot5,
		callback = slot2
	})
end

return slot0_0
