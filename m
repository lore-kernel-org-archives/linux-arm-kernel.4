Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE578606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 01:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TqXpgDIK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AgTOkF9j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fNxHxoWoUtxI+OuYcQQG2mmhY19nlP/SwdMbqxIHnis=; b=TqXpgDIKhYKQGS
	qpfx2vybR6rgAfCywfZjfGIpQ0rj9MCwAbxjRV1Y3e7aTYwXWLM1L2q9+IrC1Q5gAlXrmIomXtz8k
	XADupxGVWDxldjEoeOONUtOooKQmU+00xssMkgyI/hGnMODWGhUXbSuknDQ0hv3ZoYvrUYIAltyFf
	eyhn0kcoIiFGkkBU6QDwj6mJ+5DQrcDL+iHBj9YVOcaloiwrZx1pAIY5PluCg0mJiPne9GQhkCy2+
	gA00lr6AyxzcGy72Njy8Co3LGH7GeZltBzi1rh/NtyQ5YyHMOZ3RGQ/yM6DJN2sSaUD7NHduuPebT
	O+Bs4q9aE+QKlyEsOguA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0Ll-0000000FUu7-3osh;
	Thu, 17 Dec 2026 01:32:05 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0LZ-0000000FUnc-0gOa
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 01:31:55 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-49d05d51553so1402845e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 17:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471111; x=1798075911; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fNxHxoWoUtxI+OuYcQQG2mmhY19nlP/SwdMbqxIHnis=;
        b=AgTOkF9jSxSipVo06scWxkxRVK7q87LD13S4QU76N9RXxYCtfJpJZvy253ep+7QmWs
         eMM3Q0/rA4vL44jfrBl1KxVLhtdEdaLhGAFtvD5LaB5azExyGeIG6IXAWeU2RhbTH9aO
         UmJXXw00OrFCpdGc99QskNkCL1vVorkISh8t7cP934+yJFj8mrMn5xv8oib/Y+DgYf8X
         MCRqX7FMxdOraIUC5YrxykJpA/m9eSf3g5DmbbCj+Irkccsv7XrksmGemQFijKW3Cs3N
         vqiaoYyzevgp1XKB684QYWlygHBmLmgksS6jBaiQqZQ17We9JOiN7tefFqg52yFKn6DE
         eA9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471111; x=1798075911;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fNxHxoWoUtxI+OuYcQQG2mmhY19nlP/SwdMbqxIHnis=;
        b=lJla3j7IbjvxfNFLHOcQ4SYoMwybtVq7b/YbQL275vrfG8A2MlrCCNx2E8diVcQbdo
         6BUzN3WxjG7Va1WAYN1tDAEszi80qYlop7l7/rncS6Mz5aI16zVS3X0Ht0kvLrgvBkUB
         lSp8hXuv5mbT1QRrw9KeTuhxx1Di0AkAvMSNBQFjYUuhXm6tc1Xmg/8Ff3jJpW9CPTc/
         QugZ3+zlG7Grsr3Fw+txn2xdg0iA+4Zf8X093a0xJJl+74M5/ZulCglA86/65EyAHIy/
         ywAs0clkg+IpuzVOTRGqx1ANSr+cFBBRNmZU8FJg8ny1ejgcN++jTrlZwLFF8pQ6YmvH
         qGiA==
X-Forwarded-Encrypted: i=1; AL+hErGTdoBnOignziJ30PPtykfOW/iMBHubO+1NGRThfOgIZEmNe6m34UKfWAAOPrY49vkFbnlUiHKUMCL1JDtLT/IS@lists.infradead.org
X-Gm-Message-State: AB4q+uEXG4dOFvTt8x5c32ZV8HeH3fJv+XtuE1pxSQzbMc3MZx5lJbLn
	U6uCNlHdvz4IUKVnFghkCFX0bW+azxsbciHC+7xQBxjrr1o5i9+vamdW
