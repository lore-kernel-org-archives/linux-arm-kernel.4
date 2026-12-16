Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 225D9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lQOIbCxD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQ8tVxDo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OM7vy7wXEaR8+ujUkGwUTfBjky+98Fv6z22AKuzpwME=; b=lQOIbCxDeZ+Fte
	fygTAk/kx+N4D1hydoihqT1I0RurlPpzEyIr4kIAu7E9ZpCeE91Gl30ys1GFMkMKv6Y+BJcvwfklM
	LrDnW+s+ciex8tDmUyMUqODM5BcnJXZwql1kmlI5Bv5K7dA9AbEZQ+jm/RnNgPXP1teT/1ugjHyK2
	FXOatZ/2Azl39KoBU/WJMoyoOh5woKgEYDRexJ+2cJxpgOU+vIHVDYZ4zP+S96bzl7Qvf/qBhXPMm
	jHe4cMHgJ8Y8Z4Rl5CGGsfDof3W7w9uQXDJgFbF36O2G0dmlW/PziHJv+BxmtjkPKprBFuESAVQf3
	F6SbZgHuAndheXSWn6KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcV9-0000000BtS5-2I8I;
	Wed, 16 Dec 2026 00:04:11 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUo-0000000BtBI-1402
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:54 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-8479f46ecd8so601451a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379429; x=1797984229; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OM7vy7wXEaR8+ujUkGwUTfBjky+98Fv6z22AKuzpwME=;
        b=RQ8tVxDogIQQMGBxIai2HdPNdhtE+W31v2n+UQxb3BNEV3BBp4K87/m/dU1VxDMbW3
         Y3+Tc2H9XOtclg9QIVKGKqd2pEbopZJV1EzXOnrUuIcWDap2z0rJd9cyoBb/Titg9Fpy
         trJpqB2roGa1z9hpXPjudMNvRmGeMGcZMn9DnsnUcDU1moFPkGiuoRY0ftLaFREQxaTl
         TLVod7rNeyhzzwiTLpWURB2ITw/FLw+yQldSl5Wzd2AuUfbi+8LXoIIIT5E9/2pBepVC
         fCPhOnJa2bNW+NFhu0VJsOQ4Rr/KB3awGm04omvoUmNwvQyjqMOdH3uBJRTWrvFBS4OV
         UC5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379429; x=1797984229;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OM7vy7wXEaR8+ujUkGwUTfBjky+98Fv6z22AKuzpwME=;
        b=w3Ehe/WuwBsXc7n0izc+Aly9KgaJ+VvDWFKmQC6UJwEzJOGrybXd7wxNRtzRFTLMma
         av2GJveRH7+MgwjyX9OYgiPxYtmmM0bWXcDsTFvfR7OGO0/xr+KBTXpAahfomPlBhyT8
         cNk2tfrGTTwdztuMJsh+NCcTl+UBNRlSRtzMJqAGnofdk5MriaA4/TWCDdEptuFrSHX1
         H3EEpQ3NIb5JOuJKInFAak3sUj5lAAQp5NNuiRhE5VEoUNl6sUtRB/oFtL10DWh4j3ZJ
         +b5yHoEnvnJRB2qg+B5m3kv46e8EmoZcoYLk0GM+rpRxMKJuvvWJeTsegO/DaQJsD3Kj
         hPuw==
X-Forwarded-Encrypted: i=1; AL+hErFdOw0LksvA5IwHiXL7aoYgmu96nUV7NTEEzIxegmjQpmkAOEvGT+fMNKZUCjPig++o+yt/FcbB4/WTCkchudat@lists.infradead.org
X-Gm-Message-State: AB4q+uE3xkiJzSWqPz1olxtQd6uLV/3mBVdx+IBe8aFcU4bLST6v9/cY
	ZzfufLbNQrjaPzoiFMAe6viDPjNqaFKJ46c4f5xMZnkC4QBmb2LdjyMz
