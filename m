Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AF6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 21:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JRAP3fMc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dycqcfEd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=; b=JRAP3fMcPc4sd6
	tcDTWMeLz2WSI54XqlvpEnf2n9dsSNdoF7SgOlPzAUHDDEggvaCP/7jNNyHJIHKGxkeIb0QS3Ko02
	HV/ldavKICNDOh+U0SAA+0iNvvKf+qMlNyVmNvmR0RcjnFSnIgp9jQg5gYaaLu5kI2VMq0SEptL/u
	pp5F6ID2kL1fZSmu3gf5jWHp+FK/OXOcNA77oprR9wBkcWEfffAfE/fxzXGRn7gxUF1gvK4og6I0o
	te18jNd8zn5t/ByLBjEQEmPaZJkdGAqkGDAtmlCR51AzF4ZBKgLlIZXKp/t5DRMsddqxb8vCShJUT
	3yqUGxey25Qw3dLCXs3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqm-00000002s9k-1GI8;
	Mon, 28 Dec 2026 21:01:48 +0000
Received: from mail-oo1-xc2a.google.com ([2607:f8b0:4864:20::c2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqV-00000002s4n-1ozB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 21:01:32 +0000
Received: by mail-oo1-xc2a.google.com with SMTP id 006d021491bc7-71d6627acb3so3329418eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 13:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491690; x=1799096490; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=dycqcfEd04dlUMixjHGjV2+iWcY+leEI2O7Vi3AN1uNiHymEoOSNBZX9i/NhwxS0nE
         XI47tacsIjHW/7LW2gXjcamuGSXYURdCU2AVlmQR0m9LvDkmnf2omxdn0AMcnPmhWfn4
         CTyB/SjRI7ZIfSnapxg5i3Lk8yjthbbOzRAya17007GtM9ZGP90EGFtD65npYdx8XDjs
         pYvrEfvmLfwikrii41Vwo5rPCI0K00WPU/4FhChNf/ICKaW7bNQ8AchyItU2w7gdp7AU
         SS/VEQpOmbahSXZYGIbJFMj+Suk54BavB2/N+AFNR25RCLUV6rbIfKCh9zEHYnXErIdT
         PbMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491690; x=1799096490;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=ZL3I8FNCTS2nzhOYWXc4W3kfHEPYOvpE2CnYOOwtdBW2N2e+4/TrwTWaD3tFZo6Hjn
         MumwQAuvGdSRyi9Nr1KgkqQtLI+OCbua4F7QLhDygY/kRuBY6YIUb4VVo7Hh2zKpYnk2
         u/FIXiNHhaDqYRbdqIT86yO/qG1m0P3hlPAraUIMXwLnWCuRHBillxQAcV9b9E95t/r1
         N0e0EcTtdHcuPCGLI+N2+k0HJNz9F6dkqHPNAPoNlZlC4f64b0//oBBDWVcRa/ECgwNk
         LnsMLeZcaCWSLg9BBr8cVh8JUD71tOrEOH2BC2wDLK3pctaUjo7oHgtOcz7GiE03dU44
         CrJQ==
X-Forwarded-Encrypted: i=1; AL+hErGkdNlTPfGVQ2iuHd8KH0kpWZW6jCBR45leOOKj436kzF2PxHdh0tzn/LupCZiJ9LMRlwH0wsL7dU4WqUQeT3VM@lists.infradead.org
X-Gm-Message-State: AB4q+uFrfmR3FwYwY/XnCSjDtBmMZyZImuUC9B45ldZYcd7JXXjlX2iI
	Ns1zP5JTAHdyTGJiW+iAd80LpHy6KA5bCJQUj5TaIw5GYD5+jwMjSubGnDX4fw==
X-Gm-Gg: AZFdTZfSAqZXYNjacZ9G0+vTl4mAZzF/zsXL/3KALIvxyTZ1tOT6ixYKrUKhTi/GcIs
	c8raiwL4MTxOprwUcnVZWnmGja2vRwf9xNfk1QCH9XqLlvyfd3VY9DkyAQJkeszg/ypFj8GGp/t
	u8NkHHnJWYiAXANNrNYiz39ApkDkps2XvR/RXQi8VbZNptY266aslyDztKo2tpo3ibg0+lyJmVl
	+xfpgcF1Oon6Qh3HSScFqGhZYjBuV4XOvdzTYeYprR0XvRqTXZzBN0l/5xJaGuWPfGYL9tzksWC
	3yfqh+YiJqTOIXirgYemt5RkfrYIKnaBIY8nHk4Ugdeh0KtW0uLDZSwZJbi/jnhPt3oU6+BpHww
	4ha2bq8QIMFt/D6o81m5T4xZfYXUMH7gCP1HKBDAG8o17kt4k8j7TO5VFfTRoX0kXIA1BPxsXaJ
	RuaUeRVflUozCtouJwmqKZ0lXIv+Afgd3ZesYQ886/k7/fVMpE6PXBCKgu6nCxOPUf1I4qmEa5m
	cJSrYvmstvyWPnr/r7hODSkwqmncUQRY7LsfSy8+omn3NhNAWl8Sxt5KR8xv3EfqK1R0VVwJEAZ
	JGVZI4zj/xCHm97TDkt9iMfa7xBHt1kvxBSPgEOM0+w4NjZvaoc2QQQ088zHdQt9yHo39TbZdKg
	2/sGp9fZQgG9BiIL4P9aB97C1vMyt+RGkvcgyxL9JfvxS2ItpaJp0kJIQFP3T6e3e5lhEc8q7uV
	3bSGCmg6x7LboHn+jUOz1qGql3qxkhrzH3+HRLLhHxQmiwOBM86+gHWuDqEkH/K1WKIt/Fqw8Bo
	DSW
X-Received: by 2002:a05:6820:f04:b0:71a:e389:925d with SMTP id 006d021491bc7-73ac7e903dcmr15722003eaf.74.1798491690157;
        Mon, 28 Dec 2026 13:01:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:00 -0700
Subject: [PATCH v6 4/8] dmaengine: sun4i: cache cyclic residue outside the
 channel lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-4-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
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
X-CRM114-CacheID: sfid-20261228_130131_495533_24807FA0 
X-CRM114-Status: GOOD (  19.19  )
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


