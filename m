Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3C6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 03:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kDMJtrbJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRjhnBW1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lsowGkxk5kgagF6M63mJC5cPDh39oJBE5lFEVoDB+tM=; b=kDMJtrbJqzWU/VqTIqsRzSS8eb
	pe4sb4aiqB5NIysUmwC41p5TiooMETopV6U5FwLrB57SxGEMUz2Aqj7sLgV85GFDe/vY+kHgf1TiC
	0S3C0nq8T0OCjyJvBiSJgvtprq3ZolAzt7MqRtanO4Eqf9ORcdnxMnj5ST/4pDPAN/n+k7j7z71e7
	9FnRtDUcJLArEGOVf7a6dC/KS8dROeSsesIfwVCP1q40sy4+Aob7EV4Wj8PLu9RWYdfEGJOTgk5bm
	OH1GRYYyKbDviI5gXOqyLQvMt50L2qIrk9L3NRg87FT5zh8Aqk9PfUOmxKPHkFpB0vnN6036pV/a1
	C80OqrkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwSe-000000066Tp-0Ivd;
	Mon, 14 Dec 2026 03:10:48 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwSa-000000066TO-464H
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 03:10:46 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1753663a91.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 19:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797217843; x=1797822643; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lsowGkxk5kgagF6M63mJC5cPDh39oJBE5lFEVoDB+tM=;
        b=CRjhnBW10BDwOF7ZMZDRiTKxSIInwsCEDueE989Hc0k66Hckr9XTJvPaRL5QungAKJ
         Urm79BwdvfQlXu1dWeJUq6J5UMHn9/wVGlY1oZrqRufygeifH8synsEfrcj/847n1A0z
         k103YmGAb+2jgt7qg3379qHIakMeNleerUFxkpTQuBpvfvN3YaqSJnK2/KVXXVkbxDeU
         T+ZsIWf8eb6+CwtsJBF0R4Hq6AslJcnWzePgK3CWfT9cx8wa1ggroZiXD09TwCAEk0ZZ
         7LisI+zpezPH9/Fpsxwof5aGxdvm4kMQ8Bxw4vtOUdwPW6kyMmf5H/QpQGc+E5cXc4ZY
         Xq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217843; x=1797822643;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lsowGkxk5kgagF6M63mJC5cPDh39oJBE5lFEVoDB+tM=;
        b=TTmyScjHO0BOvDD6m68hvb1SjKzDMBzWd39JYki0SWks4UgEt4tw65yyh4zSLFQmt/
         z3Vsoq5dx2HmOtYdWmJuT3ZR+11jAx4jw9pufw6snnPtpobUezMhGgSR+Keq2IAu9Zyf
         AqkFwC9QfNRX4UyQHlyCWKZUsTFDCaVW0lZVvNv+rYSgmc2oRCT13Qh5iKOY9bp0EVmj
         Z9QMHeTXZqB54MmQ9DpIBVm255ypsHt+TtUcF3+gQOiSehj1pVEgAUSI0AeTWTEUyLDP
         i1J5h3MsdSm7eOS15tIDEV0qCnDbhRC5XA2S22gU9oFIaTFujUJs0Lds7oxJfeYGgnQi
         8KHw==
X-Forwarded-Encrypted: i=1; AL+hErFImBezhb2Iwg9rSsH0ktp9u52umC20yfFq/d8NSfmW+thCb2kSMRlYxJ/mliUzPcF9Tr4o376hSIVivob3HayR@lists.infradead.org
X-Gm-Message-State: AB4q+uFTZMAMgLGaLEX4Xhe/sq3Mqn0gN57ga2L1YCQGXNLEbft15GrU
	FrhWuSkO6h2K0jfmfz8ME8+lKoe7GkJaSNx8H4LpRXHU1xZeHoVDfr/q
