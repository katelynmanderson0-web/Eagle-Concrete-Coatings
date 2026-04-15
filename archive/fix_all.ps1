$localLogo = "Eagle Concrete Logo.jpg"

# ============================================================
# STANDARDIZED NAV BLOCK (used on ALL pages)
# ============================================================
$standardNav = @"
<!-- TopNavBar -->
<nav class="fixed top-0 w-full z-50 bg-slate-50/80 dark:bg-slate-950/80 backdrop-blur-xl">
<div class="flex justify-between items-center w-full px-8 py-4 max-w-screen-2xl mx-auto">
<div class="text-2xl font-black tracking-tighter text-blue-900 dark:text-white uppercase"><a href="index.html"><img alt="Eagle Concrete Coatings Logo" class="h-10 md:h-12 w-auto object-contain" src="$localLogo"/></a></div>
<div class="hidden md:flex gap-8 items-center">
<a class="text-blue-900/60 dark:text-slate-400 pb-1 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 hover:border-b-4 hover:border-red-700 transition-colors duration-300" href="index.html">Home</a>
<a class="text-blue-900/60 dark:text-slate-400 pb-1 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 hover:border-b-4 hover:border-red-700 transition-colors duration-300" href="about.html">About</a>
<a class="text-blue-900/60 dark:text-slate-400 pb-1 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 hover:border-b-4 hover:border-red-700 transition-colors duration-300" href="services.html">Services</a>
<a class="text-blue-900/60 dark:text-slate-400 pb-1 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 hover:border-b-4 hover:border-red-700 transition-colors duration-300" href="transformations.html">Transformations</a>
<a class="text-blue-900/60 dark:text-slate-400 pb-1 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 hover:border-b-4 hover:border-red-700 transition-colors duration-300" href="contact.html">Contact</a>
</div>
<a href="contact.html" class="hidden md:block"><button class="bg-secondary text-on-secondary px-6 py-2.5 rounded-lg font-bold hover:bg-red-700 transition-all scale-95 active:opacity-80 duration-200">
                Get a Free Estimate
            </button></a>
<div class="md:hidden">
<button id="mobile-menu-btn" class="material-symbols-outlined text-primary text-3xl focus:outline-none bg-transparent border-0 p-0 m-0 cursor-pointer">menu</button>
</div>
</div>
<!-- Mobile Menu Display -->
<div id="mobile-menu" class="hidden md:hidden bg-slate-50 dark:bg-slate-950 w-full px-8 py-4 flex flex-col gap-4 border-t border-slate-200 dark:border-slate-800 shadow-lg">
<a class="text-blue-900 dark:text-white font-inter tracking-tight font-extrabold uppercase" href="index.html">Home</a>
<a class="text-blue-900/60 dark:text-slate-400 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 transition-colors duration-300" href="about.html">About</a>
<a class="text-blue-900/60 dark:text-slate-400 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 transition-colors duration-300" href="services.html">Services</a>
<a class="text-blue-900/60 dark:text-slate-400 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 transition-colors duration-300" href="transformations.html">Transformations</a>
<a class="text-blue-900/60 dark:text-slate-400 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 transition-colors duration-300" href="contact.html">Contact</a>
<a href="contact.html"><button class="bg-secondary text-on-secondary w-full py-2.5 rounded-lg font-bold hover:bg-red-700 transition-all duration-200 mt-2">
                Get a Free Estimate
            </button></a>
</div>
</nav>
"@

$mobileScript = @"
<script>
    document.addEventListener('DOMContentLoaded', () => {
        const btn = document.getElementById('mobile-menu-btn');
        const menu = document.getElementById('mobile-menu');
        if(btn && menu) {
            btn.addEventListener('click', () => {
                menu.classList.toggle('hidden');
                menu.classList.toggle('flex');
            });
        }
    });
</script>
"@

$files = @("index.html", "about.html", "contact.html", "services.html", "transformations.html")

