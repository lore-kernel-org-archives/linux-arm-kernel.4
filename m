Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A869A606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 21:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jlfxmjzt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LE0wtXi5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=; b=JlfxmjztF4Sh/M
	lb83bobRmDr+G2nlyv9SG9dra0Og7EYA0YIs8cZLzDjb5xRzcOpIeXnEalw6d/pz+LzB3auntfajU
	gMGn6UQKRGdYwWvWi8Vz1bxTvu1wo2WjaZqyu80Zy/1dE0+5rMtUC+ClZpv+8aVNYBmYVuoqzL/Uv
	OAcYUvoyIWzxskieShMvlzX5l1I5oZZ/C79D7IBZQ4b9eYGC3Oe5R1MfUu1ysuFEX7YfbETRkanYD
	iQqLXg9rQCLn2x/7Oluvudv5OwdNeGMHoOQWMifIV4JB/P98bjo5FvJwuyNBFq893FszH8ByY5wDk
	pVmYVDnEQKBpzpZ2h6Gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqm-00000002sAE-2GXT;
	Mon, 28 Dec 2026 21:01:48 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqW-00000002s5x-3qjH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 21:01:34 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-721201be263so2644354eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 13:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491692; x=1799096492; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=LE0wtXi5tLWWst1EaBL6Lmzbv7J4A9lS4li2h751r6K+JyRhlrIcr0y+tGDyeyImBj
         YjhNiX5VKRk0FkNPpn61tB61ecNDw2uLi87d6NpqG8M2KMDIVIU0zITQgsc12ffisgjX
         NELJZomp647Ts6c/eaiUDVyFxbFIHE973U6suA/m4oyVvyim7PaBa6Oru9Yle1c+hC0T
         e/ETQK4xxZYKAadX44pVj/4ME5+hdHMqSSTkPURx/Eifu2KQGDEIA7XOL1pkjZ1cPlQH
         urabn4V56IHnlR1jVoirom6hyrYZyccvwwW0l+9KMMtjwmkRBblnu6rfywFMOmJ+a7Qz
         Yj2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491692; x=1799096492;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBWTG5v3CDQ+f5qVt7TAZ+3de7lc1B+3uR0c/qiP/w=;
        b=r6Xvjce9pQUjfGvctwvikn45Kvb2y5B8P1Pf1gg4p1VOZgcP9ZQnlK1NWVpSBfEBRW
         PsZ3agQG7jE+CiD4iHQfzXDEwd9sZC5y1X4RDvr1CwbZLiD+oFbkHPPaLjewdejNQgYU
         MxYx6w73EloaYGW1TUV0cwLuhVsfJLioINX3zmc1vp5rw3dOyhMXKGLgmon5TQEVNdnN
         AGx26lrvRz8zzqip2wkNDsq5jEuniYviRyhOUGm8XgAxcWLWmo5eefEROm+8q5BHqmda
         nKids7y3iC/V7Rn+Qw6B6svRjvbJEFhvrJrM2BxnxZejl6knGU8shaMC50PE48izrclN
         Iifw==
X-Forwarded-Encrypted: i=1; AL+hErFQarByFKzoR6TafawFb03zeYuDmELoHaeLTtmBFRhpjv2KC8BX+xNNiODgCVwAPXT85DwxrRth58vBf1a0AzDq@lists.infradead.org
X-Gm-Message-State: AB4q+uFOq2mlcPgLNfwKY7huY/cdpR3s88OVHae8MxQSpISIXkugjrNv
	PuLzY2yeDL04xIc+iWdB+jeztvPEc5opeV1/X9w/uNbNQBJYr07KHVHx
X-Gm-Gg: AZFdTZe0yczjVDiRt149F95kYCpgoG5gFiuwAmelKyhgpnkXZJuAfT+id0xYqcTM6Hx
	THKOlDXjrJDdpAlPEABBEV0C1xggB6Ov5C08whvy5oq+h/+oGHoyXJX8ICL5LvOw9Xy0y8wjkf8
	bHZeOBQUGnH+fE+8Eil7nX8KQ/7d7LhcbR7GqqxJ+opkV1878Nhq/bVcjwn1CBGvLtSprO3dRwk
	iPRncicpTBUIHMzSSCPeZD76T+uY8rrjZByV1ZlIFU/QWpxgryK6ElrwLKZWJejN27mHVsAJuCO
	WQs6eAILg7k39PjopNIzUC64NOOD0T5neUEJXJZ9Ih4yc/tYMdx2qCB3+pC2R9au0d1Xhp7qi25
	0uxQ8Z086aJe2CbrkewQJgh09mAoXv9yiDMwgmNd0B2Du2nCjcVJnF7j1dd9/yKYGrNMbA8c052
	f1goHXOID/dF6xR1H8Wli7yhOSAoh3Px7i0WITMVWAz1Xkw3qURdbc6P4+/3t2Nx3TmaLqXVAYl
	EyBiG5XQUAZqk0S5bfT9Ui0S9aWC3n4Z/0S2E+95Z/BeWwCH2Ev4nEOmfoU7AkqVvpJRT4Dhlrq
	9Al0qlekiu4Y2eoFrwHVk8Ar3JWaMw4gK3asgic1oF12I5oBfSkS8WCZOV4uFlWHubNqitEYftv
	MoNR+N07VEpoBI9YVRnurkSttRcL7QBuxDnwhzE3JHgwaohtqVI0M+NG1/Tq05s/FnkRbJxfEda
	IDGnVatu02Ksrc+Hgu4ssdZgC8zOpozqdcAbJ6E+WaWSiMRiTaCaTd4ox1NGXpE6vRYAe7UiK1y
	dkl
X-Received: by 2002:a05:6820:c708:b0:730:f716:e8c4 with SMTP id 006d021491bc7-73ac7bac866mr10480316eaf.86.1798491692094;
        Mon, 28 Dec 2026 13:01:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:02 -0700
Subject: [PATCH v6 6/8] dmaengine: sun4i: retain cyclic descriptors until
 callbacks drain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-6-1d58e487b30a@gmail.com>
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
X-CRM114-CacheID: sfid-20261228_130132_987144_FB399B4E 
X-CRM114-Status: GOOD (  15.58  )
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


