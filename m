Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2040606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LrlfdM1B;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=RK+UfFV1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u8r2j5dUnRRV1DHlboUPmSPRioK6fuwl/uotc7xvtNI=; b=LrlfdM1Bk/PZMHz65NxzKOsq2d
	YHcLKqDo/RDMoeuhiNaYhrQgRCkadS22crlobkeMP8r6slMDHy1iXOGjVORKFC+qnK8vSnfdxsTyc
	Rja1gWTnycSSty2Yroow7v7C1v4788FfEwqNjkdHR9/1M8x8/dKJudGhl6kT1NP64KnOebeU7ZP5P
	mu35EbMtNXztzLD4M2nHc9KW8Ooeb0+aAmKnnJVMVhIckr7jMkcjwMnkNUPLM6ZJYLMzDL8RWGnfU
	xKwpwGsUkyI+A/awvJmotZJNcPHM82eczvSu/c7RUTQGgfASsgCE6U1h0PD/l04t0HjpmvPGup5Ik
	Y/qEsEHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfv7U-0000000A3qE-2vr5;
	Tue, 22 Dec 2026 08:21:16 +0000
Received: from mail.fris.de ([116.203.77.234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfv7R-0000000A3pX-3HPZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:21:15 +0000
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1797927667;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=u8r2j5dUnRRV1DHlboUPmSPRioK6fuwl/uotc7xvtNI=;
	b=RK+UfFV1L8BF74LU6n7J0Y2xkyv173xrmgDwya2q39oSletUUFJEOrPaHFA4v9640fnJBC
	QSoI8PRTZ4kUA54mpVq4XMzwwFHchhAdjyUXtmXCr4IkAJ6mIZvJrQHEE0XfvjdjyQjDib
	ewb9/ts1oJJyU6UnVuIJww7iVafJwjlA6AOWCJUgMc8LdxoCibybVN3VjdElb4BpkM0lgT
	Jz8s+VGE6NJAUxJz6yZ+vG9in9yECHJOkHIIFS95yynuGY262z9fdJgNoLhnNRXRQMbEZy
	q8rz78ccvOHpMtscBjpPGAcNGu55tK8d06qFwYXvbak9eTr8OA+BHC14P/RulQ==
Date: Tue, 22 Dec 2026 09:20:41 +0100
Subject: [PATCH] mmc: sdhci-esdhc-imx: Clear eMMC boot mode on uSDHC init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-feature-esdhc-imx-clear-mmc-boot-v1-1-518f4fde4c45@kontron.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQ6CMBBG4auQWTsJtAqJVzEuSvkLQyw1bSEkh
 Ltbdflt3jsoIQoS3auDIjZJEpaC5lKRncwygmUoJlWrtlFKsYPJawQjDZNl8TvbF0xk7y33IWT
 uOq1bZ/QV9Y1K5h3hZP8tHs+/09rPsPnbpfP8AMyhzAaEAAAA
X-Change-ID: 20261222-feature-esdhc-imx-clear-mmc-boot-77336fa34e05
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Haibo Chen <haibo.chen@nxp.com>, Ulf Hansson <ulfh@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Chris Ball <cjb@laptop.org>, 
 Shawn Guo <shawn.guo@linaro.org>
Cc: linux-mmc@vger.kernel.org, imx@lists.linux.dev, s32@nxp.com, 
 linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.com>, stable@vger.kernel.org
X-Developer-Signature: v=1; a=openpgp-sha256; l=2803;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=f+xQa1OnZDDY5IQs6s+P7bd5Yj9NgvvJF3cHTMjZFkU=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVvL6OWVtNWOW07/1z9e+9w5buPvt/M5j9R8nXvdVqtNe
 MuLLV91O0pZGMS4GGTFFFmk+C1e25rF+sgfq46CmcPKBDKEgYtTACaycyrDP4UTt24yKZwUV//D
 eXTGC6Eb/+0+cspUsL5XME2cVxZ7ZQXDX5G4rb6eZ9W73n2S5Qxy+nvdS8xxpW1l+PRV5Teer16
 zmB0A
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_002114_306841_58DF1A08 
X-CRM114-Status: GOOD (  12.85  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frieder Schrempf <frieder.schrempf@kontron.com>

When the i.MX boot ROM tries an eMMC fast boot on a uSDHC and then falls
back to another boot device, it leaves the eMMC boot mode enabled in the
MMC_BOOT register. In boot mode the controller does not complete any
command, so every command ends with "Timeout waiting for hardware cmd
interrupt" and the eMMC is never detected. The software reset does not
clear MMC_BOOT.

This happens for example on i.MX8MM boards with these boot fuses:

  BT_FUSE_SEL        = 1    boot configuration from fuses
  BOOT_CFG[14:12]    = 010  boot from MMC/eMMC
  BOOT_CFG[11:10]    = 00   USDHC1
  BOOT_CFG[7]        = 1    fast boot

If the eMMC contains no valid boot image, the primary boot fails and the
ROM falls back to the SD/MMC manufacture mode, which boots from the SD
card on USDHC2. USDHC1 stays in boot mode, and unless the bootloader
initializes the eMMC controller, Linux cannot use the eMMC. U-Boot
clears MMC_BOOT in its uSDHC init since U-Boot commit f53225cce406
("mmc: fsl: reset to normal boot mode when eMMC fast boot").

Clear MMC_BOOT in sdhci_esdhc_imx_hwinit() together with the other
register settings the ROM code leaves behind.

Fixes: 95a2482a9baa ("mmc: sdhci-esdhc-imx: add basic imx6q usdhc support")
Cc: stable@vger.kernel.org
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>
---
 drivers/mmc/host/sdhci-esdhc-imx.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mmc/host/sdhci-esdhc-imx.c b/drivers/mmc/host/sdhci-esdhc-imx.c
index e972de42b4447..83f2e0b702b8a 100644
--- a/drivers/mmc/host/sdhci-esdhc-imx.c
+++ b/drivers/mmc/host/sdhci-esdhc-imx.c
@@ -51,6 +51,7 @@
 #define ESDHC_DEBUG_SEL_ADMA_STATE		5
 #define ESDHC_DEBUG_SEL_FIFO_STATE		6
 #define ESDHC_DEBUG_SEL_ASYNC_FIFO_STATE	7
+#define ESDHC_MMC_BOOT			0xc4
 #define ESDHC_WTMK_LVL			0x44
 #define  ESDHC_WTMK_DEFAULT_VAL		0x10401040
 #define  ESDHC_WTMK_LVL_RD_WML_MASK	0x000000FF
@@ -1612,6 +1613,15 @@ static void sdhci_esdhc_imx_hwinit(struct sdhci_host *host)
 		/* disable DLL_CTRL delay line settings */
 		writel(0x0, host->ioaddr + ESDHC_DLL_CTRL);
 
+		/*
+		 * ROM code leaves the eMMC boot mode enabled after an eMMC
+		 * fast boot attempt, e.g. when it falls back to another boot
+		 * device. In boot mode the controller does not complete any
+		 * command. The software reset does not clear this register,
+		 * so clear it here.
+		 */
+		writel(0x0, host->ioaddr + ESDHC_MMC_BOOT);
+
 		/*
 		 * For the case of command with busy, if set the bit
 		 * ESDHC_VEND_SPEC2_EN_BUSY_IRQ, USDHC will generate a

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261222-feature-esdhc-imx-clear-mmc-boot-77336fa34e05

Best regards,
--  
Frieder Schrempf <frieder.schrempf@kontron.com>


