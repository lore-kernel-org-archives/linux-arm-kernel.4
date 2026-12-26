Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AF1606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f7HfFnNM;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=e+47lbrg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tqm6dfbWGILT8UPbOYW8Dl0mfrNimkpu19jk62rhi48=; b=f7HfFnNMvNcxLR
	GhwMhtNyA46+rw3b5Avb6K8MT3qeaHZ3R0rcgfLaz5fBibTL7m2TcdCWVA7dXUZ1uH+QW1Ci+fqSb
	r8tmgKMEthWYeVY8v9oZVu0OwsTSyJXEWfznv7TUcRHZ/8xmxSANaYomJ8qJ2ilo4mkg8UZcKb6AU
	wOxM8pMuy2ay3l8GxVunJWbInEXjYWvGeR9w18KZYKQ0AFKp16uJkvt2gY00073Pdyp/amkYwP/HN
	D3rkD6uVnb1qwFgOXCQuvrvXNjaKfbYQ5g2CRWvgAbYq2FBpypGOzC4zmmYUEodk5WhcuOC+wDyuc
	zW+r7buxxyOrb04yK9Ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9g-0000000HCCX-2G8p;
	Sat, 26 Dec 2026 08:29:32 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9L-0000000HC4M-3Z3l
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:29:14 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so5515204a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273750; x=1798878550; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqm6dfbWGILT8UPbOYW8Dl0mfrNimkpu19jk62rhi48=;
        b=e+47lbrg4aSRFLLJtQmqmN5ed7ahG4QRgX0V51v6QO+Kr9rn3Z8oCI+fUqg6DMBkjX
         RgNy3953xk2FOaw1XdS2G4zfeSFPEsJeqSwRwFT19PzZzhmMWK66uR2/uzssDoLiYmrJ
         S9VD91UUiBR0oTmxHVRS7E2D61hqQr7OmiaUxk957A2CukIOQMKD/DbP+l5e4DInrHjx
         +zcdHK/imhv+Or+poFJKgbhnIaJSfZ9fDbJvIh/lxUEe7lkY61VyAaz77oY8sgiiAIGc
         0OmaVU3lxGbbK/g4tuexQPPcN5xLyCrtp7DqCaz+7k4vhgzWHU7seqIjM6jdk1It5RbN
         kdJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273750; x=1798878550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tqm6dfbWGILT8UPbOYW8Dl0mfrNimkpu19jk62rhi48=;
        b=WL+zfZMBRatn+K5ODxBgZkcPFWbhQHcu/rGEHof/2GP9bMu7fYnHvtg/32BJpFN3Ud
         0VixsZGhNhNFDNgjNfq5X5CQFJylzAhFUueMW4srfaXy1gXGLyPdec5nt2TbltaurRIu
         aTQhk51Jf71uRVLPbQX8qS17GzQXmrdZzIfquHcwy2i9bo9cINNELxcNYV93+DA4kamJ
         rBSpnZwmLfwhf1z4gPUZYG1i2CWsbr6lBNZ6AyaOc+1yWReZ4OpTXZfTaihoRz//P/Yo
         iQwFH2Z3p504UB7Psz0cCx3K8f0YR/y7sA7h6jgPvICWVSV9BXXJJnUJLH8t/Pg/B06A
         5AfA==
X-Forwarded-Encrypted: i=1; AL+hErFRw6LfORYLm3zOFtFRF1M1b4/tRf20XyaDkwF6n0Y/JDfLwzUskDby4zSxB7ZhClg09Ut/KT3gs6AQ1loWszlw@lists.infradead.org
X-Gm-Message-State: AB4q+uHz+uflmRlaD3jPi07jqvcPkyEsMrnC8qUc+FbXk4y/USpzFs5c
	tqdsJIN/rglgIoRrfRYXdt/XjOhB9Ww5KHXO/5M68oRXdu5794+gyDqnEoT7+FEpmvw=
X-Gm-Gg: AZFdTZfG3yQpqDCCsqrddgeXX3iWA/ePYbKmXpFp7NI9Akbi4/lNIh8o5+BJ67bqIKd
	v2cHlJPrtlXiadExaxoWrF6ftbpIez+D35UWZuux21CCriIT4YMPgQFnSCNpPnLYO8IxI5yPjTb
	oraErj4aR673aZCOlDhBP86w8z563YiL3rv8h4QWTArdNeDpK5AEIc3MJvx8JcnbGpALAnc1zHf
	11OYVK4gnS6HPl0Vm9Uwv5QVPtBt+bRpp7OryHps5CbFm1F0PQgTEEjYSLeZ9+fwer/tCFJaIU6
	rjXu+azFfJ1KgI1GikoHHi/WN/QrCkrsfb1RzCFMzYbgkxZ96DEawHyP+I1IDdoq7Pr7G4Q7/Te
	pLZoftSBmi8ktXw/2Cv9beCg/UOsdBLSEugBEZ0d5F3IUOrncgbw3Mi+BxE1Tnw2227+2HV2YCT
	3CIm8Excr0KUilndsiIRhBume/un7UfwrmzKVpC8RyaSxt5C5bjlceMqE1+npDLXSzK2Mz6j7Qz
	fZYjFFRRBj23I9JdrPUpx+T3A8yw3JZx/K1rs+SmaBoc3+X2cQ5yuBzKCqcAD6ozjnkK4dTiNRx
	QggrePW5vVH7T87kePKIACz4A1TmfjlzqcI97qzOno3VdLV8m6s7ls0/zshaPapgk3/kKPcDN5K
	2acI2n6su9nTYbDZmp2fti/PbziW2o4QAklDEWho=
X-Received: by 2002:a05:6402:4287:b0:6cc:db97:4d9b with SMTP id 4fb4d7f45d1cf-6d30055976fmr7747928a12.43.1798273750005;
        Sat, 26 Dec 2026 00:29:10 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:59 +0000
Subject: [PATCH v9 6/9] pmdomain: samsung: allow obtaining regmap from
 parent PMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-gs101-pd-v9-6-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
In-Reply-To: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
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
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_002912_009205_7D3EDDAF 
X-CRM114-Status: GOOD (  20.90  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


