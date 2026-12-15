pivotalLocations = {
    ["Lone Tree Station"] = true,
    ["Spire"] = true,
    ["The Chimney"] = true,
    ["Severed Artery"] = true,
    ["Branching Artery"] = true,
    ["Terminal Artery"] = true,
    ["Mycelial Conclave"] = true,
    ["Arboretum of Memory"] = true,
    ["The Verdant Sphere"] = true,
    ["The Cage"] = true,
}
buttonPositions = {}
manualConnection = nil

function onLoad(_)
    self.interactable = false

    self.createButton({
        click_function = "null",
        width          = 0,
        height         = 0,
        font_size      = 80,
        font_color     = Color.White,
    })

    -- Pivotal Locations
    self.createButton({
        click_function = "LoneTreeStation",
        function_owner = self,
        position       = Vector(-0.385, 0, -0.832),
        width          = 30,
        height         = 30,
        tooltip        = "Lone Tree Station",
    })
    self.createButton({
        click_function = "Spire",
        function_owner = self,
        position       = Vector(-0.198, 0, -0.505),
        width          = 30,
        height         = 30,
        tooltip        = "Spire",
    })
    self.createButton({
        click_function = "TheChimney",
        function_owner = self,
        position       = Vector(0.296, 0, -0.758),
        width          = 30,
        height         = 30,
        tooltip        = "The Chimney",
    })
    self.createButton({
        click_function = "SeveredArtery",
        function_owner = self,
        position       = Vector(0.076, 0, -0.038),
        width          = 30,
        height         = 30,
        tooltip        = "Severed Artery",
    })
    self.createButton({
        click_function = "BranchingArtery",
        function_owner = self,
        position       = Vector(0.288, 0, -0.088),
        width          = 30,
        height         = 30,
        tooltip        = "Branching Artery",
    })
    self.createButton({
        click_function = "TerminalArtery",
        function_owner = self,
        position       = Vector(0.503, 0, -0.073),
        width          = 30,
        height         = 30,
        tooltip        = "Terminal Artery",
    })
    self.createButton({
        click_function = "MycelialConclave",
        function_owner = self,
        position       = Vector(0.422, 0, 0.16),
        width          = 30,
        height         = 30,
        tooltip        = "Mycelial Conclave",
    })
    self.createButton({
        click_function = "ArboretumofMemory",
        function_owner = self,
        position       = Vector(0.522, 0, 0.58),
        width          = 30,
        height         = 30,
        tooltip        = "Arboretum of Memory",
    })
    self.createButton({
        click_function = "TheVerdantSphere",
        function_owner = self,
        position       = Vector(0.21, 0, 0.54),
        width          = 30,
        height         = 30,
        tooltip        = "The Verdant Sphere",
    })
    self.createButton({
        click_function = "TheCage",
        function_owner = self,
        position       = Vector(0.279, 0, 0.92),
        width          = 30,
        height         = 30,
        tooltip        = "The Cage",
    })

    -- Non-Pivotal Locations
    self.createButton({
        click_function = "AncestorsGrove",
        function_owner = self,
        position       = Vector(-0.514, 0, -0.647),
        width          = 30,
        height         = 30,
        tooltip        = "Ancestor's Grove",
    })
    self.createButton({
        click_function = "BoulderField",
        function_owner = self,
        position       = Vector(-0.32, 0, -0.699),
        width          = 30,
        height         = 30,
        tooltip        = "Boulder Field",
    })
    self.createButton({
        click_function = "GreenbriarKnoll",
        function_owner = self,
        position       = Vector(-0.272, 0, -0.334),
        width          = 30,
        height         = 30,
        tooltip        = "Greenbriar Knoll",
    })
    self.createButton({
        click_function = "HeadwatersStation",
        function_owner = self,
        position       = Vector(-0.417, 0, -0.435),
        width          = 30,
        height         = 30,
        tooltip        = "Headwaters Station",
    })
    self.createButton({
        click_function = "KobosMarket",
        function_owner = self,
        position       = Vector(-0.411, 0, -0.545),
        width          = 30,
        height         = 30,
        tooltip        = "Kobo's Market",
    })
    self.createButton({
        click_function = "TheConcordantZiggurats",
        function_owner = self,
        position       = Vector(-0.495, 0, -0.16),
        width          = 30,
        height         = 30,
        tooltip        = "The Concordant Ziggurats",
    })
    self.createButton({
        click_function = "ThePlummet",
        function_owner = self,
        position       = Vector(-0.59, 0, -0.412),
        width          = 30,
        height         = 30,
        tooltip        = "The Plummet",
    })
    self.createButton({
        click_function = "CarbonforgedMaze",
        function_owner = self,
        position       = Vector(0.458, 0, 0.39),
        width          = 30,
        height         = 30,
        tooltip        = "Carbonforged Maze",
    })
    self.createButton({
        click_function = "CeruleanCurtain",
        function_owner = self,
        position       = Vector(0.067, 0, 0.239),
        width          = 30,
        height         = 30,
        tooltip        = "Cerulean Curtain",
    })
    self.createButton({
        click_function = "DesertofEndlessNight",
        function_owner = self,
        position       = Vector(0.178, 0, -0.298),
        width          = 30,
        height         = 30,
        tooltip        = "Desert of Endless Night",
    })
    self.createButton({
        click_function = "DrenchingChamber",
        function_owner = self,
        position       = Vector(0.034, 0, -0.42),
        width          = 30,
        height         = 30,
        tooltip        = "Drenching Chamber",
    })
    self.createButton({
        click_function = "InvertedForest",
        function_owner = self,
        position       = Vector(0.053, 0, 0.584),
        width          = 30,
        height         = 30,
        tooltip        = "Inverted Forest",
    })
    self.createButton({
        click_function = "OasisofSunlight",
        function_owner = self,
        position       = Vector(0.49, 0, -0.717),
        width          = 30,
        height         = 30,
        tooltip        = "Oasis of Sunlight",
    })
    self.createButton({
        click_function = "OrlinsVault",
        function_owner = self,
        position       = Vector(0.36, 0, -0.334),
        width          = 30,
        height         = 30,
        tooltip        = "Orlin's Vault",
    })
    self.createButton({
        click_function = "ScuttlerNetwork",
        function_owner = self,
        position       = Vector(0.508, 0, -0.448),
        width          = 30,
        height         = 30,
        tooltip        = "Scuttler Network",
    })
    self.createButton({
        click_function = "SilentDormitories",
        function_owner = self,
        position       = Vector(0.224, 0, 0.118),
        width          = 30,
        height         = 30,
        tooltip        = "Silent Dormitories",
    })
    self.createButton({
        click_function = "TalpidsSqueeze",
        function_owner = self,
        position       = Vector(0.45, 0, 0.715),
        width          = 30,
        height         = 30,
        tooltip        = "Talpid's Squeeze",
    })
    self.createButton({
        click_function = "TheCistern",
        function_owner = self,
        position       = Vector(0.09, 0, 0.412),
        width          = 30,
        height         = 30,
        tooltip        = "The Cistern",
    })
    self.createButton({
        click_function = "TheRootway",
        function_owner = self,
        position       = Vector(0.09, 0, 0.73),
        width          = 30,
        height         = 30,
        tooltip        = "The Rootway",
    })

    for _, button in pairs(self.getButtons()) do
        if button["click_function"] ~= "null" then
            local position = button["position"]
            buttonPositions[button["tooltip"]] = Vector(position.x, position.y, position.z)
        end
    end

    self.createButton({
        click_function = "OldGrowth",
        function_owner = self,
        position       = Vector(-0.59, 0, 0.635),
        width          = 25,
        height         = 25,
        tooltip        = "Old-Growth",
    })
    self.createButton({
        click_function = "MountainPass",
        function_owner = self,
        position       = Vector(-0.468, 0, 0.635),
        width          = 25,
        height         = 25,
        tooltip        = "Mountain Pass",
    })
    self.createButton({
        click_function = "Woods",
        function_owner = self,
        position       = Vector(-0.348, 0, 0.635),
        width          = 25,
        height         = 25,
        tooltip        = "Woods",
    })
    self.createButton({
        click_function = "Lakeshore",
        function_owner = self,
        position       = Vector(-0.224, 0, 0.635),
        width          = 25,
        height         = 25,
        tooltip        = "Lakeshore",
    })
    self.createButton({
        click_function = "Grassland",
        function_owner = self,
        position       = Vector(-0.542, 0, 0.693),
        width          = 25,
        height         = 25,
        tooltip        = "Grassland",
    })
    self.createButton({
        click_function = "Ravine",
        function_owner = self,
        position       = Vector(-0.386, 0, 0.693),
        width          = 25,
        height         = 25,
        tooltip        = "Ravine",
    })
    self.createButton({
        click_function = "River",
        function_owner = self,
        position       = Vector(-0.24, 0, 0.693),
        width          = 25,
        height         = 25,
        tooltip        = "River",
    })
    self.createButton({
        click_function = "AncientRuins",
        function_owner = self,
        position       = Vector(-0.485, 0, 0.842),
        width          = 25,
        height         = 25,
        tooltip        = "Ancient Ruins",
    })
    self.createButton({
        click_function = "FloodedRuins",
        function_owner = self,
        position       = Vector(-0.301, 0, 0.842),
        width          = 25,
        height         = 25,
        tooltip        = "Flooded Ruins",
    })
    self.createButton({
        click_function = "DeepRoots",
        function_owner = self,
        position       = Vector(-0.577, 0, 0.888),
        width          = 25,
        height         = 25,
        tooltip        = "Deep Roots",
    })
    self.createButton({
        click_function = "FungalForest",
        function_owner = self,
        position       = Vector(-0.392, 0, 0.888),
        width          = 25,
        height         = 25,
        tooltip        = "Fungal Forest",
    })
    self.createButton({
        click_function = "CaveSystem",
        function_owner = self,
        position       = Vector(-0.208, 0, 0.888),
        width          = 25,
        height         = 25,
        tooltip        = "Cave System",
    })

    setLocation()
