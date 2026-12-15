Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCD1606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l2R9Vlot;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoZrpNvh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=; b=l2R9Vlotv9rCFu
	KJjwR6aDI5Y+IKmyseMh2BLwFLueePo8fvd4daVoOpOnlWU+4wZGFSfJSXshRJi2zzsXhQOWC1tM/
	RDzLfB1iQ5vYkoDzoRGHCo3icipAFw8BqzeM6EDBP4bkZnd/Lazewt6RyU3k8iVDtAK37as3qSIid
	MxTJEFZbUhUgbKUizd+AcDU/5Kg1314gNPYoM4LmkEnnVlOcbRyGAhBr06qX1Sj8RVPRYbbVSpBdO
	33ECOtFf07A2dWWS8tFV7WV4CN8q3dh5mpI4PaSnfusU4xTsoDLJChcV7yIfVIItgW+OFzzHjkldn
	g1efe5JhhdoPtrV3TLSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbRB-0000000Blw5-0Nds;
	Tue, 15 Dec 2026 22:56:01 +0000
Received: from mail-oi1-x235.google.com ([2607:f8b0:4864:20::235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbR4-0000000BlsR-1xLZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:55:55 +0000
Received: by mail-oi1-x235.google.com with SMTP id 5614622812f47-580417d2c44so823786b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375353; x=1797980153; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=MoZrpNvhkNFyGvYNj/xUxvvfSpbRSbeAQhN4I1LvZhiJWuiFLM1j1Kp9nIzYFK5MAs
         /GulmLKAxh7F0Z4cu9DhYO5tGa9WDQbFyTbJKrACaoJ1AruyhjpV9dTNQMnJNiBtprOy
         3xT/zJntdozu0x/E3zIQkMHt93x+kCPkoQ9gaqtZUh3fPfqzL1lY2qtOW/P0BUbgbHtO
         sE5zlfCCycTxlo7hjYnunir53HnsTW6h7bHziFh+CHfIivAjyvWQuk0hKArD41Gto8qW
         yZTvy8q201aX1eqCl10rrO9NGhND6w7pTcX34l0XXoVO/tk0/9kASwdB13VhbXEZI2PW
         NbbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375353; x=1797980153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=xTdLiYOEQnCRR2nW1CbrlWuW+rfxaiKA4viBRhqGpHqCNjfdFDNZ9qcPsQmVkNcdv8
         hEDR2K6yVMl5LadMgqaw6kpWwRu4RfV6bi0oG+GWmMRXym5bndrD/fsD8898ox2EMlYH
         JbI8xSvtdRV9IVEu7mVy8vrZhtm78vWQ9pNI5pPmF6UC3eE/MirOnVw6l6a8aT1lbC4z
         Z2KUiOB8dibMrGpo0xR+BSgBy1SPGf6I3sqE09qXFPziBvFbHAcLfFQv8W5Mi23Iw0ah
         1dZOkZHqVZLFEUQj1dZMHrO8XkG3XFSstDY1T/CK+TRYMuNONMm3kIW5BJGqKmJaR2ba
         6AYw==
X-Forwarded-Encrypted: i=1; AL+hErFtuasOgM0aF+fWcBtLM9owUFKTNElnrdtSSLw476zhsDO8RamCCiXeTJBi3OJ+hwTg2q0R/EX5z6wm9UgiAngf@lists.infradead.org
X-Gm-Message-State: AB4q+uEP68Zd7lgEvcDse5Xfq6LAL8QAyfXp5TrNrAlBAEe427iO9OjA
	ao7IOf3jZxevBNPMqcfojBCyFugjH4SC8KbfwMvILcsPaOOLDzf/e1Az
X-Gm-Gg: AZFdTZdvqCUwjk8JVK2G1ugshBMxuPeNIuVayNnakeiHtZD2XNCsBXV8TWdUp1a/xGV
	j9UIDnGacPvR4RE7tB+GZzeRWm/IPfXO3VSo6SpGp1G+CnzXV2hwJLJGZ6SRgqIPFS5eX4VvwTQ
	UkwzAzPfsyn0xxTVlLBDdsFvH8EenQ1hbtOO4dmVac1bUpxJQezbDuzlMgy0JR9D4TPNiltHTOa
	A6h40NQ3hUvfHrDnsFxcP+ZLoWUvzJd1VKv2wqpBMaxxsViLXMBiQXUp2sdZv7VfPTh06Y+dJ0U
	LEXz4/q87SCPvwZVx/WmbY3727YwWtbs1AbfdanR/up1RcPh1e+PYaG+f0IiZViYjXr+atr1MNc
	ObNPtcI7e6ebRGbM4l2s1VNN0PheZ5JRCz7SQucsjgtkLV1m42NSsHAkmUPC8USNWvJo/XDDDpd
	v7tHFVSzuJt/FVKnjq03zStbD24oW0i5/tTkXtkBzaWyLAsTM2r75TIpelLZ/IjcDspLjQ+ULhX
	8KDdj69oX5kkyzpNss0WgBAKcojnBMzh5Mk24MZYf979vey9VPnLvUiWmMhWfqtRZaFwulvjS2c
	wTIRzyrhMzFWicK5FWi2b9Hlkn3beessAO6Qo5s07r85pzQ9xGdhpOwY+Jz+AWehiogdBVCcMdJ
	56gwRYbhzHxNK1iiWaQ1INz0iXQO6izufAaS9giwiVSKwDWlpkX10J4bsZmRI9MCWHvEodmYcGW
	WIB9Nm7KoWSIGJvmkAbP8UxQ1iumOdULv0vgfha0y2yGDvQ8YqdmnCucPyaSOTkpQnRF7z6l+e7
	JR8
X-Received: by 2002:a05:6808:13d6:b0:4e9:3412:14ac with SMTP id 5614622812f47-582425eae3fmr290055b6e.33.1797375353372;
        Tue, 15 Dec 2026 14:55:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:42 -0700
Subject: [PATCH v4 3/8] dmaengine: sun4i: keep active byte count out of
 queued residue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-3-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_145554_514915_767D5D62 
X-CRM114-Status: GOOD (  15.15  )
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


