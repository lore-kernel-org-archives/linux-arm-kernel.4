Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84374606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 14:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T4DbPjsO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/BZEtmm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=; b=T4DbPjsOHA8OHdItSaVEb0Y5vi
	QzSiE0qYxCdrI3ul4mFi7x/W4Khf4VgTUCtNSMR6TBkaHW7r3EIt3H7/23C5JH0+IzsKcGOtToHql
	93Yz4xS3uwWeOWNR49YoAxuLEd1oP8JE4t8iSTLI1YSkYQmuoJZDK3homeTj/5H7vGHgS1/JbFc/D
	kuLO9YxKmAhrclclJ1lzvFWZvvPSgSxVgo9wsqhoQoKxCmP8XC87mA+EL8D8mwp7bMKGLmy+xgUS1
	x+99r/nB/H9LjOWoBeszs9iwHoOnvPmjEJRXj494LfpUbKKDPXqe70og78+EwaVPOIb1QD68SrJPi
	7TkIh7DQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdppl-0000000E0x4-3RSE;
	Wed, 16 Dec 2026 14:18:21 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdppj-0000000E0wh-18JG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 14:18:21 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4a358881793so1266029f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 06:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430697; x=1798035497; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=;
        b=M/BZEtmmOZXUMJouNMx3/QK2T6njfi9bilEnCadJobv6aeJ9q5ET3NBjsHxkDFDuEr
         /lypvYpy7yQJIA2ARLqmRToArN8asz1FIBafobtA6tbAW4MTW4V8rfJ1oSAj+u+eNB79
         r+PK80wdEpkFqRW+FuXEFdppfiACPpd1zyIyplaw3Sqq6loEoRqtzvW8a7RV0Z+0JP3N
         nRS+bAqV4ZYYHRIcLKDz2Cf20SKzaZnTi3tv7GLJzSetZG3zfxBL7UsXBGECsDZxPYQg
         WKVNboIs28QUiGhC4RXwhIUSjIahhrTKfN54lS/xq0Bg5E1fJLTCWS3AtfgVpheKCFca
         xRCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430697; x=1798035497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=;
        b=jOiB3yrPLbLB6Iekk63a2ucrNtvaQqcybtbVGrFvz8rTp41Kso8h/Ba/IvVqLksShb
         Elm0u8QZBwFdo5WSXtSlpqFNp0RF0JPp9ZM6hwJzVhAn/IIWvb7EPL5DamnSR8f8CNK5
         vCNdeFz/kiEOXClcRzrwlkRKQCnX1CzhiRqD2uGrKDNP63i2ozZ1BSl3l8TLBQ1rEHAx
         lsywnH6bPPS1vF1eIptZ58+Zf9B2TYCjV98zsKZI8uJxc9jK1TLDhvEa1CHem4P3EVBM
         j+wTQZMoA4mRI+lkDBmu4AMF/bS/g/c/zIrjGOrZZ7tQTQQtnPSups8USLWfi059CdjZ
         Opiw==
X-Forwarded-Encrypted: i=1; AL+hErHq7ZR38JqIUG59KKlg15625OfmqgaKb40EtfXp/M4v+R7FcdoFsNlxOwwTAXKFP7eONm10FF8i1WY7amB1Vk9B@lists.infradead.org
X-Gm-Message-State: AB4q+uFoObT9AHQMzZWdHVzJlWd4yBPo75zKK6VFRdF4ovbmHZOt+Y3W
	Rwa2FowXltAj/9byAf42i8TaksPlAXFLrjzho20kZEWtE5kVhshyveko
X-Gm-Gg: AZFdTZe41t8f4CyfLZX/NnelDSKY1K6FdjuXAFM4J6VxUZe0NJt4eZ18UNngsLS12jK
	8s/Jx1eXPRvo5SSj287JSe/MQZ0egDRuDpstYK1q/Jen1Sh4WCVQFMWwQd//xMPqDhm6danKQnO
	1eutuywopEgHxSOS6ZoVAcojFvfiOgFYpPuALrrQwpyARZc5DHMDbQFr5VGY1cxGFph/ZJZEOpi
	mutfEUiWC929Lj7dd1RxGiT8rXQh5+G20QuQUInQFZj3NDRl4dvQ/ZFx4eg7boHcgG4TKw4aOxU
	HNqXfN+uLfhscA+44pD2uH6c0IljdDVivbKFwX7LG9nAyFP3FFCdk39SaKMDZS/BF/czb5FVMM9
	8WeoPKtNb0g3B5RTqlMi1tWgf1WohqJPUG2w8LyXaCCC27EVo7jzToxH+igolPgillkgTV5Cp9S
	dlaEdqOiastCTYNMDb+mFOfVcrjAAcuyGhtK3G9ojBzUA+jDhhQDtwP9eHXXbP/Oi/gf9m+5roM
	LJEfXIt5r568wpYuby3x0iv/TaYRKN3bCzGri5t8fB+Pf8/mtv4FeEEYnSYKfEPd5H/i1Sle5US
	PKP9jHbbioEb40jYMkNSX7ohFWriM0CJZ93Pr4ok0F3O7BNDvvs4yQXy
X-Received: by 2002:a05:6000:29cd:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4ea5bb7e0fdmr3903740f8f.13.1797430696782;
        Wed, 16 Dec 2026 06:18:16 -0800 (PST)
