Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CC0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XswOgbjY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O26JfjAc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v1ngHaRctd4xAEU6IDOTnuLKMUnWoBN1kJbLv1Cyj3w=; b=XswOgbjYofs7XCTcpODLcWdLI8
	71ELGCflzONOrC1ejrrem340K+j8+45NNTSiBGvu4P+pi+yWb3uhdo/Mkp8jtFhei5rQAchugs9N0
	ZzZ140PNnkb7kVKNJbGVRtiVUhDGW3TlCtJXsal16wfCu6/BrZN1wBSIRBWaxVo4Ew6ehyeTe/67C
	Fjt6fR0SmwF1wddIcyX4cyCD3DXilMlN//Tx/Xw7cYk5cnwSvbd8kN+D+ngELGf3+z2W3XLYluvK6
	VBYwX5yQUw651jNBs3FOUZI6PefIK7YkkYenB46TiUncDboShDcJfEUtpbij7xNlxv2Zy47x2fEYd
	X6iO5q0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTIj-00000009AML-2Ibf;
	Tue, 01 Dec 2026 19:14:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTIR-00000009AGm-2fQg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:13:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1706F620CE;
	Tue,  1 Dec 2026 19:13:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152426;
	b=mRZqYD0+BOZnIBsKnjJ1KII0KE+IbzSitsNaoDz4pwtz0twRXqwMUH+6b3dsnJSVV9M2
	 UwdfVIbrXnzfjjYQybKH9nflXBuiEOQvTdRClZ+JJACt1OFyDdEOm1vL+aEHJoo5syvap
	 EX3lyTBVgJeU7zdy3Sk3YPeVGNugnzraBmK7NfLXCfX8SUQNdJM3Wap4PDG1P14cGTdFX
	 ptQm14gNn2geljieNxeUnW/6pKRTAG+o7loToMBTYSqT93porLauqsHpgGOebAwvbgxwJ
	 ssB9aeR6A8s2suLlEOMWXOO5jrx1NQTTUK3NQL6cVDF/RKurj/lnt6For8Hfze/eNOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152426;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v1ngHaRctd4xAEU6IDOTnuLKMUnWoBN1kJbLv1Cyj3w=;
	b=f7dQwgkYWZ7g0ug22hYEyo8vqPs0tlYfqSF5PY55DhthOrD0PmtWwAqqIipATUyg2+tZ
	 2YhHGsT1uLPZJVotUqlNwsgTxV/GLMw5ylTr4jHnxHAMwP/vFGLKD/7CENGp0sJMPIHza
	 DKR5Y8LhOkWgLtM9mOK+gtym9BCW+lbGwR9KtAna9oIZREZ611zC2WMCcdhl9CdVTBFaB
	 mBX6JUcxN3+KrA8RA/3UC+q4l6QeTV3Il6DUkAFa/EXn7RrImH1/xVG4lbG39r6rm2hJV
	 KClHs68QZZBqoavTTcHhsvV9yt+BtEePHqAs9c6Mk4qwTv2BsP4CqDY/IkzDVQePVkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 294761F00893;
	Tue,  1 Dec 2026 19:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152426;
	bh=v1ngHaRctd4xAEU6IDOTnuLKMUnWoBN1kJbLv1Cyj3w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O26JfjAcCAPt2Fp/y93yX+jFRB2qfTY7bnXVwlwuHOKNGQBfhDo53fcVJi4IEvOfU
	 jOzs6ro6DHZV5RM+d6cgNRCdzmOxKT/plMZPfOrTx+TjaJwkXB7A9APczCTfvwebSw
	 PxQJ+aVa9XNzs654QlQBEErFFkUCsvzXmbRbS3Y7GjPTKErorRneGYOJ8sKbU4lxuh
	 6hw3tBLyZvKZX1hO1eRTWt7WKP8i5RzKAG3XLvTOspW+DS95hEBtZsRvF4ZxxhvI+/
	 oc3zQk8+ub69vcB367GO1AgY5pardZ+4eaH+xcwlztyGdTMQhx73+STp1JeoBslvuS
	 rkgIRhnmHZ0ug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD88E4EF9C;
	Tue,  1 Dec 2026 19:13:40 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:13:37 +0400
Subject: [PATCH net 1/5] net: rtsn: fix irq name leak in rtsn_request_irq()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-lpr-net-v1-1-6d9279b0f3f1@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152419; l=1924;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=mjrdTwGn/Iae55JwHRw3xlYp0But9ej+P6ekKPtGbCs=;
 b=QhRS3lJIluzrxNx6j/vRlz0iFSZqhPXFceXfpkboiQ14DjlaPB4P4YiMSISWg7bDE2anPmedA
 H9du9gAV1dVAiSgGZ66zUprn28QftzTZVqaJmSG2v+y4FONkhtj1CFr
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

rtsn_request_irq() runs on every ndo_open and allocates the irq name
with devm_kasprintf() on the platform device. rtsn_free_irqs() only
calls free_irq(), so every open leaves two names allocated until the
driver is unbound.

Allocate the name with kasprintf() and free the pointer that
free_irq() returns. Also free it when request_irq() fails.

Fixes: b0d3969d2b4d ("net: ethernet: rtsn: Add support for Renesas Ethernet-TSN")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/net/ethernet/renesas/rtsn.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/renesas/rtsn.c b/drivers/net/ethernet/renesas/rtsn.c
index f7beeb73eb16..4e4d356f6466 100644
--- a/drivers/net/ethernet/renesas/rtsn.c
+++ b/drivers/net/ethernet/renesas/rtsn.c
@@ -514,22 +514,23 @@ static int rtsn_request_irq(unsigned int irq, irq_handler_t handler,
 	char *name;
 	int ret;
 
-	name = devm_kasprintf(&priv->pdev->dev, GFP_KERNEL, "%s:%s",
-			      priv->ndev->name, ch);
+	name = kasprintf(GFP_KERNEL, "%s:%s", priv->ndev->name, ch);
 	if (!name)
 		return -ENOMEM;
 
 	ret = request_irq(irq, handler, flags, name, priv);
-	if (ret)
+	if (ret) {
 		netdev_err(priv->ndev, "Cannot request IRQ %s\n", name);
+		kfree(name);
+	}
 
 	return ret;
 }
 
 static void rtsn_free_irqs(struct rtsn_private *priv)
 {
-	free_irq(priv->tx_data_irq, priv);
-	free_irq(priv->rx_data_irq, priv);
+	kfree(free_irq(priv->tx_data_irq, priv));
+	kfree(free_irq(priv->rx_data_irq, priv));
 }
 
 static int rtsn_request_irqs(struct rtsn_private *priv)
@@ -550,7 +551,7 @@ static int rtsn_request_irqs(struct rtsn_private *priv)
 
 	ret = rtsn_request_irq(priv->rx_data_irq, rtsn_irq, 0, priv, "rx");
 	if (ret) {
-		free_irq(priv->tx_data_irq, priv);
+		kfree(free_irq(priv->tx_data_irq, priv));
 		return ret;
 	}
 

-- 
Git-157)



