Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310C7606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qJJOYKrT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGFbqG3S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bPluMEVsq1fcd/2/kENoSJW0juxe38/N67JwApwlVx8=; b=qJJOYKrTEgbhW7
	xMyoLi0ZjZzJVSZZR4vzofrL5FPjf51nrEQl2FRymUHOcUg1D5JqHWmzt8lhCzL3VaCgWYUfL6yo4
	CrOAbnLiVVX+vLzH75Hg+E6NIZuK8fMJqRHdvo7hivscvMLMuDT0ooOKkuPrxejglHU0lOMDt9Wxr
	m0UldNbZnFUuQ6TrMWIU/fUbq4Yp9q29EGqfqoIKeaCjcbTHvUF5rKDto85nV3tR3ZQ/xh8J+3x8R
	XzbrFN3DTD7tArgxyr+8SuvkguITLm1vCQ3FckdxQrBnA4101R/Lw0vLGnfDa5yZAIm/U6o6or3hk
	msanPKvdaTiZmpYKBEWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcV4-0000000BtKp-3ssA;
	Wed, 16 Dec 2026 00:04:06 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUd-0000000Bt0C-2Bnm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:41 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-866154e7ca4so400278a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379419; x=1797984219; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bPluMEVsq1fcd/2/kENoSJW0juxe38/N67JwApwlVx8=;
        b=AGFbqG3SxQY9LdKHigqC/yBfeCDKFBU1EA8k2AbNJ7IXZsdvfqpKdoP+53FrlYc7bq
         L7cOWB0MRDTgPXLro+A+fbHZCsrH5bDsvh2ofF2tL15tT8fXv3sV5DwNOGF+VAcbSVfE
         890K180z86mQ5VnDeLiq2nKcg7A2MOGAd+7YoEb4J88YuMS9GRvA2Zlscf4JT2stZCl1
         Y22oumQjw79N5nKfTED1NE6f1/mlnjCU/0nZ6W95F1v6+vFF0lrlH/v1J0vwvq6OLSHH
         VR4wQDum7b68rNat4nnwmgRRbKNBWxkjZ1TckMcjowA0JNpx2WOIA1JkZN+Ce6rGQo2h
         Ybkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379419; x=1797984219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bPluMEVsq1fcd/2/kENoSJW0juxe38/N67JwApwlVx8=;
        b=gON2z3zi1JfoPVb3zzAD+3AY1mmQaPgGonxaCyPzY9HKzxoFi8SmmXdXsTUk5Qrw06
         QveU8WT2p2tDZ1GuvGFwXWDzhkBB8BrcQkV1Cp8OEGrVsxte5YHsJ8ieKtEmZ0cSP1rn
         jjlkiByGMT6NH2X8wD5T3vKgGaRD4TUy/K3q8p7r0m2/Vk+KM5G4Yi2zo72o8skfRl5O
         XCAYeTwz0/pMSYUbPYMFYvnWqGb2cv/vvz78cMgC6jke9XbkxlwfU1V4SPuLUq1OcCFY
         /wwwXmok+lHw9GwaoAGKbILeMCKUypfQuI1E2e8n0m7BAup/XLxYGUZwPUjJYRH/jPA1
         UDEQ==
X-Forwarded-Encrypted: i=1; AL+hErElKkBFzEZqsCZU/i+b8iaWcSRoLIr1dhLlhuQcniZHlz2HwX8pXRXrVePpRMHqTtzaaTbsOassuhLNhC7jqpRt@lists.infradead.org
X-Gm-Message-State: AB4q+uGrr/WeAIy3EtlJo2UrYYqKqABAYJA2qhzi1NDkOB50kqIUFAnW
	Ksj9rbH1MqdwyRJuzWDNSKm3t6Q2Z65rq9ESadCCN1cODA4LVbnvszDv
