local slot0, slot1_0
slot0 = class("GuildBossAssultCard")

slot0.Ctor = function(slot0, slot1)
	slot0._tr = tf(slot1)
	slot0._go = slot1
	slot0.mask = findTF(slot0._tr, "mask"):GetComponent(typeof(Image))
	slot0.icon = findTF(slot0._tr, "icon/icon"):GetComponent(typeof(Image))
	slot0.shipNameTxt = findTF(slot0._tr, "info/shipname"):GetComponent(typeof(Text))
	slot0.userNameTxt = findTF(slot0._tr, "info/username"):GetComponent(typeof(Text))
	slot0.levelTxt = findTF(slot0._tr, "info/lv/Text"):GetComponent(typeof(Text))
	slot0.startList = UIItemList.New(findTF(slot0._tr, "info/stars"), findTF(slot0._tr, "info/stars/star_tpl"))
	slot0.recommendBtn = findTF(slot0._tr, "info/recom_btn")
	slot0.recommendBtnMark = slot0.recommendBtn:Find("mark")
	slot0.viewEquipmentBtn = findTF(slot0._tr, "info/view_equipment")
	slot0.tag = findTF(slot0._tr, "tag")
end

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0.Flush = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot6, slot4_1
	slot0_1.shipNameTxt.text = slot2:getName()
	slot0_1.ship = slot2
	slot0_1.member = slot1
	slot0_1.levelTxt.text = slot2.level
	slot3 = slot2:getMaxStar()
	slot4_1 = slot2:getStar()

	slot0_1.startList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("star_tpl"), slot1 <= slot4_1)
		end
	end)
	slot0_1.startList:align(slot3)

	slot0_1.userNameTxt.text = i18n("guild_ship_from") .. slot1.name

	LoadSpriteAsync("shipYardIcon/" .. slot2:getPainting(), "", function (slot0)
		if slot0_1._tr then
			slot0_1.icon.sprite = slot0
		end
	end)

	slot5 = slot2:rarity2bgPrint()
	slot6 = false

	if #slot5 > 1 then
		if string.sub(slot5, 1, 1) == "1" then
			slot6 = true
		else
			slot5 = string.sub(slot5, 2, 1)
		end
	end

	slot0_1:LoadMetaEffect(slot6)

	slot0_1.mask.sprite = LoadSprite("ui/GuildBossAssultUI_atlas", slot5)

	setActive(slot0_1.recommendBtnMark, slot2.guildRecommand)
	setActive(slot0_1.tag, slot2.guildRecommand)
	setActive(slot0_1.recommendBtn, GuildMember.IsAdministrator(getProxy(GuildProxy):getRawData():getSelfDuty()))
end

slot1_0 = "meta_huoxing"

slot0.LoadMetaEffect = function(slot0_1, slot1)
	local slot2
	if slot0_1.loading then
		slot0_1.destoryMetaEffect = not slot1

		return
	end

	if slot1 and not slot0_1.metaEffect then
		slot0_1.loading = true
		slot2 = slot0_1:GetLoader()
		slot0_1.requestEffect = slot2:GetPrefab("ui/" .. slot1_0, "", true, function (slot0)
			slot0_1.loading = nil

			if slot0_1.destoryMetaEffect then
				slot0_1:RemoveMetaEffect()

				slot0_1.destoryMetaEffect = nil
			else
				slot0_1.metaEffect = slot0

				SetParent(slot0_1.metaEffect, slot0_1._tr)
				setActive(slot0, true)
			end
		end)
	elseif not slot1 and slot0_1.metaEffect then
		slot0_1:RemoveMetaEffect()
	elseif slot0_1.metaEffect then
		setActive(slot0_1.metaEffect, true)
	end
end

slot0.RemoveMetaEffect = function(slot0)
	if slot0.metaEffect then
		slot0.metaEffect = nil
	end

	if slot0.requestEffect then
		slot0:GetLoader():CancelRequest(slot0.requestEffect)

		slot0.requestEffect = nil
	end
end

slot0.Dispose = function(slot0)
	slot0:RemoveMetaEffect()

	slot0.destoryMetaEffect = true
end

return slot0
