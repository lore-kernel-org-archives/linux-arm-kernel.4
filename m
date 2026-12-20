Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAF7606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ap5/gaq5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPutlrR3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2V1Zl5HoLBlUfIoMGIspLRZYdTT/tjC/Cttor44Yz/4=; b=ap5/gaq5Q0z/vQ
	Uno4r1QFRsZ918bP7U+ucoam58joELjowUh8dE9mMxeZuPU6SPU/+icKReak5LUm9imEbMR6ZPfXG
	mtHdysutPiC4lIbvBU/BxNuPs3BlXPvfwCwipRwU7FAPUoVldvydLZLsTsUU5iF5lE6lh2sopZhfe
	Bk5W8XEE+Pg8Vdy4GioAg7yMV5UlCWGvGsWHTNuUwx64Vgm8QUCXVJTaZxM5/xQ5er1DznV3t0q+k
	XeXt41Y0leduvYupvGOqf9Nfvwcnkvs1kH/pqHbzXAhCUTK/CdSQI2wZTioUt0ROXgSk6IW2MKY1u
	Q6DXUc1eDerLXWQpefTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hc-00000005XWm-1jBO;
	Sun, 20 Dec 2026 01:27:08 +0000
Received: from mail-oo1-xc2a.google.com ([2607:f8b0:4864:20::c2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hW-00000005XSF-0Ghf
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:03 +0000
Received: by mail-oo1-xc2a.google.com with SMTP id 006d021491bc7-730d908d5bdso246502eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730021; x=1798334821; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2V1Zl5HoLBlUfIoMGIspLRZYdTT/tjC/Cttor44Yz/4=;
        b=lPutlrR35XPpShUTPYSMiNuXM4Xi6iieTvnXBDZIiMWPd3wlBqXtBaf2URIzwjWnrK
         0n3Iooit9OK04FdhyMqBg28gabW+wir/UNvupW0FPdmACczKYbV5dBNVd21dOrbP3a8r
         siJ19ZtQJSu3FVNhXroS5Q6rhWDy1r73hgNCKJlzn2pHx0MNjhm5d4OTjl3DZNa527Al
         QsmhbHfaZn4Bs6f23WhIrLUQLE83pQLm3L/bUr158GQVa+QisRr4GQ8PmQmZYwBHSODJ
         AjwpKI5v2JPxkALDtWktCRGZ16kCB8ODJup2uW56oGe2jcM/NfdQv5wwiNnpUbZkbhO1
         TDpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730021; x=1798334821;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2V1Zl5HoLBlUfIoMGIspLRZYdTT/tjC/Cttor44Yz/4=;
        b=L0fmmgd+DckdoyTXszH+Q6MVfBlZlGNVWg1kB+R0b1WCz6xecnFjBFYv+YL16n/z7F
         SGB6NF6KzPNhJZab7h5ufQ/doCNkki/AjuGUMFAdJQSpRPSybn37E3YXnBQDts8Mnyav
         TgP3KVkBtrfxmiSWUk0s9jNIaLnNKwCdps3mJjzrL8IC6DPSEi7SxPi6/MWwYvJ9vDSg
         w9d5cOuHMj5kEIN2bf06VETopEmBZWB4uqux5ISpY0tQnRhGW5wp9pOTjjeIWnT9lEfS
         EByUHN+89DjHyO8fZFADPitXlXcr9Gi7pktSdCGDcGX+kT8Tl4qWWXec32Kkrhs8XBkc
         Xw2w==
X-Forwarded-Encrypted: i=1; AL+hErEccEZkUOBsNgybKBfcMGKjfGuIz7DB3OaaZXIzPAjiF2J36oqvMPmi7gwAvm/o8IVuQoh3jDDGmVOT/bKpjzjd@lists.infradead.org
X-Gm-Message-State: AB4q+uF3bCvFTzUZJPIK+5YZW1R33vqcIhGY7sYx/RFdE5N7VTjGTWrp
	tV20Zk4U17pv/3ykQd85EzDgQLZecbv/7QlimZP+1FY9UNujOdF6/wp8EcgOwRdDD5g=
X-Gm-Gg: AZFdTZfNDDVbtWe3UsoHCzuyGtNk1MLSNCTOfuZGMGFWL5F8Rxnr8Crh0R3/9UadxrS
	+imjbwkpNPpH8Gpb2d7uJ8scppF8BLPC8LTBErj4Gd2v7CPYTzyPJQCSYTESNTRiUp9bPQ4Qe+u
	OYMHT+0BqgBooabkWF60Q6EIXSKCt3/Z+MFVEMeafRk0je5ZMPRe0Z848QBxzPYFAxDyXgNK9jy
	5pKZc+BBOnlfXbWAa4/Cd4dzAxJeYQEchbWRnGk+bMW9ZAaBK89BH152AplWkJ+FGyfjpCHrTH8
	MpF5ueWu94zp0TPavNg2+ygSpGPz/9/cmPlqXbkHNE4rZsbNfh8avP+DBuLsLN/97KJo5GFj71K
	knZt2K9K6RU7xNiMZSHQUNBWj/vGVv7MirWa/9TkBM5PmxWLgOVhl/7mb4tU08B17AG9blO64fZ
	oDoXmw62rYLTLH18q+hmPwJn+fapaHFMgzjcl+8WSQ20J837hCqy+O3krH9JRiNVZOofD0VCJLK
	xDO+2EkVZtEQhwMwmBUqBI9Voph236yYx52g8DUG7iTuIkm33ny0M4MrZ+Y4ciJhMGXkNWhEEls
	jW9xNGIOG/yAQHlX32b9Ukqn2VeARxDmKF0G9mbcibnGj3kyIS3exhuUQAxHSfSBVK1J7jXFC5r
	RqfMRmKqjiH882wgjuHXSnSbguZulbsQS3vvQH0/ydSeIU+J8axfGTcXOUXknpG9FpX+ieOVN0I
	8NRYthpKpFgat/FhZxf/rEAJMG0GbUxWM99kpCrjaH1MtnPZJTLCFYWqt6BYUwYe7lXvU9aBE9m
	tK+
X-Received: by 2002:a05:6820:98c:b0:71a:fb0f:810b with SMTP id 006d021491bc7-72ec55da4a2mr1978485eaf.29.1797730021319;
        Sat, 19 Dec 2026 17:27:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:15 -0700
Subject: [PATCH v6 06/16] dmaengine: sun6i: detach completed descriptors
 before invoking callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-6-46216713522a@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_172702_125378_2E830C5A 
X-CRM114-Status: GOOD (  15.39  )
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

Finite completion publishes a descriptor to virt-dma but leaves pchan->desc
pointing to it until the allocator runs. The virtual-channel tasklet may
free that descriptor first. A residue query for another incomplete cookie
can still pass the retired descriptor to sun6i_get_chan_size().

Clear the active descriptor pointer before publishing completion. An
assigned physical channel without a descriptor is ready for the allocator
to start its next transfer or release it. Use that state in place of the
completed-descriptor pointer, so residue queries and termination only
consult descriptors still owned by the physical channel.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index e66ba68cd091..cd5ab3524891 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -198,7 +198,6 @@ struct sun6i_pchan {
 	void __iomem		*base;
 	struct sun6i_vchan	*vchan;
 	struct sun6i_desc	*desc;
-	struct sun6i_desc	*done;
 };
 
 struct sun6i_vchan {
@@ -498,16 +497,12 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	if (!pchan)
 		return -EAGAIN;
 
-	if (!desc) {
-		pchan->desc = NULL;
-		pchan->done = NULL;
+	if (!desc)
 		return -EAGAIN;
-	}
 
 	list_del(&desc->node);
 
 	pchan->desc = to_sun6i_desc(&desc->tx);
-	pchan->done = NULL;
 
 	sun6i_dma_dump_lli(vchan, pchan->desc->v_lli, pchan->desc->p_lli);
 
@@ -544,7 +539,7 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 
 		pchan = vchan->phy;
 
-		if (pchan && pchan->done) {
+		if (pchan && !pchan->desc) {
 			if (sun6i_dma_start_desc(vchan)) {
 				/*
 				 * No current txd associated with this channel
@@ -591,6 +586,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	u32 banks = sun6i_dma_irq_banks(sdev);
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
+	struct sun6i_desc *desc;
 	unsigned long flags;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
@@ -610,13 +606,15 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 		     i * channels_per_reg + j < sdev->num_pchans; j++) {
 			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
-			if (vchan && (status & vchan->irq_type)) {
+			desc = pchan->desc;
+			if (vchan && desc && (status & vchan->irq_type)) {
 				spin_lock(&vchan->vc.lock);
 				if (vchan->cyclic) {
-					vchan_cyclic_callback(&pchan->desc->vd);
+					vchan_cyclic_callback(&desc->vd);
 				} else {
-					vchan_cookie_complete(&pchan->desc->vd);
-					pchan->done = pchan->desc;
+					/* Completion transfers ownership to virt-dma. */
+					pchan->desc = NULL;
+					vchan_cookie_complete(&desc->vd);
 				}
 				spin_unlock(&vchan->vc.lock);
 			}
@@ -992,7 +990,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	pchan = vchan->phy;
 	list_del_init(&vchan->node);
 
-	if (pchan && pchan->desc && pchan->desc != pchan->done) {
+	if (pchan && pchan->desc) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
 		vchan_terminate_vdesc(vd);
@@ -1008,7 +1006,6 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		vchan->phy = NULL;
 		pchan->vchan = NULL;
 		pchan->desc = NULL;
-		pchan->done = NULL;
 	}
 
 	spin_unlock(&vchan->vc.lock);

-- 
2.53.0


