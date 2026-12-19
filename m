Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9895C606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 17:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N6bRK/es;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAYylyCL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=; b=N6bRK/esHi6MSJ
	h8MgxUXURSdNewUvN4dFm4mLzn8NezMmzi3WbhUF7/nRtun892QWUczg+pFTsof4czkxQcRWRnB5f
	hzCMsNYRUFdLVjQx454rq3q2W2/Z+bwBhJuk0VpOp05gXFrpG5gwVGL1AyOEHr+ZG+8c32rRcN/Z0
	6iJLFIUK6xsFVyqPsJSJTaj0I/jMToGXOOFvxt73AurNT7Lrz0xyKJzHQPO6aNfQAVmTxWgWSkAV5
	nM+ITtbCXSpsaYHN4FFQm6nWKyUIJijj+9OIhG5xWEuhZWp9hWzPdgzV9EJilq0dLtnfcb3oO+zub
	XOSjcgpeKm9itOZqyHvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexx0-00000005A0N-2iP0;
	Sat, 19 Dec 2026 17:10:30 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexwt-000000059yL-1bbY
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 17:10:24 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso506353f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 09:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700221; x=1798305021; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
        b=kAYylyCLK76ddBEbabqutBSsfcYN2WVhkbq4Tgkw4Vcr+xuK9I2BJiFuYpCaZHowVN
         aAzLhs7K51A0bLQwuU80VKnb525yHi7LWP/KT8kJ0e9m107gPG9vdply9iT3ufmkJgLJ
         ZO/CMIhZwV7sUb42FmWPI5kcvaBgvEUszhM0h41zJDTv1fXFWDDyX4gSnESTsmnMNdxA
         LvyC9wesf1VwWfDL9hahifQvLyzK1SurXEmOou75lqeABFU+D08yeEbbeng3Kw7fKJ5x
         PIZGA3Dlc6PoK/5G+cnnS0V+0LdvfR8VRqJe6uQBRNCcnnTu15WW+mUVFm6YwtvgFo6R
         xzeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700221; x=1798305021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ddfWH9aNGKSWj3DKGa0vr2gouiwKtvj0dgl9C2hG+5c=;
        b=DhLHaeLs6QlcVBNzNci73Qa5s9XJMh41fDG6yzOW8tPbWQUAn3pnM9l15FfJiZRt0u
         UGsf9NHeyK0Rw5HksmArS21ncfYIZfEfA+q1lV3URMOeeTEy7M7lG5mzjf/bz+Lbr/Dj
         OcyvEgshH46j0wDDa6i8Sil959DCBSltyEps4BW5Aw41DJqLqguNS8fYJC0/szXpor7J
         7ehQczEHz4upIfgwduo2HTHAVqBdqCxdkKU9WWBdjG3gcas3oDXqqbaiOYB/ln8lMdfq
         vCoLHfBJYCOeCLmbF77fQHPj6sfyOXFqhPCXn8M2mKu9kr5PJ76q5lYNCfnPPajavq6K
         om7Q==
X-Forwarded-Encrypted: i=1; AL+hErH8hDtlTldtzmkDDmRXD+kKUyg0GlyFfHjOGaPquhHuenDL9TF1/IPtMVmHT8bMqOR6At26G16O9ELxZPayow5D@lists.infradead.org
X-Gm-Message-State: AB4q+uFiUxpCHr0lAo5t0m89NLdaCC2c2h3JDJc/PbaOK5RKNzssHvJp
	mcw+209RwvW/OTbbmd/Uz1zjLs/GhzmGoBHwrqjOW11FbgZ7tiVJEXPC
