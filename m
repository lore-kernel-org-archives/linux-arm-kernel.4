Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46855606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 04:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s7bPrB8z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7A923bc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9esVMmO+RluE5Y8KegsatoqUYp/YRC83QPdwSCqAP6s=; b=s7bPrB8zmsa/UxGfWwBgUOpK2M
	TsLquY8npIHfPDYzSadFoF5hC8nE8cwsb+G2dbGc7ZVeDfa95LnlrXKQkuRMNMRh6ih+Xex/bE7vV
	Q91Djx8UuSh6Ecr6KT61E+5gcP7s47wYmviPozd5amV4knDspYMl32AHYBNdnUw1lJ0RD5TXEdXZY
	EcPL1eseIaCX3U6UtphrAZmLcFsycH3NvDeWCBx6rGJoJETxyZ1CZ6AUyP+yQrER2WEIF8ONDl7+7
	ZaehvWrHrOuXYR5SQmkdG3QyXNGz5dci4Lhwak9RT/RiMIwcdp6CONS/x9xd4l0gpG56KRsAPYnZJ
	NjkiFheQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEGH-0000000CONp-3hrQ;
	Wed, 23 Dec 2026 04:47:37 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEGG-0000000CONG-3BWL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 04:47:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 214544074F;
	Wed, 23 Dec 2026 04:47:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798001256;
	b=EBGwyNaSBY3iMmD6bp/g0/qUKLWOr4yXMd6Mmin0ze9v9RzjK3xEnmRDT53BKhIM4fBJ
	 aDbIp6Nz45wPWOwR35jp3It3fU66l5MeA6wMiHrne3qA9CStFmqibbhzNgnOsR3wByH8S
	 7K7LdPlIOw1N7eN+nLcguDD2d0eNVgO9vnhmuTJJAvocWJYwmQQWQSOvVs1sU/a3FUqOA
	 Y4I7duXeyyVr7nP1TVBqzuFfB5huf6GdktM8hT4+KUpj4vmnSK+TRZuniarv/LKHvbTxs
	 leCKoGAYrxbO0DACsPE6Gejkkpb4DDGIKwSYc1J/MKMTj5m4lpJVvgwxEzdLwt04O7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798001256;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9esVMmO+RluE5Y8KegsatoqUYp/YRC83QPdwSCqAP6s=;
	b=ArhE9z0madN2kb7Y5hxJvpQKwkNtwZKV6g0GjSgymREzvAVja3ge0Eu/NY/kkXvi2vBm
	 zuMrbOymfiTLwqUw5UZMT+6wyaDZkhmQRggwzfscLvF5LjxWu0EAq0MAw6eaRUsf6hudb
	 wKlfOQlxrV+pUqKns2mV+0etkVSobeXtFSndGlPm0nbbWGZCpOrfuqaHXw40T5t/tfneR
	 sVhZdagnamoegpiyOzB+LirhSsfi+dD1d2zX1hX49nYjqQKXQf14uxMwSyVHl28A6wp4T
	 XrpBPpcJ0RJsf2PNWPnnG48vr5VNo9W5qqbdTxIToCsOtqhUmXJtb2aNaXD69Wu4c0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6CBD01F000D9;
	Wed, 23 Dec 2026 04:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001256;
	bh=9esVMmO+RluE5Y8KegsatoqUYp/YRC83QPdwSCqAP6s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=F7A923bc3zRtOMayNCFkORTbHS7YoSYXm540b7uige4S4p8wA6m1C6V/QtecaKU3P
	 MW7s6NWWbCgitxtRYB0YM4oYQsS2j7MTg2vwklXp3cEZs8TCiA1Ww1nCnHQFnH8E8n
	 ahqJ2Bmu/QSdIVHA1XW2Aa1w2AGN6a5tu9SZR9AB7MTLEI7xZ9Bn0ydeK2WkkRFiYt
	 VUfW0egyRNdKd/MKJbUcoivcpBHG8mLXzUuebUhscLjdgXImq7tdk50ngPuPiHuoI5
	 EZJ9UF44UGkeC76SiGqT5tz41cmAoGe+Be8x32l2CunjXmt1CE5P4DYuqCKyYp+wrb
	 rpKbCn8nQhCkg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C619B56DBA;
	Wed, 23 Dec 2026 04:47:34 +0000 (UTC)
From: Charlie Jenkins via B4 Relay <devnull+charjenkins.tesla.com@kernel.org>
Date: Tue, 22 Dec 2026 20:47:18 -0800
Subject: [PATCH] net: stmmac: skip end-of-burst TX IC while the TX timer is
 pending
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-stmmac_burst-v1-1-c247e3500dd2@tesla.com>
X-B4-Tracking: v=1; b=H4sIAFVSK2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyND3eKS3NzE5Pik0qLiEt2UVCOLJHOzNMsUc0MloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loA6W5dh3AAAAA=
X-Change-ID: 20261221-stmmac_burst-de28b76f9d71
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Sasha Levin <sashal@kernel.org>, Johan Alvarado <contact@c127.dev>, 
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, 
 Charlie Jenkins <charjenkins@tesla.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798001254; l=3778;
 i=charjenkins@tesla.com; s=20261111; h=from:subject:message-id;
 bh=PM/qFV2uidaNdi7GyVj8d9xnfZ6K57x6p1Db4fNU288=;
 b=mWDThlkgc3h8eAVQSJy6j156cxI5uQ6E8VkZFhQkMrLgIyn0C3DZp7OfmzLWMnNbnaodK9fHX
 6Aiogqz3/q7CY0Z4jpyg2y3rEyK07NM0i+Lg7aJ0OQq7GF5nVUneouq
