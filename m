Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B562F606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 20:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V2KZ+qQt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jy08k0bq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JcG6PEvepD8ZLMdIPy+vricEIuYsp5P9RaoprH2rL8M=; b=V2KZ+qQtMB0wPzMNzsWsypNKW9
	5jzndtevWsKnTw2G1uUrXKLH7eoFQHpGf3h9Ng2CONm3pXKxpFKoymsvuQZNZ+ZK7wuRfbX4wq9Vs
	Ufj3zPW050dcdr1+cVo9AEOCvQZh9+gaVbDrFKfintLCLFIO/Xfg8QZV7SyFqihy7va0Wquosg4jj
	4hb+I25ryqXSolHL+5WOwb2E4eCnkbdRpY6YKqqxNBARTuMqdDjSniaSyanrpH4lN9Xqswb0nfpop
	6HkK65v4ixn5RXjUsUDGcqOXU6L7INB+Aa5OdnYxOZ4UJnPV7jhmHbfQBixikZ3pFeteROkSLXKBh
	N2rxjtjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkiX-00000002PZP-0ORd;
	Sun, 29 Nov 2026 19:37:45 +0000
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkiV-00000002PZ3-1H8m
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:37:44 +0000
Received: by mail-lf1-x135.google.com with SMTP id 2adb3069b0e04-5c17ef1e18cso6309212e87.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 11:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981061; x=1796585861; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JcG6PEvepD8ZLMdIPy+vricEIuYsp5P9RaoprH2rL8M=;
        b=jy08k0bq1Z/JXLAW6R8RzxTcIRX3qX3CEY8bsun4+hzDsP2bqZkQ4rrzYNsGA3e5DO
         3utKV8mjT3IKxBsmAi8+smMjSvyxSElc6jCvd0J9Z2ojkQ/1HuIvGqj1qhd/QQfxkwxj
         +ce5JYMDwIwi53im46Ed2D0ydZogu2QWYoQf0GeDK3QK4bMs3mUPOmpSjB5Hhfe7vW43
         ohW9nj3JR54AFvtwLbf1Fc73tko2yKXTz6orrByYbQLDlaaoy0c9MabBTBAZdak07Szj
         EAAlDhoXiEXqZWODxeLZnihzE3FG14N8DI/cflEYiyikM9q94hTWczpPzbB38QqOUzfp
         kteA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981061; x=1796585861;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JcG6PEvepD8ZLMdIPy+vricEIuYsp5P9RaoprH2rL8M=;
        b=bWbeo+4HJdyOEV8Xs/4a92uPTzWuzUG/7yNHPh94C/bekkKki/dqoizfQ+V996yb6s
         7bY7prUCV4rywnulwCNSwGcipY63IzFNikGcDiJ+5U1z2ip1Na1KktD+KUoTfK5Oi0oQ
         8GtGZvS+TJgLR4yOuLZsN+Ui7W7tMq6wY97yQ7mUeJcsyZo/ImQAxH6pON22cFBIIetl
         MrAWS5zBZRbk1tiI6mzcP0RnDr4q4nJR06EtGaUs+6CL1flviVkz0qKX67ERzGXsL7UV
         Jy9/LYt2rln22vd1JE9CQgIqzJoYGFUmvnSrp7ljVG+PGiZcpiCPzJKx63mFQ4hoiCBS
         mKGA==
X-Forwarded-Encrypted: i=1; AL+hErEHkngipAbCCLcfbfxxeo6smhwmmtejhfsBB+yBQteqBcyTUSXQim2VOJtmDGMHJy+AbjVvZp2+jpyAbXhIcx6N@lists.infradead.org
X-Gm-Message-State: APuU4Z9jmcEr/4dc752TFO+UXzntIL7q59EPswSgPiOEslkZtFt9+s6G
	76FbHoSQ0sHzvuNGv62KGZHzDNmgPBsvuoGSQqCLvBuvyk6pWPvt9Fyf