X-Gm-Gg: AZFdTZeDjS5HRkzRJMR41G6zczS0lplRtPQ8rJw8N5vfII6y0kBRH0/rQxKy/r9Ty5v
	GmcOJnavprKEv8W4yzI72uF60I4gMvy54uovwZBs6sleGgpO0oqpsiBHjaF8WmI5lVxKoZY59LM
	BkvH0DY/aSydhxCnl+m72bGCZe+7vXvAV8y72YRC9HbXxFQkz4831o3JoU5WDEgPQkzsyRqCZwt
	MJnMW9FmXLeOr/d9H8fwOTEhpHxCpPWmEAYIJ4jjpPFKgwigp0o3bJ06GoAoE77s+4YwnwgXV1F
	umtcGcmiaLMgMZooToiTiaaeXFACdbKA3C4Pd+uXa+C6i2v3jni+IOgoH6XeI3YfUy9egle0Kxi
	B1Zh/KFKHDfpN4nJ0hEl5SPVzYMVKYDvg/Dr+gRFUS/W5Q6Tf0mE+HAeoMSRy55+O5p0YSS87oP
	sDroK+CVvjzRzKZ0ZjODUlSPnzlsztJ1t1xI2PZfQ08gf7qWVIU/KLeRsNW6Nehx01sP4nQDPZE
	YSKTbIjIe4QTFCtmc9cfIPpk+zgqSpbal3f997aknYwIp4rFDmcy9jdXqUH2d91XJ+4+OrUUD/n
	RGQzhv15dDE2ouY8hNIbePjrE/9qRCn+t/bLVCZ9Bp5BGhzedkHvwzpfmsFj/xtZ+ql83R/UBWq
	MsooF1s9Sw7xnlVdr11sO7ybpnKLPAOgS2sn3i7B1IHR/vAeYUKyQ9kHWj4pbIpBw7D9P9qMW9x
	9NEtvQj3awYc+daQ/S77UhVMQ8UADw8fjVcasN22UcpMFTWCYxAl37vQlh+RI=
X-Received: by 2002:a17:90a:d888:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3b8ea026cadmr3439923a91.51.1797217843522;
        Sun, 13 Dec 2026 19:10:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm14199587a91.2.2026.12.13.19.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:10:42 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>,
	Etienne Carriere <etienne.carriere@foss.st.com>
Cc: linux-clk@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: stm32mp1: use devm_clk_get_optional() for clock dependencies
Date: Sun, 13 Dec 2026 19:10:35 -0800
Message-ID: <20261214031035.956233-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_191045_041006_06F4D184 
X-CRM114-Status: GOOD (  16.74  )
X-Spam-Score: -2.1 (--)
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

get_clock_deps() looks each dependency up with of_clk_get_by_name(),
then takes a managed reference with devm_clk_get(dev,
__clk_get_name(clk)) and drops the first one. That second lookup uses
the provider's clock name as the con_id instead of the clock-names
entry.

On boards using the secure RCC, the parents come from SCMI and must be
named "ck_hse", "ck_hsi", ... for the RCC parent lookup to work, while
clock-names are "hse", "hsi", ... The second lookup therefore always
fails, the error pointer is silently stored, and the device ends up
holding no reference at all. Nothing then stops the SCMI clock provider
module from being unloaded while RCC clocks are parented to its clocks.

devm_clk_get_optional() does the lookup by clock-names, returns NULL
for an absent clock, and keeps a managed reference, so use it instead.
EPROBE_DEFER and real errors are still propagated. The devres entry
holds the reference, so the clk_deps array that nothing ever read is
dropped as well.

Fixes: 21e743300dd0 ("clk: stm32mp1: new compatible for secure RCC support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/clk/stm32/clk-stm32mp1.c | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/stm32/clk-stm32mp1.c b/drivers/clk/stm32/clk-stm32mp1.c
index 8c36f54a0e2b..2cfb1000e21f 100644
--- a/drivers/clk/stm32/clk-stm32mp1.c
+++ b/drivers/clk/stm32/clk-stm32mp1.c
@@ -2311,26 +2311,14 @@ static int get_clock_deps(struct device *dev)
 	static const char * const clock_deps_name[] = {
 		"hsi", "hse", "csi", "lsi", "lse",
 	};
-	size_t deps_size = sizeof(struct clk *) * ARRAY_SIZE(clock_deps_name);
-	struct clk **clk_deps;
 	int i;
 
-	clk_deps = devm_kzalloc(dev, deps_size, GFP_KERNEL);
-	if (!clk_deps)
-		return -ENOMEM;
-
 	for (i = 0; i < ARRAY_SIZE(clock_deps_name); i++) {
-		struct clk *clk = of_clk_get_by_name(dev_of_node(dev),
-						     clock_deps_name[i]);
-
-		if (IS_ERR(clk)) {
-			if (PTR_ERR(clk) != -EINVAL && PTR_ERR(clk) != -ENOENT)
-				return PTR_ERR(clk);
-		} else {
-			/* Device gets a reference count on the clock */
-			clk_deps[i] = devm_clk_get(dev, __clk_get_name(clk));
-			clk_put(clk);
-		}
+		struct clk *clk;
+
+		clk = devm_clk_get_optional(dev, clock_deps_name[i]);
+		if (IS_ERR(clk))
+			return PTR_ERR(clk);
 	}
 
 	return 0;
-- 
2.56.1


