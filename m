Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE883606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KmEJSFbl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vutbMkwz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=; b=KmEJSFblUSzn6D
	XPYc6MpyB3E8v/wnRblD/34hpJZBco/nfILCErakVyZyhz6l4oMqU0cjHG6PnMmSaV5kg24A2ukld
	Dqp1pHNG38JPf7OH9ieHzqr++Sbeg2m+xCuP9OAJKTo0VksDzHmjKsO6BNP11htN1kKh5EsiVYnKZ
	5EOidMBA+eC99ZIifFUJC/u15czZPIoCD5F/P26t4GbQFyC3++FcSQ/fTkBFSLhVmGshikQ1nPcTZ
	aN/INvTLSuJ/Z4HpklYl8iXW8I194JF5nfdrwZNUA44oT77n7P3t2oKEgN6JMpjSHIUntU/xvWw2m
	oyya7uZ38ws24gBRzVeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomw-00000004Gmz-2pqx;
	Sat, 19 Dec 2026 07:23:30 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomp-00000004GiK-3DNH
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:23:25 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-86611ce2fabso1645625a34.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 23:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665002; x=1798269802; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=vutbMkwz6KP1fE/mbWFpcvKoLyX8TInSTvYFEX2twkeYiwNC8bdCN0lWlAxJ1c2oFm
         wGz9r98PVPhuewh+eX1Py0n6eceMiPU+hyBt58tZVFNrOcsIsBIjy6gfEP/pgh1DIomv
         0EdR5R7Vts601Rl+Vu09VbPrO/VRPSSxOpA4HfJpOpOIWhLqsqcsEFKeL577d+iLblm4
         M93D2i/Qd1JM+oBtgDqq04fUkA3U++hnf4BkKwrLbXTuSHM7S9EjJTVQWpAHdaNNnv49
         68QaG9NrNxegL4060oX8WcCRwatTl+yR0wDrL7dRsxQVpAzrEbYBaJYz4mTl2P4T0hxX
         x7qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665002; x=1798269802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=evn+dEHEQLNn32QLk8Zs3io5WXiad2QidwrnO2kIbA1xS1x3KWMXw1d/o1i6NArYxe
         eh0UV0QPwOTHAio+Cli+xpeydxmu5RhFcx06mJkbgloCCZCEc3WKdWgddaAg9wLKJkoQ
         /Wb/UyGmsRV+WE2H+fq43BHYkb8xqYVQ+0KG9UJ2yvg1oQj+AX8NMboAwNWIrryp8M8l
         z/Nibveur2yLZKOXij/A4a9iw1AdgcDmu2lx57XUbMoVne+Yd+3LhtVxLT21zQGD2rhx
         h2zmZa/XvBJnmDNEeWxRO3bWm9UJplBYeasY9m7Ks6rLjLZXtAaIaxy8c+RTopzVmED4
         p7cw==
X-Forwarded-Encrypted: i=1; AL+hErEOg4oDjNfxP3wsXFtcHFBMta+EWdRfAqqHhCJzAFFE5MDi6jmA3cKHSqYON5GJRkk2IcgqYZIrOPh4ZW0UjLgJ@lists.infradead.org
X-Gm-Message-State: AB4q+uFOGXh2kSQDoCekFBzFye9mPCRk6kOLt6NR9XnGodHCpVXWT2/y
	CnPEhH4xqq9eLRgxp/be9eCYnk4CDaZk29OF3U/G/eKVX7Ml9gjBoVFDR+B6ost1xVDGOA==
X-Gm-Gg: AZFdTZf6g/hs6VCLwR1ta5GsxREMXGXtoGOvDssoBrHn01IOmTM0CSvsdQixdTjTYDo
	4Tl9exOqX+KOmpdxMVLy0PfG60qS1xRGXIh3unBnPVO3aJof7bKT1Sbl/j/Bd2VH12VM/i8Ku9o
	bq7w9JqwctV7U65PGUsukI7DtQnys5pNdrhcdnGJeo3aXFzusl3H7ClYMe3jLetgTh4nH2Re5J7
	rXNdvWmVB9BOyFCk4ZEH69nyhG4p2NF9vtK3IAwO24Zgo0BZVgd7ZchSn0wn4ea9OF2gYOLhYJ3
	oexT/rC08pKJS1ykXUJRy5NyzmhROsSm2HI6PBXqqimnNJm1MV/NWJl7DeQ1JUOE0RD59u77VEB
	MJMNg6+yC635dz58zLKuotb8aK7N5xmWw+0Ua9JF7NAQ/Jt4KLml+HdJ6gXQanJvV3nwZJZU+NH
	foaBnODR7eDm0fxI8797HhSp7VMo4hsmqeSlkEVWKGWh9bj5kQ2ms6KM/UmSaZhRoLeGDr0s4BU
	u2jclmEbGbLtCAgfA7B7KPgmUkj4Qe6q7DrQdo+DFthB2EqG4qPv3xV/VkJK+36BBi1J3RqvoTq
	a/ih7e9GnLSrrWxISZmKyoAWjs/kMtG1g5Km5NZhVm4nwOZX9h5JnMYA3LwChCaJVl/1Ea/1Dsp
	le7nYAohTXrGJjbQbJDih/PZXTMXS+jYIALXlooAxZa1gyJxodq3tZJYnrw2RkeCk5PG/qEpibb
	s029QSXX8/scYXwzViWMJM5R+I9Gqae8BYoqXUaIFIFWfMidAKjB4kAuGLKBPhje7jtc0tz/sPD
	g8=
X-Received: by 2002:a05:6830:25d2:b0:864:9d4:8397 with SMTP id 46e09a7af769-8664ba1dd56mr854273a34.7.1797665002653;
        Fri, 18 Dec 2026 23:23:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:10 -0700
Subject: [PATCH v5 5/8] dmaengine: sun4i: serialize IRQ handling with
 channel termination
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-5-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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
X-CRM114-CacheID: sfid-20261218_232323_833353_75B28A1F 
X-CRM114-Status: GOOD (  19.33  )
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


