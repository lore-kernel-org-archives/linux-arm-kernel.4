Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13489606A685
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d8/UMVs+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghvGfZXM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=; b=d8/UMVs+WyGgar
	xUvz/SQ/IU1QxS3zmS4vhOpYImICDSJAVlVHjbmzMTDhVGrekTpA6i0vpZqp0CL4nU8GqLAV63Arm
	fKDmkRzRPFluO6IKSTffgGGrXsNNlsrDm6yex4lhrdylgdWF6nf+sPfg65sv/xQ6j3XyqQu+4Z1J9
	mmjz0n5ZlYPeeOliHDxDPGP7LtE0TOWR272xwTiOZe6CPAa7DsN5wyTAiuxSX9wwXrGXJTqDSsNWT
	TDdgcxJ0rCYLj2nLm+6YK01v8nP5wscY0kdCQAq6wfXIXaTIAKx12zBKREQ8kt3VVtxzmEwhPFwxb
	3zNDkE2armYRz7fyT7JA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3fD-00000002mOh-1RWq;
	Sat, 02 Jan 2027 18:17:11 +0000
Received: from mail-oa1-x29.google.com ([2001:4860:4864:20::29])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3fA-00000002mML-1391
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:17:09 +0000
Received: by mail-oa1-x29.google.com with SMTP id 586e51a60fabf-490d838b425so5513254fac.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913827; x=1799518627; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=ghvGfZXM+T/XMp0p0Kzeo9JTcuiYV2wVUV31hfwqzYPzXpw4nA+64AtQty67SCfqgt
         uPbJFVTMtQx/jfK5n/lHHh8Pg5rCaR9kFjxfFv3yCNS7P1Mu63tD941VRl7rw7haqyMo
         YUYFxeCgpIqNPyWVnoGiZJztb6cQwJV+CbHkLrgyZnhtmCK37eSRX7mVSO/9RRa+CIlI
         cixyJcJYDBDLq9ccS2GAoVDLCtDfJRYyKLInvdFLopMSCUKf5Ufl8AJ6zuY+5SyBx8EM
         19qkzP9v4sQ6jtY24tCj8Lq0me82g8PnDNqjb3SEsdtIA/e7xtgUW4WY4YGwOVSfbbef
         BSRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913827; x=1799518627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=gnsbDnbxsW/lCUUoYzrmdSB1jAhcwh3N1UyGBg20po50CBC1wUOrsoCB6xn/0pQ8Mu
         f/HxaqDFlr+2eQ2qeY8M0lKemKMjGCnKwvMP1Y867x/BtYqTXkvPyTBTXWr93reYY39D
         NEX9vs3si57cusOoPwkuYa+B3Xh90USIOdflFxMzf6NY7/kFDCUB3ArrcK6viX8JKPQX
         HOEQge6tlvPHrzgrBBX+wPxhpK9BYocxwepyrwrkMS7JDCiuNKCAp6KbKfWd2+aHpw0U
         J9PyLwU9yoPEzsXj+IuEO90hn3DWbgl/v8rETY6nKpGxqss8b8MT67p8M0sz8FO2r7Yc
         XpIA==
X-Forwarded-Encrypted: i=1; AL+hErEkozySc4JktLWsjo8PR/a8VZ023p+NeTglRDvPZack6VM7Q7rvqo2TqCLsUOhrRYiDQCYoFJbLSgI4GX7621V/@lists.infradead.org
X-Gm-Message-State: AB4q+uFELx+XhtmvWT49nods2OBb3zxTflG/a9vLPVDO4ddRb7qNCRWS
	ADSMoArzrGNpXTq5TDir4bj1oJFq9AvGx/8RTp3lzKaHVjMgCAiuEKwi/mQ9zA==
