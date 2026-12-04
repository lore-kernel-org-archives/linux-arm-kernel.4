Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA12606A335
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OUPBCS/v;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxRnUddn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1wE8yTRQuUFAfxQcimBUfXZYhKAY7mafEjH/qNiWXiA=; b=OUPBCS/vpoxInT3ZvtEPeVetW4
	be72liHpALOA9+4bEgDnc1qPnRV8/wuHFPEVz43GcrfvNSTQjiToSEXjbM0ZrOxOpW0eJD2ymeR10
	IvPuH58H0VfHpa6lKJ/Y5mke+AsWbb23vzCHzsVh4cuBGNgYKSqvSouYLNLb8YmL3/wCGg4f4nUCm
	BEfTmGOA2t8YcrNWjZ/IIKFD4ukLHiw4U0VtsjG5IGXlVKN9yVxUOyJ5y5Kg3TEADIie4B8paMbfe
	RDii46uVmIi4HPw8Y/LKQgbgBDZkMto5ylPfsK2tDUpty8pRA1gQL0/6+UZdrlkbxR+zAkeJWACbU
	jKDcK++A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNbT-0000000GumQ-2i0j;
	Fri, 04 Dec 2026 07:21:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNb8-0000000GuiC-00oW;
	Fri, 04 Dec 2026 07:21:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0E83460F14;
	Fri,  4 Dec 2026 07:20:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796368848;
	b=P76Y+4PTuUTBg4TQ87c8WdhKVctUkbwq0i8FBcLhoxs8D+v8Tf9niZEMZ022bVfWEuCh
	 epYxXlE7VsBythyn7xewmZxdHYCOA7L/qoAG7Q2hELqXzywUkgsulZ51dWgTc1fsc0ygO
	 krkbYlyq69MVA3j3yCeLCXiQXQ2GaeLw5gHrRyeKJaJGbCfOsMXc/1HVmm/EOp/Y7Diqb
	 5ZQCbIckBkXrH6AHUMIDrJ+ctoFQhMEfs1nGqMi3+WSasCqHhJ5cQ9dJ5glTz5iJv46f1
	 i63M8qqR1o1AZGFLqwz4phjA/CMXWuFafBRpZLdTMasduPVz7YsxA46elsa3/2wtf6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796368848;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1wE8yTRQuUFAfxQcimBUfXZYhKAY7mafEjH/qNiWXiA=;
	b=Jd4J2U1gE2tTVZodA/His0DHMCB6krjMrkjteDKX3xXEDMeItUhanOn/EXkEDeW0vxcy
	 5wKF8BKQ9PM/gx2GmEJ6k6zVa4YZfOth92KcZ2nvQWiwM2qlWv3cqAvSRE13qh96aOPJA
	 L8M3bmuirQdxYYfs74+FM/sGJu9JRb/E/tv83mhkoTgHUXwxVm5XgPKtyjFv/FKYpVbZK
	 378iOT5T+sxaDbd39GHFieKdFr/JKsltQufLbvvmph/nMP8lwGJL8qvvbgXIMexJ1sUlW
	 c+aK/yqrf5DpbyN8w3K+AZ/6c/pPiUDvcFUlxEGfXK4asyhACmGJx7GylsuHBIe3V7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 239DF1F000C2;
	Fri,  4 Dec 2026 07:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796368848;
	bh=1wE8yTRQuUFAfxQcimBUfXZYhKAY7mafEjH/qNiWXiA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RxRnUddnJJ7q9X7pE1hfDi3tlpkiywMFN06NVyd17VmaANavcaqUdmgAL94WixVzu
	 mL84Si7XEQI5S/RqU5XlDflzI/Ic4QOgetdxxNEVAyxQjI8J1b/UGoLx2LWdrCADHo
	 k4ucpoczOmAIVG1Bj8ISo3RgfovP6CYCJ94JfJX+osMF39RNvh1mTejUuSz9IcvqIq
	 X/7LlspmEYNHWW78ll9u21wFRwxJix9KI5bn1m24BsX3TEBmli8AiWtCIZ3AiWw209
	 2AyF615RanNC7QFocnuAhjtM2IHAzc1SST4qe+OmEL9vvFDrCJBrNn41TrE5OjlHcM
	 sC6BFK1965ncQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 769904D98C;
	Fri,  4 Dec 2026 07:20:47 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 07:20:47 +0000
