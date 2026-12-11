Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93EE606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1nrL+86f;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WL3Bhwoc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KVmo47HjXYDjV45rIsqIiIagTibvkcg6uIgJElay4ew=; b=1nrL+86fypFIMbsahr3s81HnMS
	Io95+Z3TCI5joeMa90RylVrk8LHtjs7r8A01fF1wW7YkmMiN7F2la2WdKKiMCJNSA97FTRYnpDZUo
	FbzCmw/cSwzxjqL84yypseIMlE7PAip3q/N4t6ta+LY134v8vyu+wxn6Ipp9gaCn2qtAOrGdbh1EN
	xqAFL8UvxKZ7W996Lu1J0DKpXlJELBbuNj5LLDggkEiiML1Pb0VXoq/j5MNxzx+M1JP7SQnFsBVz+
	2OPX8jFKrGAhE+NqnARVe9LGF+o2V4T8y9jHGMj/VrYJUC9ShYxJg5oEqTSBrr9oVTW8Ur2J29xRd
	Whs5389g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxxg-00000000Ri4-3BuR;
	Fri, 11 Dec 2026 10:34:48 +0000
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxxd-00000000RhF-3XWJ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:34:47 +0000
Received: by mail-lf1-x12d.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso467213e87.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985284; x=1797590084; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KVmo47HjXYDjV45rIsqIiIagTibvkcg6uIgJElay4ew=;
        b=WL3BhwocRvbkDgtI9CEJgkOd8xStStEHysW6cs6/6XdYffxcV7p8N5NZd4AVyehuHF
         jpQ9B4E5kxS7w3bz56/rHCzRo0rSfxTv3lGxjrLaO62W4W/Kdl7tK5R4pB6z3ZTWD9tX
         c5wLa/+6SVoAZqY0+e8NDbZzPKMbQFmJ298BCXQyZwiB3BVmv87SzaThsPU5VDHDsTU+
         FUR9KyMJZrfPyQ+o2/GMsir/SHf9UFIe8okTj+GYAZq49MrUahC6xs1m7RWK13iWOhCF
         QxXQiFcUlQmaO7MPXP7/51DoiO4lQxf3Jf+bjx2dXNxgZyvwv/INpwVUAmUAZqiEKj74
         XwTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985284; x=1797590084;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KVmo47HjXYDjV45rIsqIiIagTibvkcg6uIgJElay4ew=;
        b=zE8SDIdbgf/Qk4cSQf91/rqylaj41YGFacmtijvD26hUZPYjqjiPY0W3B1cV2kkNNX
         utcw5d1GPXUNB/8WI3+RruRNo/KZwR6Y9fd2QRU7fDsLGT6ezH/6hmbvdPGvwfsh/Ci+
         lWHZT4PSTG32aY9iUciqSovo2PxOP3MjruwY2uvpWcdKYSuFrwQLR3pvFKSa1fgHM2Z0
         jy9nQ0x3fvOONyx+B8UoCsFXN+843eU3kFzRw9oCWRSMIdBtyH4vo5EOVRL5o6C7LUfi
         erlUtRJ1Qti11isTK0VSIAxPS30EEz4RVKOGlSSAfz8iYBSo3k09BzfaOzSjoO9iDq8z
         +3Pw==
X-Forwarded-Encrypted: i=1; AL+hErEJMWNryS0zwY4B+3zwl7APrcytP2tei2vlSVZGg3KAKf+A56agQhCmu2jMhxUYwy1o5HR30Z8DaE7QFGXejqOD@lists.infradead.org
X-Gm-Message-State: AB4q+uFJWN0uLHV6rdVJpgcjX98y9Wgbhkha7Z1AHBH+QBroMh2dkCXi
	YZaCkroImjvWnFACJE7UY8SVQSrUg8Va0TpG0j4eaXUmvVeqZAvVnPxWArYRUPNF
