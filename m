Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC18606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v2jAzY7g;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MByxO1KG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=; b=v2jAzY7gjfOpFH
	Asrm5g7Y5fjCim8/V2LWv0+HWa4/0jmJWHSZRq/xrdmcCNJM0C5yJPzOOtZY/Q1nxyzWcj6WM01Kc
	whQ4rWWktGUpvcTjRgAzmSRcd4706eSD87mInD8RSnh6KWplAD218w79TfdoJ5fp3ccxTejrFSZZx
	Rpm32XwvlgJg+ztyck3DiZrXeLdyoiTO8gkGzYbsQTMCCZzzaxqR3uUqngr7I52XKi0sEGqXkyXp6
	YLvZxH9VfReGom4lU0O3mVTSQJrBbx4AU+C8R9ZzUbHUgjBmL8v6P/Gbd9IoPNTUi2xex5G6xLAwv
	hc7wd4wX5wC5qZuwFwZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbRB-0000000BlwQ-1JX2;
	Tue, 15 Dec 2026 22:56:01 +0000
Received: from mail-oi1-x22d.google.com ([2607:f8b0:4864:20::22d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbR7-0000000BltU-0iFf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:55:59 +0000
Received: by mail-oi1-x22d.google.com with SMTP id 5614622812f47-53ec9237600so650267b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375356; x=1797980156; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=MByxO1KGRsEcnbfm+gChG3SKXZwn+xyVlJ/PlUeIgWm01VQobXIE6lwIkrutaru+IL
         oFINRNUBkyHF0wZYCCy/W/8ixPTeqw4E55VCsu9aR5X0gwzpMT7JSVnW+sL3lxxDBnqR
         TEM/V+n3+SV5UHuE0H0s7ebi+8nl57AjKCLmuGRUSVey+LjRtQZEtONQLYYylwvt+gvK
         cZwvpF2DkTpiP5I2Nlb9FBRZXsSleJf40LSuVFPWXU3ZHPX+v53M3ioHoLiecbVsgMJq
         d/jYolnpVA8Z/wIbYxmegm9LnZzFYvr69BURXeYS6qFAAnjFK/G6eo+EqsPngB24TTBH
         cyUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375356; x=1797980156;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=gR9p/i0bFuim4ZfALHZiXGv3ZLm3AcbPy6s7aJUju02dNS+9D67lyY1CMhSX6Mrxlj
         7rtnAgpgcK3sXE7CpDMbHjpBtwXBu4/4Ih7Udybq3PvaxIEKS80GEpsljSyA+wvjpnzn
         XJp1qGFxPDTyB+7+HLRN72uzXsC2TYXKPVVjWmstv2vmTLki6w5MofueguQfdR89Q9kU
         UfW+9A3BeOymJHDMl5wLjXvu6xit7Xbe9xUnCUmUrCAxgLW6ftMdR7GJ536NnsE6HuzW
         ojNElLSf//GeyuPT09TpB7gzWeEi3q9pQnZ6RKC2BPOcxyiaVrnT9I5AzNhl12O4dRla
         O/6A==
X-Forwarded-Encrypted: i=1; AL+hErGzzxNDAuVzdcvD9MqXkF+XuN+zZQZGspUCr5WT2CvxwgrL6cugjSQxEslZsQ3/S6jnt6pLpYjIo0nmJvDz7uxg@lists.infradead.org
X-Gm-Message-State: AB4q+uFPwg46TLS65x9NsfQPmvYk+DrOa7KHChvylIN+RBqo2lo0pdz3
	XvBAtmwZKdsqHlAcwl2l/ByQqgt9Dpy9MK2LkYrTK2EGRSP/fdQbJbH3
X-Gm-Gg: AZFdTZdeIP8iUFYyHRbs1gFwFBm5XiwC1kr9661pyUxjHJ1zbRY1pYjSeqJlYB552B2
	blX8sV1g6vnaouHPGFylsEhyvOqFq+PVHfrY0b7IroL69ejrNl/oYFnogfJ9jV25i96D6LgalyL
	3olmYFiOABwsSMh9UmQyZYv8UPSWymHmbzSwZVtXuiMV1ODgR2VoIEEoeY2V7ZqAxNWJqiI/ZxT
	DXZE+sPG3I03zbP0yBBvSWC6ToMzgPQ+74kleZv2dv1oVv1tX7WvgAhNgNViLyQRRRzLTo7HZmg
	fVo+x96webFdl3htSbJ0h0nSviKtT//nuSXAtya1nF90ZDXX3ITzDLv2oWmhSEzH4sX8wNhPUo+
	1SU4iu9YB9xTcNvSkTzWoNLlt/roezTIlTAGPDmVVsh4LA6ztNtZ+ZpiYL6KK65K+d6pzrPv4UR
	kUFSgmUZ/d2/9AnqAS6PVn1MG8T07S/MMQBZIkCwFKg7qwA7PoGpwCwNjbOquzwKSG9e4TCfNPI
	PfiAzAST19IU1zl/R3Y6p0gUDOPy9a9+h7AOe5+A293DqdS5FABnVEq35IzXOrxbtxxfSXQTPHi
	ti9QUWStiVdnng+ZzFInxA2AlNJgJhKP6mCzRGR1CgBJpnEIBvgi5SdRE7GYFhYkNpL/2AVHOXT
	inlkX8KOcWGGu+RfBdcAoK3UX0SQcg+1fGRuVzvwU1686AnRVKT9dTwA952z40HXrK73rh6TbyB
	a85M6xZIFP8y9UAJzWxmNXX8914rGE0jiI33y7kTvNuyO7JRs0uQlA+dLaUqWogWZhH12WOb6zl
	G3S9XonuZ+uM/9iaHc3h6h+Gg==
X-Received: by 2002:a05:6808:3198:b0:573:8745:a983 with SMTP id 5614622812f47-581f1e3c289mr1267852b6e.27.1797375356042;
        Tue, 15 Dec 2026 14:55:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:44 -0700
Subject: [PATCH v4 5/8] dmaengine: sun4i: serialize IRQ handling with
 channel termination
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-5-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_145557_780067_536CAB05 
X-CRM114-Status: GOOD (  19.76  )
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


