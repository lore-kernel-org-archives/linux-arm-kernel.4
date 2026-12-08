Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE0C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O/gdcvJV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ojc3zbU5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u9u2EtoN9LK+ZQQG2KTnbXZMbpLoW3vwMYhCkl/ja0s=; b=O/gdcvJVSaA0ajf6GnZttLsYxz
	1M5fUD+ogiaNKFeVbafirhULmKkAEHI2oViVtoWe9zmYwmC8JoSWZUZhkrRDZ1F9Mj01N8Lc0bkNS
	K7WOR3y7ax7sIbdOT05tHFE0/EmsCB4Ib4FsefFe6lTR7luREyQiv2v69PS233MFmOQO6V38/DHaG
	C3scNeZFQz6Xw8pyCOAM6EF/Z+S9dHX9cx838Xx7ibCjF85p5159XDqNgkZbBp+SqOm3Of7xGoHG5
	+awfYKtAfDL5Oi1rlMP94cnvHO9mEixnagCU7c2J6KwWlBV5+UlUf0AHPx/MEtC8os+ouBWgd5FhS
	QFt03Zlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarhR-00000008dxz-2RSr;
	Tue, 08 Dec 2026 09:41:29 +0000
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarhO-00000008dtB-0toD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:41:28 +0000
Received: by mail-lf1-x12b.google.com with SMTP id 2adb3069b0e04-5c3a20a4fe5so1512374e87.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 01:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796722867; x=1797327667; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u9u2EtoN9LK+ZQQG2KTnbXZMbpLoW3vwMYhCkl/ja0s=;
        b=Ojc3zbU5FOnqzN56EQ4kBMC4uZ7ga75IfUOJH1Dq78eDYRGOf1QoeR6AED+bsCHSMR
         kwsZ3XiRLduHwCdlooY8dXS7DBSstY0/4w6rohb/y3HKERd+3ZeoAVAlGheS5cNfueav
         m0aXXvtN2FMWAiVsshFhs5G660aNe8wbIGW+prbC0ANnCeAeB8fXeUIslRdtnXJd6X0R
         gIFaCoBo5qIM4ZZl14W2ELxzWC7ZnjyMWrrIkR6YpdYS2AWFx2mqwN7h8Ei6hegD3bE3
         KBVkqEBLOzBFU3DlhfBLPbUz5uyJoerRJPmTqC6ZWXwqoDcfezl1gA3lXnxg9MWeFJfL
         s1Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722867; x=1797327667;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u9u2EtoN9LK+ZQQG2KTnbXZMbpLoW3vwMYhCkl/ja0s=;
        b=ihLkve/I/YAphHiSnd7gHcPpSy/kXUoHW3DpmJJGGVvEkWGM+VG1AhzXUO1XfzdT0m
         ShgnTZYN9287ciGN5RdCMZr+0mNHBEnqU+Nw66H4rFFFmLRlbQIjJcg/WBpdNiMgYrZR
         FnIlJ3Hk19kdUXO/RjfRcPMo7hgy60i4PaADbIGLPYTcDLDu9IirCPg3otlz6iCrfU8K
         E9XfDIK2267zJhcrAnYTwcc5ewcc68VhFv7j4frkQTCimJyY9+X8z3G3ew3Whjk22VjS
         SCiouCn75guoLpYdyU0FT9hpBnUxHaNc4t4MNoMsN9/xmqP4TIDCWsscgqSotEI1EbDF
         PsIA==
X-Forwarded-Encrypted: i=1; AL+hErF7+Nd3KEIaq/sHnVcXM3KENk+U2yAf3fBQXcNhfDESvwUxJ9bCWnQocRtoNd7znqR1K+zZ83jlucm8M5DmVA+k@lists.infradead.org
X-Gm-Message-State: AB4q+uGvv5HX2HxchDqaxLZQcEnJC706/1hDkUDmTGYh0y7MWmqbAaDS
	+KBaRBtTEYDzGGywfiQxCeoRsNIbjjCVIy68pIgPAel/yK/eI1NU5ooe
