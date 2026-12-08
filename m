Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D96D606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r4s7O9K1;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=EGvV6nJk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TqC4raoTMunBh2qmbjIF0zipJQTgAINXCiVhe2s+FIc=; b=r4s7O9K1ILStCQ2pO8Dxx2QVn8
	qYArRxcCkzdmhFv7uYgF+8gr1mE9SwjJxkm8nSdHtr/eTylg8rKlr3odN3ctUtYNKJEr0XfJdtZwr
	d2cqdk1FVXscE1xXVDXKlTK4phVsztKdR5nWSk3gcaNFoG7C21ElPE4qbPT699LCr6hCo/Bil6z/8
	wWdBq2dlm38zo14qOj+vnFuz+4dNmrYTFiATtFrOy1PZOeErBVovZWs1luKO+O826RFMe1bZ76Hw8
	6tVH9jCPwvS0pHh5Ler4i0dk7xYIp++XE0xql+rMqmm96h75K8ia3xmRhWykekpGpqGcHdlb2ty2I
	XKGidjuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaw5S-00000009DRw-0EcW;
	Tue, 08 Dec 2026 14:22:34 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaw5I-00000009DPx-3rTI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:22:32 +0000
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id B7A2920EA7;
	Tue,  8 Dec 2026 15:22:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796739738;
	bh=TqC4raoTMunBh2qmbjIF0zipJQTgAINXCiVhe2s+FIc=; h=From:To:Subject;
	b=EGvV6nJkZohWFhvlYwSG+rIu0CZkr6Hc4w8UzErfK18sgJcwpE9FuluzkanxJFpYX
	 CKFCuXFOou/P5uRaWBmIUmMmji77WvSrWFwVbVNE2+5joCeGu/yjyAAPMDyOTu33xn
	 +LBdkCSZouTVCNfqoRDjo49QEbERtAJIbQHJlicCUSg84gHWmP5fUT8Q7Cd7yYRE8s
	 yJDO6vaVPcciRT+rzK8URo9MOPz0bk4rHpuJEmQ783OJmCjkhkV2RcIqA6z/hbwSHU
	 gVjVvBHDG7mFp9ZjAR2zuBRGpkV7ryVfMIjpMVlGgb0wvvZK6NtIulyepJauKfRU5n
	 NbQdMnfSQKZVQ==
From: Francesco Dolcini <francesco@dolcini.it>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-mmc@vger.kernel.org,
	imx@lists.linux.dev,
	s32@nxp.com,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	Luke Wang <ziniu.wang_1@nxp.com>
Subject: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus width validation"
Date: Tue,  8 Dec 2026 15:21:57 +0100
Message-ID: <20261208142201.19467-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_062225_875827_24BBD011 
X-CRM114-Status: UNSURE (   8.81  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

This reverts commit 5cfc804ba9d30322288cdb7ffc42d8c851dc6439.

The removed check was not a duplicate of mmc_validate_host_caps(). The
driver sets MMC_CAP2_HS400 and MMC_CAP2_HS400_ES from the SoC data on
every usdhc instance, and the check silently dropped them when the board
has no 8-bit bus. Without it, every 4-bit host that does not set no-mmc,
SD card slots included, now logs:

  sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit bus

Fixes: 5cfc804ba9d3 ("mmc: sdhci-esdhc-imx: remove duplicate HS400 bus width validation")
Cc: stable@vger.kernel.org
Cc: Luke Wang <ziniu.wang_1@nxp.com>
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 drivers/mmc/host/sdhci-esdhc-imx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mmc/host/sdhci-esdhc-imx.c b/drivers/mmc/host/sdhci-esdhc-imx.c
index e972de42b444..a2bc22a7eb23 100644
--- a/drivers/mmc/host/sdhci-esdhc-imx.c
+++ b/drivers/mmc/host/sdhci-esdhc-imx.c
@@ -1866,6 +1866,10 @@ sdhci_esdhc_imx_probe_dt(struct platform_device *pdev,
 
 	sdhci_get_property(pdev);
 
+	/* HS400/HS400ES require 8 bit bus */
+	if (!(host->mmc->caps & MMC_CAP_8_BIT_DATA))
+		host->mmc->caps2 &= ~(MMC_CAP2_HS400 | MMC_CAP2_HS400_ES);
+
 	if (mmc_gpio_get_cd(host->mmc) >= 0)
 		host->quirks &= ~SDHCI_QUIRK_BROKEN_CARD_DETECTION;
 
-- 
2.47.3


