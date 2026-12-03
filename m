Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7DF606A335
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hwIh0v4h;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=kmVpeIch
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I3sixJWurAkHu+0IIxYIfET0C5xCjVOceIrXPZ0ngcs=; b=hwIh0v4hqBkuN/Sh+uqW2iWfIa
	BZHBsLufogwwxZHA4lpqdz1M34xrw7d8K1QH9FlDArFLnG3YkNklMokFwgkfNLxUccGDlKP1NrbQe
	FHV5i2BCudv+6Kq3mNgmiuJaGAturR6u7xHMSP7rQivegb8dqlabtU6Asw3oFY0hp2chsN6qdDrZC
	wfYwWhX90WE9xKb1Y75cy8hvjwvxAYxXg4MQL0P8MUQSA4l5KSpBWnd/ZCyBIdih3KOavXR4DzXY9
	VIjuSkJYTBKpQzfvQ4BG7w1+Nfegxnw3LH0DOnFEAKTr0XpRBYXpfrgfqoNSGAdynk6r2RFscj6je
	0Hgp1ofw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZARL-0000000FQQM-0ik9;
	Thu, 03 Dec 2026 17:17:51 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZARH-0000000FQKD-068V
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:17:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TPSECD53uBmtoeN3CMQW9uxtDOzPlH1e0vyFrp5UWFHRJ4XDFa1iNDQwyrwflqFXqGDllp4no4rLXdr4h8sQXBSD3JvK0l6xj06/scQY2xaoA2kfwa9me969xILIRWXwS9J3xuRlliHwlvRHV+XeWVbIQwOjx78Q5P/3pWSTIElfkbtTARv1LCs2rL/WgWnDxD++UoDkuygxGkw4hVlD6kL955a4cvu2Wdk08CbGEsXCHPvw7GZ5XRGDs13IPMTSpLTjpldIUxk9dtHJIftobUARpLkoMo0E72CBkp+mg9JKw1tqosbh38xUxxno3WiH/LJnaVlZ1lPdDFgsbEXosQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I3sixJWurAkHu+0IIxYIfET0C5xCjVOceIrXPZ0ngcs=;
 b=s4UtQ1W0uMNL2ngiMl2qZr5Ud9OCiUkiZ7bnNbjkMJfE++L2NCg92ct7LSG4xaDZj13YYycQ5a3IeSwfKnpkUWuUI3a0dFDmoMRyWq1DKunA97iXzucGCIW9h+IIrAJTRfYWmF7Kjg+PLdXfD1PsZfitzbTrEvSz7chDk95SH4GXmdfK3nZSAv1cKgIQluy3qHIZSXG8+0O9CPybynjQxYK/A24O51jfVkl718faSNyu5QzmytSjYoPH5Q4gmyOGKNY4IFWXoXV3AQwNNdIDfDaKD4Kc26Jlyo8bDMtGHvLq/WnmWnXsXnKHNaF7nkiWIfxG9cIsOt6qqWK6LzfCTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I3sixJWurAkHu+0IIxYIfET0C5xCjVOceIrXPZ0ngcs=;
 b=kmVpeIch9g2058ogOeXyWEEx+IHAPVPD2n9LyJpYcngdNXCHMHnpqkO+IwYCOcS1/ujqXfb+6b6fuszuyDIUxi4Agdu7tnupxixCMCQgtS3gJQ5QIMexDxQm9ndp3cQ0iWM40AmkkhlLPMN/01f9u/a0HjCJ16G7xkLWMtafRIZD9NUbhdkJmXRArcwOoIGBfOE0I/j8L4T8JpQDxur/Y2dmbFF7VA9vK5kxTo1rQmDkJ0AfpJV6S6wNk3FPElNjOr/voBpXPzgUYdSNrSwC4vjWqHdtx5GJWerwEn63CzhrletBYFItNrUAA8w6uISYSDkCGDcK5tOASS46SB4lug==
Received: from DU2P251CA0024.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:230::27)
 by DU0PR10MB7333.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:447::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:17:42 +0000
