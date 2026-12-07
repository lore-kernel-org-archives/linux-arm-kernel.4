Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D31F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uUWzp6jc;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=YATSm6GX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/5ii+oN/FzZURNUb2WeUxOa3ROb+kfxhjgumaQ/DOP0=; b=uUWzp6jcdANPRh
	rg0OexfqbBcGzzKWTRebP6GerG9yJ0TqoHxJdSTw4FzNXk3j8JcxuIEJh0yelGZGwJppSXGg9JU4y
	nqgrnH6HDdMx6eSRrwMso1FZhGmXcq62sTpouyPxj4Iqhv7baQuEpWXbGRNfIR8orcJQfyZLl/FzO
	+3BS+lWXyEFFfr+SEdD7YXBTRfqOiZ7CP9s+GkxyspPYHs46rJO69NSunGgYmfaB8asf7WnF8Phjl
	hc6oD9/cu4T89lsqMpehN+JGWP9i4B5Div7T2V5aD+XPM5KYa+aDz9Ay2T2WulKMkumKGq2BnsJET
	CLsPbUy6K6YbTqMsMQGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ9h-00000005s3Y-42aC;
	Mon, 07 Dec 2026 13:53:25 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ9d-00000005s0h-2A7m
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:53:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x4UyHtNFrornf3En8XZiLBNiCv72tFmTOd1/knZuJIE+5snmQGI9U8dktj231Ik1TjgNox00F06MfZq138yFu3Y37w+H1gsdx8HRyqxwW/WONsZuycrxRys4bSB25LiEryQqRevF4uIvmSKP1ClBh4CW6F7goEvAF1Ni/NLrRa1MiR9hbVMVcltVjCkKlqAcQB8LuZTPL2yCOglyd6CLyNynEjdviM7srVRzddWVbGJhuUEv/u4BO+3ZwcJ3vQ8Nzm3/ALrI6A3zovQqra2RZgzZGsdhq7Lfkh2OK4Wfw0jNwImKfJfQhuND5nMYLTVcfPmqgIn63SZNSHHh5tQA+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/5ii+oN/FzZURNUb2WeUxOa3ROb+kfxhjgumaQ/DOP0=;
 b=h17GmIQw4TbAydrXlR23H9tRQ4vuWeLPIWcmfMxRVsR/JQUS0Irm373+ZNLlqgDnNfJ73hhLeHchnR/X6xCnqeK17pjVA5WyEysB7Ytiy6WytgYRiIYFoTirjnnuG4IUlMwjk0i26DOipWjxO0YrK6pSLH0pDwZ1/Vm9riQdpT6xtwC/vIw9bn51ZtVHu/O6XfCRscXQPo0BtdxFbIFIxS3z8TsCysPgytTvU/39i8mTooDBcyay8lo7z5EbtM71e98z0g7D8NvzmyUzLEivkcU4ShpzWKJbbaJTOwmNLX1ImXL1Sssqjx4CkIVNSFO1wW1jxss6As/MT8RuqhX26g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/5ii+oN/FzZURNUb2WeUxOa3ROb+kfxhjgumaQ/DOP0=;
 b=YATSm6GXdIXXzrEXlj8jUn/EC//aK5P2qWBRPquFPRuj4qSViPtNBFlJcAsilgZF1gMp31Mepb1kSxMwpoaSpXFkLyENjKHYdD25G9cb8smPu9KzL0ERrhzTrRfPfD5Lmp2v5ZQmpaZSrb++9DOzizRUfKE+Ggay7wGcozwJgsNDmAChB9U2O0RN6B7Tjcn+ZeMRuvXVK5YQkJ0gv1HQKJKUaCfQaeIyLsEGPY8QVai+/VBuMPKdxamqn9XPesMOjtq+xviT+QxjO6YcLtsUDS2T20KFGxD7th1CzoCzSDX/GdgZsmeHVsSACb/K84rpOrWQPKGJBe4Dbda0ZIPfrg==
Received: from AS9PR04CA0136.eurprd04.prod.outlook.com (2603:10a6:20b:48a::7)
 by DU0PR10MB5363.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:34e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Mon, 7 Dec 2026
 13:53:14 +0000
