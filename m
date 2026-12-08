Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F87606A698
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TfDQ+x4A;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lkohW9pC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=; b=TfDQ+x4ANdPpLa
	B32rM6qzgY9AvzxcnBUbNHmRIS7W7nkZ52hcd9vLvWlflirskKNyS1KY7Ma/cmD/2lL7bXDdnWUaI
	LLpuVcBn6OZgnDUBNlHQ197uekqFijsrHSmf7escDo++6llXEqXwB++t+dm5YpCCQ/pH4mjB8DP6N
	oZBzzPvX1wL6qJjPbLC4xG6r9RCpgSDYAz4NzxfcbPuR4u6fnX8PTnkKSGR6X6rYcmYKyWk9ulJFh
	azMSYGwegq0NMFi5UNqgOfs01Ujrf2tjlp6JGu4KJy6TIK8+JfTy4/7UUEBMxrg2T29FhTfIs+Iw/
	OeoaZiCLd+Irp5tvoung==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax0d-00000009N9s-3Oc0;
	Tue, 08 Dec 2026 15:21:39 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax0a-00000009N6q-10rm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:21:37 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so2367199a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743295; x=1797348095; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=lkohW9pC9OKmSw8M2JlH+pHFflZ6F2Hqqp7dn1fulm7QGmxtwdPQe83lCXgNeYkE9s
         lwby1hDe+6WA7YHzxeBMnxzgY0+/BacyeOnJJr8D0cq2f/JG4PqRMjeOIS8Mm+BHn1w6
         jTgwliENLkKM5zDOxCx3/Bc05++bFCAVLE4bi6ADi51RhDbt+9NcxMaChkPz4YkO3Y7E
         yIG2xs0qFM8Wa92KNESqt524/zUUSLZ6nM+hIdRfaa2sVMDQ0q199TLyYBQFUmBbwa81
         0VGuoDIhO83JK3U64PX3Kmk0Xzdteir24VlFEmp3TYjJe351KLbr6zQowRote0rN46nP
         IDiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743295; x=1797348095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=Syt+W8MiUkPI183Gvf5Izs7xNQDPbF9mJaoKEGm1/jbiAPs8wga3EmebJKYooJgn+1
         XqREtIcR3+EDznGoXQgiBeR/B0PiT5i6uVjLt5PxVWsLFB7RMrXICAD1Wj9ms6VDg337
         58vbbtJ41DvZB1kdhfM5To5v/6MeA6Njy7BE7XkF6ig04AclOCRezv1Ac48UI32BuV1R
         dNTxR2M24T0XgoBRKgz/IaJgLEl0jcLWGCxvQtrxxD+I+m5mucRAIr+qTCYOPsXgh+Za
         sxjSBFFB7fr+YWo8phenHBcCkw0ROaIPRzpUYis5dr+XQcMbkW1iik7r2mNjuccboKdp
         LEmA==
X-Forwarded-Encrypted: i=1; AL+hErGRR58/kfYvFp1V0hOE97II6nVMk+aJu2C6iJG6GQMUNsDOcjhm+H6lhulghrj75+sREfm1Ot85vV0j0nSQNn2A@lists.infradead.org
X-Gm-Message-State: AB4q+uER+FzUn2fspL7gz3FNnpOUXFJFKkuM/Z9C4wYZCa1wJmO93fzF
	Z8p3J1JzgNL+d6CqEWRcDcCJhmo+WudfVPV+ziPblaKDsB5WYDBpUX2j
X-Gm-Gg: AZFdTZeHNzfcnWpU4bHLU4whj5O7HMRW+rL2kyyoxowFbEvLDEe8aP1hpFhh8FiXFok
	pwFTWHTh5tOXMxdcgOf/1RThfVMuyxQW4y7vYcAH7XrV1MTVJikbQ/DLtKu7AcoGgCIEiuHe/Nm
	UdxRi4RHLqGaioRseGp/PIA3qJJdOanXT5D+8nNA4yYee1dI5sCtmS0ouEfuFOFpqNWHUN45xmO
	gNR/rLLmoDY7QdFh7f392UhzjZ2PEFZW5a67wDn78RWlQR8W300riIejgEQAa57DwDEemFq3eb8
	AE+/9QjgIU/e/RCZ+KjesNsNYJ+LXI+kRBAdQPqPonlWz2DSz/Yh47+TNdtJmgKdIJA6JrdC6PS
	xy2x44GDelVWNRmaq2zGj70porNvTuc4WLkeGZk77fUw7tXNqJjsdQE45+R2MUUsB5mfjF2YOkO
	8MIwageAvVC/HFBWB8bFIfpoykJJnnznAGQag1ZlsDPYWlSQ0H2zZvrRn2/IZKvVkbCum1CPAhT
	SY3Q0JusErOd5D2ItI62WIggRZkq6S5kryrFI27KgpYERRXy4d+bhp7nn34w0PdB+N4bvMxQcfF
	/HsDF4glilO5xcoLgFPTfBB2ap1BfJk=
