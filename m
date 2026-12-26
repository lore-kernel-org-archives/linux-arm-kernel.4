Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1046606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AohoaRHE;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SPtkTnVL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pOBVPKvmlgiKezjdT/EpB7TRTfySMo+pTTduc5kNGLQ=; b=AohoaRHEMvAQsx
	pSgxgAhDYSxtTePDx3x0u5XTkB4zRhzUG21HNbU+2J8AbFoHONL8ayDN/3t74d9K65zXAK6LqRtkD
	nCPIXkeD/7eMFelDTTHnb4lSThugNaGTwd1QFZxMc9mq++csykUqhyJFNqbqX6Pbmduu+aP1iaSGF
	I3Nm24T9I4z3K0q6D0q6HlIvbD1hlDCLk1aTWrj0AZpsArfEbcgXRR8fnDxber4e8OUz0j7/CclBa
	fENFYrCVgVccwbEGZLWCOENsWAKp9AF/VoXy3jWsj+HkHs4CNoQSf6q+HSqh0KVJw/c94ROe05spM
	IcWNZFrckTWvfv8D6ngw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9e-0000000HCB7-1px6;
	Sat, 26 Dec 2026 08:29:30 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9H-0000000HC1T-1EhC
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:29:08 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so4680122a12.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273745; x=1798878545; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOBVPKvmlgiKezjdT/EpB7TRTfySMo+pTTduc5kNGLQ=;
        b=SPtkTnVLWJpwsCTPJ6a3IO3fFPr/hmYnjJ1tUSoFgmXaoUMPWOmuUSnCWOLuw19gUG
         JqxEUH6P2+ePeMmSpJsmAkHKbgVua8hQS/ZIJJ2VHvEstFOECgrONtfshQMfhaVlEEiT
         trLMnPGeXNORFR9zvGqsC0UO7GMCuuFenucrx2Pi3uwaxyYunxK4CoeBliCfsf8hzwji
         2EpM9Bq4+yQdejDH4FfrymIF9Xvr0AXXAmyadVyWieHA8Z12XiiWD7A56dFSi2sbyt4y
         DCSyZcwUNoDRKhaL6FPFexwx7cm8XTOrkfztH8p/TzbVNFjiWFhvbiLCcmW1iIg/HRp6
         TDKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273745; x=1798878545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pOBVPKvmlgiKezjdT/EpB7TRTfySMo+pTTduc5kNGLQ=;
        b=n0KVtIEEyPxLur721PJ3xtwTjHCfA0CTksZwtzyjAcRJgRPcBVSP0HW8LeIyDNLlOr
         EzLO3MWFOnggq7JgpRMhPOJswVC1lJ6qkUdoW0bJYDOmd5qir0t89th5YorH4MUgZ0Gp
         kWHPHJbztr469HW/6zjytfm14l7gciBukOFuEgbd6dB5f4xduLY25ddF4fy76yE+A6CJ
         6oS//lUUM00Y9elgfyv/fLqtwyD346uLOEnbedGYHPZXy/IlENtndvLX9rlHugtJX857
         H6qmk0+lFGzHUKKRtH81dLc0Pvoubk693Ny/f9cnogGhV5QhFs5c7ASxUGhdlw9Ow+Jo
         1Pgg==
X-Forwarded-Encrypted: i=1; AL+hErFbxcHqcO/08jvs5avi6Omk3uMEd8SO7bPwr8xbfIKhbWUWRmkC7+twH4sijLAcJp0qON3/u+lg9amjAomFaLxP@lists.infradead.org
X-Gm-Message-State: AB4q+uErMwIay3AZwq6U9Xd5OXJgv+T/Q5J69xMJja+kbw/oba3RaITn
	8jkU/p8Lsj5rEu9PwBplM66VE0cW9dTSVFpPxMgrYBtXIsHALdc94bJSU9MwODTTf8E=
