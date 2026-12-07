Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A376606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IOgM6zn+;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Jywge6XA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8X0j3cHqKtKQD+vuuBAEtSK0sfJUoIMkG/QAP/UYWa4=; b=IOgM6zn+XigeTm
	fEaOeFhAzdihOyoG8Q4oH9ZgEGbOr6ROvA9WO1U3GlMAtW55Cx4BKW6gDKDyNybXfEIosifflbaS1
	v3LE2dFGp4JFbOfLJ+oXMJgBZRBe6t3ulvbsvq8uOJ8xBNMyWI6N80V3ijcYyuAVhdJe/Hf1Igytb
	+UBBFujLOxrjz+bLhEzfLajrUKHzj2Bg0PZDZ7xTZFD8JyPoKj0PgiYbZVt/9l5Oqnd0UgQUZnqIc
	9zc1LyVUejI1gqDpm7pwpirzbPEuTfFTOSb32UCAoNveyQOxW6TadAU5CeQdPCWOpEpgkvAH9x4S8
	WGPOEEcJhDt7vR3GmCMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ9i-00000005s3q-0WmX;
	Mon, 07 Dec 2026 13:53:26 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ9f-00000005s1E-1LV4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:53:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UB0zEdbHlwxLcF0HLIO3A2Ic4dl/+V67uIEDuRkYtO2Y2SOh3UEIElg8Rfa0ZIKK4L/MsjCC8AjbGSHYNB22Nvi4/lvpf2e1tDVT9zYh/p5iyFdGSmjDcBaakIEtewV/SgzMQDrvTPVRFpRX9KvN8kOSqFXCnHEmZvPjI5AfOKE8/8aPNaLTFVisr6UlKTdcF2DicyyvvRkv8kTicw6Pmj1iTTAbvl6CXbyr5KX/HISW/onPSee4bRGwysU8ORByefAmprE024ODD9tMe3m8CY5R/klUqK93G6iYtrOf28GHmp1zeoeQWSVMdpklVh4+QSfmyEHb3eEK0srylC31og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8X0j3cHqKtKQD+vuuBAEtSK0sfJUoIMkG/QAP/UYWa4=;
 b=sOWi8BcpZDkT5GamWCOpExfetbiTEQe4bX/lMSGqshgN32FO1ngw0BniGQXxoZbJL3TFwBy4Zh6lVmCpgtXuNtS2XiXBlAmqNusap+gYc31/fHhrjG+sj9HLf9eikeXQ/3H+wlxdOhtZp46O3b4dDWiwuC6+nLpZ/1OPPBhf+ekdiAhSE+5v77VIhR2XN4sIuaB+meSnyDXvNUvRpf683CUK5c3pXZnW9s5muI9RnqFk+6sKB/5eruDUQdKXzR4wr21Gqffw8ON8GAghQyEEuuDDLQEbquMsf9/HYwRTW8VH/4eR9qSRkzxKso9n4Cry/aFwlta00aBy+uX77GzR1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8X0j3cHqKtKQD+vuuBAEtSK0sfJUoIMkG/QAP/UYWa4=;
 b=Jywge6XACi4YqvOnPBnieC7lYEWypNLjB6cHOq9fxsrJs/UvKRlIJuYNi9b3YMdLrXJdVYdw4igYbbnAZ5ijv9NhDYn2Uod3PHVMns5rBt/rH21gsAzkB8mmBd2KtX1iMRLJsK2Inu1mf8OER3+jaZz3Ttf0cw0B2w9OheGUbOqztePurNVi2BjuMzQBKGekdCVqGr9GjvdeY/C1VEUN1p/Mq1Bn3EouxCiWGKqzAtBTk3xIlykPG+vg5WlxvvBRXpKCh0tCbJjKJbRejFsyLr5wZUku5JYAstbnO+lncY6pLFLePiXcnzOZjNClieDhjhk0GOxV32lQ1PsFmE5ueQ==
Received: from AS8PR04CA0090.eurprd04.prod.outlook.com (2603:10a6:20b:313::35)
 by PA1PR10MB9179.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:441::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 13:53:16 +0000
