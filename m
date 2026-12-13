Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06166606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 03:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UZKi7bDi;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rxp0+s00
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=InJ+/hSwXGm5Qx3unxJAxK7hhgEchpTBGEfLPYLRpDk=; b=UZKi7bDiZWzYB9qtuYBCXpg3BP
	2iTZpzrM3Jlr+FuHxtJzuKqN3DxoVkXDFzrK6qhQDT9ZK86eDauqSA/c3tZNsbsT7v7P6kHUI8G2b
	vesuB5Yj8SqI/NdJTnam6mS7otnzbUWIYFUzodINnnJ48Rp33mPnhd328FtUuaBQhG5sn8FQTSl9j
	hCuCYB4LQiuzjibVOoKI4vDJ7tfyjzDZg9x9tFjjtA7y9Fmm7yQakjoYtDEvXJ7VygrfYEUP8HHaQ
	q4qOu6exhNDbIbe3t/mUzI1E0mctMaX91IGhtcyQ7TOeTwHFlyYSKp1lvihAiHbwepHOqPvldxpaQ
	VimYRICw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcaKx-00000003vj8-05lV;
	Sun, 13 Dec 2026 03:33:23 +0000
Received: from m16.mail.163.com ([220.197.31.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcaKt-00000003vih-3QTb;
	Sun, 13 Dec 2026 03:33:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=In
	J+/hSwXGm5Qx3unxJAxK7hhgEchpTBGEfLPYLRpDk=; b=Rxp0+s00WS24x+8RNo
	fSbKvTvcVBSUrMgzj2JgVibUIHJrAokf9CZbQERi95QZCtB4mptoq6j9rlwUidSd
	IpY0kgFdJPZWClZ8LISkR0NIfdzkayaN5CA7JbBlIajoPwYX9aSgx4MLfaeT9us5
	7vU4XThjbpTSyxEjoSaA+ZgKo=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnmn_SER5rZIktLg--.22288S2;
	Sun, 13 Dec 2026 11:32:36 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: maxime.chevallier@bootlin.com,
	heiko@sntech.de,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	p.zabel@pengutronix.de
Cc: linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net-next] net: stmmac: rk: Fix PHY reset control leak on probe failure
Date: Sun, 13 Dec 2026 11:32:29 +0800
Message-Id: <20261213033229.799892-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PygvCgCnmn_SER5rZIktLg--.22288S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1UZr13Kr13tF4ftw13urg_yoW5Xw4kpa
	yDAay29rWxXr1fKa1FyrWkZFyrAw1IgFyYgr4xKwsa9FySy34DJFnYvFWFyryrArWkWa43
	Jw1jyF1kuFsrCr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U1OJOUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7hbbe2seEdYnewAA32
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_193320_328689_DC874543 
X-CRM114-Status: GOOD (  11.48  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rk_gmac_setup() acquires a reset control from the PHY node. If
rk_gmac_clk_init() or rk_gmac_init() fails, probe returns without
calling rk_gmac_exit(), causing a leak.

Fix this by using devm_add_action_or_reset() to release the reset
control and removing the explicit reset_control_put() calls.

Sashiko flagged this leak. Code inspection confirmed both error paths.
Compile-tested passed.

Fixes: fecd4d7eef8b ("net: stmmac: dwmac-rk: Add integrated PHY support")
Link: https://lore.kernel.org/netdev/93e351e3-5a91-4725-bfa8-1bd0920964e6@bootlin.com/
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
This follows up on the review of the PHY clock fix in commit
ad34f9a4feae ("net: stmmac: rk: Fix clock reference leak on probe failure").
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
index 051f338bb71f..c9f9eebb8a6c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
@@ -1347,6 +1347,11 @@ static struct phylink_pcs *rk_select_pcs(struct stmmac_priv *priv,
 	return xpcs_to_phylink_pcs(priv->hw->xpcs);
 }
 
+static void rk_gmac_put_phy_reset(void *data)
+{
+	reset_control_put(data);
+}
+
 static struct rk_priv_data *rk_gmac_setup(struct platform_device *pdev,
 					  struct plat_stmmacenet_data *plat,
 					  const struct rk_gmac_ops *ops)
@@ -1463,6 +1468,11 @@ static struct rk_priv_data *rk_gmac_setup(struct platform_device *pdev,
 			if (IS_ERR(bsp_priv->phy_reset)) {
 				dev_err(&pdev->dev, "No PHY reset control found.\n");
 				bsp_priv->phy_reset = NULL;
+			} else {
+				ret = devm_add_action_or_reset(dev, rk_gmac_put_phy_reset,
+							       bsp_priv->phy_reset);
+				if (ret)
+					return ERR_PTR(ret);
 			}
 		}
 	}
@@ -1487,7 +1497,6 @@ static struct rk_priv_data *rk_gmac_setup(struct platform_device *pdev,
 	if (ops->init) {
 		ret = ops->init(bsp_priv);
 		if (ret) {
-			reset_control_put(bsp_priv->phy_reset);
 			dev_err_probe(dev, ret, "failed to init BSP\n");
 			return ERR_PTR(ret);
 		}
@@ -1718,13 +1727,9 @@ static int rk_gmac_init(struct device *dev, void *bsp_priv)
 	return rk_gmac_powerup(bsp_priv);
 }
 
-static void rk_gmac_exit(struct device *dev, void *bsp_priv_)
+static void rk_gmac_exit(struct device *dev, void *bsp_priv)
 {
-	struct rk_priv_data *bsp_priv = bsp_priv_;
-
 	rk_gmac_powerdown(bsp_priv);
-
-	reset_control_put(bsp_priv->phy_reset);
 }
 
 static int rk_gmac_probe(struct platform_device *pdev)

base-commit: 80aae0ee2c1cdd80d8233030a9f08f4a3aae5d3d
-- 
2.25.1