end

function setLocation()
    local currentLocation = Global.getVar("currentLocation")
    if currentLocation ~= "" then
        self.editButton({index = 0, position = buttonPositions[currentLocation] + Vector(0, 0.1, 0.017), label = "◇"})
    end
end

function LoneTreeStation(_, _, alt_click)
    local location = "Lone Tree Station"
    local area = "Valley"
    local connections = {
        ["Ancestor's Grove"] = "Old-Growth",
        ["Boulder Field"] = "Woods",
    }
    travel(location, area, connections, nil, alt_click)
end
function Spire(_, _, alt_click)
    local location = "Spire"
    local area = "Valley"
    local connections = {
        ["Greenbriar Knoll"] = "Woods",
        ["Kobo's Market"] = "Lakeshore",
        ["The Chimney"] = "Ancient Ruins",
    }
    travel(location, area, connections, nil, alt_click)
end
function TheChimney(_, _, alt_click)
    local location = "The Chimney"
    local area = "Arcology"
    local connections = {
        ["Desert of Endless Night"] = "Flooded Ruins",
        ["Drenching Chamber"] = "Fungal Forest",
        ["Oasis of Sunlight"] = "Flooded Ruins",
        ["Orlin's Vault"] = "Ancient Ruins",
        ["Spire"] = "Ancient Ruins",
    }
    travel(location, area, connections, nil, alt_click)
