Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BADC606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 17:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c/jmN3vk;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=bH2WAgqj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6CvpDyoG4+5GBDn1b6ku7vP7LRAeR3KUM2uNUIgg1iA=; b=c/jmN3vkLphwfLANVB9xucMAtT
	zcGsKqp/2ES+s+FWqYW6QFtJVPXFUDLUwIY2sEYAvX17w1Gs4+0WeMWBdOB671A/MjWVoFtPYjNoW
	+GVGAlgYZXxG5G2sQQPsbAvZbWTf+pOq9QQJi7eyLRa9Oxw2BCHCiFFhbKx4YWWp28JvTArfAZPXd
	KKKrZ1pJiXcLRw87lxEwgFglppjCk0BKIy7ZWoSPVNYOxUBGysAHBFM2KvizR8w2L65BL2WWxUg+n
	u7eDlsmQRoparxDGVmHOn1VGgh3ulTGewMdRQ0HSzjJRygMux7jAILUI6xKxb4Kv66nkLMKUw1M5d
	IJSLRyew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXLmK-00000000zmG-3BwP;
	Sat, 28 Nov 2026 17:00:00 +0000
Received: from xmbghk7.mail.qq.com ([43.163.128.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXLmH-00000000zlr-261l
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 16:59:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795885190; bh=6CvpDyoG4+5GBDn1b6ku7vP7LRAeR3KUM2uNUIgg1iA=;
	h=From:To:Cc:Subject:Date;
	b=bH2WAgqjpi5pQ1yt36j1Mj4ETKjKKuSbHNIc1laOEixRkZFQtf9Oc8sXjBWdiUla+
	 FbIvQ5SUi7AC9Zz7ULyCdEZ8aQKAGjBE1WT1wEH7rBWiR6W7GNuYZ5nVWFX+cFzOeF
	 zOAvxfksu6VuFqViFr8N5SVgBqzolaoFfP3VI+Fo=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id EEFAB4E8; Sun, 29 Nov 2026 00:59:47 +0800
X-QQ-mid: xmsmtpt1795885187tl2xyfc7h
Message-ID: <tencent_CC61965B59BD6B3C2A8B8259BDE2F6511205@qq.com>
X-QQ-XMAILINFO: NpXsOR072E/6/i9iG9kDWHaJ+epvP7/k3sARJsJtrDdIvxpFen0hAIjCVLvRGC
	 sZzzMVTT2l0M0CZF97r2mzAyJpmGjzA6Cl9ywJSyPTFtpibXjiUpwn4Xa5NkSzi6lnLgi+rkWfKb
	 +nDEMCcpkqQpTvFCN1kXxhvYN+7PiGlWjYGa4/rRdfAHn5Ix8LhQpCnCRGooEWWQmIBfLKKFk8lc
	 7nGQEIbeGSNvLr0WG5/OGkdBy7NRGRrXxiw4JZy2MJl1lNdaFNzny3poYKlUkWyAxHZ4dT4eP7Mp
	 LzXiU10tGLZB3WqRWQ/eA/3wEWMlfSXSS6/uZt603xpp4v0tHpp/2L9gdE9k/xWJiDxzxEIFLD/q
	 NXK6QW2r/xUSCwjDAebPgPPeths5RGpiIeG0HU/+rHHqDCNJsgHUs1g1IL6pbiY4sNWqQwGpcYGo
	 SAfUIQD1qb6l5aOtTShOLAqtlzSPYSjUkKgMcYdnwrpDy//V3hsvqtdjln+4jervtKfIEMjKCTON
	 tRcHGSIni/jroILofosrjHN2VGSnxm/n5lweMoBHfavzYITmXBsBIGc3griAdomUgtunhYkkMxGY
	 D40FDx7HYsanGfqpBKgg9ofXX21JNsXF6GpvmLwJ7wTrUZx2H/4xATQhFJuNPY8aMFWUi2c5qub7
	 lMAWgeUiEW2NVuwow38+MGeL8mmupDTTb+xlRIeem7ffgDTjoEAOMbDuFvcUHMDnG+Rqgao6tHez
	 jjnYlrW5pO44Bhzmg0no2d0yZ/sHFpcSr6hUvDwlk8tQCXUljW+mZOOrw5LmviNPzGYV17gXL4Pe
	 Aw4dB/BB4yeljsRfcmNVu2hlI1Gh0XUH7ZL1EW5q1cVFFsQY7r3XnJVsMsZwFK89VQvOmhr1bd+Z
	 zvWsghWwU8mgOZcX6/cYTrd6thBbuZ8KNvNvSUeEZdOytEBywUAZLbGVIpn5fnR+hMUnYohaGbF6
	 GMhkL7ixgVRt62MP5hKHLLxGLbq+cnRFQx7Busdl/NqeVCAoyqN1w9snNljLzgvsKYuNkQp9Y=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Yuwei Chen <2522445001@qq.com>
To: netdev@vger.kernel.org
Cc: MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net] net: ti: icssg-prueth: fix device node leak in prueth_netdev_init()
Date: Sun, 29 Nov 2026 00:59:47 +0800
X-OQ-MSGID: <20261128165947.320-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_085958_039316_754C3556 
X-CRM114-Status: GOOD (  11.40  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

prueth_netdev_init() looks up the PHY node by calling
of_parse_phandle() but never drops the reference to the OF node.
Let's fix it.

Fixes: 128d5874c082 ("net: ti: icssg-prueth: Add ICSSG ethernet driver")
Fixes: e654b85a693e ("net: ti: icssg-prueth: Add ICSSG Ethernet driver for AM65x SR1.0 platforms")
Cc: stable@vger.kernel.org
Signed-off-by: Yuwei Chen <2522445001@qq.com>
---
 drivers/net/ethernet/ti/icssg/icssg_common.c     | 2 ++
 drivers/net/ethernet/ti/icssg/icssg_prueth.c     | 8 +++++++-
 drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c | 8 +++++++-
 3 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
index 4a7d1a6f470b..5149493a0bf7 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_common.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
@@ -1752,6 +1752,8 @@ void prueth_netdev_exit(struct prueth *prueth,
 	if (of_phy_is_fixed_link(emac->phy_node))
 		of_phy_deregister_fixed_link(emac->phy_node);
 
+	of_node_put(emac->phy_node);
+
 	netif_napi_del(&emac->napi_rx);
 
 	pruss_release_mem_region(prueth->pruss, &emac->dram);
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.c b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
index c9659a3d40dc..f483535ba130 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
@@ -1717,13 +1717,16 @@ static int prueth_netdev_init(struct prueth *prueth,
 		ret = -ENODEV;
 		goto free;
 	} else if (of_phy_is_fixed_link(eth_node)) {
+		of_node_put(emac->phy_node);
+		emac->phy_node = NULL;
+
 		ret = of_phy_register_fixed_link(eth_node);
 		if (ret) {
 			dev_err_probe(prueth->dev, ret, "failed to register fixed-link phy\n");
 			goto free;
 		}
 
-		emac->phy_node = eth_node;
+		emac->phy_node = of_node_get(eth_node);
 	}
 
 	ret = of_get_phy_mode(eth_node, &emac->phy_if);
@@ -1791,6 +1794,9 @@ static int prueth_netdev_init(struct prueth *prueth,
 	return 0;
 
 free:
+	if (of_phy_is_fixed_link(emac->phy_node))
+		of_phy_deregister_fixed_link(emac->phy_node);
+	of_node_put(emac->phy_node);
 	pruss_release_mem_region(prueth->pruss, &emac->dram);
 free_ndev:
 	emac->ndev = NULL;
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c b/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c
index 7aab221fead0..1ea69cdfa36e 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c
@@ -811,13 +811,16 @@ static int prueth_netdev_init(struct prueth *prueth,
 		ret = -ENODEV;
 		goto free;
 	} else if (of_phy_is_fixed_link(eth_node)) {
+		of_node_put(emac->phy_node);
+		emac->phy_node = NULL;
+
 		ret = of_phy_register_fixed_link(eth_node);
 		if (ret) {
 			dev_err_probe(prueth->dev, ret, "failed to register fixed-link phy\n");
 			goto free;
 		}
 
-		emac->phy_node = eth_node;
+		emac->phy_node = of_node_get(eth_node);
 	}
 
 	ret = of_get_phy_mode(eth_node, &emac->phy_if);
@@ -877,6 +880,9 @@ static int prueth_netdev_init(struct prueth *prueth,
 	return 0;
 
 free:
+	if (of_phy_is_fixed_link(emac->phy_node))
+		of_phy_deregister_fixed_link(emac->phy_node);
+	of_node_put(emac->phy_node);
 	pruss_release_mem_region(prueth->pruss, &emac->dram);
 free_ndev:
 	emac->ndev = NULL;

base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
-- 
2.53.0.windows.2


