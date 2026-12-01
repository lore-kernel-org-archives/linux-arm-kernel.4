Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2B0606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X8sEWjf8;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LKikZqcC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hAam+TiwawQwuC/ujk2Q7G1jfo4L54vnjJWiVsK5QBc=; b=X8sEWjf84Fwd/ECSinOwqejUO6
	IekHl+s66W/Iri2js1qYLP2CLV8dd+tk6r0JxXnPdRJjbrJgmvLpz8R2XlGg1bXd454gbuLFJuOJi
	hB9UOz2hLQuflvxIJmYjKe+xZTDi3XrMw2LJgURbETwB5wuNYA/LH4pUY7Dv5EP/L94BlQD5dtBfV
	iAgPlEzhhA/w/Xvkac7+nSaKfMFpKRhC46zH0Oc1mL3gYL1iYQ9dvmd1AenvixJzT//F8GHVzCbHC
	20WQRrDuvkFRCOprNZdQZNP1NYvXGZhLC1HeACWtOb7y/VXYgXfAPPM19Puu9gF2Xb+nJZUsmgMEf
	N4gl0egw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJG1-0000000713z-0lSK;
	Tue, 01 Dec 2026 08:30:37 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJFw-000000070yt-32zY;
	Tue, 01 Dec 2026 08:30:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=hA
	am+TiwawQwuC/ujk2Q7G1jfo4L54vnjJWiVsK5QBc=; b=LKikZqcC7bGTrjpXPA
	MNUHzJErgguqBz7+bNKQlwrNXLkAgQ36Sf+giz5lw11Yho0rrep9wvysKkE0DVzq
	zYNlMUGVjp3avqBNqZ+7bNj5YAPWu9LITO6PuP66k3PAnvEV3jvsWL2hvu7ABd+2
	Km+8QmnxZSns/j+M8LpZSL62Y=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnj9FyhQ5rP3nVMQ--.47674S2;
	Tue, 01 Dec 2026 16:29:40 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: heiko@sntech.de,
	maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	david.wu@rock-chips.com
Cc: linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net] net: stmmac: rk: Fix clock reference leak on probe failure
Date: Tue,  1 Dec 2026 16:29:32 +0800
Message-Id: <20261201082932.3199297-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnj9FyhQ5rP3nVMQ--.47674S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr18uFW3Aw43Jw1rXFW8Zwb_yoW8Aw43pa
	9rAay7tryxXr1xK3Z8trWkZFyrA34IkFWFg3WSyws3WFn3CrWUKryqvFWvyF15ArWkW3W3
	Jw1UAFn7C3WDGrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U1OJOUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RTcfGsOhXRbGgAA3M
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_003033_618338_77FE8307 
X-CRM114-Status: GOOD (  10.02  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rk_gmac_clk_init() acquires a clock reference using of_clk_get().
If the subsequent platform init callback fails, stmmac_dvr_probe()
returns without calling rk_gmac_exit(), leaking the clock reference.

Fix this by using devm_get_clk_from_child() and removing the
explicit clk_put() from rk_gmac_exit().

Found it by self-developed static analysis tool and compile-test
passed.

Fixes: fecd4d7eef8b ("net: stmmac: dwmac-rk: Add integrated PHY support")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
index a37df5767d84..82aed5df1eb5 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
@@ -1168,7 +1168,8 @@ static int rk_gmac_clk_init(struct plat_stmmacenet_data *plat)
 	}
 
 	if (plat->phy_node && bsp_priv->integrated_phy) {
-		bsp_priv->clk_phy = of_clk_get(plat->phy_node, 0);
+		bsp_priv->clk_phy = devm_get_clk_from_child(dev,
+							    plat->phy_node, NULL);
 		ret = PTR_ERR_OR_ZERO(bsp_priv->clk_phy);
 		if (ret)
 			return dev_err_probe(dev, ret, "Cannot get PHY clock\n");
@@ -1637,14 +1638,10 @@ static int rk_gmac_init(struct device *dev, void *bsp_priv)
 
 static void rk_gmac_exit(struct device *dev, void *bsp_priv_)
 {
-	struct stmmac_priv *priv = netdev_priv(dev_get_drvdata(dev));
 	struct rk_priv_data *bsp_priv = bsp_priv_;
 
 	rk_gmac_powerdown(bsp_priv);
 
-	if (priv->plat->phy_node && bsp_priv->integrated_phy)
-		clk_put(bsp_priv->clk_phy);
-
 	reset_control_put(bsp_priv->phy_reset);
 }
 
-- 
2.25.1