end
function SeveredArtery(_, _, alt_click)
    local location = "Severed Artery"
    local area = "Arcology"
    local connections = {
        ["Branching Artery"] = "Ancient Ruins",
        ["Cerulean Curtain"] = "Cave System",
        ["Drenching Chamber"] = "Flooded Ruins",
        ["Silent Dormitories"] = "Ancient Ruins",
    }
    local locks = {
        ["Drenching Chamber"] = "Flooded Passage",
    }
    travel(location, area, connections, locks, alt_click)
end
function BranchingArtery(_, _, alt_click)
    local location = "Branching Artery"
    local area = "Arcology"
    local connections = {
        ["Mycelial Conclave"] = "Fungal Forest",
        ["Orlin's Vault"] = "Ancient Ruins",
        ["Severed Artery"] = "Ancient Ruins",
        ["Silent Dormitories"] = "Deep Roots",
        ["Terminal Artery"] = "Ancient Ruins",
    }
    local locks = {
        ["Orlin's Vault"] = "Locked Passage",
    }
    travel(location, area, connections, locks, alt_click)
end
function TerminalArtery(_, _, alt_click)
    local location = "Terminal Artery"
    local area = "Arcology"
    local connections = {
        ["Branching Artery"] = "Ancient Ruins",
        ["Carbonforged Maze"] = "Flooded Ruins",
        ["Mycelial Conclave"] = "Fungal Forest",
        ["Scuttler Network"] = "Flooded Ruins",
    }
    local locks = {
        ["Scuttler Network"] = "Flooded Passage",
    }
    travel(location, area, connections, locks, alt_click)
