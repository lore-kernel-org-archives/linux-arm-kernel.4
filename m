Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A5E606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 16:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T3sQCQt9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqAdzIOC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=; b=T3sQCQt9OlMKBo
	gBtXw1+cxw2U4O9usSyCu0l181Gzpc34Pb60WKrBd1DILQLRF1W2tBG/UOb5Lao+TnFxgIYi4q2fd
	5LRCV4o7CWQ4uEq0Hdp4bxm5WdofzQXgWVm09NhQnfTY3NIBtEh3gH5xuEJbvUCUbqF5TdTkoRk0M
	S1P+U3PiIl/ded6BnBts/mkU8owSg1mBqX3gEdWr3fLkeN1ow/Oht3rV4uhg8lEUmzMEd8xPXOmRM
	h1p9+wfWW2xvuEh2v+fq+L4/niXDQE83DKLGan0us24/W9Fsx2znJ860U+Lm9H0qJDA9LPYw9q/l0
	w4lRvZdXFjs1QbeIyGcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIlo-00000000I0r-0Jeb;
	Thu, 31 Dec 2026 16:12:52 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIlh-00000000Hwz-0oNJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 16:12:46 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-8665dbe1d36so5347020a34.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 08:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733564; x=1799338364; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
        b=nqAdzIOCydJn/ocoB1/vfdjpIRswpWbDC2HofS7kX/Lo7FVq3fTldJSOwJROKpDhjm
         rV3RxvY5FBqNkhDpgGpJjLUYgv8XYAX5e/fBcFoGcJ0UnYvHC3ZM6X1iJL2075wSEZO+
         FCLNa2LfmEwREuEMxcGas6eZzvNmN/OnQFV32jponyajozzou+zE8iKaPD2T6RpR6OBk
         ke9Vjuysy6uekU39muGmwjT35SyQzOVZ/nr9mcZYclMqabKF5T2TXQhQAoIAxBuZXWkq
         fzN+Z5AjSQtrezpGs9dEIh9oEbpXM69/7eSuEFXIrmwoLTa2rsL96jTaIEiGNxRl5bWz
         tVsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733564; x=1799338364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAStovYBGNzlLHa1VnX68d5m98mtqwjrBTVQ48N44Yg=;
        b=GMKddcHNCDyEhidrsWlltLq3uqi50/grLk+Rwq/EzoRSZJlNrwaOs7sQ65mXB5kLL4
         +wOESX+VfiFyoP05A9NizqoKptEcMK3oSKFEytMMClxMAxDIkOqe9B4OpUuvhNWXVY7H
         1SFg3dU9O5QgLYn6/ZDD5NwSn/lC3HRu56dWJc8YeQA/BTQTwx+lmoRrtbMivKAAVnja
         7eEIWbeYCUIdqqTVQP+fYyEeNMm5AZG3ofqYWFFY3J8PEFODkEDEmT3urFwVx8pqe0H7
         PVjoLQBLggx/LNryxaxwCbYlwQ5WXVM0+agEX682Pr8XgnrjNOmUeTQAYAKR8UoZ/mBx
         qeEA==
X-Forwarded-Encrypted: i=1; AL+hErGAuftbO5DetLy0ZOBMS3lwYjj+kAR6r7DR1Qs8uM4WteuSIis+HcvqfeelhQG47tlIQjjpsl9xIUBziBP3RgKF@lists.infradead.org
X-Gm-Message-State: AB4q+uG7ubNZEFufeFRUGS4efFR461MAjTuCxYDirqrJkqt0jHhGkVi1
	WfSsxTSqfuWDVY3wU+Fprjn2Lmvq7b3NT9Ns87XON/ifSdy/Ih+rIMQt
X-Gm-Gg: AZFdTZchOs6aItl7+av0gy4Z/mtir9jSpk7e1R2iB6gorWwWghuUasezyZFMT/Rh13R
	5hC5uqXBu/ezYxn7XtJEAMezUG7Oe2XYin/ygPPWkTLDxZk8RLet08AyGufwW5RYUvLr6f7gPD/
	DaDwKYc6wygKaOtt7/GJWDkmDGFHMVc14+/MZNIzsf6df8dKHGIfYKT11iM+wma3HymVT4k1P61
	/ZOpGeos2aTHIg3uesO95i2e7RXOQBvTS8rsxa3T/wE1q3dD1RalTFxiTU4eKicDWRvSjXyT5om
	q8j9qx5MhL2KlaCp7oYBR1oS4jG6xKpBjjNLG467hggGn+I1ybOreIk7Rbc6f042Fyh+ZhgqREB
	xl9s/X3PRexRAIbTkoxhtgc2j8AhGucsQ0akYDu5B9Leqk2dWHe+WxrrhfjOWv6D1eZK6tk+ytS
	mfxRAPKLvGgqkbCD5uLMfCsLwxUHEIQlHi6H8fAGXntBrPezcA4a+w9W0dvuzhFZxzYDYR8h72f
	A1EpDu4j6Lw6LLO2V2yhEJKYr7JUzePJZYkJP5XKGbgjcfd7pvgdCtsP0B2qrdASgJY1pHUNLhR
	cU0met1dljQtlEXpzSDllkXfFpdyHZ3ER2ptgsXM9y2fn97tEFstn+tinAo8wHifDh5+jpWJ2i/
	AZRsk0JMZxOZFOOyY9ihvgJvi9goKVacuc46HH6htHsbVnGu44WgiGPgGmJF3zd0LMfAbQ5HVRO
	Sv8URGVhJ+6Amhh4aLpBW/SU8XB47HCtxnpFx0G7t93S/BuXyt2zDF4BNBZj3F9cMKdNa7P6f8P
	nPf
X-Received: by 2002:a05:6830:90d:b0:868:7318:bfad with SMTP id 46e09a7af769-8687318c051mr7415230a34.10.1798733564102;
        Thu, 31 Dec 2026 08:12:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:34 -0700
Subject: [PATCH v7 5/8] dmaengine: sun4i: serialize IRQ handling with
 channel termination
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-5-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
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
X-CRM114-CacheID: sfid-20261231_081245_245185_D415533B 
X-CRM114-Status: GOOD (  18.62  )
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


