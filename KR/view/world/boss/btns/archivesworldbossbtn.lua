slot0 = class("ArchivesWorldbossBtn")

slot0.Ctor = function(slot0_1, slot1, slot2)
	local slot3
	pg.DelegateInfo.New(slot0_1)

	slot0_1._tf = slot1
	slot3 = slot0_1._tf
	slot0_1.img = slot3:GetComponent(typeof(Image))
	slot0_1.event = slot2
	slot3 = slot0_1._tf
	slot3 = slot3:Find("Text")
	slot0_1.iconText = slot3:GetComponent(typeof(Text))
	slot3 = slot0_1._tf
	slot0_1.tip = slot3:Find("tip")

	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1.event:emit(WorldBossScene.ON_SWITCH, WorldBossScene.PAGE_ARCHIVES_LIST)
	end, SFX_PANEL)
end

slot0.Flush = function(slot0)
	if WorldBossConst.GetAchieveState() == WorldBossConst.ACHIEVE_STATE_STARTING then
		slot4 = WorldBossConst.BossId2MetaId(WorldBossConst.GetArchivesId())
		slot5 = getProxy(MetaCharacterProxy):getMetaProgressVOByID(slot4)
		slot0.iconText.text = slot5.metaPtData:GetResProgress() .. "/" .. slot5.metaPtData:GetTotalResRequire()
		slot0.img.sprite = GetSpriteFromAtlas("MetaWorldboss/" .. slot4, "btn")
	else
		slot0.iconText.text = ""
		slot0.img.sprite = LoadSprite("MetaWorldboss/extra_btn")
	end

	setActive(slot0.tip, WorldBossConst.AnyArchivesBossCanGetAward())
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
