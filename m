Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F006606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OPbpTCxm;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lQJAKSo4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cuPFajh4MOO3xwwOR+Cz4xXa3UFO9JaEWUgS+A2jzBE=; b=OPbpTCxmyQ8KbR
	LlP+NBUzUGSSy8bFMI2dgrwseZlHx9spp4q862Oeltm8qaZ0+39v3C4vRlCTcApo4ClmUNMq0mcBw
	E1QpR/O5ES/Rmu1qVqetdEWv0sbJz4azpfhBOxFUcpTXXoh2seIFdXC8yST3D2vCjnQhoBFGv7JO8
	oKi9SqQ0GQvJ/AWboigAg4y4YjS8Wvy+LQ/3M6YZs1hWqaz1km0E5HHPopFgtiv2JVGJqinGPbd/E
	OSuTbwInHS5XFCKOwXivbdQogFNPimUUbtphhnKUAyA7ee8RXRscDtnor+X3BiOukCQ+YrZD3QecZ
	F21NJ8x2sYu+sctI7FUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirC9-00000005SRg-38Mk;
	Wed, 30 Dec 2026 10:46:13 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirC6-00000005SNs-3hdz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:46:12 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so9224348a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627569; x=1799232369; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cuPFajh4MOO3xwwOR+Cz4xXa3UFO9JaEWUgS+A2jzBE=;
        b=lQJAKSo4pEp52k+f3A7fu5HokOMT1Op/FGp7iRd4fPAjiwHTIZ4QIPT0ctX98lRMca
         ExCpbid9T9flsR9J5kf2fjuQnQvVbJRHf1A3IQ+OgmWMLj5/XSQHqEC4izx5ak5msink
         5UU4d0shfr/oioyMm0s2ueIvpJoiAtWPHpUaetxK0DrXoXeWRa4coTDTaZYhjeLYooPH
         wrsYAAz9QqFiCJ6FzKnZ5gfQTQXZ6veMXN5ogxNJ2jhoWhomR3JbKb9pJhR63dudLYq9
         4TIeVSlUf0A6Sr4u698VZLxdfCcReHiUghP4lDH1GJC+kwbXyeNCsHAC2CPkdFvWSR+L
         R4Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627569; x=1799232369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cuPFajh4MOO3xwwOR+Cz4xXa3UFO9JaEWUgS+A2jzBE=;
        b=bgrDKc3WHEVDORiX20JSgg4ikkvVmtxs95kKYo2AMf9ZQJFRHyYH7+2j8w4yRejyGA
         EUuny+iYTBld5/F6pvM9ynHuOMj81cybGxR847tlLKVP2maK6ClQtzcoZMfwLo+BnzvT
         Pr73qfPYYNa6bMZmyhICC4fE6pfcHO/CbZP0f8VxBYx9MpoJGp5WmwQ3xj6iKDhas20C
         1OfRtuvk26OcpZQ9QCbfHIDN3sWxD2zz7bjJzEaTSzqJk+l99aBTKPArgw5bouHrmVDR
         JvxaXlqfW91ye683pwmz40leVT+PKWV7bFI7AftHBj9teAAOhW3OLhAhx9Nr+Vwl5UP3
         VuyA==
X-Forwarded-Encrypted: i=1; AL+hErEsvKcsZpVA3/Txy4jUYncNu4aBazCUpoAmLhgPWBYJBTR3dQuoU7fFLGQKZog56YOWE16cEULJY3KW1JEQ4o/t@lists.infradead.org
X-Gm-Message-State: AB4q+uFRN4g2Q95cR2G9tP39XcocVQLB4H9jPhlkbybBQuGg4jbK1tXf
	MdOW37HcnPXkNWE3bqiIMXBlOWUIglv+skMEdp2ibk/9R6jSiMecPkeDu3QxKtV0MAU=