Received: from DB1PEPF000509F2.eurprd02.prod.outlook.com
 (2603:10a6:10:230:cafe::1) by DU2P251CA0024.outlook.office365.com
 (2603:10a6:10:230::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:17:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F2.mail.protection.outlook.com (10.167.242.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:17:42 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:19:01 +0100
Received: from localhost (10.48.87.100) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:17:41 +0100
From: Patrick Delaunay <patrick.delaunay@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Alexandre TORGUE
	<alexandre.torgue@foss.st.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>
CC: Linux STM32 <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-pm@vger.kernel.org>, Patrick Delaunay <patrick.delaunay@foss.st.com>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH v3 7/7] arm64: dts: st: add power domains for STM32MP21 family
Date: Thu, 3 Dec 2026 18:16:05 +0100
Message-ID: <20261203181556.v3.7.Ibc243544a13186cabedd574e63a3a1f881f9fcad@changeid>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171721.1525015-1-patrick.delaunay@foss.st.com>
References: <20261203171721.1525015-1-patrick.delaunay@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F2:EE_|DU0PR10MB7333:EE_
X-MS-Office365-Filtering-Correlation-Id: eb5ce9cd-ae77-43e9-cffb-08df516156f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|11063799006|22082099003|18002099003|3023799007|261009223027099003|261028144727099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|10067099003|44046007;
X-Microsoft-Antispam-Message-Info: g2ezeiox19hHQOtUczuQ2JT0sny1qs+cVRvCDIhb4zM4KckUrfI/p2+qdH5QODdxFaxVrEMvT4pNoUU0mKacuS9CjR8bl/tjN3vuuaESNJAMMS4ekbqSGRUvPzdJwQs3pjq34UIXjLHHRjnSoat5m5KW1Apb34Mche/JxdCtuerRzw+zqQ8K0B/r0vFi44uQPVl9CtK7FmELhw7qxPZM37CblGGH25IInuGRYbwy4bTxYcUbSBLSMh91YHGkb47xbOg8GPP9tsgvNhjlgC4mVTB7+QcwosE/CtdjXbf9IQIrYjBsoqgSCp/TFizI9Y0Hj2+Akod++m4O34IAuVuaqFKUiYWI2NZRZDVF7ooG0bkf63+anXdqS28h+v4qhMhjmetJqN03Rg7xGa5Wk2yHKiG08SNIibrYDyIIV8F10Gsw+wGMMAXCHXjjp4EAk7wjNqTGERaPee1DvxOJmUf/Ee+NXb//jz7svGpneE2uYwo/n81xXUHUP8D4/VlRXDioBnBKW8rLSneCEO+g3eDVs4scqXjoeMhN7IKcqHk7C2QsAdFNFQ2Y76z1G7SihIu0cm4UkH2B5l5vEdpYHfKG8FTMluigWf/sQFux8YKpTseKot5PbRT2/EPeE18TGAWXW5SY2Gsk7d78zFO+ZFKNFxii8HaTPzCaihVIJye23Qypp489Bydx3QmcntlAMCSiuhLtcRe2AVu/fT0sm6rCwxwiTtuHcERxDxtZTXwBQ4p2j3e/pvmdeO28W92tIo68
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(11063799006)(22082099003)(18002099003)(3023799007)(261009223027099003)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003)(44046007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ai9t1lIzuJ31ssdguxXvsrZlZ+f6CjbDS1YOYUW/0G2VQHmCvxqacMEbs8im4SFTRp3u4vxYIjLV8lJrH0vSUbkFZ7OGpdlnzi/L0gvvWzwPZgtIQHWdx8+/tmEmK7qGVlkOzwey4EzQ7vFNhr2yJqDcLng1BwFowAcTFe7RmbXRXUd9fD89f4r8kcRnOkQ6pd0EIRAqnMyq6Ysa/Xyl86YDtqqBcJ7EO69gO1qsA0PFKPzKdHScrayVyw4TJ4Y8Eb7t74GnJNjQC0X/CbrT66L7X4Z32/wYIWSObAbbk19aeTrUCPVIgrZ1AFH5hUMUPaLYGUjyqOynHo2hwXa5m6AWorJ2kieGs+vA1cPCthmeClN1ySflb8M9s6CAiUmy8z/4d45di0pLvkrUokY13ZznucJvUeKNacR/Pv4QJKDmTiBGsSk+xuEXIkY5xSo7
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:17:42.1501
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eb5ce9cd-ae77-43e9-cffb-08df516156f7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509F2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7333
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_091747_073570_0922A76E 
X-CRM114-Status: UNSURE (   9.84  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add PSCI CPU, cluster and retention power domains for STM32MP21.

Define the CPU idle state and connect the CPU and cluster domains to
the PSCI hierarchy. Add the D1 functional-dependency domain and assign
the affected peripheral to it.

Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
---

(no changes since v2)

Changes in v2:
- replace "power-domain-d1" by "power-controller"
- update commit message

 arch/arm64/boot/dts/st/stm32mp211.dtsi | 37 ++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp211.dtsi b/arch/arm64/boot/dts/st/stm32mp211.dtsi
index 4bfd58b26b51..4da0ac7771b5 100644
--- a/arch/arm64/boot/dts/st/stm32mp211.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp211.dtsi
@@ -18,6 +18,21 @@ cpu0: cpu@0 {
 			reg = <0>;
 			device_type = "cpu";
 			enable-method = "psci";
+			power-domains = <&cpu0_pd>;
+			power-domain-names = "psci";
+		};
+
+		idle-states {
+			entry-method = "psci";
+
+			cpu_sleep: cpu-sleep {
+				compatible = "arm,idle-state";
+				arm,psci-suspend-param = <0x00000002>;
+				local-timer-stop;
+				entry-latency-us = <150>;
+				exit-latency-us = <200>;
+				min-residency-us = <1000>;
+			};
 		};
 	};
 
@@ -70,9 +85,30 @@ scmi_reset: protocol@16 {
 		};
 	};
 
+	d1_pd: power-controller {
+		compatible = "st,stm32mp-pm-domain";
+		#power-domain-cells = <0>;
+		power-domains = <&cluster_pd>;
+	};
+
 	psci {
 		compatible = "arm,psci-1.0";
 		method = "smc";
+
+		cpu0_pd: power-domain-cpu0 {
+			#power-domain-cells = <0>;
+			domain-idle-states = <&cpu_sleep>;
+			power-domains = <&cluster_pd>;
+		};
+
+		cluster_pd: power-domain-cluster {
+			#power-domain-cells = <0>;
+			power-domains = <&ret_pd>;
+		};
+
+		ret_pd: power-domain-retention {
+			#power-domain-cells = <0>;
+		};
 	};
 
 	timer {
@@ -108,6 +144,7 @@ usart2: serial@400e0000 {
 				interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
 				clocks = <&ck_flexgen_08>;
 				access-controllers = <&rifsc 32>;
+				power-domains = <&d1_pd>;
 				status = "disabled";
 			};
 		};
-- 
2.43.0


