Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57963606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 15:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q4ts00Vh;
	dkim=pass (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=SUhmhVBJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R+zT5XiK9UP4ZPkN1lYEUGBPLaU5TREVKUgRL5KYxeg=; b=q4ts00Vh6ysArt
	A17y0hPgYpQh56zpR2hrHxCTFM3LyaHBXeBlLwHRpEVpsXJuR/SGxQH9gDAPmrn76KRcWUGROiILD
	DlAevmYc4NCrKgGYxStNxO1ygM8qpAhIBDU2XzCQFOtNKJ8z9MXUG9GXxz3a/WQxR9Yn2s/ZULNM4
	0L4pLTQA/5iWrnYcdNtM+S3EAgpqzuDbg9pRRUTDjMn2yJoKQ7om0NApM2++btxvBkjegaUGd6j8P
	MixBykRTgAvLd3m9SEDc1vk3opMNXYV7zYYDjO3/o/Jzv6dJWlZv6R0OWSYYuSNMUe5TilRxoSzcN
	0eamoTX4HTDPjGSHeRrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrSo-00000002Zwa-22fl;
	Sat, 05 Dec 2026 15:14:14 +0000
Received: from out-68.mta0.migadu.com ([2001:41d0:1004:224b::44] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrSi-00000002ZsY-1eUm
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 15:14:12 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=PnmeG8LkZbt5908+ZjQkZaRtLl6ykonhnebdk6FlyuA=;
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483646; v=1; x=1797088446;
 b=SUhmhVBJLt2g+4yrLcVnviAsGF4xXGjiHzQISgS1WMCIkzjpvLbUoH+UzZyOIEjLVBZ8u6dy
 R8DkilauQAgvDkqFRXvVNhVviMkH9czo5dwuHwhHpx8FJLViBCGxQ6EvvqITebdcXyfqnjPb48R
 DMt89VeuzNPqN+yozZChigHWTjOi5zWtqTaLpyYfOtKk/gMugW4+Zy4PnMe3MUUUV9/F6i6Cf46
 r1I01fP0LjMe+NisxUQPVPDvAFrUhb4dxCZA3++eqLj2GUE9dmUPwoioap5vLeFaD+tc4bQzXsk
 xHYcaxiU+/ZwRiUYN3zAJGYA5uDNdFxZE+9+nIj7DLMew==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 7760e81f6771e227;
	Sat, 05 Dec 2026 15:14:05 +0000
X-Mizu-Trace-ID: 7760e81f6771e227
X-Migadu-Flow: FLOW_OUT
From: Zinan Zhou <zinan@mieulab.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Zinan Zhou <zinan@mieulab.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-phy@lists.infradead.org
Subject: [RFC PATCH v2 2/3] phy: amlogic: meson-hdmi-tx: add GXLX2 PHY data
Date: Sun,  6 Dec 2026 00:13:16 +0900
Message-ID: <20261205151317.4017910-3-zinan@mieulab.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205151317.4017910-1-zinan@mieulab.com>
References: <20261205151317.4017910-1-zinan@mieulab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_071408_720359_5B0C968C 
X-CRM114-Status: GOOD (  17.60  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HG680-LC vendor kernel uses GXL PHY settings on GXLX2 except for
CNTL0 in the 297 MHz rate bucket. Add the corresponding table and select
it for the GXLX2 HHI auxiliary device and the legacy DRM PHY lookup.

On the HG680-LC, 2560x1440 at 74.97 Hz produced a visible desktop at
a 304.250 MHz pixel clock, exercising the GXLX2-specific table entry.
Video and stereo HDMI audio also worked at 1440p59.95 (241.5 MHz).

Assisted-by: Codex:gpt-5.6-sol
Assisted-by: Codex:gpt-6
Signed-off-by: Zinan Zhou <zinan@mieulab.com>
---
 drivers/phy/amlogic/Kconfig                |    2 +-
 drivers/phy/amlogic/phy-meson-hdmi-tx.c    |   26 ++++++++++++++++++++++++++
 drivers/soc/amlogic/Kconfig                |    2 +-
 drivers/soc/amlogic/meson-gx-hhi-sysctrl.c |    1 +
 include/linux/phy/phy-meson-hdmi-tx.h      |    1 +
 5 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
index d6f781812b4b671b6147b94e6c551ae1b652a02f..656afc81d739e7f46a598eded9adb99ae48e12f2 100644
--- a/drivers/phy/amlogic/Kconfig
+++ b/drivers/phy/amlogic/Kconfig
@@ -12,7 +12,7 @@ config PHY_MESON_HDMI_TX
 	select MFD_SYSCON
 	help
 	  Enable this to support the HDMI TX PHYs found in Meson8,
-	  Meson8b, Meson8m2, GXBB, GXL, GXM and G12A SoCs.
+	  Meson8b, Meson8m2, GXBB, GXL, GXLX2, GXM and G12A SoCs.
 	  If unsure, say N.
 
 config PHY_MESON8B_USB2
diff --git a/drivers/phy/amlogic/phy-meson-hdmi-tx.c b/drivers/phy/amlogic/phy-meson-hdmi-tx.c
index 66bf841411fd2783002899178c9fea10699b5879..2ac21cdd80be04671a82a79fc449e19506d8af93 100644
--- a/drivers/phy/amlogic/phy-meson-hdmi-tx.c
+++ b/drivers/phy/amlogic/phy-meson-hdmi-tx.c
@@ -104,6 +104,18 @@ static const struct meson_hdmi_phy_rate gxl_rates[] = {
 	{ 15900000,  0x33604142, 0x0016315b },
 };
 
+/* GXLX2 */
+static const struct meson_hdmi_phy_rate gxlx2_rates[] = {
+	/* 5.94Gbps, 3.7125Gbps */
+	{ 371250000, 0x333d3282, 0x2136315b },
+	/* 2.97Gbps */
+	{ 297000000, 0x33353382, 0x2036315b },
+	/* 1.485Gbps */
+	{ 148500000, 0x33303362, 0x2016315b },
+	/* 742.5Mbps, down to 159Mbps */
+	{ 15900000,  0x33604142, 0x0016315b },
+};
+
 /* G12A */
 static const struct meson_hdmi_phy_rate g12a_rates[] = {
 	/* 5.94Gbps, 3.7125Gbps */
@@ -146,6 +158,17 @@ static const struct meson_hdmi_phy_data gxl_data = {
 		    PHY_CNTL1_FIFO_WR_EN,
 };
 
+static const struct meson_hdmi_phy_data gxlx2_data = {
+	.rates = gxlx2_rates,
+	.num_rates = ARRAY_SIZE(gxlx2_rates),
+	.max_rate  = 600000000, /* HDMI 2.0 */
+	.has_cntl3 = true,
+	.cntl0_init = 0x0,
+	.cntl1_init = PHY_CNTL1_INIT,
+	.cntl1_en = PHY_CNTL1_CLOCK_EN | PHY_CNTL1_FIFO_EN |
+		    PHY_CNTL1_FIFO_WR_EN,
+};
+
 static const struct meson_hdmi_phy_data g12a_data = {
 	.rates = g12a_rates,
 	.num_rates = ARRAY_SIZE(g12a_rates),
@@ -323,6 +346,7 @@ struct phy *meson_hdmi_phy_create_legacy(struct device *dev,
 	static const struct meson_hdmi_phy_data *const soc_data[] = {
 		[MESON_HDMI_PHY_GXBB] = &gxbb_data,
 		[MESON_HDMI_PHY_GXL]  = &gxl_data,
+		[MESON_HDMI_PHY_GXLX2] = &gxlx2_data,
 		[MESON_HDMI_PHY_G12A] = &g12a_data,
 	};
 
@@ -362,6 +386,8 @@ static int meson_hdmi_phy_aux_probe(struct auxiliary_device *auxdev,
 static const struct auxiliary_device_id meson_hdmi_phy_aux_id_table[] = {
 	{ .name = "meson_gx_hhi_sysctrl.gxbb-hdmi-phy", .driver_data = (kernel_ulong_t)&gxbb_data },
 	{ .name = "meson_gx_hhi_sysctrl.gxl-hdmi-phy",  .driver_data = (kernel_ulong_t)&gxl_data },
+	{ .name = "meson_gx_hhi_sysctrl.gxlx2-hdmi-phy",
+	  .driver_data = (kernel_ulong_t)&gxlx2_data },
 	{ .name = "meson_gx_hhi_sysctrl.g12a-hdmi-phy", .driver_data = (kernel_ulong_t)&g12a_data },
 	{ /* sentinel */ }
 };
diff --git a/drivers/soc/amlogic/Kconfig b/drivers/soc/amlogic/Kconfig
index c0d05d92078be0734363523f684c2fd7676c0478..f8ef445a9e2b797884a8f4885d4bc0db9cb8d2a5 100644
--- a/drivers/soc/amlogic/Kconfig
+++ b/drivers/soc/amlogic/Kconfig
@@ -45,7 +45,7 @@ config MESON_GX_HHI_SYSCTRL
 	select GENERIC_PHY
 	help
 	  Say yes to enable the HHI system controller driver for
-	  Amlogic Meson GXBB, GXL, GXM and G12 SoCs. It registers
+	  Amlogic Meson GXBB, GXL, GXLX2, GXM and G12 SoCs. It registers
 	  the system controller as the provider of the internal
 	  HDMI TX PHY.
 
diff --git a/drivers/soc/amlogic/meson-gx-hhi-sysctrl.c b/drivers/soc/amlogic/meson-gx-hhi-sysctrl.c
index d4ef41e422a27e7b35aca9d4b69eab6f13f99a0d..f7bf7df0e773a15e6cd1b677ec1f931cd2ca5c0a 100644
--- a/drivers/soc/amlogic/meson-gx-hhi-sysctrl.c
+++ b/drivers/soc/amlogic/meson-gx-hhi-sysctrl.c
@@ -39,6 +39,7 @@ static int meson_gx_hhi_sysctrl_probe(struct platform_device *pdev)
 static const struct of_device_id meson_gx_hhi_sysctrl_of_match[] = {
 	{ .compatible = "amlogic,meson-gxbb-hhi-sysctrl", .data = "gxbb-hdmi-phy" },
 	{ .compatible = "amlogic,meson-gxl-hhi-sysctrl",  .data = "gxl-hdmi-phy" },
+	{ .compatible = "amlogic,meson-gxlx2-hhi-sysctrl", .data = "gxlx2-hdmi-phy" },
 	{ .compatible = "amlogic,meson-g12a-hhi-sysctrl", .data = "g12a-hdmi-phy" },
 	{ /* sentinel */ }
 };
diff --git a/include/linux/phy/phy-meson-hdmi-tx.h b/include/linux/phy/phy-meson-hdmi-tx.h
index fe76a5f7efdb29e39abf63356d40d6f6ede55da1..ea3d2461224a94e30bac67e910765c0765f011f6 100644
--- a/include/linux/phy/phy-meson-hdmi-tx.h
+++ b/include/linux/phy/phy-meson-hdmi-tx.h
@@ -9,6 +9,7 @@ enum meson_hdmi_phy_soc {
 	MESON_HDMI_PHY_GXBB,
 	MESON_HDMI_PHY_GXL,	/* GXL and GXM */
 	MESON_HDMI_PHY_G12A,
+	MESON_HDMI_PHY_GXLX2,
 };
 
 /* DEPRECATED: compat for DTs without "phys" on the HDMI TX node */