X-Gm-Gg: AZFdTZclx/uWWF33w7DKLHS8hp4yaIAW3gYps4Xx9ZSD6HLIGwhUJ+njkDRScP61Us9
	4CqyRHXc3lEi3lhQXjVJ4ZwnkRrowOuTOHcQtBjnWStavTQCnsTGo4upxX4NG0jp2sGd88Q5YxI
	yH0eDobcBCFJu2u9uk/KzNNhl5xoVbgtIbitGISjg0jTfcnvOfL48qojIH8KuGu+da+gnnOjrhx
	ILdWsE2+fcIZ6RqjN+RI8G60oBXmOST0BUgQZvMiqPLbrF/MNmf1B1MpvWG3uGQPektqW95FuJ/
	BhUUX0IIWJONCIza2XyHy4bnWmtAlVbYAylb8Aqbo15ZU2r2yMm0cKejHgm5cGoBuErrONymIYR
	5UpMGDwJakjgtDTrJKD1wU23Ho21a5zIKkMrCCUQub5ha25iYjcJ0vQ0/BDmAT81qiuP2qoyWRM
	LveV1Fgj4G252m86agstF521wkZhAPlhpcms7Q8wrQYEiNKNf3Q+Hk7PFlGYfrbWmU8a2a0hypo
	BWAvO/9eELlcjA8qrmDsN2ZfRNvN/KR6NjY3dMb+RPa37COqLftSzL1JnQ0Bj41FIRRKOKq/030
	68Zekss+7T23k7YxSUzI+PzS9S5e2eTzPBe/5B0fNgp1J8g6TDEaMioZUgySLTwVzAKMS55RTum
	Hp9CJsJKvlWJo/I+YG10YxLxlo9xKSInkJmmUxBP/ZW7QgHoXVg==
X-Received: by 2002:a05:600c:5397:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bd9e0bbc6emr4477395e9.18.1797471111112;
        Wed, 16 Dec 2026 17:31:51 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:50 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Date: Thu, 17 Dec 2026 02:30:33 +0100
