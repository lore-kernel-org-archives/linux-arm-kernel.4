Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B5C606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rK4qkgiJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUjROHgl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Qfe2Z+SX1/1Iwa5bSuFrPW9fxYDFnKzH0POMOXx2qTk=; b=rK4qkgiJNRM6g7QlcXN7BNW1Jy
	GMd3k2ZV3lCNFSQJ62F4sHu7Th7enjQazcBrca04rNmjdXb9N4z823kfZC1vldKwTZwfPfGLJPvKq
	8acFbOGGtvVnSRKmRkbrtJq3FaIPagDuiuWSsjP8uxS/0fxZ4YfBAort4gSsNnPUnAn8xzCm+PeN8
	kGfgstiKLYUGoLOzOZeApLVnDxMB0hWG0HMnX61Jp/WJAOTaX58fCkXAhFre8sm3bGjfptppX8ufM
	dzpf3JXJiz954vQ2J9aaOTL1h1pS0dPxN6DAkmxxhRb+0mzrkGvLkM3nzfrc0pCWfCYnPMyTUcnL4
	/6Y73eoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYh4-00000007Sib-0YEV;
	Mon, 21 Dec 2026 08:24:30 +0000
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYh1-00000007Sht-0HBX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:24:28 +0000
Received: by mail-lj1-x22c.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so1702511fa.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797841465; x=1798446265; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qfe2Z+SX1/1Iwa5bSuFrPW9fxYDFnKzH0POMOXx2qTk=;
        b=KUjROHglR5a2o/MFzd36pPWnN3NOshAbnuOrBU1CajWmoEYM9zJ7MHtP7/kjUOM0dJ
         uVjHNysraiqdmMXTidJKnCwcr7mbjj4Ei04PFsJ7WQprAcbVUGJl9itk/+xASadN9Ovh
         DYV9hJtQ3RLnx9GGN36273ZUBfC2D4spk7W7A0C1erlHWglCgEjlehEmlHQr/6KsEx8Y
         wSlxlQFYFIXCUZ8kkEfhmd7HMb8cm4SQ4lT8Ql/0nyQwajTA+eHjrA7H4T8WsUktQcmB
         rb74lwIxR4wyhBr6OgCZeFtKXErKK9e18qi1qP/bs7EZj0qTzhuI57HQTZt7VgpnBsJr
         df0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841465; x=1798446265;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Qfe2Z+SX1/1Iwa5bSuFrPW9fxYDFnKzH0POMOXx2qTk=;
        b=OSLc7iRfIkk4h3LZfsu/9hLI3I+6OuLR9ImXcBNv0p96uKDeD0EDgXhzHgSKxcBhij
         l4Dj8yxIWr6rM3dEu+gJ4h6jPyMB5iB5ekWVXbOIKWS3ZRA4YRW7aydiU/8SP7QJWJ70
         zdbmIiVMgvcZsxi2QbWnaUnDipCeGGqxDcXCxcZ79Pfqyt+9Oef6Igo6kB1vgaeG2S7u
         O2tHvBI9eLMBKKtU7X30N2BYCWnTvW3I/DCDsKmdM8oo3SJpimBFPLOKQIya5YmJ3yIN
         Ky1fv6K8rJKa5t8z7ovxRuZGC9Dm4us+A5RfpDq10/SsMDWJaYZ0FBkOxesetOzVGp2p
         uDaQ==
X-Forwarded-Encrypted: i=1; AL+hErGylJ+IGQv+V7jcXMcq8XfStAZpLyBdEhcd7HUUjwwKblRfi73XnPhR/BZZstQendMH1bior6y3oDV39O+PMkjZ@lists.infradead.org
X-Gm-Message-State: AB4q+uG/q4xsZjs5qy5BV99DKuFF5/qTsZQ/TC3NoCliNt6A+kBegvbj
	1W3YUXgrVmCvhotZ+qnes7RM9C72EfNe/uf8lGJHuPMqd9ad9X/HliN2
X-Gm-Gg: AZFdTZeJTBbkkgYSS2z0C5J3PQC2SdgwlsZkUW+tY4947CQn6pQb/MneqESXNmUQvXt
	1wP+9NXtB28L+BBg3p+Dmy8TwxY/cnUnPaF/LMIZSGamxVGww8S1zXuv6u3xWWn9g5GdwZjj+Gn
	/RXjv5YL2po6mAwf7HXZwFwf8bQEx4yVNVe74VVLYfalwkA9yAHuftKsNgOCeZsw+vwzeWWCwrX
	hSXGeatYzbBHY/bthq43JUGrY4Sv6m6IJDq9ziugmrKzAMU7lracd1FYjVE6XrcTszHChpaQ45r
	q3LIol7w7C/BC4g598173TpXuhzkvR+eWINkTLsBtMt9x7gvh1kayN3rZLYW1D0RcIQ/+LaGHz7
	LeiE2GrnM1uuYJU7FF1JBr71Lkw0O3XQx1GckaUIAmyFpP5u3I0azntp5SWBJyDr3FAWtv7hdwz
	bx2aJrM/8B93s1nonAk60ojEPl46XLpLg5YYef8LvcaWxWnxlV0C7v5F0XyTizlu8SGzzdmpXpV
	XsuzrlSX9/V/LwMtTG4BERcz+CEPX8nz8tb+Zl+Vewd3xo+gb3PBXmOV3qSUER5A0wJfNBCL8v6
	pcdY/1KBFi6NMe+2HIDZZERNZTWf5nDw6I2cfXcRagNNrptjBDnR1Uo9ivicrLU=
