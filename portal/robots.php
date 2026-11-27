<?php
/*
 * SPDX-FileCopyrightText: 2026 Olav Seyfarth, Contributors <https://github.com/datenschutz-individuell/hinschg-meldekanal/blob/main/CONTRIBUTORS.md>
 * SPDX-License-Identifier: LicenseRef-hinschg-meldekanal
 */
// Served as /robots.txt (rewrite in hinweise-language.conf): points crawlers to the sitemap of this portal.
include_once(__DIR__."/common/helper.php");
header("Content-Type: text/plain; charset=utf-8");
echo "User-agent: *\nAllow: /\n\nSitemap: https://" . setting("Domain") . "/sitemap.xml\n";