Subject: [PATCH v4 2/2] phy: exynos5-usbdrd: support Exynos7885 USB PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-2-ffd69bd78024@gmail.com>
References: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
In-Reply-To: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Virag <virag.david003@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Paul Menzel <pmenzel@molgen.mpg.de>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_173153_233819_C19E7238 
X-CRM114-Status: GOOD (  17.78  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Exynos7885 SoC has an Exynos USB PHY that theoretically supports
USB3 SuperSpeed, but all known devices using it only have USB2 and the
vendor driver has USB3 function stubbed out, so we'll only support USB2.

Apart from this mysterious USB3 capability, it's the closest to Exynos850
out of those supported. Unlike other SoCs though, this one doesn't set
the reference clock by default, so we have to set it manually.
For this, create a set_ref_clk_rate property in drvdata that can be set
to a predefined value to set the clockrate to.

Co-developed-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
Signed-off-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
Signed-off-by: David Virag <virag.david003@gmail.com>
Tested-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Tested-by: Paul Menzel <pmenzel@molgen.mpg.de>
---
Changes in v2:
 - Use unsigned long for set_ref_clk_rate
 - (from Umer Uddin:) Error-check clk_set_rate, and fail if returns an
   error.
 - Add Umer Uddin's Co-developed-by: tag for his improvement.

Changes in v3:
 - Add Tested-by and Acked-by tags

Changes in v4:
 - Rebase on, and fix compatibility with current linux-phy next tree,
   and fix typo in commit message as suggested by Paul Menzel
 - Add Tested-by tag
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c    | 27 +++++++++++++++++++++++++++
 include/linux/soc/samsung/exynos-regs-pmu.h |  3 +++
 2 files changed, 30 insertions(+)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 8718e8f01e46..1b6c3e4cac0e 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -484,6 +484,7 @@ struct exynos5_usbdrd_phy_drvdata {
 	int n_clks;
 	const char * const *core_clk_names;
 	int n_core_clks;
+	unsigned long set_ref_clk_rate;
 	const char * const *regulator_names;
 	int n_regulators;
 	u32 pmu_offset_usbdrd0_phy;
@@ -1848,6 +1849,15 @@ static int exynos5_usbdrd_phy_clk_handle(struct exynos5_usbdrd_phy *phy_drd)
 			return dev_err_probe(phy_drd->dev, -ENODEV,
 					     "failed to find phy reference clock\n");
 
+		/* Some SoCs (e.g. Exynos7885) leave the reference clock unset */
+		if (phy_drd->drv_data->set_ref_clk_rate) {
+			ret = clk_set_rate(ref_clk,
+					   phy_drd->drv_data->set_ref_clk_rate);
+			if (ret)
+				return dev_err_probe(phy_drd->dev, ret,
+						     "failed to set ref clock rate\n");
+		}
+
 		ref_rate = clk_get_rate(ref_clk);
 		ret = exynos5_rate_to_clk(ref_rate, &phy_drd->extrefclk);
 		if (ret)
@@ -2142,6 +2152,20 @@ static const struct exynos5_usbdrd_phy_drvdata exynos7870_usbdrd_phy = {
 	.n_regulators		= ARRAY_SIZE(exynos5_regulator_names),
 };
 
+static const struct exynos5_usbdrd_phy_drvdata exynos7885_usbdrd_phy = {
+	.phy_cfg		= phy_cfg_exynos850,
+	.n_phy_cfg		= ARRAY_SIZE(phy_cfg_exynos850),
+	.phy_ops                = &exynos850_usbdrd_phy_ops,
+	.pmu_offset_usbdrd0_phy = EXYNOS7885_PHY_CTRL_USB20,
+	.clk_names		= exynos5_clk_names,
+	.n_clks			= ARRAY_SIZE(exynos5_clk_names),
+	.core_clk_names		= exynos5_core_clk_names,
+	.n_core_clks		= ARRAY_SIZE(exynos5_core_clk_names),
+	.regulator_names	= exynos5_regulator_names,
+	.n_regulators		= ARRAY_SIZE(exynos5_regulator_names),
+	.set_ref_clk_rate       = 50 * MHZ,
+};
+
 static const struct exynos5_usbdrd_phy_drvdata exynos850_usbdrd_phy = {
 	.phy_cfg		= phy_cfg_exynos850,
 	.n_phy_cfg		= ARRAY_SIZE(phy_cfg_exynos850),
@@ -2985,6 +3009,9 @@ static const struct of_device_id exynos5_usbdrd_phy_of_match[] = {
 	}, {
 		.compatible = "samsung,exynos7870-usbdrd-phy",
 		.data = &exynos7870_usbdrd_phy
+	}, {
+		.compatible = "samsung,exynos7885-usbdrd-phy",
+		.data = &exynos7885_usbdrd_phy
 	}, {
 		.compatible = "samsung,exynos850-usbdrd-phy",
 		.data = &exynos850_usbdrd_phy
diff --git a/include/linux/soc/samsung/exynos-regs-pmu.h b/include/linux/soc/samsung/exynos-regs-pmu.h
index db8a7ca81080..73d9c509dae6 100644
--- a/include/linux/soc/samsung/exynos-regs-pmu.h
+++ b/include/linux/soc/samsung/exynos-regs-pmu.h
@@ -665,6 +665,9 @@
 /* For Exynos990 */
 #define EXYNOS990_PHY_CTRL_USB20				(0x72C)
 
+/* For Exynos7885 */
+#define EXYNOS7885_PHY_CTRL_USB20				(0x674)
+
 /* For Exynos7870 */
 #define EXYNOS7870_MIPI_PHY_CONTROL0				(0x070c)
 #define EXYNOS7870_MIPI_PHY_CONTROL1				(0x0714)

-- 
2.56.1


