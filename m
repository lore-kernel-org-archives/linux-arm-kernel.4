Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B608606B945
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uPcPXZpn;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=msE4COfQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kQ1NlJIFfY2ht/KS2FOB9CkHKZ3VoNOpLcnRpAJiTms=; b=uPcPXZpn8SBPKG
	3OkSMj2dblmRX0LlWFUzFIY7A941bU+vj/JR/tJ5izp4lVSd8JwNb3kYfArebRmjINLMdBD+X6pyl
	STi8bAtOLCZKDCWuDkUBY5Ou9EIcq0G/Fxke2fn4RnTi08LwJEQ6hXfcixQdDLbxe9oIfeTqQbGfc
	jPGFWBN16f76HFUtZ4MioB7dwiyiO+qenxwbCB+wsUUCzfXU4lm02HvCWJJJY4V5fLi/VqKJTlcVP
	OlA2J3G3qgTMELjEMahtvJ9A1Q3NWE/WyINUgUrFqIPIa159h/Xdq/jacRtDD68u6SqcuYCQqHlQB
	+FiNd53e1vc1MoMDALOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQax-00000008i0n-3ODX;
	Tue, 01 Dec 2026 16:20:43 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQav-00000008hz5-0TDo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 16:20:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s41PiR5RMWxpoBn9mTRVCsuV2Przg2yzMigDd7y3et14SL56GXsRx9XnkJu7WNnS1VoB2JEND+I8U3zdHJDVrHVumSpog3GDcqbwPtVWec62vYEYquXrsXuM7uoPJCRsNQQDR+xNy9PDNg173p0Zfzd9qPJ2IcqewzmQa+HtDyTvFYyOQ7X3DQeghTmd9zfm8Tfzqro1TbGQT8wObreGZ4z9WIw3+o5YN++qOWu7J3/rxJWG5P+MCNOqe+x3VuB/eB1bDeUlllZWWz5smrHnowtR8x5Kntx6HHfOJir95RWpK+hZvWtCEO4RENlQBlQqAinKfvprjjCrPnqwoC+Wng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kQ1NlJIFfY2ht/KS2FOB9CkHKZ3VoNOpLcnRpAJiTms=;
 b=TAlUjVo92z7r/0Dd3qaYmy5FVKeRob8rXRf+0FWDk8yrn+5I9HzDuyT6p+mVmz9z71mtLSgNtH/ADQIHKrrCqxIF+j0CEiB0Hle2zamKu81B3n9jBtMjoZiX6bglAHFiLV8QnjUVUfY5qnM6KzZdBfjOvSkRrVf8c/8/IXARX5ZWV6X6yJ+lZmJu2OdPr4CPnsm7xbgUR52DzlnPQ27vL7/mAIDe/zj8Uti3M5lD3qujw9IcmaFDcaRfuCWP8LASLEEjM7hTm5Z6/N2sMRRNHMa5we0UeUJUYnpQAF8ojXR9e2irPPRVvyYBzl3xX0+MD93NyAuY5HQ6L4N5+4ms0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kQ1NlJIFfY2ht/KS2FOB9CkHKZ3VoNOpLcnRpAJiTms=;
 b=msE4COfQu+UFW8CTOdd4ozUVPZpTQdUmqyJgRKe5ZRTC7eltp4wTniQ3qzTnqmsOwqn87T9oBzq6IKKI5ZY7br1M7QpldRt/p2kVwfL42Jw0RpWJY2vH+rcGrxJF12jPRNVyqMCDeTgMyVH1WObFEXFfyJw6VLdJvBILXJHCioV5j9cL/T1l0UjlLbnLty4J4gsY5G9FoL9fA1POF0wnNeeSZ4V6AZpzfu6+dxo/IeFE/d2/RdPyY591AhRYmNoVocn3m6i4yRvGMCDpCLEF+anbU1oMnAj9i8xRV7kDkGH6RKh2qtVpWnbwDwIreKt1jgw83sw2DZY8XiLDielZaw==
Received: from DU7PR01CA0043.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50e::21) by GV2PR10MB6717.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:b9::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.6; Tue, 1 Dec 2026
 16:20:24 +0000