X-Gm-Gg: AZFdTZdAnsXS/XfOFoif3gTUr/KfMbMy7cp6yU9ujBlZrA4wYtqWfZ33y3e6vGzk7EO
	Eq8/Oxr92IEBOBGoB73sMYbSQ14rT9eIsu/p6f4RcAIRpUUEwZl1PQXs3ZZXOeVQ6eCnDgIw2IH
	9L9YrRHkTbQ6xpmsxP8MPAdL19dGa/jybQYuHqcIylpIHQUiYzPWgMTDk/SDXY1ocHlHVeBBxoA
	Ur3hPO7d+/M/n4m2P81pOVvY/Etw+x1bqtxuuVOkzoBVwXqCiKt9Nhf6GwlkSFgA347oHS5EUu/
	Tg2d1OhZjXKyxIzKsLC/LvMExma3MMgd/o9JkmzynMUKcD29IxQbIVMY2OymavtsLJrqgjI86iX
	OxfV6Z6NXwGEIxMeKXxuo9apdNGkcEgGS76pUlOY801gYo1gu8/9wDmwbEkGwcq/I+WCLbyGghp
	shqC0U2XoEdM/oD1ww4y1DTrxzW2u+E/NUqvwSp86aj2xS50t1DGrvAw4DTQQcMCk5iRYRXpK85
	J5Ios4ppeyaX4gpB1uyViiaYZDmdyF6Y63N+VRkxqCDmrXiRD9v70bnXraNdFwZml0CLORpXqmW
	/KCorR57kWkBPXG5UKnGkzcOK/p63CnpskvWJ4QQ2yLYf/tknpGKHKwV1MYeaF3wyGOFOA8lCsZ
	mrPeRZ4vkdEu2L7rdLdX7QCevT+0LYHs/WATcKrmzn045c3v2XDs2Xe4QJ2r6aviIAiAc8cyvmM
	acZSArt18Y+9UahPYrOpYQRGc7WA8V/o61AHq+cAZADdXsk82GcLPRquGDlKpnjBMKHLz4uZwzK
	8gsFU0pRTlKskRmWQhQgfBh
X-Received: by 2002:a05:6870:21e6:b0:491:2ed8:3505 with SMTP id 586e51a60fabf-51a6ce532bamr30224782fac.0.1798913827056;
        Sat, 02 Jan 2027 10:17:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:48 -0700
Subject: [PATCH v8 4/8] dmaengine: sun4i: cache cyclic residue outside the
 channel lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-4-cb3b152491ad@gmail.com>
References: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
In-Reply-To: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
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
X-CRM114-CacheID: sfid-20270102_101708_300940_63BCAE8C 
X-CRM114-Status: GOOD (  20.10  )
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

When an audio client queries the position of a cyclic transfer,
tx_status() walks the remaining promises under the virtual channel
lock. The end-transfer interrupt handler needs the same lock to
program the next transfer, so a longer list can delay the restart.
The next patch extends this locking to half-transfer interrupts.

Cache the number of bytes from the start of each promise to the end
of the buffer when preparing the cyclic descriptor. In tx_status(),
use the first remaining promise's cached count, substituting the
hardware byte count for its full length only if it is active. This
avoids the list walk and accounts for a short final promise.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 94f17ad15ba6..390d9943434c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -206,6 +206,8 @@ struct sun4i_dma_promise {
 	dma_addr_t			src;
 	dma_addr_t			dst;
 	size_t				len;
+	/* Bytes from the start of this promise to the end of the buffer. */
+	size_t				cyclic_residue;
 	struct list_head		list;
 };
 
@@ -860,6 +862,7 @@ sun4i_dma_prep_dma_cyclic(struct dma_chan *chan, dma_addr_t buf, size_t len,
 			return NULL;
 		}
 		promise->cfg |= endpoints;
+		promise->cyclic_residue = len - offset;
 
 		/* Then add it to the contract */
 		list_add_tail(&promise->list, &contract->demands);
@@ -1049,7 +1052,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
 	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
-	struct sun4i_dma_promise *promise;
+	struct sun4i_dma_promise *first, *promise;
 	struct virt_dma_desc *vd;
 	unsigned long flags;
 	enum dma_status ret;
@@ -1065,19 +1068,22 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 		goto exit;
 	contract = to_sun4i_dma_contract(vd);
 
-	list_for_each_entry(promise, &contract->demands, list)
-		bytes += promise->len;
+	first = list_first_entry_or_null(&contract->demands,
+					 struct sun4i_dma_promise, list);
+	if (!first)
+		goto exit;
 
-	/*
-	 * The hardware is configured to return the remaining byte
-	 * quantity. If possible, replace the first listed element's
-	 * full size with the actual remaining amount
-	 */
-	promise = list_first_entry_or_null(&contract->demands,
-					   struct sun4i_dma_promise, list);
+	if (contract->is_cyclic) {
+		bytes = first->cyclic_residue;
+	} else {
+		list_for_each_entry(promise, &contract->demands, list)
+			bytes += promise->len;
+	}
+
+	/* The hardware byte count belongs only to the active promise. */
 	pchan = vchan->pchan;
-	if (promise && pchan && promise == vchan->processing) {
-		bytes -= promise->len;
+	if (pchan && first == vchan->processing) {
+		bytes -= first->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);
 		else

-- 
2.53.0


