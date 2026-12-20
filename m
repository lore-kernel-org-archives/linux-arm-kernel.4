Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1104606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 02:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kQjGGgRW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPQSNk5b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UrasC8AkmSD4fZRD+1wctmVYTcHzVisYKeDrOz19DpQ=; b=kQjGGgRW1nS/N8
	5zHT9XuC/11fI0UVhlnxZjbXWZ9Qj5emJbejn2zxw6UdmZ3sFlwPJLFW42qLHR4olZiGQKA+AXbPq
	a8WDW3gnVM1ePsbR/vVpzDuHU22CfobIe6hZvHqqiWoNqzkDHmwKBTDa8HuJbQVAR93Q4Q6xXIU9D
	YSjB30cGaZMAtKg9kKy33IMgudc8UU1SdFXtHPhOZIZValTw/uULBlovfKkhh49QzagladIA+XdRH
	sa+waT5gB5qaZ2NRZHVboeIw+m20MZK4JPtiI3Ah1I2viwXKXhkhJ/WKXW9oIFThhIk2jBVaV4IAv
	Nvbh8FkrP7fxfo6/Mzeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78q-00000005dXm-2vfR;
	Sun, 20 Dec 2026 02:59:21 +0000
Received: from mail-ot1-x336.google.com ([2607:f8b0:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78g-00000005dUr-00OF
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 02:59:11 +0000
Received: by mail-ot1-x336.google.com with SMTP id 46e09a7af769-86621a2b4b8so1074202a34.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 18:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735549; x=1798340349; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrasC8AkmSD4fZRD+1wctmVYTcHzVisYKeDrOz19DpQ=;
        b=zPQSNk5bKiix9u5O8PfMT6oTymxSwOt0PK3X3WppddcZ5XLhP1zwFt0U5CJlvnDN0X
         G+1/vkqN+aEiiYkZKHQywFjkewdG/OAy9OHersDNwQjzpzhdT9UNY+u1mT5Uj5c4U7nq
         baJzR38h0yOUqWd78VYKFBOjBUg0PyKp6x32XweNEvZMrhSv03T6iJ5dXd75VRAUY9B7
         rM8pLOsOcFSGrzI061adfKx/4tMNDvv6/xxF+ALy9RwUMAjCOw1guItluroVD8eibSxJ
         dv9McMl9xvvDmtPwFIhWUk9qNDaLUTjJwiogZLiw2m8fJwfC/ifbfh9kzslT3cGuC3z8
         U/Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735549; x=1798340349;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UrasC8AkmSD4fZRD+1wctmVYTcHzVisYKeDrOz19DpQ=;
        b=OXIQidvhuQ+zS7OFDl+YcgaVRNl1aEyVl/qKFDfZr0ZvBI+p2gbkNI7RuUtL0L6hVu
         LAJorZsOA9AIH8W0sGP7ozY0SRNPpTx3/tum/Z8+E2L/B4t3VlmG4ozvDlUQtjvWQl03
         1SDqaiHLigvCpwwPewFlVGZXuzltaCWUtnmG+L6BN4k0t+LdOA6f+yKQyiGZcZdGxNbb
         mPWl2ok60gR2JP34Ya6N/jIpnJR5F1shIoOUVOBECWsGF48IclODBsjMI0J/1hH4dXNr
         hWwUoAw6awM3aHJ4iSEVcQIfhNwb3NbBL0hlhtZEaYNPnJgVghg8M46Bwajj7GUUTnNT
         ZajQ==
X-Forwarded-Encrypted: i=1; AL+hErErbcmgQUjV0+EM6d/TN2xL4xTUr0nigRJ0jeObyuFurh3kBfdflbZXYV5n2Wsuw5/9SHsNixGfjVXDmb7P2nIl@lists.infradead.org
X-Gm-Message-State: AB4q+uHHGLMNGegvLBTkqppdGJzYcD5PBg/3UVIawwlnG916BAxXjRzI
	J4wN6McqRaB/2oPH4JI0w0Wq8Z8Vr3OVBC33ljlVl/jsvfWFTUSb0qrX
X-Gm-Gg: AZFdTZebVitAqY2CrBI9uYvleu4PvvP2UYWTTRN5lrhQ+cbp0GqUnshA2DwZoSsrwbB
	n+7qsfHid8+o2z4g9RrFMO+3IRu4yzc1Wwlck+ZeczUhzV59ge5TYO9ZT7HsYAF0F97PoHcjQO3
	Fq57LmSzCHVvMVDeegXYb5+M9qkrnKQ194cw3BqN/90genNLVf9958gZ+sk5fvgI4lCAgwlliZq
	EE6GVJCS6DnNnkqTOfG2M6u3wYqMl+HX2pjRs7Slow/f9ewUx4GRbhFAbnztUpO2XB2wEHENUbj
	+o39zdWcAScuIYtq+SnrSJEJi0GunSmdfjcg9/WNL9vaMpy9U2m2VTmpSGWrxfKUcP82WSXaHmw
	Rm9fGT9Gjyh+KO+P2HYdu4kJhbJc6LQwBmQvQR8D4ul+dmW8zwq2w3ooU7ikn/XMv7U129NSd1y
	A6cPo1Dq3lmRq1/38Hw0Q1SkerNkwQ+z9zsjwG3ZVepmx5o/d+0UnlzrFzRicb6qnzp/TVRaJAU
	2xmYagYtPVtfsJvFShrMmHctZKNd6/QTAnIcLRA9W6A978TARCOGLXfsw5zZJKPD6wS3mhp5iJR
	Aycu+cPny+NwfIk9WfCNEGqoQ6d9PitEmW4nq5rmZxrzAVRAMjMP2cFtJ4A2/85c/HxBZJnTbYK
	aOwf26IkTt3QEzIASBBSyYAqYpRGJQFEPKKN1WlyCB69lG+p6+ISVAAWckBa52x9mmFtw4DJbhC
	fPFPiJrNn+z8A9V5V679FAuDWY8dSV9Vp8huoF1gTYxLPJl9BTLHAxuwCZQvYBtvtOtqgoImtZj
	cVCPHTyXJFMXdjCDRNNBU5C
X-Received: by 2002:a05:6830:6412:b0:844:4959:e856 with SMTP id 46e09a7af769-8664e5c6c51mr2550097a34.11.1797735548901;
        Sat, 19 Dec 2026 18:59:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:58:56 -0700
Subject: [PATCH net-next v7 1/7] net: stmmac: check RX ring space before
 accounting descriptor errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-1-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_185910_064812_CB90C258 
X-CRM114-Status: GOOD (  12.78  )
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
index 951ff618d1a9..fde12a5f0ad7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5768,6 +5768,10 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 			dirty = 0;
 		}
 
+		next_entry = STMMAC_NEXT_ENTRY(entry, priv->dma_conf.dma_rx_size);
+		if (unlikely(next_entry == rx_q->dirty_rx))
+			break;
+
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
@@ -5776,12 +5780,6 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -5971,6 +5969,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		entry = next_entry;
 		buf = &rx_q->buf_pool[entry];
 
+		next_entry = STMMAC_NEXT_ENTRY(entry, priv->dma_conf.dma_rx_size);
+		if (unlikely(next_entry == rx_q->dirty_rx))
+			break;
+
 		p = stmmac_get_rx_desc(priv, rx_q, entry);
 
 		/* read the status of the incoming frame */
@@ -5979,11 +5981,6 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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