end
function MycelialConclave(_, _, alt_click)
    local location = "Mycelial Conclave"
    local area = "Arcology"
    local connections = {
        ["Branching Artery"] = "Fungal Forest",
        ["Terminal Artery"] = "Fungal Forest",
    }
    travel(location, area, connections, nil, alt_click)
end
function ArboretumofMemory(_, _, alt_click)
    local location = "Arboretum of Memory"
    local area = "Arcology"
    local connections = {
        ["Carbonforged Maze"] = "Cave System",
        ["Talpid's Squeeze"] = "Flooded Ruins",
    }
    travel(location, area, connections, nil, alt_click)
end
function TheVerdantSphere(_, _, alt_click)
    local location = "The Verdant Sphere"
    local area = "Arcology"
    local connections = {
        ["Inverted Forest"] = "Deep Roots",
        ["The Cistern"] = "Deep Roots",
        ["The Rootway"] = "Deep Roots",
    }
    travel(location, area, connections, nil, alt_click)
end
function TheCage(_, _, alt_click)
    local location = "The Cage"
    local area = "Arcology"
    local connections = {
        ["Talpid's Squeeze"] = "Ancient Ruins",
        ["The Rootway"] = "Ancient Ruins",
    }
    local locks = {
        ["Talpid's Squeeze"] = "Overgrown Passage",
        ["The Rootway"] = "Locked Passage",
    }
    travel(location, area, connections, locks, alt_click)
end

function AncestorsGrove(_, _, alt_click)
    local location = "Ancestor's Grove"
    local area = "Valley"
    local connections = {
        ["Boulder Field"] = "Woods",
        ["Kobo's Market"] = "Mountain Pass",
        ["Lone Tree Station"] = "Old-Growth",
        ["The Plummet"] = "Mountain Pass",
    }
    travel(location, area, connections, nil, alt_click)
end
function BoulderField(_, _, alt_click)
    local location = "Boulder Field"
    local area = "Valley"
    local connections = {
        ["Ancestor's Grove"] = "Woods",
        ["Kobo's Market"] = "Grassland",
        ["Lone Tree Station"] = "Woods",
    }
    travel(location, area, connections, nil, alt_click)
end
function GreenbriarKnoll(_, _, alt_click)
    local location = "Greenbriar Knoll"
    local area = "Valley"
    local connections = {
        ["Spire"] = "Woods",
        ["The Concordant Ziggurats"] = "Grassland",
    }
    travel(location, area, connections, nil, alt_click)
end
function HeadwatersStation(_, _, alt_click)
    local location = "Headwaters Station"
    local area = "Valley"
    local connections = {
        ["The Concordant Ziggurats"] = "River",
    }
    travel(location, area, connections, nil, alt_click)
