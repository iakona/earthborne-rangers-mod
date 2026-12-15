function onLoad(_)
    self.UI.setAttribute("input", "tooltip", "Enter Path Card to grab.\nThis looks for first card which\nstarts the same as your input")
end

-- For path cards should be safe enough to just match start of card name with input rather than requiring full name of card
-- Prioritize grabbing card whose length closest match the input
function GrabPath(params)
    local closestMatchDeck = nil
    local closestMatchCard = nil
    local closestMatchLength = math.huge

    local lowerInput = params.path:lower()
    for _, deck in pairs(self.getData().ContainedObjects) do
        if deck.Nickname:sub(1, #lowerInput):lower() == lowerInput then
            if #deck.Nickname < closestMatchLength then
                closestMatchDeck = deck.GUID
                closestMatchLength = #deck.Nickname
            end
        end
        for _, card in pairs(deck.ContainedObjects) do
            if card.Nickname:sub(1, #lowerInput):lower() == lowerInput then
                if #card.Nickname < closestMatchLength then
                    closestMatchDeck = deck.GUID
                    closestMatchCard = card.GUID
                    closestMatchLength = #card.Nickname
                end
            end
        end
    end

    if closestMatchDeck then
        if closestMatchCard then
            local obj = self.takeObject({guid = closestMatchDeck})
            local foundCard = obj.takeObject({guid = closestMatchCard, rotation = {0, 180, 0}, position = params.position})
            self.putObject(obj)

            self.UI.setAttribute("input", "text", "")
            return foundCard
        else
            local foundCard = self.takeObject({guid = closestMatchDeck, rotation = {0, 180, 0}, position = params.position})

            self.UI.setAttribute("input", "text", "")
            return foundCard
        end
    end

    return nil
end
function grabPath(_, input)
    if input == "" then
        return
    end

    local card = GrabPath({path = input, position = self.getPosition() + Vector(0, 0, -7)})
    if not card then
        broadcastToAll("Unable to find path card "..input, Color.Red)
    end

    return card
end
