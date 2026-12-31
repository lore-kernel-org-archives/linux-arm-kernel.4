Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCCC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 16:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4rh9OMzV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pThgUMn2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=; b=4rh9OMzVKr0j3h
	Nv/FygEpfxXAwfsuGATmp0HbEN9CAtq9T1hN4BeZXifaP/UchH2fGJZ5e7AXNkb8jgnu8flWGwTMc
	rqQaFnXMFhluiJb6cpz3ytDz5rq/02wg1CE62azvPU4UlWfJC9LARMJHdisSg+fmgpe1lQZrBI+HC
	dDvQpPBo0qrwz7S1wKkXyDL07UuR+bPwSWbB4cDVIpksLk2dLVO3EROKBroRBCZAomPy5i/PRpdPk
	H9PW/pZVXruPaWL8sCOTyagkyR6EMXB1Tb8vGssmPUpxoIlpWfTpcZxWKL7GsmmIFyfUdwlPxdP6i
	quUPAPB6mod/cw/aHgxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIlo-00000000I1L-1JKS;
	Thu, 31 Dec 2026 16:12:52 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIlh-00000000HxQ-31bZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 16:12:46 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-866709790c8so4641633a34.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 08:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733565; x=1799338365; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
        b=pThgUMn28BdUd5PenVYD2VzjMIPNUPzpHo5He/NaSubj3mu0fegHyrc9C1sy3NrEad
         DjBt39fzo7ACiMpOU23lhhc92HK1M/n+WOEt0w/9DA12iPeoc1/rmk7uITA62tepncqu
         rnnHfliY3M8XW8W7uaXe73OlmzuUNlB80kqxXDgSs389Da2rKaXeCYo/or+IoRaljv4h
         a/y+lj/GlfTsA5K7bdwM7k5OwJUjXXiDXiNhZp6raMqgzWvWvIhq3eIlNRPgV8O3+5qa
         Gc8sHUMGaUz14dRTOu0Pc4qU/hptxoU6bRcCTeyFWAUSxVAJdOonEwzRPHrCXfBSQubU
         4Ndg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733565; x=1799338365;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oe5zCHCUTgq0VTShW2gLfx/V9ttC8Si+Aa7ujN3tPFA=;
        b=K9Hfp/URojNqTbaSmIEp29Llt3ufTksqbyj3w9Yhpo98P9akOeZy1g8tgZPnliK+nJ
         rDdSD3bihvOhw/oMZU6cdqhttkZK4s5gXRhecCDBRtPHm/HhHirnoC+sZYG8Zfp1EvGZ
         /EED2jYMsUHLS97CCJ1ULkbMmPnW9bfhTlDLEn/nAwMFxc3mSHj0Pb49PqmFpyi+TwB+
         yrlCPwwm3GDMe9qQx9BfiSHVJzdS3jI5FgEcdK7SI9QN6xf2OgKY5ZMMilk0uX2PU8ai
         dkyQZEPO7XEgPFnpHuX3Y4F4m4tza43jCqanivPs18WI/KuJq2fg/lbLiIaQbIKyoGEA
         y2IA==
X-Forwarded-Encrypted: i=1; AL+hErHqZraiz7h9gB7LvIEqC9w7TEMUP/EFG3vgZBtcbMq6UK9QxDDGVyzQ6Z+MbplBFl657PsFkWsSaaxPTOsS9ri9@lists.infradead.org
X-Gm-Message-State: AB4q+uGg2Nqgdr9sDhfqmxdcaYM0zDUDTU6PaHGYeMdJuiRN+EhJo/ah
	ZgTdjhdBiROG1l/sH9aIEnQv2OG5bI6UxasynctISDISJsJ4vPN32/q2
X-Gm-Gg: AZFdTZd9Zp5zg5qqpF5+L0bIP1c2sGdYNFjj3O6m9lSGvvFmZNxQZGqEAVw8vqp8TM4
	N69BGPAUDHWPZvWoHMED28yHdYTXqdINbwiTw0gkahBAcoDyvJyPimda5dNNw6SBZWTK4mJ2Coy
	TJhxbd4uGsNjpffUh3Ph7MH6Smtu8DR9o9qOMo+VEQhmpD9uK2ouqJ7UQqaW9GukIWhWisBDOOH
	/P/oSmGhiZkmO7jh0AYTxMv5NsiR3bR+am2ce6IX0vyyKxm/zpMTSfAOcvFUCHahUK2DAVoEhGu
	lGBOPmaJu+V09DKIUaAKJtzoLZua6A8PrWvuBi8ygJyHefD+Q6tGceufg+Vd9XbMZBZOcJgO+RM
	4o5CXJUBkwffilX2OCG6irm200OM7e1podNqYzMU3/6iLAnRAvHsSbubHI/FSF+XHRIXMwdNTN+
	N+hj8QSx3JpxiFe3errkfouZAeG5lUbjNesjn7a075pC2hNb0odMs+YSYIs/JtZrTmcg3IXgNNM
	xN1YRq3d8uVJEPOqja9Y+Az4TftuCxilBwOFzZZ5Q7QDSvjHripqSifUHgpHm/YxFdfpikttwH4
	6g1S180GlqlJ837YtAx6h9gaQ8zrORpA6BTGvRBXXJ86ERcwna0EGnLS0zFIX6sGWm64PWxO2PC
	aJgCNcmniGNMukLWWA+H6mc23btSO/zsKvXnQmhe+HhjHX0Lw7zTW9TZx6UJuUcE1mgEUS1elCL
	sI5duluMY4GfUtweOTYpC1kulXCeDG8ZMI1+4xlst+to9axdsXdpBiF4a0JO8j3eklD+lPD+z61
	ZiL
X-Received: by 2002:a05:6830:2695:b0:868:7443:f83b with SMTP id 46e09a7af769-8687443fde1mr6809876a34.8.1798733564992;
        Thu, 31 Dec 2026 08:12:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:35 -0700
Subject: [PATCH v7 6/8] dmaengine: sun4i: retain cyclic descriptors until
 callbacks drain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-6-3f2a538ef0fa@gmail.com>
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
X-CRM114-CacheID: sfid-20261231_081245_776042_F590CD7E 
X-CRM114-Status: GOOD (  16.31  )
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


