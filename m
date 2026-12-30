Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492FE606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dHO6MN1P;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dYSbqjoy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=f0xm5G23iaQsQZJXTQmTQMumbnerrGAX6MRbUfOurJs=; b=dHO6MN1PDBzfJd
	jxy9EJ1Z2BvB8i25aU1wqivYmyhDOwbxpTuQ3p13h5BL5YHXFkQInsYRccyY3398jQ5AroTJNb3h+
	SUD4jZSFDFaMVlkL2WnMmjUUEgrFtfVxKGjCK8MfYaYuZPNYmX3uQt3ThXU+KyASOqhrgcC7wjB+5
	ydCAVHC45zWtSPQjFGIBrlcEfHrvqb5I59SezE68mjx5qGH1Q7fsuamWTlfyC2a76cirLdcciqLDq
	/ZIdRmja9dNz1OvPEgXL2QT8FiNQb7pFtFMaQjuBwER5KVcV1ktRs9P1JyaRzmKMyLC/Hh+NLoSp1
	boKfH102KuLOhysHDv3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirCY-00000005SfZ-0Lcw;
	Wed, 30 Dec 2026 10:46:38 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirC6-00000005SNg-26Qg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:46:13 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c56c8410f28so1317983166b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627569; x=1799232369; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f0xm5G23iaQsQZJXTQmTQMumbnerrGAX6MRbUfOurJs=;
        b=dYSbqjoybxeZapEh0EY9kMj5g9jx+L5AncC5kAkzSaUULn4dSIh4ywrhriPKRh39ZV
         LObmk3Y7BMu8h6rZj3E+QtZEvxe6o8kVp1hKes9Q3LHHMSqg9yu5Z7LGL+10dfxVrOL8
         KCtzESKglWdVKgqlAW8x4UyuDVFpqM4OkZWfAYvF0mJkTMiqVKYuYws4gAX/sEWI83qA
         YmK3eQ3kHxyQwIqO9gLv++7p7MnpXglSk1cQaGLYPDkWztRPeLq7Ry3aY4H55K5JfTRJ
         10TDOytwX2/S17X3Ua0XyOmydNRDj3I4IbFmI4nRIuk1mHlNlOcfewOMj2onBarMxHQ6
         W5BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627569; x=1799232369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f0xm5G23iaQsQZJXTQmTQMumbnerrGAX6MRbUfOurJs=;
        b=yfQUJAt9Ck6aMIveH0T4jXlADFVfv5ENsl8CSfuZt3Dsy+1fRFDTmcVIVcCKSzXunf
         DNI/MQSLd/Cgqt36zmmzrakBpCkE0FBAUIx85I2jyj2wTpuASoaz3JcCi3zdYlzIC8MM
         H/Zi+U64OvmgPjdI/IS3HDmG39ZwV2dOXhsaDhf4hdHdGL7hwLegiPAKUnoTuE0AmxyA
         PeINKBXA5lIvJWKWR1DDik5BFRgFB9dorC9O9lax9pjtjde4OwVGWJCbxKS+EqiMkb8X
         bFDa1wH5Zsh3QIoggCA10qMx2d5iRCA6NlGmej8BYix0+2dB0PNBaRfrpfLTb33PUJUb
         TGow==
X-Forwarded-Encrypted: i=1; AL+hErHV6MzCWR3oyg7snVu+DtWkKbgiJ4HCFsVRFAGwwoaCE6l/WPDfIWRBOsjmc3PxjuA7iBGxrFCgn2H/8Wp5cvn9@lists.infradead.org
X-Gm-Message-State: AB4q+uHUGlbuE2zh3SMKRbbY4p4eWwEzaZgjTm82vl4LT/dmlcqmx1yC
	KNi898iptWxeCN3IuCWIegM0duOFLonRhyYdNZ99ZqDG8iawKbk99DNDKYS+aAmApG4=
X-Gm-Gg: AZFdTZfmQ7C7IgXZPBI5V2tQDBr6eEDdNr4GPIDmbRTmjipaRiMAeYM4aVnISmtMfeL
	6MHNmyObUjBF2ahFVrxkTum5++6PfVAbjEMfD2yWBh08QcEMvw6d3gLG3FeiC4yetaG5AbrSBla
	9xFOiNlVUVMbrpQpugyBG98e23PrulRlCx6Ou6RnuTfTrp1CT5mE4fXFFNyu0RiQYkBO2HuqdkI
	PFDWtpqToZPwpreRJ0jk1Zha2EbJ8xZ6SfbJlPLOSFKP0r3UGlsjVQ5bjbAFtuYKFNiIZJCKgJA
	iiFVY5tIiJpglcavYcp7KK96HLWns4yfdc6OZIVKIIU4AYR942UIvtnWzlOVsB7Wxa/Yk4RF3IN
	bTISxAfNExLGeT3heVaLcxJPULoqPDyPFtsaE5rYjFwMWHaxPrTFHI1IR1c82KPTcq3dLnKz+kf
	/jVGjUIE2JMs6tW/VSv+wC8D9ATlxqYoRM99B3KOoCg8MmZttKCtPt3hQ7aZHj/solJvPS3y1ay
	q+4ofqeA3GIKOCBQigzhZIWI136AquxN115Iar0BkDMdrZnN+yuILQD1/sujXn2lR8RvH4dCnBx
	33DyCS+FFwG7gXfKTaCnMjT2IFGiRvU1qp+TDRj5LtDuDXAip54NR0tKxN9e5qqjZJa2naYe/lv
	UTgAEt4Mvcb5TAATVXc4K214Blac1R37dN03mwHg=
X-Received: by 2002:a17:906:dc92:b0:c5a:95b1:8380 with SMTP id a640c23a62f3a-c5a95b18a39mr34825366b.25.1798627568761;
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:03 +0000
Subject: [PATCH v10 2/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-gs101-pd-v10-2-634993bf6c3e@linaro.org>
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
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024610_556664_C1F45E97 
X-CRM114-Status: GOOD (  12.07  )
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

dev_err() gives us more consistent error messages, which include the
device. Switch to using dev_err().

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 824ffc0b9c3c..5716835f4864 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -29,6 +29,7 @@ struct exynos_pm_domain_config {
  */
 struct exynos_pm_domain {
 	void __iomem *base;
+	struct device *dev;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
 };
@@ -52,7 +53,8 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	while ((readl_relaxed(base + 0x4) & pd->local_pwr_cfg) != pwr) {
 		if (!timeout) {
 			op = (power_on) ? "enable" : "disable";
-			pr_err("Power domain %s %s failed\n", domain->name, op);
+			dev_err(pd->dev, "Power domain %s %s failed\n",
+				domain->name, op);
 			return -ETIMEDOUT;
 		}
 		timeout--;
@@ -116,6 +118,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (!pd)
 		return -ENOMEM;
 
+	pd->dev = dev;
+
 	pd->pd.name = exynos_get_domain_name(dev, np);
 	if (!pd->pd.name)
 		return -ENOMEM;

-- 
2.98.0.rc2.307.g244b56dba8-goog


