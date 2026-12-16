Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC186606A6A7
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A6rWB4cl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEMKuJ3z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JP85p51PvJNWlYT+AAnfd6TFcmbBnHEHIrrtQgQdHzw=; b=A6rWB4clQh3ku34EhnQhQe77dK
	iwf0EwFZ2hS6K4bjXCYDgx0yYjuWQ3pm+VQ8R0hGm/U3dYNv5olFzUuWZbhCfQ+xxz6QstE656OIu
	rfYrEo5vBzaTxiXKO+HGhr/vo7tB7i0C96aUel3N52bNr4LOQbSpXDA/QUmwo6jEuvKdwk1iiUAx3
	saPSzy8b0oSv6tynfkkot2s/7DibyjOKx9nmN9ZwdAWxvgjUvx/yX2GNd41eEta+gcmgz0QHXY4bn
	lEXrlegFLwUM6xQ2rFWN5CEmv6hIrwJJotfLt7sMhyRvAKpdP83es/raY4RDOj0chs6JsIIRE0bjg
	U/cydx+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNb-0000000CBi0-2OD9;
	Wed, 16 Dec 2026 03:08:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfNX-0000000CBcY-0WSV;
	Wed, 16 Dec 2026 03:08:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 52DE360215;
	Wed, 16 Dec 2026 03:08:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390510;
	b=Rl3vABbkx22NvCIu7bOgSMYS5q8FKyvlxhbBFYHzA4soEivPqEB8WjvmaT0EPpXrDKor
	 025LmX+uoIOraA49wat7CyVzs0ZnQqF2YATZ8zpblSjQdVe8bzXzBsMgLzJ8IQVCWCIqf
	 8331DmRjw+wnWnFPVjl58VhzlGuuFe4PMOshFvmVkSTGt2oOjk4hEzZ/2X8c/HqcyPWW1
	 wLQ0p0KrITktWTkPRJlXWKrox7rUM/GcoWqtaAOta3bpRtUP1NjrYdi+x0NkIEkdUeWsL
	 rt9mi22npGJbX70Kfq4qUqCDKlq5rX1QPGhe0EtQuu5KM7ChHkzMUkqAqen6NDKLo/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390510;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JP85p51PvJNWlYT+AAnfd6TFcmbBnHEHIrrtQgQdHzw=;
	b=BOHTH/f6HIV+OqTbPvWbLsNrebTjWYlQiSScJJk9dyEgAGVBI7BFPVfLpcZz9flQrVoY
	 YBsFKqGdyRTqlHRaCbeB5nycFeFtoYjiJFfmuYX8mOJxyN6rD3XHxJfbDhOlvpT8+R6pp
	 7qJllMKSGXWuVOIDoJfXgcs81SPJy4ojam5JywkPPtky9RhImAlZGsND0QgjaRD5PA6JU
	 eBTBQPBiu07YqPdfPjamtzQcfUlND06jcv6CXs+ViIG52K6d9+Lhc1UXkiwR64uUPqZ2y
	 jjLtnkVUSYrBMmaNHqK6gOh17G9BlRY50bNaKQ38pNCM+ytYQ59wtATYAXfoEaftgPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B0AEC1F01571;
	Wed, 16 Dec 2026 03:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390510;
	bh=JP85p51PvJNWlYT+AAnfd6TFcmbBnHEHIrrtQgQdHzw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gEMKuJ3z5YyU1+gvpZ+1TNVGryXQyS3ophOFhgINWXsFy06k6W39CaLGCs1St3eKa
	 OAhl/B3ljDBskimAQNxsdxrRVb9BOC6Tv+Gs4lmc8DLfIuaEjglJzFdUa1cQAaVYwV
	 BVVI941KBXWW1x1vPf5E8sjB71aaNPeItU3pTO8y3XiW2djHHC2Zw7Hf3xkdLNPf61
	 FuQxnStEWQtRV9oRazJnVC1QOnJheekSaCP19vYh81kgQKq7ysRqgqLke7KQqq31JF
	 012Uvy1BY0KHtkg5i1Tq/xBOqsCSVBDJzFtyAbb2M7gdvshWCrEieGxx/HKKufJVYR
	 Yh6gMq7cZYjWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3EDF85447C;
	Wed, 16 Dec 2026 03:08:28 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 03:07:24 +0000
