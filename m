Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088B3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1J4pOsgs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ichit4c8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=; b=1J4pOsgs/06f7V
	1VO8QUk0FVK2mPZUMZC7euR8RTeI/bxiwFynvo4AWrrhyzDDGL63UteueTcVhgduY5dpLqiq8OZSQ
	Aof4H3g4Aihto5PRV8OjM9FVDHgZ3fc8rvszCG4mIsTziAd03Kr280iS+kGslgQgAGCuRVayc7Ht3
	w/3Bl/tOkNtHl8uOvZhMbuKEXjhHU6SJlbDk9jWqXpFSGrHC7KNbSbdTDNPzIucb6bLEpXUsJtOWh
	JfS4R+qoYA5BS9l7QF3Fth/dHzGOvhMGCrjzFQaPARpKL0lwD1KZzfiBPPJlWMVmV36ehPsRSLvHk
	BoCBo5EAx+2L8PkC9qqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3fF-00000002mQK-2QRz;
	Sat, 02 Jan 2027 18:17:13 +0000
Received: from mail-oa1-x32.google.com ([2001:4860:4864:20::32])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3fC-00000002mNY-2O2l
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:17:11 +0000
Received: by mail-oa1-x32.google.com with SMTP id 586e51a60fabf-51bc4737b41so3935178fac.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913829; x=1799518629; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
        b=ichit4c8JJUap3OQxH4doVt/DZxma7HUKOLI16O5tdOFdJiFaP5Na2CSlawHLb/Hs7
         w5ynMpnwtq8pr/kuJ3FZr2SMRNwA+rP8EyxMMGlvPstNI4GKv1Ge2zeHSeggTiflzpAk
         eRknefMAeSjTSDKwYvxfB7HiFB8xfRZzeDjb9cmxlDb16HPYIbjN+9rSerxrGnvyW/Ik
         L7dy4ASgOB+kDvqBqDqLzZNBZVe5/9pV4rOgqbs3jKaz2yrI29PG7BoqL4I+1O4H8WeZ
         wrrsmqkwXFaxQcaQjZLZCDaCVpvsy+uKpYqA9Mb8cf2KNV4bIzhUeyx+/1wO5CDigMu2
         dXBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913829; x=1799518629;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
        b=c9jANnPANTvVIVHQpQQAi4RliDO+MB7xq7H74F7+dA2lnwDA6LjIcKhRd2QB3gczXb
         asRT6yEaRQcaCSSI5wQpyOu6smEuTRGT9NR7qzsuWUxfMvlp90KpNQtktU/Wf47XDRo5
         q8b2A1Z1q6DPE9GVKGiuVHJcDKlBoltc4TlBD0TKSUzwwBygvR9GQ6koA5P6XIYK0sND
         mzmD/5hbwNfiE0jN5fTwRkObI7AguZDe/U1tRtW0fxkP87h1dRhaaqJ4glas79F/IYUJ
         3AGAeYj0B4y/XHaEGePAndj2C1RZ75ihB6rn/jtx+cY/7hQ551Isne8byVJbHnC21Fsl
         MUBg==
X-Forwarded-Encrypted: i=1; AL+hErHj8zOv2mCZqanRYK+rP82D+QVoHFXl5Y8WNSWw2GKecMjCMmA6KeYcEVgCOllbT9EUV6I+T+FbHlW6l3ASVMqt@lists.infradead.org
X-Gm-Message-State: AB4q+uGQ4fq18YER4DhHXdNUIHaY0MbGMAJ9B5e+DJCagwDF9XIUppXf
	Qflwq+xuORzit3zZnH4QdwHo+ZV5dUrvwQcGrP/pJhaOwwDokfNU4mhy
