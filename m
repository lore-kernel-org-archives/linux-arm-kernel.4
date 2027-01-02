Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AD5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a2XBnfXt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVxUsHsp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=; b=a2XBnfXtcxnlN1
	1c6Q/5TWKW5qd8p6RnExa9DIvmf3YUMPg2VAMABCK21me6n5Wsxh+a+n36l43Ya4JWqZcEPDq0ILO
	uEn3mneMkGoe4uvN8uJbAaUDOwiBxdFlfHsOVrlrBFH2Dg+tJI1IafOLQDRf/XjQsQEjl5s25Wcft
	eo3jwC8fD1hmPHaVYgpEGxIin4DBJAw+ex8xDV3qDBX9V+QSCBljiQMmkElTF98DvtfEHv/YpQbRU
	zJa4jMP6xEpV0yJKJQ2KZLP9z2mkqnIHxmOCkjcJERhGFFzR2r46DwYITJvruWSc+MSJ7f3qDbg0T
	aJS/1mt8OVfPwhW56ppQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3fE-00000002mPR-20Vj;
	Sat, 02 Jan 2027 18:17:12 +0000
Received: from mail-oi1-x22d.google.com ([2607:f8b0:4864:20::22d])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3fB-00000002mMu-1PlK
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:17:10 +0000
Received: by mail-oi1-x22d.google.com with SMTP id 5614622812f47-59ac6eeafd7so673620b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913828; x=1799518628; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
        b=xVxUsHsphnhcFTFPWf8JIyJaJ+STTIWCuhqkD76d5QpBn+jI2eg+RC51Yu439cAMGL
         cG8auC5az9SOlEOzPXxkWvqvH0HLhjVxXwG1GDRmi029cpC0Wub5Nmx1U+s6nZgOdvwO
         bV9DbEUgEh27MSsrJyfnOq4yx0XC7qrXviwRR8n6OHLk8C7KqeRBI8uVRbyhwY+Gyh6Z
         9HlU4OfoXWzU79AO1fKNtHBlou2IfifrYZmXp0+7jWzEiM1kyzFJfxsvAThlCwcubGAM
         fO9Pigf2Sw70ELwgKI3KikUabb+GjX9IdpUqIvDIy7EUNG+KCQkAbiKCS/SHLt0dh3Q+
         V1xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913828; x=1799518628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
        b=hKE73wsSaCth0hsAlRBGIgj8wCzoTeovJtiGve2YDEx2rePokaF3E6+aQJ2ZVy8Fza
         eqNkn09xpGKAQcaqeq3YqiYACVhsImDYud5wewSSpxRIHgZIrMHhSUWPZFi90V05NNta
         uc8+XZuL1C7nxmEXeGIAZdiTXx65pej2+xvZr06EBQIg6nlXA6aYzAaeGEX3ZP0JXpmb
         ZhBH/kmSjNfxpGCH/5ZuM674VDzsZAEhTE75GtbOio4jNGcqvF/w5uyUUGtVUt6OZt4v
         cQC8AcfKbte/QYKf5VaDkYsl24lwVG6eEfwClRaqIcVxplHtfCi4FT5VlCl5b+h84Q8E
         YOIg==
X-Forwarded-Encrypted: i=1; AL+hErGBBZrTfTtdCuqubk/Yuf2N7bo7lgq29L1P04yIOSDzmvR/Bqc4FJEglGyBDsC4TCQsd9WEWvaoA3AvhhvnzKT+@lists.infradead.org
X-Gm-Message-State: AB4q+uFNd6ehpoxTznJ26eSd6OwFw4du06/5f8uKsgGrwFDXNhAy1E5X
	mwbTutKOSnEfZkWgEbsfFfZvwdVgEqn/4T7KFPCxHb1ubsysLxJtLeFH
X-Gm-Gg: AZFdTZdESphF3msSGnWNfN8+iMQ0OPNdb9vgMCiz5GPPUM8GNodiu4wN4rZpWas2FXe
	H+nf4ro54C6p6yqQSULddv99OGQqXNfS928+7hsh+n7iAPnWl8zFB1cGazC7BQe9Uwx6BCLRWGW
	1TRarg52jlDg8yR4P0aK85MBRj1JGaFgfVWkCQ/8i9V1+EIF7+7rgXnZ8W3FSkhCu6+19JQPekb
	g6zlUXT5M1mnbj/QXxuZidd4wux5RIF/Q3DpDdkPVHajjF852I7aA6cxMp3hmTx9mBLTo7aVAWx
	ZxQfa7k3pIZV1lu475X/r2g0Osc3umPanSq6HtP258nXXRqNNao7frCldfhM2g/FKKkNU4rOR6a
	94/Y0QhMLjybTi6sVdR023Zr5rtoB7tBGWJBymuOPGylwTN6kUfrSwmQ0IE1cBUD12AUlsPrs6w
	+woIeejN/HqsbYp0aamg9k9Ojrfz7Wn0GX4FcgUCXbbk+iXAnX7gd76Dm2mo5B82LYY/bCHnpzf
	QNQEKsD11C18/OsKsww+XwCdH9C2c/iAJJxkFGHn3vbQ0EjE0HUeAzSOL7pJhxNYkKi6h3PMI5y
	17iPSugUeSMN13CWH6KTy2WiZp6ee3oe1u5KXjhtyjk4HtX/tIwzdJlsKIvUyEEAluvaSSBpJ8X
	MFtqw71GtbowZtQgAa6Ytq0pvs4EnukCN+yvUJbcn5YytGkSwyoi0Y9gvN0Vi6QBOX1wiGIlTD6
	Eed7fFwsRWcTbCZ3Nz2JQXwnBtjoKgSm8LoEhHrdeOZAhrAOGTYkosD8HKRVzks7H2AL4xMyvax
	m4=
X-Received: by 2002:a05:6808:14d1:b0:573:b059:4d5 with SMTP id 5614622812f47-5899c4c04bbmr32163354b6e.11.1798913828121;
        Sat, 02 Jan 2027 10:17:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:49 -0700
Subject: [PATCH v8 5/8] dmaengine: sun4i: serialize IRQ handling with
 channel termination
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-5-cb3b152491ad@gmail.com>
References: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
In-Reply-To: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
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
X-CRM114-CacheID: sfid-20270102_101709_380875_E8DA7536 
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
hardware byte count under the lock. Since all physical channels share
an IRQ handler, contention also delays later channels in the pending
snapshot, including cyclic transfers that need immediate reprogramming.
Accept this serialization so termination cannot detach the transfer
between the ownership check and callback publication.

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


