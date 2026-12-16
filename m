Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C820A60A263D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rsJ6N1OH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1uOHfu3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3AXz5DpTQKBuobsvKRpTEegUuzr7ZAQvo/IJDwhf+gY=; b=rsJ6N1OHLgM7NijOPKM/3ry9/n
	CsLK8ID2WWOgVeTg5APxy/zKyqoToY1pZtUgPoMkhjOWGT9mmGMHRq6s6eFAO5EsM8DmQVTNQlBnA
	CM28XTEGi4H2m40uvV/BwjIz/vUPwNMyGlCCivMzSFmCt+/+12crh2fVdwqZ3zoOjCW8Y8nyqPaB0
	urQ1KrovSUOaAAzvXktAOB0ReFDfsesOfaMoiUoAeyCMwJysqveBSMMdGSguYad1nsd7UrU4iohIA
	HUR4wmWbaeBspbgUiwgOiaJ3d5hiHEoJfEXFBmE09+xuuU9jsfuDZ6t1r2jYxeY7EBOAiTRcZiyf9
	m9UEv7gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNa-0000000CBft-3kCD;
	Wed, 16 Dec 2026 03:08:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNW-0000000CBc5-17RH;
	Wed, 16 Dec 2026 03:08:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A875F42A78;
	Wed, 16 Dec 2026 03:08:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390509;
	b=xztItjGcMKsGq8Op7LAtxc5y9WBZju21UhGylRIoGYpa1lLJyxJgrEmEMgDQXAL5jopC
	 OwTkCm0B2QbsGtBDLK5Xh28kizmJboJeiyOGiP8yBimtJq3qa5Wqklj1lpXbe56muSyvG
	 N6D8A11o2YeZy8L3M+suqQpBVtsqP7Xyk7SL9v8Ijx+c5PuL0oHE/IvXAwQA8VFV1kDCi
	 QlqOWmMya9YCOg90/Rb93lSvWNMjpuSpKXHvwmNEItziUuVjofH92pySil7xx3d1yhI1i
	 2I0NqqOXYutXueqk9Wr8VY62rnlQrBflBqZw5GDCg+p/4BfyAh49W31srlUx/iYZwjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390509;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3AXz5DpTQKBuobsvKRpTEegUuzr7ZAQvo/IJDwhf+gY=;
	b=zxkL2gG9YcyNNdWCxAm4Hro1RCXDvo83YZT+tviaaJQ8rxspbKV+nNmKRhrBQg4oNvKI
	 8NB6neJ8XpUutlvDMsWfqcjNICKXJ7xDfGK/ylfS6nDZg/LxQhqW5xxlTd4YuWj6z+YFk
	 duNvd1U2RL6cJNmiDguNAkee6iP4r0Hpo2qgGMdIcnX26I6qnCvA/9i8pU5s125KwXxeC
	 S9qwxKAnbNTfmys7fBJQ2mv8azOUvBzivQldqVtMFpkOJ+luv/KiL1QKOaXD/TWRGAtu+
	 Ugc9xbWpRzfMUoDNXQ6ki6nrpwJBnZx+nKzPq9c1uRtg0VwPihhoLt/vypOBWCCiVhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0BF801F01565;
	Wed, 16 Dec 2026 03:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390509;
	bh=3AXz5DpTQKBuobsvKRpTEegUuzr7ZAQvo/IJDwhf+gY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f1uOHfu3p6uq7M6jf8zn96UXVjeBCiCXw02ODIP93JvAfTdfs08ThR4BTbcYa4avJ
	 14iuQk6pGwTHTsG3awX9yDCwSukvuo3UQgDLQx5so6jxDs2BbXC1En0DdMLzd5QMe2
	 eGbyt0NOc/z1G5Hg8/tMP+X1/KpvfhMoiMSWJJKQ7O5bjhfJSMr1nHP4gKL6HFN8YB
	 Fvx3Rre3qyVMSN7MEN7Qi6NOoFqtjIVTKhO4gL2qec+7UXHKwx0SWurwern3xUPtmt
	 WCv6UB6fpna0+/hf6f9dEcvA7UEsWGymg5yVEdCuUsyzuLVp7S+sYeNEn8lxhCRyjy
	 Ybx1lGwqk897A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F3BB5445F;
	Wed, 16 Dec 2026 03:08:27 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 03:07:21 +0000
