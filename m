Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F26606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 17:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CHPsmnsr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOqyYHVX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j9MxUvNJubPH4QmJjFxqXwfWJ2eaM+OK9NJ2IRa8qbY=; b=CHPsmnsr9R/Zv0Mly3cUMadN3c
	VZYeWv/5md/nJgwXtXIi28XlOhIM+zj4qdynMMgpTcAMcDhlQOU8CcZCcOhxx3UOjVYsNyNUMA8hN
	QIksmMj7d8PWhMNxCH1kaz9jJkmN6vNfCC9DapYQew2Os/eO7H+pX1Ed37UjC9FsmMXSASf4LCy/1
	pPTdQ9Dsix+3XmykoZ2/ONbeJ1wqDzZ4js+92Ypf50TxSHG3A6sFEx5v82n95FxUJvr/LtJnVtqg0
	b7+TIqhvIX994FcJggcfaouiPtEc5LEq5ITtVp6wSJhpFrSn50AhAG6xDtt2lZmQ+LXokuYtRjt/0
	s5bulaqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXMMj-000000013dX-3fAj;
	Sat, 28 Nov 2026 17:37:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXMMN-000000013TI-3SFt
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 17:37:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46CA4612AE;
	Sat, 28 Nov 2026 17:37:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795887434;
	b=FfHgowmU0AgkwmztHaGmf1AEJyNXLYKnEcJNzhSfuylAtPxQcHkcP65Qzp/Q3C8q3ZGC
	 8n4D8mBJEf5hvfZNsW7eElV33WEcnmWg9wajCLlMsXtqcCFUViZxWcgCX4CaZbW+MasXO
	 Ba0bQh24JCg9pOLIxG6ivEqw74waPlASuTto68SeeeqCrAOVQY+UqHNEK8WKhtjm/Mgjk
	 I6jvsAp/G2A659s09/SWn+fIq+zygtrozURHfQNiv6TaPf1RHYBLlz3DOnW+ZPjHIJKAd
	 9t5h8SLSqcBDpx+tgaqzjsz940m5nYGeRHiwAAj3xmhl7seE6msV7/QMln9rgg+zy9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795887434;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j9MxUvNJubPH4QmJjFxqXwfWJ2eaM+OK9NJ2IRa8qbY=;
	b=luJHr7aZuKkRWL8OKKU1PdvPq8LsdpIbwPuOiH52UhFNRdo8+ouyai9Bmg23bMM1l5fY
	 UWGjcArRsid1Yvk4RVURnef7c4VHnRBDrlzFH+nXCtPf5v7sgZAmRZfXfmFPwLiUxdpRO
	 Akoe9dlecNoU79H+ylQOZbvhKtMQvmOHd9MDuT8upP5ux/jkNO/01nqPUSMwfT/5Igqmd
	 f+XyHK2nQ9gBR1//iBNMPf5o9TleTd4nZdVRz1XPwi9gYsqYUjdN70XqCor5ys3KQhy9z
	 NR3cVuKvrdWPeCGC2JT1SPCTAsGqEAJpufJgHS65CERIH375ihJTkcMWOy38MjazNEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27AF61F00893;
	Sat, 28 Nov 2026 17:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795887434;
	bh=j9MxUvNJubPH4QmJjFxqXwfWJ2eaM+OK9NJ2IRa8qbY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oOqyYHVXxZW0eX6jN+UrRblpWxHeu/yLd6pi7tKcucIdDejiIvLGrWfNAfp/FnrXW
	 BO4fz2+aPeYrA8iK+UKOtW9SY08P2ZSjOi2y9BFou96GmZNQkgw7QNvfzgjBWGFqsV
	 jUZVc+VSMs0hO6mE6ZWxqfgm1jBzGHreK2wvnGXbeX7j72Ph3Z1EkeGKrDzUtvAJjJ
	 cuAtAHhzrhlZDMaiai4nYHBYHG4YWiKgwWtdvwsH9a7GlRXoA0pAOsxzpVwwDPONML
	 PpKf7gm//pvnpOmJTwWsTqjJmXAborBYR+D3rSeeaIQKxpsx7MbisMyu8e3c8y+Lrz
	 kxkOK04JDyQ0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B02684E1A3;
	Sat, 28 Nov 2026 17:37:00 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 17:37:00 +0000
Subject: [PATCH net-next v5 1/6] net: stmmac: dwmac-sun8i: Put the EPHY
 clock and reset after the MAC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-sun8i-emac-mux-uaf-v5-1-0869f2ccdb8b@gmail.com>
References: <20261128-sun8i-emac-mux-uaf-v5-0-0869f2ccdb8b@gmail.com>
In-Reply-To: <20261128-sun8i-emac-mux-uaf-v5-0-0869f2ccdb8b@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-stm32@st-md-mailman.stormreply.com, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795887420; l=2186;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=b8p9lz3zAv6zupWMcRQ8N3WEXAxq9R0CfxkU1Sr3FIU=;
 b=baod/pA3put8iaWYuTGkNEVskEqoo1OXc6gpGAldGnvaO1NtT8IGK9FCUWGnaAyEfE5fpXqUH
 S4XtvhUnilzC5h93nD6ZgDQ45uR0eoSnZDPnidLU+d4Ww/GSoPcH7Ed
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

sun8i_dwmac_exit() unpowers the internal PHY through ephy_clk and
rst_ephy, but the probe error path and sun8i_dwmac_remove() put both
before stmmac_pltfr_remove() calls it. If mdio_mux_init() fails after
the scan of the internal bus has powered the PHY, this is a
use-after-free.

Put them after stmmac_pltfr_remove(). The explicit unpower in remove()
is then redundant.

Suggested-by: Chen-Yu Tsai <wens@kernel.org>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 613199da57c1..26744693e93f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -1256,7 +1256,7 @@ static int sun8i_dwmac_probe(struct platform_device *pdev)
 		ret = sun8i_dwmac_register_mdio_mux(priv);
 		if (ret) {
 			dev_err(&pdev->dev, "Failed to register mux\n");
-			goto dwmac_mux;
+			goto dwmac_remove;
 		}
 	}
 
@@ -1264,12 +1264,11 @@ static int sun8i_dwmac_probe(struct platform_device *pdev)
 
 	return 0;
 
-dwmac_mux:
-	reset_control_put(gmac->rst_ephy);
-	clk_put(gmac->ephy_clk);
 dwmac_remove:
 	pm_runtime_put_noidle(&pdev->dev);
 	stmmac_pltfr_remove(pdev);
+	reset_control_put(gmac->rst_ephy);
+	clk_put(gmac->ephy_clk);
 dwmac_syscon:
 	sun8i_dwmac_unset_syscon(gmac);
 
@@ -1282,14 +1281,12 @@ static void sun8i_dwmac_remove(struct platform_device *pdev)
 	struct stmmac_priv *priv = netdev_priv(ndev);
 	struct sunxi_priv_data *gmac = priv->plat->bsp_priv;
 
-	if (gmac->variant->soc_has_internal_phy) {
+	if (gmac->variant->soc_has_internal_phy)
 		mdio_mux_uninit(gmac->mux_handle);
-		sun8i_dwmac_unpower_internal_phy(gmac);
-		reset_control_put(gmac->rst_ephy);
-		clk_put(gmac->ephy_clk);
-	}
 
 	stmmac_pltfr_remove(pdev);
+	reset_control_put(gmac->rst_ephy);
+	clk_put(gmac->ephy_clk);
 	sun8i_dwmac_unset_syscon(gmac);
 }
 

-- 
2.55.0



