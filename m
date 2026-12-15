Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E3C606A324
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JSak4vr5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btSDJX/k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=; b=JSak4vr5RRcvKs
	uqeCsOW79K1JdRnA2zbeMMMqFBj7pNm7P1bFYKx7TFzWzPBBwEldDw5AG3XfYRTefcR1jc5utDMJk
	qL9epraYypKDfEkS3lWGsjD3J4I/mQ7XguKwLnPLgc9eBTF1xa/cDG9PGlv+avhSuUaExKrVpvEH0
	cK7739qSBeu5p4RNqFa1ZoRVjDipcC9NTAkmXNZaHPjCE/ZCBrolwPHbMeWrv5EeaeisAz37Af6mK
	4r+FnfKBIauewYX8UDT5AiX6L3qWtlrRL+BjM91HSxWGHzjbIn7wu4HlP5F+8jNrnJg/uR+cIazpG
	K4E1vL0BZ/5V4Xc3Jq9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbRB-0000000BlwJ-0u0C;
	Tue, 15 Dec 2026 22:56:01 +0000
Received: from mail-oi1-x233.google.com ([2607:f8b0:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbR5-0000000Blsx-3IlK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:55:57 +0000
Received: by mail-oi1-x233.google.com with SMTP id 5614622812f47-53ec92375d2so846443b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375355; x=1797980155; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=btSDJX/k27b71khP6jHfl4vhpyacsDpYm97LEAOJ8PU/dEkDomn2VeapbPiMywzpCd
         jBV/YNO1l9b35mkyd7Zj8OMUrrqYe1Y/eHGR4x/lowqvS1hj0y479UmLNKLo5rSs9f/J
         Qyvxc5SxiF1A1Nfo1j5TV/Bt6B0+85IQBfCr7wXM+nprO/jV4JiR7Ifg6iZCXmSIxTAU
         gXyJoIuEYhwDy0ibigOCGFFWoFkCURFvYRjaWkmUR7wDQunBTq/bcBi13sElWe30s9MB
         9+YufX3QtMHDJc6/TTh2GXC5hMrI2nNNNp6T98EEVf9cd7EgE8wnYpRhg+0IEij4/jTr
         eq7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375355; x=1797980155;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=nRZyCZ5sCzrj+kRyjUyRGMn0s3MWG/7p6u47a2CXMBg0QLQlQvEpePBS5hWd++QfFW
         9Vn6cBt9yyz9P8gKRq7JNKyfZsfLAbWvGOC8i9V/AA0CECMn2U6jwjP0xOcO+MUkIlRZ
         vh8QQh5BFEGtm8X59pOYzTp+I2wBFKILKn2Ow+V5Y3xonBQWbx4GrZNb3bPVvDQqcadZ
         cfzYtvb4Kuj8lg9DXd9niCZKVWcivydLEp5t5baNhMCn3f8mH83gonLFKnllZst4K5Tt
         mpT9O5OuvTeEDndFzWux8DjcBjKT3btcToDhOMvxz/t41kz64YnQcBsaQXncdOLRdYBz
         F7xw==
X-Forwarded-Encrypted: i=1; AL+hErGvje34i8JYcPEOuRd1cwmknsB9NfeP7+vAaXSvvSBLcVt3A6Ua4psVHMdIGiOl9EZWwUwJ3lUKK4Sq+V6cSdi1@lists.infradead.org
X-Gm-Message-State: AB4q+uFwDuBglXBDYimo4PFVbodvjt2atBOjdM9X8fXCt6zuxYFNAhjO
	yQcB+ws0u+VGNhGHkWaoEEyyvnmjgqmqEmk8I5fPh4Q8E8AgjuEhzQtJ
X-Gm-Gg: AZFdTZdvM8YJxLslFK2R1zPrejhLasCbRPsFNbaPEuZKhtg7xr9jod3e6n+CUIDu16m
	W7H7g4IpGmQ0TDBNjU4g+HjJIsakH3UHuZnVXB3vZDSo1oKhhGa0KtSlLDxcSC7pYXLuZ3Eq/xr
	jaifOUmRq35P7ps1te7R5ucKlZxqZ3WXEOq2LAxNT324oQu47sssvu5/fXLo7VUDTbWsNNraF0d
	zsJnxc1QmWP+8OqKAdJKQ+ZvegShCKQzCqyfRrcHHQBXm47srwgQOFzhgoP7eFZVW0dZR20uVZq
	gCRqJdawFsS1lsqzK1H5Dmh1z4czBLcUetYLjadkudzFRqOVbK8pN87N14Sl2kHmC+td6tvT0gL
	2zpp4KHnzMRk7maFKtp+0qR4sk0bpRXR/0DCnLBEVC8aZZAqMN0scINmqMXvmJxTa9jmu+ime5M
	i0T9GYigS1w3+4b5buiv1AcVFskmDzjtEwV6DEcZ1D63iXwAmhEd5PfLvA3FsIgsQd3jKQ/rsz3
	8k1ljayruJW+qJC/xkJG7deS6trn8LJoPZHNCEOuxY/G5FSp9/RLrDkK3Ygnr4Tgf++p6Ssjgz2
	BW1BOjOBeqhlYGv4ypG0vRiw2dcRovJ1TFF98el2PBk+AVVFOgNsYz6Jf179shSPKOa5rG/7Iex
	Y7P2Ba2QbLBNHdMrxs3AhN5gIcLhpVUF4AljT/KS7q9Udgq8oJ7826SMXgh8t0GASy0g9776I34
	lDVyfVqXaXdyVzx3EX1bfFlNJnImPwggWZE/FXvsC1ZBCz7K+020Xz7C3eVojWVF6558txqhaxV
	WnwhQ==
X-Received: by 2002:a05:6808:1984:b0:571:dd6a:378f with SMTP id 5614622812f47-581f22887eemr1110881b6e.62.1797375354643;
        Tue, 15 Dec 2026 14:55:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:43 -0700
Subject: [PATCH v4 4/8] dmaengine: sun4i: cache cyclic residue outside the
 channel lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-4-e71a5e5a8994@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_145555_864367_E70CBDDA 
X-CRM114-Status: GOOD (  19.86  )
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