X-Developer-Key: i=charjenkins@tesla.com; a=ed25519;
 pk=UcHY2MxMlGrG4OWEpbHAPZ2iB7xhVAktL8U7+7y1MhU=
X-Endpoint-Received: by B4 Relay for charjenkins@tesla.com/20261111 with
 auth_id=1484
X-Original-From: Charlie Jenkins <charjenkins@tesla.com>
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
Reply-To: charjenkins@tesla.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Charlie Jenkins <charjenkins@tesla.com>

Commit d21a374995df ("net: stmmac: raise TX completion interrupt at the end
of an xmit burst") sets the IC bit on the last frame of every xmit burst.
Traffic that is sent one frame per xmit then gets an IC on every frame and
tx-frames coalescing no longer has any effect. Without coalescing, these
extra interrupts can start starving other processes.

If the TX coalescing timer is already pending, a TX clean is guaranteed
within tx-usecs, so the end-of-burst IC is not needed. Only set it when the
timer is idle. A frame sent after an idle period will complete immediately.

Fixes: d21a374995df ("net: stmmac: raise TX completion interrupt at the end of an xmit burst")
Signed-off-by: Charlie Jenkins <charjenkins@tesla.com>
---
On my hardware with a udp/tcp mixed workload:

                               pkts/irq   pkts/ic
  Before d21a374995df           24.20      24.41
  After d21a374995df            2.22       2.11
  After this series             8.23       6.18

Before commit d21a374995df ("net: stmmac: skip end-of-burst TX IC while the
TX timer is pending"), the IC rate was close to the default tx-frames
setting of 25. After it, every burst raises its own interrupt, one for
every ~2 packets here, and one per packet for traffic that is never
batched.

This series is a middle ground. Packets sent while the TX coalescing timer
is already pending are coalesced, while a packet sent after an idle period
still raises an interrupt and completes promptly.
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 296ada1990f90..2b6c91dae3b71 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3372,18 +3372,24 @@ static int stmmac_init_dma_engine(struct stmmac_priv *priv)
 	return ret;
 }
 
+static struct napi_struct *stmmac_tx_napi(struct stmmac_priv *priv,
+					  struct stmmac_tx_queue *tx_q)
+{
+	struct stmmac_channel *ch = &priv->channel[tx_q->queue_index];
+
+	return tx_q->xsk_pool ? &ch->rxtx_napi : &ch->tx_napi;
+}
+
 static void stmmac_tx_timer_arm(struct stmmac_priv *priv, u32 queue)
 {
 	struct stmmac_tx_queue *tx_q = &priv->dma_conf.tx_queue[queue];
 	u32 tx_coal_timer = priv->tx_coal_timer[queue];
-	struct stmmac_channel *ch;
 	struct napi_struct *napi;
 
 	if (!tx_coal_timer)
 		return;
 
-	ch = &priv->channel[queue];
-	napi = tx_q->xsk_pool ? &ch->rxtx_napi : &ch->tx_napi;
+	napi = stmmac_tx_napi(priv, tx_q);
 
 	/* Arm timer only if napi is not already scheduled.
 	 * Try to cancel any timer if napi is scheduled, timer will be armed
@@ -4707,7 +4713,9 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
 		set_ic = true;
 	else if (!tx_coal)
 		set_ic = false;
-	else if (!netdev_xmit_more())
+	else if (!netdev_xmit_more() &&
+		 (!hrtimer_active(&tx_q->txtimer) ||
+		  napi_is_scheduled(stmmac_tx_napi(priv, tx_q))))
 		set_ic = true;
 	else if (tx_packets > tx_coal)
 		set_ic = true;
@@ -5014,7 +5022,9 @@ static netdev_tx_t stmmac_xmit(struct sk_buff *skb, struct net_device *dev)
 		set_ic = true;
 	else if (!tx_coal)
 		set_ic = false;
-	else if (!netdev_xmit_more())
+	else if (!netdev_xmit_more() &&
+		 (!hrtimer_active(&tx_q->txtimer) ||
+		  napi_is_scheduled(stmmac_tx_napi(priv, tx_q))))
 		set_ic = true;
 	else if (tx_packets > tx_coal)
 		set_ic = true;

---
base-commit: 8092f60a2062c617212ef365fc78259a89286a02
change-id: 20261221-stmmac_burst-de28b76f9d71

Best regards,
--  
Charlie Jenkins <charjenkins@tesla.com>



