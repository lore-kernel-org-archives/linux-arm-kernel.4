Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9814A606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jb2tzYnJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djwCTa70
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mjQmxqNh7dbnTFeAlEm7Fje5BXD/F1lZUjE/MXgm7aY=; b=Jb2tzYnJmMwiPB
	HhcamAJ24PHilW3OhUu7Cez1IzLtR0VpIWMHsD7GR1YOw1BUsCd6riOFdJN/C9TGzpjgSRpm9XmqC
	qv5LYNcwmD5lj9I0Ey2C4Bjro7lMYvbFiGpE5hSF3SXmxRRtKXzRTUoBgzK/gt5jKMv4hVDBj0SmU
	YrnpDdMjgBB4agE+enayiolqwyqC2HiinIqxwqoKKL9Zm8zE9cTNqTIWBvJgEyajsAbMTuUKF2WUk
	aSpmKuxB8YMFUjDtZoopstvYfkHjTMJp9rUcigeg3Qv5abe4if/vnMV+8g2poMRMdzVdhDWRG42n8
	R0NoPsvY/dDQg5tU93MQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5if-00000005YGv-1wxo;
	Sun, 20 Dec 2026 01:28:13 +0000
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hd-00000005XWq-0CWv
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:11 +0000
Received: by mail-ot1-x32a.google.com with SMTP id 46e09a7af769-866530caba5so322394a34.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730028; x=1798334828; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjQmxqNh7dbnTFeAlEm7Fje5BXD/F1lZUjE/MXgm7aY=;
        b=djwCTa709sleSakrn8W/w4JvHHYQv2Eat6+PgHB3KNAgmOHfIJYzWBs6JM4T6kxz+c
         EDpeAATk1ffaEmuU14qaQ9Wg3JuLrbVhYGpcgCNK7TwmLSQqnQrm8EQMA/cDN90YnpR8
         ql9PT9r3EoQ4sUkqh7j5pOLA7v+whfpIExHHeavyjqRhf8MMULXglr/cNdapoFeZYRhU
         It3ImdpN9YnU8A3LMhcy7H3LxH+WCEe8cDbVvYoZzcyUeYeEKOqfiTts38PoF6fnOlpo
         yZsbI7rRiYt/p3YykMwLZetcoOGiMe2MIIBv1tAhIL28MX/i1p5QymOEVjzHDevywSq7
         W9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730028; x=1798334828;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjQmxqNh7dbnTFeAlEm7Fje5BXD/F1lZUjE/MXgm7aY=;
        b=SlKcOf4rTQNt0IzxAmmeSZcpxrte8dZo9gdwRx9cwIo/Bpwip1i3qlscj6DRgstquM
         mf4nlSYl9tDSoQI3zTmWezGflf2mr+doXIaKuTxfCSxkaFZcEED6oiJf87NoXO/gjaiX
         nqcpwK34TQXzTAeMJ7aJxaiePOq7mbmI9ZLyiJLGtpLEHgWCodLs+4KK59pCkVisxB8C
         fKAYr6Qkyt4W61XUPviz9mlQCk690Ovcw1FWonFchrBBKEQwZIwgJZEKR5e3NMlgN5Ur
         kr2ojmO507CUN1gSrjbyLY6a8ChHS6Ph3VnEoLMBQHERGPgZ35EBMuA2YAHoRzZaAcFD
         rY2w==
X-Forwarded-Encrypted: i=1; AL+hErF8Zvm6nvs9p5BUAmjV4xDhmPx0zqzVQ9iqd06b1v0lzN3NfVNilI7y8P9vaTqp2PSa8gz45U3HgYKyQhJ1Jvf7@lists.infradead.org
X-Gm-Message-State: AB4q+uGY+dP2kDqMEtJoxHqhwLKl4CZSU3NbbAp5atfWZKxHqeJ6dTd4
	zTVi2wTVoXzs4kR6JrKthkkuNaMubfKYE+LP9fDp2/CqTn5U4p0yNja+