Subject: [PATCH RESEND net v10 04/10] can: dev: add
 close_candev_cancel_restart_sync()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-rockchip-canfd-restart-close-v10-4-5343c16241a2@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390505; l=2569;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=KTn4wx1M/pj3xhNFQFQMT1bXizjEFNiTL9sDBRUUGyU=;
 b=g0xH35SIkKelLd5KCDBlMIqi1snyYPUtXpgF5FoWAC1Dfa0+5zV85TehPvVm1juobP4uX35U4
 XwO36s7D0CDBv/h3GEi7BdOBJKp6aiODzzA+KymjAAFp3MEMYiFgwHW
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

Drivers may need to wait for bus-off recovery before tearing down the
IRQ and hardware resources used by their restart callback. Calling
close_candev() at that point also flushes echo skbs, which belongs after
the driver has quiesced the users of those buffers.

Extract the synchronous cancellation from close_candev() into
close_candev_cancel_restart_sync(). Drivers can then cancel restart
work early and call close_candev() after stopping its producers. The
final close still cancels restart work before flushing echo skbs.

Cc: stable@vger.kernel.org # prerequisite for the Rockchip restart/close fix
Signed-off-by: Cunhao Lu <1579567540@qq.com>

---
Changes in v6:
- Describe the helper's use by the following Rockchip fix.
---
 drivers/net/can/dev/dev.c |  4 +---
 include/linux/can/dev.h   | 17 +++++++++++++++++
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/dev/dev.c b/drivers/net/can/dev/dev.c
index a893a49a3381..39271a3ef0fa 100644
--- a/drivers/net/can/dev/dev.c
+++ b/drivers/net/can/dev/dev.c
@@ -537,9 +537,7 @@ EXPORT_SYMBOL_GPL(of_can_transceiver);
  */
 void close_candev(struct net_device *dev)
 {
-	struct can_priv *priv = netdev_priv(dev);
-
-	cancel_delayed_work_sync(&priv->restart_work);
+	close_candev_cancel_restart_sync(dev);
 	can_flush_echo_skb(dev);
 }
 EXPORT_SYMBOL_GPL(close_candev);
diff --git a/include/linux/can/dev.h b/include/linux/can/dev.h
index 346faddee02e..2a286f906394 100644
--- a/include/linux/can/dev.h
+++ b/include/linux/can/dev.h
@@ -22,6 +22,7 @@
 #include <linux/can/skb.h>
 #include <linux/ethtool.h>
 #include <linux/netdevice.h>
+#include <linux/workqueue.h>
 
 /*
  * CAN mode
@@ -115,6 +116,22 @@ struct can_priv *safe_candev_priv(struct net_device *dev);
 
 int open_candev(struct net_device *dev);
 void close_candev(struct net_device *dev);
+
+/**
+ * close_candev_cancel_restart_sync() - cancel bus-off restart synchronously
+ * @dev: CAN network device
+ *
+ * Call before tearing down resources used by the restart callback.
+ * The driver must quiesce restart work producers before calling
+ * close_candev() for the final cleanup.
+ */
+static inline void close_candev_cancel_restart_sync(struct net_device *dev)
+{
+	struct can_priv *priv = netdev_priv(dev);
+
+	cancel_delayed_work_sync(&priv->restart_work);
+}
+
 void can_set_default_mtu(struct net_device *dev);
 void can_set_cap_info(struct net_device *dev);
 int __must_check can_set_static_ctrlmode(struct net_device *dev,

-- 
2.53.0