X-Received: by 2002:a05:651c:a1ac:b0:3ac:4b79:5726 with SMTP id 38308e7fff4ca-3be727151f7mr13467271fa.17.1797841464521;
        Mon, 21 Dec 2026 00:24:24 -0800 (PST)
Received: from [192.168.110.140] ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bffe67b54dsm8197341fa.35.2026.12.21.00.24.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:24:23 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
Date: Mon, 21 Dec 2026 10:24:19 +0200
Subject: [PATCH v3] mmc: sdhci-brcmstb: wait for forced card detect before
 power-on on BCM2712
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-bcm2712-emmc-cd-power-v3-1-042eb1f10b98@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOyw6DIBBFf6VhXVrBB9pV/6PpAoZRSQoaMNbG+
 O8FV26aZlY3uefcWUlAbzCQ22klHmcTzOBiyM8nAr10HVKjYyY84xXjWU0VWC4Yp2gtUNB0HN7
 oaS5qpQQUqmk0iezosTXL7n08Y1YyIFVeOuiTLbJXh8uUqr0J0+A/+wczS8C/sZnReCWUVdtih
 aK4d1aa1wUGS9LYzA8Wxn5ZeLToTGvWgGKlUEfLtm1fi2PDLBsBAAA=
X-Change-ID: 20261208-bcm2712-emmc-cd-power-378bb7c4b99d
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, Al Cooper <alcooperx@gmail.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ulf Hansson <ulfh@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, 
 Andrea della Porta <andrea.porta@suse.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Artem Martus <artemmartus2012@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797841461; l=5782;
 i=artemmartus2012@gmail.com; s=20261208; h=from:subject:message-id;
 bh=lVPesh4tlSdrsFUWKq1ZksCWKJuu1ycGJfNwwWyhlcA=;
 b=4Uw7nJwDT4DweVb0EQ8VkAZtUOPiw0D8gMIa/HHzkE4Tv9n6jsl6sl7RDziqV9eICsZwVDJ+p
 aTFSXBf+3NvCeb7oNxCwU7MQOeJypHYJ0t+hH+LBvWppibfhVW59dac
X-Developer-Key: i=artemmartus2012@gmail.com; a=ed25519;
 pk=/sSmEB5RJcv57mQk2ahLm6x/m5+7VFZOSR4MaZTa06M=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_002427_236292_6CE3BB3B 
