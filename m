Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1CF606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xQcPf8Vw;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fLf75vYq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=53EiPy1qvLfNZ8Opt8bswzRfUquGYSJeOCpddE5rpRc=; b=xQcPf8Vw8SiYv3
	fLc7m6XLTa6ynoF5DvZ+Q+ivFhiUpkAsF7cwzGBT0Qk3dzWhVJmWiajvbcCtCu2pZxH1RqO5U8BqQ
	pQjhJ4RtLEQ3HdOhVUJGVrEYIw34DxZSCo4jBTbakG6L2MNnBkTU6Kb3REGBHipiyyFxfy4U2NBkU
	UxBRL55FWwetoyj0bsRq6+FErbR1aqJcSZ83oqAw6cZPzj8B1AxNVHr9gPvQZYU6ZX9pmSBiSqyAE
	wZGacWvZASvdbtG2RDfGmylX3YPpwXtiaLvKUySh4dOA29a+Vv83KGhYVgeDMsCVpIrdCUcD62JdU
	6RzyKDsjXwu2iumunSew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ9n-00000005s8B-2Q4x;
	Mon, 07 Dec 2026 13:53:31 +0000
Received: from mail-westeuropeazon11010040.outbound.protection.outlook.com ([52.101.69.40] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ9g-00000005s1S-12vi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:53:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a9vzlRLn+6nQN10gitZrvwqQfZsNTxzoS01AAmHz4OphJbsDIUadtwwPBL907ZANKzbZkm0eyBFfQU8e/vNCjsNXfo9hp02VEXGMlgkw16iEXiSQ4SyRbF0VdzVlk8V/vWOckJkIXQasZwsfCAKEnM33WTW10vz33T8Vw+cZs/H7V4AFBCjDzaIKGYWRjfAac0LH8bALNd/fva7MbvLYJy8seej6GVelUVM9F2DTtf3aFN/WcmE0A8g927DpIK7uHn0jqzyCgh41u1NHifwXkQNQhAlMfnB5rn/CDE+nHx5nh6i+vPyKFhik13xzxKkFOCnYsvjPb+vEQOepk8LY2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=53EiPy1qvLfNZ8Opt8bswzRfUquGYSJeOCpddE5rpRc=;
 b=eLH8K6q8nMU+yjGm2Jlzz51RUOShZiaWyo0gWAEkPeESn4cRJ+FS60HnvUIWnu8qLZ5e26KhPRZCEoI5tp3osHfH4ejKZN7kDKi05zgG4ZQ5cxYNgr+5ODYBRhVEtHLybt47Tq1xmt72pqdJ8EB31WfBbF9oA0q0te7NJgBtukBb8N2LluCZf0HLqXZ9odEC6QcrDzTm/8cgWkX557thlmqx7SiXMhaxx+uQWa1VmzpPybbXcHktE1QOwdCQOZOL1Qm8kjQlmgnhiKSDhBBKThqCszLoPIHmmM13R7RKW85AyDKN3bpycbwJ3Wf1pFsUiGbvpK24zynDy8/2iCApXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=53EiPy1qvLfNZ8Opt8bswzRfUquGYSJeOCpddE5rpRc=;
 b=fLf75vYqoLzwUkrrXN2Tktvb+qvIC1vbF57OsYBzfcI2q/FcFsgFGKK4KFqOWbiHeiqwKaxFcm2m/PBnGOFWEy5TlM5UvlKRG6Aqlxueo3OHqO5eHoAhu2cloinBDRakQhTDkLXatk9Hk/DNcCQKx6KGAs0DYErr09uoGwvO6++NH+KU8RkH7FyoZ2WkxcvdIrL9TFXvJYGHuTlqTYDkNQfSPQSxhpFtC2fU6JCV++zF1CKtINXXXX/R2RPtjKiFEmpX2c5N4lkw8Ekfmz55hM45g4h+W7cpDAHaqAf4u1Q5vpIL+yJo2ZoQUn7OxPlSs6CITNKPbSi8hI/GbAXuVQ==
Received: from AS9PR04CA0142.eurprd04.prod.outlook.com (2603:10a6:20b:48a::16)
 by GV4PR10MB844900.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:415::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 13:53:14 +0000
Received: from CPH1EPF0000052C.eurprd05.prod.outlook.com
 (2603:10a6:20b:48a:cafe::40) by AS9PR04CA0142.outlook.office365.com
 (2603:10a6:20b:48a::16) with Microsoft SMTP Server (version=TLS1_3,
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
 2026 14:54:33 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:53:10 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Mon, 7 Dec 2026 14:53:03 +0100
Subject: [PATCH v9 3/5] arm64: dts: st: add bootph properties for STM32MP21
 boards
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261207-upstream_uboot_properties-v9-3-f5fc541a9629@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052C:EE_|GV4PR10MB844900:EE_
X-MS-Office365-Filtering-Correlation-Id: adaaf62c-5e5f-4d9a-c35a-08df54697044
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|82310400026|23010399003|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|18002099003|22082099003|3023799007|56012099006|261102123227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1cpIvUqTbsqREYD0Ex5/7X3aobnm4MzZEWOhrzRhbJjGyo94DK+qRy0PhSNrABImjp7ptxJLVQgHsstX45wwHLqWlKFbnkhMZP4OuhvAyuyVZWQG6YKzJemY/MoOtN3PuCOK/vi8UYr/nQA6uCBipFIRWICrJpn1VS2kuCut5bd2JHbZxoi3QOH8cLQtC3Y2Nzxa2lViAJOhJNykQlQ3eN4O6n6bhSB580OTn3z+F+Ngx7xzSon7z5JGQxAW5r6hShuQWPIlIr9y6IaPycZTjd+dv0sVS+Ks0icr1Is9+Z5UjtmqMaq0o/dtJ8luBsJy+Tm2pvPrYZIC2gwtUQ8le+cBtYWw5OlRcBPtNPbR9XOGfY+0+tLf0IWBQ6P0BPOd5NrKVlw6JPeAUxj83FnzPKwJggxhldmITQm/0YfU1Vy7uvUqxNxtlJoEesQcQ+zzxdlv3l6RWUSxffiOTGGJwvnHYmD7jPOnJoJYpY1gF0VuwpfayqwDWRyFFrmLe3hkmGsJzLMeBbr1c7GCVFXs0lKsrPrZZLMtCC756JOvH7Scw0cjoQWV5bv8VxLRHDNt8jZW8gTX2h+4vXDLgs7zbyCtQmQwwNxSgxDnr3BxWw45fS9eN0r7ojfZLs+IITWizUHr+AlaSRu3suNFNUP4X4VuS/xRWNwKAcXvaYIYIGbHIeaqCzGK+CPn8nu4RrOyrJLdSmkb0EHhOr2pO7UJ9g==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(3023799007)(56012099006)(261102123227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2XdLD5H0CghOe9xrapUULOyFIlVbP0kN9g57Y5akUKwfrSl3BodNGvyZ21xbFZKhWW3kaOaZpfWH2UWW0Au39b9a0frNi1Of4RkAoVCGLfZu1r7orI5HxBP9ar2tsD3kwCZble9p4unQw5HO9VTIrIQ1/4SpicvG+qz5PUVVN2riwlVj5QQoHHXPaJsLTyQUsiVz1Cad+OFBY4ZSSuDYkzF70Gyjw2gz5k3Mki7ElsbNaXbRKI6Xkd3pdqzTjLlqyekWTWeB9yZSU3u71RRRVfkS3lw2GyBR0n7mnTf4qZnwXcrbGzvziUaOh/sdfVLaSmcOEN+AQIu9RybGsnQtrOStl8DcTuIAxDD96lx5huqG7pKucxLOXdxlTNMfKhGL64N0aTlkHq49CzfAMbHNlJ54sDVK+i1591oEqPsmj285Hro8ZfP0ehe0+ktHZ6By
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:53:14.0897
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: adaaf62c-5e5f-4d9a-c35a-08df54697044
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000052C.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR10MB844900
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_055324_300829_A4CAE3C0 
X-CRM114-Status: UNSURE (   8.27  )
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
 arch/arm64/boot/dts/st/stm32mp215f-dk.dts | 35 +++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp215f-dk.dts b/arch/arm64/boot/dts/st/stm32mp215f-dk.dts
index a1285abc80ca..1563edd3f434 100644
--- a/arch/arm64/boot/dts/st/stm32mp215f-dk.dts
+++ b/arch/arm64/boot/dts/st/stm32mp215f-dk.dts
@@ -37,6 +37,24 @@ fw@80000000 {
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
@@ -48,6 +66,23 @@ &bsec {
 	bootph-all;
 };
 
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
+&syscfg {
+	bootph-all;
+};
+
 &usart2 {
+	bootph-all;
 	status = "okay";
 };

-- 
2.43.0


