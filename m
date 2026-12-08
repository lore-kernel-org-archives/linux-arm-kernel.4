Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7AC606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v3KH85xh;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=F/WiPnIM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N54DgVy4XZcAQ0m9k/l3C53+indIt2igxkY08LPZUU8=; b=v3KH85xhzKoF6S
	Mot+5DDZXd4SUH4WlyQkWPcMWbJLBVpr/W2kzr7Tbp/wGXH5JqenAVNn35v370AVj6fK8X9veNb1b
	O4FmTcm09vSh+THU009FeHzaFe4T/OgDcwXzbalPVRFfx3BLdjUszrFqwiodgilrYCeUTb2/JEnFS
	5HKktuJg6yKGN4yi+5M871cURruAL4EnV20XrNbp9YNehKdS22oe6lfPoAA1OpqC5yEzfdFM/gwR7
	zOqwYgzD3rD5s9WMAa2Dz9Uxfu4J06jFFOmxgeZi1BgiyXEtvTAVB/DkKD8PYEBKthEDYWg1KSJTG
	CXwtVYhWFq21GLNMAjAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavxF-00000009Bri-1BO2;
	Tue, 08 Dec 2026 14:14:05 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavwx-00000009BiK-1ln8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:13:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n1xvaJLSvXcyB+EoBQvd0/V77ZlUCeffhNWlU1BDU+oe7OVwO1CrCcuM/opbMXTgjPbphdidGIW4rs36jqBl3XvizGeBpEWfg5cuHZXTiqW5Vh6zezmCPqtLbkDvWeVw1ulhIKmG7TAFYdMDltC3hCJ97Z3rSLXuM4yBMDFDq3fiwjpONYNuJb/v8h/4oinorqHEAc0E+RoPC0rrqR6x+Su5BfJD3arLX2A4rlBxlHU5OpB7aFeg+bhF3BuzBnIm1azaTJC6y8DPt/2KPq9Tsmg4iIVcVsUQcGZq/sKIV2bbgZak3APbDD+0twfNrb6EZLZMsrl9lxyDWkoM1r6FrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N54DgVy4XZcAQ0m9k/l3C53+indIt2igxkY08LPZUU8=;
 b=trTP8vMQEFmGUIpYRlqO4EuHwLxhxAMoCGTxh6NCTwE9QEWG4GGhajAJ9eTM9ZI6zQcG2YHRxKunco+cMmWIPK6obFZ9Tuc3Y1cl0yJbyXvEakw+GzkLk37BULFVcV3y8E05XeMBsiPLQWoPaciJYajUDVtR7gjvl5Keo65tQy5JgdZQymZL1f6F6VDrkOOoyyOS61eRHW4xn7VPnybaRVFDstbQH+CWP9HSujXQxMyXgWzGOESeyzNgc6xnd17RRaWl/nWyWVAelhWhCD4nl5fsVKoDFlhNdhzvrd8rK0sOFxD1kULdhGQnkQAu63islxmnALdpQXSrJ+olkSLaQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N54DgVy4XZcAQ0m9k/l3C53+indIt2igxkY08LPZUU8=;
 b=F/WiPnIMHQH8B37w7KVfLDtha/aQ50WbUEAkjq3EPiqHQevmRpGBLCu9AYzsps3JKFhULMaoeaNauicztBh4R6kn8CoSCwHmhsMbUy9nP5iX/3z6QG/IPdBTOSVb900bIwf1q156oJYizdFwgI2fu06zOMkAQ3RimPkfava2nB/5WPfulDeMgx9p/P2iPsbx0WhKRM/WxmrwXtX6PRRJ2nTGI/4OtUltqLcic1ARmeHH0ah0rWHAgpEXp5BRcdrIuScjYJ5g2JUXDenQHon6YIhVfVg4WGASUOLESAtNem0+G6eajh5PbhyEAtJSVoZW4psN2UKHG9i4+mZQR/YPSg==
Received: from PAZP264CA0169.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:236::21)
 by DU0PR10MB6534.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:405::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:13:34 +0000
