Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49ACC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fC0L8ajb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HsB/oNkQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qIMsBn8uzfqfPhiQF1gO9oHxfSZTZy+gHZf/odFEo/c=; b=fC0L8ajbL3QHwj
	1FucUpgWhGRjZTLYHfKJcX8L4ycCyYNIBcITEw7bKSLP0FDpURmKvGs8UJf7XlY4qvnZXoP3qNwtN
	x1TiycA2TStQ8MzFoMIWikmBzbLVuYqAfpoNInEoPuB8715edCCYXf6Aw4iPmBVftxF0LY30/8jqD
	7lZrTDAYFQi6+jCd0lWkQXzYQs7S6p874LcNVfQdUfca08MJrJu+02fKdlRCK34SOH9lN5dUQK5Mh
	wAHNSgyFvVqQlSg+k+MKZBSlPCnuG5LFdgkeO7GSyo6b/pNphDw+Rh06KSG42SZFCjRpBboyTPVZn
	cYjTN3MDLbZjs38Jiqqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpK-0000000BPtQ-1olu;
	Tue, 15 Dec 2026 19:04:42 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpH-0000000BPs9-0QEO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:04:42 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-8652e4a214bso917205a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361478; x=1797966278; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qIMsBn8uzfqfPhiQF1gO9oHxfSZTZy+gHZf/odFEo/c=;
        b=HsB/oNkQ9ZLBkfPjAMM4gvPfPzIyZSNdjBSUKomBs+u3ifz/MaMI08WJOTdrHZbyld
         GT9tdfnbgy9yfuAY3UWH1GeTiFsRe7zM2ndplxdM0Vhw4eW2IAkCJlM12nQROSAJwidk
         1zcw89UI7glZZsFyTqwtMRDI62Twnlb0MgMj+zDRREW5Di18D0mnOiL4T5Qf5X3u7PkH
         AXka75XHH9VGtQJhQCpTBnM6iunxFWrDJFmysAIZfs/GhR4pJWBZY0FcRryxdD5qdGm4
         wsKf7Ari2sIrs2Kepz3okVrErTvqbisfNUidR+eqsHR0UiDKfELWA4LB+YITcVTRA3YS
         KV7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361478; x=1797966278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qIMsBn8uzfqfPhiQF1gO9oHxfSZTZy+gHZf/odFEo/c=;
        b=l7x++eio2Mg7EizBXIxYqvoOa4TIhRa7yE199UmI8+x7zaym29qw3vOiQYYnXuhgnh
         VnAkPdjHwNXkVi1CpOVL4VQZPERSQv38pA0Lg3qHu3MFeolIr6SSvyaY06u8GuTTinjo
         U37DJip2lJrBWVip9xkrhU5rf9dEVhDkEAg9YvSPfecKcvZyQLKZHrDOCUUSqjYRsaEO
         FanuI9jBFnqN9zy4TWE8r7kPjpO8ZtMyPM4E77bqyyT7K2rgi88VRGOhmW6mYl44GCl/
         /frS0cATP8U1a45md5/vocm2AfQOmRiVntqXjLA2ITmSInDZxNRzje3YLDc5KlyIcsu0
         yb6A==
X-Forwarded-Encrypted: i=1; AL+hErFN2tLe9Dt1oGWueHKF3E2cgmZniYYTKRS669wiCu0hCqd/nl7z66Ko0dBgcXcwVcodqc91l9pf9ceAM2TJO81s@lists.infradead.org
X-Gm-Message-State: AB4q+uG65jZu9DlKrmnigpdibZBfwiZeyXjDDiumZheP6vFtHhS/r2WK
	vGiXZSTXBht2ckWPhVTYbVs33fGWmG78WSh9WbFa6eIfT16EszUGatVZ
