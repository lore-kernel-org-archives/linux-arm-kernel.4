Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B76D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 22:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a91+cbcY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3QSEFIP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7sm1LAnjAAGHxCx2FgNNVEwiiZeByzwNfAhNDPr6R9U=; b=a91+cbcYD5QoXZQJigPBbWBdB3
	V+cCDM0uAPO4IqtfmSg7NkIH8OQDH9DCd+GsqFG09CxmO++HuK5KefEjoJqO1rxqy9OIdBksvpUeI
	81usa2XqEU82zksZ5kLePsjiXBYH8xBgGSRw0KxaG3/dToYZwacurXKBgUW5rCLUX7KL0I0ABHoMW
	CC39x+FaaOv0a9WwN9hraepGnEFQBj0MEgmTP4DcuKxbm6a/gAow7ZaBMDf9Nw5xd4RJQxpNgsi7Z
	M5BTFiW/TmfBjGlK7NyjncwrpCuvptCSSMSprJ6tcHNB7A3SsH14IsdAeyYmHCwSBFuD5mXjYxMFz
	w6w66zkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Zn-00000005xUG-0inS;
	Mon, 30 Nov 2026 22:10:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Zm-00000005xU3-0kch;
	Mon, 30 Nov 2026 22:10:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6981F60EE7;
	Mon, 30 Nov 2026 22:10:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796076621;
	b=pd6h7EThJA2U84uapAyS08kDcdL4g9y4By7EQ8FHF37y0pgK60AsmD+uTd6LZyalmq+x
	 DlTZ9w7jitneu6+MsAd+XvFNmR5QIVqol3JksBfYxTBBvpMi6o+s1ZjvVetX1PCAG3AOz
	 +nRxm4v4uZW5ERWbK7Yx+WZMDSKpTdJnVaWCNRhHz3oaHirwefunrZaNkaqcm0AubWU/l
	 /dZJqeWbq+COZEsG3KXBwAWPEdQALvTJa/IE/Mkm3SS0Xwcg1NY2DPPdEd0TY533IKU6v
	 M+G3P6n9/nkBb6IVyoMy2/Aj/3MnT+AtoTuv44GGX3+wGvBBQ8cAQ8/R1uAvaWYP4dg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076621;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7sm1LAnjAAGHxCx2FgNNVEwiiZeByzwNfAhNDPr6R9U=;
	b=YY+rCTCIcTQixcWVDDncLRief4COMYUKrjeqzrOccG78URsJsy9LFSDYdyYh8AYkDxwY
	 HVvZT1Kk2N60qjPXyrUnZoPXa9m8R+14QFfRRsfzEtiD68GPBo/+rIAnmQU6/u/wzgvZl
	 WkdermMGvRld80AGKchIzPy7hSlqUYBKY9Lx9agLvoE0ao1N7IiustnZ3A8mRxGQPIzCM
	 TquRYCFWoKaQnX07yJAl6pqnKSJASF/yAmHM+x5n098402AYwOfnpXtPRUgVlK5GGOiLy
	 SCdCJ5YbBmi1o4D7K/EK34OVV0qUhyBuC4IFmvK1M251yac+XEhNNs7KMkrlsW2YwIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EBDDF1F0089A;
	Mon, 30 Nov 2026 22:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076621;
	bh=7sm1LAnjAAGHxCx2FgNNVEwiiZeByzwNfAhNDPr6R9U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=U3QSEFIPE4zGi7RNoajHdTxoGr7vVOxK8IvJVVPU2HlTKHY35rzie8HHCI7xFnS6f
	 d5OpH4Zxv+VsFZMia6JqVhkN/mMvahVrVV8NsHEcSGsJAfljGyTU1Tc2JaP6fWa137
	 a6uRZmdz6R0FHv9YZ+B/E4L76odqZPF/b2DnAY5Mh7a7QrQEGM/TZe4oQOUZ0A/HaW
	 ez5jdt1ZTiymH1uftIGxJSyHJhk0FC+BZqhRXNcE3vXYFnjjyG2q7XEUnkfs/vvR7/
	 9X4NfROA2xl5proRvrwno1ECF/12MDPjQ83ATSyDtmdnZ9VCbSda3gzgRS/FlBhmky
	 qk+XyUoEGGQwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A2604EA48;
	Mon, 30 Nov 2026 22:10:07 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 22:10:06 +0000
Subject: [PATCH v2] phy: rockchip: samsung-hdptx: Power down the lanes on
 phy_power_off()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-hdptx-lanes-pwroff-v2-1-fee377304ef6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2jG0ChpX/odh0ccUxgBtWkQM4
 d8F3Ls8ybnnzpAoMiW4ZTNEGjmx71eQhwxMo/qakO3KIHNZCiFybGwYJmxVTwnDO3rnsLDWlHR
 ySmsJ6zBEcjzt0Uf14/TSTzLDVtqMhtPg42d/HcXm/T0YBQo00l0LfaG8VOd73Sluj8Z3UC3L8
 gVn4a9ixgAAAA==
X-Change-ID: 20261110-hdptx-lanes-pwroff-5ddc6e3fabb2
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Damon Ding <damon.ding@rock-chips.com>, linux-phy@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796076607; l=2576;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=Xhg05OARGgha7fJKcNt8qWPIaLG/FBx85kBz8bSMms4=;
 b=BPOlIsey2zcApXWyh1naldKOgkctA5taEXdOT3sGrNEC29t+ms3WTMeeNslrur8JYay1zkTaD
 Ao7T2daoTr8DXrsFDKzRXpRDAZ9wlIZljrX/3FnfE2K3eWJdKeEHiMG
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
running for the clock consumers. DP mode is unchanged.

Fixes: c4b09c562086 ("phy: phy-rockchip-samsung-hdptx: Add clock provider support")
Reviewed-by: Damon Ding <damon.ding@rock-chips.com>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an Orange Pi 5 (RK3588S): 102 HDMI off/on transitions over a
range of TMDS modes, picture back every time, lanes off (LNTOP_REG0207
= 0) while off; three suspend-to-idle cycles resumed normally.

Developed with Claude (Anthropic) as a coding assistant; I reviewed and
tested it.
---
Changes in v2:
- Shorter commit message (Damon); no code change
- Collected Reviewed-by tags
- Link to v1: https://patch.msgid.link/20261110-hdptx-lanes-pwroff-v1-1-c2f85b7e06a4@gmail.com
---
 drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
index 6879eecc5a9f..751bb503dcfe 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
@@ -1768,10 +1768,25 @@ static int rk_hdptx_phy_power_on(struct phy *phy)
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
+	if (phy_get_mode(phy) != PHY_MODE_DP)
+		rk_hdptx_lane_disable(hdptx);
+
 	return rk_hdptx_phy_consumer_put(hdptx, false);
 }
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261110-hdptx-lanes-pwroff-5ddc6e3fabb2

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>



