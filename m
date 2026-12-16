Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D529606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jxkTCWcx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLoJHC/k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IG+wsXjpHxL/Hz2+YZcvthXwHMJKs5yqS3DRVOWe/iE=; b=jxkTCWcxLFhS9t
	hOfTBeM4BVcqUjDOAZFfSGneZHYjisMjMDnDiSQt+9BXqldmpV8gOmMLl3fQ+pHRfz0wiABC+U7ND
	yzbR0kQQwVnhzOo8Q0QOYK++QLVKAnehXaGSHsgwchDtY28M6QCuEl2yjShEyAEh34j5RKHBkRIMJ
	pmjYgMv2qRTyLZohxmebGuTgBu4mpHbxstpM/aTj2Zjj8in7cgoB9bveydI2zpkqQgkA1D6gd1o/o
	KWOgj6F44+gHOB1dd/61eITh906goKI3z4lXQGPjJUO7NFucK/g8ARI+cNom1r+UKQLvt3U8SE4IZ
	LefStZ5CXBBmu9IE5rNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcV5-0000000BtLx-1w64;
	Wed, 16 Dec 2026 00:04:07 +0000
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUb-0000000BszI-0r9b
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:39 +0000
Received: by mail-ot1-x32a.google.com with SMTP id 46e09a7af769-86443cedf93so670153a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379416; x=1797984216; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IG+wsXjpHxL/Hz2+YZcvthXwHMJKs5yqS3DRVOWe/iE=;
        b=fLoJHC/kObf6ySzH/04ipfIxQk/NWmAgGqG8rFEr7Rypy7AbqZhjMvTmtwlYJF6Veh
         eWk7pbICmTrDT6dirR4q9SIrAzJXHgPS2WQc0lQeHKivRBgLWG2Sl+jCgZfefSOkIcXM
         2kBO0mgTRvSZA61wu2TFpNHE172DBg4kSQHkYfTnGecVhElna8CbIO4BKQ6mr7c0621b
         xmxG/StEJv9C0Q6lnl6Vi43l8QHHmIhq1U0QlQUESNXJzVs8maR6EPbtPilAYxsAQcsx
         vFoOzGFGT2haiSjdRN+TPCjp7pyr3Ai2XVoIEQyF6EDpbn+TH3TfAux3wloiLIIaiTGF
         IvHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379416; x=1797984216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IG+wsXjpHxL/Hz2+YZcvthXwHMJKs5yqS3DRVOWe/iE=;
        b=ehuzqRlwDH+rIUW9ZE89AudvEoleJ8C8ozDwF2fOWahGbJOsN1uVFuKwEinOhN7iLo
         hqAHnP8S70NH5Mq7skyqGKyIuJPbHDC1V9WTId8r6ceGoN2M/JTSnXTke9veOO5Uqu5F
         30Jg3j3HG99uc99gCbBIpiTdkQ8N4wFsLEhz5sYf3soS/0+KT8DA2qDdcYA2ru5zaFVg
         UcjE+5SvCB8frS2TfQ9XaZdPUeF+cMXiVR/XfvuvjVLyXcQMTe1QrR44DPvauxm0Ostu
         bKe0T0Pc3+G59DoeQf7nA9DJItyfQM9WhQteUCSNlLH575fH1xUTb25OV36MTVsSApVB
         4AXA==
X-Forwarded-Encrypted: i=1; AL+hErHS1vzyO9Ck8PYLUaUdrvMvU6FhgsUdC7JLNi1KRu1S+Hks6rJslgCbGczqTtJXqMXHa+whhVLDQSikvYX1P+K/@lists.infradead.org
X-Gm-Message-State: AB4q+uF6B3ynsbCZt1NN1zsUsbgGEsCZurprT7/IxGMzkUTIMXdbRNr8
	Ttes5UbHM14cMxaoDZuC85rTUNdHRDCjt7/D/5DpvGhZ6TT8K8kQv5Fk
X-Gm-Gg: AZFdTZcBI7YJoiJoVKJi1X9aBT6UnEBpHc3Xg0sHk3fdkTT2bWLVmqTD7TTNyUUSdDi
	ZDUizPO7/paA4lhcIMbhWFhof6IUUNxrRTkecp31hkbJQ/zUzSQZ+xW3PlAAGvbMittqwXVy2RA
	tH8pfXC7BS0EDZ7N08OotJfdeAWLxMXiW9aUoG6IMWfJSdhk6nuVksr7+tdKdsP+//3S/0Z0qhq
	kaU8HA6fHJGnM03SLtIY0ysQiDKDBQYsFz+Zdtarmb93ruLTkIUbNNnbHkJUhWINIbi/nbV7gXK
	+cBL9LfqV82Hx87QkOnmehmR/V4JiQ6+UMzsmqIHpRNPTmEwQv6/w3isyJqDrj4i7lgGFJE9j3w
	GfAhSqilmVBV+EeEpNR/kHX13D87AXXHMbNbwaCVZFxUOS9sdk+mx4Yi6PbBq1D9Cd5XENZlZje
	FF9e11ipIPHxP+Y/oL0wzeHQygcgwjslObM4R7EP+aJZgvcQgPD1KBfcdJus2zUhi6CtMu/DUD1
	v0uPxu485fbJDhRD3nTEtLLi9oDvKkp7owVXK8KnZrW6YZR28BLxe39aesJPhIoUE9hSVj+KVv3
	i+G8lboHxv+q73SG19c5YIUo8fFKBpFQ69D4ErCBd7rW4sZ149Ffx2/SBGYNYevPNrLzTgqkXcA
	RcqH4jcE6uoY81fytfC5WFoPnwnZ0zalzR2T7cBKjyiuoXECL6LAVBL47im+KasMt1gKw1EttIh
	oUDMHq/3wz8QqBbkMEMSdtpGqFaGajfKsdQcIJ0P5HsjJD6dCZx4eTP5SvShcx2LxFdt5vyeqFq
	qlg6T+xspkLyyCXdPbySv71jA==
X-Received: by 2002:a05:6830:448b:b0:862:a901:21fe with SMTP id 46e09a7af769-86619745d74mr1010234a34.29.1797379416026;
        Tue, 15 Dec 2026 16:03:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:04 -0700
Subject: [PATCH v5 05/16] dmaengine: sun6i: take the device lock before the
 virtual channel lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-5-71b695390a7b@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160337_271586_2043007C 
X-CRM114-Status: GOOD (  13.13  )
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
index 9533f3bdb949..0b8e5deb2252 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -954,23 +954,24 @@ static int sun6i_dma_resume(struct dma_chan *chan)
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
@@ -1058,25 +1059,23 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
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