X-Gm-Gg: AZFdTZcrHY5QB3AMJ5LLmGxu/YSxrmORqsyM46P0i83GkiwjUhkC6zAFPo/icVku+Ye
	J+/umfN/Be+omhwKR4FgjJzkx5Gds5qmhmfP7DDaKjgiBywo+FhEFWPfxL0JvkFH6gpZzqAxMU7
	+dK+xg8GkvSZNGJMcnMVLSFb1xHKxCb2dKETOu4VYF3w/5yl6pnp+s16SOfCUQjO6GuaazNM7pH
	KS8ZOangS4E2D9kZBdclEOQ1E8frckOqov1c9GzXi8iUR95c2jn3Jy2LjhhBmpjofGbMyIGEWhT
	nPPqq5DUMzHdL+IKIeKE+gzgo5j3Cth9DaRyn1LbF6u1vF7ywPa25RS2lExHVkhmDShntYv89JU
	DAToqxfQRVeekVtYm4QykU1+7K6oF9M4i+UMaNlCck110U1IU6IKKdRc2zE/kKmvyCeF7NrYcF/
	M77Jied+KstXI0ZW+WcFNRpG6F7rm2xlbypRDquHnf+FdZqX0b+O66HTkRJN64d1Gw5uGlGxIbv
	21OyQv4aQIIsEfTXVEQHoDNZtxipd2U4Co4UJQrvqdy1cMYWZrwlYPtbzTJIOCTPf08PYrfkzPv
	NAl9KFAjwRz/W1Bdr608u5kXWW4fpw1FDsJo6jpOzQtPY0lnrd2+SFdD4zJmmtpATEioYBBbsmy
	jyjfwUIr+ZLtudL5zSfDl8JDld0HyXuMSIvw5vJI=
X-Received: by 2002:a05:6402:510f:b0:6c6:953e:427d with SMTP id 4fb4d7f45d1cf-6d2ffabd2a0mr12873799a12.8.1798627569254;
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:04 +0000
Subject: [PATCH v10 3/9] pmdomain: samsung: convert to using regmap
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-gs101-pd-v10-3-634993bf6c3e@linaro.org>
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
X-CRM114-CacheID: sfid-20261230_024611_061101_E8CF8995 
X-CRM114-Status: GOOD (  25.52  )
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
PMU registers does not necessarily work (writes require Arm SMCCC calls)
and access must happen via a regmap created by the PMU driver instead.

Convert the existing MMIO accesses to a regmap wrapper so a follow-up
commit can acquire the PMU-created regmap without changing the rest of
the driver.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/Kconfig             |   1 +
 drivers/pmdomain/samsung/exynos-pm-domains.c | 115 ++++++++++++++++++++-------
 2 files changed, 89 insertions(+), 27 deletions(-)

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
index 5716835f4864..8aedbf0d300b 100644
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
 	struct device *dev;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
@@ -37,32 +40,51 @@ struct exynos_pm_domain {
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
+		dev_err(pd->dev,
+			"Regmap write for power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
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
-			dev_err(pd->dev, "Power domain %s %s failed\n",
-				domain->name, op);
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
+		dev_err(pd->dev, "Power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
+
+	return err;
 }
 
 static int exynos_pd_power_on(struct generic_pm_domain *domain)
@@ -104,6 +126,31 @@ static const char *exynos_get_domain_name(struct device *dev,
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
@@ -111,6 +158,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	struct device_node *np = dev->of_node;
 	struct of_phandle_args child, parent;
 	struct exynos_pm_domain *pd;
+	struct resource *res;
+	unsigned int val;
 	int on, ret;
 
 	pm_domain_cfg = of_device_get_match_data(dev);
@@ -124,9 +173,21 @@ static int exynos_pd_probe(struct platform_device *pdev)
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
@@ -141,16 +202,20 @@ static int exynos_pd_probe(struct platform_device *pdev)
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
@@ -169,10 +234,6 @@ static int exynos_pd_probe(struct platform_device *pdev)
 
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


