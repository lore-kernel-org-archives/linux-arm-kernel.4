Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB529606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 02:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xHhB+vvh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwM7N+cQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W9KX6i9ttv06fGMeKV+gNwF449aFqqN0NGcTLw8bu54=; b=xHhB+vvhsYWOXP
	27kIud3Zr+t5ZKRieq/bFivAMU3K2BOhRGrcgdxFepN+/+H1TvNeXFU6nYYaTLh772JZB7ILA7Gfk
	eh3w93jy3idzga0J+VeHGNOexmhkc3wZh9Yy3ZS8IxVkS3bicfm75ycOo+ye1OiXsFVppJHAisrrD
	2b1SG9cfNWThqZVfrRdd4LXIL4ZvA4S8X7+BZITcXpK0GpLWuk5vo7YQX67hK76gN3x/VSG9RnTXi
	rMyIe0hNkGOybxvKIOJsH44WKFxb2SkLgvd3akRHM58MiI8hyld7+FqF4xIpxLf32Cv1fJee8jdvW
	G4PgTlfzV1zeYlNxABCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78s-00000005dXx-0deQ;
	Sun, 20 Dec 2026 02:59:22 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf78i-00000005dVM-1iZV
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 02:59:13 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-84a248254f4so1730866a34.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 18:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735552; x=1798340352; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9KX6i9ttv06fGMeKV+gNwF449aFqqN0NGcTLw8bu54=;
        b=xwM7N+cQPyirJ9wPSN1hRu6VV6PhCSvpz5SUPzqG25nayV2sO0Wpz07rUkAMK29hhG
         4GeL3L1NNY6tt+yD8TemDC1ANari14wR9EeKgL8syAkKmD/7cqDlAhiQ4zNmpj9Tamna
         Rq1SHALqG/qRmUE4UYNgePio9chiIeA/dN7YoW/0/POIuwyMDOoBiW28ryY4BL1KSbEL
         AGaWx9ga8viALVz7KtnfpGYMt6Ry1S53cgXc3LY9pgNY6fWhpmtTHsc2rn2ZWWd/iyXY
         x62fj16Drmop+er4PYevcN3Wo2c8szsKi3fg8oDq0iQk+50pr+yVphWgaaST8CT7MTmw
         zawg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735552; x=1798340352;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9KX6i9ttv06fGMeKV+gNwF449aFqqN0NGcTLw8bu54=;
        b=qMqLBuA+hEz7FhHdpw+LzzqEmuzcfy6ClhVnvOugmGSZJRH65cxZrc4jQ1Q8Nvlpje
         eIx19024KJZGXvGd5ciHwT6bnKEYGuiqFCC1lVWxoYZL7eImVgSVDprKyrXpNxBdFF+r
         MAvPq1A29eaNiDg9QzY6VUUwk+jYk/OJnTnpdJtsP3PbbnYbBfA3fpTVsh0Au9VUcXjB
         mI4LuVHVq9OrBiJAFGM/9PTxYbvLf/QyeGcDYfFZ5W2ub8sRochbUxb36xdYHmTGbV9H
         UedINw+ONGCNw9shMUWbuBUAyLITC0Kyh/Y8QyqF08hgvyYiWTBj5TZLqa/ihrhRvVM7
         YB+g==
X-Forwarded-Encrypted: i=1; AL+hErE6DXl0cZNeeaI4BMhmt1a3CLRb0L8LkrlVipza3uEzruOhpIx+Aj0NDPYMmPTvEFeKOm+fGBBQ/CwCaqwHLFIW@lists.infradead.org
X-Gm-Message-State: AB4q+uHQVToSAnSkj2G3i6fw7Ja76vAwjGj5pUUD0yfdqXKuR2YUCmNo
	0ZuohvFEyg9JgwdaC78wocKnoqmvytjKc0pzE62oMp89r7Qfe4r+YO1n
X-Gm-Gg: AZFdTZcpBy8Xh7KBDAvFtqA31YoVVRWocV6VgEabiT+vjFXeLi5vi3Qm/5HjC6bRrcP
	D4uoRBDfAeLrmQQEAka51JaiXxss3Rkxxmos26KD6lg/xxTUna2CgoF+UEIzGX4x5+/vPfaT9YC
	PHmcl1uw/8nUkD+f8GoBrzhe1B7QXpToy/hXNSZj+iA5EXJCyY0CnPW0iHNdQbEHoeRX40HQ1k5
	kooqWOpsInhZbXKUwqaqOZ1vdsmo2KX6jhaKJ00NHIXUXFIBAqxpLiXvWFesV10j81nGsBJC7Bq
	gdhl7BxcW+aKM2ePv1LiNCnysCw79/kEo3ytoyyurQ0Q1og/Cm01FDZonYi2QWuGIWuCuzWlzKx
	KfeRxG7FfSxa3QSWBJtm+HICiE/+6RFYvYR/hN0Qqyr1IpLDlneoNkmKgHA+QTYwEqMis9Rd27h
	t1oEMaTKpsAcrslS0h7EcEE77XIAj7Z1lFawEX5jlnSev20Z1TcF5hR7z4PFohHv/KqeJTtcxvL
	bnb59fZYUg1m7guNnH6OUo6DQwZ5E+7jHSF9nqn1jOgcPDCy1s1ynetA+BZyK2cyFgxijA0kZUX
	FkVgWbfXdkud1s5RMHcGCNkY45dcQ+neoDQmv7dnqEnAH1asMPx39QIaK6tymTAkCTNaGglHJYS
	GHo7hFDvNB0sFiBJ3vM9urkw297A15fYvTyIiyNCONdQ8tsmDgZHSLzOk7N+IUnXht3b8Gi38+j
	HSjrLT5eUUy9KAbpkHntTq9JpbyVEcPfaHyV3FvKmgAwnLYFn/bnN5sniJdnxaY4LX3//Ngo/G5
	xBrjHIAItnBGNYqkYPGhZ19
X-Received: by 2002:a05:6820:83d6:10b0:723:bc03:53f7 with SMTP id 006d021491bc7-72ec9f8e055mr1508610eaf.67.1797735551691;
        Sat, 19 Dec 2026 18:59:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:58:58 -0700
Subject: [PATCH net-next v7 3/7] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
 with tabs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-3-7caa457267d8@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_185912_498776_6643E76A 
X-CRM114-Status: GOOD (  11.78  )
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
index 91188b72d71f..bb20caa8ed17 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -196,7 +196,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 #define EMAC_FRM_FLT_MULTICAST          BIT(16)
 
 /* Used in RX_CTL1*/
-#define EMAC_RX_MD              BIT(1)
+#define EMAC_RX_MD		BIT(1)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0

-- 
2.53.0


