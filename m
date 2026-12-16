Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D846606A337
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xFDBGSbz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUYLKV7f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BYPMwQHY2CvRff4OSndYkWjdozz7Z0W3JZ2w1a+VHXs=; b=xFDBGSbzXjAEpP
	jy5G+KYwUu9jSAjymUkXgzTRzSXppTKhtULk+JZPralWPc3K9PIQpan1099M7SSc4FOV+sWGA8wld
	S8alsGFol1PH45FIUhiwhtLjzQTEgul/jISnB2GnK5yLzVkBKoahaaDrFBPNN4sTuYRkyvRkCa0I+
	4r2I1hkWb4wLuIcB8H4xf1Jw0DUnKcZ69sLhI1TYWdAQT+cwNmcpIP2/X6gYArXDJmPrvg9GFBHoP
	4sFkGt0F8e95bt7LfTIDphAH9KVSYilfoxZI3J/YnR+jsZCs2Cn2JSSYubLVegvOiBxelO6fqlbLq
	uvhcskYoyhkJ5ClE0Jrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcV5-0000000BtMH-30ko;
	Wed, 16 Dec 2026 00:04:07 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUi-0000000Bt54-06Vx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:45 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-864aea1604bso687428a34.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379423; x=1797984223; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BYPMwQHY2CvRff4OSndYkWjdozz7Z0W3JZ2w1a+VHXs=;
        b=VUYLKV7fXBtV4H1S4KWjoMPJErCxeo8FkjgNSGmSLGZXlqq8hZSm0599xsOZLlJA37
         yDEqelFcjnEeZNEoZNXTyJwVwEhaPChsM7j7LJwtfByu2Ou9PIsl9cDoxiB5s5cw1a7l
         cDHS1LqzToai5cEbY+NcICY4YzjuGf2z4zofG3WUSWoMq83Yg2eJntIm2VZ4yFhxgs/9
         xbOTZTmsCh2b4gYW+hQBfAU0TJn0FYGOtHJ/Ifb4EyLjLS9Mrj3lH+ydT7jKriVwqlT0
         W9gyurOBEXk7ubq0zEOBIGCyemUtCHrCKi6YqveEzIeURI/+atC4IgIjivUu4db+RZrW
         Qm4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379423; x=1797984223;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BYPMwQHY2CvRff4OSndYkWjdozz7Z0W3JZ2w1a+VHXs=;
        b=aoGb0nRKeuLi36VZvcqkxY7T4ERPHRKwZ2i5jlqK28s67A23bulChbC9/+h5mdVhgT
         cu0AxUhJmbTHcE1u092SAHYQ66F7L5tX6G1cqOWCTc2ATf02AmVbJALPjJjIIK/Tma/4
         qikcWWchBlARz/n2k8HrdtNq4BkzYLYyQq3ZcEqICguRVRdHj3fXwJcBPVnaHT2fR7u7
         rphOknSH+EuMT/A5nN5enCSCCsgdeWtpYHSOJcvVyMWcZLkGEuZyYlO2CHSgPgBRgAK/
         LtfoFCXJ+9ru7LhcO5XMUWAH4zucOxYv0CbNhfpoFUWbMGVd1+tstBc7DKGrz4fkEKwG
         Z9vQ==
X-Forwarded-Encrypted: i=1; AL+hErH3yDp1jzGvgcEij2iYr9g7CS3LqCZYT0Iy4oCFzLEuhCQSg7DqY6CUbWjWuaxIM+RblS8NeRZrAaTf4hxBixA4@lists.infradead.org
X-Gm-Message-State: AB4q+uFbnbMt3OU75QeKFJVq/oMwP3I+ZRjrVPrBj2+gzo3YG1B97X+4
	JdoMdYkTjDMdNS+ELJiEkIOElOsY983qFnzeuYNN+C/tp+XX2GvMqyAe
X-Gm-Gg: AZFdTZe5ncq2QNGNknwF4aLBvr0eU4t9MXysY/wyvLhapfLiz6pYxDCnHiWXKJHSzgW
	4n6xsr+0WTLJJF5OTC6HL3gBW3rwKtDjOoG9h9+dh/uD0cYyeiL2qtXkUieN52kgchJ8XcqCMmd
	vfZdA7rVcPpiR1nMkSO3ti5BwKwlglXPG8oOn0PQxjRDv3u5YGHXEhY3oSerUqBEs3m7wAHPC89
	kli0ADmS2WDZkoI9UngCy2Bvcs4fWVoL+6CMX66JaC+v5uKoUXjRoFymL0oPxDTWRwLzsNgda66
	wZhFwk9Mi2OntBWzCqGsVprAFdOXlM4xfbfd8je60ukMXpbzLw3x35Eg76j4eVEQVcuTK0+EhWT
	+Kgcgk3Sj/YXSFFhlLCio2pLJRuA4YSyP7kvxaXQKRPQzl/cj54ZeCt//NA40/lOLD7KeYdlHxW
	c0HHSO+Sa6kZkorO6jmzeKvU6Fac48xa39NUbEPs0QimGmvXyKLfr0HVkT25600MRVW9rODbvHh
	lMgcMKZqt8hoh2MYqC6Gd0MoyQoNT7WnyEgQgt7vDW0afzAj4Dn1cYZYsS1ZDAk2yZj4Fl5RpdL
	Rw8TlDLoJLuEM4v39wqf3pL+LFnjeuZau6FiOtzQT0nt9Oa1jHdLc0XOdy+l/UHyJe1EX1cl8jS
	zTyMFMBsEP2bW86/00etH1RtV1N2RpHUSBGAI5ns34ifl5k0/WpT/wiuvZx8v3P6iVJkXHVILTp
	7sJEAebw2VAdXPKy0s2et6IvZEDnXfnhiMNq4mNSJ+b0rCR17IGTxjJqWIjgJRTYVpkCAirBc62
	LE=
X-Received: by 2002:a05:6820:1898:b0:71b:cfa4:c1c4 with SMTP id 006d021491bc7-71f690b4987mr696069eaf.48.1797379422855;
        Tue, 15 Dec 2026 16:03:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:09 -0700
Subject: [PATCH v5 10/16] dmaengine: sun6i: track paused virtual channels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-10-71b695390a7b@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160344_089139_D9B8E96F 
X-CRM114-Status: GOOD (  17.68  )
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
index 9273bd438764..892db173a061 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -208,6 +208,7 @@ struct sun6i_vchan {
 	u8			port;
 	u8			irq_type;
 	bool			cyclic;
+	bool			paused;
 };
 
 struct sun6i_dma_dev {
@@ -552,13 +553,18 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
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
@@ -949,10 +955,13 @@ static int sun6i_dma_pause(struct dma_chan *chan)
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
@@ -974,11 +983,13 @@ static int sun6i_dma_resume(struct dma_chan *chan)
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
@@ -1008,6 +1019,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	}
 
 	vchan->cyclic = false;
+	vchan->paused = false;
 	vchan_get_all_descriptors(&vchan->vc, &head);
 
 	if (pchan) {
@@ -1088,7 +1100,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	spin_lock(&vchan->vc.lock);
 
 	if (vchan_issue_pending(&vchan->vc)) {
-		if (!vchan->phy && list_empty(&vchan->node)) {
+		if (!vchan->paused && !vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
 			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",

-- 
2.53.0


