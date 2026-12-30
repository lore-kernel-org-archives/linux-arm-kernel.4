Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE96606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cc+hvszk;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RPjFV2F8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iBlv0viIYEznP4dtSAnHUY2XFXSeU+NXKJ4+QRLzCnw=; b=Cc+hvszkscTeiT
	ts10GV2Z43f7J3HzzjnVsB7pIauLzm7J9GwrUcJ5cJwGQa+FQ8w31x5Z9Byu0yy7q6b/E7M4Ol9k0
	E69/dzfQyhftIINKCYMV+7xBpI1o7r7Stqq70J5MY9GFMvNuKtMa7fYn920R2GmlECKJdHVGcD262
	PfRwJ0rjt/YKJYH+PGcljk9Ouuli1Wmh4QvjDKwwuHOK4lRnUii+2Suy2e/g5A3NCIpWAogfqen6N
	N4ypNJyASivYOVkgLOhaWYCvPkGsfmLRX4HpHNQXYZmtfT3m+xLQcHlGZu8hVoGrSqijr07V8BlLr
	XtGu7zxrQQs0wViLGdfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCY-00000005SgH-2BzQ;
	Wed, 30 Dec 2026 10:46:38 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirC8-00000005SPA-3MFC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:46:14 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso6854476a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627571; x=1799232371; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBlv0viIYEznP4dtSAnHUY2XFXSeU+NXKJ4+QRLzCnw=;
        b=RPjFV2F8xEeKJC2CeQhuAu90KarZAHGvnxoe1v4ygBeib0lMSdIrbBFKpraWoL0ZfQ
         M3hJ8rXTjxWiLcQBOKBKTleB/0cv7fD0fBGy0RubSRKg0DsRGSB0heRSC1Lyvk1cDPO9
         udxE5Mwj1vhZXYu8bG8WLe6M8NuKKqPQUk5/O4hIwU51XcSpGlJ5dztfuBlEqqpzXFPB
         fWCaqWNj4Um9JcJkr79nLa733Ss9FPn+tPpG6BUHz2ysKEEEhQPSYdVBiOhXWYOwCTkb
         H2GBkRzVi98RJi9FPin84hSIalTtCjw4ccNC3EHUNnKBBPdE0caJEh5aryGhpz3lBCa3
         wsIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627571; x=1799232371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBlv0viIYEznP4dtSAnHUY2XFXSeU+NXKJ4+QRLzCnw=;
        b=YjQrpfsjLkP+qEWTgvtPxMn5we2PYHSsRHPPe0xrBV0F3cc+HgjT43xeZRqDpKIfXE
         wglR9oO0EATZpxUGLIGD5dhumhNR8axrnZZv5sAz6paP6EHXhkWYEuRCpd7KSDcXUICZ
         A5NmpMJ0+ZNga4sZZzRee61wixOqbcYqbEO0UCAI60LnnkeByjwJkdoVx78jRjVmI3RP
         ccmGLp3j8cB38/rCTjflqBPPbl6D01l1NxmNtpv8X1KjiI07GPgZ+D4PZg+rSuiWsqGc
         9A+uXwzyB4Lg+b8hgdQ0PkFdfV6qkv3IPtMXEaWk2rboqz50wWWw78GBkkjlWGZD8ZKg
         +R7g==
X-Forwarded-Encrypted: i=1; AL+hErEbPNm+W3ZzMLwsAVq0w/RuU6IzkVEjSDwjLeCY3JcsXNaLDaxP3ccUO+ilmFILwReN19g9kVCdVAk383ojUzEk@lists.infradead.org
X-Gm-Message-State: AB4q+uFasdSzt15y62v62pcHo3M8ByTSV5Vf4udsV4NNK4Pa49xCScKD
	dj0p0tCBcXBTZ3NWjw/TsDYFAmbSV7jen0dnt6+/A6LlwSIY025vBpLmQBlzdFaqFbM=
X-Gm-Gg: AZFdTZfFG/yPH3f/xeid2hk+fkJyzKGuy4fwAsz6WPUJqI8Cqdi3/FVP0xJ6UgTJetS
	ZjfLlFMN3Y1rJB6nKrSnRe4S33DPpP6N/U2QFIqwxVJq38LKvxUVb6X5UXRjNkw3ucXfSyfsW1c
	hMyGxNnXAi4eKyQ3xL7Xrbs5IMsVkX59MPKfP7RaziMYRBSAmZPTzJzWtifKgCjCmahmgMI9f5f
	lVa+vNzjy2bmAswOnscjNEnIfOlmcFT7/Uv8lc38UjhhiiPaq5IyE6hHInyw8L7u/bwb0OFF5+f
	74Im2Tm9Xc3HCYIXaFwpuOTKdiwS2/IE5uWnOClkegEsqH4qQ+juo8I1J9Qm33F0l5fdvacEAsS
	X1DsCTJHJ292VS7y0+okTx7BUqVonKbBAcCXeelxQ93YG7W0lM4w8G1oRcC3Z0vjMYU7udonrLV
	DxkDjpIONNyauFRNWKHQo8UvJ3eaku0yeygn+14lpVaelA3XNVpoji3Gtutrbh6trHbTeHR5r4g
	kW1oL1zANMylRwzBUR54lvLloc7YcKAbn352FIG/LySRFNrRyfvnuy0ddIZypLXTFTLmCFh+FFf
	0HbkdinSMtkk9lRWLMkzBrqOaUopMJqsH6wJwgh4LOH80HbYPw0HhaUOO+xB/vVwIj60yz6Aycl
	lSgseDrHuNdpSSQ/9nUSliWvpF2TDA4WHviKQfJu4vVG2NoUq6ljJWhqlZGhG