Received: from AM2PEPF00070CF2.eurprd02.prod.outlook.com
 (2603:10a6:20b:313:cafe::a5) by AS8PR04CA0090.outlook.office365.com
 (2603:10a6:20b:313::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:53:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM2PEPF00070CF2.mail.protection.outlook.com (10.167.242.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 13:53:16 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:54:21 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:53:11 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Mon, 7 Dec 2026 14:53:04 +0100
Subject: [PATCH v9 4/5] arm64: dts: st: add bootph properties for STM32MP23
 boards
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261207-upstream_uboot_properties-v9-4-f5fc541a9629@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF2:EE_|PA1PR10MB9179:EE_
X-MS-Office365-Filtering-Correlation-Id: 185ce29e-7ca2-434a-13eb-08df54697176
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|376014|7416014|36860700016|1800799024|11063799006|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: EKSijbYeFGkD57pAaI6l1eVUEQy45+71GfUBK1q0cfIwwKp5ogB/BOXSouP7n1p9u41B71jOadc9lxzx7SRH35fBV+RyWptIdFrFibZssP4EmCkRLd7QZ2VTZcmXtQpz4FAy0VyiK0XiMp+ekLHQVG7YeD+c4ojQniyLcZP54m8qIOMVy7usZclz3YACIipevi/cqlVdqFYbJ20T9zSMD2CaBaBgG+0snXinOKa+kZp8ljnuHoGwhttx6/c8B2NmYyYME0h5BQmuty93ohO78ZDjpgk8moN3NjwuytUgBauGQ1rQkgpIC2QVkQSCsMMTIbZ/JzS+sDrzE5EjhbppCP/pZ1MxAIB6J7k9CmlHMPQ5pr4SAXipXTeGjkwXcP7wJygOwbGOrlWvHfWka1hrCUV8O+r1CrEdS+QIRhcLy08vy0j0tleqMlrZayRJ/CcnAcaGPd7v5erAC82hZaNNO/cKD2egmPcnUprCHxt6pI7XqClzM7e42xRrImkOytgu868cG3OkkNvMotDlGk5G76D+3PTIAyS5TDvAole6TWHjIxUnDPkxgcXMdFHDKyeKSTnlTMHScE8uNaoqelKFOPu8TXrKV9dXcB5e9cUpH8iZJCT2kdZIYXZw88SJAsqH9eVn5N+1NAhK3VycoZa5wSL4k2st/fTVgkOkJis6srrnQKObhT6YDIFgvwhfyziOn7EgOIqYxZUEKcacfWgnQQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(7416014)(36860700016)(1800799024)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ln1ZLIpvDYktEEt5XcaVFr5jK3iw/EQ9AFt7/xBtqnYWztUpHNlLTUR8fQcmBb6Ogiq4crTBxWiqGjtDW23GZqWdH4/gJzBQoXXsCZMbKEs1U0b/KlVG4ytOw+YPNio8AabQASlXq7pimA2w5JN3BtUoH6sEXOXCDxesYdCJC+o3wIynAYatiFkz51e5/PLW/cK5orqHtScaUCMJDVywMhkWs6TCzILJ1rs4f3FTml1shM2x/8MB9xpDHmM3ARO8Jd2GuzwlzCrKsyFEazL/UVjGzNNUiugjjif/naaK+V/g6cuxWESjoRYRQsda1i/8CwHlBa3qzZR1zx+IBdC8m5DD1fqBXTfcNuRqDgI4GRbHssl9mVi4CMEVPG1+opNNgJEaE36oOTOmtSoNL4xhL373B9+lm9RS/FHRqOmD3TXrbB+xBVps9XLSCon9eZRd
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:53:16.0964
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 185ce29e-7ca2-434a-13eb-08df54697176
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9179
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_055323_369233_8BA51C07 
X-CRM114-Status: UNSURE (   9.89  )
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
 arch/arm64/boot/dts/st/stm32mp235f-dk.dts | 96 +++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp235f-dk.dts b/arch/arm64/boot/dts/st/stm32mp235f-dk.dts
index 1f9dfa390f19..3aece5e95a5f 100644
--- a/arch/arm64/boot/dts/st/stm32mp235f-dk.dts
+++ b/arch/arm64/boot/dts/st/stm32mp235f-dk.dts
@@ -37,6 +37,16 @@ clk_ext_camera: clk-ext-camera {
 		};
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
 	gpio-keys {
 		compatible = "gpio-keys";
 
@@ -130,6 +140,10 @@ panel_lvds_backlight: backlight {
 		status = "okay";
 	};
 
+	psci {
+		bootph-all;
+	};
+
 	reserved-memory {
 		#address-cells = <2>;
 		#size-cells = <2>;
@@ -141,6 +155,10 @@ fw@80000000 {
 			no-map;
 		};
 	};
+
+	soc@0 {
+		bootph-all;
+	};
 };
 
 &arm_wdt {
@@ -148,6 +166,10 @@ &arm_wdt {
 	status = "okay";
 };
 
+&bsec {
+	bootph-all;
+};
+
 &csi {
 	vdd-supply =  <&scmi_vddcore>;
 	vdda18-supply = <&scmi_v1v8>;
@@ -206,8 +228,13 @@ phy1_eth1: ethernet-phy@1 {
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
@@ -216,6 +243,38 @@ imx335-en-hog {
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
+&gpioz {
+	bootph-all;
+};
+
 &i2c2 {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&i2c2_pins_b>;
@@ -277,6 +336,7 @@ &iwdg2 {
 };
 
 &ltdc {
+	bootph-all;
 	status = "okay";
 	port {
 		ltdc_ep0_out: endpoint {
@@ -307,6 +367,26 @@ lvds_out0: endpoint {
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
@@ -360,6 +440,10 @@ &sdmmc1 {
 	status = "okay";
 };
 
+&syscfg {
+	bootph-all;
+};
+
 &usart2 {
 	pinctrl-names = "default", "idle", "sleep";
 	pinctrl-0 = <&usart2_pins_a>;
@@ -367,5 +451,17 @@ &usart2 {
 	pinctrl-2 = <&usart2_sleep_pins_a>;
 	/delete-property/dmas;
 	/delete-property/dma-names;
+	bootph-all;
 	status = "okay";
 };
+
+&usart2_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};

-- 
2.43.0


