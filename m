Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5A9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D/gVEmx4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gHoPKvtT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YAxAw645YJpVkroKEI198nW701gslk/Ja5+NE41jjDI=; b=D/gVEmx4U3I2hdkkY7SHzK93bm
	lgDvKphrJNcWMzZ/F7nxj27ynyCKhEF+F22cI6eDXVPKVoL27OY4NZE8+6lG9/zc4f37pZxdIkl3p
	tRSGOS6XCuLCaVf5nKSk2KmYdtbdwkGU5SBfKZqau5o3OzQKUUvZ+uHdargJAjHVAxdx0BbRQzi8f
	u1Rym2Hi7HI3SJQnUlNK6IzzXUbuJs1TTfL2j0h9JfQeYaikuqVJRd+ziPmYnc8oOVUttDAl820W7
	/2r1RDX4x+8SkY99IQTWtN+yEf2fbVr3Y1Z+yDBgGz23yAwrVtRQWWQCE9vI3vpAgPGur5bpvkol/
	peYkxskw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJvF-00000007A2M-3CAn;
	Tue, 01 Dec 2026 09:13:13 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJvC-00000007A1e-36qf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:13:12 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f05b465cd1so23442685ad.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116387; x=1796721187; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YAxAw645YJpVkroKEI198nW701gslk/Ja5+NE41jjDI=;
        b=gHoPKvtT+inz+lrXyx8tzZ39W0ujtZ/aRd0myzhJ8BmG8EsklHBkBCeVQtRnWckBbD
         inNvopFw79hv9aXh3vtCCFoGTZi0lVcmQ/SzNCMVMAWxJTsXJEBqgOXAKpNLfp69UtTo
         GKnh8nYNpuuKJiQqQ/q3k0ZOeAcbhwPftx+ywWmsAHuGeEiebMIcs9Ykq52xY15VZl3r
         4xPMXq/n6UPEXLXVIdrZi3s6hhdDl+8HO2R/VV93wq6Da1YiIR2UJ7pKxHiV7fTU5mqy
         I3TyJK31ntBRC+3v6MWg2MkpYT0h/CGPMEBucRt+o+BVzaoWbJ5MDBMJpUtfnWS/4vF7
         DyaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116387; x=1796721187;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YAxAw645YJpVkroKEI198nW701gslk/Ja5+NE41jjDI=;
        b=QYaj3knPuItwwPli623HSi/cNfJQTYGGv7QsoCzWhaX6OpjtYeDgCNLU3pxiTdPRQc
         sVwHWJDHrkrUBjw2LnpDXOpQkw+poBrw/al/bki5BgSUIZCCtHw0J8YY73HQIzsDSSFe
         BMlH2XisybV/RQUs1HR5uRR71+GxKx87jEma9N1mmdwRtTjMbBSRtQbTdb/9qyV2zq8Y
         vvWMhQmp58YlhqtcYYsP7gRX0dqj8DGqleBvJQ/7OcigTiUgX6/wAZKFBkPHc/tLyXQw
         F0LHes/BFr8FCEJ3dEHVZz1+QLaywzOR7q5Hoqx0LephkTGnkaizU/f7sJ+xujTH5Jds
         gfYw==
X-Forwarded-Encrypted: i=1; AL+hErHjYL4yGZH1PIcqng2nrMpvdWaIoSKXdNfMKVI0rld21KrE/qGslc04diMFhXnAv0dJVTFr6LjpuI0Jkl7Ggxvc@lists.infradead.org
X-Gm-Message-State: APuU4Z/Nm5QTS8dCZIaImsMqWSKJA2X+Gc3CmzBhbLFroQDaZkpe7N1G
	1nupmQcGW6iOK6Jrfy5xJGFKITxegwR/JUuD4oIx7/Wv/F1TJef7L0Cz
X-Gm-Gg: AZFdTZcEwzXpYE4hyRmvVcRUR5szE7InwBJDuyz+BXTqBla3KGpKMDLzqCOYXRsQNJ5
	8fPf682YehZASKRPUiAyAAAznIGgWdrtou9CeB7VvkcqLyYXUlodBJfNE5dVwfzPINmjXr1lWrP
	/hr5LcgV3o0mUXmwBjk9uqYWY17BXJPOW5thp0Q8AvsL1kxNcLIHRwtufFFA4WBBohbJEJZ7r5U
	/qqbYeg1lGmZFNfxM9O3S5r2OXRXHeryjQZFwR6r68eGggAUMXGYP4hcfiDzl+q05gz118psKG2
	IxTb0NOW/hzeoNSk2vgzBUSI2ukvBXqb5tbYI1paploOctm8D4EoSvCnlDJNm7aVRu+18XXY7wi
	dGIOESrxYf9MjtvbYlgsZ1qSH66TquZlqafSBRFzeMDZqr740H0IrZKnB9pqB44UY91ooGU6/zt
	E/LdW5LomoSb26LpqwAdI00IlzxhRwK4i6y86QAQFK2reEwy8KPIVCJTA2Z+zQMU6bSocuwrCES
	tG3rW0geLv+ML8uybaIMewDe0MO3XpQokLMXnuHPBfXuOHl88reEUhzxnijggxCd9O9JuBVR+iU
	SqxJowaFgChNvZb+SmPZgcSHTQTc