X-Gm-Gg: AZFdTZdk1zsVphIpvtqGg2j0mFY4LDYE90PtpsTohxRtlTC5KPtuTPujtdn1Xp4lRfG
	0Y4inJijh9zvV7D0rraiPko6A4YsAOo82ZULsAsc4ZkrKn5t5XdxuFrYHe4eM3BYjx1sWvPozQb
	23qJ90SDmQgkOZTP6K+yNEgTtaA0Q2IzaAXn7mKiUpggoLOqw+1/6ZzkjBoRLpzqu/7o9MBQgUG
	55PPS4mTZzQi0BhsJRZqnk2xvdJL5N0J1L+iaZ6mhHB8kHpAZj/kPVd0k9M5LGfp+6GXb2wz/p1
	fxVuSkdYVsV8kjw0oBEwD1S2J+K6aF0n8zoNW0iK+Yb5WR2H0z6lRYY5k35s3r/zS6xWp+r/g/K
	dfTxei4AeIJx5L8VQv9d9TKCA+RHcMs4xrt5655XhWxxCZ8jGeW8dq8yNBuHD0JrOCaAAjYX63+
	Ukm/a2Yc+xi4JWJRZbTS5MXPmkZGQs8qcR0dvV/tVe3OUTfTmxF0/JgKbm8ceMA4oWV2ty+/FSG
	zVoQohme0b/iKGXvxH6TKAmnbwh2LguDrbhnFvyf66WjxELe0r7r9KN+x+sKi9v/xDrtOj4krEU
	G/Fv9FmCbFyYLakKD94Q7bb/DXdVCcZoyzG+bsZbIk5AT2PogJiyyyWzR0BDT4xEqOpRz0brbmK
	ZmiQuBh5aWux06KMGzqmYQx7Eov8xfaCWfG1BG3NPy0vTjsnnGvmRVdcDT5mMcEfHXruQu1B8Vr
	Tk7HMkoa8Iye0X7YqST0SCRI0mpFTfPih/JRnaVWVXQ/cOxeVd3unJmjokac/OHlXUakvcbGEEf
	6l3
X-Received: by 2002:a05:6830:3103:b0:862:b733:c7ae with SMTP id 46e09a7af769-8654bf4d64cmr2255387a34.29.1797361477908;
        Tue, 15 Dec 2026 11:04:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:29 -0700
Subject: [PATCH net-next v6 1/7] net: stmmac: check RX ring space before
 accounting descriptor errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-1-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_110439_388644_1CA3CAB3 
X-CRM114-Status: GOOD (  13.63  )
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

When the RX ring is short of refilled buffers, polling can count the
same CRC or length error more than once. Both the page-pool and AF_XDP
paths decode the descriptor, updating the counters, before checking
whether advancing the consumer would catch the refill index. If the
check stops the poll, the next poll decodes the same descriptor again.

Check the next index before decoding the descriptor. Keep it after the
AF_XDP refill attempt, and advance the consumer only after DMA has
returned ownership.

Fixes: 0bb05e6adfa9 ("net: stmmac: Prevent NULL deref when RX memory exhausted")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 889e3975fe1c..fe9c50fd1df3 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5771,6 +5771,10 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 			dirty = 0;
 		}
 
+		next_entry = STMMAC_NEXT_ENTRY(entry, priv->dma_conf.dma_rx_size);
+		if (unlikely(next_entry == rx_q->dirty_rx))
+			break;
+
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
@@ -5779,12 +5783,6 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 		if (unlikely(status & dma_own))
 			break;
 
-		/* Prefetch the next RX descriptor */
-		next_entry = STMMAC_NEXT_ENTRY(rx_q->cur_rx,
-					       priv->dma_conf.dma_rx_size);
-		if (unlikely(next_entry == rx_q->dirty_rx))
-			break;
-
 		rx_q->cur_rx = next_entry;
 
 		np = stmmac_get_rx_desc(priv, rx_q, next_entry);
@@ -5974,6 +5972,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		entry = next_entry;
 		buf = &rx_q->buf_pool[entry];
 
+		next_entry = STMMAC_NEXT_ENTRY(entry, priv->dma_conf.dma_rx_size);
+		if (unlikely(next_entry == rx_q->dirty_rx))
+			break;
+
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
@@ -5982,11 +5984,6 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		if (unlikely(status & dma_own))
 			break;
 
-		next_entry = STMMAC_NEXT_ENTRY(rx_q->cur_rx,
-					       priv->dma_conf.dma_rx_size);
-		if (unlikely(next_entry == rx_q->dirty_rx))
-			break;
-
 		rx_q->cur_rx = next_entry;
 
 		np = stmmac_get_rx_desc(priv, rx_q, next_entry);

-- 
2.53.0


