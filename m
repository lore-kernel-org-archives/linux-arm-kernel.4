Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336FE606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bKqP53un;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=G0LisovI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NsJfKgkUlDqf7BLApOUuUX2/jT46ZlmPTLTy83XQVYE=; b=bKqP53unGoY+EA
	VjPuMTH63QXTkbE/AHUeC35DpGxFMGoLKIheVcWwMmElZ3JzuG5YBdvzVj8how1HRwF8LG6hARow2
	WWAeck1r71Z9FI4MeXB580vlRC7uhvpAXbO6yOm2IwmKxpy+vt8zKNPn4Xp5NKoNBzrOpJHmMcubL
	UHutcn8IzHrpTO+PBu+fxkWNocMcXFP3VAmjHGfDfqCojVlWnwLdRxR0RjmWkxOhbCIqc+5QQEt1o
	o+++fY6qZjR8HPRFHkhZv1YRivQt0QC0CbhKH1cUTqgThTEdG+oIjEdFTZMID7LOOk+z9pvH8rPv1
	j0O7EYSN9+lPCMMmfb2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9h-0000000HCDE-10tI;
	Sat, 26 Dec 2026 08:29:33 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9P-0000000HC5x-0ob7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:29:16 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so4986591a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273753; x=1798878553; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsJfKgkUlDqf7BLApOUuUX2/jT46ZlmPTLTy83XQVYE=;
        b=G0LisovIOHjAE2t2jlAG6Y8KhgiOpvbwG7nuLlYLWQ/b2huxKqdpdATWO9rsRABV4U
         5WPu9a5OgiFl90SbZ/rgQgWflceAo3bFWxUOsgXtrnRyKuRQwOxKjINpmNoD3TykOcWF
         SntH5hkfU6Xirnx7rE86xWNSdu4lrFKQ1HtGo7ZhrOUL/DpBCQMcPbKVvgvTgytgavkJ
         f5+x72OrZibAjHCVoQBrWQFWiuVJKzTf5ICNErHJw4YgAB7AfKJbCMJthskM6vdq+AIf
         Y5XPWg2flCXrHjzxZoUhiLEdRXzvauY+k7F3kMP6aVO9KGfxvFsQxBOldtZpldN3f5ql
         ZeLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273753; x=1798878553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsJfKgkUlDqf7BLApOUuUX2/jT46ZlmPTLTy83XQVYE=;
        b=H4dqdh5mYy1+S9auotco+Kx6QHgGg+gmEZKd/90uh3mRTsWPKIBCVIytzaOMmY2bGd
         sFHtaz6fxEuqTetaQr2I/Z1DQilo4wMx9FMc07Q3cd/JtK7bc3DjXeNzHyV+PyQgpeJH
         wHMOwtAxzRuzfOA027U7tm5u7VApuv/Zc5lGP+No074TLC29b9T6xzKuSctyQ1ygs4CY
         DTCRo/4ds/JuTYXhnzizXU6fa+1lAIwpOCzAxm4K4CBS2rvNhFIwkdLVJa11/RXi2TAi
         5NpusKiO8E1l1/DF4rMVDJvF4YmBgbxGNZdphae8jYCKe8XzmaODps3/i+OdMVFRmOXq
         YlDA==
X-Forwarded-Encrypted: i=1; AL+hErFr8iZN8sNJwmIjo1exAg5NJcwMWJ7l+a/LNTPVy2GYwbB899EAuRVtRupOEiw8hiF0HNTjarsggy0ZHYPKPvWd@lists.infradead.org
X-Gm-Message-State: AB4q+uEMFCrzG+bmrDHLAIOvj1unC9Ktlp/WqvnOSCOn8fQ25sYs1ZN4
	q4Xae7megPJRlvLlUJMc6vnDW2vOxTr0yt/ffOG6Rc9sTfd3pLlxZr97gk8wjvuG1II=
