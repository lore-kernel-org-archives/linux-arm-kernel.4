Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263AE606A693
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HJlvGEOw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Btz3Aum/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vbPozrZV28VLNJoveG5gSYcZY+Hez4sq0c1KK+HgF5E=; b=HJlvGEOwjW7vTcpLRCbzI0/dQe
	DB/3yiYb2ditu1r4T086fjmi5K5Bl2j9MBHcuKOlBZ4kmbcS9FH+Zt++37PvHXIgZiVqCkqMWJfUi
	5ZizjwOwQgiF8optvKOz0h0G9/je4YNWCz87oLxTl+/pK2BBwfNLqw09HD/R/1RKq7pAxBTgPwO01
	Uqn2BW7qh7htgAAZ7Ol2P+PhswgXhwJcc7jeJ48Q4nc/Tl9FjaYxzsy8zv+yr3eb8umzxhLHMdDcJ
	hFs06HHe8cslJ6yU3MWwQ2Y+URV9698iLg9+QO653XNCCS+j2we85xKjJxXjEwcOXo6idHYaXqoH2
	fw2Ib8YQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawe4-00000009JY3-2QOi;
	Tue, 08 Dec 2026 14:58:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawdg-00000009JLy-3cGB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:58:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40CFD62618;
	Tue,  8 Dec 2026 14:57:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A84A41F00A1B;
	Tue,  8 Dec 2026 14:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741876;
	bh=vbPozrZV28VLNJoveG5gSYcZY+Hez4sq0c1KK+HgF5E=;
	h=From:To:Cc:Subject:Date;
	b=Btz3Aum/3061dzyn4Qi1HjwJdMRlA6u18NR6TNgJ4yvq3W5svW4tx3hZGb5xAcvQA
	 T5AKEjsiIJxKdnakoETfNq7UmuJ0hfROdsl3vBRbmnwxEk2yo1Pwo3hyDW/WdNzGnw
	 ZMGJ4OxS38Ent1qLun3bd5G72yekS2nMKzXI7SJ1qkNmOUqP71NewSCpybO9Db+laA
	 jHKZrypAH1PhmxEqiRFF4xQXuiQTomGxNRhGQax6IaroisLib57frU/ItZ7qA6dzN/
	 xD74oQ/9xRhzzDaiTsV2LWAW2mKNkOdPNpg5/SmRVEjxZ7PZX2vu5sMfE0mlPKDCzk
	 lGHaEHVfbrfvA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Christian Marangi <ansuelsmth@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net] net: stmmac: update dev->mtu before reopening interface on MTU change
Date: Tue,  8 Dec 2026 22:57:47 +0800
Message-ID: <20261208145747.2358314-1-wens@kernel.org>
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When changing the MTU on a running interface, stmmac_change_mtu() tears
down and reopens the device via __stmmac_open() before updating dev->mtu.
__stmmac_open() calls stmmac_core_init() (e.g. dwmac1000_core_init()),
which inspects dev->mtu to program MAC jumbo frame control bits such as
GMAC_CONTROL_2K and GMAC_CONTROL_JE. Because dev->mtu still holds the old
value at that point, jumbo frame bits are not updated until the interface
is bounced down and up again.

Update dev->mtu before calling __stmmac_open() and restore the previous
MTU if reopening fails.

This patch and commit message were drafted with Antigravity (AI coding
assistant) under the author's direction and review, compile-tested with
W=1 C=1 on arm and arm64, and hardware-tested on Rockchip RK3328
(ROC-RK3328-CC, DWMAC1000) and Allwinner H616 (Orange Pi Zero 2,
dwmac-sun8i) by raising MTU on a running interface.

Fixes: 347007968744 ("net: ethernet: stmicro: stmmac: permit MTU change with interface up")
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index b3524d46863d..f1000259475c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -6386,6 +6386,8 @@ static int stmmac_change_mtu(struct net_device *dev, int new_mtu)
 	 */
 	if (netif_running(dev) &&
 	    (dev->mtu > ETH_DATA_LEN || mtu > ETH_DATA_LEN)) {
+		unsigned int old_mtu = dev->mtu;
+
 		netdev_dbg(priv->dev, "restarting interface to change its MTU\n");
 		/* Try to allocate the new DMA conf with the new mtu */
 		dma_conf = stmmac_setup_dma_desc(priv, mtu);
@@ -6397,8 +6399,14 @@ static int stmmac_change_mtu(struct net_device *dev, int new_mtu)
 
 		__stmmac_release(dev);
 
+		/* Update dev->mtu before reopening so core_init() sees the
+		 * new MTU when programming MAC jumbo frame limits.
+		 */
+		WRITE_ONCE(dev->mtu, mtu);
+
 		ret = __stmmac_open(dev, dma_conf);
 		if (ret) {
+			WRITE_ONCE(dev->mtu, old_mtu);
 			free_dma_desc_resources(priv, dma_conf);
 			kfree(dma_conf);
 			netdev_err(priv->dev, "failed reopening the interface after MTU change\n");
@@ -6408,9 +6416,10 @@ static int stmmac_change_mtu(struct net_device *dev, int new_mtu)
 		kfree(dma_conf);
 
 		stmmac_set_rx_mode(dev);
+	} else {
+		WRITE_ONCE(dev->mtu, mtu);
 	}
 
-	WRITE_ONCE(dev->mtu, mtu);
 	netdev_update_features(dev);
 
 	return 0;
-- 
2.53.0


