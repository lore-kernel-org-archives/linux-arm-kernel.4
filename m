Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F263606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yz4n+NMb;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iZrl0Cb1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=86NjHK/Hqs2qAwtaKXARFvzbyVsqk1YOTlPVBWnZ7bI=; b=yz4n+NMbmIltD3
	4tTS+JTCxQBNzb0a+moLciTZeLfAViErbzPm62jza5CCxpx2H+I3GVE1T/vCMT3ih/RZkI1M/4LM6
	E/vwJWS9P6nd854fPU5f2OJrKgA+7kez3YF07NyO+XbpVH84SZiBpY/LDGQ/GsA0MxEQtgtc6KSM5
	BQEw0pOZdd1JyHdxarllDJJtKC2o+2DRwOygHoyoev/T+swNcDp4IPVbaGzBZjXYakwmQVfR7b0Hq
	wjLsn98PBevoE/tsqwrSiNetVjO20AmWddiFnZKdghrIOIt8h0VJFU8jig8tXEgqrmCyAhhyZ3srE
	XTUWe1OiJIP9ElfPhWHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWJU-00000000xNs-3RbS;
	Fri, 04 Dec 2026 16:39:12 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWJE-00000000xIt-2zE5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:39:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BP+trBoPmx2hHUPC3B9/lS0Xz9x1F1I1QfzQPUsy0KFO+oOWt8RtNCCHqjKnuNeiU4wMZS/VfEy0pytIHmOIxWrz1ea5qkVgyfVg8GD6UcabIdUMDKm2HLI5qFZyyRyejNSvMerf1If675CwdIymr/CmInsh/ms0q6bJnxfbK7rhBDvOZ9zhgNtgoOekXkDWvBDp/Qhe3DN8CHyGyl/nETYNFTO7cEf2S1IAMNODO89Kp4WUQJbhsZ/bL+Yx+2iRI/Duxt0suw96yKLvhWXH7rG+AL9m55+C1KHMmgh1aPBj8WkJ8Beis/Xv0aHAJ1gtzH0lv9RkCgNrv2arcHSFIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=86NjHK/Hqs2qAwtaKXARFvzbyVsqk1YOTlPVBWnZ7bI=;
 b=lSARJVj3IUUTPfwjIWKTM5pPKhmsJTSxUqgJkK8NZ1z9skuUuxz/UET9ss+Q4FSNxu0rExjiPa32Wq9dqYgOT9GZN13sqMqhY6Ne5eNoNcRgtuJwGTl1EZYrK9ppuwjsRjacB/+429Z0IE7FLdbO7gzXKinWR9P8LhUod0Tf2JnurYG5TlwdX8p0O1o2aNtJmiXVm6hwD2o2srPi9EY8iF1W5BeF7TAgBwLlin7JBYWEanewsqT0RfNepgXbA4IXtSJp3klPMWQaG/D6beC9XlRX6bq8JeSA1XfcuVRkrD65J0EmsRebVRK9PGMVaNNsmSc8dq/U/I1tOmQvjSFHrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=86NjHK/Hqs2qAwtaKXARFvzbyVsqk1YOTlPVBWnZ7bI=;
 b=iZrl0Cb1Sn02f9oKm2myEiIxLwXuw/M2y5m77M0aTq0MWlcgvq+Z6WZ3lkRa9paDzVWM8r6XSZf3/SXrkBNYoSJYJ5MkNyljRAATXB7OoOuW+ZVMpBGNcRgHlc8UwOPQJ0HSolObIVjMEV6DaFbhl81+XX42H/y8xwe4S8MyagFY66/7KM3A/OpTZ8v4ptOiO8pYt3p7aE0qPQMciq+0ogZXgO8r9aPaRSs6VEM1DhH7oWwPivNRhLW+GYxtFng6J9GchUi6Ra6JDtECKlv+R958CAprE21UPwqCcdaAZN4eZcXadx8PDs8B/Ay6/1oyhipSwhFS5QQ/UgomWNqWng==
