-- ╔══════════════════════════════════════╗
-- ║       💕 LOVE METER 💕              ║
-- ║     CC: Tweaked Edition              ║
-- ╚══════════════════════════════════════╝

-- Konfigurasi warna
local bgColor = colors.black
local titleColor = colors.magenta
local textColor = colors.white
local heartColor = colors.red
local inputColor = colors.yellow
local resultColor = colors.pink
local barFullColor = colors.red
local barEmptyColor = colors.gray


-- Setup monitor atau terminal
local mon = peripheral.find("monitor")
local display = mon or term

if mon then
    mon.setTextScale(1)
end

-- Fungsi utilitas
local function centerText(text, y, color, bg)
    local w, h = display.getSize()
    local x = math.floor((w - #text) / 2) + 1
    if color then display.setTextColor(color) end
    if bg then display.setBackgroundColor(bg) end
    display.setCursorPos(x, y)
    display.write(text)
end

local function drawBox(x, y, w, h, color)
    display.setBackgroundColor(color or colors.gray)
    for i = 0, h - 1 do
        display.setCursorPos(x, y + i)
        display.write(string.rep(" ", w))
    end
end

local function clearScreen()
    display.setBackgroundColor(bgColor)
    display.clear()
end

-- Fungsi hitung love percentage (berdasarkan nama)
local function calculateLove(name1, name2)
    -- Gabungkan kedua nama
    local combined = string.lower(name1 .. name2)

    -- Hitung seed dari karakter
    local seed = 0
    for i = 1, #combined do
        seed = seed + string.byte(combined, i) * (i * 7)
    end

    -- Tambahkan interaksi antar huruf
    local n1 = string.lower(name1)
    local n2 = string.lower(name2)

    local interaction = 0
    for i = 1, #n1 do
        for j = 1, #n2 do
            interaction = interaction + (string.byte(n1, i) * string.byte(n2, j))
        end
    end

    -- Hitung huruf "LOVES" dalam kedua nama
    local lovesCount = 0
    local lovesLetters = "loves"
    local combinedLower = string.lower(name1 .. name2)
    for i = 1, #lovesLetters do
        local letter = string.sub(lovesLetters, i, i)
        for j = 1, #combinedLower do
            if string.sub(combinedLower, j, j) == letter then
                lovesCount = lovesCount + 1
            end
        end
    end

    -- Kombinasikan semua faktor
    local result = ((seed + interaction + (lovesCount * 13)) % 101)

    -- Pastikan hasil selalu sama untuk pasangan yang sama
    return result
end

-- Fungsi mendapatkan pesan berdasarkan persentase
local function getLoveMessage(percentage)
    if percentage >= 90 then
        return {
            "SOULMATES! Pasangan sempurna!",
            "Kalian ditakdirkan bersama!",
            "<3 <3 <3 <3 <3"
        }
    elseif percentage >= 75 then
        return {
            "Cinta yang sangat kuat!",
            "Kalian sangat cocok!",
            "<3 <3 <3 <3"
        }
    elseif percentage >= 60 then
        return {
            "Ada chemistry yang bagus!",
            "Hubungan yang menjanjikan!",
            "<3 <3 <3"
        }
    elseif percentage >= 40 then
        return {
            "Lumayan cocok!",
            "Butuh usaha lebih~",
            "<3 <3"
        }
    elseif percentage >= 20 then
        return {
            "Hmm.. agak susah nih..",
            "Mungkin coba PDKT lagi?",
            "<3"
        }
    else
        return {
            "Waduh.. kayaknya nggak cocok",
            "Cari yang lain aja ya..",
            "</3"
        }
    end
end

-- Fungsi gambar hati ASCII
local function drawHeart(y)
    local heart = {
        "  **   **  ",
        " **** **** ",
        " ********* ",
        "  *******  ",
        "   *****   ",
        "    ***    ",
        "     *     ",
    }

    for i, line in ipairs(heart) do
        local w = display.getSize()
        local x = math.floor((w - #line) / 2) + 1
        display.setCursorPos(x, y + i - 1)
        for j = 1, #line do
            local ch = string.sub(line, j, j)
            if ch == "*" then
                display.setTextColor(heartColor)
                display.setBackgroundColor(bgColor)
                display.write("\7") -- karakter hati/bulat
            else
                display.setTextColor(bgColor)
                display.setBackgroundColor(bgColor)
                display.write(" ")
            end
        end
    end
end

-- Fungsi gambar progress bar cinta
local function drawLoveBar(y, percentage)
    local w = display.getSize()
    local barWidth = w - 10
    local filled = math.floor(barWidth * percentage / 100)
    local empty = barWidth - filled

    display.setCursorPos(4, y)
    display.setTextColor(colors.white)
    display.setBackgroundColor(bgColor)
    display.write("[")

    display.setBackgroundColor(barFullColor)
    display.setTextColor(colors.white)
    display.write(string.rep(" ", filled))

    display.setBackgroundColor(barEmptyColor)
    display.write(string.rep(" ", empty))

    display.setBackgroundColor(bgColor)
    display.setTextColor(colors.white)
    display.write("]")
end

-- Animasi loading hati
local function animateLoading()
    local w, h = display.getSize()
    local frames = {
        "Menghitung cinta.",
        "Menghitung cinta..",
        "Menghitung cinta...",
        "Menganalisis hati.",
        "Menganalisis hati..",
        "Menganalisis hati...",
        "Mencocokkan jiwa.",
        "Mencocokkan jiwa..",
        "Mencocokkan jiwa...",
    }

    local midY = math.floor(h / 2)

    for i, frame in ipairs(frames) do
        clearScreen()
        centerText(frame, midY, colors.pink, bgColor)

        -- Animasi hati kecil
        local hearts = ""
        for j = 1, (i % 5) + 1 do
            hearts = hearts .. " <3"
        end
        centerText(hearts, midY + 2, heartColor, bgColor)

        sleep(0.3)
    end
end

-- Animasi persentase naik
local function animatePercentage(targetPercent)
    local w, h = display.getSize()
    local midY = math.floor(h / 2)

    for p = 0, targetPercent, 2 do
        clearScreen()

        centerText("~ HASIL LOVE METER ~", 2, titleColor, bgColor)

        -- Tampilkan persentase besar
        local percentText = tostring(p) .. "%"
        centerText(percentText, midY - 1, resultColor, bgColor)

        -- Progress bar
        drawLoveBar(midY + 1, p)

        sleep(0.02)
    end
end

-- Fungsi tampilkan title screen
local function showTitleScreen()
    clearScreen()

    local w, h = display.getSize()

    -- Gambar hati
    drawHeart(2)

    -- Title
    centerText("=== LOVE METER ===", 10, titleColor, bgColor)
    centerText("CC: Tweaked Edition", 11, colors.lightGray, bgColor)

    centerText("Ukur kecocokan cintamu!", 13, textColor, bgColor)

    centerText("[Tekan ENTER untuk mulai]", h - 1, inputColor, bgColor)

    -- Tunggu input
    while true do
        local event, key = os.pullEvent("key")
        if key == keys.enter then
            break
        end
    end
end

-- Fungsi tampilkan hasil
local function showResult(name1, name2, percentage)
    local w, h = display.getSize()
    local messages = getLoveMessage(percentage)

    clearScreen()

    -- Header
    centerText("+--------------------------+", 1, heartColor, bgColor)
    centerText("|    HASIL LOVE METER      |", 2, heartColor, bgColor)
    centerText("+--------------------------+", 3, heartColor, bgColor)

    -- Nama pasangan
    local coupleText = name1 .. "  <3  " .. name2
    centerText(coupleText, 5, inputColor, bgColor)

    -- Gambar hati kecil
    drawHeart(7)

    -- Persentase
    local percentText = "[ " .. tostring(percentage) .. "% ]"
    centerText(percentText, 14, resultColor, bgColor)

    -- Love bar
    drawLoveBar(16, percentage)

    -- Pesan
    local msgY = 18
    for i, msg in ipairs(messages) do
        local color = colors.white
        if i == #messages then color = heartColor end
        centerText(msg, msgY + i - 1, color, bgColor)
    end

    -- Rating bintang
    local stars = ""
    local starCount = math.floor(percentage / 20)
    for i = 1, 5 do
        if i <= starCount then
            stars = stars .. " * "
        else
            stars = stars .. " . "
        end
    end
    centerText(stars, msgY + #messages + 1, colors.yellow, bgColor)

    -- Footer
    centerText("[R] Ulang  [Q] Keluar", h - 1, colors.lightGray, bgColor)

    -- Tunggu input
    while true do
        local event, key = os.pullEvent("key")
        if key == keys.r then
            return "restart"
        elseif key == keys.q then
            return "quit"
        end
    end
end

-- Fungsi input nama
local function getInput()
    clearScreen()

    local w, h = display.getSize()

    centerText("=== LOVE METER ===", 2, titleColor, bgColor)
    drawHeart(4)

    -- Input nama pertama
    display.setCursorPos(3, 12)
    display.setTextColor(textColor)
    display.setBackgroundColor(bgColor)
    display.write("Nama pertama: ")
    display.setTextColor(inputColor)

    display.setCursorPos(3, 13)
    display.setBackgroundColor(colors.gray)
    display.write(string.rep(" ", w - 5))
    display.setCursorPos(4, 13)
    display.setTextColor(colors.yellow)

    local name1 = read()

    if not name1 or #name1 == 0 then
        return nil, nil
    end

    -- Input nama kedua
    display.setCursorPos(3, 15)
    display.setTextColor(textColor)
    display.setBackgroundColor(bgColor)
    display.write("Nama kedua: ")

    display.setCursorPos(3, 16)
    display.setBackgroundColor(colors.gray)
    display.write(string.rep(" ", w - 5))
    display.setCursorPos(4, 16)
    display.setTextColor(colors.yellow)

    local name2 = read()

    if not name2 or #name2 == 0 then
        return nil, nil
    end

    return name1, name2
end

-- ╔══════════════════════════════════════╗
-- ║          MAIN PROGRAM               ║
-- ╚══════════════════════════════════════╝

local function main()
    -- Setup terminal
    if display.isColor and display.isColor() then
        -- Advanced computer - gunakan warna penuh
    else
        -- Basic computer - sesuaikan warna
        titleColor = colors.white
        textColor = colors.white
        heartColor = colors.white
        inputColor = colors.white
        resultColor = colors.white
        barFullColor = colors.white
        barEmptyColor = colors.gray
    end

    -- Title screen
    showTitleScreen()

    -- Main loop
    while true do
        -- Ambil input
        local name1, name2 = getInput()

        if not name1 or not name2 then
            clearScreen()
            centerText("Input tidak valid!", 5, colors.red, bgColor)
            centerText("Nama tidak boleh kosong.", 7, textColor, bgColor)
            sleep(2)
        else
            -- Animasi loading
            animateLoading()

            -- Hitung love percentage
            local percentage = calculateLove(name1, name2)

            -- Animasi persentase naik
            animatePercentage(percentage)
            sleep(0.5)

            -- Tampilkan hasil lengkap
            local action = showResult(name1, name2, percentage)

            if action == "quit" then
                clearScreen()
                centerText("Terima kasih!", 3, titleColor, bgColor)
                centerText("Semoga cintamu berhasil!", 5, heartColor, bgColor)
                centerText("<3 <3 <3", 7, heartColor, bgColor)
                sleep(2)
                clearScreen()
                break
            end
            -- Jika "restart", loop akan mengulang
        end
    end
end

-- Jalankan program
main()
