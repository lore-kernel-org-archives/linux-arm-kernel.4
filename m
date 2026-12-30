Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BC0606A686
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PxEkYVb+;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oArJS45U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GL0fl8uJr9QPa0iFk13bHxcSDT8WOTx+W9M4sfj47AM=; b=PxEkYVb+SW9dh0
	Nnm4SZDObKjzhIJS7zSyFY+mSQNmqWN+pTKsgCadssfGZhWZEo++lu572ovPL7KnC9SEOIVTzm9mE
	9RQdTQkVIAClNZ7wn/Oe4uu3FARwejT+dW2ycWWp70S3n1Goa70Jyhi+KqKdzCyTq7N1gRh0eoH/V
	cv+z5qljEp/qYisiPrRoPRXgehY3fX3AxkWXYuD11xnFQpZ2I5xMa//Ux259FlWbHvHtru7lM+6bY
	URydi9ULkS1YiNns6cmOeZzSg9MByAsEXtx0LbCDn+1i3rOBv03DAjBG3gnaedcPM/nbjG5qIG3sS
	/8MYp1tehbA7qecFyKrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCZ-00000005Sho-2iki;
	Wed, 30 Dec 2026 10:46:39 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCA-00000005SQc-0MoY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:46:16 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so11033816a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627572; x=1799232372; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GL0fl8uJr9QPa0iFk13bHxcSDT8WOTx+W9M4sfj47AM=;
        b=oArJS45U6F9Y2JvPfe6LpQBwRJcpXy+tMKD64DPnhAwLM5eAJx552fiLDHnPy0d8cC
         6A/aGXizy/SFoi2HVbzkXsrRDfHsTDwFtBE6y1t6t2W4ic7/KFBXYbOmq4CeOBrPG+oL
         hWEyF2AJlwRWLTa1V6cW3NXle2qgn7p+nsn5AKyjRuasLLOuqbKvJLPMNZHviAV+4OaR
         rjIYrGu6xEiJ56Hnghbv63232MMobY5gAy/Ej6gxOSzVOaDd+rMiackyNxbesU3up4Q5
         wGaOCoLL4BXvaMLZjaXHuPAwt15q4oOxqtEJ29vl1hKMoVmJ4OF8vhboFlW0bGFvo2zD
         LklA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627572; x=1799232372;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GL0fl8uJr9QPa0iFk13bHxcSDT8WOTx+W9M4sfj47AM=;
        b=KL3cf+n+mVF1ukOyBYOEAsMxybvnDpXV9FiB+fiQl0xw5sgESQT2KtNQQu0rXZy7Rd
         CJEELe73cX/TCYJ39+wdgVggyV3tMUbPHWlOmLKXulFasImB+X7PTSaVuCaxdpMIHQGW
         09ymB0LjXsUh2J4tkotx5p3wCxFXSf6rDOFaO7yIYWR0jAyk4HzwqLnkQ9CZCsinM1qo
         mjX0mus87eeiwfPN+tyvhBkyAzZdAZXgZW5+uUw0nklWeJlgSIc5O4IgrtpxNddCBs5n
         x9v9h4EIwyjCGK4zxs9LXkI257L6quboF2nQzFR1d8PifdiaTNNFd5CQGbt6fk54L7OC
         ealg==
X-Forwarded-Encrypted: i=1; AL+hErG0PBd0dry4JRgYExEpt+j7CBPUTQmkpyOfq1cIjLqahbr+yabf7gKmsHbdbLgM6RkszQfeokWGjFYMPU8HAwtH@lists.infradead.org
X-Gm-Message-State: AB4q+uGbXOlAJzHOZ9NJ3yQuFIkO63rjjdKZGX+V6KKp7GoZPmR/MBJC
	WDa6Ar7Ufdh5NifJ1k8DkuFXUYycH8Y8kQ5/dhOw0+6VYrYJnZy/1iZ65b8kd1xFSkI=