X-Gm-Gg: AZFdTZdsD4vBx856HeZM8fZ1E0LJ5aAhjV6qWtyqKOHi/f/IkawwqrzCj5t+scZKTwa
	6vyXiAMH68OsDMebkNNC8t8ci+dhOtt50kBbUn7b3pH7TRzWxPms/kXAWkCaONJZGw8FJ7S0uIk
	TFfUzoHNG0SGXZ/cGnPOXKTKpqltiW2JR43AKZ3oJIA7Y5NXojgvHo9weGFEog9/CeA7j6qn29X
	Fvqr9NAYQGDl69gn5bnWROj8rMEkDh8jfdmVs/37pOG0DzYD5SDB6Zuu9qDhFuLn326LNIUGRUI
	41NkNyNk2NsKBuljYaslMLeDWJb3zDcZUyYFCr8wT8zaVRdI4QFkyodTJZFRd8EEKT3uiv/Qexx
	WFcVCKrNfZ5sIJ195/r/SE7q63XncoJzh4upqx5oHQEIaGy19+cbccQV8GXbc0WJVboiZ/07HPj
	6nPpTn/Owc/tGEnIct5hUOvdpQQloddPEiTRQwU5kYRU+p02MaoB5BUq7Rc6ZglIkG8lV4kHsXx
	DSS3JRjcBbT9sZ+m34S/F1I4j3nSB18a2lEkflVl4+1uWXvB/TsaU09Q0xvUKDbmvooQuhvicfU
	+l5agF6xzILC1IJ2T1zHw2jWSqFjbk1/RRyNr9Ng9w==
X-Received: by 2002:a05:6512:b8b:b0:5c1:a828:499d with SMTP id 2adb3069b0e04-5c50555ce77mr512817e87.45.1796985283394;
        Fri, 11 Dec 2026 02:34:43 -0800 (PST)
Received: from [192.168.110.140] ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a66fdesm430056e87.80.2026.12.11.02.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:34:42 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
Date: Fri, 11 Dec 2026 12:34:39 +0200
Subject: [PATCH v2] mmc: sdhci-brcmstb: wait for forced card detect before
 power-on on BCM2712
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-bcm2712-emmc-cd-power-v2-1-d0dd19cb157b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOQQ6DIBBFr2JYd1qhKtpV79G4gHFUkgIGjLUx3
 r3oBZpZveS//2djkYKhyB7ZxgItJhrvEohLxnBUbiAwXWImclFxkdeg0QrJBZC1CNjB5D8U4C5
 rrSUWumk6ltwpUG/Ws/fVJtYqEuigHI5HW3Jvjtb5iI4mzj58zw8Wfgj/xhYO6Uosq76nimTxH
 Kwy7yt6y9p933/hH+J01QAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796985281; l=5193;
 i=artemmartus2012@gmail.com; s=20261208; h=from:subject:message-id;
 bh=n76Y9Q75/MuhhWcOW6xets7WhEvuT7hVAnDry9YCv+4=;
 b=Jz18NcU74V0LN7a4MFQt5ZM39FPCxiI7CGyV7xnrYy6vpK4rrV5Muv8AXANuDhZ8kfJ6pvNty
 tWbYKBfgFhXBbm1nqZVgl+NNQpFIebIVd6iejSnCCT1kPdgka7m2nAa
X-Developer-Key: i=artemmartus2012@gmail.com; a=ed25519;
 pk=/sSmEB5RJcv57mQk2ahLm6x/m5+7VFZOSR4MaZTa06M=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_023445_931120_8CACEFD3 
X-CRM114-Status: GOOD (  20.34  )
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

The problem was diagnosed and this patch drafted with the help of an AI
coding assistant (Claude).

Fixes: 78d08697e393 ("mmc: sdhci-brcmstb: Add BCM2712 support")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Martus <artemmartus2012@gmail.com>
---
Tested on a Compute Module 5 whose U-Boot leaves the override disabled,
with the same check and wait on the Raspberry Pi rpi-6.18.y kernel:
100 of 100 warm reboots found the eMMC in under a second, with no
request timeouts and no warning from the wait; without the change, 10
of 10 found it only after 134 s. The tested build differs from this
patch only in the helper's name and in using dev_warn() rather than
dev_warn_once(). Mainline has no CM5 device tree yet, so on mainline
this is build-tested only (arm64 defconfig, W=1).

Raspberry Pi kernel pull request: https://github.com/raspberrypi/linux/pull/7836
---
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
index 7c17a3cd6a6c..e4171cf8a7ad 100644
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
base-commit: 7aa13b7bc3a4d1efc0cbe3d24233db2c033cbf01
change-id: 20261208-bcm2712-emmc-cd-power-378bb7c4b99d

Best regards,
-- 
Artem Martus <artemmartus2012@gmail.com>