X-Received: by 2002:a17:903:181:b0:2e9:ca71:45f4 with SMTP id d9443c01a7336-2f0d8565618mr209742835ad.33.1796116386533;
        Tue, 01 Dec 2026 01:13:06 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f146b84sm179179325ad.71.2026.12.01.01.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:13:06 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Jose Abreu <Jose.Abreu@synopsys.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	ClarkWilliams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	bpf@vger.kernel.org,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [PATCH net] net: stmmac: remove STMMAC_DOWN
Date: Tue,  1 Dec 2026 17:12:56 +0800
Message-Id: <20261201091256.3000677-1-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_011310_801194_ECBA4877 
X-CRM114-Status: GOOD (  20.51  )
X-Spam-Score: -1.9 (-)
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

STMMAC_DOWN was introduced by commit 34877a15f787 ("net: stmmac: Rework and fix
TX Timeout code") to mark the window where stmmac_reset_subtask() runs
dev_close()/dev_open().  However, the flag is only ever set and cleared
inside stmmac_reset_subtask(), yet most of its call sites treat it as if
it meant "interface is down".  That mismatch is not just misleading, it
is the source of an interrupt storm.

On a PREEMPT_RT system, fault-injecting an uncorrectable dwxgmac2 safety
error (src3 FSM RX parity) while traffic is running makes
stmmac_global_err() schedule stmmac_reset_subtask(), which does
dev_close()/dev_open().  While dev_close() blocks in synchronize_net()
waiting for an RCU grace period, a pending level-triggered DMA interrupt
makes the handlers bail out early:

        /* Check if adapter is up */
        if (test_bit(STMMAC_DOWN, &priv->state))
                return IRQ_HANDLED;

without clearing any interrupt status.  The level IRQ stays asserted, the
interrupt counter storms from ~2.7k to ~14M in about 28 s (~500k irqs/s),
starving the rcuc kthread so the RCU grace period never completes:

        rcu: INFO: rcu_preempt self-detected stall on CPU
        rcu:     0-....: (7499 ticks this GP) ... rcuc=7499 jiffies(starved)

        __wait_rcu_gp
        synchronize_rcu_normal
        synchronize_rcu_expedited
        synchronize_net
        dev_deactivate_many
        __dev_close_many
        netif_close_many
        netif_close
        dev_close
        stmmac_service_task

The board then panics on panic_on_rcu_stall.

The STMMAC_DOWN early-returns do not actually protect anything: the
concurrent teardown is already serialized by free_irq(), which
synchronizes with in-flight handlers before freeing the DMA descriptors,
so the interrupt handlers can run normally during the reset window.
Remove the flag entirely and let the handlers clear the interrupt status
as they normally do.  This matches the direction suggested by the stmmac
maintainer: the flag only causes problems while the call sites already
work without it.

The remaining uses are covered by existing mechanisms instead of a
dedicated flag: stmmac_service_event_schedule() is already guarded by
STMMAC_SERVICE_SCHED; stmmac_xdp_xmit() and stmmac_xsk_wakeup() now test
STMMAC_RESETING, which stmmac_reset_subtask() sets before dev_close() and
clears after dev_open(), so the whole reset window (including the
ndo_open() half, where netif_running() is already true before the DMA
rings are rebuilt) is rejected; and stmmac_reset_subtask() is guarded by
STMMAC_RESET_REQUESTED plus STMMAC_RESETING.

With the fix, on a local board (dwxgmac2), injecting the same safety
error while traffic is running completes the reset cleanly and the main
IRQ counter no longer storms.

Fixes: 34877a15f787 ("net: stmmac: Rework and fix TX Timeout code")
Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Link: https://lore.kernel.org/netdev/20240327110142.159851-1-cathy.cai@unisoc.com/
Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h  |  1 -
 .../net/ethernet/stmicro/stmmac/stmmac_main.c | 32 ++-----------------
 2 files changed, 3 insertions(+), 30 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index b76acfe0d958..f5c0ff3af1d2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -397,7 +397,6 @@ struct stmmac_priv {
 };
 
 enum stmmac_state {
-	STMMAC_DOWN,
 	STMMAC_RESET_REQUESTED,
 	STMMAC_RESETING,
 	STMMAC_SERVICE_SCHED,
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index a685ce4638f6..7f7be965604e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -337,8 +337,7 @@ static void stmmac_enable_all_queues(struct stmmac_priv *priv)
 
 static void stmmac_service_event_schedule(struct stmmac_priv *priv)
 {
-	if (!test_bit(STMMAC_DOWN, &priv->state) &&
-	    !test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
+	if (!test_and_set_bit(STMMAC_SERVICE_SCHED, &priv->state))
 		queue_work(priv->wq, &priv->service_task);
 }
 
@@ -6487,10 +6486,6 @@ static irqreturn_t stmmac_interrupt(int irq, void *dev_id)
 	struct net_device *dev = (struct net_device *)dev_id;
 	struct stmmac_priv *priv = netdev_priv(dev);
 
-	/* Check if adapter is up */
-	if (test_bit(STMMAC_DOWN, &priv->state))
-		return IRQ_HANDLED;
-
 	/* Check ASP error if it isn't delivered via an individual IRQ */
 	if (priv->sfty_irq <= 0 && stmmac_safety_feat_interrupt(priv))
 		return IRQ_HANDLED;
@@ -6509,10 +6504,6 @@ static irqreturn_t stmmac_mac_interrupt(int irq, void *dev_id)
 	struct net_device *dev = (struct net_device *)dev_id;
 	struct stmmac_priv *priv = netdev_priv(dev);
 
-	/* Check if adapter is up */
-	if (test_bit(STMMAC_DOWN, &priv->state))
-		return IRQ_HANDLED;
-
 	/* To handle Common interrupts */
 	stmmac_common_interrupt(priv);
 
@@ -6527,10 +6518,6 @@ static irqreturn_t stmmac_safety_interrupt(int irq, void *dev_id)
 	struct net_device *dev = (struct net_device *)dev_id;
 	struct stmmac_priv *priv = netdev_priv(dev);
 
-	/* Check if adapter is up */
-	if (test_bit(STMMAC_DOWN, &priv->state))
-		return IRQ_HANDLED;
-
 	/* Check if a fatal error happened */
 	stmmac_safety_feat_interrupt(priv);
 
@@ -6548,10 +6535,6 @@ static irqreturn_t stmmac_msi_intr_tx(int irq, void *data)
 	dma_conf = container_of(tx_q, struct stmmac_dma_conf, tx_queue[chan]);
 	priv = container_of(dma_conf, struct stmmac_priv, dma_conf);
 
-	/* Check if adapter is up */
-	if (test_bit(STMMAC_DOWN, &priv->state))
-		return IRQ_HANDLED;
-
 	status = stmmac_napi_check(priv, chan, DMA_DIR_TX);
 
 	if (unlikely(status & tx_hard_error_bump_tc)) {
@@ -6574,10 +6557,6 @@ static irqreturn_t stmmac_msi_intr_rx(int irq, void *data)
 	dma_conf = container_of(rx_q, struct stmmac_dma_conf, rx_queue[chan]);
 	priv = container_of(dma_conf, struct stmmac_priv, dma_conf);
 
-	/* Check if adapter is up */
-	if (test_bit(STMMAC_DOWN, &priv->state))
-		return IRQ_HANDLED;
-
 	stmmac_napi_check(priv, chan, DMA_DIR_RX);
 
 	return IRQ_HANDLED;
@@ -7150,7 +7129,7 @@ static int stmmac_xdp_xmit(struct net_device *dev, int num_frames,
 	int i, nxmit = 0;
 	int queue;
 
-	if (unlikely(test_bit(STMMAC_DOWN, &priv->state)))
+	if (unlikely(test_bit(STMMAC_RESETING, &priv->state)))
 		return -ENETDOWN;
 
 	if (unlikely(flags & ~XDP_XMIT_FLAGS_MASK))
@@ -7418,7 +7397,7 @@ int stmmac_xsk_wakeup(struct net_device *dev, u32 queue, u32 flags)
 	struct stmmac_tx_queue *tx_q;
 	struct stmmac_channel *ch;
 
-	if (test_bit(STMMAC_DOWN, &priv->state) ||
+	if (test_bit(STMMAC_RESETING, &priv->state) ||
 	    !netif_carrier_ok(priv->dev))
 		return -ENETDOWN;
 
@@ -7527,9 +7506,6 @@ static void stmmac_reset_subtask(struct stmmac_priv *priv)
 {
 	if (!test_and_clear_bit(STMMAC_RESET_REQUESTED, &priv->state))
 		return;
-	if (test_bit(STMMAC_DOWN, &priv->state))
-		return;
-
 	netdev_err(priv->dev, "Reset adapter.\n");
 
 	rtnl_lock();
@@ -7537,10 +7513,8 @@ static void stmmac_reset_subtask(struct stmmac_priv *priv)
 	while (test_and_set_bit(STMMAC_RESETING, &priv->state))
 		usleep_range(1000, 2000);
 
-	set_bit(STMMAC_DOWN, &priv->state);
 	dev_close(priv->dev);
 	dev_open(priv->dev, NULL);
-	clear_bit(STMMAC_DOWN, &priv->state);
 	clear_bit(STMMAC_RESETING, &priv->state);
 	rtnl_unlock();
 }
-- 
2.34.1


