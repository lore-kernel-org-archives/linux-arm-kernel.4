Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4542D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iTV++s6K;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FdjR4ZJ5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZbReEeCiz1a7mESAS4S8NlFq4tKE/B/3sF8HQuXT1fA=; b=iTV++s6Ko5CdCt
	E55ASs3adgPB3tIKspT9ACbaV6dQlSsclxsjn1NbMGMLi5JglNimEl+UreEq3IZJUEG7T6GG5AFN/
	sNCum4385fEgYssBBJ4VRiy2y5Co0cas/IlMkeuWLGUdiYMuDcqLK5kUUO1lHBVtDThKWxNidAOPO
	8KtDgT2rpJhI/N9uPLSs+cO73yxsZnX8hh2H53CySAVvjjkq4ZW8V2CI08VY7aY/kTmFelHatumyL
	7VXdoH0tUpXak2qjnBQ0EY/O9I9dGauNukL0NpXVx8Qt09WjV4UcrJFju0s3hdD+6kW2cKVLzoBdi
	J1jUI2RkEJaD14AiWIwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9i-0000000HCEZ-2Dft;
	Sat, 26 Dec 2026 08:29:34 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9Q-0000000HC7b-3g6z
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:29:22 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so4977203a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273755; x=1798878555; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbReEeCiz1a7mESAS4S8NlFq4tKE/B/3sF8HQuXT1fA=;
        b=FdjR4ZJ5tYWQxUBGfCQZb8QOLWXolwRHy0ewux0X5/9Kp7NLKxUopLJyOLRN2JIneq
         H6+UlyUcVKmKY4KuaLf42Go28X87+Uq2xrlyj+pgrA4ub2cRwZo6TQIuS8OAN+XVTWDW
         7hvuuCQDtUMjYHZtShpLjTy+z3OhXpjIWkM79U4zEXwUFD699PGmCP/i3ZqGlhVQf+q+
         BCSLHmkfz5uefg0vBGp7snqhMpcX2k6Zq6jIo7W6Krr4sax/I9O72KwiSRLG/rfwk6Yw
         slHKW5hETV55DyXMnWscDsYhrnUxLxSd4mmzvanKDX8RI/Ze5vFxw7OvgJiPnoXlj66E
         +WKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273755; x=1798878555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZbReEeCiz1a7mESAS4S8NlFq4tKE/B/3sF8HQuXT1fA=;
        b=TGf/Xbj81VBJOkaAt4SgCAa3uSIUBV3+GW89313lHGukvSeRnDOtDkcKOmpwIWs+5G
         biRyHVTkDzA25x0+UU8Zjf2HyZPSLzTksUleW+5LNXv+bqv3824kuBoXa04mDMa6iKvH
         WaC/uyquZ5T6iJ2K7hvSyobZl/6YZH+GKeGJBQpxoqGpq3KvVk3FFwq1vr7fdBE1CGE2
         86EOc2MHOIIQ6OqP2KcIisTt/ilOACyIMRQGgBiS2Q0kkw8u+BLA3DqMXpjTD1P/gE04
         3HUZXjSFMHBChlEBfMGy8uk//tcg8itKufqqV9do5xOe4AuG2EXeaHuVRyYU6GB0J0v0
         amHA==
X-Forwarded-Encrypted: i=1; AL+hErEx5fdapEFw0crBpf+V+n2m0s3evdzZf5CQcQKMzvEpjubUHEiRaqbwrrnCq4VWSyibtQFc+FHpvAvEAJSmnrmB@lists.infradead.org
X-Gm-Message-State: AB4q+uGS2RU+xmuQssyW/09Xpo16atmh+SV5WWLKItFMftPQ1rgYjoP5
	4auBQfirsddw9LwDvwJWf66A7Xtt17M7+u6GM87JriY/xzs3MYemeMT1tSVbJxy3cTs=
X-Gm-Gg: AZFdTZew3pi3+fjeZKu9z7Yy1cu3raLcCO0KZOopIUAR1ZqkPWsfOHRVPvyy3Cn0khp
	o1jvwQnBM2Dd8TLWZ8xAf4MJLOA1s5NJnV1efUcG+1wSZsPccsI7qkgW053YMY+VBdtW33FNgOE
	mCo7RmW25PmfoJb+WHDmnFfoTsVzAirqkM+pK8vazcrFBruXnppJmjbkveduKfBif/XYVKkYSvn
	5mgCxhRfBoJ79xaF+4ac+Vxh8sJGm+iqkyk+9Co4GRoaGg3JJwJbivcwsB7e7lxWui/er7NHG2f
	JfhJWaQwHEShQbyItLbioGrXttkxK/rpQP3LlRm+GtDQ/22lJl0N2ZI7HthE7puRGgSI3TyU/c8
	UyrXTnUDdmAvUxtVUV3MR8gA2O4se9xQTr+wrA1jLDb1UJmBwguW1IjEw0gUJYGePwZ0YMsqUGB
	Xm44tBlCmXtfCOjHgrF6+7LtXhtaBdcOHdP1Q+O1/jlKJ+GSicKg3KOAsIhiUYHzXgZMf8s2wzp
	r1uhF93snohb/iz6R2AJLV45HmXnxqdxACTtabIUvqxZ8LTkV9M7vLp0QFBnbZSNRxsHIewpEKc
	Z5yvvVyczCk64fQi0JRzmCF/U4Ff5yMegKwvuZ0LC5kihSzqVZ7wkMFqpqMWlt7sZcNqL2QEGSS
	6zR7aMVUxGr9JcxS9Plb30h232WCKBMgdaj6TSkE=
X-Received: by 2002:a05:6402:4597:b0:6bb:3374:42c1 with SMTP id 4fb4d7f45d1cf-6d2ff9c68f0mr7723577a12.19.1798273755291;
        Sat, 26 Dec 2026 00:29:15 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:29:02 +0000
Subject: [PATCH v9 9/9] pmdomain: samsung: add support for google,gs101-pd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-gs101-pd-v9-9-82aed26e3e52@linaro.org>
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
X-CRM114-CacheID: sfid-20261226_002917_750853_E95C7A7B 
X-CRM114-Status: GOOD (  10.24  )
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

Now that parent-PMU regmap lookup, driver removal, DTZPC SMC
save/restore, and optional domain-supply regulator control are in
place, wire up Google GS101 power domains.

On GS101, power domain local power configuration and status use a
single bit (BIT(0)), registers are accessed via the parent PMU's
regmap, and DTZPC SMC calls use offset 0x0204 from the access
controller base address.

Add gs101_cfg and the google,gs101-pd match table entry.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 6e42ca8f5a4d..ff9976aee88b 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -10,6 +10,7 @@
 // based power domain support is included.
 
 #include <linux/arm-smccc.h>
+#include <linux/bits.h>
 #include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -265,8 +266,17 @@ static const struct exynos_pm_domain_config exynos5433_cfg = {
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