X-Gm-Gg: AZFdTZcoGb55x7k4waSrs6oHAh22r4iPWTzJMpaPAKLIpXI8qql96JVmToJrurb5NDp
	m+bnh08l21PidgprmUeurZC9bbjK7o5i7jFOT+PcJG2AGF7/d/rgpWX5SDkm66L9M1Rj7Yv4DtB
	vtMhVatSJEvpofKGEUrDDgAE2ClZx25YSrqx5R2W/B/d8pmRDeUjdgxWEIPS6KCtXtUBjTqRP+m
	nP9IIeGNBOWblIxMVB9VGTcPO0M3eDQ3DfIi53gDsXOXVPd9h/a7uhUkfYaXgWDMBRxnmeD54JP
	rGCNz1cUndb2LIv5c9bit0zXcG1VZGuRQf6SLU4M661UO5g6Jgr2qHJy5ip5zhNcXfL1vreqVlL
	a2naDSqlXvPKn5pjo0A6mIjjOxIR+F8ihCRre+kt/LQEKzoVlIN2CHPPjLZ+Tlsdpbx13ng+rNG
	wTksg4vuPU16Z7YZOFpMVy5nt7Y4edYsgrSFcuJAhv3HUb+jHSaOFZMNVAx4fKX6SvuUA1RkMqI
	Z3GTno+I2Pc+afpzDRVI1dIMUQ5JNQQrDxRnsDlIR2xb3tEBEISZacEUsizt8aohnME2xXAB9Cp
	4PqeufnasTk0o9w5oDgoD9a7CjiGFmco/qFHUJB7DNDpLdBbJ0f3Kl7cQCWPFgee4pt4jEOySFZ
	COPsRH4YbRMpvJfIDQ3FEMDgEhSWsle2n4n28k2XBOxaxTTKFdCAXNHtqlXA/rt1eus1IXgyroP
	SG9V4nxs1HPTZuBgDkE69EI8m+jPVDNTOjmcq2CvbOjX4HjOYJtGYNx054L2aSVnaVNXZA9DY2G
	0Lu
X-Received: by 2002:a05:6830:264c:b0:81e:b1d2:95f with SMTP id 46e09a7af769-86619755ad0mr945135a34.28.1797379418578;
        Tue, 15 Dec 2026 16:03:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:06 -0700
Subject: [PATCH v5 07/16] dmaengine: sun6i: detach completed descriptors
 before invoking callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-7-71b695390a7b@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_160339_573798_3D7F6CB3 
X-CRM114-Status: GOOD (  16.19  )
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
index 5d39a2c0c2e1..c30e244e50ea 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -198,7 +198,6 @@ struct sun6i_pchan {
 	void __iomem		*base;
 	struct sun6i_vchan	*vchan;
 	struct sun6i_desc	*desc;
-	struct sun6i_desc	*done;
 };
 
 struct sun6i_vchan {
@@ -492,16 +491,12 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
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
 
@@ -538,7 +533,7 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 
 		pchan = vchan->phy;
 
-		if (pchan && pchan->done) {
+		if (pchan && !pchan->desc) {
 			if (sun6i_dma_start_desc(vchan)) {
 				/*
 				 * No current txd associated with this channel
@@ -584,6 +579,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 	u32 channels_per_reg = sdev->cfg->num_channels_per_reg;
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
+	struct sun6i_desc *desc;
 	unsigned long flags;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
@@ -603,13 +599,15 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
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
@@ -985,7 +983,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	pchan = vchan->phy;
 	list_del_init(&vchan->node);
 
-	if (pchan && pchan->desc && pchan->desc != pchan->done) {
+	if (pchan && pchan->desc) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
 		vchan_terminate_vdesc(vd);
@@ -1001,7 +999,6 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		vchan->phy = NULL;
 		pchan->vchan = NULL;
 		pchan->desc = NULL;
-		pchan->done = NULL;
 	}
 
 	spin_unlock(&vchan->vc.lock);

-- 
2.53.0