end
function KobosMarket(_, _, alt_click)
    local location = "Kobo's Market"
    local area = "Valley"
    local connections = {
        ["Ancestor's Grove"] = "Mountain Pass",
        ["Boulder Field"] = "Grassland",
        ["Spire"] = "Lakeshore",
        ["The Plummet"] = "Lakeshore",
    }
    travel(location, area, connections, nil, alt_click)
end
function TheConcordantZiggurats(_, _, alt_click)
    local location = "The Concordant Ziggurats"
    local area = "Valley"
    local connections = {
        ["Greenbriar Knoll"] = "Grassland",
        ["Headwaters Station"] = "River",
        ["The Plummet"] = "Ravine",
    }
    travel(location, area, connections, nil, alt_click)
end
function ThePlummet(_, _, alt_click)
    local location = "The Plummet"
    local area = "Valley"
    local connections = {
        ["Ancestor's Grove"] = "Mountain Pass",
        ["Kobo's Market"] = "Lakeshore",
        ["The Concordant Ziggurats"] = "Ravine",
    }
    travel(location, area, connections, nil, alt_click)
end
function CarbonforgedMaze(_, _, alt_click)
    local location = "Carbonforged Maze"
    local area = "Arcology"
    local connections = {
        ["Arboretum of Memory"] = "Cave System",
        ["Talpid's Squeeze"] = "Fungal Forest",
        ["Terminal Artery"] = "Flooded Ruins",
    }
    local locks = {
        ["Terminal Artery"] = "Locked Passage",
    }
    travel(location, area, connections, locks, alt_click)
end
function CeruleanCurtain(_, _, alt_click)
    local location = "Cerulean Curtain"
    local area = "Arcology"
    local connections = {
        ["Severed Artery"] = "Cave System",
        ["The Cistern"] = "Flooded Ruins",
    }
    travel(location, area, connections, nil, alt_click)
end
function DesertofEndlessNight(_, _, alt_click)
    local location = "Desert of Endless Night"
    local area = "Arcology"
    local connections = {
        ["Drenching Chamber"] = "Cave System",
        ["Orlin's Vault"] = "Cave System",
        ["The Chimney"] = "Flooded Ruins",
    }
    travel(location, area, connections, nil, alt_click)
end
function DrenchingChamber(_, _, alt_click)
    local location = "Drenching Chamber"
    local area = "Arcology"
    local connections = {
        ["Desert of Endless Night"] = "Cave System",
        ["Severed Artery"] = "Flooded Ruins",
        ["The Chimney"] = "Fungal Forest",
    }
    travel(location, area, connections, nil, alt_click)
end
function InvertedForest(_, _, alt_click)
    local location = "Inverted Forest"
    local area = "Arcology"
    local connections = {
        ["The Cistern"] = "Cave System",
        ["The Rootway"] = "Fungal Forest",
        ["The Verdant Sphere"] = "Deep Roots",
    }
    travel(location, area, connections, nil, alt_click)
end
function OasisofSunlight(_, _, alt_click)
    local location = "Oasis of Sunlight"
    local area = "Arcology"
    local connections = {
        ["Scuttler Network"] = "Cave System",
        ["The Chimney"] = "Flooded Ruins",
    }
    travel(location, area, connections, nil, alt_click)
end
function OrlinsVault(_, _, alt_click)
    local location = "Orlin's Vault"
    local area = "Arcology"
    local connections = {
        ["Branching Artery"] = "Ancient Ruins",
        ["Desert of Endless Night"] = "Cave System",
        ["Scuttler Network"] = "Fungal Forest",
        ["The Chimney"] = "Ancient Ruins",
    }
    travel(location, area, connections, nil, alt_click)
end
function ScuttlerNetwork(_, _, alt_click)
    local location = "Scuttler Network"
    local area = "Arcology"
    local connections = {
        ["Orlin's Vault"] = "Fungal Forest",
        ["Oasis of Sunlight"] = "Cave System",
        ["Terminal Artery"] = "Flooded Ruins",
    }
    travel(location, area, connections, nil, alt_click)