X-Gm-Gg: AZFdTZftJ0w38Ch2WvrZoeK7xKBvEjDaTP38sSBr/iv6CM/LiIyZxxhanFCodTjc4lO
	Cw/raWXwIWTynfLBSnGT/YrWy5rhWOSUIkBeRf1yn2ciygK72RqqiEzlu4UJ/wnuJcUqw5FcH2y
	Cm19wqPeMM2yyT9yG75uENVjsDhcL+17TRcTWM0ai+5GWrCWXBtOv+r41p5yKN2pdt/m51PIwL0
	JntsItTHIpb2m031nMwnnMgkfna7onmkQC6enjISxsR4gSZqIesHodfiv0rXcGE2Hp0/eq07cbR
	ES+O6aw2KF2/5QJ5tjQdLz2VAxBC51dOMIcazDO1juHWvXth/zYjV7twFKH+1KwdzN5rSkRYzvN
	/JoO49qDN7bTP8Z1LpeVWbWgfDDju5C+G+Y3BEtFDyejTZD13sPIyEwf+OLyJtdCHY2HQcpmf/s
	P6Agg1bER0ghDzZPrSd7x/3LDD+WkNBMR1Ni9HSdVHL0cZwgSFV1r6HKaVMNjW5w7CPdVIZvRL1
	ej9e0KUj+emzmauvD3hLD8ecDh4kAqgsOb0cW1cxHmzOliSFk+5JFSBAA4vfILbDOHX+BNqYmsN
	pyAy5YG4Gg05jajbRPRUCk4fjd99VoaQfsi2xHrID/pdD1OCJAbcCuadXA+XLnEI8tSHZ3CLtR2
	0dpx+F8mrBqE6pWK+reilIbzMXuM3KzpzEcYQUE8=
X-Received: by 2002:a05:6402:c4c1:10b0:6ce:6a8c:ff5b with SMTP id 4fb4d7f45d1cf-6d2ff8cbbacmr4825084a12.12.1798273753566;
        Sat, 26 Dec 2026 00:29:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:29:01 +0000
Subject: [PATCH v9 8/9] pmdomain: samsung: implement domain-supply
 regulator
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-gs101-pd-v9-8-82aed26e3e52@linaro.org>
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
X-CRM114-CacheID: sfid-20261226_002915_275964_5A9CCF5F 
X-CRM114-Status: GOOD (  26.76  )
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

Some power domains on Exynos are fed by a regulator rail and need
regulator control during power domain transitions. On Google GS101,
HSI0 (USB) is one example of such a power domain.

Fetch the optional domain-supply regulator during probe and enable it
before powering on, and disable it after powering off (including when
exynos_pd_power_off() finds the hardware already off). If a domain is
already powered on at probe time, enable the supply after parsing the
DT access-controller resource and before issuing the probe SMC, so the
regulator reference count stays balanced across
regulator_late_cleanup() and the first power-off while DT validation
errors cannot toggle the rail.

Track whether the supply is currently enabled by this driver so that:
- if restoring a domain off fails during exynos_pd_power_on() rollback,
  the supply is left enabled with a warning rather than cutting power
  to a domain that may still be on, without double-enabling on retry,
- on driver removal after pm_genpd_remove() succeeds, a non-always-on
  domain with an active supply vote is powered off via
  exynos_pd_power_off() so the supply is released cleanly before
  devm_regulator_release() calls regulator_put() without cutting the
  rail under a live block (always-on domains or failed power-offs keep
  the rail enabled).

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 96 ++++++++++++++++++++++++++--
 1 file changed, 89 insertions(+), 7 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 2aa3ad6cb3fe..6e42ca8f5a4d 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -24,6 +24,7 @@
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/slab.h>
 
 #define EXYNOS_SMC_CMD_PREPARE_PD_ONOFF		0x82000410
@@ -46,12 +47,14 @@ struct exynos_pm_domain_config {
 struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct device *dev;
+	struct regulator *supply;
 	struct generic_pm_domain pd;
 	struct of_phandle_args parent;
 	const struct exynos_pm_domain_config *cfg;
 	u32 configuration_reg;
 	u32 status_reg;
 	phys_addr_t ac_pa;
+	bool supply_enabled;
 };
 
 static int exynos_pd_access_controller_power(struct exynos_pm_domain *pd,
@@ -134,11 +137,49 @@ static int exynos_pd_set_power(struct exynos_pm_domain *pd, bool power_on)
 	return err;
 }
 