X-CRM114-Status: GOOD (  22.29  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For non-removable and polled slots, sdhci_brcmstb_cfginit_2712() forces
card presence through the SDCD test override. If the bootloader left
the override disabled, as U-Boot releases before v2026.07 do for the
Compute Module 5 eMMC, card detect still has to debounce after cfginit
enables it. If SD Bus Power is switched on before card detect reports
the card, the controller clears the power bit again, and
sdhci_set_power_noreg(), which caches host->pwr, does not write it a
second time. Every command then times out until the core power-cycles
the card, which delays eMMC detection by more than two minutes.

Before powering up a slot whose card presence is forced, wait for
PRESENT_STATE to report the card present and stable, similar to
SDHCI_ARASAN_QUIRK_ENSURE_CD_STABLE in sdhci-of-arasan. Check the
override in SDIO_CFG_CTRL rather than the host caps: the core adds
MMC_CAP_NEEDS_POLL after probe for a card-detect GPIO without an
interrupt, as on the Raspberry Pi 5 SD slot, where card presence is not
forced.

Fixes: 78d08697e393 ("mmc: sdhci-brcmstb: Add BCM2712 support")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Acked-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: Artem Martus <artemmartus2012@gmail.com>
---
Tested on a Compute Module 5 whose U-Boot leaves the override disabled,
with the same check and wait on the Raspberry Pi rpi-6.18.y kernel:
100 of 100 warm reboots found the eMMC in under a second, with no
request timeouts and no warning from the wait; without the change, 10
of 10 found it only after 134 s. The tested build differs from this
patch only in the helper's name and in using dev_warn() rather than
dev_warn_once().

On mainline, v2 was boot-tested on a CM5 with eMMC in a Waveshare
CM5-NANO-B carrier, with next-20261211, a draft CM5 device tree and a
test-only logging patch. The eMMC came up in all 9 boots. Card detect
is already stable at power-on on that setup, so the wait returns within
a few microseconds; for the same reason the failure does not occur there
without this patch either.

Raspberry Pi kernel pull request: https://github.com/raspberrypi/linux/pull/7836
---
Changes in v3:
- No code changes; rebased on mmc/next.
- Replace the paragraph about the AI assistant with an Assisted-by tag
  (Stefan Wahren, Adrian Hunter).
- Add Adrian's Acked-by.
- Add mainline boot test results to the notes.
- Link to v2: https://lore.kernel.org/r/20261211-bcm2712-emmc-cd-power-v2-1-d0dd19cb157b@gmail.com

Changes in v2:
- Wait only while SDIO_CFG_CTRL shows card presence forced (TEST_EN set,
  TEST_LEV clear) instead of on every NONREMOVABLE or NEEDS_POLL slot:
  the core adds MMC_CAP_NEEDS_POLL after probe for a card-detect GPIO
  without an interrupt (Sashiko AI review).
- Warn at most once (Stefan Wahren).
- Shorter commit message, test results moved below the --- line
  (Stefan Wahren).
- Link to v1: https://lore.kernel.org/r/20261208-bcm2712-emmc-cd-power-v1-1-15c56ffe6e74@gmail.com
---
 drivers/mmc/host/sdhci-brcmstb.c | 42 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-brcmstb.c b/drivers/mmc/host/sdhci-brcmstb.c
index 7a50ee4b35bc..5549e32b79a6 100644
--- a/drivers/mmc/host/sdhci-brcmstb.c
+++ b/drivers/mmc/host/sdhci-brcmstb.c
@@ -293,6 +293,46 @@ static void sdhci_brcmstb_cfginit_2712(struct sdhci_host *host)
 	}
 }
 
+/*
+ * cfginit_2712 forces card presence through the SDCD test override, and card
+ * detect then takes a millisecond or two to report the card. If SD Bus Power
+ * is switched on before that, the controller clears the bit again, and
+ * sdhci_set_power_noreg(), which caches host->pwr, never writes it a second
+ * time: every command then times out until the core power-cycles the card.
+ */
+static void sdhci_brcmstb_wait_cd_2712(struct sdhci_host *host)
+{
+	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
+	struct sdhci_brcmstb_priv *priv = sdhci_pltfm_priv(pltfm_host);
+	u32 forced = SDIO_CFG_CTRL_SDCD_N_TEST_EN | SDIO_CFG_CTRL_SDCD_N_TEST_LEV;
+	u32 want = SDHCI_CARD_PRESENT | SDHCI_CD_STABLE;
+	u32 present;
+
+	/*
+	 * Check the override itself rather than the caps: the core sets
+	 * MMC_CAP_NEEDS_POLL after probe when a card-detect GPIO has no
+	 * interrupt, as on the Raspberry Pi 5 SD slot, which is not forced.
+	 */
+	if ((readl(priv->cfg_regs + SDIO_CFG_CTRL) & forced) !=
+	    SDIO_CFG_CTRL_SDCD_N_TEST_EN)
+		return;
+
+	if (read_poll_timeout(sdhci_readl, present, (present & want) == want,
+			      100, 50000, false, host, SDHCI_PRESENT_STATE))
+		dev_warn_once(mmc_dev(host->mmc),
+			      "forced card detect not settled before power-on (present %08x)\n",
+			      present);
+}
+
+static void sdhci_brcmstb_set_power_2712(struct sdhci_host *host,
+					 unsigned char mode, unsigned short vdd)
+{
+	if (mode != MMC_POWER_OFF && !host->pwr)
+		sdhci_brcmstb_wait_cd_2712(host);
+
+	sdhci_set_power_and_bus_voltage(host, mode, vdd);
+}
+
 static void sdhci_brcmstb_set_72116_uhs_signaling(struct sdhci_host *host, unsigned int timing)
 {
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
@@ -342,7 +382,7 @@ static struct sdhci_ops sdhci_brcmstb_ops = {
 
 static struct sdhci_ops sdhci_brcmstb_ops_2712 = {
 	.set_clock = sdhci_set_clock,
-	.set_power = sdhci_set_power_and_bus_voltage,
+	.set_power = sdhci_brcmstb_set_power_2712,
 	.set_bus_width = sdhci_set_bus_width,
 	.reset = sdhci_reset,
 	.set_uhs_signaling = sdhci_set_uhs_signaling,

---
base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
change-id: 20261208-bcm2712-emmc-cd-power-378bb7c4b99d

Best regards,
-- 
Artem Martus <artemmartus2012@gmail.com>