X-Gm-Gg: AZFdTZeVbz7gvx2vBQIRzqBooU0qOQFkqqcD4W/zVPKKyGbXNl/7oyH2E8bluKyATmP
	UOPV1RucHXKsgfaVP7ZLKDLOvp8Z6Ang0PuczXtR5Zr4RRpUJ4tJwhfhtFVZRSeD3GucoLhCJhA
	iTp1pE7ozQZRcdSM4UhNhkF7pHi0VsL9BEOKQhzuN0indLLj9/BYTM0+pPEEcam/WVcPS7ZL4pM
	eM8bUP97YvhmJqXChrFy6J/E+aGxUlq6qrGJIFDoPI+ikJXPBPw9ItU/4mVpNSKmdJAfd48AraY
	yhtWZLtryjTUOLUFg5Ul8Qho9KhZ0u7TY7ps7cu2HLZH+pOpOkd9W2kD7b87gdh9f4XzlxIHqlZ
	TRkxTjYvqaMQd1WhRCsRHd09DwGTD7Ga8f8eGc+iaSj1AkfzYR/eTMZ1Zv7oSAVdnBwo0KOuZRc
	eAVLYABI0LE5562S95vX061P32tNHJq7RO22DgvmMjwqVKG1QDfNCchzL6aXck5pr9Zxke2xsY8
	+sBILbdw2EDMKZ9vFD3dAmx1W9/itcB/ktBkdc/KzGPCu48KCp63GMyeAlFjga9LmUBgyAJcbNL
	SCLQD57dMtGk/OEiGgAVHExTy6IfDTir0ebsuec2VkXhhMYcnk4uJdlMxJkHOAlAEqZaOlwXzfw
	r84GzKkX62Et+g9ysorQpWsLaLgO7GDgNYIVjcKxK2NQZOfoB41NdtU0xZfsQ3fxCqxG4NjNw7n
	G259dUDISxR+ICFqU45PTCx62eYlK5YEzuESTycKUxdOL5QHY7RI68qJaL3G/rXpwaaa20vvSqp
	pY=
X-Received: by 2002:a05:6830:719b:b0:864:52bf:5824 with SMTP id 46e09a7af769-8661cccd773mr295793a34.30.1797379429008;
        Tue, 15 Dec 2026 16:03:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:13 -0700
Subject: [PATCH v5 14/16] dmaengine: sun6i: bound allocator locking to one
 physical channel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-14-71b695390a7b@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_160350_332611_F8F05AFA 
X-CRM114-Status: GOOD (  19.94  )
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

While the allocator scans all virtual channels and programs transfers
under the device lock, unrelated interrupts cannot be acknowledged.
An A31 has 53 virtual channels but only 16 physical channels.

Visit each physical channel once and drop the lock between channels.
Skip active transfers. For an idle channel, try the current owner's
next transfer before assigning the channel to the first waiter. Keep
the lock across that decision and descriptor programming.

Only finite completions need the allocator. A cyclic period interrupt
leaves its physical channel busy and only needs the callback tasklet.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 94 +++++++++++++++++++++++--------------------------
 1 file changed, 45 insertions(+), 49 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 863dbe93a211..97697f9e613d 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -534,67 +534,60 @@ static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
 		tasklet_schedule(&sdev->task);
 }
 