+static int exynos_pd_regulator_enable(struct exynos_pm_domain *pd)
+{
+	int ret;
+
+	if (!pd->supply || pd->supply_enabled)
+		return 0;
+
+	ret = regulator_enable(pd->supply);
+	if (!ret)
+		pd->supply_enabled = true;
+
+	return ret;
+}
+
+static void exynos_pd_regulator_disable(struct exynos_pm_domain *pd)
+{
+	int ret;
+
+	if (!pd->supply || !pd->supply_enabled)
+		return;
+
+	ret = regulator_disable(pd->supply);
+	if (ret)
+		dev_warn(pd->dev,
+			 "failed to disable supply for power domain %s: %d\n",
+			 pd->pd.name, ret);
+	else
+		pd->supply_enabled = false;
+}
+
 static int exynos_pd_power_on(struct generic_pm_domain *domain)
 {
 	struct exynos_pm_domain *pd = to_exynos_pd(domain);
 	int err;
 
+	err = exynos_pd_regulator_enable(pd);
+	if (err) {
+		dev_err(pd->dev,
+			"failed to enable supply for power domain %s: %d\n",
+			domain->name, err);
+		return err;
+	}
+
 	err = exynos_pd_set_power(pd, true);
 	if (err)
 		goto err_power_off;
@@ -154,7 +195,13 @@ static int exynos_pd_power_on(struct generic_pm_domain *domain)
 	return 0;
 
 err_power_off:
-	exynos_pd_set_power(pd, false);
+	if (!exynos_pd_set_power(pd, false))
+		exynos_pd_regulator_disable(pd);
+	else if (pd->supply_enabled)
+		dev_warn(pd->dev,
+			 "failed to restore power domain %s off, leaving supply enabled\n",
+			 domain->name);
+
 	return err;
 }
 
@@ -175,10 +222,11 @@ static int exynos_pd_power_off(struct generic_pm_domain *domain)
 	/*
 	 * Skip the EL3 save SMC and power-off write if the domain is already
 	 * physically off (for example after a failed noirq resume or failed
-	 * rollback), as EL3 must not access an unpowered block.
+	 * rollback), as EL3 must not access an unpowered block. Still drop any
+	 * active domain-supply vote below.
 	 */
 	if (!(val & pd->cfg->local_pwr_cfg))
-		return 0;
+		goto disable_supply;
 
 	err = exynos_pd_access_controller_power(pd, false);
 	if (err) {
@@ -202,6 +250,10 @@ static int exynos_pd_power_off(struct generic_pm_domain *domain)
 		return err;
 	}
 
+disable_supply:
+	/* Ignore regulator errors - the domain was disabled after all. */
+	exynos_pd_regulator_disable(pd);
+
 	return 0;
 }
 
@@ -395,6 +447,16 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	/* get the domain power supply if required */
+	pd->supply = devm_regulator_get_optional(dev, "domain");
+	if (IS_ERR(pd->supply)) {
+		if (PTR_ERR(pd->supply) != -ENODEV)
+			return dev_err_probe(dev, PTR_ERR(pd->supply),
+					     "failed to get domain supply\n");
+
+		pd->supply = NULL;
+	}
+
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
 	 * and handing it over to the kernel, requires the power-domains to be
@@ -409,17 +471,23 @@ static int exynos_pd_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 
 	on = val & pd->cfg->local_pwr_cfg;
-	if (on)
+	if (on) {
+		ret = exynos_pd_regulator_enable(pd);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to enable domain supply\n");
+
 		exynos_pd_probe_access_controller(pd);
+	}
 
 	ret = pm_genpd_init(&pd->pd, NULL, !on);
 	if (ret)
-		return ret;
+		goto disable_supply;
 
 	ret = of_genpd_add_provider_simple(np, &pd->pd);
 	if (ret) {
 		pm_genpd_remove(&pd->pd);
-		return ret;
+		goto disable_supply;
 	}
 
 	if (of_parse_phandle_with_args(np, "power-domains",
@@ -441,6 +509,10 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, pd);
 	pm_runtime_enable(dev);
 	return 0;
+
+disable_supply:
+	exynos_pd_regulator_disable(pd);
+	return ret;
 }
 
 static void exynos_pd_remove(struct platform_device *pdev)
@@ -468,9 +540,19 @@ static void exynos_pd_remove(struct platform_device *pdev)
 	of_genpd_del_provider(np);
 
 	ret = pm_genpd_remove(&pd->pd);
-	if (ret)
+	if (ret) {
 		dev_err(dev, "failed to remove power domain %s: %d\n",
 			pd->pd.name, ret);
+		return;
+	}
+
+	/*
+	 * pm_genpd_remove() cancels power_off_work without powering the domain
+	 * off. Power off a non-always-on domain before dropping its supply so
+	 * the rail is not cut under a live block.
+	 */
+	if (pd->supply_enabled && !(pd->pd.flags & GENPD_FLAG_ALWAYS_ON))
+		exynos_pd_power_off(&pd->pd);
 }
 
 static struct platform_driver exynos_pd_driver = {

-- 
2.98.0.rc2.307.g244b56dba8-goog