Received: from DU2PR04CA0297.eurprd04.prod.outlook.com (2603:10a6:10:28c::32)
 by GVXPR10MB8727.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1e5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 16:38:48 +0000
Received: from DB1PEPF000509EE.eurprd03.prod.outlook.com
 (2603:10a6:10:28c:cafe::56) by DU2PR04CA0297.outlook.office365.com
 (2603:10a6:10:28c::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 16:38:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509EE.mail.protection.outlook.com (10.167.242.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 16:38:47 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 17:40:08 +0100
Received: from localhost (10.252.10.163) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 17:38:46 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Fri, 4 Dec 2026 17:38:28 +0100
Subject: [PATCH v8 1/5] arm: dts: st: add bootph properties for STM32MP13
 boards
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-upstream_uboot_properties-v8-1-d6d1e68661cc@foss.st.com>
References: <20261204-upstream_uboot_properties-v8-0-d6d1e68661cc@foss.st.com>
In-Reply-To: <20261204-upstream_uboot_properties-v8-0-d6d1e68661cc@foss.st.com>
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
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509EE:EE_|GVXPR10MB8727:EE_
X-MS-Office365-Filtering-Correlation-Id: 838d7624-8f30-4269-2668-08df522511f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|261022075727099003|56012099006|10067099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: AE6eQuIYqbPRozL47C7BL/sQ/n4Rdmn5QzwfdvnOEb6gUUBAsYbWWLI8E/yKZoCyFarO0cK8ljhFxTH3rRxUbnLTvOtoIIf+IoBYqV4M6WINTFufZrUZkiitJe45y5gBGOd5mXfL7P6Tpvy8kie3iC+M5+NrlqZAevq+u7YMbxqpxVsKCB6N+BEKcUQvbhbuXOgngsz1fztLaUJF6wfJ95xkQ8gliAro2XO+4bCbB0dh9d/KdXvTSmlwYpbDWh7ueRn52bQ9uT3QKQeSTRVH6Le8iUvHcCVl2Ll1dcgABjetQtKrboUmTblROryUyvb4m3LPreV8ykh/ydqHC8i4MxaeF0QHs6qy5dcl0kZI4CZA/aYnWrLdqyk9lhlPeA/U5BxxvWR1FuXJphUuiVeeW0L4lRMxKN31HFr3koB/8Oln/4XMQwDHZQXn2mVFQkDivnJaVDsfj9AO4oX7C7BAr2aljZxYd97kMr21GdmdenZYLaBLj/uCbYBs0fob76q/XyAgr8xOxw8NIe9nEWErIsq47gsLxrZXxW8r9m8myNJOpIAI3YPs9pL68MYD5aiXvE61e2qM6FWPYeoUCdrEMkU0E3Rj4L/heGBIqUUsrjnXl+7/KCFuCunu71b35EHkikIF4x+KdVY37kzlypxa1uu1msnlZ6Z2jcArvD5UHFvoL4IwfSxRW+7PeyBd6tWTEY28ijxjoOI+2CU8nRuGeQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(261022075727099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xAkBXiL+aCbNyQYfZlQULdl/aldq4MLzYO60mNk8KMoesAueccy86N3m85jE4DIW/dkbVqiRTew+Ng/DAO2J7J5LWrG2h9ooLhNNvO4OAwgbq1UHEtrIiCjOwp86e/authe+mXrUjACAGRvrh6OWikM5Jm6BjRMB0mmKUaUVlM0VCtsx4nMU4icW95h/rXwuvnduxBaLZy/WmCZcCp+4AampMpT5THZbqbkkQeooy7idHp26exJuzXZpMWNCgmli3szB3Zyq5Q2oORgy7koeW9z5oDBM7rygb9GAJGQOqGxfSm2vOVclyPsMQuU7a+zZZ7XiUQwWsqSP8YWkbC5wa/9vxTlFCVlj4tw00jk2b2AH6ezsrEpt7Ag/Ux9lcSf2nTTvKBqRwnQYn5Wu4PgNWhriRQEsnVxdPEzqFuyftUIEhF18lYt/gLOprXTayauk
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:38:47.7520
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 838d7624-8f30-4269-2668-08df522511f9
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509EE.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8727
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_083856_906052_DA7427DA 
X-CRM114-Status: GOOD (  11.95  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts | 126 +++++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp135f-dk.dts          |  96 +++++++++++++++++
 2 files changed, 222 insertions(+)

diff --git a/arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts b/arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts
index 9b8baed6a022..bb60e8ef673d 100644
--- a/arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts
+++ b/arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts
@@ -31,6 +31,20 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	firmware {
+		optee {
+			bootph-all;
+		};
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
 };
 
 &adc_1 {
@@ -74,6 +88,10 @@ channel@12 {
 	};
 };
 
+&bsec {
+	bootph-all;
+};
+
 &ethernet1 {
 	nvmem-cell-names = "mac-address";
 	nvmem-cells = <&ethernet_mac1_address>;
@@ -176,11 +194,20 @@ led@1 {
 	};
 };
 
+&etzpc {
+	bootph-all;
+};
+
+&flash0 {
+	bootph-all;
+};
+
 &gpioa {
 	gpio-line-names = "", "", "", "",
 			  "", "DHSBC_USB_PWR_CC1", "", "",
 			  "", "", "", "DHSBC_nETH1_RST",
 			  "", "DHCOR_HW-CODING_0", "", "DHSBC_HW-CODE_2";
+	bootph-all;
 };
 
 &gpiob {
@@ -188,6 +215,7 @@ &gpiob {
 			  "", "", "", "DHCOR_BT_HOST_WAKE",
 			  "", "", "", "",
 			  "", "DHSBC_nTPM_CS", "", "";
+	bootph-all;
 };
 
 &gpioc {
@@ -195,6 +223,7 @@ &gpioc {
 			  "", "", "", "",
 			  "", "", "", "",
 			  "", "", "", "";
+	bootph-all;
 };
 
 &gpiod {
@@ -202,6 +231,7 @@ &gpiod {
 			  "", "DHCOR_RAM-CODING_0", "", "",
 			  "", "DHCOR_RAM-CODING_1", "", "",
 			  "", "DHSBC_HW-CODE_1", "", "";
+	bootph-all;
 };
 
 &gpioe {
@@ -209,6 +239,7 @@ &gpioe {
 			  "", "", "", "",
 			  "", "DHSBC_nTPM_RST", "", "",
 			  "DHSBC_nTPM_PIRQ", "", "DHCOR_WL_HOST_WAKE", "";
+	bootph-all;
 };
 
 &gpiof {
@@ -216,6 +247,7 @@ &gpiof {
 			  "", "", "", "",
 			  "", "", "", "",
 			  "DHCOR_WL_REG_ON", "DHSBC_USB_PWR_CC2", "", "";
+	bootph-all;
 };
 
 &gpiog {
@@ -223,6 +255,7 @@ &gpiog {
 			  "", "", "", "",
 			  "DHSBC_nETH2_RST", "DHCOR_BT_DEV_WAKE", "", "",
 			  "DHSBC_ETH1_INTB", "", "", "DHSBC_ETH2_INTB";
+	bootph-all;
 };
 
 &gpioh {
@@ -230,6 +263,7 @@ &gpioh {
 			  "", "", "", "",
 			  "", "", "", "",
 			  "", "", "", "";
+	bootph-all;
 };
 
 &gpioi {
@@ -237,6 +271,7 @@ &gpioi {
 			  "DHCOR_BT_REG_ON", "DHCOR_PMIC_nINT",
 			  "DHSBC_BOOT0", "DHSBC_BOOT1",
 			  "DHSBC_BOOT2", "DHSBC_USB-C_DATA_VBUS";
+	bootph-all;
 };
 
 &i2c1 { /* Expansion connector: SDA:pin27 SCL:pin28 */
@@ -265,6 +300,10 @@ &i2c5 { /* Expansion connector: SDA:pin3 SCL:pin5 */
 	/delete-property/dma-names;
 };
 
+&iwdg2 {
+	bootph-all;
+};
+
 &m_can1 { /* Expansion connector: TX:pin16 RX:pin18 */
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&m_can1_pins_a>;
@@ -279,12 +318,45 @@ &m_can2 { /* Expansion connector: TX:pin22 RX:pin26 */
 	status = "okay";
 };
 
+&pinctrl {
+	bootph-all;
+};
+
 &pwr_regulators {
 	vdd-supply = <&vdd>;
 	vdd_3v3_usbfs-supply = <&vdd_usb>;
 	status = "okay";
 };
 
+&qspi {
+	bootph-all;
+};
+
+&qspi_bk1_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&qspi_clk_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&qspi_cs1_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&rcc {
+	bootph-all;
+};
+
 &sai1 { /* Expansion connector: SCK-A:pin12 FS-A:pin35 SD-A:pin38 SD-B:pin40 */
 	clocks = <&rcc SAI1>, <&rcc PLL3_Q>, <&rcc PLL3_R>;
 	clock-names = "pclk", "x8k", "x11k";
@@ -293,6 +365,18 @@ &sai1 { /* Expansion connector: SCK-A:pin12 FS-A:pin35 SD-A:pin38 SD-B:pin40 */
 	pinctrl-1 = <&sai1a_sleep_pins_a &sai1b_sleep_pins_a>;
 };
 
+&scmi {
+	bootph-all;
+};
+
+&scmi_clk {
+	bootph-all;
+};
+
+&scmi_reset {
+	bootph-all;
+};
+
 &scmi_voltd {
 	status = "disabled";
 };
@@ -322,6 +406,10 @@ &spi3 { /* Expansion connector: MOSI:pin19 MISO:pin21 SCK:pin22 nCS:pin24 */
 	status = "disabled";
 };
 
+&syscfg {
+	bootph-all;
+};
+
 &timers5 { /* Expansion connector: CH3:pin31 */
 	/delete-property/dmas;
 	/delete-property/dma-names;
@@ -354,6 +442,21 @@ timer@c {
 	};
 };
 
+&uart4 {
+	bootph-all;
+};
+
+&uart4_pins_b {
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
 &usart1 { /* Expansion connector: RX:pin33 TX:pin37 */
 	pinctrl-names = "default", "sleep", "idle";
 	pinctrl-0 = <&usart1_pins_b>;
@@ -390,6 +493,7 @@ &usbotg_hs {
 };
 
 &usbphyc {
+	bootph-all;
 	status = "okay";
 	vdda1v1-supply = <&reg11>;
 	vdda1v8-supply = <&reg18>;
@@ -434,12 +538,21 @@ connector {
 	};
 };
 
+&vdd {
+	bootph-all;
+};
+
+&vdd_ddr {
+	bootph-all;
+};
+
 /* LDO2 is expansion connector 3V3 supply on STM32MP13xx DHCOR DHSBC rev.200 */
 &vdd_ldo2 {
 	regulator-always-on;
 	regulator-boot-on;
 	regulator-min-microvolt = <3300000>;
 	regulator-max-microvolt = <3300000>;
+	bootph-all;
 };
 
 /* LDO5 is carrier board 3V3 supply on STM32MP13xx DHCOR DHSBC rev.200 */
@@ -448,4 +561,17 @@ &vdd_sd {
 	regulator-boot-on;
 	regulator-min-microvolt = <3300000>;
 	regulator-max-microvolt = <3300000>;
+	bootph-all;
+};
+
+&vddcore {
+	bootph-all;
+};
+
+&vddcpu {
+	bootph-all;
+};
+
+&vref_ddr {
+	bootph-all;
 };
diff --git a/arch/arm/boot/dts/st/stm32mp135f-dk.dts b/arch/arm/boot/dts/st/stm32mp135f-dk.dts
index 716e806d9a62..d1a4118550a7 100644
--- a/arch/arm/boot/dts/st/stm32mp135f-dk.dts
+++ b/arch/arm/boot/dts/st/stm32mp135f-dk.dts
@@ -45,6 +45,12 @@ clk_mco1: clk-mco1 {
 		};
 	};
 
+	firmware {
+		optee {
+			bootph-all;
+		};
+	};
+
 	memory@c0000000 {
 		device_type = "memory";
 		reg = <0xc0000000 0x20000000>;
@@ -128,6 +134,14 @@ panel_in_rgb: endpoint {
 		};
 	};
 
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+
 	v3v3_ao: v3v3-ao {
 		compatible = "regulator-fixed";
 		regulator-name = "v3v3_ao";
@@ -172,6 +186,10 @@ &arm_wdt {
 	status = "okay";
 };
 
+&bsec {
+	bootph-all;
+};
+
 &crc1 {
 	status = "okay";
 };
@@ -243,6 +261,46 @@ phy0_eth1: ethernet-phy@0 {
 	};
 };
 
+&etzpc {
+	bootph-all;
+};
+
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
+&gpioi {
+	bootph-all;
+};
+
 &i2c1 {
 	pinctrl-names = "default", "sleep";
 	/* SDA on PE8 = CN8.27, SCL on PD12 = CN8.28 */
@@ -378,6 +436,7 @@ goodix: goodix-ts@5d {
 
 &iwdg2 {
 	timeout-sec = <32>;
+	bootph-all;
 	status = "okay";
 };
 
@@ -394,6 +453,14 @@ ltdc_out_rgb: endpoint {
 	};
 };
 
+&pinctrl {
+	bootph-all;
+};
+
+&rcc {
+	bootph-all;
+};
+
 &rtc {
 	pinctrl-names = "default";
 	pinctrl-0 = <&rtc_rsvd_pins_a>;
@@ -405,6 +472,14 @@ rtc_lsco_pins_a: rtc-lsco-0 {
 	};
 };
 
+&scmi {
+	bootph-all;
+};
+
+&scmi_clk {
+	bootph-all;
+};
+
 &scmi_regu {
 	scmi_vdd_adc: regulator@10 {
 		reg = <VOLTD_SCMI_STPMIC1_LDO1>;
@@ -428,6 +503,10 @@ scmi_v3v3_sw: regulator@19 {
 	};
 };
 
+&scmi_reset {
+	bootph-all;
+};
+
 &sdmmc1 {
 	pinctrl-names = "default", "opendrain", "sleep";
 	pinctrl-0 = <&sdmmc1_b4_pins_a &sdmmc1_clk_pins_a>;
@@ -484,6 +563,10 @@ spi5_dma_pool: dma-sram@1000 {
 	};
 };
 
+&syscfg {
+	bootph-all;
+};
+
 &timers3 {
 	/delete-property/dmas;
 	/delete-property/dma-names;
@@ -577,9 +660,21 @@ &uart4 {
 	pinctrl-2 = <&uart4_idle_pins_a>;
 	/delete-property/dmas;
 	/delete-property/dma-names;
+	bootph-all;
 	status = "okay";
 };
 
+&uart4_pins_a {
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
 &uart8 {
 	pinctrl-names = "default", "sleep", "idle";
 	/* TX on PE1 = CN8.37, RX on PF9 = CN8.33 */
@@ -648,6 +743,7 @@ usbotg_hs_ep: endpoint {
 };
 
 &usbphyc {
+	bootph-all;
 	status = "okay";
 };
 

-- 
2.43.0


