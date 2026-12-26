Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE5B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZxhEduJi;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=chZGQGAu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=; b=ZxhEduJiBh53x2
	NXRzP3WgB9qBXAKdWD0oqT/QaoPzT65xoPOsDKk3qIqhX0lrc23Jjnd6w0JKbmw+iQOoBT21ZBCiQ
	Omxkw6NC909tPUOyq+5zBS2e27yokHDqYqIBQVdKIPOi5MoREdJt8JFXV1FkpzPuX++dO5p9Lcn1C
	wWTezYKOu79e/s1YENNw3osy2a16Sb1+a7YtTpn0rbS0TlEkBb83PNXD5DSAWLE4SSsK6Tj/1KnHH
	MpjxbVdvjQpGfd2VQCsQFb5DtLEg/qplEBJ/+vz02teduNXO3T3AxKvQlAN2lJDhQzhga2BWxkFVW
	LNqnyma2Cs4Ybvqc0zZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9f-0000000HCBP-0zhi;
	Sat, 26 Dec 2026 08:29:31 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9H-0000000HC1U-28iK
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:29:08 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so5389677a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273746; x=1798878546; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
        b=chZGQGAu65TMk8XiaaCsqlo4EJo/pudLD0g+bbVD370W++UiwA3p8S7AJH3wPYtfj2
         7rZpyrSyRKs+jppttODYAWj9kwgwIUXMetzzix2aydeGlNhyrnRoOHCt41xJkdW37WLA
         J4QdP+2Eg6IAgbYOiJLqByf3zH3TRqtUTs06imApi0lrSzqGSl+bDwLOtqapWqHJBci2
         saS0tGIErtCQk7MkqxRFOoe9Quk2toR2D4X9QGMGfC04KkHNM2jUP1MClpzEO5WkioaU
         cus1BWJgNKtZdc9fCuWgYEozydVbXTroWP7jvzY/LDygqItHeev84bz6tg3Fg6UHHIQV
         HhkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273746; x=1798878546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
        b=wMmhSdtbOt36/GR7+gHZ+ImnhiFxFGlsw2SPMhiPHX+xyZvFjH25IP/Vr+svxURMzn
         u7JdJiKnmYpRzO/j8wqBLShHYLIGOJNDvhUsrmvPA0wzLpscZpaPL5NGmeKBjBKcDjkD
         4qX9dxu1d5n9UHm6RzVXWg+Kb7+5cdoufCrJ272cBY36rueDDIoY8PM7HoTS10/oE/dw
         CLu3xvORpaGI8RZFEjOAr1j//AMQep0Mxv3KhEajOT+u+AFCtogIbfSkCqXhm2leZf8A
         w87UP0DUH7RdaYUq6cSkDvSVE1FoQ87imZWCnlMQnI6xkXkPi6fVPlEPLinYS+E9Ev6F
         rr+Q==
X-Forwarded-Encrypted: i=1; AL+hErG91tiFdMdQ6saAVL6NP3nByr+P/Or0CzZQH7jQK9XYPXWe8DLWmKPV0U8PEl2VDqGcZDl7FPjy9Dn6pSV0UrMn@lists.infradead.org
X-Gm-Message-State: AB4q+uHPucGVrrDUYRVY0gIC7O8uKfp7Dt6eRIIw0oM79g4Nicww+a1w
	5RP8vjvw0Uc5DZp+bjBH0RaYVwEfpFf/i2pCDXlbCpgCvNSIEEbUfKMOkS523ItqASg=
X-Gm-Gg: AZFdTZdXFDxeeZGcn0XuB9XKXDtnRA3zGV7HEswqQj/7cV1vJOXJP3SwnZHlTvbuz/8
	EdKu4cAaa4ZezGm2P4WqTaCkhdVowdwg25YAybEwC1sYH519FFe00fcCZIj1HeSAPCublw3WfUR
	hUMzyjF947gCdPsoadpq9AUa0SvdA4dXKBTZq0scf3WCCA2oQI+daOaOfws9cR9mocatvf6cHHp
	R7qV0MHg0YwMLu5IH+fYtjEH0uuaL7O16jJc1RjXdzSzHVczZq+/OlEh7jr0GKei2fSUvaog6NK
	U0gVkEv0qn0ABVyBJh/FguIg1iJdA8B2mbFXtsCgjNm0+oyJPvwZ8M02ibxmEWeVRv4eiq7lUIT
	UPJiYDiVUpv1SYLmIn34GyHVMnFjAOeHPPRmyyipvS4Ck2GHL/OMt/fcfZTvocEM4Wh18vYjmCq
	4ak6JrM5q8yDHyQwn4zd1FtnL8RxRAFOcqFSBjG+SeHv+LHGuEeUkXVHpKdePaD7AdBdh13rXll
	aZy0KoDolSKde9qedOLmBxhxWVua740UQQ5TkgEKw4FW2dHQ0zCWJ63S+UVf4EbAXsWb5O6r/Bq
	pNQr26t3Uki3uUvvlHWPNroidaeN1A0gDEevrMMmTsbF9c3Doq9zzh+Y/GquZYaeggV2ru7rh7K
	tUAdKOW1v5zn+zb6F3YMDbkzTBC72MVimd5ZfDFTVo2h8X4cpk3wVvR58o4E0
X-Received: by 2002:a05:6402:42d1:b0:6d1:9179:d51d with SMTP id 4fb4d7f45d1cf-6d2ffda36e6mr7012781a12.35.1798273745913;
        Sat, 26 Dec 2026 00:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:56 +0000
Subject: [PATCH v9 3/9] pmdomain: samsung: don't hard-code offset for
 registers to 0 and 4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-gs101-pd-v9-3-82aed26e3e52@linaro.org>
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
X-CRM114-CacheID: sfid-20261226_002907_640138_A472952D 
X-CRM114-Status: GOOD (  14.03  )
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

When such a regmap is used, it covers the complete PMU memory region
rather than an individual power domain, so the configuration and status
register offsets must include the power domain's base offset instead of
hard-coding 0 and 4.

Store the configuration and status register offsets in struct
exynos_pm_domain.

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 6b2d6bee30a9..dabab5c9d461 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -34,6 +34,8 @@ struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
+	u32 configuration_reg;
+	u32 status_reg;
 };
 
 static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
@@ -45,7 +47,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	pd = container_of(domain, struct exynos_pm_domain, pd);
 
 	pwr = power_on ? pd->local_pwr_cfg : 0;
-	err = regmap_write(pd->regmap, 0, pwr);
+	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
 		pr_err("Regmap write for power domain %s %sable failed: %d\n",
 		       domain->name, power_on ? "en" : "dis", err);
@@ -64,7 +66,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	while (true) {
 		unsigned int val;
 
-		err = regmap_read(pd->regmap, 0x4, &val);
+		err = regmap_read(pd->regmap, pd->status_reg, &val);
 		if (err || (val & pd->local_pwr_cfg) == pwr)
 			break;
 
@@ -188,6 +190,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
 	pd->local_pwr_cfg = pm_domain_cfg->local_pwr_cfg;
+	pd->configuration_reg += 0;
+	pd->status_reg += 4;
 
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
@@ -198,7 +202,7 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
 		exynos_pd_power_off(&pd->pd);
 
-	ret = regmap_read(pd->regmap, 0x4, &val);
+	ret = regmap_read(pd->regmap, pd->status_reg, &val);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 

-- 
2.98.0.rc2.307.g244b56dba8-goog


