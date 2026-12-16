Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B4760A3813
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dhpt8tw7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+g3l6gL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=; b=dhpt8tw7TK8LCL
	Z1Q5oBUubjb7vgJJKvoiQK/k8pnOdjODGNsmKPObik3uL9KdPgJJfx9y1GJOrEBSWydM4KcusYjpt
	76FWHJPPBZXpjfK7bIZIMdosIkZZUgi6fkvGFKBxcrYu9v2s191PYobj3WDE+w0KbSMOeENWM7O/f
	aW5E/rVxra1nRv+dzbd8ho8SJ+A7XUZXLMV7iRDw5nQwTqEmBaFmOPrvsjnJhtxC+yopdliL9/TSV
	OFsZWQ+saVq/L/YiaoEl4jJ7+ENv7fPWRcZSUbNvNLyh4XJITCfgyxnNg2t45RJWSUthmUbcG9loV
	c52ach05MyTFYP36T3wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUe-0000000Bt0i-1gNh;
	Wed, 16 Dec 2026 00:03:40 +0000
Received: from mail-oo1-xc30.google.com ([2607:f8b0:4864:20::c30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUW-0000000BswD-03Le
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:33 +0000
Received: by mail-oo1-xc30.google.com with SMTP id 006d021491bc7-71b45386310so920083eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379411; x=1797984211; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=m+g3l6gLeBARdj6LRnA2P887Fp0GHLjJfNO1YEl9sM3B+fM1aQCDeA5HSc3HCGrBT9
         G5+I+RaSf5Y03nvvL8CwauLrOQOo2PoJEh5LppYrm8pMwbE+QALqMYkcg+HFClKoWCVE
         SCFQe2+RPNsaWbgCBba3+0ZbsEU53l1Jw/TWMx3QLVgHmxk2tufATlr7m/WJU8AdvQIq
         HNPrdFQlIaG+iEafFpTm7gNZxpff59N4l1P4HwlG9SVrpxPKNv4BSK7JOewvotJunBAw
         +4mqoMPPq57wc0E8Q7gXazJlz+Jk6sSKc2jOaI+UlvJb5uPpsLUldqyFBbymvxXdGQd/
         Kp6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379411; x=1797984211;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=JtYKc6dfLRraNA/uBFJQrtDKMR+nYkHSpU+BZ+8bqt45zuDsU2fXYGfAwzmqe9rHyJ
         CN5jm1cT3pWCFBhjAw7ddZpX3HoK2VHtZrSAizI+VLfvtDaY1UsTDxFqmR5myCtuey6k
         yT/qyW3+eRNoE0sKkyefraTXoMQYYlH5+dCEJ7q/P5gDvoCSvNecUQ78PO4YRIAGTQN0
         bf3aJE2N92U4aup59R22ISRtmVCG2KVCpTel4maSG9D7eO9Z4FK0qq0KZa+HZ+f4ZscY
         z048DpdP9LF7JkHfBwvI2zzmdGo2RCqvsbuoVmPSDwk1pH2cjhgxG17kRdAG5AiPOwic
         slZQ==
X-Forwarded-Encrypted: i=1; AL+hErHifvYW82ET49UxCAA+AOI5oMvxTXuXGsZE/FK7eJCkJE7i0Gegbr/+cPmSVdBrYgZHIQH8+1FIs+fLq1hiJAM7@lists.infradead.org
X-Gm-Message-State: AB4q+uF+0kdv5RdcMsBed2uU458tuKhMkDkbt0yShINNcHguhD+x6Nms
	2hxuH90KfQC+JQSPwC2b75iaZ5SDRj3ytuMmbYAN8q8v3KOp2CwBl1h+
X-Gm-Gg: AZFdTZcrA7tVdzEnPZ+ljQk7V4FaLPNPv1xGWqdLUThp8pYtIGDLW8dYf2aGGfNiNaQ
	FYCrfnKgtGytXcw1BOFHN/YG0KeN/+UTvQfZaXUK++Opwu3NAw/agBPj1ia30TZrJn7DbIO6MMM
	TYJ+t/JFTEjzjht0TvhqVSha8yqf/Vr4NZFna9LqZJQwlRlTTITairCcxCRCdz3XpCKjdyxFZGK
	jGtir7DNhHH0ZrSHCDqeHqFP0KP0UwWPF2V7z7frnF4CFkzyWDnOohRd37vaKwBMZBJDZeJp3Dp
	OcEBPuTaoNSCnA4qpomBHRwR73QjeIspYBR3qmDEj60YP6R3hnTQmbPmSuSoIPtPvTZUb5yGtLm
	U2yncBSddp+pBWlsEEWHf27JnQFQTDgiL50PrPgyzc6m4J95o145FcCeI7A2ZPqvFrBaQ+O0IMa
	RZSkD7ojqCaQ52EcIRO0ewgbgDXIndKFHie7aWsIGamjTYTLDRuFpKS3VcMqM115jAuT523bRKQ
	uwXHCXlRgL4FdRTkhpJvAzUzn0jsxRELTlJwTASDeaxIamBgEt3Z1LgY08zcFRf+Dhxak6tkBwC
	xd2udUpU47l1BmEG+rr74BiAvDPSJeYSOGnUNI1hhsRXP85nQc2jO0cedHRuEzbsJfqTCwc/W93
	kb5tSTPp/EviBn7KDwXmgJPHAL5Ik1KKEtFZV2eEWU5st17Xhx+nhln9IrOUZ79soYhmKAJ6vKn
	cyJCoUqnWbVSg/odxzvhTh+wF2XCM3ziOE62NnUb/8XrDSgyX/95tHCokHjLdRNZLylV/ZxG04d
	+0=
X-Received: by 2002:a05:6820:c748:b0:71a:f2a0:a9c5 with SMTP id 006d021491bc7-71ff0dcf466mr284770eaf.23.1797379410772;
        Tue, 15 Dec 2026 16:03:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:00 -0700
Subject: [PATCH v5 01/16] dmaengine: sun6i: Fix potential deadlock on
 &sdev->lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-1-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Chengfeng Ye <dg573847474@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160332_068402_AFB8405B 
X-CRM114-Status: GOOD (  15.91  )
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

From: Chengfeng Ye <dg573847474@gmail.com>

As &sdev->lock is taken by the tasklet sun6i_dma_tasklet() in softirq
context, other users of the lock in process context should disable
interrupts, otherwise the tasklet can preempt a holder of the lock on
the same CPU and deadlock. sun6i_dma_terminate_all() and
sun6i_dma_pause() take it without disabling interrupts.

This was found by an experimental static analysis tool for irq-related
deadlocks. Lockdep reports it too on an Allwinner T113, where the lock
is also taken inside the HARDIRQ-safe vc->lock:

  [  299.389380] WARNING: possible irq lock inversion dependency detected
  [  299.411196] c7109568 (&sdc->lock){+.-.}-{3:3}, at: sun6i_dma_terminate_all+0x40/0x2c4
  [  299.419137] but this lock was taken by another, HARDIRQ-safe lock in the past:
  [  299.426398]  (&vc->lock){-.-.}-{3:3}

Use spin_lock_irqsave() in both places, as
sun6i_dma_free_chan_resources() already does.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Chengfeng Ye <dg573847474@gmail.com>
[tien: rebased, added the lockdep report from a T113, Fixes and Cc stable]
Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Nguyen Minh Tien's notes from v3:

I ran into this on a MangoPi MQ-Dual (Allwinner T113-S3): with lockdep
on, stopping dmatest set off the report above in
sun6i_dma_terminate_all(), and a small test module set it off in
sun6i_dma_pause(). While looking for a fix I found Chengfeng's v2 from
2023. It never got a review and no longer applies, so I rebased it on
dmaengine next and added the lockdep report, a Fixes tag and Cc stable.
Chengfeng, I hope you don't mind me picking it up.

With it, lockdep stays quiet on both paths on 7.3-rc4, and dmatest on
four channels passes while another channel is paused, resumed and
terminated in a loop.

v2: https://lore.kernel.org/20230726051727.64088-1-dg573847474@gmail.com
---
 drivers/dma/sun6i-dma.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index cf06cd9bb385..495bf2e239de 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -932,6 +932,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan = vchan->phy;
+	unsigned long flags;
 
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
@@ -939,9 +940,9 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
 	} else {
-		spin_lock(&sdev->lock);
+		spin_lock_irqsave(&sdev->lock, flags);
 		list_del_init(&vchan->node);
-		spin_unlock(&sdev->lock);
+		spin_unlock_irqrestore(&sdev->lock, flags);
 	}
 
 	return 0;
@@ -980,9 +981,9 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	unsigned long flags;
 	LIST_HEAD(head);
 
-	spin_lock(&sdev->lock);
+	spin_lock_irqsave(&sdev->lock, flags);
 	list_del_init(&vchan->node);
-	spin_unlock(&sdev->lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 

-- 
2.53.0


