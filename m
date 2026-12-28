Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA82D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 21:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t3/C/3E6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1pcTcoD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=; b=t3/C/3E6Gh+IaU
	vVBFCr2cAOBe2YHXyqETPAOA/AqSuCMxuAPdx3zumtM4s+nOFJQiMQvsUFl0FAUG5j15/GPRtxDPr
	LmYCrk7tquAaXBTbZNeixilU9JGarzVSZgoHTziazhjSIpKYpsRyqWEvOCTuajwdd8h/d/xCylVZt
	FOthpx2KFT04+/Mc9zxXbDpuKqyaJuQ4Es3ie47aOF654jVWodbn/PFyLrzgVmaKMeqTHRHkBHjsT
	fxm6L8HcJKSD/oEpl4ZXJm9kiT3C1yrpuvPfoYOP7ZId+wYy4wcfojX1hTsSUEbCEUZIGiLerIUiK
	6cfW8sKixbXGZ4Ow60Og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqm-00000002s9u-1ijJ;
	Mon, 28 Dec 2026 21:01:48 +0000
Received: from mail-oo1-xc29.google.com ([2607:f8b0:4864:20::c29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqW-00000002s5M-09JI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 21:01:33 +0000
Received: by mail-oo1-xc29.google.com with SMTP id 006d021491bc7-71dfc4d5104so3273903eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 13:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491691; x=1799096491; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=A1pcTcoDw/cF/s0+iuT6Yvj1X6NgePHwzZUuqxy9WeW+thXyNge91NXYoQOEEkgLSx
         va2/1zkbXbM3QND5spsYQdYoACXWnGyKCe5mOAorbPOjchbBmo0irdir4KI1KA4DUk/e
         wRMlhFkElcy2tnjV8dctmu1i5tMe+Vp0avQ4mXZGTp3cA3T4J64mA3kM4J59lK2+Uc9t
         aBtAGo+O78i9MQyapW1UMnZhq1USaAuBR5QjAxerk8bK40sQXnJMJJ85herAmg4NG4OC
         +oA9S7jphSbBfT8Q/EkHOmZuCC9o9F90z4/Ha1VL9tfJnlCMzL5mLeplc3zZy2Izrkbg
         yeeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491691; x=1799096491;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=bg+8QRQDkNzx3ssXwLfy3vwovelm8zboI9kpPY19DAR+kCF55U+cFIaZdHDEYz6GDS
         LofxRt2h29znlWmVOjK58jtm4Sz/zHmq4QVuiclXIM4e0Egnt35nCuYucZSJ3wbOwWvB
         vi+EsJ6/9s87BjA8TYfwRbfS8AG3TSbHLfhOO8uokXOdQmKpnbySmVSz1LNlM54HU3g2
         S5H/yEdkDEjJCQPFWnsno15kwSYX359rZSa7DePYKjUaIWKxTHM2WNKiHR6tUsGuFcCf
         WHWD5M4vmVrbli3FhI4k3Qv1gKkgIId59MsW42gcO9tabOPP7Kzn3PVdEP7KKQp7jp/H
         C/tw==
X-Forwarded-Encrypted: i=1; AL+hErEqeiUcgP148PmjKumghSNssjkNaFqWyT4z8O/TmeGRQtZOZnyLqtWCHvRWrEd8F9xp7MZ8LR25OnJl30BpkVKv@lists.infradead.org
X-Gm-Message-State: AB4q+uFdRsi+MpsBnF1+VJghbBacFD/t9kj8RjaX7z15+dvWEL0gJBR1
	SCv0XCALuaJhifgn/TMss6PZZaFiVp1uVdVj6Wz3YDe45e6yZS7T/+/2
X-Gm-Gg: AZFdTZdxRGGTgKNrk01Aohh1xCSgjI84O2WItJY7xZ82gqUHQKM+MaezXfw20dT+A3D
	wRkKx552UG2l0gE6W9QoOAxufvgcLCiayhewgoJEYNFS7xgUuswqS844Hk/G+S4uNyU+IL5BiLI
	dMLyNM3kF3jQB7T5GtmBlgahCMYB+MB2E0hKgv21+NqyJnQzLjn7+I70ziXZ01p51jCAUpy5dTS
	RkzQ7xsAVbwC5hzXVwbyFWaPoMYnS6fZupH0psrzuhxX24d6s0wPIZqeSd1RVlCTgWKbd9ffVH7
	TEhytfuXwtJWov3GFh2P0lj1Hvmfo1oKLCL1x+ubtqYVcrV0nyP54XwYRaV639OqLVVpG9J0xQa
	gxGUU2N3L5aFp4LYIWJMQWMYEGgnGRjLuhrvKwFcXrasSGoF8TNjMVFnK90Cd35gUayiPz1CsAV
	XqBp0D31EJFwWt4mMiOKzZSu8R6zqlDge+zsrm7UMsdqJCPcyVp2TmKrtWLuLFfssYSi3wF9LYR
	WZRsdKh+oF1XFNavGDbwBUjJ1PwNKPdR4Ec2Cq3T7jTdDe/AXEUCPmW8v8ozgEuslcIibHxc9NR
	Zij7mNqbms5gqr1mBkimFjcLAbPkUZFeHul4e0ix9fqE4v6Jt+kz1rQr/bzrm+rDfLTHeTEh69U
	C07PwqdtktM9eUcObDNiFvu92lt+a72f8mlDYzycQKwW+/qaKhiC7C3PegVzu6dYLUQrNJG2UoV
	nIP1/iZyvgavM1kU/kXuB2rg80fAZBCElC7HbCUdVveqFfEiCuHcXmTitv+yNbPYk2oCPPFxxq/
	O+7
X-Received: by 2002:a05:6820:1513:b0:73c:4ac4:7ef4 with SMTP id 006d021491bc7-73c4ac4807amr16735189eaf.14.1798491691226;
        Mon, 28 Dec 2026 13:01:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:01 -0700
Subject: [PATCH v6 5/8] dmaengine: sun4i: serialize IRQ handling with
 channel termination
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-5-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_130132_108913_7250FB2D 
X-CRM114-Status: GOOD (  19.09  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An interrupt racing with termination can access a detached transfer.
The half-transfer path reads the contract without locking, and the
end-transfer path looks it up before taking the virtual channel lock.
Termination also samples the physical channel before taking that lock
and drops it between collecting descriptors and stopping the channel.

Hold the virtual channel lock while stopping the physical channel and
detaching the transfer. Take the same lock for both interrupt sources
and check that the virtual channel still owns the physical channel
and has work in progress before accessing the contract.

For cyclic audio transfers that pair two periods, the IRQ handler now
takes the lock twice per pair instead of once. A half-transfer callback
can therefore be delayed by a concurrent PCM position query. Caching
the cyclic residue avoids the list walk, but the query still reads the
hardware byte count under the lock. Taking the lock prevents
termination from detaching the transfer between the ownership check
and callback publication.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 390d9943434c..d811feb5dd39 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -973,13 +973,12 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	LIST_HEAD(head);
 	unsigned long flags;
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
-	vchan_get_all_descriptors(&vchan->vc, &head);
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	pchan = vchan->pchan;
 
 	/*
 	 * Clearing the configuration register will halt the pchan. Interrupts
@@ -994,10 +993,12 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 		release_pchan(priv, pchan);
 	}
 
-	spin_lock_irqsave(&vchan->vc.lock, flags);
 	/* Clear these so the vchan is usable again */
 	vchan->processing = NULL;
 	vchan->pchan = NULL;
+	vchan->contract = NULL;
+
+	vchan_get_all_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	vchan_dma_desc_free_list(&vchan->vc, &head);
@@ -1138,6 +1139,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
+
+		spin_lock(&vchan->vc.lock);
+		if (vchan->pchan != pchan || !vchan->processing) {
+			spin_unlock(&vchan->vc.lock);
+			continue;
+		}
 		contract = vchan->contract;
 
 		/*
@@ -1145,8 +1152,6 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 		 * interrupt (odd bit)
 		 */
 		if (bit & 1) {
-			spin_lock(&vchan->vc.lock);
-
 			/*
 			 * Move the promise into the completed list now that
 			 * we're done with it
@@ -1180,8 +1185,6 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 				disableirqs |= BIT(bit);
 				release_pchan(priv, pchan);
 			}
-
-			spin_unlock(&vchan->vc.lock);
 		} else {
 			/* Half done interrupt */
 			if (contract->is_cyclic)
@@ -1189,6 +1192,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 			else
 				disableirqs |= BIT(bit);
 		}
+		spin_unlock(&vchan->vc.lock);
 	}
 
 	/* Disable the IRQs for events we handled */

-- 
2.53.0