X-Gm-Gg: AZFdTZcVjrKMUPfS5F7t8Cl9x+hSSBKTVB5fqPCudB7dmX7bXUmfdQb1NpB1IWfor/K
	qMXGYQoCCLxnEje9m8deVWPaPooBkh7YTyRcGOSwnAGIeNyYJWkPdAmYqDhSliysHn/uOHp2Kcw
	s4h9EtBcu9WhoR/NOb9K9E1+jijBTV0zq/k0q9dSHf9VRcViPDyboOLszNko8+4cLQp42ML5axA
	PpFq7wfQ70PlsAY4TEqtTkPO3ukLRH6V7s8gvn8nvraKimD5FnitG/RC3aRhnnY/RQIaeuPjl+l
	yE3HRBaQXh7HXeqeUavfPQxjzDHQtZVxsZEiHDu3a+2V1RAfcMipHO7DIHPb9kQ1D5bDFGByj6R
	dhNt+veP48zZe1w45EaBSt4+gg0DZ88jt0Ce+2CFfln2C8v1/5FQ9zEDgBPptOVoMW9WYLXGF0t
	eavGLmNPU94gUjas8oxwFZ1A8zJ+4w78XvZEqqu4fCx6zLagpxR5CAlF/AGy5N5dTN/PQqAv3qs
	NjxWyEkE9bsS2GNcBTXpvtbxWxEJo9b3XJnLVtsVtKe9crN+X/i/xisFnFPVv2pbTZWf7IucKdg
	vNY1/Rd5inCGIRUGU7TOXGgor/Zp8dVJPkPG3H9TzfiSBifeqtOrgckBdJq6zk+ujr25TJus
X-Received: by 2002:a5d:59c2:0:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4eee4158328mr3762326f8f.31.1797700221322;
        Sat, 19 Dec 2026 09:10:21 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:20 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 1/2] clk: sunxi-ng: d1: reparent CPUX during PLL changes
Date: Sat, 19 Dec 2026 18:10:14 +0100
Message-ID: <20261219171015.1332043-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
References: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_091023_440849_CE13BF3E 
X-CRM114-Status: GOOD (  18.50  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The cpux clock of the T113 Cortex-A7 cores runs from PLL_CPUX, but
nothing moves it off the PLL while the PLL changes rate. Only the
RISC-V clock of the D1 has a mux notifier.

The T113 user manual (3.3.4.1, "Configuring the Frequency of
PLL_CPUX") gives these steps to change PLL_CPUX:
1. Switch the CPU clock to PLL_PERI(1X).
2. Change N and P.
3. Write the Lock Enable bit (29) to 0, then to 1.
4. Wait for the Lock bit (28).
5. Switch the CPU clock back to PLL_CPUX.

Add the same notifiers as the other sunxi-ng drivers:
- a PLL notifier that re-locks PLL_CPUX after a rate change.
- a mux notifier that moves cpux to PLL_PERI(1X) during the change.

Register the PLL notifier first, so the CPUs only go back to a locked
PLL, as done for the H616 in commit 0ec5e7572ddc ("clk: sunxi-ng: h616:
register CPU PLL notifier before mux notifier").

No device tree has a CPU OPP table for the T113 yet, so cpufreq never
changes PLL_CPUX today. This is needed before one is added.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
index e83d4fd40240f..a69eaaba6c3b2 100644
--- a/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
+++ b/drivers/clk/sunxi-ng/ccu-sun20i-d1.c
@@ -1342,6 +1342,19 @@ static struct ccu_mux_nb sun20i_d1_riscv_nb = {
 	.bypass_index   = 4, /* index of pll-periph0 */
 };
 
+static struct ccu_mux_nb sun20i_d1_cpux_nb = {
+	.common		= &cpux_clk.common,
+	.cm		= &cpux_clk.mux,
+	.delay_us	= 1, /* manual doesn't really say */
+	.bypass_index	= 4, /* PLL_PERI(1X), as recommended by manual */
+};
+
+static struct ccu_pll_nb sun20i_d1_pll_cpux_nb = {
+	.common		= &pll_cpux_clk.common,
+	.enable		= BIT(29), /* LOCK_ENABLE */
+	.lock		= BIT(28),
+};
+
 static int sun20i_d1_ccu_probe(struct platform_device *pdev)
 {
 	void __iomem *reg;
@@ -1389,7 +1402,15 @@ static int sun20i_d1_ccu_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	/* Reparent CPU during PLL CPUX rate changes */
+	/*
+	 * Re-lock PLL CPUX after any rate changes. Must be registered before
+	 * the mux notifiers, so the CPUs go back to a locked PLL.
+	 */
+	ccu_pll_notifier_register(&sun20i_d1_pll_cpux_nb);
+
+	/* Reparent the CPUs during PLL CPUX rate changes */
+	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
+				  &sun20i_d1_cpux_nb);
 	ccu_mux_notifier_register(pll_cpux_clk.common.hw.clk,
 				  &sun20i_d1_riscv_nb);
 
-- 
2.53.0


