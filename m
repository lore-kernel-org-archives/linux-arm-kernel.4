Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93F3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pomX6Rui;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsv7utWm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FUEQ2yufDlEU5AM7bNLj51xnzo+Yxg1UtIgaLx2u8ls=; b=pomX6Rui4U4JdJ
	t7rxSBnNKSYUs6ygWUUmBekRiI9varBbixt995O/LO3ZLtPy+cPT/L1otvLZJeiAB7lzCBM1q8dOv
	d3BPHThDz64Gro4POH3zqm/SC+cX3VmH6OuLIZ5Orur+gXcuoP7vO+bmwAyjZC2sEbh1wxxUNwK6Q
	PqJF6xTOAgzNA0L1KeKcjxyXWVbW+zSMWx0P08yo3FUhEPc4ey3YCWyYX8goIJaN9xNMiZ3JLgqdQ
	nBO2lsdncwP6tXFq/QOFOXYTrSHv/24UNX4X7CeJAquqTXdJh+dOPO4BLpuVvdGpS9KAPLOch92ze
	V9jTgXVvnG3hiHhs/PEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcV8-0000000BtPa-0JwG;
	Wed, 16 Dec 2026 00:04:10 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUk-0000000Bt7r-33h9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:48 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-845788309b4so619793a34.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379426; x=1797984226; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUEQ2yufDlEU5AM7bNLj51xnzo+Yxg1UtIgaLx2u8ls=;
        b=bsv7utWmBhUYxj673dZHrbchqbaX6ztHKELp2420MzsKaxVZAtVpS2mxGtpg0P9kzx
         LcLTzrNudHANxRICaYSjVl0U6wvEoEwj9Os8KKoWZipLH8pMUhZbd4q/2jXZrm+i9rpR
         0uzgBKF7P4jZiqN5dt+WvUXCawXoyMVMPNaJ0UwZmWL2vlcAJfq4MaIyB0GfxZc1vj4L
         //a1fJZ60I4AOkTYJMMCkLLe+4hhEkT1hQKfWJWmJCVCVinKOK5+ha5ztDTo30VVEVuG
         wghe30HP1QO9yQ0GS2LItKCznKG/c1X5oSCxnbIb7iGFfMw8LaakEhJOeRNXb77t75ZJ
         pfgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379426; x=1797984226;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FUEQ2yufDlEU5AM7bNLj51xnzo+Yxg1UtIgaLx2u8ls=;
        b=wKdJ2G4KRUi2avhZk/Xw/Ftb9/gCpoWcFUwhQaggkoo5tic8/TNhfnh2Gp2jMn0fP2
         Zoykd96OYvVSWfVjl2K6uHJuL1WJquSDaTASkXpKu4p+qvgdZMAtLUeIWvEwpdITiCHT
         SeaDX2oWEAnKWrLM0rE57woXx575ic3LPOfUjze+UfBbUL04ZimsRizRh4jPYfYX7FJi
         yVu94rer/L20HP8G1cKr+B06CZ3HC0RtmKfbVVqDkwLSr24+wBuU6jj7ZnRInOqU4ivs
         ZUvFu2uUKP4ZPO4A7yzNHFsJ2QYTV0ZQZ3BGMO2ivtzqL906ZdEKUm6WjRwl9JOABH/W
         cR3Q==
X-Forwarded-Encrypted: i=1; AL+hErGbNDq12tc0aKSuf8EAldqiH7omexHYhd1dqVcMUUjSDmj4ZIo3QPUOb7Nn85XgBpf/5wtqoEnwkr2ZwTH8Sz5M@lists.infradead.org
X-Gm-Message-State: AB4q+uHooP6eh1quNKdUdYE7+Wke9VOHLX1jf6fccbLJOfm7qeDkP+aa
	b5mR2tZNwpM/NKyYhSJgOguzigBzZDulbVsCA+BH4O58j+RdsE2XVGtE
X-Gm-Gg: AZFdTZfoAjXAQRP9ZIZQdCcqeAse7s6TkDKCLhXU5dkSx34S2dm4/S3XUEaz/dHI404
	nFaOb6Fl4jZnFNjg8jhT79D7VIJiciFoR7x5EiNyKXwQsI/2toyQdrLGFMIHzLGZMgHCtheweo5
	rBnG6V+DlPK/nNBuusmdg/PnCL7CBffYIIFzfRyRQo6nEeV+G0RSl8uwyTVa+unD815PJOIn7uw
	J0thhYGFG5y7nBNfvgL+Bx+L3h+KK/aAR5oUa6H0xKHUheMW6NrgB08DSEbbXkR8R6v3pUkhZVB
	i92Flv0zflDNgzi/cnRqK1dKOZaI81pICb+gN9778AE2pIa5+IoOahJ0+5hXL8fWRdWvmzjaTFp
	M8niIc1pqQvZSOiBRcYSZl+s+chGXBez6q14HJkRO6IweAqc7sD6gZNRPkjDmNZF96K911fHvdU
	86i92+ZQPpAdRCSPz/7k87IKoGQUnSR8nEfA0ddhIt2fffmr5iUqU365Kfrst7SC00nxVQzaaOQ
	zUPVgr5+wLdKanOj7PFeoAN/W92kFvHU2mIrtEjoQgeLUGCwdg4+q5irdqJ3r/W8L8iIae9AjRa
	1ZHeBYDssWoZHob1jnqUCQKEd+Sg++UMC8dnN2UQLxKKEVd0KktT0kXfcFY9b2k6WLSx9ewfyNj
	RtbFOX2J5dK2QERM7fMI3C/ZQagA6Jp7/zz1bE8NnkD1FWvP3YANY/vSe9kmLVIu7XEItzBF+ks
	Qq7osUKHFtIdlHnPfldqDEc6RBm0+rUvSPdrMMR82uU9TpEiL0ChsYUmgFXS8+rIMr2BkwdKD52
	+Y=
X-Received: by 2002:a05:6820:83d1:20b0:71a:ecfc:4434 with SMTP id 006d021491bc7-71f6cc9d1b8mr614936eaf.61.1797379425691;
        Tue, 15 Dec 2026 16:03:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:11 -0700
Subject: [PATCH v5 12/16] dmaengine: sun6i: synchronize callbacks before
 releasing channel resources
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-12-71b695390a7b@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_160346_834051_3D541360 
X-CRM114-Status: GOOD (  15.72  )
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
index 892db173a061..3d261c544284 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -1015,12 +1015,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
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
@@ -1117,14 +1125,10 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 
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
 
@@ -1498,6 +1502,7 @@ static int sun6i_dma_probe(struct platform_device *pdev)
 	sdc->slave.device_pause			= sun6i_dma_pause;
 	sdc->slave.device_resume		= sun6i_dma_resume;
 	sdc->slave.device_terminate_all		= sun6i_dma_terminate_all;
+	sdc->slave.device_synchronize		= vchan_dma_synchronize;
 	sdc->slave.src_addr_widths		= sdc->cfg->src_addr_widths;
 	sdc->slave.dst_addr_widths		= sdc->cfg->dst_addr_widths;
 	sdc->slave.directions			= BIT(DMA_DEV_TO_MEM) |

-- 
2.53.0