X-Received: by 2002:a05:6402:5003:b0:6b8:854:da16 with SMTP id 4fb4d7f45d1cf-6d2ffabcff3mr12834688a12.18.1798627570723;
        Wed, 30 Dec 2026 02:46:10 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:10 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:07 +0000
Subject: [PATCH v10 6/9] pmdomain: samsung: allow obtaining regmap from
 parent PMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-gs101-pd-v10-6-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
In-Reply-To: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024612_864920_C85B5F21 
X-CRM114-Status: GOOD (  21.25  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On platforms such as Google GS101, direct MMIO register access to the
PMU registers does not necessarily work (writes require Arm SMCCC
calls) and access must happen via a regmap created by the PMU driver
instead.

Add a use_parent_regmap flag to the device match data and obtain the
regmap from the parent PMU node when set, computing the power domain's
register offset relative to the parent's IO resource, while keeping the
direct MMIO regmap path for existing SoCs. Select MFD_SYSCON so
syscon_node_to_regmap() is always available.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/Kconfig             |  1 +
 drivers/pmdomain/samsung/exynos-pm-domains.c | 45 ++++++++++++++++++++++++----
 2 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/samsung/Kconfig b/drivers/pmdomain/samsung/Kconfig
index f7f21953ccae..fa22b1d8d5e0 100644
--- a/drivers/pmdomain/samsung/Kconfig
+++ b/drivers/pmdomain/samsung/Kconfig
@@ -4,6 +4,7 @@ if SOC_SAMSUNG
 config EXYNOS_PM_DOMAINS
 	bool "Exynos PM domains" if COMPILE_TEST
 	depends on (ARCH_EXYNOS && PM_GENERIC_DOMAINS) || COMPILE_TEST
+	select MFD_SYSCON
 	select REGMAP_MMIO
 
 endif
diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 7c0237aae31c..a0e42943624c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -14,6 +14,7 @@
 #include <linux/io.h>
 #include <linux/ioport.h>
 #include <linux/limits.h>
+#include <linux/mfd/syscon.h>
 #include <linux/minmax.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -25,6 +26,7 @@
 struct exynos_pm_domain_config {
 	/* Value for LOCAL_PWR_CFG and STATUS fields for each domain */
 	u32 local_pwr_cfg;
+	bool use_parent_regmap;
 };
 
 /*
@@ -177,9 +179,13 @@ static int exynos_pd_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	/*
-	 * The resource typically points into the address space of the PMU.
+	 * The resource typically points into the address space of the PMU and
+	 * we have to consider two cases:
+	 *   1) some implementations require a custom regmap (from PMU parent)
+	 *   2) this driver might map the same addresses as the PMU driver
 	 * Therefore, avoid using devm_platform_get_and_ioremap_resource() and
-	 * instead use platform_get_resource() and devm_ioremap() to avoid
+	 * instead use platform_get_resource() here, and below for case 1) use
+	 * syscon_node_to_regmap() while for case 2) use devm_ioremap() to avoid
 	 * conflicts due to address space overlap.
 	 */
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -188,9 +194,38 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (resource_size(res) < 8)
 		return dev_err_probe(dev, -EINVAL, "IO resource too small\n");
 
-	pd->regmap = exynos_pd_init_regmap(dev, res);
-	if (IS_ERR(pd->regmap))
-		return PTR_ERR(pd->regmap);
+	if (pm_domain_cfg->use_parent_regmap) {
+		const struct resource *pres;
+
+		if (!dev->parent || !dev_is_platform(dev->parent) ||
+		    !dev->parent->of_node)
+			return dev_err_probe(dev, -ENODEV,
+					     "missing parent device\n");
+
+		pres = platform_get_resource(to_platform_device(dev->parent),
+					     IORESOURCE_MEM, 0);
+		if (!pres)
+			return dev_err_probe(dev, -ENXIO,
+					     "missing parent IO resources\n");
+		if (!resource_contains(pres, res))
+			return dev_err_probe(dev, -EINVAL,
+					     "resource not within parent\n");
+		if (res->start - pres->start > U32_MAX - 4)
+			return dev_err_probe(dev, -EINVAL,
+					     "resource offset out of range\n");
+
+		pd->regmap = syscon_node_to_regmap(dev->parent->of_node);
+		if (IS_ERR(pd->regmap))
+			return dev_err_probe(dev, PTR_ERR(pd->regmap),
+					     "failed to acquire PMU regmap\n");
+
+		pd->configuration_reg = res->start - pres->start;
+		pd->status_reg = res->start - pres->start;
+	} else {
+		pd->regmap = exynos_pd_init_regmap(dev, res);
+		if (IS_ERR(pd->regmap))
+			return PTR_ERR(pd->regmap);
+	}
 
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;

-- 
2.98.0.rc2.307.g244b56dba8-goog