Received: from vitor-21h1cto1ww ([2001:8a0:c4c6:f00:35f3:e36b:1495:eb04])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm6821509f8f.4.2026.12.16.06.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:18:15 -0800 (PST)
From: Vitor Soares <ivitro@gmail.com>
To: Liu Ying <victor.liu@nxp.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/bridge: imx93-mipi-dsi: Fix D-PHY PLL VCO divider
Date: Wed, 16 Dec 2026 14:18:06 +0000
Message-ID: <20261216141806.987056-2-ivitro@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_061819_710247_E3867318 
X-CRM114-Status: GOOD (  17.11  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vitor Soares <vitor.soares@toradex.com>

On a Toradex Lino iMX93 with the Toradex Capacitive Touch Display 7" DSI
(1024x600, 54 MHz pixel clock, 4 lanes), the panel shows no image and the
TI SN65DSI83 bridge on the display reports DSI sync errors:

  sn65dsi83 2-002c: Unexpected link status 0x80
  sn65dsi83 2-002c: reset the pipe
  sn65dsi83 2-002c: reset the pipe
  ...

The bridge error status stays at 0x81 (CHA_SYNCH_ERR, PLL_UNLOCK) and the
driver resets the pipe every second.

The driver computes M and N with Fvco_div = 8 / DIV_ROUND_UP(Fout, 80 MHz),
but the hardware divides by the Fvco_div that vco_cntl[5:4] selects from
vco_prop_map[]. The two disagree for lane rates of 160 < rate < 166,
320 < rate < 332 and 640 < rate < 662 Mbps, where the PLL then runs at
half the requested rate.

This mode requires a lane rate of 324 Mbps (54 MHz x 24 bpp / 4 lanes).
The driver programs M = 81, N = 6 for Fvco_div = 2, but vco_cntl = 0x27
selects Fvco_div = 4, so the lanes run at 162 Mbps.

Derive Fvco_div from the vco_cntl value that is programmed, so that M and
N always match the hardware divider. The Renesas R-Car DSI driver derives
the divider for R-Car V3U from vco_cntrl[5:4] in the same way. Lane rates
where the two dividers agree get the same M, N and divider as before.

Fixes: ce62f8ea7e3f ("drm/bridge: imx: Add i.MX93 MIPI DSI support")
Cc: stable@vger.kernel.org
Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
---
NXP fixed the same mismatch in their downstream i.MX93 D-PHY driver,
commit 473155e2a5ad ("LF-15978 phy: imx93-mipi-dphy: Fix MIPI DPHY Fout
for some frequencies"), which also takes the divider from vco_cntrl[5:4].
---
 drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c | 33 +++++++++++----------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c b/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
index 6453ea779606..82534fd25b86 100644
--- a/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
+++ b/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
@@ -76,7 +76,6 @@
 #define REF_CLK_RATE_MIN		MHZ(2)
 #define FOUT_MAX			MHZ(1250)
 #define FOUT_MIN			MHZ(40)
-#define FVCO_DIV_FACTOR			MHZ(80)
 
 #define MBPS(x)				((x) * 1000000UL)
 
@@ -89,6 +88,9 @@
 #define N_MAX				16U
 #define N_MIN				1U
 
+/* struct dphy_pll_vco_prop::vco_cntl[5:4]: VCO divider 1, 2, 4 or 8 */
+#define VCO_CNTL_FVCO_DIV_MASK		GENMASK(5, 4)
+
 struct imx93_dsi {
 	struct device *dev;
 	struct regmap *regmap;
@@ -216,6 +218,18 @@ static inline unsigned long data_rate_to_fout(unsigned long data_rate)
 	return data_rate / 2;
 }
 
+static u8 dphy_pll_get_vco(struct phy_configure_opts_mipi_dphy *dphy_opts)
+{
+	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vco_prop_map); i++)
+		if (fout <= vco_prop_map[i].max_fout)
+			return vco_prop_map[i].vco_cntl;
+
+	return 0;
+}
+
 static int
 dphy_pll_get_configure_from_opts(struct imx93_dsi *dsi,
 				 struct phy_configure_opts_mipi_dphy *dphy_opts,
@@ -243,8 +257,9 @@ dphy_pll_get_configure_from_opts(struct imx93_dsi *dsi,
 
 	/* DPHY Databook 3.3.6.1 Output Frequency */
 	/* Fout = Fvco / Fvco_div = (Fin * M) / (Fvco_div * N) */
-	/* Fvco_div could be 1/2/4/8 according to Fout range. */
-	fvco_div = 8UL / min(DIV_ROUND_UP(fout, FVCO_DIV_FACTOR), 8UL);
+	/* Fvco_div is selected by vco_cntl[5:4] from vco_prop_map[] */
+	fvco_div = 1 << FIELD_GET(VCO_CNTL_FVCO_DIV_MASK,
+				  dphy_pll_get_vco(dphy_opts));
 
 	/* limitation: 2MHz <= Fin / N <= 8MHz */
 	min_n = DIV_ROUND_UP_ULL((u64)fin, MHZ(8));
@@ -330,18 +345,6 @@ dphy_pll_get_hsfreqrange(struct phy_configure_opts_mipi_dphy *dphy_opts)
 	return 0;
 }
 
-static u8 dphy_pll_get_vco(struct phy_configure_opts_mipi_dphy *dphy_opts)
-{
-	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
-	int i;
-
-	for (i = 0; i < ARRAY_SIZE(vco_prop_map); i++)
-		if (fout <= vco_prop_map[i].max_fout)
-			return vco_prop_map[i].vco_cntl;
-
-	return 0;
-}
-
 static u8 dphy_pll_get_prop(struct phy_configure_opts_mipi_dphy *dphy_opts)
 {
 	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
-- 
2.53.0


