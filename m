Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D1A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 06:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IJ/rP2II;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=K/ROceAg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ekL2yPVak9C4uQtL/Po4fkEg6Zm/FjYQa4VEoplZ9tY=; b=IJ/rP2IIlDcodH1xS1T1iULHwc
	MfsrA6WHqw7TiZ0vXHaHStKetQRf+cInatpd9Y8kblb0K9Yf6YoV8/TROuo3fY6egJgMy5b7+zsbf
	FGvj9y9jbhVkTzgIcaxtL3Bsrld8tB4qbQIXLUkDlMmq/Ffmw2RNeoed2EZ5ZepUGnscj8PqL6jU0
	cdFz1RSKSr2yjdcNsK4ngHzwx90WJel0sSnslyBoMFGh3fa0yI5XyAb89HXX+CTGVnkF3yElG2sgN
	4xoNSuajqbbN5cmGJrHLsW4LLFt1uU5W3qZBjxWFxAK53q6ZXeyYf198Vc44yvGwVnhdxSIi6Fxps
	LSG52YiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdifh-0000000Cjyj-2KAu;
	Wed, 16 Dec 2026 06:39:29 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdife-0000000Cjx1-0bat
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 06:39:28 +0000
Received: from francesco-nb.. (93-40-95-40.ip38.fastwebnet.it [93.40.95.40])
	by mail11.truemail.it (Postfix) with ESMTPA id 421FD2030C;
	Wed, 16 Dec 2026 07:39:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797403160;
	bh=ekL2yPVak9C4uQtL/Po4fkEg6Zm/FjYQa4VEoplZ9tY=; h=From:To:Subject;
	b=K/ROceAgTc18mIMCaAdtNGvYNTkYS9T0XWXaTqWHU2ZnDln3mqwcAfTNgeaE3ERYN
	 nLwqQGEN8fSPyD8/escECGo8/OVjq1Yg8ZejQGpA0nVF34SxCcWw4R8zlysaaF3Gly
	 +LPZDG7cGsxgFZ1JFuCEobiuprQEasZ3KkMR5+Fxb2BLGDGkuVf1bG29kXqFI89Fcp
	 irZRnoGlLpVRCR0IVDxiEuY75a7gHU1LNYQ6FtG9DHAzAPcuKbgPfjf9A2uqorWnDR
	 YaWhyFcjBzOzCqkKAwNyvH1HyGLY0ItMqtp6WjHhSTRc8S+rBRzOTyZq95GXHnyRP0
	 t/2gmX0COVJFA==
From: Francesco Dolcini <francesco@dolcini.it>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-mmc@vger.kernel.org,
	Adrian Hunter <adrian.hunter@intel.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Luke Wang <ziniu.wang_1@nxp.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] mmc: core: Lower the HS400 bus width message to info level
Date: Wed, 16 Dec 2026 07:39:07 +0100
Message-ID: <20261216063909.19132-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_223927_075373_B08DB608 
X-CRM114-Status: GOOD (  10.60  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Since commit 5cfc804ba9d3 ("mmc: sdhci-esdhc-imx: remove duplicate HS400
bus width validation"), every 4-bit sdhci-esdhc-imx host on an
HS400-capable SoC that does not set no-mmc, SD card slots included, logs
at probe:

  sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit bus

The setup and the configuration are correct, and there is nothing a
user should or can do about it. Report it at info level.

Link: https://lore.kernel.org/all/CAPx+jO_c4m68kYAJASZq8mYiYLzpcLoxSgTHKPk8DcPSREukvg@mail.gmail.com/
Fixes: 5cfc804ba9d3 ("mmc: sdhci-esdhc-imx: remove duplicate HS400 bus width validation")
Cc: stable@vger.kernel.org
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
v2: lower the core message level instead of reverting 5cfc804ba9d3
v1: https://lore.kernel.org/all/20261208142201.19467-1-francesco@dolcini.it/
---
 drivers/mmc/core/host.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mmc/core/host.c b/drivers/mmc/core/host.c
index 177eed813af3..ef005f4a3557 100644
--- a/drivers/mmc/core/host.c
+++ b/drivers/mmc/core/host.c
@@ -631,7 +631,7 @@ static int mmc_validate_host_caps(struct mmc_host *host)
 	/* HS400 and HS400ES modes require 8-bit bus */
 	if (caps2 & (MMC_CAP2_HS400_ES | MMC_CAP2_HS400) &&
 	    !(caps & MMC_CAP_8_BIT_DATA) && !(caps2 & MMC_CAP2_NO_MMC)) {
-		dev_warn(dev, "drop HS400 support since no 8-bit bus\n");
+		dev_info(dev, "drop HS400 support since no 8-bit bus\n");
 		caps2 &= ~(MMC_CAP2_HS400_ES | MMC_CAP2_HS400);
 	}
 
-- 
2.47.3