Received: from DB1PEPF000509FC.eurprd03.prod.outlook.com
 (2603:10a6:10:50e:cafe::9e) by DU7PR01CA0043.outlook.office365.com
 (2603:10a6:10:50e::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:20:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509FC.mail.protection.outlook.com (10.167.242.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:20:24 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:21:42 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:20:23 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Tue, 1 Dec 2026 17:18:41 +0100
Subject: [PATCH 2/6] dt-bindings: mmc: mmci: Add STM32MP21 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-stm32mp21-sdmmc-remap-v1-2-950e0f9abb43@foss.st.com>
References: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com>
In-Reply-To: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Linus
 Walleij" <linusw@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Russell King
	<linux@armlinux.org.uk>
CC: <linux-mmc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-arm-msm@vger.kernel.org>,
	Christophe Kerello <christophe.kerello@foss.st.com>
X-Mailer: b4 0.17-dev-79e7b
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509FC:EE_|GV2PR10MB6717:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fa7dee2-5a5b-43d4-1277-08df4fc700ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|376014|7416014|1800799024|23010399003|82310400026|261102123227099003|261028144727099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261021135927099003|261021123027099003|56012099006|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: uwqHZ+v4YEysoOovjGRrZAyGk35ZWH0YVMCgxLx6ZXGvi1eakbRivGngu2M3UCXxeyzo1VQ58HiWWiQVy62oFVlSLTczkU5z9csHiqG2rCDxdNAPfCVHzo37ElL+w/7J8sCKDaL4hWUwbvYkji/O+jLUISIbKroRryMuR5Yn06bC920YcpHF8cSfrVSSb7q57BcegLlfLsHnLcbiekdWejIuBNzmBGgDdxvx3ZpRSPVPmdiw4WFS++tHr3GZJ7Ly2x0MWqL/BIC4m0BzREDrFsuOVNfvID59PcA6iGPdhAbZTr1FvhXYW4MJG9loEacFR8HCrwZ44ziyuUMRi0KRiRLY4IlH1vkxzss2UxPJWTqDGT0v8Pj20hTc9HPHlYiJt4V70tgjSMVcC3zPTSvGeqWPAIiV7CtCiGz8Dv7a5tixD4NGzG9nPkxb6LA6auvM68EKm35ip1+o+Rk8vkFXKPAruKytohRBJ6QKrUUAGw+T6EnIgOYEmmh9KxtxVTH4vsERvsTAISTd191wNNn9+0w+g/9dHbRzu2kE4E3Cv1/vpbb0dtyVc7vnQ4JFl1s3LZGg6ldrEQnfg0tGmOwrEyCGMpyTuMMRvpdI3xawat0WvFWoNAdxIfTloUoI8t1st0Lvmn2nxZeaiY566UwiGbSLK3vXVHhyyIRbWT82R4QagtiFZ+DCA48Z6haIEMIAcTO6G0bQeZIlKi7laTscTg==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(1800799024)(23010399003)(82310400026)(261102123227099003)(261028144727099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021135927099003)(261021123027099003)(56012099006)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EanuLVJMHW3LPdSJD5u7TkUwEeiwqfkjnhPMYaP1SKm6gt1ekkLXd5Ttmm49vw6b54M6aw47AK3PvmY2wUHkUDW5Js37tWimIr+hhsRwlAHL5jDGyd8nLnvPDQTDrmbj21cxekZuPYR5kD3eDSB0K2ABLutgnT0SgCFYO8vUaiGywuYkNiQ0nYckRmBVdHd/U7BYSdgYF18Sas3ssP7dCtkT98LXOJ9QdryZwo1WSnARy1Lsx4j3UpBPyN9h1v/R62tn3M4xB7P2poNofT+Z+qFxHNRqMNiMUeMUMXH5Hy4T1E/WxcKcyvmHcKufCiUrXAxRtLWu9BEbmKRzo4Ut6bAkE+cq0lk3sbeHvQoq85pEHGm/7v45aB6z+nTNt0X922SY9jKkEWhqmq8WfJVx6KKCjOqhXNQUDug7TehtOg7O007RF/IDkr6T8BD93O2L
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:20:24.1431
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fa7dee2-5a5b-43d4-1277-08df4fc700ef
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509FC.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6717
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_082041_226818_56E930D0 
X-CRM114-Status: GOOD (  15.25  )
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

The SDMMC block found on STM32MP21 is the same as the STM32MP25 one, but
its SYSCFG area additionally embeds an address remapping register (ARCR).

On STM32MP21, the DDR starts at 0x80000000 while the SDMMC only issues
32-bit addresses. With ARCR enabled, the SDMMC addresses are relative to
the beginning of the DDR, so that the whole 4 GB of the DDR can be
reached. That offset is described by the dma-ranges of the STM32MP21 SoC
bus.

Add a dedicated st,stm32mp21-sdmmc2 compatible to identify the presence
of ARCR, falling back on st,stm32mp25-sdmmc2 as the rest of the IP is
the same.

ARCR is part of the second "reg" range, along with the delay block
registers, at offset 0xc. As ARCR is always present on STM32MP21, that
range is required there, whether or not the remapping is used, and must
be at least 0x10 bytes long to cover ARCR.

Also describe the two "reg" entries.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 .../devicetree/bindings/mmc/arm,pl18x.yaml         | 29 ++++++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
index 8f2db8f0d3e4..055fa97d2d39 100644
--- a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
+++ b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
@@ -19,6 +19,15 @@ description:
 allOf:
   - $ref: /schemas/arm/primecell.yaml#
   - $ref: mmc-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: st,stm32mp21-sdmmc2
+    then:
+      properties:
+        reg:
+          minItems: 2
 
 # We need a select here so we don't match all nodes with 'arm,primecell'
 select:
@@ -60,6 +69,12 @@ properties:
               - st,stm32mp25-sdmmc2
           - const: arm,pl18x
           - const: arm,primecell
+      - description: Entries for STMicroelectronics STM32MP21 variant of PL18x.
+        items:
+          - const: st,stm32mp21-sdmmc2
+          - const: st,stm32mp25-sdmmc2
+          - const: arm,pl18x
+          - const: arm,primecell
 
   clocks:
     description: One or two clocks, the "apb_pclk" and the "MCLK"
@@ -89,11 +104,15 @@ properties:
     maxItems: 1
 
   reg:
-    description: the MMIO memory window. Unless arm,primecell-periphid is
-      set, it must be exactly 4KB (0x1000) and provide the PrimeCell ID
-      registers so that the device can be discovered. On ST Micro variants, a
-      second register window may be defined if a delay block is present and
-      used for tuning.
+    items:
+      - description: the MMIO memory window. Unless arm,primecell-periphid
+          is set, it must be exactly 4KB (0x1000) and provide the PrimeCell
+          ID registers so that the device can be discovered.
+      - description: Delay block registers, or SYSCFG area dedicated to the
+          instance embedding them and, on STM32MP21, the address remapping
+          register. On STM32MP21, it must be at least 0x10 bytes long to
+          cover the address remapping register. ST Micro variants only.
+    minItems: 1
 
   interrupts:
     description: The first interrupt is the command interrupt and corresponds

-- 
2.43.0