foreach ($file in $files) {
    if (-not (Test-Path $file)) {
        Write-Host "SKIP: $file not found"
        continue
    }
    
    $content = Get-Content -Raw -Path $file
    
    # ============================================================
    # 1. Replace ALL nav blocks (match various comment markers)
    # ============================================================
    $content = [regex]::Replace($content, '(?s)<!-- TopNavBar -->.*?</nav>', $standardNav)
    $content = [regex]::Replace($content, '(?s)<!-- Top Navigation Shell -->.*?</nav>', $standardNav)
    $content = [regex]::Replace($content, '(?s)<!-- Top Navigation Bar -->.*?</nav>', $standardNav)
    
    # ============================================================
    # 2. Replace ONLY logo images (alt text contains "Logo" or "EAGLE CONCRETE")
    #    This uses a targeted regex that matches <img> tags with logo alt text
    # ============================================================
    # Match img tags with alt containing "Logo" - replace only their src
    $content = [regex]::Replace($content, '(<img\s+[^>]*alt="[^"]*[Ll]ogo[^"]*"[^>]*src=")https://lh3\.googleusercontent\.com/[^"]+(")', "`${1}$localLogo`${2}")
    # Match img tags where alt comes after src (reverse order)
    $content = [regex]::Replace($content, '(<img\s+[^>]*src=")https://lh3\.googleusercontent\.com/[^"]+("[^>]*alt="[^"]*[Ll]ogo[^"]*")', "`${1}$localLogo`${2}")
    # Match the EAGLE CONCRETE COATINGS alt text (transformations page)
    $content = [regex]::Replace($content, '(<img\s+[^>]*alt="EAGLE CONCRETE COATINGS"[^>]*src=")https://lh3\.googleusercontent\.com/[^"]+(")', "`${1}$localLogo`${2}")
    $content = [regex]::Replace($content, '(<img\s+[^>]*src=")https://lh3\.googleusercontent\.com/[^"]+("[^>]*alt="EAGLE CONCRETE COATINGS")', "`${1}$localLogo`${2}")
    
    # ============================================================
    # 3. Fix corrupted copyright: Â© -> ©
    # ============================================================
    $content = $content.Replace("Â©", "©")
    
    # ============================================================
    # 4. Fix footer nav links (href="#" -> real pages)
    # ============================================================
    $content = [regex]::Replace($content, '(href=")#("\s*>Home)', '${1}index.html${2}')
    $content = [regex]::Replace($content, '(href=")#("\s*>About)', '${1}about.html${2}')
    $content = [regex]::Replace($content, '(href=")#("\s*>Services)', '${1}services.html${2}')
    $content = [regex]::Replace($content, '(href=")#("\s*>Transformations)', '${1}transformations.html${2}')
    $content = [regex]::Replace($content, '(href=")#("\s*>Contact)', '${1}contact.html${2}')
    
    # ============================================================
    # 5. Ensure mobile JS script exists
    # ============================================================
    if (-not $content.Contains("document.getElementById('mobile-menu-btn')")) {
        $content = $content.Replace("</body>", "$mobileScript`n</body>")
    }
    
    # ============================================================
    # FILE-SPECIFIC FIXES
    # ============================================================
    
    if ($file -eq "index.html") {
        # Fix "Learn more" dead link
        $content = $content.Replace('href="#">Learn more about our process', 'href="services.html">Learn more about our process')
    }
    
    if ($file -eq "about.html") {
        # Duluth -> Minnesota (content only)
        $content = $content.Replace("DULUTH.", "MINNESOTA.")
        $content = $content.Replace("Duluth's premier", "Minnesota's premier")
        $content = $content.Replace("Duluth, MN", "Minnesota")
        $content = $content.Replace("climate of Duluth, MN", "climate of Minnesota")
        $content = $content.Replace("climate of Duluth", "climate of Minnesota")
        $content = $content.Replace("Duluth's most", "Minnesota's most")
        $content = $content.Replace("Serving Duluth", "Serving Minnesota")
    }
    
    if ($file -eq "services.html") {
        # Remove duplicate Material Symbols stylesheet (second occurrence only)
        $dupLink = '<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>'
        $firstIdx = $content.IndexOf($dupLink)
        if ($firstIdx -ge 0) {
            $secondIdx = $content.IndexOf($dupLink, $firstIdx + $dupLink.Length)
            if ($secondIdx -ge 0) {
                $content = $content.Remove($secondIdx, $dupLink.Length)
                # Clean up leftover empty line
                $content = $content.Replace("`n`n`n", "`n`n")
            }
        }
        
        # Add missing <title>
        if (-not $content.Contains("<title>")) {
            $content = $content.Replace("<script src=`"https://cdn.tailwindcss.com", "<title>Services | Eagle Concrete Coatings</title>`n<script src=`"https://cdn.tailwindcss.com")
        }
        
        # Remove duplicate logo in footer
        $content = [regex]::Replace($content, '<a class="block" href="[^"]*"><img alt="Eagle Concrete Coatings Logo"[^/]*/></a>', '')
    }
    
    if ($file -eq "transformations.html") {
        # Remove duplicate Material Symbols stylesheet
        $dupLink = '<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>'
        $firstIdx = $content.IndexOf($dupLink)
        if ($firstIdx -ge 0) {
            $secondIdx = $content.IndexOf($dupLink, $firstIdx + $dupLink.Length)
            if ($secondIdx -ge 0) {
                $content = $content.Remove($secondIdx, $dupLink.Length)
                $content = $content.Replace("`n`n`n", "`n`n")
            }
        }
        
        # Add missing <title>
        if (-not $content.Contains("<title>")) {
            $content = $content.Replace("<script src=`"https://cdn.tailwindcss.com", "<title>Transformations | Eagle Concrete Coatings</title>`n<script src=`"https://cdn.tailwindcss.com")
        }
    }
    
    # Write file (UTF-8 without BOM)
    $utf8NoBom = New-Object System.Text.UTF8Encoding $false
    [System.IO.File]::WriteAllText((Join-Path (Get-Location) $file), $content, $utf8NoBom)
    Write-Host "FIXED: $file"
}

Write-Host "`nAll files updated successfully!"
