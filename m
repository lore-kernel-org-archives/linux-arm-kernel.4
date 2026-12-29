Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5CC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 15:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eZrnfvu5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pR+wh5cA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=; b=eZrnfvu52LOnMg
	EcrylNoc1ZQpktBtwZZhbif4ZLF8BmqsbBNBbRRMjiS8J6lz021GKYH9QFtuk1swHn2pkgrEqOSrB
	xequ7SOj7243xsbYljtrzLlAhrH1jVRmJPgNsspHA4LLkaHCO/zU5H/d8eXyqd5xs1Pi168dYTsCW
	D21Aak+VIrYdrOuvdWAODToYi/yarKgh4XSHdbMETBVBctF4iAwAlknmhSzy0sCdobEvJtjrFKdcu
	9pRYrDq9a5xLdN44y7MFu0EIRyoaT6nO4EEfENiKgThYcMrY+IJIfQb9nCfiQIKmaPsvpX4Y4o3zF
	a4AjpgSS53F1k4vGei/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYla-0000000470j-3KCd;
	Tue, 29 Dec 2026 15:05:34 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYlU-000000046wk-3VA9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:05:34 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3bc87b5e9dbso765064a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556728; x=1799161528; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=pR+wh5cAxxBRJ+bL+PcnNEErEF7kffcQCOaAl/lw30WKLjWDehMuwKIUWnHUa4wyyN
         IRb627XdlEuXDOhSz/nZwTDh0JAK/3TzG9wRcC9MydeZr2Z6e1plCmumonfKE/46Xp62
         xoiJmPCdfdpQbyaoh3lzdPIE/7wuMrVDbJWIPKQpK+P8a732p8EIKfZz+mr5lQxHraTC
         W/wZ6FnPbMMmO8FcOR1a+jeKSEUmR/1f0+MwE3UpY6/BIsmShXqRESiatZOmKiaih9sV
         QM7R/hjQXoAAXJmvQ0HUfjWuBDccYF10eyR8UWMgvnI/mM2aQ0N6vgSMnuAkS3EkWxV5
         JGcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556728; x=1799161528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=xi+K6JVqZOou6waJtUL13+8k3SUkp120cuw6d+lDkfFbIvkaVrxJsKTdJWr19x4frF
         vnb3Irc2VMedDE93P2Li5mcE5TrZ/XdWBlrKPh8uMx6lkq9t90/+vIio6oN4r7ADGZoB
         TBTb58B3RVuW1yvCh1Ex08bSxQHbueW5gR4jou46JyY3lCcx/pGMZSW1noAW9EB+qL+b
         zT1gGSHYn0ax1ZSRP56dfJs12pms0Gi029lGgpmp2/d+uLGQnEz1Nvp8wvYHR8CH5/sy
         y48eqXwgKQfONP3cppgjONjhlekgyugocAR1FSSoa7jCBKRf64bEnseTL1zBD1pt+bCp
         qxeg==
X-Forwarded-Encrypted: i=1; AL+hErF4QWWdLHGaAg1z9QwCAiko9fo8Anxat2fFFelwD599MRjLhQSW0ENL/ah9oLOUiCE2e7OL1XEy+4VeZqJzHBo8@lists.infradead.org
X-Gm-Message-State: AB4q+uFrb1coAx14G2tSMCnEasK1TKMwT2rwxmN9UY7eoUrEno781dwH
	BLW5HsPaZXI/uG23ExWAyJrRuV8XNZM85myMSUwTBV+xbSQyUuzgCmGl
X-Gm-Gg: AZFdTZdAbgBZZNyFKMe+xshGCmQkXlPv12PDV0l6zmZdJuSE0Bo73Hkoy0l4yXPDLWk
	onbLowYU7EnrS7J9gEG5SI8t/2TDbndr2rOuckPuTQcqg5Jt+Xybe1IuvGXbTot3qRiUUQni42T
	7FXT9/6kVIstdCEuF3PEbmP3x9H38P9HmIdqcTAa6/j2emu/R/FNq9wqEPbRPt4/rNYeUnmBBlf
	hX1DphrTomigCSkl+k4TvzOV1mnUtXLS8FLMPVIQJrUSAqJyWhCp06inGRQwinZs6uAfKz+HeI6
	cbLd8VRYzV4+BNrWHTnw35rK04WxbrUvPrjxKy/k8eY/OMT10pbuqPFoU/1o5N9idH6G9K0lbvl
	SzFovRqXy3o7LN1YG/czFZE/nS6ejTmL86exFPCj5Ba9BZk6ZxCy6xzGpF6hfqsxsPApYmBhKW1
	SFtZILGH3NMm2+65LkwaMSyIqdhmmbBypnmvGckMpTVZ1NtjcyGJd1VSgyQOJYq5HxksJNL1IIu
	xHsfvCEYGm285v8AJboItJGCnG5y/Q17e02aV1T02PrKKLvHRsfgauLTojddRfdQwFF5Zs0fzw3
	/BWyiyZ/Vur7j7fRqrioF+dQjsuXfpnG5VQWHrwpupve1EOX3qM=
X-Received: by 2002:a17:90b:3fcc:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3bbbb7c6b85mr17508176a91.63.1798556727839;
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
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
Subject: [PATCH v6 04/29] dmaengine: apple-admac: use dmaengine BH callback
Date: Tue, 29 Dec 2026 07:03:36 -0800
Message-ID: <8b923b6044e7e870317f324dfa7a01ae0af59ea0.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_070528_881653_5AC8D3E2 
X-CRM114-Status: GOOD (  13.92  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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


