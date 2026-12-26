Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860D8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1FWT3xDu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=df+XYT5f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=; b=1FWT3xDutkD67p
	HvJiXDl2KFsfksBddzVlSinXUXMe0a7Le4Boyh2szPYJBdfXgjaNLWmlCy9bwXlW0CLZg7bE25ERs
	n4w4v1RUsYLGDqKwNrE7uI66Jlnj6P+JfX5uSWBEL83OxxaO9IfR0hVq1yTjqq8QzHoeJgZrIJeCc
	lSX/Dq/jcROpKacngNpmuQYP6jdXAc5OgMByxehSJ8bA8BhvPP14q0CFJY+XQXKLjl9DWc/0Pik1i
	P7MHjjVlrPP4E5YUZpaNvbRP+Q6wP+5PmUFQ1pMkLa9uEL3QtiJklBOX2V7oxJvxmkCWOYW3k/7pT
	woavUC7yQDUCpmR4x5Ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNQS-0000000HEOJ-0W2M;
	Sat, 26 Dec 2026 08:46:52 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNQM-0000000HEMU-347d
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:46:48 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4f14c448f17so960331f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274805; x=1798879605; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
        b=df+XYT5fobdMuIxVrcyiw26q1KF8BEV6PRu9AeYe1khRAFbAdoWYSyJZYCsd8eX796
         7fWUoIJQjKtdaXXXuX6aQW+s6iixYBtQKujckAla51ELV64ppspcDdzWp/BadqHMqcuz
         yrLL6kpbri+/t+K+347BiRxHQMgZgckBmZnuWBLtj4UVVaWWz949AkAwJ0qoRVxX9fXJ
         NKBKv/51aA3cAbu00JJMDmoSyhM/gC9BO5Z9ifLQlenp07F+pJRptpywMpLvsy/LUudh
         caBDRR6JZgRIA1dCYeF/r6o4wHfnXy/eTsRdOSqvCMtNkNbyJ7vndtppK06jTaH4GhUj
         SRmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274805; x=1798879605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UN/k7wCGmB4hp2XqOsW/ybff6kDQgJYnAD01axcCRV0=;
        b=EL3MElSkwrRRW/v7gynoDZ12MAtTgsMwdoJwXK/khfhsBmbdF0fgvBPCeWqRQB1R+O
         ZtaWnQrDTJP3SQpAYfDLeGABrGkXhwdxbl1Omfrq06h2Id98wI+X8vy0fV/TlALQEbrq
         nZ7nszwthhX3Ha9//VqmOpN30cWNhuRyZVlHjCe3gqZcoj65Kqnx4XjxKj4oQW9//QHT
         pg9DmgeO8pKEa2v6q51MhCp/eMMhPWC9LqzrZLjLpa+oLdHKqE2MnUj1vjz5ZAGSBEOh
         3lv0M9WL8K9jEpKO1sxIwl9JDd18MBaYUvDvmWxICxSGYlkxUCblLDc+pTg8DvJVWYbp
         XWxQ==
X-Forwarded-Encrypted: i=1; AL+hErFt+7uPOS+Yz+dmHA5B91BBq5gUR3q4UTK/2juB5syECBYjOwNFImsqKz0ozU3LPNVVSqMLJiXzLO+4Ipl6MhAp@lists.infradead.org
X-Gm-Message-State: AB4q+uFeycsKQt7NYP3YhBr3vZ/wwwWs/dWcAFWj7sQh7Zg6syZ7LWjK
	niGDpCzn6ZojQdZ//f+y+6zEcSHrHY0yFkXINDn+p3gfz5vB8JvHrT/R
X-Gm-Gg: AZFdTZclHQ4YeX4z35nrQFRuIB7SlKNxmAN6KzW7S6fPRAuM0tNvO3fLg2LeQCJ8dNM
	flV9oDwq3XiChfXiFQqVLiku/HxGi0Ic2Yj+fmhou6mTtlIpwZudumy6V8CT3GnLZrN5kOEvOBF
	nmAdr4UQcobdMULOM2v0G8Cc9h9p1cDosHz9XIZkgI/2kGg8E6ZkplS/iEDiSE8ry3Xccf/MKh2
	2Qay2wWpv1q9/5HhdkZ2x4alnf14T62IwETUIYLqkjVIridi3uopxd3pkhXShKqKmp+Yz/IUN3X
	ovVCtQAkHnVccHIfAB4awuCPBjUyCvCXbEcOCG+o1HIIYLj3UkpXiMRDlCNPHLCPoR0QwZD2U8a
	SDfpzS66F29bh5N8x9CzpRQ0P/ntueiV6dNoV3kwju9DXFQReVuOq4SgwBDANqhHEe5bJnt/5v8
	KOHanys35xhuqV5Et9ZMtN+zMXEm4TjT4CaaiG+zQVmU/ycRoLo7bHll3zTr6OBp0D/kDeMTe8T
	skGP/NAB5PVXNtpiwPl95h88imESF0HeTy7fO87lnMUpWR18qO/50IHmFx3jp/9t5XoQieNc7JP
	ozm+PHPtSJ3sDWE9NJhC/5DNyW6GWs/405Yh0aOGvKasrPEjUW8MgK7hBgPfhhKkJST9xFBIaGG
	6/6/SjZZMG2EAXQ3w7w==
X-Received: by 2002:a05:6000:288f:b0:4f1:3e1b:1d67 with SMTP id ffacd0b85a97d-4f13e1b1ed5mr19333189f8f.21.1798274804679;
        Sat, 26 Dec 2026 00:46:44 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:44 -0800 (PST)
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
Subject: [PATCH v3 1/2] clk: sunxi-ng: d1: reparent CPUX during PLL changes
Date: Sat, 26 Dec 2026 09:46:38 +0100
Message-ID: <20261226084639.784618-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
References: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_004647_063826_1B7749A6 
X-CRM114-Status: GOOD (  18.22  )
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

Add the same notifiers as most other sunxi-ng drivers:
- a PLL notifier that re-locks PLL_CPUX after a rate change.
- a mux notifier that moves cpux to PLL_PERI(1X) during the change.

Register the PLL notifier first, so the CPUs only go back to a locked
PLL, as done for the H616 in commit 0ec5e7572ddc ("clk: sunxi-ng: h616:
register CPU PLL notifier before mux notifier").

The D1 and D1s already change PLL_CPUX today: their CPU OPP table
drives the RISC-V clock, a child of this PLL. The driver waits for the
Lock bit there, but skips step 3. The PLL notifier adds it.

The T113 has no CPU OPP table yet. It needs both notifiers before one
is added.

Fixes: 35b97bb94111 ("clk: sunxi-ng: Add support for the D1 SoC clocks")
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