X-Gm-Gg: AZFdTZc4eA9TWAzmk/M2S7JcmTVjnHf42dQJE6dpfeMkvdEniz+MdkEgbv4wsKWdoqh
	Cw2Snp5Rt6fjOunE/RmK/V1FLdiSijtKnOcofG/SQq0Vd9gQs3A8OZwXOc/QAkMQmbIaPJiT90h
	b8cLhiCF1lsm/2qo6ttJVqf5DsAkvCqNUGR1wJ1Pu7kyYZgk63TRvwS6o1vXHDLvAxwoODcEKh1
	Dnpk06aoqwVYeVWUeFGeZoLMTlguLRM2dRzCZgp8lMQvhvr6oFACoaiA+imr24hnLND6jQpB66c
	MBm1/MQuYFFSGGSlL2oO3zUmDRmQAVq+Y4Qjz/Jrs2vuK9m37zF40B2sLdCG65JUEInnLtg8dDa
	p3nTY8kr7c3JT2OxD+nGj+zmfEqO0b0YfxctlEmVpwGnjL+8ESQ9mmc4H75/PoBXIbyQ10i9U24
	KTU2EqTRenJ/tLtfaujYJbFDIErLfuNoa493oAu0TjtRdzDIDfqTlTlEJuy8YqT81yW7FxTaHj3
	Zqt3v+i7mcsaJxCwODXCf0gXoGIXQRU0uj/tygsOzljAMGEnkaXpMNfS/ftONBETwvOp+2FtfPC
	nqBJmZ8i1Jp4Bl0ZJkFoCek5Ef+IXoaC8mkm/0yVzw==
X-Received: by 2002:ac2:4e08:0:b0:5c3:4b2a:bb66 with SMTP id 2adb3069b0e04-5c3861d6e26mr3316858e87.57.1796722866359;
        Tue, 08 Dec 2026 01:41:06 -0800 (PST)
Received: from [192.168.110.140] ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a4cb10d9sm899163e87.33.2026.12.08.01.41.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:41:05 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
Date: Tue, 08 Dec 2026 11:41:02 +0200
Subject: [PATCH] mmc: sdhci-brcmstb: wait for forced card detect before
 power-on on BCM2712
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-bcm2712-emmc-cd-power-v1-1-15c56ffe6e74@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQ7CMAxA0atUnrFoAiItV0EMsWOoh6RVgqBS1
 btjGN/w/wZNqkqDa7dBlbc2nYvBHTrgKZanoCYz+N5fnO8HJM4+OI+SMyMnXOaPVDyFgSjwmcY
 xgbVLlYeu/+/tbqbYBKnGwtPvZu2xyPqCff8CzLoZjYIAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796722864; l=5045;
 i=artemmartus2012@gmail.com; s=20261208; h=from:subject:message-id;
 bh=Gx/QRv86Byv2Zuyy9f8y+mcbUUKmrmHNJrsXfofeSLY=;
 b=47wg+60nCm64lbWaIVeFSLWQq5pSIwBejp4kgX+w6YhKnsv3OyVHSnq11vlJNVQ7WTCa7toQc
 KKUUS1m014pBp7d2UcOLb2IC92g2Pe/oHmD32/dULlB77dO5p07JjxU
X-Developer-Key: i=artemmartus2012@gmail.com; a=ed25519;
 pk=/sSmEB5RJcv57mQk2ahLm6x/m5+7VFZOSR4MaZTa06M=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_014126_555855_5636EDF7 