end
function SilentDormitories(_, _, alt_click)
    local location = "Silent Dormitories"
    local area = "Arcology"
    local connections = {
        ["Branching Artery"] = "Deep Roots",
        ["Severed Artery"] = "Ancient Ruins",
    }
    travel(location, area, connections, nil, alt_click)
end
function TalpidsSqueeze(_, _, alt_click)
    local location = "Talpid's Squeeze"
    local area = "Arcology"
    local connections = {
        ["Arboretum of Memory"] = "Flooded Ruins",
        ["Carbonforged Maze"] = "Fungal Forest",
        ["The Cage"] = "Ancient Ruins",
    }
    travel(location, area, connections, nil, alt_click)
end
function TheCistern(_, _, alt_click)
    local location = "The Cistern"
    local area = "Arcology"
    local connections = {
        ["Cerulean Curtain"] = "Flooded Ruins",
        ["Inverted Forest"] = "Cave System",
        ["The Verdant Sphere"] = "Deep Roots",
    }
    local locks = {
        ["Cerulean Curtain"] = "Overgrown Passage",
    }
    travel(location, area, connections, locks, alt_click)
end
function TheRootway(_, _, alt_click)
    local location = "The Rootway"
    local area = "Arcology"
    local connections = {
        ["Inverted Forest"] = "Fungal Forest",
        ["The Cage"] = "Ancient Ruins",
        ["The Verdant Sphere"] = "Deep Roots",
    }
    travel(location, area, connections, nil, alt_click)
end

function Travel(params)
    setupLocation(params.location, params.area, params.connection, params.skipLocationCard)
end
function travel(newLocation, newArea, connections, locks, alt_click)
    manualConnection = nil
    local campaign = Global.getVar("campaign")
    if campaign == 0 then
        broadcastToAll("Please start campaign (or prologue) first before traveling", Color.Red)
        return
    end

    if #getObjectsWithTag("Location") > 0 then
        broadcastToAll("Make sure you Clear Play Area before traveling", Color.Red)
        return
    end

    local currentLocation = Global.getVar("currentLocation")
    local connection = connections[currentLocation]
    if not connection and not alt_click then
        broadcastToAll("Unable to find connection from "..currentLocation.." to "..newLocation, Color.Red)
        return
    end

    -- Allow alt_click to ignore lock
    if not alt_click and locks and locks[currentLocation] then
        local lock = locks[currentLocation]
        local currentLocks = Global.getTable("currentLocks")
        if not currentLocks[lock] then
            broadcastToAll("Connection from "..currentLocation.." to "..newLocation.." is blocked via "..lock, Color.Yellow)
            return
        end
    end

    if not connection and alt_click then
        broadcastToAll("Location set, now right click on terrain (bottom right corner of Valley Map) to finish travel", Color.White)
    end

    Wait.condition(function()
        if not connection then
            connection = manualConnection
        end
        manualConnection = nil
        if connection == "River" then
            if #getObjectsWithTag("Vehicle") == 0 then
                broadcastToAll("Unable to find vehicle required for connection from "..currentLocation.." to "..newLocation, Color.Red)
                return
            end
        end

        printToAll("Traveling from "..currentLocation.." to "..newLocation.." via "..connection, Color.White)
        setupLocation(newLocation, newArea, connection, false)
    end, function()
        return connection ~= nil or manualConnection ~= nil
    end)