X-Gm-Gg: AZFdTZd0ERV4UrHtZwonOC8+gERSbpTDnxMwyr0X1xHhMiLX3l3e3KKoqi3/QmLv7gI
	zfcCbR+FjzYVIiu+/nb4JQjl7wSXHCjgZNCC0jH2juarkUTSdtGjsX/+cNDrnnA/+HiCQVIg2EI
	36TMoVO9c3Ieu/XIwsz9y+LAU9Op/8aAe6VzYJVPEzf3krQOih9QjZ+9UJgA3JDpGrhWJ47Ppto
	uOv8H1FDjUsMZxfn4q2vfeI3DwU5Dp2RJSNHYTdj0mcQIV+YJNjP6KY7FqQKbiF9GH6HmwGIyTE
	r3fbQ/OkvKobfZDpkyozuFKO2m7Xw6U1rzkP+Mbb6MDjSuCcpkAzLzZW8zSj1Gke15aOydgBaWZ
	+QUh8GX3F4le7V9hp5skhmOnvPBWJCoub5QPIDlpOI1EYkt0AY0TSLmUJrGHy0Cx7Wg71QbzrOB
	rH/FistJaVKfS8oDmAPalQ7Ft95De7WJ64CDdwzPj/ZF9+eV/XUg+k6oRxxrUWynd1DOfTR4sjv
	07p+BSUmtNGOhUsGssu4EBcqTdj9HN9LfdUWMqiUiS8DzpPwLI1cmhlZdJs0/RRWaju2AAYCXgn
	1bUWbGcivj8ccUUFYwOSN3aOj33wdg0eBt+EMlBkbFhrRAWMfD7FiIec5jpjOs4YtuawTOh52+f
	QRfpiQnjyMdITikEHPm6gnpC1jUbA+jrbUaXQwmDi
X-Received: by 2002:a05:6402:1cc5:b0:6c5:4c04:3919 with SMTP id 4fb4d7f45d1cf-6d300559a30mr13992457a12.43.1798627572422;
        Wed, 30 Dec 2026 02:46:12 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:09 +0000
Subject: [PATCH v10 8/9] pmdomain: samsung: implement domain-supply
 regulator
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-gs101-pd-v10-8-634993bf6c3e@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024614_184164_42825460 
X-CRM114-Status: GOOD (  29.04  )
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

Some power domains on Exynos are fed by a regulator rail and need
regulator control during power domain transitions. On Google GS101,
HSI0 (USB) is one example of such a power domain.

Fetch the optional domain-supply regulator during probe and manage it
with standard reference-counted regulator_enable() and
regulator_disable() calls. Enable the supply before powering a domain
on, and disable it on power-on error rollback and after powering the
domain off.

On power-on rollback, release the supply even if restoring the domain
off fails, logging a warning, so a runtime PM retry does not add a
second enable.

System resume ignores ->power_on() errors and marks the domain on
anyway, so after such a failed rollback the next successful power-off
triggers one unbalanced regulator_disable() warning.

In exynos_pd_power_off(), leave the supply untouched if hardware already
reads off, avoiding unbalanced regulator_disable() calls after a failed
noirq resume.

Once hardware is powered off, log and ignore any regulator_disable()
error so genpd stays aligned with hardware instead of leaving the domain
marked on and skipping ->power_on() on the next resume. Both cases can
leave one enable behind, which keeps the rail on.

If a domain is already powered on at probe time, enable the supply
after parsing the DT access-controller resource and before issuing the
probe SMC. This keeps the regulator reference count balanced across
regulator_late_cleanup() and the first power-off without toggling the
rail on DT validation errors, and probe unwinds it on later failures.

On driver removal after pm_genpd_remove() succeeds, power off a
non-always-on domain whose genpd status is still GENPD_STATE_ON before
devm_regulator_release() calls regulator_put(), so the supply is
disabled cleanly without cutting the rail under a live block.

