Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB88606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eqz876bh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApR2mV+w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=; b=Eqz876bh2kSppK
	+lJOgZV+1M56Wq43bHeP5REJwxieMs8HdaSoOrSSS29WSj0G5LbxbCVu/OrT18MP2i3+aHbt+3kK+
	WBIiKGZ7p0s84ebg8GNvueoX9Ub0x/XIw+sJlQsFddnYcX2mk+Lf/Kmyom108VVP8qKqS4AfOmVBB
	uc5dMu1xFcNIaikSBc3domMTYswAtNvM7InkRxuf9KFCndwQoFy6ONZ1e1G3myevpTeN15BG4GngC
	jU1uwJnA8ZkBxH0Efe6wsbQxWYPrWt3DSKxsBfn7s+ScyDgya9ct6ty5h37iX34Koa2MiNETHrmaT
	CmmIP4yqtQLwA7ilSpcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomw-00000004GmU-1oNR;
	Sat, 19 Dec 2026 07:23:30 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomo-00000004Ghr-2wCp
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:23:24 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-843cf077f10so2522462a34.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 23:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665001; x=1798269801; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=ApR2mV+wAbHPYaGL5m32tmREIOEqj2YaTFQ2tBM/rDoT98PgTtGsUIILEM5dGu8pTL
         X8kcDNGr2Nn8R7GB2Dhgf04caRE8O+EzPSGYAmvudJ0Yi6l9TrYBUWzwYAdcUVqjHw8N
         SZcoN9Cv2APbTRQHH35ZlzXB6EgGLTycl0QK9WO9h3IGOmQj2y4Z1G9S9ODVfLT0gqnE
         4/OslzcUaDm//ugRIRZA4RMM6RREdWzQzJI2xdx37LQDoPPnmUc1cECBPw302J6O4Jxh
         7a3PrCw6PvxiBwzkliRsxBaAAogODqOYOnIFfYaTE7EE5RRqi8d6/ecKinTDIVdXTYlH
         2a2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665001; x=1798269801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=joOHs9ryxpVu82VnVjUwr49cDjawHpNMnh+XlJyfle8EFuMT3QTDqhW4kOFgLRdlZ4
         mmVGVh9lWdAMiKrL+Kp44YgfbIo3t8+Vh6tRzCYCiFbB+Sk6qP+E459PJSpRpfjsZC0z
         AuA0+dIkENtzdfTUGQhZi0MXpdJgQ0kVhYRw4743CMbQjDKZ4hoaWIGzKIWqMWOwxBm3
         QTB2m9e8R1lO3kwUwH6VQtKppf1hAl4AJjM7Rg0gRwPRCX/Gkt3LpZo9Kaz6nbhxR9o2
         P8IYTg1Id2Aex2S0g5+7/o5l5IfiHbBwrzdGOw+paWucVxcWS3pvj0ZwCoBduUrjOtW1
         HVQQ==
X-Forwarded-Encrypted: i=1; AL+hErEH6JC3UocW38gs1CtZjfFmZcYs8oAcoVyOKfCAtLjicNTfaOj4CHz6njH8bfG0KFVtQnhX7ZQLw6PSasEBTqbj@lists.infradead.org
X-Gm-Message-State: AB4q+uF2P1qjbgwYTYIpVO4tb1cAK/PZO9I9wzltOIxntHylgoWaTyKh
	ngIW87uomZ4B3Va3z42E7J3Q4sczwqaFD559UCwe4VYrLWfxQMbCrF9m
X-Gm-Gg: AZFdTZeCG/BfTsriwugDpBMhlkKxoRtTtuSB6WelvJet9dCMqyZwWV2AJs9B6It5Uto
	amQUHIz4HFCMwNx8pgjNzLjg/jMT5+NVfUdAqyK0YzkQPGiSP1KALbO7HI9cpg6YtKmuknvcHxT
	VuVYnQ6ZSocmPbbE0kyavhdNjXAEZmR3fXXVxXHQwKYwvjB5IcECtY3n6rb+iB73IRWZ2TfNCKP
	RPqL6jcpIY25pYNw4geC0wLT2ZSE0yLTBXbq0hPwcZIY26hpra9vP9DT8DsGxwao7R440nbPBz0
	Earx+s1uN1o/6MLtuLNDDjmK76Lf78UaACJyNIVOoNy45j8z4agoVWlL+2dM8iFg1ztWTac2xy4
	i8ZXZhleDM3bBTw/OlD0FIJY+BmkUusRdp3n6QocmfVTOa9CAYrpKS4bJglc4YjT1n2DGOByh7b
	PM1C2sGZmgstsIA4gn9Ezj59ON/V+QH7w2HAHmS+t+wJi0HCDgighMh/9cZxxktYWOGGRhQAqh7
	QGJmMdOuRBWbOlJbhANDLjpNMDpAyFJdgdf/U4OGoBuYr5mgqKoe3n87W8qbIF4ZNeECNWvkQAy
	NqPm9rpENqHEhSTw8PS4qP8819B1BAWdnkGMzzi7vm+7PWS6t9drR+kk9vZkKXmkl5Y3lauzn5A
	h9caY6l8lMOosQEJLslfLSKa9ZfMEVf69e66nf7+Ix9lYh6+f3OPT2DaRlejW74bUKWXXgTfHYj
	7n+7WTJ4wNHaAwgA9IbP/7LrbFPBlY/vvJeqdkx1kKjIZDx2kTVV5dPRsvpwzg+Yaj0q68AoPe/
	g8=
X-Received: by 2002:a05:6830:43a6:b0:864:acf6:4aa9 with SMTP id 46e09a7af769-8664e5c0030mr367913a34.5.1797665001597;
        Fri, 18 Dec 2026 23:23:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:09 -0700
Subject: [PATCH v5 4/8] dmaengine: sun4i: cache cyclic residue outside the
 channel lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-4-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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
X-CRM114-CacheID: sfid-20261218_232322_908330_756A7D29 
X-CRM114-Status: GOOD (  19.43  )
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