X-Received: by 2002:a17:90b:2ec8:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b5e063977fmr10859053a91.40.1796743295246;
        Tue, 08 Dec 2026 07:21:35 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:34 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Frank Li <Frank.Li@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 04/30] dmaengine: apple-admac: use dmaengine BH callback
Date: Tue,  8 Dec 2026 07:19:21 -0800
Message-ID: <757440f127678a0434fcacc3fa35c590a34b3186.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_072136_685104_82D133C5 
X-CRM114-Status: GOOD (  13.62  )
X-Spam-Score: -2.1 (--)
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/apple-admac.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/apple-admac.c b/drivers/dma/apple-admac.c
index 9a1c79c12268c..4a4ba4a3e7fee 100644
--- a/drivers/dma/apple-admac.c
+++ b/drivers/dma/apple-admac.c
@@ -97,7 +97,6 @@ struct admac_chan {
 	unsigned int no;
 	struct admac_data *host;
 	struct dma_chan chan;
-	struct tasklet_struct tasklet;
 
 	u32 carveout;
 
@@ -530,10 +529,7 @@ static int admac_terminate_all(struct dma_chan *chan)
 		list_add_tail(&adchan->current_tx->node, &adchan->to_free);
 		adchan->current_tx = NULL;
 	}
-	/*
-	 * Descriptors can only be freed after the tasklet
-	 * has been killed (in admac_synchronize).
-	 */
+	/* Descriptors are released once the BH is flushed in admac_synchronize */
 	list_splice_tail_init(&adchan->submitted, &adchan->to_free);
 	list_splice_tail_init(&adchan->issued, &adchan->to_free);
 	spin_unlock_irqrestore(&adchan->lock, flags);
@@ -552,7 +548,7 @@ static void admac_synchronize(struct dma_chan *chan)
 	list_splice_tail_init(&adchan->to_free, &head);
 	spin_unlock_irqrestore(&adchan->lock, flags);
 
-	tasklet_kill(&adchan->tasklet);
+	dmaengine_kill_bh(&adchan->chan);
 
 	list_for_each_entry_safe(adtx, _adtx, &head, node) {
 		list_del(&adtx->node);
@@ -671,7 +667,7 @@ static void admac_handle_status_desc_done(struct admac_data *ad, int channo)
 		tx->reclaimed_pos %= 2 * tx->buf_len;
 
 		admac_cyclic_write_desc(ad, channo, tx);
-		tasklet_schedule(&adchan->tasklet);
+		dmaengine_schedule_bh(&adchan->chan);
 	}
 	spin_unlock_irqrestore(&adchan->lock, flags);
 }
@@ -721,9 +717,9 @@ static irqreturn_t admac_interrupt(int irq, void *devid)
 	return IRQ_HANDLED;
 }
 
-static void admac_chan_tasklet(struct tasklet_struct *t)
+static void admac_chan_bh(struct dma_chan *chan)
 {
-	struct admac_chan *adchan = from_tasklet(adchan, t, tasklet);
+	struct admac_chan *adchan = to_admac_chan(chan);
 	struct admac_tx *adtx;
 	struct dmaengine_desc_callback cb;
 	struct dmaengine_result tx_result;
@@ -909,7 +905,7 @@ static int admac_probe(struct platform_device *pdev)
 		INIT_LIST_HEAD(&adchan->issued);
 		INIT_LIST_HEAD(&adchan->to_free);
 		list_add_tail(&adchan->chan.device_node, &dma->channels);
-		tasklet_setup(&adchan->tasklet, admac_chan_tasklet);
+		dmaengine_init_bh(&adchan->chan, admac_chan_bh);
 	}
 
 	err = reset_control_reset(ad->rstc);
-- 
2.43.0


