$files = @("index.html", "about.html", "contact.html", "services.html", "transformations.html")

$newNav = @"
<!-- TopNavBar -->
<nav class="fixed top-0 w-full z-50 bg-slate-50/80 dark:bg-slate-950/80 backdrop-blur-xl">
<div class="flex justify-between items-center w-full px-8 py-4 max-w-screen-2xl mx-auto">
<div class="text-2xl font-black tracking-tighter text-blue-900 dark:text-white uppercase"><img alt="Eagle Concrete Coatings Logo" class="h-10 md:h-12 w-auto object-contain" src="https://lh3.googleusercontent.com/aida-public/AB6AXuD8TYFL1TB3mdyVgEkFYaKd_7IAxDtPoiRX2oKPP7KTNjc-W2tI1GJigUpnTthQ1GI7bLdzisIT6_vLx3r_cnfK_SGn0vM-j6UvO0PHJaAjpbAS_gmT0P1VRXOHnQbDfgXF5Qay1J4aeH2DOC90f_oAly6Q5FAgM-hrNNWTHui13SjNpYeP7LtMWkqSGzATeaRb34CgjNr6T_R2_TgHeuMQVyMzOxCfh2oufP-pVpi7mZK2lWfIgWxkEguJ-jJRQvwdJELzLRzMbw"/></div>
<div class="hidden md:flex gap-8 items-center">
<a class="text-blue-900 dark:text-white pb-1 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 hover:border-b-4 hover:border-red-700 transition-colors duration-300" href="index.html">Home</a>
<a class="text-blue-900/60 dark:text-slate-400 pb-1 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 hover:border-b-4 hover:border-red-700 transition-colors duration-300" href="about.html">About</a>
<a class="text-blue-900/60 dark:text-slate-400 pb-1 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 hover:border-b-4 hover:border-red-700 transition-colors duration-300" href="services.html">Services</a>
<a class="text-blue-900/60 dark:text-slate-400 pb-1 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 hover:border-b-4 hover:border-red-700 transition-colors duration-300" href="transformations.html">Transformations</a>
<a class="text-blue-900/60 dark:text-slate-400 pb-1 font-inter tracking-tight font-extrabold uppercase hover:text-red-600 hover:border-b-4 hover:border-red-700 transition-colors duration-300" href="contact.html">Contact</a>
</div>
<button class="hidden md:block bg-secondary text-on-secondary px-6 py-2.5 rounded-lg font-bold hover:bg-red-700 transition-all scale-95 active:opacity-80 duration-200">
                Get a Free Estimate
            </button>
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
<button class="bg-secondary text-on-secondary w-full py-2.5 rounded-lg font-bold hover:bg-red-700 transition-all duration-200 mt-2">
                Get a Free Estimate
            </button>
</div>
</nav>
"@

$scriptToAdd = @"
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
</body>
"@

foreach ($file in $files) {
    if (Test-Path $file) {
        $content = Get-Content -Raw -Path $file
        # Remove trailing BOM/newlines getting duplicated? Get-Content -Raw preserves.
        $content = [regex]::Replace($content, '(?s)<!-- TopNavBar -->.*?</nav>', $newNav)
        
        # Simple check so we don't duplicate the script
        if (-not $content.Contains("mobile-menu-btn")) {
            $content = $content.Replace("</body>", $scriptToAdd)
        } else {
            # Still need to inject JS if the replacing logic stripped it or it was absent
            if (-not $content.Contains("document.getElementById('mobile-menu-btn')")) {
                $content = $content.Replace("</body>", $scriptToAdd)
            }
        }
        
        # Remove any BOM that set-content adds accidentally by using UTF8NoBOM via IO.File
        [System.IO.File]::WriteAllText((Join-Path (Get-Location) $file), $content, [System.Text.Encoding]::UTF8)
        Write-Host "Updated $file"
    } else {
        Write-Host "File not found: $file"
    }
}