X-Gm-Gg: AZFdTZd9WHje69IVKTn6MsdhH03B21RSxc2J8wRYxnc/ydYELFKkAR0MXnnYmBJe1xI
	lO1qC9p+TibJQVaQFmwLwA/qdsdYdWeplZZgt5lLTysATH0qb7f/1wadIQkin2G/uR9nesydXlo
	i//kGFo/f3YSoQuY1NLh5Zx0Ne+hl76XqZ/YloBRcdWxIlyw/D+t/S7CkOJg3afrcaHFYTFTYP2
	6BQgh9phps3yzOafF/xGpwAPVVaKh8T7TC7a04vODOZoqHkDAbWf776HJZLnnXVU6bxESngzbtI
	gIsumdGCT13WdpXhAk2FS6oM7QHQVLdfp0WY9d6wBH+b9vLHOEjOe/GI3mpZzhq7rMF/HNS4itm
	ZVwPATeDJKKwmqxvUkipSqHlLLDe2GtynvrOBbW+rXdk34s6T4rSlI4/dKkS9b5v7aVRP2WhwiE
	71JN8xT2TiFTNa0Z9SGPzqGGx/vKnjG6AQdN2TEOz4cvXW3MqkKIA1MmeZSC1UYcWirXa9j6rYU
	IK8XOTwFZdwitl92WOFzWbExLvT61eEVl5wEYtt0EFuHiXpRSqRBPGYGarHvR3kQHEp5e8Hb4tl
	oRrA5CvdBQQkwluUj69HWdQ5wr1meASQNeh3dObWsZYW1CRgefs3ez5o5XhONr7mwEZCBsUojk6
	xKeXb5Bozmu3Vor806MUFvo6qjdws5BMB9xVBCLU=
X-Received: by 2002:a05:6402:448c:b0:6d6:8c47:d8b with SMTP id 4fb4d7f45d1cf-6d68c471864mr3214360a12.33.1798273745401;
        Sat, 26 Dec 2026 00:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:04 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:55 +0000
Subject: [PATCH v9 2/9] pmdomain: samsung: convert to using regmap
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-gs101-pd-v9-2-82aed26e3e52@linaro.org>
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
X-CRM114-CacheID: sfid-20261226_002907_426673_87ADB64F 
X-CRM114-Status: GOOD (  25.45  )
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
PMU registers does not necessarily work (writes require Arm SMCCC calls)
and access must happen via a regmap created by the PMU driver instead.

Convert the existing MMIO accesses to a regmap wrapper so a follow-up
commit can acquire the PMU-created regmap without changing the rest of
the driver.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/Kconfig             |   1 +
 drivers/pmdomain/samsung/exynos-pm-domains.c | 113 +++++++++++++++++++++------
 2 files changed, 88 insertions(+), 26 deletions(-)

diff --git a/drivers/pmdomain/samsung/Kconfig b/drivers/pmdomain/samsung/Kconfig
index 0debfe36b00a..f7f21953ccae 100644
--- a/drivers/pmdomain/samsung/Kconfig
+++ b/drivers/pmdomain/samsung/Kconfig
@@ -4,5 +4,6 @@ if SOC_SAMSUNG
 config EXYNOS_PM_DOMAINS
 	bool "Exynos PM domains" if COMPILE_TEST
 	depends on (ARCH_EXYNOS && PM_GENERIC_DOMAINS) || COMPILE_TEST
+	select REGMAP_MMIO
 
 endif
diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 824ffc0b9c3c..6b2d6bee30a9 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -9,15 +9,18 @@
 // conjunction with runtime-pm. Support for both device-tree and non-device-tree
 // based power domain support is included.
 
-#include <linux/io.h>
+#include <linux/delay.h>
 #include <linux/err.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/limits.h>
+#include <linux/minmax.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
-#include <linux/slab.h>
 #include <linux/pm_domain.h>
-#include <linux/delay.h>
-#include <linux/of.h>
-#include <linux/of_address.h>
 #include <linux/pm_runtime.h>
