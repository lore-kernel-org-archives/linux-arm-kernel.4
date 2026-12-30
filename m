Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83761606A688
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 12:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I+PCRhfF;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=TOMnDmQZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GeTBFmrN/w221+nMifJmUy9Mu1VS3j9EAAufC92LQpw=; b=I+PCRhfFBtQL3F9iqflOEi7pUo
	U0pSpN1G4UE1HwExQenjona3bH7HZcVH1g3lCIM1apzfDkv9NB3oxCSQPAyWZaaK9/b3rvgjTKNpR
	vg/o7fcp2ySFq65TJfhvG9mIhsWiB4kjN9g1I1SFUcYaxkCRvIx6d+np/JXyhZmIRI5mPETm8NcVv
	CeHKmm8kY+B2KzYn+YLWggWVd/fbuVy4JHVlr1ecr1FjBqgEvhf/wc+8KEpRbLVnctjbzvYEs5iqL
	cdW+CVeh6FpQ3dt4lf4oWAvsP3WsuJA58T8KJSl7+mbF9iPIf6B6Ldg9GaDPYaekAjrVPQy9kdYra
	os7qAttg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xit5S-00000005dij-1wKL;
	Wed, 30 Dec 2026 12:47:26 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xit5N-00000005dhB-08OE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 12:47:24 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4f1579078b9so3716206f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 04:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798634839; x=1799239639; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GeTBFmrN/w221+nMifJmUy9Mu1VS3j9EAAufC92LQpw=;
        b=TOMnDmQZBaXUZ29rAzZqNEYNW7DKT0N0iD9Y8bYDFIA5uOX85XWyvjiqW7xydyk2AS
         EMc4NC+U5qlKL3PxALUh7TvmdiYGKfMFYbVrT0HUziL0IeNJC5HP2Q9bRpI34iEnKanK
         GuPIbfQ0wC3eIA02CS0nTk7IWk1y845ex/wpqEEW/wuEmrbzyePZRmq/XqyTwkTx/lvc
         kQ4wH+pl8THrfeHgl7JbrSI2FK21gEUGOEi41K+4c3zN2Piftohgv5k9LzE+ekUfqLlw
         2KAJ/ntmkyu8+MaphmkeQMl4HJqBdor8c5qdq8kiD4TZGBoPb2ktL5U6Da7yOCXcLbU0
         kQGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634839; x=1799239639;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GeTBFmrN/w221+nMifJmUy9Mu1VS3j9EAAufC92LQpw=;
        b=B82fosn5FxB+HZvRuaKk1pbRQEVbfyerBoIaJz0GiYS3XJ2bqSbR9wqu0pd01n+nfv
         kg+VCGLDcaaXGcWr6fcNYlHQd3nwHotUxCxCFvh79A/89dMOgTkSEr+/RtCqhvtHb8Cv
         Nm9yMQoK121PyzuuhwItu0LGUO8Ai5s5vM2hEg8opIQcCfQwnm3+ug/aMRc8Dtk/uAxj
         clHjx+uStDRydMeToSUVOkJNj/jqsTrb92ZulceeTbp8CSXcrAYkfqvlDFdSP7iDNiLi
         x4cIbafjNLbamcqWBaz2fD+kpZZs4iyhGI5SRTxL/c5Zo1l9wZ7PTyTCmY404XlY7byz
         jQ2g==
X-Forwarded-Encrypted: i=1; AL+hErEQcCrQkm23bI9WZgd92MplR/LqO5VF14EPMp8qxLFYWtukgwp0yV0l2VpC1tgwYFRYBwJwRqLVIAPT+l9pcIbX@lists.infradead.org
X-Gm-Message-State: AB4q+uGoTKcNH8adlKHcO78PhipVAXBi7mFx9tfMyZWnoRvHzZ/w3tSB
	iYgfJ+5GqyLstzPeMdeJ4Zo/4AkGcv++gukuyk2aTKT050cwZKf69c639SXjLLZhFGY=
X-Gm-Gg: AZFdTZf1Pl7cg1zeiLCl0AQ7nskqpXyD+3sbIlW5uqWAp8kanEGQjnPrTujPn47WktP
	R/VOr306BWByAhBUk06dku75b1PuG8KXf8rCqvdpLrUpzFAMcfvLBBplr+BIagaiMG5EIPw9Euh
	xnkz0CF+LXsb6y6jXSzLy0LRRWlH22k9Qs6uim0ONwXgxc7IQiIBbv9+uR6rYMU0RWSxd+rJstg
	fy+RO31xGorUOGLKC3aExPCOlNQxt1lGNdwL0LD6RFWODDyvyaNmZx5kLJ+OSlHHsw1mY1w0f8G
	9QpEHgCizWDd1kqUxNHuaKzRNJMntnK8OkWn2jfD76Jfmgu4kmJ81wpYvYG6hKX53Ocdtr89ESF
	VS0npvl8WQI9rnaKddj0pTaylk8GhwKw3ycEA1QvBNUr5+Vq9rXcZ3sKfxqVWjXh3HoUhrN7lyc
	KVlGI8Y3n/uta0Hve0Lnwlf2Zrb9d6HbFx8HRIRS0BCWXwniwhWR6VU6c8cTyUusHtXvrKFN83z
	MAsORJ2SLS5dED6uXjWt1Ry2y0oUbYES87j54n+/a0QYlf/ih60y1YlKVNa6+jVlBivlkLyt8WL
	inymM+6o/8jCVcnUYx7JLO6AsIJKjLhNEg4bgPj66K5SohpedRt6Wflo7VKZcQ==
X-Received: by 2002:a05:6000:2507:b0:4f1:6f23:28d with SMTP id ffacd0b85a97d-4f16f2303c8mr12416639f8f.5.1798634838919;
        Wed, 30 Dec 2026 04:47:18 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm53949296f8f.13.2026.12.30.04.47.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:47:18 -0800 (PST)
Date: Wed, 30 Dec 2026 15:47:15 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Dave Stevenson <dave.stevenson@raspberrypi.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Juerg Haefliger <juerg.haefliger@canonical.com>,
	Dom Cobley <popcornmix@gmail.com>, linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] platform/raspberrypi: vc-sm-cma: fix error checking for
 kthread_create()
Message-ID: <azT9Uymkkv3X-TzW@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_044721_085964_BC492CD1 
X-CRM114-Status: GOOD (  13.32  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The kthread_create() function returns error pointers on failure.  It
never returns NULL.  Fix the check so that we don't pass an error
pointer to set_user_nice() and wake_up_process().

Fixes: b67867ec7ed5 ("platform/raspberrypi: Add VideoCore shared memory support")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
index 77a9b81de8e16..25564bdd4f1a2 100644
--- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
+++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
@@ -349,7 +349,7 @@ struct sm_instance *vc_sm_cma_vchi_init(struct vchiq_instance *vchiq_instance,
 	/* Create the thread which takes care of all io to/from videocore. */
 	instance->io_thread = kthread_create(&vc_sm_cma_vchi_videocore_io,
 					     (void *)instance, "vc-sm-cma-io");
-	if (!instance->io_thread) {
+	if (IS_ERR(instance->io_thread)) {
 		dev_err(vchiq_instance->state->dev,
 			"%s: failed to create SMIO thread", __func__);
 
-- 
2.55.0