Subject: [PATCH v3] phy: rockchip: samsung-hdptx: Power down the lanes on
 phy_power_off()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-hdptx-lanes-pwroff-v3-1-541ddf143bb3@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NTQ6CMBgFr0K6toa2UIwr72Fc9Ocr1CAlLVYM4
 e62uGFhXE7y3syCAngLAZ2LBXmINlg3JGCHAqlODC1gqxMjWlJOCClxp8dpxr0YIODx5Z0xuNZ
 acWBGSElROo4ejJ036fX25fCUd1BTNuVFZ8Pk/HurRpJ3fwORYIIVNadaNlByUV3ah7D9UbkHy
 oFIdwr2W0GTwgCwpmFlBYbvFeu6fgAIqCKdCQEAAA==
X-Change-ID: 20261110-hdptx-lanes-pwroff-5ddc6e3fabb2
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Damon Ding <damon.ding@rock-chips.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796368847; l=3065;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=aITniBwEgcW5PcGEfehFK8+qmJwp9S8x2P1tWe+Tkcc=;
 b=YL6a00WgfrOoybqpYKuAQfmnZhTdli/B6dUdjcY6+8knT6dZYnnswZ4lWWneR9TLi4BEM20kX
 5YiZFAxtH3BBru92SO7bYIsA5GPKa3TJOgQLwVeK0LGXm6Zb5jUYBlq
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

Since the PHY became a clock provider, rk_hdptx_phy_power_off() only
drops the usage count, which the consumers of the PHY PLL clock hold
too. On RK3588 the VOP holds it while runtime active, so with another
output in use the HDMI lanes keep driving the link after HDMI is
switched off.

Disable the lanes directly in rk_hdptx_phy_power_off() and keep the PLL
running for the clock consumers.

Fixes: c4b09c562086 ("phy: phy-rockchip-samsung-hdptx: Add clock provider support")
Reviewed-by: Damon Ding <damon.ding@rock-chips.com>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an Orange Pi 5 (RK3588S), HDMI only, with KASAN: 20 HDMI
off/on transitions and 6 mode sets from 1600x900 to 3840x2160@120,
picture back every time; two s2idle and two deep suspend cycles resumed
with a mode set after each.

DP mode (eDP on RK3588) is not tested: the Orange Pi 5 has no eDP
output and I have no eDP panel. For DP mode the change is reasoned from
the code: the next link training re-enables the lanes (set_lanes) and
deasserts the lane reset (set_voltages) through phy_configure().

Developed with Claude (Anthropic) as a coding assistant; I reviewed and
tested it.
---
Changes in v3:
- Always disable the lanes in power_off, drop the DP check (Sebastian)
- Kept the Reviewed-by tags, this is the only code change
- Link to v2: https://patch.msgid.link/20261130-hdptx-lanes-pwroff-v2-1-fee377304ef6@gmail.com

Changes in v2:
- Shorter commit message (Damon); no code change
- Collected Reviewed-by tags
- Link to v1: https://patch.msgid.link/20261110-hdptx-lanes-pwroff-v1-1-c2f85b7e06a4@gmail.com
---
 drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
index 6879eecc5a9f..14bef86635d8 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
@@ -1768,10 +1768,24 @@ static int rk_hdptx_phy_power_on(struct phy *phy)
 	return ret;
 }
 
+static void rk_hdptx_lane_disable(struct rk_hdptx_phy *hdptx)
+{
+	regmap_update_bits(hdptx->regmap, LNTOP_REG(0207), LANE_EN_MASK,
+			   FIELD_PREP(LANE_EN_MASK, 0));
+	reset_control_assert(hdptx->rsts[RST_LANE].rstc);
+}
+
 static int rk_hdptx_phy_power_off(struct phy *phy)
 {
 	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
 
+	/*
+	 * The lanes are owned by the PHY consumer alone, hence shut them
+	 * down right away.  The PLL is shared with the clock consumers, so
+	 * leave its fate to the usage count.
+	 */
+	rk_hdptx_lane_disable(hdptx);
+
 	return rk_hdptx_phy_consumer_put(hdptx, false);
 }
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261110-hdptx-lanes-pwroff-5ddc6e3fabb2

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>



