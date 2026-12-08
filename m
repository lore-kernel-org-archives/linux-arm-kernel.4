Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBAB606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e+5qGnqc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UL4SgLGK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=; b=e+5qGnqchEMjjl
	jTODsQkOy3nRieIRCjTNwsEUyn36etX38V4OAcxtsL0CxChtAFazERqPt62mP4tdT5N4DMGfJ/MG7
	ehqKOqNa9vc9rGvLM+zq1EbGtEFroakByWDv2VQNYt3SzhvTAPs7jwj2OLnSfS7ZxVXBGm1KS8peW
	252C8EeLtTzzN6xXUDLQpxWnoeUE/5CVIefYNQNOoNbY1F47s2OS1BMiBKA5zykQHheyTQAcwE3FE
	0luCrqc2NtqeTmtbN5FWGa7rs9TAwwfzLrTSy6VCp4xYSfvDwHT/+UhlvqDJJV2ixCHLf21HXsVpi
	7N3aqWrA3avNra1sh/8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax1D-00000009NUm-1KuQ;
	Tue, 08 Dec 2026 15:22:15 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax18-00000009NRZ-08um
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:22:13 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f066274caeso26734145ad.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743329; x=1797348129; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=UL4SgLGKCWAwMeK0G+nL9u+Xrr4ieiOZQdkFKMJzGfqOOU+2P2VPd5GOzDkWkWkeE3
         kutWMimsqN2aaBNAY0A0z1NVg/jbv4FbKcq1eumtCNMhfxEmqbN7+v0KETjcl2nCshSL
         IhRE7GxRwOTTUmU+4I0n8KwQqLqhbXfgKX5X67ITgJS4JOTyNuj8Rn57olbIp0Q7VnLM
         jmdK52LUU/1Hc7ADGcJiJz0Qb+TiPx50Gkd+4ZKMHkUi7uYXdYzezS78QVc9baxcuaEm
         MITa3C89QHiodB1gccnT4a01Bp/3dWBkWy9B8EMtEUiTGPbwRpgdhVussHkOap+bJOl8
         x9FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743329; x=1797348129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=ig1r2awy1YGl8hHvB503lC+zUDdHQmqLcfiNkIDh9OCD3uJeAeurOsnZeLsPIxE6ag
         VP7iVL/JFmsCh5JIXBj59736IUVaejSZ6tKypxdlyGhL2xMNgF1EIYv9cVnwyaqBWs+o
         E34xl2eznZMkXV3wlCHz/1IuV5LoEOVkdKk1tfiiAjFm/1faz+5b25pD0lLW8NnzbZpN
         KF6lkC2fjg4fzGaWDILeXBJbCyEgxzBIeDW0rb3SFtmRf2fGI16PL4D2pWbVtwirk16l
         Tm8vvkNtJdMasc3uaeYcWEta+RFH0VodXoLC+dkh47eQkPjRZ34BOEN1Zs8JPtdz58s8
         jHlw==
X-Forwarded-Encrypted: i=1; AL+hErEDAqoZcCQNo8YbuUoA+xIsSAiQCOSFpQpdPtQKziHT1Tn5n8GbaWKqxz35AVnryh1f0GFygvTaKfT4PXjIqXgo@lists.infradead.org
X-Gm-Message-State: AB4q+uEqaPwJwyJuirA5hM0J/OIbQrkBIR01iPIjd0YLlFUepZAN4S2h
	6EnIE/szPJhOI7hsOm6ZgedE+fxE1mqfFfy3b2NKvP4hVEoky/+EsjSh
