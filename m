Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9751606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Aa3e2oj+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIkA5SiY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vIMKVDKpIesves6Ez1nNmy7Kf9MOBAxqiMY6f4diAMc=; b=Aa3e2oj+7p8kn9
	0iGvpGzAEbVXFeJIOwM3j2HGC9kv4ykjb4Lh3qTzKnand/+qy7fuI7yoVLmn4gt2BNGOV1kClFX39
	ZnMw/kCraU6+gurRXYj8Wqf/4mmptuTDg+ziQPsWDMUg7UEXc/+KXP3w4Z70ihkcafb10kawrY+xD
	jalDMocrIOV9KlfCtG22HctMLOV+E4nRLNGvQ8fenzqpbxuqWfAn2KnBCNebfN9xdpd9yugUbKFDt
	j8wON/wZI+eKOK4PDT53yyAgBuFmo8Z9EaKG8i5Mbbh4akwnz+sikFuXel8O2fXoe+oWV0jlh8lc3
	kdr82i+1k8AIB2iwzXTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hb-00000005XVf-2JA5;
	Sun, 20 Dec 2026 01:27:07 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hU-00000005XR2-0GJk
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:01 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-8633b750a12so1937855a34.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730019; x=1798334819; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vIMKVDKpIesves6Ez1nNmy7Kf9MOBAxqiMY6f4diAMc=;
        b=FIkA5SiY3UjpvE+mTBQRCwbt4f+7mf4Rb4ogY63j+GLKAJE82ee+26ddZKs5cQP0vC
         v4p2HO6G3suRB4NSTjG8FXpVv22mPnpRqYqS3YohKr0rwL3IaB498uIuo/KfoDD7ij9T
         ogAEkh1vHfRbepgYxwBabn3TIs6aH38x6uKb9q2vawjNJKSCZOhh9d7lJNi1/XS/oQzx
         eN7KAGzC6K14tpvgIFHCyUCw44wP47nlbMCA9fLzLWVuKrFCbGXZGYQ+HjoenHxHzoQu
         YmxWMstVQPVCspiQz8uQqo5GuKGTIqzQ2X7ae78JPti8nNumP4JyZrA+temhuJ9xFV8A
         eGZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730019; x=1798334819;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vIMKVDKpIesves6Ez1nNmy7Kf9MOBAxqiMY6f4diAMc=;
        b=PzxCR8p0bMF6vUip9/zM3zSa+8HjNyyhPTHWIFCDEC9hRF1i8wtJo+660JS7/aYxqZ
         BhZOmozk0wMxMCEQJIMvKf8XutUjdrZJaobTP9eKh28l4aJn5aSeiLjQKdKi7PwDlQCj
         aroitasCWCQpKZmYTTij1OtfFqvrYNHIuu7BaqNUhThgthdU7K4ftLmvqdGFte8xBYaS
         ZtuIOOCapu/V2NVTrZERytCsFK2nPTQp4eRTWc0E6Oq7cfJK63tnHxjpgXWN9HyM8cGl
         oiJJNqu4N/c5NX76MgGtTfcBVKkyI1i4Rf7YBXQwLJiMXj9z3NsC/8L9VLwyrNWECSnd
         xH/Q==
X-Forwarded-Encrypted: i=1; AL+hErFuyntvuGkzOr1a4+1S2FZB7KtMm7EcerLBlb4q+gniwS5i2KAfZaApRxvMC02vrsB78txWbRqcJi6+QD9dekh2@lists.infradead.org
X-Gm-Message-State: AB4q+uE5+bKBpUIxrFtQJFD9kzKynSuqm5hkVFmalHanhkO10dyTpnvD
	/Ns76thG0n1qk/wn//QPI6xcNJNokkiYjnLi/ZU6T3+YbOZiOFu07s4Q