GENPD_FLAG_ALWAYS_ON domains, domains whose power-off fails, and
domains where pm_genpd_remove() fails leave the rail enabled on remove.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 93 +++++++++++++++++++++++++---
 1 file changed, 85 insertions(+), 8 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 2aa3ad6cb3fe..8fcabced3243 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -24,6 +24,7 @@
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/slab.h>
 
 #define EXYNOS_SMC_CMD_PREPARE_PD_ONOFF		0x82000410
@@ -46,6 +47,7 @@ struct exynos_pm_domain_config {
 struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct device *dev;
+	struct regulator *supply;
 	struct generic_pm_domain pd;
 	struct of_phandle_args parent;
 	const struct exynos_pm_domain_config *cfg;
@@ -134,11 +136,41 @@ static int exynos_pd_set_power(struct exynos_pm_domain *pd, bool power_on)
 	return err;
 }
 
+static int exynos_pd_regulator_enable(struct exynos_pm_domain *pd)
+{
+	if (!pd->supply)
+		return 0;
+
+	return regulator_enable(pd->supply);
+}
+
+static void exynos_pd_regulator_disable(struct exynos_pm_domain *pd)
+{
+	int ret;
+
+	if (!pd->supply)
+		return;
+
+	ret = regulator_disable(pd->supply);
+	if (ret)
+		dev_warn(pd->dev,
+			 "failed to disable supply for power domain %s: %d\n",
+			 pd->pd.name, ret);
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
@@ -154,7 +186,12 @@ static int exynos_pd_power_on(struct generic_pm_domain *domain)
 	return 0;
 
 err_power_off:
-	exynos_pd_set_power(pd, false);
+	if (exynos_pd_set_power(pd, false) && pd->supply)
+		dev_warn(pd->dev,
+			 "disabling supply for power domain %s after failed rollback\n",
+			 domain->name);
+	exynos_pd_regulator_disable(pd);
+
 	return err;
 }
 
@@ -173,9 +210,10 @@ static int exynos_pd_power_off(struct generic_pm_domain *domain)
 	}
 
 	/*
-	 * Skip the EL3 save SMC and power-off write if the domain is already
-	 * physically off (for example after a failed noirq resume or failed
-	 * rollback), as EL3 must not access an unpowered block.
+	 * Skip the EL3 save SMC, power-off write, and supply disable if the
+	 * domain is already physically off (for example after a failed noirq
+	 * resume or failed rollback). EL3 must not access an unpowered block,
+	 * and a failed power-on no longer holds domain-supply.
 	 */
 	if (!(val & pd->cfg->local_pwr_cfg))
 		return 0;
@@ -202,6 +240,14 @@ static int exynos_pd_power_off(struct generic_pm_domain *domain)
 		return err;
 	}
 
+	/*
+	 * The domain is powered off at this point, so log and ignore
+	 * regulator_disable() errors. Returning an error here would leave
+	 * genpd marking the domain on and cause it to skip ->power_on() on the
+	 * next resume.
+	 */
+	exynos_pd_regulator_disable(pd);
+
 	return 0;
 }
 
@@ -395,6 +441,15 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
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
@@ -409,17 +464,23 @@ static int exynos_pd_probe(struct platform_device *pdev)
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
@@ -441,6 +502,11 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, pd);
 	pm_runtime_enable(dev);
 	return 0;
+
+disable_supply:
+	if (on)
+		exynos_pd_regulator_disable(pd);
+	return ret;
 }
 
 static void exynos_pd_remove(struct platform_device *pdev)
@@ -468,9 +534,20 @@ static void exynos_pd_remove(struct platform_device *pdev)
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
+	if (pd->supply && pd->pd.status == GENPD_STATE_ON &&
+	    !(pd->pd.flags & GENPD_FLAG_ALWAYS_ON))
+		exynos_pd_power_off(&pd->pd);
 }
 
 static struct platform_driver exynos_pd_driver = {

-- 
2.98.0.rc2.307.g244b56dba8-goog