Subject: [PATCH RESEND net v10 01/10] can: rockchip_canfd: prevent TX stall
 on echo skb failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-rockchip-canfd-restart-close-v10-1-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2@qq.com>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2@qq.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>, kernel@pengutronix.de, 
 Vincent Mailhol <mailhol@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: linux-can@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390505; l=2987;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=lyp88pL+5n478Qus4pOJOUZps97we0ED/lvA90xNToA=;
 b=HcnpDaJ5MXkRMX23BwWNK/kzLUjS45tZpkJpKQEiVQvWdSyXLjBgY8LPm4LiP7zRnfnzdZWFz
 LIgalyJzlc+CHyxYTr/hjAISON3DaqK8i6Z5NNk51C20r5hxbmkiEtS
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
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
Reply-To: 1579567540@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cunhao Lu <1579567540@qq.com>

rkcanfd_start_xmit() advances tx_head and requests transmission even when
can_put_echo_skb() fails. Completion matches self-received frames against
the echo ring, so an entry without an echo skb cannot be completed and
can leave the TX queue stopped. While that empty entry blocks tx_tail,
frames already read from the RX FIFO fail echo filtering with -ENOMSG.
They are discarded before reaching sockets, including ordinary frames
from other nodes, and the current FIFO drain ends early.

Install the echo skb first. On error or an empty echo slot, drop the
frame before writing TX data or commands, advancing tx_head or adding
BQL bytes.

Pass an extra reference to can_put_echo_skb() and retain the original skb
as the frame-data source until submission finishes. This keeps the data
alive even if echo cleanup removes the installed clone. Release the
retained reference on both success and failure.

Fixes: b6661d73290c ("can: rockchip_canfd: add TX PATH")
Cc: stable@vger.kernel.org
Signed-off-by: Cunhao Lu <1579567540@qq.com>

---
Changes in v8:
- Retain the original skb as the frame-data source and release it after
  submission or failure.
- Reject successful echo preparation if no echo skb was installed.
---
 drivers/net/can/rockchip/rockchip_canfd-tx.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/rockchip/rockchip_canfd-tx.c b/drivers/net/can/rockchip/rockchip_canfd-tx.c
index 12200dcfd338..420e59b41059 100644
--- a/drivers/net/can/rockchip/rockchip_canfd-tx.c
+++ b/drivers/net/can/rockchip/rockchip_canfd-tx.c
@@ -117,16 +117,21 @@ netdev_tx_t rkcanfd_start_xmit(struct sk_buff *skb, struct net_device *ndev)
 	tx_head = rkcanfd_get_tx_head(priv);
 	reg_cmd = RKCANFD_REG_CMD_TX_REQ(tx_head);
 
+	/* Retain the original skb as the frame-data source even if the
+	 * echo skb is removed before submission finishes.
+	 */
+	frame_len = can_skb_get_frame_len(skb);
+	err = can_put_echo_skb(skb_get(skb), ndev, tx_head, frame_len);
+	if (unlikely(err || !priv->can.echo_skb[tx_head]))
+		goto out_drop;
+
 	rkcanfd_write(priv, RKCANFD_REG_FD_TXFRAMEINFO, reg_frameinfo);
 	rkcanfd_write(priv, RKCANFD_REG_FD_TXID, reg_id);
 	for (i = 0; i < cfd->len; i += 4)
 		rkcanfd_write(priv, RKCANFD_REG_FD_TXDATA0 + i,
 			      *(u32 *)(cfd->data + i));
 
-	frame_len = can_skb_get_frame_len(skb);
-	err = can_put_echo_skb(skb, ndev, tx_head, frame_len);
-	if (!err)
-		netdev_sent_queue(priv->ndev, frame_len);
+	netdev_sent_queue(priv->ndev, frame_len);
 
 	WRITE_ONCE(priv->tx_head, priv->tx_head + 1);
 
@@ -137,6 +142,14 @@ netdev_tx_t rkcanfd_start_xmit(struct sk_buff *skb, struct net_device *ndev)
 				  RKCANFD_TX_STOP_THRESHOLD,
 				  RKCANFD_TX_START_THRESHOLD);
 
+	dev_consume_skb_any(skb);
+
+	return NETDEV_TX_OK;
+
+out_drop:
+	ndev->stats.tx_dropped++;
+	dev_kfree_skb_any(skb);
+
 	return NETDEV_TX_OK;
 }
 

-- 
2.53.0