X-CRM114-Status: GOOD (  23.19  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a BCM2712 Compute Module 5 the eMMC is sometimes found only after
~134 seconds. Until then every command gets no interrupt and is ended
by the 10 s software timer; err_stats shows 13 request timeouts.

sdhci_brcmstb_cfginit_2712() forces card presence through the SDCD test
override (SDIO_CFG_CTRL_SDCD_N_TEST_EN) for non-removable and polled
slots. A bootloader may hand the controller over with the override off.
U-Boot releases before v2026.07 do so for the CM5 eMMC, leaving
SD_PIN_SEL in SD mode and PRESENT_STATE reporting no card; U-Boot fixed
its side in "mmc: bcmstb: Fix non-removable check in bcm2712 init"
(8de24e226d74 in the U-Boot tree). After cfginit turns the override on,
card detect debounces for one to two milliseconds. The core switches SD
Bus Power on roughly 1 ms after the reset, and if card detect still
reads absent at that moment the controller clears the power bit again:
POWER_CONTROL reads back 0x0e instead of 0x0f. sdhci_set_power_noreg()
caches host->pwr and never writes the same value twice, so the bus
stays unpowered until mmc_rescan_try_freq() runs out of retries at the
first frequency and power-cycles the card.

Before switching power on for a forced-present card, wait up to 50 ms
for PRESENT_STATE to report the card present and stable.

Tested on a Compute Module 5 whose U-Boot predates the fix above, with
this change backported to the Raspberry Pi 6.13 kernel: 40 of 40 warm
reboots found the eMMC at 0.9-1.2 s; without it, the stall recurred
within a few reboots. The tested build also re-wrote the power bit if
it read back clear after the write; that never triggered in the 40
boots and is left out here. A diagnostic build caught the drop on a
stall-prone boot (POWER_CONTROL 0x0e right after writing 0x0f, card
detect not yet present); after waiting for card detect and writing the
bit again it brought the card up at 0.92 s instead of 133.9 s. Mainline
has no CM5 device tree yet; on mainline this patch has been
build-tested only (arm64 defconfig, W=1).

The diagnosis and this patch were produced with the help of an AI
coding assistant (Claude, by Anthropic) and reviewed by the submitter,
who ran the hardware tests described above.

Link: https://github.com/home-assistant/operating-system/pull/3700#issuecomment-4430229511
Fixes: 78d08697e393 ("mmc: sdhci-brcmstb: Add BCM2712 support")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Martus <artemmartus2012@gmail.com>
---
Mainline was build-tested only (arm64 defconfig, W=1). The hardware results
in the changelog come from the same change on the Raspberry Pi 6.13 kernel;
a pull request for the Raspberry Pi kernel will follow.
---
 drivers/mmc/host/sdhci-brcmstb.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-brcmstb.c b/drivers/mmc/host/sdhci-brcmstb.c
index 7c17a3cd6a6c..90474b08e9e8 100644
--- a/drivers/mmc/host/sdhci-brcmstb.c
+++ b/drivers/mmc/host/sdhci-brcmstb.c
@@ -293,6 +293,38 @@ static void sdhci_brcmstb_cfginit_2712(struct sdhci_host *host)
 	}
 }
 
+/*
+ * sdhci_brcmstb_cfginit_2712() forces card presence through the SDCD test
+ * override for non-removable and polled slots, and card detect then takes a
+ * millisecond or two to report the card. If SD Bus Power is switched on
+ * before that, the controller clears the bit again, and
+ * sdhci_set_power_noreg(), which caches host->pwr, never writes it a second
+ * time: every command then times out until the core power-cycles the card.
+ */
+static void sdhci_brcmstb_wait_cd_2712(struct sdhci_host *host)
+{
+	u32 want = SDHCI_CARD_PRESENT | SDHCI_CD_STABLE;
+	u32 present;
+
+	if (!(host->mmc->caps & (MMC_CAP_NONREMOVABLE | MMC_CAP_NEEDS_POLL)))
+		return;
+
+	if (read_poll_timeout(sdhci_readl, present, (present & want) == want,
+			      100, 50000, false, host, SDHCI_PRESENT_STATE))
+		dev_warn(mmc_dev(host->mmc),
+			 "forced card detect not settled before power-on (present %08x)\n",
+			 present);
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
@@ -342,7 +374,7 @@ static struct sdhci_ops sdhci_brcmstb_ops = {
 
 static struct sdhci_ops sdhci_brcmstb_ops_2712 = {
 	.set_clock = sdhci_set_clock,
-	.set_power = sdhci_set_power_and_bus_voltage,
+	.set_power = sdhci_brcmstb_set_power_2712,
 	.set_bus_width = sdhci_set_bus_width,
 	.reset = sdhci_reset,
 	.set_uhs_signaling = sdhci_set_uhs_signaling,

---
base-commit: 7aa13b7bc3a4d1efc0cbe3d24233db2c033cbf01
change-id: 20261208-bcm2712-emmc-cd-power-378bb7c4b99d

Best regards,
-- 
Artem Martus <artemmartus2012@gmail.com>


