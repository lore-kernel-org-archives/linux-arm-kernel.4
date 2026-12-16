Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3748606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XLsxIfns;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xi/Jotnz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IsgOQhYElJGqa7tAd6HuuvuSQEKoNRpR2G7q7FFNTM8=; b=XLsxIfnst+qHtZ
	yVeztSF7bbohujxPr7xzIRPsURX8y3iXJOYGi1y3OyiT6rDJGRNO6xnQqjTxJ2mVW9FASaBpa3eGO
	BZ4j5FRD927Tcr12yW3SgL+c7YglcIEy+m0LgaXMRWH/rK2JY6+JK5irUgSgTnV/6S/9mFvZrVNug
	91w3T2iylw/JBVNNMu3FYwirreEMVncDSBmBaNHtdNczRBjmA1hDlhILZ4To2P1C2phwp3fAWpbLi
	gCUbny4aQxLLpYNkDG1eN9d/RvRGDUFHxodA/X1XeJ6uk+diLEH95d4Xc/10PGNrRhwVcgMproVNq
	lFJMFFdAFx7WP4qnsGJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcV5-0000000BtL6-0Huz;
	Wed, 16 Dec 2026 00:04:07 +0000
Received: from mail-oa1-x29.google.com ([2001:4860:4864:20::29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUf-0000000Bt0k-04qw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:42 +0000
Received: by mail-oa1-x29.google.com with SMTP id 586e51a60fabf-48e94879f02so521780fac.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379420; x=1797984220; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsgOQhYElJGqa7tAd6HuuvuSQEKoNRpR2G7q7FFNTM8=;
        b=Xi/JotnzuIIoOH0O6eRnZoKFvhnkMCwkgStZRA37b1va1ZZR/sUkLHz6ML1845HkMo
         0q4pdHvvQr8fQkPE4WhipuW/E+vLnUQ6yzBAeaBShfGp525uwxge0IKSEg+B/j9atLMY
         pGpYmp4yIsJSMrU7IOlJUNs5GFou1GcjHoLDdYwQONLqG6+eIrw2oCizdH9hwpqWlXod
         rafNT2dNRFkHvpVKy0J+5PzBLfN4TDh3l72LBSkUQhDTOZ4LvLZovcfAqUVOBipwZc9d
         octZBmNJkXzTNpasrfjXU0ZpeMFG/iLkQrZIswyevmAHcf2acNsB70PYYIXJQUi9J5S/
         L/tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379420; x=1797984220;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IsgOQhYElJGqa7tAd6HuuvuSQEKoNRpR2G7q7FFNTM8=;
        b=TOvfqjFMj7VlGIbCwQ6rM/MPXFaHox7tDZOEOfL+f7034niExaARUWKZDav5DvWvPW
         xWblORGjlKqPc9XrCGrNRmVMwwSC/BJQvl9JyQJH25SO+N42tr1qAFs2M41GgvjgMAX2
         YKV7bHim1UGv/qhOTzizsojfgtL+3FOG2NGARwaTK6DUQuoArZkErUtd9Ie7pVPsbKuo
         yrQo0xHxCQztN60ILKva44/my0cPZNEWVLyk9dF9tvrFb6gPxzg5wplBHSUh4tdbdCaZ
         +qLmCcTXbtxYugnq1ZjZua7B2UsGv0U1VyJwBfcH53JOwcUpYiudN9+33sbMMbc0rlqO
         P7nw==
X-Forwarded-Encrypted: i=1; AL+hErEBCRSac2rvrbaQzie5nxXG/SXvKBm00MwR1XSkQGgIc1z/TeEiblPdzqxoWdBZjdyvCrAFcn9PdV1F0QNMbaHH@lists.infradead.org
X-Gm-Message-State: AB4q+uFckonjqiyLagLCi/Rev7MHw4ffxxWBLi0EVaFTvtwlmRJe3BfN
	uS9wHZ5Ix1Izi2LPU55VtvfKYQnmrRR19g+ctUOlnsadTM1TG2qRDTkI
X-Gm-Gg: AZFdTZeRF3W4/vd6XbPrhmneXnx3gMTmDVibnTM3lPvcNDIOqE+KPZZDdlsTmGf9UBq
	K7opx1c0cDkqiRVaIvT1DEpBq0B1zCveSSJeaQ8Lo6q2j2tVGftZLnSpMuXUZegGG1WQnUNotcY
	FmcQrsD4xe2CKp7TbMkhAEGxTMOOk7q2BqM+uPfgV+CZR544FhfjbJ/h8+2dWhgIGYDUkKz9I0p
	jeAObNUeEMOs8AIjswHCdlY10DilmOZk/9j5Acrgcm8gGIqjZ1FeZxgD4JKn2KAI+iTEV+zmWCt
	otpS/KYfBrzICYMkvmAsbzx7lVvOoa+TrpNM07vKMVIipx04dn4iioXwPTWMfuw6MS2zhNQ91xr
	wjwwMQQZrq23kShuP79SIfEcY/87QmB0unmKwuAEvhF0sVjkTIT3N1LFzuSwi7IGRuV6YNS1a1G
	pv/QtkrFPCBwZcUydByig4whsOfXjbhqdganu7NN3hgCCN5NKdMjsTRc6mYNpHAeoRM3OU1P8+e
	7j1//LzipMqdWAD4pmvxv58YRTGhScdv8FWwHg6/gvWq4wNOicOA4SU0Tf8DEz0tf6zJob+fGEk
	QlUJyBKNrs/gNJu352sRaPSii2lWqYj4/0EhUVeRZ876FWpWW6xtg+pOzzcNvDK07eEl8JFYCVA
	MvaFzRrBfwdT88QeG1A5xPjnnF/CJtNC1yPRghM7LQvLdJ+wfMVJYaeEMa8WxmOf+OvAU+55cJh
	NM1qHo+rWyIJbq/Eg7YWd813uh83m4G2sm6WrFOBp73ZFJlCMRVDGrTflVp7NPvGhmCGxvwszJK
	Von9BRWiHyxSjTPQF9Qe/6b
X-Received: by 2002:a05:6820:569b:b0:71d:a6cf:9db9 with SMTP id 006d021491bc7-71ff41eed1emr316139eaf.43.1797379419852;
        Tue, 15 Dec 2026 16:03:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:07 -0700
Subject: [PATCH v5 08/16] dmaengine: sun6i: serialize allocator shutdown
 with channel startup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-8-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160341_103858_4587353D 
X-CRM114-Status: GOOD (  18.04  )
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

If removal races with pending DMA work, the allocator can start a
transfer and re-enable interrupts after shutdown has masked them.
A client can also queue the allocator again after tasklet_kill().

Only the interrupt handler checks tasklet_shutdown. Making that check
atomic does not serialize an enqueue with shutdown, and a tasklet
already queued can still program the controller.

Set the shutdown flag and mask interrupts under the device lock used
for channel startup. Check the flag under that lock both when queueing
the allocator and before it starts more work. Drop the lock before
waiting for the IRQ handler and tasklet to finish.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 29 +++++++++++++++++++++--------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index c30e244e50ea..18a256972a67 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -223,7 +223,7 @@ struct sun6i_dma_dev {
 	spinlock_t		lock;
 	struct reset_control	*rstc;
 	struct tasklet_struct	task;
-	atomic_t		tasklet_shutdown;
+	bool			tasklet_shutdown;
 	struct list_head	pending;
 	struct dma_pool		*pool;
 	struct sun6i_pchan	*pchans;
@@ -520,6 +520,14 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	return 0;
 }
 
+static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
+{
+	lockdep_assert_held(&sdev->lock);
+
+	if (!sdev->tasklet_shutdown)
+		tasklet_schedule(&sdev->task);
+}
+
 static void sun6i_dma_tasklet(struct tasklet_struct *t)
 {
 	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
@@ -528,6 +536,11 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 	unsigned int pchan_idx;
 
 	spin_lock_irq(&sdev->lock);
+	if (sdev->tasklet_shutdown) {
+		spin_unlock_irq(&sdev->lock);
+		return;
+	}
+
 	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
 		spin_lock(&vchan->vc.lock);
 
@@ -615,8 +628,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		if (!atomic_read(&sdev->tasklet_shutdown))
-			tasklet_schedule(&sdev->task);
+		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
 	spin_unlock_irqrestore(&sdev->lock, flags);
@@ -1061,7 +1073,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	if (vchan_issue_pending(&vchan->vc)) {
 		if (!vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
-			tasklet_schedule(&sdev->task);
+			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",
 				&vchan->vc);
 		}
@@ -1110,14 +1122,15 @@ static struct dma_chan *sun6i_dma_of_xlate(struct of_phandle_args *dma_spec,
 
 static inline void sun6i_kill_tasklet(struct sun6i_dma_dev *sdev)
 {
+	unsigned long flags;
 	int i;
 
-	/* Disable all interrupts from DMA */
+	/* Exclude new starts and allocator scheduling before draining either. */
+	spin_lock_irqsave(&sdev->lock, flags);
+	sdev->tasklet_shutdown = true;
 	for (i = 0; i < DMA_MAX_CHANNELS / sdev->cfg->num_channels_per_reg; i++)
 		sun6i_write_irq_en(sdev, i, 0);
-
-	/* Prevent spurious interrupts from scheduling the tasklet */
-	atomic_inc(&sdev->tasklet_shutdown);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	/* Make sure we won't have any further interrupts */
 	devm_free_irq(sdev->slave.dev, sdev->irq, sdev);

-- 
2.53.0


