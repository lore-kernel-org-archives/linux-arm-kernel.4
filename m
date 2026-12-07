Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCFB606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=scM0SI3d;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVFr0IBt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hCgYj9xKDdD38k8H7dk1dHafZhOGYpPwPKtuVprXffw=; b=scM0SI3dzcsAcL
	/toQTtMbRChm9P41ws4LXu+IoDDKNEJJpg671dgJTISuuJTOHqvdMf38cKce0HPlsXO3PzQ24QqQ5
	tZfPALoGOv2ys6UMXBcb8Vr0AmIJteJWB0I1AHOGl2uBvMU4lhuVdUcDvssKKFn5nfdTt6Tp7jWq2
	7f8blBsnMroQUD7WX08JE++jzV5g6QMrZ+xxZLHE7Cn6eb13bslJ5j/QpHlkAIA2t8y4NrvY2cnMz
	smZdSw6F+/7q/9X2CEy7frMZILErPfwsfzddioFgiyyAiujUxBsa/D3smLqcfa8yLMuPgvqy7GozW
	jqIc8T99bPFSQ3mxgZDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeA0-0000000722I-2E4f;
	Mon, 07 Dec 2026 19:14:04 +0000
Received: from mail-oi1-x233.google.com ([2607:f8b0:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae9w-00000007205-2WYs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:14:01 +0000
Received: by mail-oi1-x233.google.com with SMTP id 5614622812f47-4e4a4d77e5bso108862b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 11:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670840; x=1797275640; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCgYj9xKDdD38k8H7dk1dHafZhOGYpPwPKtuVprXffw=;
        b=zVFr0IBtN8sP7iiZzLfSaMtyC8h1Awufnya/5IsVciMwtzXHUZA1pPxsRgFTt7OCSL
         WNSJ3hYZbZF0CpihiEWOTFDrGLAAIuARyLJAvvhf2BvEwmLLa65zwWAvVCOb7b78ZiC6
         LHICOErZLc+B/fQZZNQnzPXFHWxMcfS004VI4ELnLWRs+8nhjshef4F6RFm7bcrYf1wz
         IJFLwhxbZZ82D/DIrn8ypuSg7/fDC5ljVRfAv24xGcs7yphAKtziyDTFjF1/UDerxrj9
         OmKAk5e2y01u5J21UknwlAOSJYrTQsooihZwldzmnzPo/ZwGreifSKvNan09EF6pcRi6
         wcJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670840; x=1797275640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hCgYj9xKDdD38k8H7dk1dHafZhOGYpPwPKtuVprXffw=;
        b=rxCf2dNNyyuH80sJdZmJZ46mMRsZ3p2Wa6QZLVUdZw10fUO3EFxeWMR4eAUm41KUAt
         xPvcdG7Z3yQc39OdIMiMXa49qn/vLBw8xHXsYqOy1Nieu4MF3vXeoCrxqdcb2vrh050r
         52e6HoYh+ppWuzsZkqcAK9avXIEhZbxposBiLFu09bCmpa7EfdoyKKxHzf7h3RRCPYvS
         ICNPgxz8CCjxseg8HSxXgri2CYKXV6Qr9dgSQCHaq99JMRZGYIGfpUg13f9UxQ+FjoTQ
         m07nZI/MFAWzSUnTjuKS4DdN0lUB8kqWydoSP398AukYr9JXajbf6E5WQRXnr7okAPWo
         1HqQ==
X-Forwarded-Encrypted: i=1; AL+hErGWEwyuFnjftZ3ghHwOwhkgmr9IR6Ds3KQe3oiAM0PMdBbIKxFCjgVuGWA7nipFwHNBaQYh+BAzr+6gtWBA67HB@lists.infradead.org
X-Gm-Message-State: APuU4Z9Hdm6TtDC68zPV6perKoDX0MxUpMIhwTOI6EODGDQo7/DJKHC9
	/bwzen4v4OEicqwf0nyYLIpAeaay87kuCySkpmkVlutmu/Hl6ND+L8Dj
X-Gm-Gg: AZFdTZcVjGBQMERO2dRAHYewXxRSGR9xE/mXTRE9Ag9jFUdU9wMZHpU64Xf5Y7f3jMa
	+mOO1PHjCJ60RxAUONOm1gDniKwOcxPpetEp5KUesF/h0rpRYOlFY1sJyWSOKzMLl8uFVy87bZD
	JvXrIqAQcXaFG4hyL/os0bPEfy9AmLq6mr3S23Zi4ChLtk6s+KcnLquKVHahcDCGLbS5+dxCMCI
	1TyCRSxNYeCBf9zVQDrRHc9trz47imqMaIS8D5thlgIcpJLV41sLG8Kx4fl3i2j8EhRJnkPsDCR
	nnxcRlXU60OEOanDTwkqn44BfL6txsUApdVrKnQsRvArAIY49e2esAAT+FXxjZfTCCcQ6bTHcAh
	mpzNKXutTdMtY1DIObgHVysPeGZrlC+686inkViPz0Fywi3we2EL3epoYsEsuDIsq9QNeAOuPrv
	uZ52G51t9NDOPSaEY8IjYq2Ub1Z9BCQ2JA+1HmxYdHu80088mS2EgG4QRMGG7QFHqWZyIYZTarp
	JcFNtEQiTOmr5ul273eEQB8GuhWfeVyU7CP8KH2JOHxtSsXlXdQ5JelBXAly0LBkeunBKVxzmmd
	tPpGvKqeZDeytuWVIDDo23vGST9ey8BYRf4MUzL0SvLC8yKSjKWpjN62L/0CGSzrHvC1LL3NVpP
	OGuOKJZW3a8SUSH+QsqZJJqftOot9qTYwGKLlqPoQTnV49KTymuu08Jucv2jzbSGOCfFzPjox5E
	s//YRjZivBX/f/EHAgOwu9/chew+6zUqODfp7qux7vzanEkOg38FXzNB0=
X-Received: by 2002:a05:6808:1a02:b0:567:ad23:2435 with SMTP id 5614622812f47-57f7aaeb632mr354426b6e.18.1796670839825;
        Mon, 07 Dec 2026 11:13:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm7791944b6e.10.2026.12.07.11.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:13:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 12:12:26 -0700
Subject: [PATCH net-next v5 2/6] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
 with tabs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-sun8i-rxall-v1-v5-2-218cf8d99913@gmail.com>
References: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
In-Reply-To: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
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
Cc: Jakub Kicinski <kuba@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_111400_649221_28BAB259 
X-CRM114-Status: GOOD (  12.34  )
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
index aca604fc8354..f9c39c0f3bfb 100644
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


