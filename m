Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE03606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 04:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OXjAcqnr;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=EgY2uKxd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QZmMQgX8ShjscX6A7iS+XVt0YIRA9svPAxHE8QJOgpI=; b=OXjAcqnrYArH+G
	HPfPELfjYWOTLZB8vFkTO1J/huvCw36K6daWnPnLl9DZ9Jk2VEuPcY5KP8Bi2bh7jSX2cpgEAN1sC
	qovhzupDCVbSq63vDhisiGJTyRxiK3V2DZcuppZk/rXB92oL6y/yk5gEsBH4Z0ypmCqC3xc/kZpCZ
	l8cXjgwHAUuZ3MVroVJqC5M10wl/P1ftjNdUs+qSePO20p1WklQUW1OMJJOXIQRZHTb3zk4j6Y7aq
	BS2Sg/HHQXUPesV43xzdqnaL66991mkzcXmwzqIHkEs5zDMwSY4FZn05WSIAeH8NuDwZ5x9++QgE0
	OuHZ9y1Pn2ZL5Rcp/JvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePZr-00000001Aml-157B;
	Fri, 18 Dec 2026 04:28:19 +0000
Received: from out162-62-58-211.mail.qq.com ([162.62.58.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePZX-00000001AiU-0rvZ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 04:28:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797568070; bh=QZmMQgX8ShjscX6A7iS+XVt0YIRA9svPAxHE8QJOgpI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EgY2uKxdegGR3mqNYgpKUF9LaUwEvlFa7dNqkK6baiVp4UJKBIiQD/2aNwkZCBmgA
	 b6ladvAGnh070IVfgiDpsLdnTsdJ0VC2LbVEsbcLft7YPEoyj+ir8u2pNIKEfRCLio
	 2tucIa/PTJ0WfWwFaMQbtT1YP6gSfmqV0PJ6Uo7M=
Received: from LAPTOP-A8STVENV ([39.170.111.4])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 6EA25646; Fri, 18 Dec 2026 12:27:42 +0800
X-QQ-mid: xmsmtpt1797568068tpyx7mf3r
Message-ID: <tencent_7B97D97CE5AEAEBD28118A7375A5DB5BC907@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9XXowwx26wj0SlH0GSETgIw7TDCbbbJiHdF6+vzQaSymlMN4CdWv
	 wHdtsBAr6CDL3GocF/8j+AS35HqZe4PTeDCcvvivwKN2V5xeChv5UFYDTFz8N/Sh3yRVfTepBYrW
	 lPdUtWJ4qHAQXfE8tA7Fi3ieiRIV0/jUsskDy2NN9pRt5/0dLH2bVQUilB88zCQpiVBHRn2DbxV7
	 L+wBQtiGZI9Ls5L/6RFWPCDaja0R7WMbzUfh5c05SU3COUVweBpazYOj9rk8E/p7caDYxujPiHYm
	 i5e+ptButcdllSY9KZKKk/s7YZWUQDwC6WA5n9zjc5g0716YpzNggHP/ISMy4mFvI5DCwn9DscDg
	 Uz/mb9Xbh0u23/fgeSJMl3EK6wSnpiEgrzN7JXAkjinlKUx0lGOMJRFGvpQS3daMcHpUiDaOih4Y
	 1r7OD/7J/ifOY4TPHxfEc/ARBPCWk8ur82tXZnqxlkXYsssFhaVTQvreVgpim7qeYfK1pVut9hT6
	 e59EShHYyo/jInJaKdeq2vF44kog9nvGX1HBtlNi8nw9mttuPLIWFt95x/+CUj4f8UId0RV01Iye
	 J9vrqsEk+klltYCv07M405AlSZCe6RmW/PnIygoIJM+GWPZ/6Jnr8jeCcbEJuUvv83Uv+bQAXrgg
	 SROJGltEiYR0t3aSywmGli5LlyiiJlSKigyBZb31jjx3Dc+QMYc+nUts7zcFUUJREtbbdWpOWGRC
	 tWO0aazBLccahqiXXyRu9yv0/tYXtKqxNzmyTZht+WqaRjvIOrLa3CIHlW2VwtK/AFxPZHpe56zd
	 xBwlAXcrQJ46krEFr73z0CL5zJFNzLMhpY1kk91lik/erygNaNc6CDTuLTZtjVwBPXMKg/d7zygn
	 ZwbQSTjuDN6pW1T9oXjs7S8dB80v2loj0RCpxUjpRjSwblJFj6l5kOPXjLGuTO97k0CIzmz1BmQH
	 C9Lm8NnHHqfD5+t1IxFgGgQtUtCt8CSdTUMpbzbzDT0Ype97mtKBYR+2TeHZR203C/dQe/nxLGnn
	 o3AHI0QKmKH/zQvX+gQDfEhIqlY78BFrrQmxb+/UKYe1eSftXIY1fEsixgQAs=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Yuwei Chen <2522445001@qq.com>
To: netdev@vger.kernel.org
Cc: horms@kernel.org,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 1/2] net: ti: icssg-prueth: fix device node leak in
 prueth_netdev_init()
Date: Fri, 18 Dec 2026 12:27:39 +0800
X-OQ-MSGID: <20261218042740.1099-2-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261218042740.1099-1-2522445001@qq.com>
References: <20261218042740.1099-1-2522445001@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_202759_995897_06693908 
X-CRM114-Status: GOOD (  10.08  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

prueth_netdev_init() looks up the PHY node by calling=0D
of_parse_phandle() but never drops the reference to the OF node.=0D
=0D
A fixed-link port stores the port node in the same pointer. That=0D
pointer is not a reference the driver owns. Take one with=0D
of_node_get() so of_node_put() is valid on the error path and in=0D
prueth_netdev_exit(). Drop a parsed phy-handle before replacing it.=0D
=0D
Discovered by a static analysis scan, then confirmed by reading the=0D
driver source. The issue was not triggered at runtime. The change was=0D
not tested on real hardware.=0D
=0D
Fixes: 128d5874c082 ("net: ti: icssg-prueth: Add ICSSG ethernet driver")=0D
Fixes: e654b85a693e ("net: ti: icssg-prueth: Add ICSSG Ethernet driver for =
AM65x SR1.0 platforms")=0D
Cc: stable@vger.kernel.org=0D
Signed-off-by: Yuwei Chen <2522445001@qq.com>=0D
---=0D
v2:=0D
- Split the fixed PHY unregister into the next patch, as requested.=0D
=0D
v1: https://lore.kernel.org/netdev/20261128165947.320-1-2522445001@qq.com/=
=0D
=0D
 drivers/net/ethernet/ti/icssg/icssg_common.c     | 2 ++=0D
 drivers/net/ethernet/ti/icssg/icssg_prueth.c     | 6 +++++-=0D
 drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c | 6 +++++-=0D
 3 files changed, 12 insertions(+), 2 deletions(-)=0D
=0D
diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/eth=
ernet/ti/icssg/icssg_common.c=0D
index 4a7d1a6f470b..5149493a0bf7 100644=0D
--- a/drivers/net/ethernet/ti/icssg/icssg_common.c=0D
+++ b/drivers/net/ethernet/ti/icssg/icssg_common.c=0D
@@ -1752,6 +1752,8 @@ void prueth_netdev_exit(struct prueth *prueth,=0D
 	if (of_phy_is_fixed_link(emac->phy_node))=0D
 		of_phy_deregister_fixed_link(emac->phy_node);=0D
 =0D
+	of_node_put(emac->phy_node);=0D
+=0D
 	netif_napi_del(&emac->napi_rx);=0D
 =0D
 	pruss_release_mem_region(prueth->pruss, &emac->dram);=0D
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.c b/drivers/net/eth=
ernet/ti/icssg/icssg_prueth.c=0D
index c9659a3d40dc..f483535ba130 100644=0D
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.c=0D
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.c=0D
@@ -1717,13 +1717,16 @@ static int prueth_netdev_init(struct prueth *prueth=
,=0D
 		ret =3D -ENODEV;=0D
 		goto free;=0D
 	} else if (of_phy_is_fixed_link(eth_node)) {=0D
+		of_node_put(emac->phy_node);=0D
+		emac->phy_node =3D NULL;=0D
+=0D
 		ret =3D of_phy_register_fixed_link(eth_node);=0D
 		if (ret) {=0D
 			dev_err_probe(prueth->dev, ret, "failed to register fixed-link phy\n");=
=0D
 			goto free;=0D
 		}=0D
 =0D
-		emac->phy_node =3D eth_node;=0D
+		emac->phy_node =3D of_node_get(eth_node);=0D
 	}=0D
 =0D
 	ret =3D of_get_phy_mode(eth_node, &emac->phy_if);=0D
@@ -1791,6 +1794,7 @@ static int prueth_netdev_init(struct prueth *prueth,=
=0D
 	return 0;=0D
 =0D
 free:=0D
+	of_node_put(emac->phy_node);=0D
 	pruss_release_mem_region(prueth->pruss, &emac->dram);=0D
 free_ndev:=0D
 	emac->ndev =3D NULL;=0D
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c b/drivers/net=
/ethernet/ti/icssg/icssg_prueth_sr1.c=0D
index 7aab221fead0..1ea69cdfa36e 100644=0D
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c=0D
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c=0D
@@ -811,13 +811,16 @@ static int prueth_netdev_init(struct prueth *prueth,=
=0D
 		ret =3D -ENODEV;=0D
 		goto free;=0D
 	} else if (of_phy_is_fixed_link(eth_node)) {=0D
+		of_node_put(emac->phy_node);=0D
+		emac->phy_node =3D NULL;=0D
+=0D
 		ret =3D of_phy_register_fixed_link(eth_node);=0D
 		if (ret) {=0D
 			dev_err_probe(prueth->dev, ret, "failed to register fixed-link phy\n");=
=0D
 			goto free;=0D
 		}=0D
 =0D
-		emac->phy_node =3D eth_node;=0D
+		emac->phy_node =3D of_node_get(eth_node);=0D
 	}=0D
 =0D
 	ret =3D of_get_phy_mode(eth_node, &emac->phy_if);=0D
@@ -877,6 +880,7 @@ static int prueth_netdev_init(struct prueth *prueth,=0D
 	return 0;=0D
 =0D
 free:=0D
+	of_node_put(emac->phy_node);=0D
 	pruss_release_mem_region(prueth->pruss, &emac->dram);=0D
 free_ndev:=0D
 	emac->ndev =3D NULL;=0D
=0D
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc=0D
-- =0D
2.53.0.windows.2=0D