Received: from MI3PEPF00008488.eurprd02.prod.outlook.com
 (2603:10a6:102:236:cafe::22) by PAZP264CA0169.outlook.office365.com
 (2603:10a6:102:236::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 14:13:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008488.mail.protection.outlook.com (10.167.240.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 14:13:34 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:14:55 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:13:32 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 8 Dec 2026 15:13:26 +0100
Subject: [PATCH v7 08/10] arm64: dts: st: add TAMP backup register in
 stm32mp251.dtsi
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261208-upstream_nvram_reworked-v7-8-d525bdd0b66b@foss.st.com>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
In-Reply-To: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Roullier <christophe.roullier@foss.st.com>, Srinivas Kandagatla
	<srini@kernel.org>, Russell King <linux@armlinux.org.uk>
CC: Simeon Marijon <simeon.marijon@foss.st.com>,
	<linux-stm32@st-md-mailman.stormreply.com>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008488:EE_|DU0PR10MB6534:EE_
X-MS-Office365-Filtering-Correlation-Id: 08bbb2be-dbff-4662-0c3e-08df55357219
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|376014|7416014|23010399003|82310400026|10067099003|56012099006|261021121427099003|261009223027099003|261022075727099003|261102123227099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: mej2YQ8pZJYj2VKiER762TXn2BBBlGVeXfrtqxDRPaRpWHpZv1Ae9G9yviD7clEFUB20TiHmjB/FMDo69dwaA4OApTRBu+0o69N9MKJHYHIzAhZRl8uGxXmFIV92Y9JdmlhNDUpYQl6eIGn7NOM3KjId7KA1+1dQiAWSGdmRML3BYyeCLODeEWBLpWYo5aHcIDeYiEr1MG4C//qzewrURQQ/w/zjlrRbfVWk+pWPiyRuwN6EvFK6vKkv27yv3Eg14AWAlRn4ia/jRIUlsysvtDw0CuNDCmtnMmCJpQrUOwKFF9ZN3afAhgdNOkfpmpEfu/vEEdZFEFCXk/u4mnmbsyjb1RMwy0RldSqtfush75BRhyRXVaTz4/mIJy3Gl1sQug8qd5PoSJK/9hcL0MWl8nFp6CBbIb4GMuAyPV1Ssgws7eIwM6xo/dMY8GIlo69DmQkES6d3zVyRGjSf/y+4Cc2bdAaB2OyP0WyTHRSCWbt1QfUP9jdDgE+s7BTu3hXLboz3YtqjVkRYAEccMji34p8k0zgWF2IXx/016skICmgWNJ2U7ZK/ObniDOXrgpHE+TbZ1pX098PujuSbNVvXL/GKOsVLj82YLJ3gw4NauHQMFG1Eo1JzMPblzAWtHoOlZHz4Lc5Z664ULWIbWjO7I2n1ZypKnSRImrxAwmQwqbmswRx3Bq06MYd4fogjZy8s
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(7416014)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261009223027099003)(261022075727099003)(261102123227099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: k43F8ojyCNzvOvOqKm5qCn3rVjpx4iDMY32noqCk8ii/42ZB21WLvKrX+ttIRpXYeS5IosTnkM8J2Z23UL43Co30NoF0t3MlFOs3xRsO7c7gjTjNuBvTQcsUZBXsNCMkf1I4Rivih9R1OPexK+GhQA3mXDomExzHhM1rhoRhk9/lv6HMn1zgdjK63XubAYCbIi5WK9J4VUaWj2jZwYk9yBtimAQ+hetU7X5zmSWBRItSZyETnLEXu5Nfel1aY6WIDKbWvscgS+y7YNCtUKJ1zdvmYFW0YVc7fn+gO9k3meBHL/88AFPHmO0rmbV8uYdma0VSjnNyHtygxsz9cfVOYy16aaMREB5BjnUZthW6xVQMxfC18Yl8IByWB14YCR9B0RHw84mb+awHXhI8/21t5/gEsYMIolE3NtKVI3bkDUFXCxjVc5NrDtGoabCSxlX+
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:13:34.5447
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 08bbb2be-dbff-4662-0c3e-08df55357219
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008488.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6534
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_061347_485912_7C095F7A 
X-CRM114-Status: UNSURE (   6.65  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simeon Marijon <simeon.marijon@foss.st.com>

TAMP backup registers allow information sharing between different
software components/execution levels.
They are described individually as nvmem cells.

Signed-off-by: Simeon Marijon <simeon.marijon@foss.st.com>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 arch/arm64/boot/dts/st/stm32mp251.dtsi | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp251.dtsi b/arch/arm64/boot/dts/st/stm32mp251.dtsi
index dac3d2d23ff0..9748834ae9de 100644
--- a/arch/arm64/boot/dts/st/stm32mp251.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp251.dtsi
@@ -2242,6 +2242,37 @@ rtc: rtc@46000000 {
 			status = "disabled";
 		};
 
+		tamp: tamp@46010000 {
+			compatible = "st,stm32-tamp", "syscon", "simple-mfd";
+			#address-cells = <1>;
+			#size-cells = <1>;
+			reg = <0x46010000 0x400>;
+			ranges;
+
+			nvram: nvram@46010100 {
+				compatible = "st,stm32mp25-tamp-nvram";
+				reg = <0x46010100 0x200>;
+
+				nvmem-layout {
+					compatible = "fixed-layout";
+					#address-cells = <1>;
+					#size-cells = <1>;
+
+					boot_mode: tamp-bkp@180 {
+						reg = <0x180 0x4>;
+					};
+
+					rsc_tbl_addr: tamp-bkp@184 {
+						reg = <0x184 0x4>;
+					};
+
+					rsc_tbl_size: tamp-bkp@188 {
+						reg = <0x188 0x4>;
+					};
+				};
+			};
+		};
+
 		pinctrl_z: pinctrl@46200000 {
 			#address-cells = <1>;
 			#size-cells = <1>;

-- 
2.43.0


