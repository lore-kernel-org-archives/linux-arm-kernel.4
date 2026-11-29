Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CA4606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 19:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v9haNqam;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJxbFJMW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HO5YFMWvn/yBF2dLUIv2PwuKmDvLW5aFhtT111wxskU=; b=v9haNqamlE0Mo/gAQkcBd0+7B/
	GsBQVRLzrkzItu1CSXuXoQbmpTIRGq7xFSQexPWBLyf0O/AOki37vhoPFUnBfVyjVm454JMoS/mcU
	ZhySRLtEvfhhqPW1r+skKDwgnFlDjnH8ftY1FK/mJLtMnzhXrJWtDDTHj3fs9Qg3C4CruoLIvdRAH
	hGmUYSf1Ubt7tiVwwjLvRPvD5rZj6MthEEVJlwyFcZtKQ1FdCzBugOC8R5ffWRiZ4/+6z+8N54A7e
	MpUKEV4xPkNG30VDd566ZtJSTssV7nGUQMjPT8h1uqdemflVY+X+BnLx9O5MbLgI4jwNo2gnf1d9a
	QOQCJU5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkj3-00000002Pip-34Wn;
	Sun, 29 Nov 2026 19:38:17 +0000
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkj2-00000002Pi0-0xqN
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:38:17 +0000
Received: by mail-lf1-x132.google.com with SMTP id 2adb3069b0e04-5c148d4dbfbso8012689e87.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 11:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981094; x=1796585894; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HO5YFMWvn/yBF2dLUIv2PwuKmDvLW5aFhtT111wxskU=;
        b=OJxbFJMW8od/3nKb/BcLfEiIXdfUNQiSDLug+RXnt91l4CbyF8NMzzJcsn0a+D9WQN
         1d8ISaeOu3iSuH8tSUdu/fVGoeyoyNbsOFRaxWAZELSUG6DLrsy5w/l+sS60oznBaMsd
         /CV6sRdbnDwj8a9SAtvuSIw6tAxG7SqxVydtQa593sTmgCPPxlMGt3rI5VI2tENO7V6L
         jeOuvq/U9EoszQUHrhhOgl9h8Tio5wTiESjYSpfWiBBSfYXBu4NQej0dVAagsJ8xNO1l
         bXhJ8KFbvRHfWRVxmw3BgEzlwB7FSZIwTlkcx0q1Fta5gl8QYD1kMtX6eWdfJL5dkTBT
         PV2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981094; x=1796585894;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HO5YFMWvn/yBF2dLUIv2PwuKmDvLW5aFhtT111wxskU=;
        b=QXN8sokRzFNi2oyV/ChlOj2TWQXn/6KZv2cfoQbkdbTMqFNWPgc73tOCTBpl41idMf
         oPI3xM1OzTxUVXFQaAoLR5rVY63i5tiqNTt+1h+ZyfdfrCCQXiR1fA+DWLSasDTLGFB6
         ndYrgJJ69YmJMA1gPtX59aJYoUl6YK4B09liBeo6RbN9RBLXZrdxC07gEKFZ69ARwgsn
         FTj7CmsKwLYJsOOXEbjDnsnVbLAiw+AigjB9SewoKJEjBjnQRakUfAJi+0jNM/rG8l4W
         yTDwZPVWbFCF9o50rUemyDW3nxfVOzGu545a4rtCQ5dJH0iCPVog2SXvZugH0MvbtgO+
         5Jew==
X-Forwarded-Encrypted: i=1; AL+hErEJ7otErAbcF4J4Bn1Msz2ihmRszf4Iec67m+QN2PyCE7eRB6m/5KO+COSuAhsU21yFySmyvv4t6b8zvus3uQyV@lists.infradead.org
X-Gm-Message-State: APuU4Z/pNW9bp+OE5UoeYb8EX664aYkUxH+ObZXcHM7a6HFGn8SEVYFM
	dDna9MYRRi2y9436wc4aYO8E12VYTo9nWzWna4FI5NapCVXekZuAwKTZ
X-Gm-Gg: AZFdTZfGGXRmvXkWdhs5Q0+o8IcBnA/ScyAkwNo7FpuMg7Wu1Yq54F7r+jqTQmniHrE
	RJjfHsWeMtWWGFkqwviW2r490EajapfZ103vrW2p318BBLAWyFIjS/afarbHCN6JrrE9HCWTrnh
	ml4x1R6+om40aCtJcyyY//tPTpNfCd0HbRHqhBnUxl1Rj6qoyotEncKmJpWCp8vvnGUEjHO+9JI
	0ZeyggAKM8BZ2JUUgWzsShHlyuqxV4Y8DVKCTPj5WqClyikOxkd7wqLiPpPZICK2fs4rc1SSgAF
	mPXfS0AuUMEb5dpS0iiITbIkzousrPGR+EcByEc38MUL3NAsqG45kystaAzJEbqsuztHXhB9kN9
	dhW/MCnALstGGBpxRj2Z65G9HeKgKpr+pKOIzVmqGJtQrQz1megmRc4kqvjlKi78kcNgzrFNQM5
	wPThwHdPoJyFDHo1TJ8d9TR1D/CG7vpICTr1o4qGSFkq3hr9GktKaOGIMOsBwSLz6gphi7xLhqL
	m64D3PRyU21/7D8/nBYWD+JfggO0pJPsOVxgWZ3mSifXPQCK+xYG7vUXKmOtdfL9VtwXGMC43B2
	LXmB7zIbSGjoIoc6KI75q54i0wYTZg==