-static void sun6i_dma_tasklet(struct tasklet_struct *t)
+static void sun6i_dma_service_pchan(struct sun6i_dma_dev *sdev,
+				    struct sun6i_pchan *pchan)
 {
-	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
-	struct sun6i_vchan *vchan;
-	struct sun6i_pchan *pchan;
-	unsigned int pchan_idx;
+	struct sun6i_vchan *vchan = pchan->vchan;
 
-	spin_lock_irq(&sdev->lock);
-	if (sdev->tasklet_shutdown) {
-		spin_unlock_irq(&sdev->lock);
+	lockdep_assert_held(&sdev->lock);
+
+	if (pchan->desc)
 		return;
-	}
 
-	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
+	/* Give the current owner first chance to start another transfer. */
+	if (vchan) {
 		spin_lock(&vchan->vc.lock);
-
-		pchan = vchan->phy;
-
-		if (pchan && !pchan->desc) {
-			if (vchan->paused || sun6i_dma_start_desc(vchan)) {
-				/*
-				 * No current txd associated with this channel
-				 */
-				dev_dbg(sdev->slave.dev, "pchan %u: free\n",
-					pchan->idx);
-
-				/* The next owner must not inherit a pause request. */
-				if (vchan->paused)
-					writel(DMA_CHAN_PAUSE_RESUME,
-					       pchan->base + DMA_CHAN_PAUSE);
-
-				/* Mark this channel free */
-				vchan->phy = NULL;
-				pchan->vchan = NULL;
-			}
+		if (!vchan->paused && !sun6i_dma_start_desc(vchan)) {
+			spin_unlock(&vchan->vc.lock);
+			return;
 		}
+
+		if (vchan->paused)
+			writel(DMA_CHAN_PAUSE_RESUME, pchan->base + DMA_CHAN_PAUSE);
+		dev_dbg(sdev->slave.dev, "pchan %u: free\n", pchan->idx);
+		vchan->phy = NULL;
+		pchan->vchan = NULL;
 		spin_unlock(&vchan->vc.lock);
 	}
 
-	for (pchan_idx = 0; pchan_idx < sdev->num_pchans; pchan_idx++) {
-		pchan = &sdev->pchans[pchan_idx];
-
-		if (pchan->vchan || list_empty(&sdev->pending))
-			continue;
+	if (list_empty(&sdev->pending))
+		return;
 
-		vchan = list_first_entry(&sdev->pending,
-					 struct sun6i_vchan, node);
-		spin_lock(&vchan->vc.lock);
+	vchan = list_first_entry(&sdev->pending, struct sun6i_vchan, node);
+	spin_lock(&vchan->vc.lock);
+	list_del_init(&vchan->node);
+	pchan->vchan = vchan;
+	vchan->phy = pchan;
+	dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
+		pchan->idx, &vchan->vc);
+	sun6i_dma_start_desc(vchan);
+	spin_unlock(&vchan->vc.lock);
+}
 
-		/* Remove from pending channels */
-		list_del_init(&vchan->node);
+static void sun6i_dma_tasklet(struct tasklet_struct *t)
+{
+	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
+	unsigned int i;
 
-		/* Mark this channel allocated */
-		pchan->vchan = vchan;
-		vchan->phy = pchan;
-		dev_dbg(sdev->slave.dev, "pchan %u: alloc vchan %p\n",
-			pchan->idx, &vchan->vc);
-		sun6i_dma_start_desc(vchan);
-		spin_unlock(&vchan->vc.lock);
+	for (i = 0; i < sdev->num_pchans; i++) {
+		spin_lock_irq(&sdev->lock);
+		if (sdev->tasklet_shutdown) {
+			spin_unlock_irq(&sdev->lock);
+			return;
+		}
+		sun6i_dma_service_pchan(sdev, &sdev->pchans[i]);
+		spin_unlock_irq(&sdev->lock);
 	}
-	spin_unlock_irq(&sdev->lock);
 }
 
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
@@ -605,6 +598,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	struct sun6i_pchan *pchan;
 	struct sun6i_desc *desc;
 	unsigned long flags;
+	bool completed = false;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
@@ -632,6 +626,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 					/* Completion transfers ownership to virt-dma. */
 					pchan->desc = NULL;
 					vchan_cookie_complete(&desc->vd);
+					completed = true;
 				}
 				spin_unlock(&vchan->vc.lock);
 			}
@@ -639,9 +634,10 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
+	if (completed)
+		sun6i_dma_schedule(sdev);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return ret;

-- 
2.53.0