X-Gm-Gg: AZFdTZdkqxdwBDj/hcCqQJ9HbhUYYGxZWshkfbhr6morHWDiiSUoXI1MpEFCnwdLnea
	uB9yHjqPtuZdS74tBOivdDNnVtTLHbw1EbcKoyM5z6VYf60ycVA6vkR/lser7EkdLU3HqxQ5W5h
	LsA7kxEms0DyFiKir79OEsL3RD2Q/xkk5vpCYwWJSRiZqD1LcRwYl31e42ipn3XymoXMAI4Y3xw
	HQmkvP3Cs6ITvJLfV2Q/p+TOkzI4RichfjQROTNZk3+fNUvYB20gs01Zwmv+lQgClhNGQVUERVa
	eJQc88yvPsHHMggGAwO/eNGAMnu3BHkCjnOl+xNcZfaFV9nlCWrOyzim/IzrHLGOxMcRs7L9ovJ
	H3fe2EPq0Xh5SqaRkSMBHmCNsW1OA4ySJrhAU7xTB9dmKVcY2GPWNHa8X3lp4BiAdkMyQcbv6wq
	osDbHSGKfq12Iars6kd8XmbWD/bonZrwcg4YMkukIWLm/Rp5Jt3J7rR8NUkn/nDB+gWnqqNAmAz
	tpb2vxYhfLBgqCD2I1inGGYMEdjet2DJI35lpiceueA+rv73jxbOBsOobEqOzePPFnCFJMsurvp
	9dsyz3TvcClSNjJn9XFJJsa8FUn5+A+BDL8yCsS4hJYTp/cDa7xSUeiAVg6jBkySxn111SzMwUF
	uas+S3sXb2uJ9UrnopF2NGgZ71zoc5zcJxIWN7OONpxmqlUDRMobMo0y5aLhtjgaL8sd1TqIsmg
	wR3zjOdgFRoij4PeQMH2ing262Th3gT9PcSTFLFs+M76DN+AR7ZV86jFDKFanYfnnRxtLBF1vOB
	OIIsY1kYBTAaj8gX4MRh/qs
X-Received: by 2002:a05:6870:9d87:b0:50b:63d4:2424 with SMTP id 586e51a60fabf-51a72c808eemr28796086fac.3.1798913829460;
        Sat, 02 Jan 2027 10:17:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:50 -0700
Subject: [PATCH v8 6/8] dmaengine: sun4i: retain cyclic descriptors until
 callbacks drain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-6-cb3b152491ad@gmail.com>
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
X-CRM114-CacheID: sfid-20270102_101710_616887_C1B0C878 
X-CRM114-Status: GOOD (  17.46  )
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

Detach the active cyclic descriptor from the issued list and retain it
with vchan_terminate_vdesc() until callbacks drain. Then use
vchan_terminate_engine_owned_descriptors() to cancel any pending cyclic
callback and collect other engine-owned descriptors for immediate
reclamation, so repeated non-cyclic aborts do not accumulate them.
Leave prepared descriptors with the client. A non-cyclic callback
already running owns its descriptor on the tasklet's private list.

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
 drivers/dma/sun4i-dma.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index d811feb5dd39..5c79645f4fc4 100644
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
@@ -998,9 +1008,13 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan->pchan = NULL;
 	vchan->contract = NULL;
 
-	vchan_get_all_descriptors(&vchan->vc, &head);
+	/* A tasklet may already be using the active cyclic descriptor. */
+	if (retained) {
+		list_del(&retained->node);
+		vchan_terminate_vdesc(retained);
+	}
+	vchan_terminate_engine_owned_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
-
 	vchan_dma_desc_free_list(&vchan->vc, &head);
 
 	return 0;
@@ -1287,6 +1301,7 @@ static int sun4i_dma_probe(struct platform_device *pdev)
 	priv->slave.device_prep_dma_cyclic	= sun4i_dma_prep_dma_cyclic;
 	priv->slave.device_config		= sun4i_dma_config;
 	priv->slave.device_terminate_all	= sun4i_dma_terminate_all;
+	priv->slave.device_synchronize	= sun4i_dma_synchronize;
 	priv->slave.copy_align			= 2;
 	priv->slave.src_addr_widths		= BIT(DMA_SLAVE_BUSWIDTH_1_BYTE) |
 						  BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) |

-- 
2.53.0


