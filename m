Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD54606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1A8o8UU0;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T+cpGPGP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JQXfTE3nc/cGsS2mBZwI25DRJrHodUNkceKig9SuVJ8=; b=1A8o8UU0Np0B5A
	kJrhC+CWXGvdgVi/17rNcLJ5J6pLzwKMlX4DqvMMEB12a+BukcIDrlsHCRchkBkmtzgTY976kkgqt
	wm50/PT9F6c75SMaq30FNpVINyG4m+gorhuC305q8aISwG34d1+X/xwltmNKVm3uXaysc4OX34ZVM
	J/EerbaccuCcfhD9qUUa/Rbls3v3QcFlG4vtiy/u5GEF9i7UmtpMU2ghl25iIQxwld/5Iwg18zcre
	myfoGOyBf+QsfkfpVmt2AW2FrwOzuSirMqd0ZbzDVYgFJDzNBXWaT9V4Y3A3p4zCm/DCsjUsfFN2q
	grn8EHk2OdAXnTj/t+MQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9f-0000000HCBZ-1YaW;
	Sat, 26 Dec 2026 08:29:31 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9I-0000000HC2D-2tgk
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:29:09 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso4395790a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273747; x=1798878547; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JQXfTE3nc/cGsS2mBZwI25DRJrHodUNkceKig9SuVJ8=;
        b=T+cpGPGP4kT2dtZf28MRlZSWDjrW/snDa+rmppUHgX/ttYXbDivBeCaPV/fT4cPOuV
         ZyqCgc1J9JpqbWKWBst6je290MdOPhDj1gBmhN2BndhPkGUs9eCIfZnt4vLwM/RVW/Ur
         o/y6eyhNLLklCtCCt/URCzqnx4eETD2q7DoEfBEuMdLG85W3K3NaNEEc2Zyj1KzpRcH+
         r9iktpcQyVkB3BWJxG3zT5jcVTC9n7vkiv3AptuBN446OTBIBcLfmCxi4CYsbRskC5xo
         L8cmmX8UINVK4n6ra222fv7fo0rnjmGOxKS9gcufi417XJBQmAN+1/OR54ftrEpxSe8n
         yCFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273747; x=1798878547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JQXfTE3nc/cGsS2mBZwI25DRJrHodUNkceKig9SuVJ8=;
        b=1RO5NJtH1WQXy2LItviDxT0sZHyU0QYuQIKMxve9b5MaNfiWdZr0R5KmllCCPIUB6c
         hcNb/gtCrTTzEF3yquH0099pW0WMfGKhhEpA6TrluH0K8ldCluERQ87L2nPuwS1aLY+e
         dqRbxa/W0qRZI1Qq7JyxC/w4lP1Pjr9aaOX82GNZlZS5nGSKnjtEd+aaYI09v1Sw+XSJ
         U6C1nFlxMMi8uk7yN3vx9VXHTr/GXPgKEIyKQ796oa5wyk5MqiwbXLNNAEEb+Ij9fM2W
         EIJZAwdMcmjVgNogb1JWR4J0xjKCj1hnvCqCvALjLavRLRfSGLYijomnmcDV3lvB6r7v
         cvpw==
X-Forwarded-Encrypted: i=1; AL+hErFa4wAzUaxiEYIm6G1l4y/qgDJPNE/nKJat/vYxcs4Drzuw7465AXhDTOlSpH8mFWXnxMSpxFtkitiyh7G7c1pn@lists.infradead.org
X-Gm-Message-State: AB4q+uFyugqnaSVBDw4nh8dSZtdTl4B5uakTHu/fym+sofmbcEs8qcZA
	cQmvS1EH/DU5+Bir12yMkdhvxloOLiKtrQbzdgrHVbfdkGYh+H44Rpua3XLT1dLpavI=
X-Gm-Gg: AZFdTZdbLEUdCwJifXPs5w8mgWgMmKYiHyPFJ/7BiKRle4m5TmYVJkcDvTUR2NLlRID
	R1oh7M7M4yufcZi3yUGMa8odCv2jKvB5HWC8llozR8cQrCYF99sYnpCYuUsyl6AiNxDE1/d1Z8W
	ZUWoFx53dVQ0JqyU42o96nUbHuexviSWJoOM89JHdDTDuepKB7Wlf3rlp/23+JBHGx24zkIIVJm
	G6SCXh9XQ0OI4L/dPkaFa/qQpZlBv+Wr62kinTot6G5gBVN5rrhkOB2wpDdNyvJnCgojeXjkPdw
	SaDffIsK2PszzTBKAn8qX2IWK7Uz5cPSihD0BrpLn/RiFtq2TpeBf8iRQKfJ8J0LCF+tZ1YzhEv
	huC0HBtw4ngJebaX6JwtG2NZsKsqtPuFFXcShe+pDjZHfvIhf5t7TgBSwjvOLEMXXjErgK4vcOs
	MgVVlydNAd0cm3fGSEZFp+GNEcLyC/lTB58iVonxd9sT3SZ3WoDxaL+ehzb1zw5JsJXF+krziT0
	R6d+NHyzpnfFFglNbE2WMauVyUswxZCPrR2nPjDaaGYrXQ28NOpdlpGQQGUAY7Ql47neNP2QNq8
	7ZryBnofpiEBeI9ma9SYnYO/etjGrTKveYnf8ZlaQlKWM0kXMFboTi9MOog1v4u/5A2yMScp1sT
	SrceajqZRkCD/+p4lQ1G4d6Lp/VbOiKuXLpoMlkU=
X-Received: by 2002:a05:6402:280d:b0:6ca:e1c7:2d46 with SMTP id 4fb4d7f45d1cf-6d2fcc619f5mr7069978a12.3.1798273747064;
        Sat, 26 Dec 2026 00:29:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:06 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:57 +0000
Subject: [PATCH v9 4/9] pmdomain: samsung: implement remove callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-gs101-pd-v9-4-82aed26e3e52@linaro.org>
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
X-CRM114-CacheID: sfid-20261226_002908_792364_94CD99C3 
X-CRM114-Status: GOOD (  18.67  )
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

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 41 ++++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index dabab5c9d461..3005364fc8f5 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -33,6 +33,7 @@ struct exynos_pm_domain_config {
 struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct generic_pm_domain pd;
+	struct of_phandle_args parent;
 	u32 local_pwr_cfg;
 	u32 configuration_reg;
 	u32 status_reg;
@@ -223,21 +224,55 @@ static int exynos_pd_probe(struct platform_device *pdev)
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