+#include <linux/regmap.h>
+#include <linux/slab.h>
 
 struct exynos_pm_domain_config {
 	/* Value for LOCAL_PWR_CFG and STATUS fields for each domain */
@@ -28,7 +31,7 @@ struct exynos_pm_domain_config {
  * Exynos specific wrapper around the generic power domain
  */
 struct exynos_pm_domain {
-	void __iomem *base;
+	struct regmap *regmap;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
 };
@@ -36,31 +39,50 @@ struct exynos_pm_domain {
 static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 {
 	struct exynos_pm_domain *pd;
-	void __iomem *base;
 	u32 timeout, pwr;
-	char *op;
+	int err;
 
 	pd = container_of(domain, struct exynos_pm_domain, pd);
-	base = pd->base;
 
 	pwr = power_on ? pd->local_pwr_cfg : 0;
-	writel_relaxed(pwr, base);
+	err = regmap_write(pd->regmap, 0, pwr);
+	if (err) {
+		pr_err("Regmap write for power domain %s %sable failed: %d\n",
+		       domain->name, power_on ? "en" : "dis", err);
+		return err;
+	}
 
-	/* Wait max 1ms */
+	/*
+	 * Wait up to 10 sleep retries (~1 ms). Avoid
+	 * regmap_read_poll_timeout{,_atomic}() because their ktime_get()-based
+	 * 1 ms timeout can expire after a single iteration during early boot
+	 * when clock resolution is 10 ms. Counting retries avoids that and
+	 * skips ktime_get() when the first read already matches, whereas
+	 * iopoll's atomic helper busy-waits.
+	 */
 	timeout = 10;
+	while (true) {
+		unsigned int val;
+
+		err = regmap_read(pd->regmap, 0x4, &val);
+		if (err || (val & pd->local_pwr_cfg) == pwr)
+			break;
 
-	while ((readl_relaxed(base + 0x4) & pd->local_pwr_cfg) != pwr) {
 		if (!timeout) {
-			op = (power_on) ? "enable" : "disable";
-			pr_err("Power domain %s %s failed\n", domain->name, op);
-			return -ETIMEDOUT;
+			err = -ETIMEDOUT;
+			break;
 		}
+
 		timeout--;
 		cpu_relax();
 		usleep_range(80, 100);
 	}
 
-	return 0;
+	if (err)
+		pr_err("Power domain %s %sable failed: %d\n", domain->name,
+		       power_on ? "en" : "dis", err);
+
+	return err;
 }
 
 static int exynos_pd_power_on(struct generic_pm_domain *domain)
@@ -102,6 +124,31 @@ static const char *exynos_get_domain_name(struct device *dev,
 	return devm_kstrdup_const(dev, name, GFP_KERNEL);
 }
 
+static struct regmap *exynos_pd_init_regmap(struct device *dev,
+					    const struct resource *res)
+{
+	const struct regmap_config reg_config = {
+		.reg_bits = 32,
+		.val_bits = 32,
+		.reg_stride = sizeof(u32),
+		.use_relaxed_mmio = true,
+		.max_register = min(resource_size(res) - sizeof(u32), UINT_MAX),
+	};
+	struct regmap *regmap;
+	void __iomem *base;
+
+	base = devm_ioremap(dev, res->start, resource_size(res));
+	if (!base)
+		return ERR_PTR(-ENOMEM);
+
+	regmap = devm_regmap_init_mmio(dev, base, &reg_config);
+	if (IS_ERR(regmap))
+		return dev_err_cast_probe(dev, regmap,
+					  "failed to init regmap\n");
+
+	return regmap;
+}
+
 static int exynos_pd_probe(struct platform_device *pdev)
 {
 	const struct exynos_pm_domain_config *pm_domain_cfg;
@@ -109,6 +156,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	struct device_node *np = dev->of_node;
 	struct of_phandle_args child, parent;
 	struct exynos_pm_domain *pd;
+	struct resource *res;
+	unsigned int val;
 	int on, ret;
 
 	pm_domain_cfg = of_device_get_match_data(dev);
@@ -120,9 +169,21 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (!pd->pd.name)
 		return -ENOMEM;
 
-	pd->base = of_iomap(np, 0);
-	if (!pd->base)
-		return -ENODEV;
+	/*
+	 * The resource typically points into the address space of the PMU.
+	 * Therefore, avoid using devm_platform_get_and_ioremap_resource() and
+	 * instead use platform_get_resource() and devm_ioremap() to avoid
+	 * conflicts due to address space overlap.
+	 */
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return dev_err_probe(dev, -ENXIO, "missing IO resources\n");
+	if (resource_size(res) < 8)
+		return dev_err_probe(dev, -EINVAL, "IO resource too small\n");
+
+	pd->regmap = exynos_pd_init_regmap(dev, res);
+	if (IS_ERR(pd->regmap))
+		return PTR_ERR(pd->regmap);
 
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
@@ -137,16 +198,20 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
 		exynos_pd_power_off(&pd->pd);
 
-	on = readl_relaxed(pd->base + 0x4) & pd->local_pwr_cfg;
+	ret = regmap_read(pd->regmap, 0x4, &val);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read status\n");
+
+	on = val & pd->local_pwr_cfg;
 
 	ret = pm_genpd_init(&pd->pd, NULL, !on);
 	if (ret)
-		goto unmap;
+		return ret;
 
 	ret = of_genpd_add_provider_simple(np, &pd->pd);
 	if (ret) {
 		pm_genpd_remove(&pd->pd);
-		goto unmap;
+		return ret;
 	}
 
 	if (of_parse_phandle_with_args(np, "power-domains",
@@ -165,10 +230,6 @@ static int exynos_pd_probe(struct platform_device *pdev)
 
 	pm_runtime_enable(dev);
 	return 0;
-
-unmap:
-	iounmap(pd->base);
-	return ret;
 }
 
 static struct platform_driver exynos_pd_driver = {

-- 
2.98.0.rc2.307.g244b56dba8-goog


