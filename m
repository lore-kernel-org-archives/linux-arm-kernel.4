Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1A3606A686
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 16:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sGe6OXJI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTtRc++g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=; b=sGe6OXJI0TKzFj
	5jbEP8UWxMoj88nG3j9NYi9MaociFmJOBA/qTTVCZQyPobBwN4WhroP92bMbjan98j04zIpIyklZC
	tFz7iA5Kr0Dzo4qbxliQcaEDQaLB5btCUR9rDl/c0TXyXOTk+1Jfpt49zeZMMe700dYYA3IX1KN47
	NCtFPvyjT33c646gWPIsN0YeaFuD5FpHcJxHumrThm1clIk5x3zdfNmMpNlD+Oum+05/rfbLe4x2u
	Oees5bxYmHqPoT7BuzBLU754qlyUZKxyZwBFB32dkjpT4fGPduFTnZgAkNuh3nPOazcMCfXyQxk+g
	nCLkPQfCZ2gVELXKNz5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIln-00000000I08-3UHE;
	Thu, 31 Dec 2026 16:12:51 +0000
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIlf-00000000Hw8-0v3N
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 16:12:44 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-8654be80da9so6196297a34.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 08:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733562; x=1799338362; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=JTtRc++gEUsSqSCDc7hxtJaLzL1CSDhHFc+CJar0ca8dNzcWS0z3jxT95yKzLIuA7S
         hn8KOlnh9NZUTagGaGDcGp/ExX1N+8GZQhEPxB2VyCWzFNgJJPnX1LeP1mRX5HwrZNx3
         pkohXnc+Wf4L+C8TU/yXdB1UvmdNqdFnpoLLTDGTQX1DrIhiERBEBmSW66ZJfZ+KWPdT
         BFdKucuGlMcrUwu+TbX9+rWbafXtIAR67wsMTqdTmBL2hjj/vLoZ9Wpc1q/6wDEWqrNZ
         EhBXGknUNKGyGzeYWhWrQIYk5GedtI9gSlMeCAKAPGH1Ii3BEma0P7XmbeAkpzENGXip
         d26A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733562; x=1799338362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=Ea1qKHBq6yyO7oUy+5Oj7RRwxK0gmZKj5N0uthI9v/K9mSBcGeNMoqdzviUB3S1y3i
         AzfrUxYeaAl0qjSfIcqeHGJfnZ1sK+ClcPHkmuC89/tpYeUptoOjzYST7ZYIcmqkZ+7R
         g01FNxMcmwtoMzQybZeQC4Fn1hcU3yKJCh3xa3n6b2grDFM/Wjp4tZO2ua7Hg+nqSxxD
         MtszUvjRvn4WuZipoFrM2LoVF6MQxe/lz5vdnkAhtW5/VqeLoS7wHRl68Sxrp8EN34L6
         FlJJdFVL9lz3PdPXl+L3z3UP6S79Pfb6Lw5jObyhEgAYTWr5HRJEln5wlm3ENn9HA7xP
         VaZw==
X-Forwarded-Encrypted: i=1; AL+hErFs1S6ThVhpEfyLfmk52fWnte/ZXWo1JJ64kzxh5soQdUUqb0s2XtTACYvqjQeRlXWdIpL97330cis3SuQAF8Tk@lists.infradead.org
X-Gm-Message-State: AB4q+uG6UYq5iQTBC5fGP9wg0lxMP/D51qYA0RHU7SWwye5Zm3VRHwYF
	PsY/MPdMK5aZABEko3HjCt/Zsz7wOc9VXRD4G8oXREd9//3dpBMGMtwD
X-Gm-Gg: AZFdTZfRlobZhYQIYu2V9m15KVW/TIOEKvphnGOz+mC0vOrxIbIUrs7qxx3cQt+Xmhl
	6b6JezcVm6pExfHY4AFDwmJTpk/NyIrDXQ2kUWOQ0uRTffeVdBhnPMC1n1hhQxy3lFqK8GxXVZT
	M8tHiKTHBxD+1SPwUcHzaQxMe2Edq08NtZqCQTVDr1awSvdjaCCrHE//z8Haw6bZ9eHzibsMXT2
	UHVulsPK9EPTUR5nu53mUZ4BTC3tZ+N/p7AZIo/SvfADFzB6m0xIDA1tEagQK9cw5Fgrt4GrJVQ
	mkFBKeJwrLGzL3tT0Q6ydNYAJq06jqcM+cmFCwTqbWmL13k9ErHlDFnd5LRkDVCOkazPvZcABey
	hT3FFETnhoxe4CHpfHDwQYlZ1hEgChw9ju9mhQiZyKWGvsQds8NSXYNvMsKHPFfWvfcXxlhqeBe
	9pRRwOo8ohavHaQZScpwJzBOHc1DYCKUeJBhTHYEshQn1dT+Am4V2U4MZpal5xIVlHKDZ3qKw5B
	hH2mLNqsy+3wDuCguR2BUkyCejJnbIhDkdEZnke7TQnOP2marrU10FH3yuE3FF5UiM+Xwgcg/42
	V4NSB7gOGi5/uUGgG/YrJ2FzhilTxnKO1WK/NVwLrhANcFvNWXRJRRbRscqKPk/j1K9ZJYo47d4
	yIQgoMv1IENXPnI1sYytaNo2DAZ7sBtuy2xL9K3UW5mwZKhcnMj4fS0PJrELgvY/kci2M7ptGIJ
	0VVpXQG03Ls0aMQquEuseSV59VgKV7PeYbiYN9H25C2TnGf2yVduiy3/dfLISLFqJvltNsHk+mk
	+6P
X-Received: by 2002:a05:6830:25c4:b0:864:4b5d:8a79 with SMTP id 46e09a7af769-86684021a89mr25429146a34.18.1798733562103;
        Thu, 31 Dec 2026 08:12:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:32 -0700
Subject: [PATCH v7 3/8] dmaengine: sun4i: keep active byte count out of
 queued residue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-3-3f2a538ef0fa@gmail.com>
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
X-CRM114-CacheID: sfid-20261231_081243_266716_D9213630 
X-CRM114-Status: GOOD (  14.08  )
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

When a second transfer is queued on a virtual channel, querying its
residue can include the remaining byte count of the transfer already
running on the physical channel. That hardware count does not belong to
the queued cookie, so the reported residue can be wrong. The physical
channel pointer is also sampled before taking the virtual channel lock,
racing with completion and termination.

Read the physical channel pointer under the virtual channel lock and
use its byte count only when the queried descriptor's first promise is
the promise currently running. A queued descriptor then reports its
full remaining length.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 776b3951ea1c..94f17ad15ba6 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -1047,7 +1047,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	struct virt_dma_desc *vd;
@@ -1075,7 +1075,8 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	 */
 	promise = list_first_entry_or_null(&contract->demands,
 					   struct sun4i_dma_promise, list);
-	if (promise && pchan) {
+	pchan = vchan->pchan;
+	if (promise && pchan && promise == vchan->processing) {
 		bytes -= promise->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);

-- 
2.53.0


