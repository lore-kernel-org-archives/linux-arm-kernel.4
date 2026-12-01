Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2339606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XiQ305ho;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bi1ZgMsp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UMRKiRNBvD4nLwtUeBAtTMTJqHSfQP5w1NsZlQ0wfxo=; b=XiQ305ho2f41xMw7UnE0gq2CBi
	QqxmIS3y4NLkInwM2kgW4UZ0WHAoGkmYgIMGqnT4Iokogxnxp7a6/RzZ5GqLKfkVLaW3LhiSlMteD
	7rTvmpiK9zILT3ZGTu6Xc4t6k7D65uAUnU1h/i/r/E7p9C5AdkrJP4MXJbL20Q/3j2O168LvmqBj2
	tAN1V/TuaBLwQj77tZIdnwdUIBKFHnYCfYrY7rYLaRaF3qdBSyp9Ocn10n2Lj+uxIZmR4XeUZswZH
	aCbO+i/r3z5pAtSFAjHlBosHbzYABC8AwBZ4D93eryuaQioJVheJbC4VEc7/v5A0RPet0V91KLQIm
	20V6EJTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTIk-00000009ANI-3HQ0;
	Tue, 01 Dec 2026 19:14:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTIX-00000009AK4-3fe9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:14:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9FF95419F8;
	Tue,  1 Dec 2026 19:13:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152433;
	b=int0h6aZZtGikQjl7HuWKlKyOXucAB3DioEmxxL8HWuTvXI+Geti9HjxJBhC2WqPm2l2
	 PxBBqlS/CXpLfbvrfSMB0XDNk/cqRMBUeyvx5sWVkeRxuH3AUkINud0B3ZwZy/q+L57HN
	 KdmfP/pFOh2fkE10rS423k1ezmKhtVrhRjJam2eluzoX5e/10/jisVcU8OfeKXhUPw00L
	 Q5JCkuOdcaLLIC+4BZQ+HWrdJL4QiVn1B0afYY3/SuQ4+bXXTA/gk84LJ7HU3VaRrJ573
	 TQWn68OP/L4akFgt2gJavWDRAtCFZlYMtitIADdGZk5gREAtJUSYUu9lt3trSAy7blA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152433;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UMRKiRNBvD4nLwtUeBAtTMTJqHSfQP5w1NsZlQ0wfxo=;
	b=LCCFfSZCckIaLwfbfJObpfpXiuf1ZYEzYu8dAASNTYDEQr6HmiOrDhnnL3y6mZo3bLQq
	 M8xlE97Lhpitopkq6cCdq/G2nNAeLuHPrxgE3kuh/oh1cJRyX6NAH6/HsZkhIuO2audXo
	 bq+sUkIJbtuFMo0mgnQ1CSYu6/eORwl4X71KSpFS7DmRR76nkzX6X4P2Q2kd7BVQTQcwf
	 6Cdw/SLcRm2TiGPUrutwPAX5uYveKAXVzTnMbqhXow8JYiVsDPpSqGXjfQK5Uhmytb6dS
	 jq6+3UF6h4BX3a2CXjPGuilPXq56KNBv9OrELAm3HHwX0JofdlaZG3wqkjpeXY8Bpjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B5DE1F0089A;
	Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152433;
	bh=UMRKiRNBvD4nLwtUeBAtTMTJqHSfQP5w1NsZlQ0wfxo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Bi1ZgMspDOZX9sMForHGh6WmC4wBGYuLUqDN2JxbUPfT/YRjVWsmiELXXhwf/Hoqg
	 miz6hD6pmhgfNYbYZV5VUDmCijVN/gDOKgwFqt/7j+ftxaW2DrxC+5in74Iyu6kUoQ
	 6MRNRexHVxFCtj5xdOXhJghSEDZtlWvRgK/WwtzSGW3xuY566bWRED/dW5bM130Z2N
	 GTWZS7lu02KJLFM3MLKe71PO+uZ2U0S73kPsHuo4qGSfuwholOuORY0RdNiZ73Yzc7
	 +cBLJ85Uo7GOdmuAJaZ6SIJC5w4dt2Y7WItDp77M/wlAGQSqROXVGyp+C50KWsjR9k
	 OOuBAL3DMRdkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BBAF4EFA4;
	Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:13:40 +0400
Subject: [PATCH net 4/5] net: ll_temac: fix rx_skb leak in
 temac_dma_bd_init()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-lpr-net-v1-4-6d9279b0f3f1@mbzuai.ac.ae>
References: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-lpr-net-v1-0-6d9279b0f3f1@mbzuai.ac.ae>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Michal Simek <michal.simek@amd.com>, Esben Haabendal <esben@geanix.com>, 
 David Heidelberg <david@ixit.cz>, Jialu Xu <xujialu@vimux.org>, 
 Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Byungho An <bh74.an@samsung.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>, 
 Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 oe-linux-nfc@lists.linux.dev, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152419; l=1871;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=CGpG72bzkVc4Mmt6f+BhsAqEQ6yiANXaaAdiQWg7KgM=;
 b=q3U+y4FH/VoDhTCo1ioN8WO7zVpQHQV+SCewWZGQUfjUZ9VWOqRFn5UqRZgQf6xkuus944FKs
 KOMFcev1dW1DvHc6PmX/pka5wpQTfhid3ZHWM0YJs8SBHFIfALZnmlA
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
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
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

temac_dma_bd_init() runs on every ndo_open and allocates the rx_skb
array with devm on the net device. temac_dma_bd_release() does not
free it, so every open leaves one array allocated until the device is
removed.

Allocate the array once in temac_probe(), sized for RX_BD_NUM_MAX, the
largest ring that set_ringparam accepts, and clear the entries in use
in temac_dma_bd_init(). temac_dma_bd_release() stops at the first NULL
entry, so stale pointers from the previous open must not remain.

Fixes: a63625d2a0e7 ("net: ll_temac: Fix and simplify error handling by using devres functions")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/net/ethernet/xilinx/ll_temac_main.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/xilinx/ll_temac_main.c b/drivers/net/ethernet/xilinx/ll_temac_main.c
index 45d16464c2e8..2ce4f8e944df 100644
--- a/drivers/net/ethernet/xilinx/ll_temac_main.c
+++ b/drivers/net/ethernet/xilinx/ll_temac_main.c
@@ -329,9 +329,7 @@ static int temac_dma_bd_init(struct net_device *ndev)
 	dma_addr_t skb_dma_addr;
 	int i;
 
-	lp->rx_skb = devm_kzalloc_objs(&ndev->dev, *lp->rx_skb, lp->rx_bd_num);
-	if (!lp->rx_skb)
-		goto out;
+	memset(lp->rx_skb, 0, sizeof(*lp->rx_skb) * lp->rx_bd_num);
 
 	/* allocate the tx and rx ring buffer descriptors. */
 	/* returns a virtual address and a physical address. */
@@ -1424,6 +1422,10 @@ static int temac_probe(struct platform_device *pdev)
 	spin_lock_init(&lp->rx_lock);
 	INIT_DELAYED_WORK(&lp->restart_work, ll_temac_restart_work_func);
 
+	lp->rx_skb = devm_kzalloc_objs(&pdev->dev, *lp->rx_skb, RX_BD_NUM_MAX);
+	if (!lp->rx_skb)
+		return -ENOMEM;
+
 	/* Setup mutex for synchronization of indirect register access */
 	if (pdata) {
 		if (!pdata->indirect_lock) {

-- 
Git-157)



