Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E2F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 08:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qZb97Jxx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgVjzyK1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=me5G/zF4HGIDE2mILmG9XKYI0us8dPSYXCUQnKcKKjA=; b=qZb97JxxRGudc6L3cDsMJMnFqP
	TY1m6+4cTr3OLIDc5UeZ2/inwqff6VcFr1/VWDUw3jNnkm40W0ozvIPfNzn4L0flDOFnGYf4CF0zQ
	lmyru2aJZ2ZMeUVZmUCJ8gI7EF2pipAcRZNQOcNNxQcSt/CoSqNBcyDzgrTJZQi+Sy647j0X7Xj42
	EQn5o9bp01SRaG/hERIzuxanpGRTl3aXxhRtifNqV3XPZ+18xFjzGzrtVRHs2DazNpHZVN2L+1Am4
	AJxWeq+05K8v22pvDHWEMcC8lMC1wGGPcoagAsAgbC7KnNByLxH3RZhyZGhx4gvnCqZhB5p5rUI63
	n6mow+xg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSoS-00000003eCN-1tQv;
	Tue, 29 Dec 2026 08:44:08 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSoQ-00000003eBa-22Fw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 08:44:07 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f71743cfafso35395085ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 00:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533845; x=1799138645; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=me5G/zF4HGIDE2mILmG9XKYI0us8dPSYXCUQnKcKKjA=;
        b=JgVjzyK1OlxW8ki/49kFlv9x2B83uc27TzTGTZYe0Vz+/xwV4TFVk0eE96TSMyoySo
         Umxa1LiUK3fp6RtsZE/bXDpmV24A4N2LW42Doi/u0mlIGves6ATB1hPnWKAAmchaeGN2
         NsUQA3pJ2krp1bMXVz+dROHGWy7QPphyWM6+1N8LP7I7chay90hGJH09SguwT5jFwbHV
         HJy6eVF68mXVJKeMAElJwbSHyK/1KHmh0659ZbSc7YZV0/TY3eQjCxyp2U+Ws4tET2LC
         6S3K+L2/B22XvTrE0u7oCm60feYVVMGwGEgthvp/hsrNibzSb5FNsTdE1i8mmuBnGFcT
         5ehA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533845; x=1799138645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=me5G/zF4HGIDE2mILmG9XKYI0us8dPSYXCUQnKcKKjA=;
        b=PteF110vcA9tVaqn2k9yJ63j1EeXnB75IDA4m/C5shvLgqDTEmCHE8h5e5AoFl2VoL
         Wau+UAbkhbSaHkx7AP7DG+jE1PbAjER/AUG+grYmbjklxrO2VMJr3YkQuQiV+zvxkUNf
         Iv0P9P2LIlcinM3hLgt7BzLnWxZ6m0xEqIEtUjxmNcUiFmODuciiQrQZRI+TarOJEfJv
         TgObRI8c7NPfpKRibxT6R4NZFF+mYkXBARN763w9uvX61fSJs5F3JUGytJnW5lwLlIgE
         DCLaJNlF4eoEetW8ekJT0k+XE8ZIQvrfDhZQR2kcvyRbwRgw0CQ/U6SlghAtX7G1uohE
         e8aQ==
X-Forwarded-Encrypted: i=1; AL+hErFHRG+jkPqmK3MHv7pnQG+yhVW/h0mClBns3+rgWIgkZvy+ejbocFTER7Shk1smFMYkHlOiZ/eEHP9As/NoViYn@lists.infradead.org
X-Gm-Message-State: AB4q+uHmyVmDEw25YTUn1vxFuChFhyuqy6WUFeeywbBQD6EZeO02m/T+
	0MoIqAAZrOGNDnQtybHAXdohqslYESTT3kIsQ65BnrYS64xiBA3k5RWC