X-Gm-Gg: AZFdTZfbOdO1Q3xLU6nY7+sOZ4/i+/OG8xllr1grETcDi4HXiZRzdZfT4+09+DxLIQ2
	sEZcAuTwypqeevihFhVL+ChmuWWoXV1avWsqLMdOnZ8LNCQ0PNWjxfmVSW5ds0x09+dB1fiXFMW
	pkZYOpkui7IgaJIs8llCdTGPAvevcDWmeId+eGjk23qaUU2CTrwaTx7RKp6/b+AEurq4oCkGVfn
	zapL8Gv5b1YvtMpyDUpGnGwQCoqXaBFIQb/9glRSDka4RNZIsG3mwSjysO4wd5lvPXes1iScaM3
	0R4C7s2d2Z5RXCFVeViLc0Nv/8syGUxmcM9W8zj3OjzfgZJnzdozd+dyDHSwAV3VmsePqSuiqu1
	c+y28Eg0inAjjohbdgS3Ouu35itcyoDqmhvyMmtB9olrbIJ7UdeouOlDcq9mAO3wllBTfmMD/qT
	FGYh1wIPT6nRtXWwqBPocdlM4ZE1yf2vazXCZ8TLUkYSx7bHt4CQWRbBfVQILvrqYAfqTcc6DS6
	WGuMQsuOOMZH0IR0j2aOfCNA0taCHtZLYefI7J2HYQN004w0SpyOzcJuZKzsJpRxbkvWb9VQz6C
	QOwht6IN8yuhg3zwcHpfy/CVKURwHS8=
X-Received: by 2002:a17:90b:2804:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b5e063ecadmr13882889a91.56.1796743328905;
        Tue, 08 Dec 2026 07:22:08 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:08 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 14/30] dmaengine: mxs-dma: use dmaengine BH scheduling
Date: Tue,  8 Dec 2026 07:19:31 -0800
Message-ID: <c80122efcf0da16b2941db350ee52a94874728fe.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_072210_087768_1CD54138 
X-CRM114-Status: GOOD (  13.86  )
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
 drivers/dma/mxs-dma.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/mxs-dma.c b/drivers/dma/mxs-dma.c
index 7acb3d29dad30..149ac402f7b4b 100644
--- a/drivers/dma/mxs-dma.c
+++ b/drivers/dma/mxs-dma.c
@@ -109,7 +109,6 @@ struct mxs_dma_chan {
 	struct mxs_dma_engine		*mxs_dma;
 	struct dma_chan			chan;
 	struct dma_async_tx_descriptor	desc;
-	struct tasklet_struct		tasklet;
 	unsigned int			chan_irq;
 	struct mxs_dma_ccw		*ccw;
 	dma_addr_t			ccw_phys;
@@ -300,9 +299,9 @@ static dma_cookie_t mxs_dma_tx_submit(struct dma_async_tx_descriptor *tx)
 	return dma_cookie_assign(tx);
 }
 
-static void mxs_dma_tasklet(struct tasklet_struct *t)
+static void mxs_dma_tasklet(struct dma_chan *chan)
 {
-	struct mxs_dma_chan *mxs_chan = from_tasklet(mxs_chan, t, tasklet);
+	struct mxs_dma_chan *mxs_chan = to_mxs_dma_chan(chan);
 
 	dmaengine_desc_get_callback_invoke(&mxs_chan->desc, NULL);
 }
@@ -386,8 +385,8 @@ static irqreturn_t mxs_dma_int_handler(int irq, void *dev_id)
 		dma_cookie_complete(&mxs_chan->desc);
 	}
 
-	/* schedule tasklet on this channel */
-	tasklet_schedule(&mxs_chan->tasklet);
+	/* schedule BH on this channel */
+	dmaengine_schedule_bh(&mxs_chan->chan);
 
 	return IRQ_HANDLED;
 }
@@ -781,7 +780,7 @@ static int mxs_dma_probe(struct platform_device *pdev)
 		mxs_chan->chan.device = &mxs_dma->dma_device;
 		dma_cookie_init(&mxs_chan->chan);
 
-		tasklet_setup(&mxs_chan->tasklet, mxs_dma_tasklet);
+		dmaengine_init_bh(&mxs_chan->chan, mxs_dma_tasklet);
 
 
 		/* Add the channel to mxs_chan list */
-- 
2.43.0