Received: from CPH1EPF0000052C.eurprd05.prod.outlook.com
 (2603:10a6:20b:48a:cafe::8c) by AS9PR04CA0136.outlook.office365.com
 (2603:10a6:20b:48a::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:53:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000052C.mail.protection.outlook.com (10.167.241.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 13:53:14 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:54:34 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:53:12 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Mon, 7 Dec 2026 14:53:05 +0100
Subject: [PATCH v9 5/5] arm64: dts: st: add bootph properties for STM32MP25
 boards
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261207-upstream_uboot_properties-v9-5-f5fc541a9629@foss.st.com>
References: <20261207-upstream_uboot_properties-v9-0-f5fc541a9629@foss.st.com>
In-Reply-To: <20261207-upstream_uboot_properties-v9-0-f5fc541a9629@foss.st.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Patrick Delaunay <patrick.delaunay@foss.st.com>, Christoph Niedermaier
	<cniedermaier@dh-electronics.com>, Marek Vasut <marex@denx.de>, Marek Vasut
	<marex@nabladev.com>
CC: <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<kernel@dh-electronics.com>, Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052C:EE_|DU0PR10MB5363:EE_
X-MS-Office365-Filtering-Correlation-Id: dce28c6a-b7ba-4019-c700-08df54697095
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|7416014|376014|23010399003|82310400026|10067099003|56012099006|261009223027099003|261021123027099003|261102123227099003|261022075727099003|261021121427099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: XKzcz+SVh4r0ymSZp8N+WWaQpAYG1ZqEtx0RJ5ec/GaaoYsPOc32O2Vb1Fkf1IUmT8XjXGtj+BzlxNQSKiLgj5WEFqhDIL9Z1+fFqpf7WeEs7GYhlfBjAd1GKTls4jQVmjG+JppPIRsGRGSjzVb+k35twys9aQG0psanYfjqYOMM+CfvhdVgW+a1cfVvCzoJK5ViJDHLF1iOOUMmNdgPMfxjsOgx3W/EYfKmNf3fB4KNmj7AfdY+LT67L73kx4NEwi/Gzb4kIZA2z5bDhUd9lgovKgG1XaxKr80cI26WcGBEi47En9iuROyhfOkI2ivXrffcUBgd5/CscFQfxQv8oR2iAuAnPQjwiOa7O5MKcFQbhcYp1aAReDhdrydbaHJRh8YyhTqaqYmy3eAqJhaqvct7//HeGKoa9kDmJYMzPeQ9ImD6Ga+S7ktvj10ktyUWqsQEFwpp9e6taGlWt1pVrN9fzU44VQysQIWxu6WU8QgUE9VtfwEJaQEprZn4/3mH8oNiH0TYrHNE99JjkHb4Gjf/rA+iTl0bBimmTUW2erqyu/77muxwh+YC4gK/8VuwfnBB/H7xs5PrB3uyX1dZfhGqMb+ANvVOaaEHQ3ylYRnIVp6dSMfK2cP2o60/jpNKn12YLwNnQgqVq6rCPzYdJ+XTEFkyrPeDPKTJ2C95AU+xTdZ7qn1h4O8U/yccGWtokllkAPA9bPGb1s3FW/mDJA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(7416014)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261009223027099003)(261021123027099003)(261102123227099003)(261022075727099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QkH5hFWxMKQThQpDQQ719qyFl5jQw9gP7fAuLsjWW+Tc3NrnwaeibjzOiTiVVeUh1mlCtnNreiI6vslaM7WbfOa7cCpbsDdSFuofgpMRX5WdGKMa9jbzgP3jbs9LLJr0bTPr4mu8achlh52ZJhc6QFUUC39DLZ9Xb89Afn0rU6sxJnmLPvDn8N7dAnQW1yEhWhPdKadTH4CmhCrPQJhKwNHot8Yq/tO5jJhCH2mUsywTZnQjhS/7RjO3At5exL6gDVVTW27VjL+h+0X71Xfn/zsik+kTCE8XTwkZK6hN8xqV3blx+TpImK1EZijUcZgW4YEnNjNOKceQleKmwUs+bqNI/5tsPU+cddLU/ca82G6bTkoqujCG7NlCIXCxbNgKnKr3YWudLN8Ht1fENLAZCERbCDzooVi1PI/KOVdTYIzVpG4yJpm6u6+lkaAchlJt
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:53:14.6193
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dce28c6a-b7ba-4019-c700-08df54697095
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000052C.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5363
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_055321_588781_470A6E60 
X-CRM114-Status: UNSURE (   9.58  )
X-CRM114-Notice: Please train this message.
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

The bootph-all flag was introduced in dt-schema
(dtschema/schemas/bootph.yaml) to define node usage across
different boot phases.

Mirror the bootph-* phase flags that U-Boot currently sets in its
arch/arm/dts/*-u-boot.dtsi overlays for these boards. This describes
the nodes needed by early boot stages (timer, gpio, syscfg, clock,
uart, ...) in the upstream device tree, so U-Boot no longer needs to
add them in its overlays.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 arch/arm64/boot/dts/st/stm32mp257f-dk.dts  | 105 +++++++++++++++++++++++++++++
 arch/arm64/boot/dts/st/stm32mp257f-ev1.dts | 105 +++++++++++++++++++++++++++++
 2 files changed, 210 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp257f-dk.dts b/arch/arm64/boot/dts/st/stm32mp257f-dk.dts
index 00210a2052af..e183e0397cbd 100644
--- a/arch/arm64/boot/dts/st/stm32mp257f-dk.dts
+++ b/arch/arm64/boot/dts/st/stm32mp257f-dk.dts
@@ -150,6 +150,24 @@ fw@80000000 {
 			no-map;
 		};
 	};
+
+	firmware {
+		optee {
+			bootph-all;
+		};
+
+		scmi {
+			bootph-all;
+		};
+	};
+
+	psci {
+		bootph-all;
+	};
+
+	soc@0 {
+		bootph-all;
+	};
 };
 
 &arm_wdt {
@@ -157,6 +175,10 @@ &arm_wdt {
 	status = "okay";
 };
 
+&bsec {
+	bootph-all;
+};
+
 &csi {
 	vdd-supply =  <&scmi_vddcore>;
 	vdda18-supply = <&scmi_v1v8>;
@@ -215,8 +237,13 @@ phy1_eth1: ethernet-phy@1 {
 	};
 };
 
+&gpioa {
+	bootph-all;
+};
+
 &gpiob {
 	/* Enable the IMX335 power line */
+	bootph-all;
 	imx335-en-hog {
 		gpio-hog;
 		gpios = <11 GPIO_ACTIVE_HIGH>;
@@ -225,6 +252,46 @@ imx335-en-hog {
 	};
 };
 
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
 &i2c2 {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&i2c2_pins_b>;
@@ -285,6 +352,7 @@ &iwdg2 {
 };
 
 &ltdc {
+	bootph-all;
 	status = "okay";
 	port {
 		ltdc_ep0_out: endpoint {
@@ -315,6 +383,26 @@ lvds_out0: endpoint {
 	};
 };
 
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&rcc {
+	bootph-all;
+};
+
+&rifsc {
+	bootph-all;
+};
+
+&scmi_clk {
+	bootph-all;
+};
+
 &scmi_regu {
 	scmi_vddio1: regulator@0 {
 		regulator-min-microvolt = <1800000>;
@@ -385,6 +473,10 @@ &sdmmc2 {
 	status = "okay";
 };
 
+&syscfg {
+	bootph-all;
+};
+
 &usart2 {
 	pinctrl-names = "default", "idle", "sleep";
 	pinctrl-0 = <&usart2_pins_a>;
@@ -392,5 +484,18 @@ &usart2 {
 	pinctrl-2 = <&usart2_sleep_pins_a>;
 	/delete-property/dmas;
 	/delete-property/dma-names;
+	bootph-all;
 	status = "okay";
 };
+
+&usart2_pins_a {
+
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
diff --git a/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts b/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
index 181f07421649..fa74d03f35d6 100644
--- a/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
+++ b/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
@@ -76,6 +76,16 @@ ddr_channel: sdram-channel-0 {
 		io-width = <32>;
 	};
 
+	firmware {
+		optee {
+			bootph-all;
+		};
+
+		scmi {
+			bootph-all;
+		};
+	};
+
 	imx335_reset_delay: imx335-reset-delay {
 		compatible = "gpio-delay";
 		#gpio-cells = <3>;
@@ -131,6 +141,10 @@ panel_lvds_backlight: backlight {
 		status = "okay";
 	};
 
+	psci {
+		bootph-all;
+	};
+
 	reserved-memory {
 		#address-cells = <2>;
 		#size-cells = <2>;
@@ -155,6 +169,10 @@ vdiv_ana0: voltage-divider-ana0 {
 		full-ohms = <1030000>;
 		status = "disabled";
 	};
+
+	soc@0 {
+		bootph-all;
+	};
 };
 
 &adc_12 {
@@ -176,6 +194,10 @@ &arm_wdt {
 	status = "okay";
 };
 
+&bsec {
+	bootph-all;
+};
+
 &combophy {
 	clocks = <&rcc CK_BUS_USB3PCIEPHY>, <&rcc CK_KER_USB3PCIEPHY>, <&pad_clk>;
 	clock-names = "apb", "ker", "pad";
@@ -262,8 +284,41 @@ phy0_eth2: ethernet-phy@1 {
 	};
 };
 
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
 &gpioi {
 	/* Enable the IMX335 power line */
+	bootph-all;
 	imx335-en-hog {
 		gpio-hog;
 		gpios = <0 GPIO_ACTIVE_HIGH>;
@@ -272,6 +327,18 @@ imx335-en-hog {
 	};
 };
 
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
 &i2c2 {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&i2c2_pins_a>;
@@ -340,6 +407,7 @@ timer {
 };
 
 &ltdc {
+	bootph-all;
 	status = "okay";
 	port {
 		ltdc_ep0_out: endpoint {
@@ -419,10 +487,30 @@ pcie@0,0 {
 	};
 };
 
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&rcc {
+	bootph-all;
+};
+
+&rifsc {
+	bootph-all;
+};
+
 &rtc {
 	status = "okay";
 };
 
+&scmi_clk {
+	bootph-all;
+};
+
 &scmi_regu {
 	scmi_vddio1: regulator@0 {
 		regulator-min-microvolt = <1800000>;
@@ -499,6 +587,10 @@ &spi8 {
 	status = "disabled";
 };
 
+&syscfg {
+	bootph-all;
+};
+
 &timers3 {
 	status = "disabled";
 	counter {
@@ -564,9 +656,22 @@ &usart2 {
 	pinctrl-2 = <&usart2_sleep_pins_a>;
 	/delete-property/dmas;
 	/delete-property/dma-names;
+	bootph-all;
 	status = "okay";
 };
 
+&usart2_pins_a {
+
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
 &usart6 {
 	pinctrl-names = "default", "idle", "sleep";
 	pinctrl-0 = <&usart6_pins_a>;

-- 
2.43.0