X-Gm-Gg: AZFdTZfGCpGAb87jn+5Zp3MraV373FEv0hnHtEOYt3U5P3/mTJyi/YFlzJNAnsmziP3
	ATjJQL/ejzzNUkArOMWFscSvpHYpd+AXsCUp1HeMCRpEH6Fnca0iJVYerEbl4BN68CHS0gl+sLw
	Q01p1eXcPlJ1bcQIZafupgmPX5+5d80cjwpEKp2ecDiVN+PLb8HtHCeNHf/KB3POCrCfgc/7l/+
	I24NFiJl1n/gH5epZJnJuoqEWdjWxov8qjVvxXnfHWQPWxW8BwRn8hnzv1TBL+jz0uMIHHhM5ct
	kFZyx2r+CIFDeqG3+ZI028ntk5HqM304PvyiTVjQg6MQ1NAZ9yhm9FI3fxdkLkpApjt5jM6+ics
	Niu+nxZ9tcjV8TpwH3+FnvXmK8AfTUVbHF4+M4dkpB3hATxcoOrJRggvD1Bf99+lKNWDkKtMcNE
	QVRv/SfqZAJDGGxjgI2LEfSqMZPMsVjSPL31EFSSrBKXf+8u3m7hJF35BGpaVjycfohc5UDj+Mh
	TbNZpSxaB20WYENsqceFL5gbXTRG53kjuNRTWLu5SwhpURuJxojpadsCcgZAmaPPV2MpgiU3L/W
	8nCjjoR82By+e8nPR4QS7BETr0KOITsjUCAnm9KLTdW2ygetPAXeMAAK0HxYuFDNRl9Q7RvnAyN
	B7aqigKc=
X-Received: by 2002:a17:903:98f:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f7722fee26mr194693915ad.50.1798533845365;
        Tue, 29 Dec 2026 00:44:05 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.58])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm188446465ad.53.2026.12.29.00.44.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 00:44:04 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dmaengine: sun6i: Fix a race on vchan descriptor that terminate_all() released
Date: Tue, 29 Dec 2026 16:43:59 +0800
Message-ID: <20261229084359.18876-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_004406_523613_FD792BA5 
X-CRM114-Status: GOOD (  18.38  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sun6i_dma_interrupt() reads pchan->vchan without a lock and then uses
pchan->desc, for cyclic transfers without vc.lock at all and for the
others without checking it again after taking the lock.
sun6i_dma_terminate_all() clears both under vc.lock:

  CPU0 sun6i_dma_interrupt()        CPU1 sun6i_dma_terminate_all()
  vchan = pchan->vchan
                                    spin_lock_irqsave(&vchan->vc.lock)
									vchan->cyclic = false
									pchan->vchan = NULL
                                    pchan->desc = NULL
                                    spin_unlock_irqrestore()
  vchan_cyclic_callback(&pchan->desc->vd)   -> NULL pointer dereference

The root cause is that the time-of-check (pchan->vchan) and time-of-use 
(pchan->desc) are not atomic in sun6i_dma_interrupt(). This patches
fixes this by doing all the checks and uses under vc.lock. The same 
pattern is also observed in sun6i_dma_terminate_all() and 
sun6i_dma_tx_status(), which read vchan->phy before they take vc.lock. 
The patch adopts the same approach to ensure consistency for them.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The 
bug was examined through source-code inspection.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Fixes: a90e173f3faf ("dmaengine: sun6i: Add cyclic capability")
Fixes: 826b15a7a8ed ("dmaengine: sun6i: Split device_control")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/dma/sun6i-dma.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -608,14 +608,17 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			pchan = sdev->pchans + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
-				if (vchan->cyclic) {
+				spin_lock(&vchan->vc.lock);
+				/* terminate_all() may have released it */
+				if (pchan->vchan != vchan || !pchan->desc) {
+					/* nothing to complete */
+				} else if (vchan->cyclic) {
 					vchan_cyclic_callback(&pchan->desc->vd);
 				} else {
-					spin_lock(&vchan->vc.lock);
 					vchan_cookie_complete(&pchan->desc->vd);
 					pchan->done = pchan->desc;
-					spin_unlock(&vchan->vc.lock);
 				}
+				spin_unlock(&vchan->vc.lock);
 			}
 
 			status = status >> DMA_IRQ_CHAN_WIDTH;
@@ -976,7 +979,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -986,6 +989,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 
+	pchan = vchan->phy;
 	if (pchan && pchan->desc && pchan->desc != pchan->done) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
@@ -1017,7 +1021,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	struct sun6i_dma_lli *lli;
 	struct virt_dma_desc *vd;
 	enum dma_status ret;
@@ -1030,6 +1034,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 
+	pchan = vchan->phy;
 	vd = vchan_find_desc(&vchan->vc, cookie);
 
 	if (vd) {

-- 
2.46.0


