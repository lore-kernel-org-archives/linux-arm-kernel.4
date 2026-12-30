Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA76606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uYqhIftx;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u9ogW8ji
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=08SugUvCRrOe23YFHhgn416rJQ394Xc+B8b//cPTBf8=; b=uYqhIftxjMd7IU
	EcwSukc355KEiE0kgRW7f6PE6h7TSLB75Uv5QCA/DsbJlquBt2IQeH3HTGIqwT8ABCMatrUPUZnc9
	euFYXl6imFvibZ8nCk1wrFL6Rgh8woyR9fGDkRPtpZ9VifiAFE4F3gKKhqnb97g9Sw0ZguDNcZYpj
	Onh/c9FWbRl7V3tMk0SPclN+gqRi68ISwu1EPaZJcjI2M9VptwlalFlZ3mcCcB5mJV5LOggSNXVBO
	M7DRtFJ6Jm4uzOij296HHbFqChe/031FNxRkdy/QUpUXkMyS4uOWzyizDOgAIc+lFLlQkvFh8+Pe5
	/1ZGo/KOJSowKCPmzbrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCY-00000005Sfj-0iUO;
	Wed, 30 Dec 2026 10:46:38 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirC7-00000005SOG-37e3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:46:13 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6de3e5774a8so2696391a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627570; x=1799232370; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08SugUvCRrOe23YFHhgn416rJQ394Xc+B8b//cPTBf8=;
        b=u9ogW8jirZsp0bal2mXAnYkau4jcK3fDn3VBEtcInI1tS2BEf2hBDzDfuujBDZYjN3
         AMs6WBWwZEH+/XepT99JJlZNCZ7EKiEuUv6ghu9TQVOLrHOAYgcxitqpdk8oi42TSbCc
         F7pNZfmX4usgZtsKan8TSzgZ91/+SUXIZAbR+pj1kUrhT5EexK50s8bAqr3swF1/KdtL
         vluDHyjfh/GklOJus98sMCm3S2a+3SbFW6kOIrYz17WEb1Awj9IIZmYknLVZRdd7H7bk
         tt4Ta79WvRyP266eWN1K62fhh8ze7HjZRKr2fuuVxgzqvWgy2eEH0s1xbrJjnPgz4ySb
         Cidg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627570; x=1799232370;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=08SugUvCRrOe23YFHhgn416rJQ394Xc+B8b//cPTBf8=;
        b=09fcjgFEezkrokT0hQmiJWfI4HgdwBAf+TnyQW1tr8Clr8wyxenR+wXye2UzJnl3ER
         5ELZnx4g/EV1XzckPGii9NtsnYv7rhclyfsyogCvvJpi42bcjAjEkyA68DOlTajWX2g5
         VCuPQofibDqQGZu17AwyLTTHWg7VslpzSZhYtAXOmI/eQrbYsr9ySsNLkSaITlnyymeV
         YgOdnFM3zsUEGteGtLNsa6K7N2DKDYY98879pOlSiLdg6mbaaSon0ewEei5W6C5lg1m9
         6yS7CKXO9/37ui6AcXIgXQGijc/FjbhOa1qePf4i0t84FFixES5ZnF09f9j9kBFBYCBQ
         +/RA==
X-Forwarded-Encrypted: i=1; AL+hErFZI9Ib7ddAGKPEf+6DSYn5lp58AlK1gW+VB6ET0JqzZxwFr/9xnwRWb0RsHuNGRLVTkLKMEYyNPTCq12MPILv1@lists.infradead.org
X-Gm-Message-State: AB4q+uGDqK0bt7d9bW0iJIWZh25PY8lbKTNuHtCX5en1xLgEAehiTPRY
	6DMbdMTqAPsHHm9F3q0yEgoIVUKrRvhYmzxvnhTWnJgFHvjnmLimjKqRKnSTIPIxwqg=
