Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84795606A684
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 16:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PmyNF4cT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjAs5VPt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=; b=PmyNF4cT3zRv4e
	CFCh6d/xTqDxV/S0RVRFUuxRELW5T/Sx4Gnco19z60hy/gqyuqPQ1YAkF91SQrb9ROEDb49MZ3A3U
	JFLH5ALdFKrDQEkSBU6RZmMFogEt52gl02plyduirv0w3nk98CtZRxIRywNXLUWiLqTQxk3e2RhPh
	INmhB77JCHAe008YSoQy/BVJgmu1UST5aMVZva+HSNlCWxgbUweqv0LG4R3S+WOznN2G0fv1Y0BiR
	5DHF6Vj9PvfXi1+qe9XtXDoGSVrN5GDJ5MS3uJ7Jnxj7jogCHNa7LrbV5XJcJK9hpHsqyj0ZBAL4L
	z07t/3onwdbDgGECq8ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIln-00000000I0W-43CV;
	Thu, 31 Dec 2026 16:12:51 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIlg-00000000HwT-06DG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 16:12:45 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-8665653f0b6so5827752a34.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 08:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733563; x=1799338363; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=mjAs5VPtl5n4fpuTYnG4/kdLkPcRGYvEDtR0itnNJuNvtMAdNgMcnCI5+hVl4VZuQZ
         tUIXmcGzP1nIKiVkZOUK6n3MIAIYlRY0vyfd/zy6e5+eolLfNzQJg0EXIYwpizhQONuq
         7Go5HO5VjBZ7Iseh86Qwc0YO9jlfWTTGbg2hMD1MV5nJASbzlRgEw61gWnimpDTlKXmp
         oehnJ+GgSJADeSiTQs/4CP0m4CCqYAQsAo4gFyt6I1g0d0W1JHHus63doeLjqFJao/7D
         q25+B1KzjvNnLdyh8UuIikX+V3QIIL/N6PipkPSmw/g7hAHEpfqfnl+VqFRUeDePD/W5
         xtXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733563; x=1799338363;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=ipzP6qJbgfZjiYiyC2lZgRKr+Fcm06tTV9oc5L65pne3UofkRww7Jbi6Ys33P95eFk
         bGlUzpseO3r3KmHfDEJQH+QjfuDSnAvFxNnGX0Py6lk0BDCAdtb2e5dh6b/WiLzC2dSi
         WsNeEj4ZZoWzVXvpzTjt+smwwJut0354dI279tLs0XaiFLL/XWgHYgpm7QCMfTuVrHaI
         n5OlzYR0OyuE1Bmb3i34gxSQOecE6WEUJ5oqQECbTpih15EwaMomt+VGCBIWj9F5phJR
         C7WPq3xp7aChgCLQ74n6z8QTw84xgS7oOIASQtG0+k6U2V3p8k7RKE1+mxmB9sEZhdUx
         wAzg==
X-Forwarded-Encrypted: i=1; AL+hErGWsh5s2hoav23YlY4X6EmcMIDtxVPnvAMORbBzeH4O49isd87B7rl5yIq0vfsJNoviPOG/YtwAXCglJl2PqzTs@lists.infradead.org
X-Gm-Message-State: AB4q+uHhh7jAOGYF430aGqMVAQn5/ngpiOsJYCEcPpGyBkzwVD5AmQ5S
	EkuweCn7b+8TmSMnffuiyY5nOA/gTiPcONC9SNWBObmbfIU+MvX3pRH5
X-Gm-Gg: AZFdTZe+URUe8MRWiV8l1OlPUcATkvcPdUS7gcaErbYRKS0u9EHE57F3Lf9i2D4hHmJ
	Ejgh0Z1wAnzPzFJKOUteaSnXYZi6HxsjAkROMpcMUDywRbiZM2MvvVKU/CjSXIxg/RV8cRW2tjw
	/ukKm9azvY5Rgz6wv2pINZ5Q4KVxujoZa6h5yQv8CIgrkECDEtxiCRMK+R77YJxGAqaClntWFfM
	5arQZbnCTS1mCrrsLc3C4j32rqyAvprjzLuRasCxj/8u5ru08DPnN9Llp+A3qk31g/+DH16b5wP
	MAtCy62AZdof83cg/P0bh+Qj0vFZoQSI/VrqhatwCHnNMx1uHK6eU/Oyw7/uvsPzVUDXXpSpMkO
	g70j0jibP2XlxUrHuwljNtyB8RIOHdebFVMJH/zx/T9ZBXzml0WZXIX8McAz/r2dDpdV2fi38QE
	G+QIqZQ5DddrcLeYJgsu5sDmiotmO7jMeqiCrG/32MjAVvAXWgrNSivxFi1E4a+BBcdORNfKxEX
	9xQOX2GZj9aafDP1ZZ8Rbye1JdPHzaZHO0mhym0pDdl9YWsdA8u6oWBQ/DJTEE6JnnoL18kABM/
	FKrQJfN5+JoPjtASr+XyoE40NtEwegtYI1inIK12k+nrlpVbg4F5b/yy8iESzHggTpKageRaXbj
	71RP091TRWV9tH/cl+Mw+VRqIDFjT1jJtzJ/clxZttRNqRDRvF8lnnXP4WIgKj9wwo6HLn1UmXl
	p2Eu/jTCKLHpW3Nd8zsa3kBpboHo7bmCuCXYDBNsqWaVN7rgObFDTyxp7r2jc36577t14LAgdae
	x14Np0khf0KGcnOKyESQ3FInCE=
X-Received: by 2002:a05:6830:2706:b0:862:c089:d895 with SMTP id 46e09a7af769-86683d73d24mr26787951a34.0.1798733562890;
        Thu, 31 Dec 2026 08:12:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:33 -0700
Subject: [PATCH v7 4/8] dmaengine: sun4i: cache cyclic residue outside the
 channel lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-4-3f2a538ef0fa@gmail.com>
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
X-CRM114-CacheID: sfid-20261231_081244_073235_123289E7 
X-CRM114-Status: GOOD (  18.89  )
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


