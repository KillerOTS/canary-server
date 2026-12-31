local imbuement = Action()

function imbuement.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not item or not item:isItem() then
		return true
	end

	if not target or not target:isItem() then
		logger.info("[ImbuementScroll] {} used scroll {} without an item target at {}", player:getName(), item:getId(), string.format("%d,%d,%d", toPosition.x, toPosition.y, toPosition.z))
		player:sendCancelMessage("Use the scroll with an item that has a free imbuement slot.")
		return true
	end

	if target:getType():getImbuementSlot() <= 0 then
		player:sendCancelMessage("This item is not imbuable.")
		return true
	end

	local scrollId = item:getId()
	local scrollsBefore = player:getItemCount(scrollId)
	player:applyImbuementScroll(target, item)
	local applied = player:getItemCount(scrollId) < scrollsBefore
	logger.info("[ImbuementScroll] {} used scroll {} on item {} at {}: {}", player:getName(), scrollId, target:getId(), string.format("%d,%d,%d", toPosition.x, toPosition.y, toPosition.z), applied and "applied" or "rejected")
	if not applied then
		player:sendCancelMessage("This scroll cannot be applied to this item.")
	end

	return true
end

-- Register Powerful Scrolls
for scrollId = 51444, 51467 do
	imbuement:id(scrollId)
end

-- Register Intricate Scrolls
for scrollId = 51724, 51747 do
	imbuement:id(scrollId)
end

imbuement:register()