X-Gm-Gg: AZFdTZf9m7Y4QNT3rRPv9sjcyUg6hBNSC0H3jIOl1Nbx6GvukPDZjtKFnkvcAgIBzRI
	sk5brpJi4iVFqZnDK2ol0p58f0oyUYw77KF13QzuXHP/wf2CVbDs/K+N4/wHZI1sFgUM09dWI3c
	/S4dEraOHWQqZheUp2fMV8+X6aB2002I8ATng14sYYc3IS2OijY6f9B0VKiETCgFVG/qn/X6W3j
	9fL0Ex9bmBlk+dChdj47LEiVtelscrstaEDlohIY3YvAU1C6WNu7KarDqh00ot4eEANlP82YLqv
	ftIvgb7MQSvEsSmqwmlg64kVqHl5K2iy6SiSb1Y6NXl23CXSEMng6n2Vg4XxWvdsLiS/jBzQJkj
	7NsoaZ1Pfe5OKN2FOUKe56owms9uM0yoxxVdQmlGdjuMPlnc9CWnarEDQGMCeLZ+62Kdc9+4/SL
	7DzZk7cxRwEds3/F4PydT0LF0Y83zH4RXCnvnxkFNub36uH9Vh6xWhjcuMYVUToU5x2elXEPMc8
	WTikfWOiM1W4RTdBlO2APD50riw4n9MSlShtMBkcPMIjcR/omdHZrbp4W1LNPILixnSGPAhrHQf
	rKxMYVfzDIb6Qcq3Vh+iTHzwUBgAL74AZlW9tUA6kJUgBtqdvFfbZt/Pu0/3BCqnpKuUryFCvFX
	82n1c/kv9UC27EOkF2MbM6Isejmh83r/TzthMTl5xvaDrQXsubJbw9EZNt35HETbgELK3eUFCRW
	hU6H1Os6VSsZ5MKb5b3rjLHzHFq8KM50+DsXVOgqN7Mw8N8BnkyVJf6U3xdEL4HKA9TKQlx531V
	7dB
X-Received: by 2002:a4a:e913:0:b0:727:f320:2101 with SMTP id 006d021491bc7-72ec9ab28bdmr2167600eaf.29.1797730018980;
        Sat, 19 Dec 2026 17:26:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:13 -0700
Subject: [PATCH v6 04/16] dmaengine: sun6i: take the device lock before the
 virtual channel lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-4-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_172700_178425_3601C767 
X-CRM114-Status: GOOD (  12.52  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pending queue is protected by sdev->lock, while virt-dma uses vc.lock
for descriptor lists and cookies. issue_pending() and resume() currently
take the device lock inside the virtual-channel lock when queueing work.

Take sdev->lock first in both paths, and inspect the physical-channel
assignment after acquiring the locks. This establishes the nesting order
needed to keep allocation and descriptor startup in one critical section.
virt-dma preparation, submission and callback processing continue to use
vc.lock independently.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 14daf3662aab..b7f2fc6c7060 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -961,23 +961,24 @@ static int sun6i_dma_resume(struct dma_chan *chan)
 {
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	unsigned long flags;
 
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: resume\n", &vchan->vc);
 
-	spin_lock_irqsave(&vchan->vc.lock, flags);
+	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
+	pchan = vchan->phy;
 
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_RESUME,
 		       pchan->base + DMA_CHAN_PAUSE);
 	} else if (!list_empty(&vchan->vc.desc_issued)) {
-		spin_lock(&sdev->lock);
 		list_add_tail(&vchan->node, &sdev->pending);
-		spin_unlock(&sdev->lock);
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
 }
@@ -1065,25 +1066,23 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	unsigned long flags;
 
-	spin_lock_irqsave(&vchan->vc.lock, flags);
+	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 
 	if (vchan_issue_pending(&vchan->vc)) {
-		spin_lock(&sdev->lock);
-
 		if (!vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
 			tasklet_schedule(&sdev->task);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",
 				&vchan->vc);
 		}
-
-		spin_unlock(&sdev->lock);
 	} else {
 		dev_dbg(dmaengine_chan_dev(chan), "vchan %p: nothing to issue\n",
 			&vchan->vc);
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 }
 
 static void sun6i_dma_free_chan_resources(struct dma_chan *chan)

-- 
2.53.0


