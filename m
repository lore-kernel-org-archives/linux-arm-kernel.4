Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0471D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ImxzW8bV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsEoZTVp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=; b=ImxzW8bVwQcUO4
	H3lCb7iLC63IXcjUn/LwmHmWtDfHok1ZJS4t4GVK9Lk/ioGw8xy6T/TwgBHyPpcAt79jaVR8eThpO
	0sOvAjSpBNsnodhbvqzza9oG/7kQPU/qIx73o1p5E1oSvkgGkEW6MaRMpa4Yrs4qze/t3YJJicVgq
	7DTn+/U/PwVZRM1rdzfm7EtjEYQbmndpa00hEIqcDk7rea5ErMF7swNKyFNsw91IBGbx+iDbCFuqu
	IHR6NmEUB1m8EXiYojVoi/WkJbIoRPHpLSHTicsjJ8GWfKZz02/rZ5JWpU9C5/b8dxsqeWuz1l9be
	df9dzcTJW8/K1hiUOP7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbRB-0000000Blx2-2OdT;
	Tue, 15 Dec 2026 22:56:01 +0000
Received: from mail-oi1-x236.google.com ([2607:f8b0:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbR8-0000000Blty-0A7i
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:55:59 +0000
Received: by mail-oi1-x236.google.com with SMTP id 5614622812f47-53dda625f63so827266b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375357; x=1797980157; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=RsEoZTVpl10+xE2zBeXaQNZ7xtMKk29FCeG+MbDnL5lF5CUuLqaSs18w0cqqxRSy4v
         LbIXUDK+yXL9JXxldel3ulP6+wGNivcwk6X/CS6W0G25qsONtGTBJZBGqeIR6O8OWvgi
         T51WSc6AFO01YddKAORZUVbt3qmfccGByB2kRdEh9I0HD1UafFK0JyfHcCgHj06osQQs
         Agq34j+jBXB3I6hJKp1GqZsu5t3x/yblNXtYaPSllS7PuO76l/oHrWFCPOQAfSRKGJsq
         xM1CnLfIcFCgdXyvcRvqRorZ9P8tQpOfBht5iMTGB6ZfgkluDM6Vt/uK0uAuLjZyJDDr
         FARw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375357; x=1797980157;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=SJA5w8MQJIxAOtgsbXOcZBU9xxnAOac6/QjeEtWWxkF3MNc6wY22RpiGFMnPCuVLhN
         eTKSPXsengp9tPYyPcz4olWaxDXKw4kTy0kZu/qNUoa09UuwExsShS1uEJmxxBikndT8
         pjPZ8GKeDU9EVGwqBOtPT6ofpbfeoY3INCzb9VVVUupoyd3HdoYJ9KmCR/clLIbLFIrH
         32F64pYkBZSEUvfNSjifd0xy47HOcMQQpwiolWD8Wyp235a/r58UZ+wbLWcfHnkQYK6t
         +D9f0ngRu1UVRrFus+BWIh91l6XzzyFhseD+Z5caRFptsV89rGPgb3K3IEi8kPaM7e1V
         SqJQ==
X-Forwarded-Encrypted: i=1; AL+hErH7J8JMDGRw8KlcEkUli0J9b7t8Kc2kI3aYzbIILkJUycPj1jqq8lP5QjzhETUNuA8pgNC4vn99siLAgWcOz+uZ@lists.infradead.org
X-Gm-Message-State: AB4q+uGFoFJZgoBdYDapxUj9mKjnHhI0YzBw8l8QD+J8cBBhs2u+LQI4
	NMryvb/hLpTjVDLWr+Vz6fBVJSMebdu7iK9brv+W1c5jOJIKcSIKyswq
X-Gm-Gg: AZFdTZcgZymsY1OZC3uB8uzHu/k5zQBoIi1Oeiinp0b9+OtSewmPh61BDAyZWfPV7Xq
	U1vIODZGjJVXS/3jU5T5j1/FSE8OAQ3eNlvE201ovIEhoT/y1hs7O5HpA99NZhs5vpCGyfnknzz
	LX5p0VvXUuvL+kQc2QxcnXnJ+ytJPlpWA4deuaNIGDNaxB48MPrXqyi3IJlzFlQ0pwRPdMRqsdW
	URLxVfTNA96lnBxf+3R6kdMlQLDZvOrC2fFwxoouLQuvajmnlPnS4FqZunp9W+s0zxwVEc+MJdb
	e/ccV8G1LdUv8b4nNyvJUa9tFGZqYtzScYfvaePaK1djfNlv5E/2sq9C9KY6zWrJM2Baf95aMAU
	nKfRHNuS3TqIqlEeQCR/++Jej+FotgH4p81T2Eb4dSDEGwcMEjETJW9xAMzB0b5wEHQcTfi7eRE
	Zv+n6mLoyh7EewYHRB3oSWcwnjHxpAIO0Cu+/C3SdM/RmyJR7gK50DT1cwW+Ry9utdgQXx94djm
	kOut3BK6abYgARhtbQQSrYsewk0wQn0NA+rh+ksTZIpRjTxf+IPaD7PCO5fGeZ0kr1q0ix3MEnx
	RyGKQmp3msWVG0Rw6zlrGjAfnaokzCigSs6iycpEGIpzEl9qqHC3cIUCaV6RLNtNsj9QdOFJSdD
	kW7tuUiAltin9Ut6XmrRXULuklc1mGYH+D8+cnS3v07k8v6fEE8d97VJ/qqTaGowmltnnm/7oE0
	TMuMZ5YAwMdyy0tt4UIjiuacvyhF089+u5burfKN/8l6VnkCHy0tYDoXIg79b6D9cN/fe2gWV8k
	A0b
X-Received: by 2002:a05:6808:319b:b0:53a:ff9f:4d84 with SMTP id 5614622812f47-5824232d982mr277591b6e.2.1797375357286;
        Tue, 15 Dec 2026 14:55:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:45 -0700
Subject: [PATCH v4 6/8] dmaengine: sun4i: retain cyclic descriptors until
 callbacks drain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-6-e71a5e5a8994@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_145558_122316_1ACA616B 
X-CRM114-Status: GOOD (  16.25  )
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

Terminating a cyclic transfer can free its descriptor while the
virt-dma tasklet still needs it. The tasklet may have a callback
pending in vc->cyclic or have already picked it up and dropped the
channel lock. Clients also have no device_synchronize callback to
wait for callbacks before releasing their own resources.

Use vchan_terminate_engine_owned_descriptors() to cancel the pending
cyclic callback and retain the active cyclic descriptor until callbacks
drain. Reclaim other engine-owned descriptors immediately, so repeated
non-cyclic aborts do not accumulate them. Leave prepared descriptors
with the client. A non-cyclic callback already running owns its
descriptor on the tasklet's private list.

The IRQ handler checks ownership under the same lock that termination
uses to detach the transfer. Once detached, the transfer cannot queue
another callback. Drain the tasklet in device_synchronize so that
termination itself remains usable in atomic context and from a callback.

On final release, dma_chan_put() calls dmaengine_synchronize() while
holding dma_list_mutex. Waiting for the tasklet can delay requests
and releases on unrelated controllers, but the core must not free
channel resources while a callback can still use them.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index d811feb5dd39..8363ecd04ba8 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -295,6 +295,13 @@ static int convert_buswidth(enum dma_slave_buswidth addr_width)
 	return (addr_width >> 1);
 }
 
+static void sun4i_dma_synchronize(struct dma_chan *chan)
+{
+	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+
+	vchan_synchronize(&vchan->vc);
+}
+
 static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
@@ -973,12 +980,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
-	LIST_HEAD(head);
 	unsigned long flags;
+	LIST_HEAD(head);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 	pchan = vchan->pchan;
+	if (pchan && vchan->contract->is_cyclic)
+		retained = &vchan->contract->vd;
 
 	/*
 	 * Clearing the configuration register will halt the pchan. Interrupts
@@ -998,9 +1008,9 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan->pchan = NULL;
 	vchan->contract = NULL;
 
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* A tasklet may already be using the active cyclic descriptor. */
+	vchan_terminate_engine_owned_descriptors(&vchan->vc, retained, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
 	return 0;
@@ -1287,6 +1297,7 @@ static int sun4i_dma_probe(struct platform_device *pdev)
 	priv->slave.device_prep_dma_cyclic	= sun4i_dma_prep_dma_cyclic;
 	priv->slave.device_config		= sun4i_dma_config;
 	priv->slave.device_terminate_all	= sun4i_dma_terminate_all;
+	priv->slave.device_synchronize	= sun4i_dma_synchronize;
 	priv->slave.copy_align			= 2;
 	priv->slave.src_addr_widths		= BIT(DMA_SLAVE_BUSWIDTH_1_BYTE) |
 						  BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) |

-- 
2.53.0