X-Received: by 2002:a05:6512:224d:b0:5bf:d0d5:3b12 with SMTP id 2adb3069b0e04-5c1bc805a72mr11263152e87.42.1795981094205;
        Sun, 29 Nov 2026 11:38:14 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:38:13 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] pmdomain: imx: gpc: Abort power-on on reset clock failure
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034233.2.15063208684049946861.pattern-ext-127.22@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113816_289885_F3E574F4 
X-CRM114-Status: GOOD (  17.22  )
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

The i.MX6 GPC needs the domain's reset clocks running during power-up
so reset can propagate to its peripherals. On i.MX6SX, the PU domain's
GPU clock can fail to prepare when it uses a PLL3-derived parent and
PLL3 times out waiting for lock on first prepare. The driver still
requests power-up, disables and unprepares the failed clock, and reports
success. The unmatched cleanup can trigger clock framework warnings.

Abort before issuing the GPC request if clk_prepare_enable() fails.
Unwind the previously enabled clocks in reverse order, call
regulator_disable() if the domain supply was enabled, and return the
original error. Have both DT initialization paths release their clock
handles and return the error before initializing or registering the
domain.

The tool traced the error paths,
ran git diff --check and checkpatch, and built the ARM i.MX6 GPC object
with generic PM domains enabled and with PM disabled. Runtime and
hardware reproduction were not performed.

Fixes: 00eb60a8b4f7 ("ARM: imx6: gpc: Add PU power domain for GPU/VPU")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/pmdomain/imx/gpc.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
index abca5f449a226..d881e4d61a40f 100644
--- a/drivers/pmdomain/imx/gpc.c
+++ b/drivers/pmdomain/imx/gpc.c
@@ -101,8 +101,11 @@ static int imx6_pm_domain_power_on(struct generic_pm_domain *genpd)
 	}
 
 	/* Enable reset clocks for all devices in the domain */
-	for (i = 0; i < pd->num_clks; i++)
-		clk_prepare_enable(pd->clk[i]);
+	for (i = 0; i < pd->num_clks; i++) {
+		ret = clk_prepare_enable(pd->clk[i]);
+		if (ret)
+			goto disable_clks;
+	}
 
 	/* Gate off domain when powered down */
 	regmap_update_bits(pd->regmap, pd->reg_offs + GPC_PGC_CTRL_OFFS,
@@ -126,6 +129,14 @@ static int imx6_pm_domain_power_on(struct generic_pm_domain *genpd)
 		clk_disable_unprepare(pd->clk[i]);
 
 	return 0;
+
+disable_clks:
+	while (i--)
+		clk_disable_unprepare(pd->clk[i]);
+	if (pd->supply)
+		regulator_disable(pd->supply);
+
+	return ret;
 }
 
 static int imx_pgc_get_clocks(struct device *dev, struct imx_pm_domain *domain)
@@ -191,8 +202,11 @@ static int imx_pgc_power_domain_probe(struct platform_device *pdev)
 	}
 
 	/* initially power on the domain */
-	if (domain->base.power_on)
-		domain->base.power_on(&domain->base);
+	if (domain->base.power_on) {
+		ret = domain->base.power_on(&domain->base);
+		if (ret)
+			goto put_clocks;
+	}
 
 	if (IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)) {
 		pm_genpd_init(&domain->base, NULL, false);
@@ -207,6 +221,7 @@ static int imx_pgc_power_domain_probe(struct platform_device *pdev)
 
 genpd_err:
 	pm_genpd_remove(&domain->base);
+put_clocks:
 	imx_pgc_put_clocks(domain);
 
 	return ret;
@@ -375,7 +390,9 @@ static int imx_gpc_old_dt_init(struct device *dev, struct regmap *regmap,
 			if (ret)
 				goto clk_err;
 
-			domain->base.power_on(&domain->base);
+			ret = domain->base.power_on(&domain->base);
+			if (ret)
+				goto put_clocks;
 		}
 	}
 
@@ -394,6 +411,7 @@ static int imx_gpc_old_dt_init(struct device *dev, struct regmap *regmap,
 genpd_err:
 	for (i = 0; i < num_domains; i++)
 		pm_genpd_remove(&imx_gpc_domains[i].base);
+put_clocks:
 	imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
 clk_err:
 	return ret;
-- 
2.34.1

