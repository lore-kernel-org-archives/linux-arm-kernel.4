Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFBA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TE3jDBmU;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GPsRoC/j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aSKXRZqxcLiLu7Y6UDWxJLlMMyHFIPU2W6YQwBe1xts=; b=TE3jDBmUr2G9XM
	qYU8sNJLnYC5wyJ6U8awiETJ3Z2dhKhvx+3BnlFCH/FX87cHrj7jCWVucTw3AzxLOGpWIKTayL3Nx
	AcnmkrvGoLNm6BG+GRrBRKyJnWqiWqqFTkH1UoMaTy6pH5StOGVQfwQOaR0CgtxLreLucOxG6juLZ
	bDEzG+Rl/ol9vRiTGO1cuf+3YpFj9Torgr4AUOs9me273fqmgpUjtP+PtU+8YgSEfyDcU42NRbxsK
	6w+khjtpB6273pHlddk196kI0UvKCptMTlMRclPr8Tp2YFTk8h6qODljkLbkDW3NYNZfWyuaDxYAA
	EKT7OQ+BMXUQZ/SZpgEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCY-00000005Sfx-1XlF;
	Wed, 30 Dec 2026 10:46:38 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirC8-00000005SOb-0zN9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:46:13 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so9224363a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627570; x=1799232370; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aSKXRZqxcLiLu7Y6UDWxJLlMMyHFIPU2W6YQwBe1xts=;
        b=GPsRoC/jMWPpyhlQMn3rK4Uk/flCBCxoxooYiIzOxbfsCm3H5TRJLLya5yVXSzcsYG
         FPQ5qAOZ0eXqNFZpB6ieGYt5M7fSEbXNoqlPlS3qXRF5tC7FE3RFO0M6VkqRIWN9lX63
         gT8EAqDyr/dRPATMyGkowjqTu+AUIESvRath+pDxZwWUxE8vyvHy6kVwQFnI3NwyqzMB
         kgXGSEfJJgEYzEstxZPd6hh1OiB+Faa/+eJ9oN9mJYv5r1Yr96bqPuqgpEUABmhONCOD
         VIeOVMYv36kkHW6o55or3g0yliuE548UG542WjL8zuYfx4C2ZVd6dhSzJi+Uqs5mzrdt
         YysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627570; x=1799232370;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aSKXRZqxcLiLu7Y6UDWxJLlMMyHFIPU2W6YQwBe1xts=;
        b=yf5kF66P9X+fCiHHR6gC+mZOwFG5TUw1btFu/htslKdOuE6ZM71E6BaIfQo7RBHpGH
         IVR1u9qUrpOpVRq7aAikm+E7BCL93YfZx83mg749+0RhP6NWfoxJoENdEdIoTXbOo5TM
         Gn0t1F/l7anSaWrUbGP8pPb6kjdKaNdBpVO9MzfHxj++tSb/TK/eKBa+odWDQghYll5f
         +GtNH/HorPFeSyDX0VEw4g/M2Ow2aEHsTqXLu3bhpml5MRCfr1v2hEui5rK9rUXThSI/
         s5euaInrDGarJLUh6LNXciC3HIsbshp7PD5/6nKydGQb8pq4KFS13sgwg4V8xZfYrAJs
         UJLA==
X-Forwarded-Encrypted: i=1; AL+hErF143+NPvn0vRm1uC73BPKiVhVsk1D6TV3I0js3JhUH+qGPnIqtEP2fLWYr1N0gaNuJwqzaGfGfFK01ZyjyUuxG@lists.infradead.org
X-Gm-Message-State: AB4q+uEYg3zp011XBHmnalqyFoXGfHvvTMoq0MXeJfkgUnTEZBpDJXTC
	/Furc4ZoP9w5ln2m7nARxOqWemT0H6TKxPyT//M8Io9ndPupM9xkpNyXuNICP/Tkd61txHB8Sqe
	letS5wBk=
X-Gm-Gg: AZFdTZd6Z3ER4eY5CAPF7QHyus/etrQ3hrbHtHKvCkDNfd5ETSRavUYJQ3ONpv9qjZf
	ZhAAXWn6UED0zmF68ClSP5y9cXtb27ORR2sFHGPf61XkGNpjb4xWKh2wO66b6kKnekYBYoRH8oe
	2Bz3Dn4W3/Q8vPypzbQh2it5/jK+0ZfTjSyQeadGNVu+xttzdYPwN8sL7bhyhd4hEH+sZjke0/x
	VK4+wOW1mmjdzsLqZ/1gtcUe4OmSX5afKFEmlU9fycXbjRRAVGAJWiZc36PqRWWm7PJd65frQhm
	2O2paC+q5I9bQoLhJu0+PYfNbj3v3R+/PX6BdBYO5NC6MlzgcKAorOhaTw9kIJS04IFnoABa6Qp
	O4DNY9DUQcWDmipuxkf3cgT/ebzHtGjE8ZlB2WOx8hpFc3ZFOzuO6LngCEg9hw56pU0JXh8LiIm
	c7OmAgb3tAudpT7YGbNeb4A44xazWjEsSjFRQbRD0jBXMqg5Wv0b6OKp+CtDqflNvlIUNcov+38
	/ExBGvWxs5wsqsb5Ss1sQ0MwTLFig+kx+BFhEVkzEPDSLy98wdVGdftjNZF/5CXKVw4PR9hnMtu
	I7sZrbNMUM/W/bDv165X1J3BJKN3vOOQUtsmpMPcAKTv/3bIYE2/CqAIhjSa/zZ7zFamTlNz1AZ
	FGEQNFggD8Hx2dVF+5/J14YOrVB1eVR9d1uIhmeA=
