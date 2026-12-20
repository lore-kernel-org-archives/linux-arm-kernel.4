Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66B6606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4+yFh+wE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBI4R+eN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vo5DLju0lJgAEuwhmgCMuEBJz0HJ8494QcdwMmsNupE=; b=4+yFh+wEpwiR4b
	eh3ug+9VJG5xGxUwtj6MudJrJxzPrs8V/DulnHECRWLIgqKSSJkz0hGVAOrt40woATIVK1xBWIjMA
	FPGTeEHydCI/GrAIp+q5oInvTQdD+Pz3R5GtVtflwev2nH65c2BIUddq+ta5iOrlcUmTZUX8jOJLb
	AwKu7gzjbBTA2SfNLaIEgvtI4WQzw8p3vV+azBLuguvHVEDVTPr5/uJ0QtLne18lmwGQO1/Srxa0a
	Z3cfsQ8Xz/+pm3kty9G7ApTY2w1esjhDkvDT+2pXtesjNX7o/D4iJq5b2OaHpr4NJKMs21v3GO3rQ
	H308Nvko3Rmpaf3XaZrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5ie-00000005YGK-3F3j;
	Sun, 20 Dec 2026 01:28:12 +0000
Received: from mail-oo1-xc36.google.com ([2607:f8b0:4864:20::c36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hZ-00000005XTl-3Nu7
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:07 +0000
Received: by mail-oo1-xc36.google.com with SMTP id 006d021491bc7-731aea7597eso203131eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730025; x=1798334825; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vo5DLju0lJgAEuwhmgCMuEBJz0HJ8494QcdwMmsNupE=;
        b=XBI4R+eNEPAXK4VJS+7XFZDbZEGUwSUn/OeBnMaE2MivhXF9ZJnnIpIEUPiyc6eZhc
         rpp/sqnD5AVQpngAUCh0x3JGi4kpUrjgWisuAwABBT2rmKWEYgcOdHirVpdbIeO4PVxx
         FufsTAKF3PpWmXSzz/nnjB6WCRaUDnj8OOihyLci7Vk3IhEVKWFBWnja9dElR9a9suOV
         sE3k4ur4mXX0VzTXhMbAlEm4eCsL4KOq0iD8vvkaivWUL6I6r+vH7BwU0XT9fpqCoz30
         g1c+1h6f99usOQeuS+X1ufUT6CtpyfoNsin8kK//UmrGBFUVmDAsD5HrETwkf9pES/bO
         sCeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730025; x=1798334825;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vo5DLju0lJgAEuwhmgCMuEBJz0HJ8494QcdwMmsNupE=;
        b=WkboK3BNmdgjW3/61zjkgnMWNk/FkDeQXKFzAoI5Nyk2lSFQQgSz47p3I9r8q+ifIw
         kWR4wHUgKpQnSsww6YagimdylI620zz7STf9KMZT4qyS3lCOq7EOORJhU1m7hEp7pd8D
         AnLQ2KO82E0iDvT3LPuWSGvjNvLkEWxIW4ipEdtBr+VR2fc9eKIY47qY2xPS0WZhJg75
         GBVtJavzJy4inZaRVoPnCuodgOXRbMGzzHcdUGLUswWxEgsKx7Um6+YnD2Zj4YKySuJB
         kZr5LfmhMaP8YJMv3s9OomoNmxNyqkCAzWpcmsU3mKYf2P3sTka8N7RH9BEzIbVv1NHL
         TAsQ==
X-Forwarded-Encrypted: i=1; AL+hErFD6Lbh/zYEtv2h6UdZY0RVTN1ibK9/SFhfjwkf8siguvsOQPmSKfEj+uy/wOCpipsRkAGwSIgBMrx1YtXK9ueK@lists.infradead.org
X-Gm-Message-State: AB4q+uECVmydYrPJ00NenftW98gQ2y1Hr0w8DUOK/BjytKr8wt1gZgkK
	btXT9Q2zTzii1oi7rj1nLFM2TWPDBZrtZPTRlYixbJUuFuj/H7j8ygND
X-Gm-Gg: AZFdTZejFjI8E3riDMunHyXyjj/si7yI1H+BaJ3c5ZMlup8VxkI7Yc3XleMKIuq3D2t
	62ouk5PEpyRc/6Q3iMgr7nUF3ZZxV5wFnHrEGubj0mgDM34teYnRIzjyE9IO3AUfHMI9LVUeSDr
	c7O5JZ+Qlig05WyiA4d01XP3NPr0zDO4GXM92Pki/qup3jqqIH56UxLrlHx6HK/un1rkszjDAeU
	IaPU3GpOTw+lJqWMZEa/9xlJXP2CpXj2e64arG7qyDqMNPXFTu7kwLYNC22cSbJRvkEc3lLIK09
	WNT/ZiBrnDujVOR7Zo55rpn7p3J9oXwfUkDBqnu5T3b8LiGp7sCb/DNneEaYbS9ZTmyNuGFfvVZ
	4gAfuladEFSr0SeZLJOmNRZJ3CovW8jV8bM+ouH/g/YjZdhAf/5dLMpcKSwGfs573CQ25M0fCUu
	EawS0iSUtSXW4Z+TW6Yy0ZsVOoi2dzRgFvGRIat8webhONx/ArJdXOyNrYNV7sey9TsYVvCTNBM
	8JquSLpOuzvsXNQdeV8QUES1uxnp4xDWawj6u376RoJINrhqXAe+8OacCF1xif6NW6x5Yz8STq8
	a7oFsVJZKRuCqnE09KqfMeOrT1/dGiMWAUjJmHVeUR2BXKgbu9tOL4vLEzylYntuy782jUmUsLU
	wmodrTso229u8Pq/Rs2swx07/8ukxM23piNeZiJ3sYcacaf0XZm1gwmoMlym/BcOXlOzxXnHik9
	RYwGttCGx9DfNWAO7BUuGKZmeDcRKhDfE6VFN8Wz0GPG9m0vxMFRe1r43kdNXTmjg0z3IYcaO8e
	GGQ6jFj/7Lve/D6LXL05NOwyA==
X-Received: by 2002:a05:6820:4de1:b0:71a:fec1:da65 with SMTP id 006d021491bc7-72ecb1f32c0mr1532752eaf.46.1797730024721;
        Sat, 19 Dec 2026 17:27:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:18 -0700
Subject: [PATCH v6 09/16] dmaengine: sun6i: track paused virtual channels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-9-46216713522a@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_172705_898099_6EA087B8 
X-CRM114-Status: GOOD (  17.10  )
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

If a transfer completes while its virtual channel is paused, the
allocator can start the next descriptor before the client resumes
the channel. A new issue_pending() can also put a paused channel
back on the pending list. Conversely, resuming an unassigned channel
can leave it waiting indefinitely if no other transfer completes.

Track the pause state under the channel-assignment lock. Keep paused
channels off the pending list and retain their queued descriptors
until resume. If the active descriptor completes, clear the hardware
pause request and release the physical channel for another user.

Read back the pause register before returning so the posted write
has reached the controller when the client inspects the transfer.
This does not confirm that outstanding data transfers have finished.

On resume, requeue an unassigned channel with issued work only once
and schedule the allocator. Clear the pause state on termination.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index a03ceeaa6f9a..dea496bed807 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -208,6 +208,7 @@ struct sun6i_vchan {
 	u8			port;
 	u8			irq_type;
 	bool			cyclic;
+	bool			paused;
 };
 
 struct sun6i_dma_dev {
@@ -558,13 +559,18 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 		pchan = vchan->phy;
 
 		if (pchan && !pchan->desc) {
-			if (sun6i_dma_start_desc(vchan)) {
+			if (vchan->paused || sun6i_dma_start_desc(vchan)) {
 				/*
 				 * No current txd associated with this channel
 				 */
 				dev_dbg(sdev->slave.dev, "pchan %u: free\n",
 					pchan->idx);
 
+				/* The next owner must not inherit a pause request. */
+				if (vchan->paused)
+					writel(DMA_CHAN_PAUSE_RESUME,
+					       pchan->base + DMA_CHAN_PAUSE);
+
 				/* Mark this channel free */
 				vchan->phy = NULL;
 				pchan->vchan = NULL;
@@ -956,10 +962,13 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	vchan->paused = true;
 	pchan = vchan->phy;
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
+		/* Flush the request before clients inspect the transfer. */
+		readl(pchan->base + DMA_CHAN_PAUSE);
 	} else {
 		list_del_init(&vchan->node);
 	}
@@ -981,11 +990,13 @@ static int sun6i_dma_resume(struct dma_chan *chan)
 	spin_lock(&vchan->vc.lock);
 	pchan = vchan->phy;
 
+	vchan->paused = false;
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_RESUME,
 		       pchan->base + DMA_CHAN_PAUSE);
-	} else if (!list_empty(&vchan->vc.desc_issued)) {
+	} else if (!list_empty(&vchan->vc.desc_issued) && list_empty(&vchan->node)) {
 		list_add_tail(&vchan->node, &sdev->pending);
+		sun6i_dma_schedule(sdev);
 	}
 
 	spin_unlock(&vchan->vc.lock);
@@ -1015,6 +1026,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	}
 
 	vchan->cyclic = false;
+	vchan->paused = false;
 	vchan_get_all_descriptors(&vchan->vc, &head);
 
 	if (pchan) {
@@ -1095,7 +1107,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	spin_lock(&vchan->vc.lock);
 
 	if (vchan_issue_pending(&vchan->vc)) {
-		if (!vchan->phy && list_empty(&vchan->node)) {
+		if (!vchan->paused && !vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
 			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",

-- 
2.53.0