X-Gm-Gg: AZFdTZc+oTiHw7CrmZrAMmxd2lFCSLBnqUk3tgomwu48e7SzTwxN4YTogMgd/fiQkfR
	5FnMqRjmBl/XO7L/nm0h58AkXDAEh3cVrD/Mpx+oqZCEgG/mrk4Sm9pjZ8dxt45yxNDoDnSrT7X
	/UX2Mk3rSlMUoMoWhj05ghhhKkrAIHAvBQ7AaOBCSUwugBUgogIOzIXSy1DZ0wWRTutNHFSIK5x
	MHPv3TxHF8p58mYk+uVHVrrBYPkFgV+klJ81uNRqFcF8TWskyqZ1DhV2iYGSa4P80XxxnN+BeI5
	utBR5cMLAX84r/qrSt5Af7VtXT0hZt6YSvWDQpn2mOjAuDNIeilrVygpevgYKaMmRKJDS+dciKY
	X8Mi0Qj6lIGf1GQPLugkfN5WaXftuMDPA/6EsIq/xmqWopRrK++nBPycfysV1WmojqwPO+HHGWc
	/G8XESVyqfc4twdE0dnrKQ6rqYOx7UexzfejxOJrjjZSUBV2GK/2OGHEwaavsuA+PKDdmpcxX6v
	hdS1WzaOeUKgtKlV8vqiXjBnXn2N/igsV+W86aUwLmjGPLv3gzPKj7z2xr5n5GI4p+285JiFdiv
	PNbSEiwfIgxhxRkK36j2X9c2IABdA2M=
X-Received: by 2002:a05:6512:3a8b:b0:5ba:4408:77fc with SMTP id 2adb3069b0e04-5c1bc89cc28mr8843084e87.64.1795981061150;
        Sun, 29 Nov 2026 11:37:41 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.37.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:37:39 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Peng Fan <peng.fan@nxp.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-clk@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: imx5: Check the IIM clock before reading the i.MX53 revision
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034195.2.4863762640537317638.pattern-ext-124.21@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113743_360718_3720C84E 
X-CRM114-Status: GOOD (  13.32  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During i.MX53 device-tree boot, mx53_clocks_init() reads the silicon
revision from the IIM after calling clk_prepare_enable(). The IIM gate
registration can return an error pointer that clk_prepare() dereferences.
If a valid clock fails to prepare or enable, the callback still reads
the IIM without acquiring its clock and then attempts an unmatched
disable and unprepare.

Use the existing registration diagnostic and skip the revision read
when the IIM gate failed to register. Log prepare or enable failures,
and read the revision and release the clock only after a successful
acquisition. Continue USB and UART clock setup in all cases.

Verified the control flow by source
inspection, cross-built clk-imx5.o with ARM imx_v6_v7_defconfig, and ran
git diff --check and checkpatch. No runtime or hardware reproduction
was performed.

Fixes: b8d4176fa59e ("ARM i.MX5: implement clocks using common clock framework")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/imx/clk-imx5.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/imx/clk-imx5.c b/drivers/clk/imx/clk-imx5.c
index 9c5f489b3975d..d3fc9fcd8ec2f 100644
--- a/drivers/clk/imx/clk-imx5.c
+++ b/drivers/clk/imx/clk-imx5.c
@@ -472,7 +472,9 @@ static void __init mx53_clocks_init(struct device_node *np)
 {
 	void __iomem *ccm_base;
 	void __iomem *pll_base;
+	struct clk *iim_clk;
 	unsigned long r;
+	int ret;
 
 	pll_base = ioremap(MX53_DPLL1_BASE, SZ_16K);
 	WARN_ON(!pll_base);
@@ -602,9 +604,16 @@ static void __init mx53_clocks_init(struct device_node *np)
 	/* make sure step clock is running from 24MHz */
 	clk_set_parent(clk[IMX5_CLK_STEP_SEL], clk[IMX5_CLK_LP_APM]);
 
-	clk_prepare_enable(clk[IMX5_CLK_IIM_GATE]);
-	imx_print_silicon_rev("i.MX53", mx53_revision());
-	clk_disable_unprepare(clk[IMX5_CLK_IIM_GATE]);
+	iim_clk = clk[IMX5_CLK_IIM_GATE];
+	if (!IS_ERR(iim_clk)) {
+		ret = clk_prepare_enable(iim_clk);
+		if (ret) {
+			pr_err("i.MX53: failed to enable IIM clock: %d\n", ret);
+		} else {
+			imx_print_silicon_rev("i.MX53", mx53_revision());
+			clk_disable_unprepare(iim_clk);
+		}
+	}
 
 	r = clk_round_rate(clk[IMX5_CLK_USBOH3_PER_GATE], 54000000);
 	clk_set_rate(clk[IMX5_CLK_USBOH3_PER_GATE], r);
-- 
2.34.1