X-Received: by 2002:a05:6402:440d:b0:6d5:f25d:411a with SMTP id 4fb4d7f45d1cf-6d5f25d44f4mr9426761a12.41.1798627570210;
        Wed, 30 Dec 2026 02:46:10 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:06 +0000
Subject: [PATCH v10 5/9] pmdomain: samsung: implement remove callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-gs101-pd-v10-5-634993bf6c3e@linaro.org>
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
X-CRM114-CacheID: sfid-20261230_024612_303882_4902B984 
X-CRM114-Status: GOOD (  18.78  )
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

Exynos power-domain devices have no platform driver remove callback.
Existing samsung,exynos4210-pd and samsung,exynos5433-pd nodes sit
directly under soc, so they are never removed through a parent driver.
In preparation for Google GS101, where power-domain nodes are populated
as children of the exynos-pmu device via devm_of_platform_populate(),
unbinding that parent device removes its children and releases
devm-managed struct exynos_pm_domain while its generic_pm_domain, OF
provider, and subdomain link stay registered, causing a use-after-free.

Although exynos-pd sets suppress_bind_attrs, that only blocks direct
sysfs unbind of the power-domain device and does not prevent removal
when a parent device is unbound.

Implement a platform driver remove callback that disables runtime PM,
removes any registered subdomain link and releases the parent node
reference, deletes the OF genpd provider, and removes the genpd. Keep
devm_kzalloc_obj() for struct exynos_pm_domain and log an error if
pm_genpd_remove() fails, matching the standard pmdomain teardown
pattern. With the default enforcing fw_devlink, consumers are unbound
first so pm_genpd_remove() succeeds (this does not hold under
fw_devlink=off or fw_devlink=permissive, or with unmanaged consumers,
where parent- or devm-owned resources are still freed on unbind).

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 41 ++++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 1487f3021b86..7c0237aae31c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -34,6 +34,7 @@ struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct device *dev;
 	struct generic_pm_domain pd;
+	struct of_phandle_args parent;
 	u32 local_pwr_cfg;
 	u32 configuration_reg;
 	u32 status_reg;
@@ -227,21 +228,55 @@ static int exynos_pd_probe(struct platform_device *pdev)
 		child.np = np;
 		child.args_count = 0;
 
-		if (of_genpd_add_subdomain(&parent, &child))
+		if (of_genpd_add_subdomain(&parent, &child)) {
 			pr_warn("%pOF failed to add subdomain: %pOF\n",
 				parent.np, child.np);
-		else
+			of_node_put(parent.np);
+		} else {
 			pr_info("%pOF has as child subdomain: %pOF.\n",
 				parent.np, child.np);
-		of_node_put(parent.np);
+			pd->parent = parent;
+		}
 	}
 
+	platform_set_drvdata(pdev, pd);
 	pm_runtime_enable(dev);
 	return 0;
 }
 
+static void exynos_pd_remove(struct platform_device *pdev)
+{
+	struct exynos_pm_domain *pd = platform_get_drvdata(pdev);
+	struct device_node *np = pdev->dev.of_node;
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	pm_runtime_disable(dev);
+
+	if (pd->parent.np) {
+		struct of_phandle_args child = {
+			.np = np,
+			.args_count = 0,
+		};
+
+		ret = of_genpd_remove_subdomain(&pd->parent, &child);
+		if (ret)
+			dev_warn(dev, "failed to remove subdomain %s: %d\n",
+				 pd->pd.name, ret);
+		of_node_put(pd->parent.np);
+	}
+
+	of_genpd_del_provider(np);
+
+	ret = pm_genpd_remove(&pd->pd);
+	if (ret)
+		dev_err(dev, "failed to remove power domain %s: %d\n",
+			pd->pd.name, ret);
+}
+
 static struct platform_driver exynos_pd_driver = {
 	.probe	= exynos_pd_probe,
+	.remove	= exynos_pd_remove,
 	.driver	= {
 		.name		= "exynos-pd",
 		.of_match_table	= exynos_pm_domain_of_match,

-- 
2.98.0.rc2.307.g244b56dba8-goog