X-Gm-Gg: AZFdTZeAg5KDSs+fYZ/AnNCy1tITVNe8tcLvw4Ux9cqn5nEBomo35oJhOpq5qwL1lhj
	eAKJpsYZ2ZhQKNLNQw7TQv3HezFxsUvU0DJ3Jw2sDHj65F/a6krsE34INgNosmZnIoPC3QJSlyk
	91HQrsEz15F+QLP98lRqeJHi2TGl6xvLkuLORXqCv+x4UOaFzePoDRqvKbWX8wUcBi93saoov5+
	BlIaNiNLFPBfl086YJE+G6B9ccvAJxB06k/Md4IS/meQAusMpGUfTqvH+XJ/UIeWpS66PTFvMx/
	cW1RXJMctWFki3egmF3YdGkLUH91E6O9t31sBlMDd3EKdcsZ/vSJvylwUsr30m8KYicCRwakh1D
	BqXhvAVpd/rRLL57HdSwIlaPHKlycCV/ARDmGdX//QsVVyBXRMHWwdyYekVN/o7gMY6wil1EmM6
	KrgHdaWWkN6TjCORBpg3131xATi6MI6DdY55lpntwd/HNxYR9eY1XPK+fwB94U22YAtCfKQchV1
	zEgZWPjhZF/6K/epQERu83NAIAxFfQvWaaZX9xSo9K1xl0tHTSYnMmvkbIW+ux8NqrXJcRsYb7x
	DMAblStbLYCwPyjHZzd3TIDcA2HOfpJoMtiSXwUlgFLGlfoPKks7RJ+SWUX4JLZR3kUuaZFbO2Z
	itAAb6fDPBj/s1cLfso57lfhZdbAeU8XxRLkaMH0=
X-Received: by 2002:a05:6402:3512:b0:6d4:41b0:f6f2 with SMTP id 4fb4d7f45d1cf-6d441b0ff64mr11170161a12.43.1798627569745;
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:05 +0000
Subject: [PATCH v10 4/9] pmdomain: samsung: don't hard-code offset for
 registers to 0 and 4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-gs101-pd-v10-4-634993bf6c3e@linaro.org>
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
X-CRM114-CacheID: sfid-20261230_024611_810809_97A47DB2 
X-CRM114-Status: GOOD (  14.52  )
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

When such a regmap is used, it covers the complete PMU memory region
rather than an individual power domain, so the configuration and status
register offsets must include the power domain's base offset instead of
hard-coding 0 and 4.

Store the configuration and status register offsets in struct
exynos_pm_domain.

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 8aedbf0d300b..1487f3021b86 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -35,6 +35,8 @@ struct exynos_pm_domain {
 	struct device *dev;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
+	u32 configuration_reg;
+	u32 status_reg;
 };
 
 static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
@@ -46,7 +48,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	pd = container_of(domain, struct exynos_pm_domain, pd);
 
 	pwr = power_on ? pd->local_pwr_cfg : 0;
-	err = regmap_write(pd->regmap, 0, pwr);
+	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
 		dev_err(pd->dev,
 			"Regmap write for power domain %s %sable failed: %d\n",
@@ -66,7 +68,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	while (true) {
 		unsigned int val;
 
-		err = regmap_read(pd->regmap, 0x4, &val);
+		err = regmap_read(pd->regmap, pd->status_reg, &val);
 		if (err || (val & pd->local_pwr_cfg) == pwr)
 			break;
 
@@ -192,6 +194,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
 	pd->local_pwr_cfg = pm_domain_cfg->local_pwr_cfg;
+	pd->configuration_reg += 0;
+	pd->status_reg += 4;
 
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
@@ -202,7 +206,7 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
 		exynos_pd_power_off(&pd->pd);
 
-	ret = regmap_read(pd->regmap, 0x4, &val);
+	ret = regmap_read(pd->regmap, pd->status_reg, &val);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 

-- 
2.98.0.rc2.307.g244b56dba8-goog


