Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357B5606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yjQAD6dg;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=okR5elif
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W2WXHEGmrhyR8GghDMU++Jbi8lxzBlPZJ/KkLmvgooc=; b=yjQAD6dgWj0hn0
	jRsAS0eL0JGWCmRZM88MLwXCEiSUAONS9vXwPsBel9Y1tb1NK6mKml5UbQ4um3D+s129jU/++oAqU
	hniEz1RqziFXwdYYXOLNaKMIiYZbpgEGsxKcHwxn6rUFH0ARTcH+kxfPYpJqux/KwpPWA1DQRqL4a
	Uw2vgEPYeu/wlB3jFUZJSGoDEyV0LFq9MyWZXxPfA17X6BqWuOlDTDPN1/DXR+HloBuFhDvRCCg+Z
	8AezotQQ13RuA6lAyUuYp8KFDZJyYYIZpVMf98BiqyPTXWna+DNVT2BOnO7sJ0XnJFly4Y06QMCfa
	gtwduREWtaov0d4I3Lxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCZ-00000005SiF-3gcu;
	Wed, 30 Dec 2026 10:46:39 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCB-00000005SSV-1Ogm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:46:16 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c5a81651150so156269066b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627573; x=1799232373; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2WXHEGmrhyR8GghDMU++Jbi8lxzBlPZJ/KkLmvgooc=;
        b=okR5elif0Ks7OAO+pJ7DNM7o8FoYeSEZ9/rarutr0dTrpd8seqJ5csEYnKh0KtlFiq
         TRzCBKziHYMHomiBMO+7oNM4kmZplyj6q7XjPCQVb0Xt1CgDJCSYjVANFlOELh+69MC1
         2hknfXbLea8YQ81WOJ1buDwTe5ueoJo/U2K+WdYe4ie7gGK7Pk+OI1qnBTTRpq+Cw/d6
         167MnItOkH4tZLjcHyFpAiOkVzywuFV73YWHn01O1sqEHdbb3GXmNTncUhmpMb97jF9B
         BBB2IPS74nnSCAEoAJmCQPCrV4V5agoPKhybxoIPqoSLYTIh5sCUt3LYFrcR69mGLFVq
         0LPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627573; x=1799232373;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2WXHEGmrhyR8GghDMU++Jbi8lxzBlPZJ/KkLmvgooc=;
        b=ur+PLT4+zJWucRzjF64rTvyyXgKei0l1bebBMLQ8KqO6zf/833ImWfqD8zxqMWQLNa
         ivqkOMwSFoP1XshsDpOq/9M7lUOMDKf9yc7M/iAz3z1Hdrvw1F/8gXiRcXu5C1a05yJo
         RyCOQpxanU6wsAwFXz7xPyi0jyb7TxLykrsf4T7N2zqqYnaIvhjCsWWNpku6We3SVfbk
         wy3SkuxbXQ/wymkmbHz0kVpCg/MNMn1X5GkCzncs9NVYyZPMQNLwz5XjkJfo81R2CMkq
         4FjfW1j0TsPwqhg+KpdaG1hIO6jAQYXOyAgL6E5ukBqxEfUyODJJ07AuVGYCHMW7LB2y
         qb/Q==
X-Forwarded-Encrypted: i=1; AL+hErGGk1AymRb7P5xhDvqq2TADqTE5GerKSI9TxUY2WWLNcl/ZuuYtOFBiCy3HiFtXrXl0eW1UmoFWCa1/10b4n5UV@lists.infradead.org
X-Gm-Message-State: AB4q+uEfY3wueMYOyF6buF6/hJnFEfO50Fmmg5sAqhD3z7ChkJFB99+w
	lw11T1ZxRxmcVNbCZYHajl9drDfV0JIKqn/yT5Y847dJpZPokWItHEBOqJViwTw7NBo=
X-Gm-Gg: AZFdTZcFumqu2Fx+TBozbdyL0FS0hMiLRSFM1z8HBq97xrdcwiPC7z7s/68qMBinpHf
	4HAX1KuGDBGnrlQqlzf/86GJkFL+F5yzX+AjxbkOQPa/AVZOoI22s7G092iUr9wWq87y+lUBCk6
	dM7/GcDRJgEByBknnZXNB3SSSvo8rkAcbk6mXUdeOaMHB7mrafpV/bSg7Ndl8ZU969P6xE6EWJ/
	+8GyyBJ6P+X31fRvmQBaqWOyPx5uq7AfEfzWHe6DlgDN/oF4B2IMir1V7loMQKVWCBWC837nGPH
	QM8zNKQgUBW/Ycz0a36b+IY3mMtbtYO+fTKwd9a00UIEU/bbWS56BRq1TCJW4Tkfptl5NJFUa1G
	w+hfNG12LxjnLESx6p229reOycPp3vhUjPA/igyIbrFTQZUMzv/jxaxsc4e3xCbGeWmWGYB/Cs+
	3/nUdXJ/bJwZ1gOw8Cxhdk/BsXX4RtEAKaWAp9pqwyNyjWM/ZqzQJR0bdTjPyOQYmz0p3zAAmy0
	LidcvZpvepBuOJlDHHLGon3K8t5bdoKYKGZnAvOTSvnVpQIOpug9dMUmGZfzmFtQHin4xSgl0vl
	AirH/F5aIwuE67lkCww96SlyO2MEFuSQVvxaeOuQyMJJqM+TCqTsE9USvJCnpoTdJFqZ6ylP5gk
	mPqdOD6kqB1DQZt+6+PKWzTxwcsbBth9psvYoNQoDSQ257Aud2IS82zdHO1X0
X-Received: by 2002:a17:906:478f:b0:c53:6d61:66a4 with SMTP id a640c23a62f3a-c59ea82e66fmr1570665466b.39.1798627573558;
        Wed, 30 Dec 2026 02:46:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:10 +0000
Subject: [PATCH v10 9/9] pmdomain: samsung: add support for google,gs101-pd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-gs101-pd-v10-9-634993bf6c3e@linaro.org>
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
X-CRM114-CacheID: sfid-20261230_024615_417740_97DDFA0B 
X-CRM114-Status: GOOD (  10.33  )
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

Now that parent-PMU regmap lookup, driver removal, DTZPC SMC
save/restore, and optional domain-supply regulator control are in
place, wire up Google GS101 power domains.

On GS101, power domain local power configuration and status use a
single bit (BIT(0)), registers are accessed via the parent PMU's
regmap, and DTZPC SMC calls use offset 0x0204 from the access
controller base address.

Add gs101_cfg and the google,gs101-pd match table entry.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 8fcabced3243..0724f14a9169 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -10,6 +10,7 @@
 // based power domain support is included.
 
 #include <linux/arm-smccc.h>
+#include <linux/bits.h>
 #include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -259,8 +260,17 @@ static const struct exynos_pm_domain_config exynos5433_cfg = {
 	.local_pwr_cfg		= 0xf,
 };
 
+static const struct exynos_pm_domain_config gs101_cfg = {
+	.local_pwr_cfg		= BIT(0),
+	.smc_offset		= 0x0204,
+	.use_parent_regmap	= true,
+};
+
 static const struct of_device_id exynos_pm_domain_of_match[] = {
 	{
+		.compatible = "google,gs101-pd",
+		.data = &gs101_cfg,
+	}, {
 		.compatible = "samsung,exynos4210-pd",
 		.data = &exynos4210_cfg,
 	}, {

-- 
2.98.0.rc2.307.g244b56dba8-goog


