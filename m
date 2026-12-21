Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A87B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r7HSNDJK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAjiqnFG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4vkaLSNq5ZWixgLHd6vYl9UliI30J5Zu8M/moHGCJfw=; b=r7HSNDJK/U0LgyWrSRNKjaxAwn
	VwRiGNt/4q7+P6ZaslMWkWiJyTPFqjLWfynSAmn3bHjAOhZ+JfZkyXdJNaWkAO2tbjf4kwbhu1K8r
	Gf6tzVhVO7e33ZeGr1DhSg+5zGCoPFK9N61bOzKkkHsizwOJ0nWNrGIt/DV3TnoZomM42Lp89nQ6s
	9kbcAV2nQN3kpymqkRq7q16WRPZi7zy3RrkRgQ6eflc4H/8vCWIN74eqPnzru2FZbjhe7TThMXZDQ
	1q66ck3qydov4SM25A8XeE2ptO28Ucs1e0hZHgtT3gL9Qys8PA89xFpzT1EnPNmXnp1rKfCVOFnvJ
	Nfl/hHxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdDm-000000084Lq-2LRd;
	Mon, 21 Dec 2026 13:14:34 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdDl-000000084LQ-0Q8N
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:14:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3183260D74;
	Mon, 21 Dec 2026 13:14:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 459ED1F000D9;
	Mon, 21 Dec 2026 13:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858871;
	bh=4vkaLSNq5ZWixgLHd6vYl9UliI30J5Zu8M/moHGCJfw=;
	h=From:To:Cc:Subject:Date;
	b=XAjiqnFGLiBAF7sTqKBM4focYgsHTL3DkCdX/Ta/AjXJzhiPUIE6aw/OtZhH9Lbw6
	 +0UAanWaZQJ5G6ioL16RKEdFlEvbo+oCoBpstVCNqoPR0x2TiyZHZrXUd5hN8sRrXz
	 vwlRJzwHAmsRx9Y+Mn27TE9HoODlig1ZuRQQEh2P7azeEOHatuXmb0062eqQQJTnGK
	 OlUr6/c1VBHJG7PiBnShnEhHZgQT0RQ7BAhvGp9EX7j9snbLQ3vDAg7kqdP1I43HJI
	 9HB6xs3Zy9z5w0YXUD1X3cIlaNL+qSxnoAQZjAvf1UrZ65uNIKPsSv6zNgtxlY/j0x
	 PQUMem5g1/eMQ==
From: Chen-Yu Tsai <wens@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>
Cc: linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Mon, 21 Dec 2026 21:13:56 +0800
Message-ID: <20261221131357.2904549-1-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 04b93ac5f082 ("pinctrl: sunxi: use automatic voltage detection on
A733") writes 0x55555555 (0b01 per two-bit field) to GPIO_POW_MOD_SEL
and SGPIO_POW_MOD_SEL, following the field descriptions in sections
18.14.6.1 and 18.14.7.20 of the A733 User Manual.

However, those register field descriptions contradict both the hardware
reset defaults (0x2 / 0b10 for every bank in sections 18.14.6.1 and
18.14.7.20) and section 18.14.4 ("Configuring Group Withstand Voltage"),
which states that the GPIO groups default to adaptive mode and that
"In adaptive mode, each bit is set as 10 in GPIO_POW_MOD_SEL."

Hardware testing on a Radxa Cubie A7A (discovered while debugging eMMC
initialization failures with a coding agent) confirms that 0b01 actually
forces 3.3 V mode rather than automatic detection:
- On 3.3 V banks (such as PH for RGMII on Orange Pi 4 Pro and Cubie A7A),
  0b01 worked by coincidence because it matched the 3.3 V rail.
- On 1.8 V banks (such as PC for mmc2 eMMC on Cubie A7A), 0b01 and 0b11
  leave the pads in 3.3 V withstand mode, causing high-speed signal
  degradation and eMMC initialization failures (-84 / -EILSEQ at 50 MHz).
- Writing 0b10 (0xaaaaaaaa) enables adaptive mode as intended, restoring
  1.8 V eMMC at 150 MHz 8-bit HS200 while keeping 3.3 V banks (SD card
  on PF and RGMII Gigabit Ethernet on PH) working simultaneously.

Write 0xaaaaaaaa (0b10 per bank) instead of 0x55555555 for
BIAS_VOLTAGE_PIO_POW_AUTO. Hardware-tested on Radxa Cubie A7A (A733).

Fixes: 04b93ac5f082 ("pinctrl: sunxi: use automatic voltage detection on A733")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Another case of the user manual being wrong.
---
 drivers/pinctrl/sunxi/pinctrl-sunxi.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
index 3b48c214add8..16d70a0fba58 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
@@ -1680,9 +1680,13 @@ int sunxi_pinctrl_init_with_flags(struct platform_device *pdev,
 	if (IS_ERR(clk))
 		return PTR_ERR(clk);
 
-	/* Select auto (01) for every bank, including shared VCC-IO. */
+	/*
+	 * Select auto (10) for every bank, including shared VCC-IO.
+	 * The manual's register definition is wrong. Follow the value
+	 * given in the "Power Configuration" section instead.
+	 */
 	if (desc->io_bias_cfg_variant == BIAS_VOLTAGE_PIO_POW_AUTO)
-		writel(0x55555555, pctl->membase + pctl->pow_mod_sel_offset);
+		writel(0xaaaaaaaa, pctl->membase + pctl->pow_mod_sel_offset);
 
 	/*
 	 * Seed the output latch shadow from the hardware so pins the
-- 
2.53.0


