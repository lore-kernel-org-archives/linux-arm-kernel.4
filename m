Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFED606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 02:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4/YyfbT3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgOYDTva
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=; b=4/YyfbT3O+99iq
	9kVpkmeBwjrzUyccqvvEXv2j2K8hXW5E0HqlJkhYwB25MJurwsc25CHWNIg9CTB+E0x5MzrYSQ0XZ
	Gw9Oh2XdxTaNkVnxVdyDG5VgivPDjpLZ4I8i+jnQDKH0Ozj8TjK4HY98sSdje66EDZ0MaDb6tMMH3
	uXGk6SAOfVztcF5p4Yth+EDK6gV/wCKsMZlldeSFb6Nt8vO5r1zfyn3rz90Y2bvkcNMNw7X/POx8b
	Z4ajNfYl3Rx8SfDQ35vuzvMrKM//6EFRdqZNQbmVlAANtbs9+2qdNH0fQoXj7eyzLHvt6tzKR3iQY
	HWnvDHYASXzcVPEmRpFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJC6-0000000GRQ2-2E6O;
	Fri, 04 Dec 2026 02:38:42 +0000
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJBP-0000000GRHx-37zV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 02:38:13 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-862b98b2e47so261093a34.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 18:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351879; x=1796956679; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
        b=QgOYDTvaatmpMvje1zDwRYr18suhoAIcDPrrssBx6iHzm27tyQZyX1ilkKs5ZRTZVu
         TelOo6MCaDUzhKCNB9TgNhdR6uKkfzOXh9B529bhVuimEr/xw8nwCSd2yzPQ7/l/60y/
         VMys1Mtzy7cen20dh5gMMtHgXpN6ZowPVqwzRxUvQvTLYdNH1gMpnxpwE1KZgg+7Owzk
         SpfEwXBHbRikUfD2GjlLjF9IDD1ra8pPYVgfW3hq0rkL8WUr9Tdke+vEJbEmyvI9BKIC
         W7RSg17JGGNVhnWFyNMkYsew3t85Al53wZ0WaQYLpmhZxEUvHnwNc1DNNK4HCfFyY2Mb
         Z3nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351879; x=1796956679;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQAQv9xoXL3i2badA2pK98nw1/tb8msGhkgknH4BVbI=;
        b=PpG/BuekRr57QdxMTKklUjcEHGdo6vAUMF7r+Uzbg9Bi1hTvbLlB57sFlYZsJisdlO
         luyRp2drjVStWynwjANVwxfo7tP9bb7DP3YtEgOIwSQjS7Hbl2XJSv/kMxrat7VrO6iI
         bxut+FX+tJXfyPWgwwr93br+OTWii6s7S6I6HbDfyNyJ1Xn2zFbW18ckNQIDbbPDfehM
         gHFLRNwIufTj6gz5rHQ9DBEFM19biYZPMEWWWD6tn4bk7lz7mWQDU0MuCrP1nEzzIyYK
         XmTxMdO51LAEDgIndlTS9z6Ant3V5+hWiHAVV1rcAj52+QIiN8XpcykrwwquRHzhkU7e
         nuIA==
X-Forwarded-Encrypted: i=1; AL+hErGffHrpmOQzWl+xUR5eRi9DTf/fCqeDgIM5zZpA20pToyq6MJns77k3VOIPeEpcSZfhR5On6rdg42HK1zRfGNuS@lists.infradead.org
X-Gm-Message-State: APuU4Z+4Wcd7z62GPF1i7lA2ZeKBt1XWOCe3KAhQ4mgPOozphkzi0VYl
	okbrMdAhHfzsPWVuTvFcDoagMvlx5aOD9cmOQTxgiucpW0+t/a25CLHw
X-Gm-Gg: AZFdTZdrhasnh0ecuk0y5Yy6vPQJv7VsH/S30loHrYBWXNzWkhSGVrEOSGzrY5o9Xkx
	LKCnItJ6+HHBQF9Tgqifvg+f0EVeBGQwqHU1hzKWOwXBzFKWzFxOBkEuPXbxt050Bn2ycy7iwI1
	vSu/8dXvnIjby4Tz/DgfleyMijOhbYo3gHnDFTIIPMCXMoophLXrDA8yzbmE9xtw2lRAoYewA8q
	I0c/c/pKZLuRLMii7vWLzmX6/FRheXmJBny0Km+RAbTRWyFysVZ3kVgySclK1Chllf/qiK3IPia
	1d5i2q+Ms/1RNsu8l1HushO16tOeHMiXgBvWcmLmxSQak/N3IT+T/6kp99A8c2n/lHsUAWM32g0
	c2hi2c8GFQ1YiuNv6ptM2QbKzoRkPkBcgwxMQ8LxhZdgofWd5OpSPO3C7uVhGO4/vZ+M5FU5F2b
	ru+4pSQfBr2ome4LjIzbXYCa5V9QGl7qc05JMzUcZkwj+aSWpIyF43j2pq1D9UwO3PJ5OQFDJxC
	HVmcmSK4UASbUFv9EqvP8ABsl9morfzXjZuHeNMbQQjo8koC0sgfk4w94HjIOUcvmMhJMaYeRbZ
	z9D+02LBBASsh3sxxYcwiHJPVTexW3XVe4fujYOjKBzyoLeZQDMGZO2ZOdr9Je/veYMR+4h1DoS
	/BnAESJdT0F8opM/vSHjn+fjB15CB7W23o5BZQ72KU4ZRcb6jEKt1gOPUAt19rzHOrkHzwtWnMt
	O9CAJuu+YtEphTNy1RS64PvHg9VkkgbYnGEHtfzpML1FfE9K1F/qjw9Jg=
X-Received: by 2002:a05:6830:4388:b0:804:d4b0:a36 with SMTP id 46e09a7af769-863f89f1bfemr798901a34.27.1796351878624;
        Thu, 03 Dec 2026 18:37:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.37.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:37:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 03 Dec 2026 19:37:45 -0700
Subject: [PATCH net-next v4 2/5] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
 with tabs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-2-af22aec6ae13@gmail.com>
References: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
In-Reply-To: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_183806_608328_564F9AEA 
X-CRM114-Status: GOOD (  12.43  )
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

Use tabs to align the receive mode bit with the receive error and
threshold definitions in the same register.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index a7e4fca50141..8377dc798537 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -197,7 +197,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 #define EMAC_FRM_FLT_MULTICAST          BIT(16)
 
 /* Used in RX_CTL1*/
-#define EMAC_RX_MD              BIT(1)
+#define EMAC_RX_MD		BIT(1)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0

-- 
2.53.0