end
function setupLocation(location, area, connection, skipLocationCard)
    broadcastToAll("Don't forget to handle the Arrival Setup on Location Card", Color.White)
    Global.setVar("currentLocation", location)
    setLocation()

    local currentArea = Global.getVar("currentArea")
    Global.setVar("currentArea", area)

    Global.setTable("currentLocks", {})

    local campaignTracker = Global.getVar("campaignTracker")

    local swapWeather = currentArea ~= area and (currentArea == "Arcology" or area == "Arcology")
    if swapWeather then
        local weather = campaignTracker.call("GetWeather", {day = Global.getVar("currentDay")})
        local weatherBox = Global.getVar("weatherBox")
        for _,obj in pairs(weatherBox.getObjects()) do
            if obj.name == weather then
                Global.call("SetWeather", {weather = weatherBox.takeObject({guid = obj.guid})})
                break
            end
        end
    end

    campaignTracker.UI.setAttribute("location", "text", location)
    campaignTracker.UI.setAttribute("terrain", "text", connection)

    local sharedBoard = Global.getVar("sharedBoard")
    local snaps = sharedBoard.getSnapPoints()

    if not skipLocationCard then
        local found = false
        local locationBox = Global.getVar("locationBox")
        for _, obj in pairs(locationBox.getObjects()) do
            if obj.name == location then
                found = true
                locationBox.takeObject({guid = obj.guid, position = sharedBoard.positionToWorld(snaps[Global.getVar("locationIndex")].position) + Vector(0, 0.01, 0), rotation = Vector(0, 90, 0)}).setLock(true)
                break
            end
        end

        -- Check mission subjects if it's not in the box
        if not found then
            for _, mission in pairs(getObjectsWithTag("Mission")) do
                for _, attachment in pairs(mission.getAttachments()) do
                    if Global.call("HasTag", {data = attachment, tagToFind = "Location"}) then
                        if attachment.name == location then
                            found = true
                            for _, removedAttachment in pairs(mission.removeAttachments()) do
                                if removedAttachment.guid == attachment.guid then
                                    removedAttachment.setPositionSmooth(sharedBoard.positionToWorld(snaps[Global.getVar("locationIndex")].position) + Vector(0, 0.01, 0), false, true)
                                    removedAttachment.setRotationSmooth(Vector(0, 90, 0), false, true)
                                    removedAttachment.setLock(true)
                                    break
                                end
                            end
                            break
                        end
                    end
                end
                if found then
                    break
                end
            end
        end

        if not found then
            broadcastToAll("Unable to find location card for "..location, Color.Red)
            return
        end
    end

    -- Location Specifc

    -- Mission Specific
    local collapse = getObjectFromGUID("af7635")
    if collapse and not collapse.is_face_down then
        collapse = true
    else
        collapse = false
    end
    local breatheEasier = getObjectFromGUID("566191")
    if breatheEasier and area == "Arcology" then
        breatheEasier = true
    else
        breatheEasier = false
    end

    -- Weather Specific
    local howlingWinds = getObjectFromGUID("c21306")
    if howlingWinds and not howlingWinds.is_face_down then
        howlingWinds = true
    else
        howlingWinds = false
    end
    local electricFog = getObjectFromGUID("42b94c")
    if electricFog and not electricFog.is_face_down then
        electricFog = true
    else
        electricFog = false
    end

    local useGeneralSet = breatheEasier or howlingWinds or electricFog
    local isPivotal = pivotalLocations[location]

    -- Setup path deck
    local pathBox = Global.getVar("pathBox")
    local locationSet
    if location:sub(-6) == "Artery" then
        locationSet = "Artery Set"
    else
        locationSet = location.." Set"
    end
    local connectionSet = connection.." Set"
    local nonPivotalSet
    if area == "Arcology" then
        nonPivotalSet = "Arcology Set"
    else
        nonPivotalSet = "The Valley Set"
    end
    local pathIndex = Global.getVar("pathIndex")
    local position = sharedBoard.positionToWorld(snaps[pathIndex].position) + Vector(0, 0.5, 0)
    for _, obj in pairs(pathBox.getObjects()) do
        if obj.name == connectionSet or (isPivotal and obj.name == locationSet) then
            if obj.name == locationSet and location == "Spire" then
                local deck = pathBox.takeObject({guid = obj.guid, position = position + Vector(5, 0, 0), rotation = Vector(0, 180, 180)})
                deck.setName("Spire Deck")
                deck.shuffle()
            elseif obj.name == locationSet and (location == "Severed Artery" or location == "Terminal Artery") then
                local deck = pathBox.takeObject({guid = obj.guid})
                deck.shuffle()
                deck.takeObject({position = position, rotation = Vector(0, 180, 180)})
                if location == "Severed Artery" then
                    deck.takeObject({position = position, rotation = Vector(0, 180, 180)})
                end
                pathBox.putObject(deck)
            else
                pathBox.takeObject({guid = obj.guid, position = position, rotation = Vector(0, 180, 180)})
            end
        elseif obj.name == nonPivotalSet and ((collapse and area ~= "Arcology") or (not isPivotal and location ~= "Headwaters Station")) then
            local deck = pathBox.takeObject({guid = obj.guid})
            deck.shuffle()
            if collapse and area ~= "Arcology" then
                deck.takeObject({guid = "a4cb62", position = position, rotation = Vector(0, 180, 180)})
            end
            if not isPivotal and location ~= "Headwaters Station" then
                deck.takeObject({position = position, rotation = Vector(0, 180, 180)})
                deck.takeObject({position = position, rotation = Vector(0, 180, 180)})
                deck.takeObject({position = position, rotation = Vector(0, 180, 180)})
            end
            pathBox.putObject(deck)
        elseif location == "Oasis of Sunlight" and obj.name == "Woods Set" then
            local deck = pathBox.takeObject({guid = obj.guid})
            deck.shuffle()
            deck.takeObject({position = position, rotation = Vector(0, 180, 180)})
            deck.takeObject({position = position, rotation = Vector(0, 180, 180)})
            deck.takeObject({position = position, rotation = Vector(0, 180, 180)})
            pathBox.putObject(deck)
        elseif obj.name == "General Set" and useGeneralSet then
            local deck = pathBox.takeObject({guid = obj.guid})
            if breatheEasier then
                deck.takeObject({guid = "d516f3", position = position, rotation = Vector(0, 180, 180)})
                deck.takeObject({guid = "ba4e89", position = position, rotation = Vector(0, 180, 180)})
                deck.takeObject({guid = "daa3e4", position = position, rotation = Vector(0, 180, 180)})
                deck.takeObject({guid = "e6b1b0", position = position, rotation = Vector(0, 180, 180)})
            end
            if howlingWinds then
                deck.takeObject({guid = "8c4778", position = position, rotation = Vector(0, 180, 180)})
            end
            if electricFog then
                deck.takeObject({guid = "4ad92f", position = position, rotation = Vector(0, 180, 180)})
            end
            pathBox.putObject(deck)
        end
    end

    Wait.time(function()
        Global.call("onTravelCallback")
        local hits = Physics.cast({
            origin = sharedBoard.positionToWorld(snaps[pathIndex].position) + Vector(0, -0.01, 0),
            direction = Vector(0, 1, 0),
            type = 1,
            max_distance = 1,
        })
        for _, hit in pairs(hits) do
            if hit.hit_object.hasTag("Path") then
                hit.hit_object.setName("Path Deck")
                hit.hit_object.shuffle()
                break
            end
        end
    end, 1.5)
end

function OldGrowth(_, _, alt_click)
    manualConnection = "Old-Growth"
end
function MountainPass(_, _, alt_click)
    manualConnection = "Mountain Pass"
end
function Woods(_, _, alt_click)
    manualConnection = "Woods"
end
function Lakeshore(_, _, alt_click)
    manualConnection = "Lakeshore"
end
function Grassland(_, _, alt_click)
    manualConnection = "Grassland"
end
function Ravine(_, _, alt_click)
    manualConnection = "Ravine"
end
function River(_, _, alt_click)
    manualConnection = "River"
end
function AncientRuins(_, _, alt_click)
    manualConnection = "Ancient Ruins"
end
function FloodedRuins(_, _, alt_click)
    manualConnection = "Flooded Ruins"
end
function DeepRoots(_, _, alt_click)
    manualConnection = "Deep Roots"
end
function FungalForest(_, _, alt_click)
    manualConnection = "Fungal Forest"
end
function CaveSystem(_, _, alt_click)
    manualConnection = "Cave System"
end