X-Gm-Gg: AZFdTZc0YdeYm+zTU9EqRd5dJbd951ECwrJVZ15C2dg4CuEqsIQw/3Bv20PWFOqEjTe
	bfuprEsoUw5XR30a7NhvtqwYygEBrsP76VhgcdJJ/Bbk05GcpLlVnjCW5k5Wro/4osdpVNSnlIt
	hT30BfV4/XVT1l2QSXfQvomTZvpIw/hK4Q6Hf3Z7gBO2hhT9jOTmFdgZpmjpxKMuNN6m8aYcbCq
	3Mlj4oDgHGZySuVkOW4JXed5Bagj/vY/eAxCUfgLdnytYc1SdKnN1L3JH89Gtsv+jK05O2ADjMt
	j04/eE4rOB1ja42bA0MqSI2GkqPI//OaZdIQjZgpeNrm131AshzecRpcEBclWiC3d2fc8oqdoSf
	C2lW5JCXgZBU56+rb8L0QQbeOgEVUaNbd6Oqg6fLtkGS5SSze5Mq5HMFZU5ec6jDY/FUzBEZjcQ
	wlmnRHDmvXRy+33qA+bivArREOdK8WpMPtw4FW/aKDw7AWO9e1L1Uo8ClyxryBHlVfOYWa/9agt
	ZpemgrSlAZjbS3WUaubBkSvy/KPdbHFay7rKarR4Q6unfKsL7+gbwTrKZJadWg27Ui6+PSsi36g
	NZA9qDtn1Cya9qpJoFa23Z9S7X1wug33N8U/EkIs57V6euqmLJajXR6x58+pxLsOJeDlFkSE2P1
	xmmgAM3Ac5qkaLVBsX4AVA4fYI9ohr6qrWgfanvp33LaIqdOdp2yEVnJwRf6t10kGitEiKJy946
	RlV67JaFsG1n0PRt45sBB6FKpmT0ksikB91ynIeauKC2V1XEnrIsSZSf7NMIcsTGWioN+mV7XSh
	blt
X-Received: by 2002:a05:6820:e032:b0:715:10ef:578b with SMTP id 006d021491bc7-72ee0fd6276mr1580863eaf.62.1797730027911;
        Sat, 19 Dec 2026 17:27:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:21 -0700
Subject: [PATCH v6 12/16] dmaengine: sun6i: synchronize callbacks before
 releasing channel resources
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-12-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_172709_141896_08456E68 
X-CRM114-Status: GOOD (  15.11  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver has no device_synchronize callback. dmaengine_terminate_sync()
therefore returns after stopping the channel without waiting for the
virtual-channel tasklet. That tasklet may already have removed completed
descriptors from the shared list and be executing their callbacks. For
example, serial8250_release_dma() frees the RX buffer and unmaps the TX
buffer immediately after terminate_sync(), while those callbacks can
still access them.

Use vchan_dma_synchronize() for device_synchronize. Channel termination
excludes the interrupt handler and allocator before detaching the channel,
so they cannot schedule another completion for that transfer. Also stop
the channel and synchronize when freeing its resources.

Keep terminated cyclic descriptors on desc_terminated until synchronization
finishes. vchan_complete() may retain that descriptor outside vc.lock.
Ordinary active descriptors have not published a callback and can still be
freed by terminate_all(). This avoids accumulating descriptors on each
8250 partial-RX flush, which uses the atomic termination API.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 039b583c5c8e..818f2fb0f260 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -1022,12 +1022,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	if (pchan && pchan->desc) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
-		vchan_terminate_vdesc(vd);
+		/* A cyclic callback may still hold this descriptor outside vc.lock. */
+		if (vchan->cyclic)
+			vchan_terminate_vdesc(vd);
+		else
+			list_add_tail(&vd->node, &head);
 	}
 
 	vchan->cyclic = false;
 	vchan->paused = false;
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* Leave terminated cyclic descriptors for the sleepable synchronize. */
+	list_splice_tail_init(&vchan->vc.desc_allocated, &head);
+	list_splice_tail_init(&vchan->vc.desc_submitted, &head);
+	list_splice_tail_init(&vchan->vc.desc_issued, &head);
+	list_splice_tail_init(&vchan->vc.desc_completed, &head);
 
 	if (pchan) {
 		writel(DMA_CHAN_ENABLE_STOP, pchan->base + DMA_CHAN_ENABLE);
@@ -1124,14 +1132,10 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 
 static void sun6i_dma_free_chan_resources(struct dma_chan *chan)
 {
-	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	unsigned long flags;
-
-	spin_lock_irqsave(&sdev->lock, flags);
-	list_del_init(&vchan->node);
-	spin_unlock_irqrestore(&sdev->lock, flags);
 
+	sun6i_dma_terminate_all(chan);
+	vchan_dma_synchronize(chan);
 	vchan_free_chan_resources(&vchan->vc);
 }
 
@@ -1507,6 +1511,7 @@ static int sun6i_dma_probe(struct platform_device *pdev)
 	sdc->slave.device_pause			= sun6i_dma_pause;
 	sdc->slave.device_resume		= sun6i_dma_resume;
 	sdc->slave.device_terminate_all		= sun6i_dma_terminate_all;
+	sdc->slave.device_synchronize		= vchan_dma_synchronize;
 	sdc->slave.src_addr_widths		= sdc->cfg->src_addr_widths;
 	sdc->slave.dst_addr_widths		= sdc->cfg->dst_addr_widths;
 	sdc->slave.directions			= BIT(DMA_DEV_TO_MEM) |

-- 
2.53.0


