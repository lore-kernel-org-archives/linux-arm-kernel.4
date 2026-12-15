Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12ABF606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QEaqzr0/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7fNP9r6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DzmyO11wjwLisrNsrJYLJ73iuWs59SIccVfd6HWwkHc=; b=QEaqzr0/wX9UEP
	IuCtoeiWsOFbRICaYKrAVbVNonMA5fmVb1YwqaQ7dtW7AgWjr5PDNdCfyH06V5DFLANw47V4/Z7Zz
	799lULt7P5J3qVBRXlv53FH4zl6GCnBr00+3ySlygwHtoU3mvhCk8uTB7BKWfIO64yoEiOW296u6H
	8DWjXGRTNsxMnLYJtH8Q5wqehaFpLQFvgmfZkAvkvQRC2RQwMFWlpsy5FKDpv/gAKZYCr0uwTGIwe
	S2V+9Ni73Cnsg1OaHG8JtP7avrKlFMxi7QazR7QvWncry5pqn7nBYjj54aQATZjVHGfVjGGpiLdSE
	qCFWzZLoBpbyPtGUlOAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpW-0000000BPxe-3Ma9;
	Tue, 15 Dec 2026 19:04:54 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXpJ-0000000BPsf-0mKF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:04:43 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-847ac7ccd85so1059573a34.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361480; x=1797966280; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DzmyO11wjwLisrNsrJYLJ73iuWs59SIccVfd6HWwkHc=;
        b=y7fNP9r6F9X9JR6goCkP+lIl4cBTFYv5VHt74jg63ndqawR+hLzWlYNGf/Kili0eus
         wsrMjh3Jl+/XwIfv+J1BPl5IBy9ZVGVum1y0M/4p6uMzTJfv2aiBKVaa0RfaI4M6SmRo
         LtGwfn9z5ziXrMdi1hMY+uEdidW1iZ4By7+msLCrOzh0qb4JOk6NG5qfI23X6ROMQp1i
         f0WykSNlcWTyP99w/Xp+q4BwDebQvD4vkvaNJE26vuonugLKjmZoCYl5FysysDIvLNDL
         AwjCtqOixmlNIWw383rW0w2WF+zkTZziQQQTrKWR5JvgqbeN2dcSvyOL43CXijsHsSps
         RJDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361480; x=1797966280;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DzmyO11wjwLisrNsrJYLJ73iuWs59SIccVfd6HWwkHc=;
        b=VdOWKI689eyu+2kI5mscMYbAHs5zJW+78UN2AGaKmzF9aPOMR4aq5iKUEwA/eCzcUG
         y1dksqtsnXTB2ZsyMKvZ1kybUBf3BzBPQq0eaFA5UVIHhCB6MAzPCfzNkT0ljSuRVY6d
         7BRxXjjoIaSIWMzVvBocDlrrlz+HAi8hdGKtg5WN74cBukXuxcwPvzJDvym9v0hyUJLR
         A85fyDwjS+RYeJcGNK7PhvEtK8sJo9UlEQMaEayme1cQ0joKM0YGn3PaurqpL2Y0KEzj
         SqmK6AhC8iB6Sr878pAzrzHVHl65srjL9+c+nOPASeAxS3uvtbkIWzv9XKIGBs+lmbIS
         MSKA==
X-Forwarded-Encrypted: i=1; AL+hErHNsmQFk0br8CaAk52IWSE4Pf8QLqSTHYpGYjN/5oVqxB8EiNxNuvziK8DpUk8cLADQe7OlYawyBPX4ksufQ/uz@lists.infradead.org
X-Gm-Message-State: AB4q+uGJsZjmOgAbvJJ+u6ovdVsX77maW7gfbqlYASvXVYTfyU7RUhTM
	zUTbaEarUPXswEf4Et6kUEW7zyBBvyiDCHZqHOgkGQKgw1q4zINSqGA1
X-Gm-Gg: AZFdTZe3ZoAisuyEMvYWvkQiOfThJN1BjDzizpwU6fOVnW3XdnDBTmRogkXUiQD/k14
	yHdmS9CFMlXDZ8i2wwWbEgaYIdXgvq+9u2C7m8J8S61so0b8Hw+Ts1GOkocciOGamdCbPfm1cL0
	JHecZC9Ql/8XcZc97L0XmPSsS+3hzN1mjPZf3msooMuNnt1Ms8cosdeoOk/GMk3NWwtx9PwmkHf
	OJB6RpOglPpnN3T2//U3VYqfhWa6ri8ojexp7SqynDQoJq1VoABj024xjoZeFveXcBrg8kxhcgf
	zu9wT8xWqVnHLqE0mTJ+wnMIqZmm1G25pInmsWO9otqK/h98zxD+teReQt/BmlOROS29Zz57zy/
	wKphUzi6XioGk+BDM3mHixKC33hEuZ+Kr9BDmsGz7wpTyCSYpMVzRfeNfqT9ByBs5sPZnzqF42P
	G8JFusmdGyNa5rEc6+9o7vF45z8v8GDt3mJojP0xuvmtLi4PMtTloy+k+rInsyA9ApOVygNbMp6
	aOJfik3jfThr89BBq+jGTtFCwnpNA7HKhM4UXmEO/ZRJ/GB94kyBav6Mq3l28EroZ1Pmed45DE5
	du1wxlLqfonLfo5MOxxjJP2g5Ocu7PY7vrVL3gFkCsTbxjb1RXmoRmulg3rtyjrhqkloRwLnUgD
	6LjvCrVKc2Mk5D65HZ+pkyE3jbi6BvrVeXiiU9/crkyEgeW75ofa5tDi8gSAbKeZ//6J919Yv0r
	mtWHLJNmaA4tnqLhDjdUDXIw8RuFi2ItghDPTSh8FNC6vThggk/xePmWnqa4TKm56jywhaXUmhk
	FF8
X-Received: by 2002:a05:6830:2546:b0:862:e9e6:6297 with SMTP id 46e09a7af769-866197092a7mr234004a34.18.1797361480093;
        Tue, 15 Dec 2026 11:04:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:31 -0700
Subject: [PATCH net-next v6 3/7] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
 with tabs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-3-784f50f01fcb@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_110441_885775_90A91CB6 
X-CRM114-Status: GOOD (  12.63  )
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
index 90acbec394d4..c5b65b76abd0 100644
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


