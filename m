Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96D1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b9J6VbVH;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dYpe7Vfm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JRi3CaQa/ehKlGOjJ+yHTGACBWeg2AUQqjzUOxc9JXI=; b=b9J6VbVHPNvDgi
	fD/EC6ZlZm6zfEUY4TgtXafWMEHTHDHXF89jfo44YBo992nYgsyAdB5M1dvEoH1iylkXqrx+ECHAx
	zCShq7YFZFstK/yqAVEgT3NJSea9u3N22lmjneQlWc4+N6xT9hYjGXl1UnvKbIX6DX+83t1Ugx1Bl
	Q00S3a1AqjIswfzcv8g1EkQPewb613QsOhFtXTwauXLSW5TEMtAZgku7DSrcnjE8BpcG5Kh7zWGOM
	1w2c0Jk7PTV+58ODYDU2AkO+Ohwf/78K5uvYQ4dD1+kdC5uhL8qPMbx1vewQ5h5By/WFQfNg18TM6
	GQYM5jUXnZYzy3XxnMwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhF0-0000000G17P-3DkQ;
	Thu, 10 Dec 2026 16:43:34 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhEx-0000000G15Z-4Brz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:43:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hCcaLjEmkxeX5BBGB4bQH3W0M0XovXNRxeGu2uaatzgPI/o3n7CQ+kXlnu9NdIatSZ38MGVcfycZtVaeEiqT204USIW2MJWn+zeqHb7V63MC/2kRRHwIts0S6eJEe4qB07CSweQQncZyzJqzjjgj0huhAuipMJrg3vsVCYAiwQL6fD0SQ4YO+LQ48UqEy3bELl+AAft/v6jgjKnyiqcgloHbZTHNbFSxxCpjIkJuxPrNnI4heVtLiFy/yhO2zbCAD+Hlz3NmioNefhXCypn12eMo2/Ea0QqLLnvDWT22y+41S5CgNGlvJr0X5EaP3FCg7b5hqsecUH5Bh5RgTKDEzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JRi3CaQa/ehKlGOjJ+yHTGACBWeg2AUQqjzUOxc9JXI=;
 b=WVgcgsLqepxabdwgSJjQWvaTCo9qdxD+BN6ek28D6Iiwnkp/ONhoCn1W2Bmh6PI6Z2sNMYuZHkC7YmtOat4awpK1JDR+nK2qPjt05ZkNvaSfidWcSgBmHgXHTwZn5Kjg9RZUTMgYyDaUKOfKLi5cL81IbUu7R9W2O1hZ1/m9W13QWe1Vb5btLkWUWaxnbvGVaIjtBbl57JGv2qPetaX4YXNu5bTDyIKDS0mJt8U/jl158fRpWMEYc5nv1sNSBbH4DezEYJII5oEuKPTVaCDw9by+VCOqSl83kLpQcjx8DfUVhTY8SARLJD4tnNtJ2sYUcecbwzFnE5i+Qg9ueLxtng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JRi3CaQa/ehKlGOjJ+yHTGACBWeg2AUQqjzUOxc9JXI=;
 b=dYpe7VfmY8HwfqE720efjdbL4KjBJVY71SsO8uX3DiuSUER+o0opY8a2r1EoeKlxvkHf9f/A8JI+lmrb08eqgQFTdCfclr7Xc/nlIHro98KESP0uk6S+5zQAQs+2YmSUpzRF23knoGIqMRiyCFA/EtY6m86Kr9ZxmfHzbfXSjwFlQ4jrZYDig5hhbXp3vEx9Z+4drRTdN+Vk/ijn5yiy7Cb3lKCkP/xn7uzlmCO5++T0pcWme+z1tHOEFSWVI+cpQsKM/rBWaOk3TeK+7+kdqqGM3pHbOrSEIgDzU4tou8CaqPZM69vvlRS+l3G81XnoW0SWXIzxBN/dpAlHBXZOvg==
Received: from PA7P264CA0317.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:395::21)
 by AS2PR10MB7348.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:604::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:43:21 +0000
Received: from MAD0EPF000008C4.eurprd05.prod.outlook.com
 (2603:10a6:102:395:cafe::55) by PA7P264CA0317.outlook.office365.com
 (2603:10a6:102:395::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 16:43:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C4.mail.protection.outlook.com (10.167.241.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Thu, 10 Dec 2026 16:43:20 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:44:19 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:43:08 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Thu, 10 Dec 2026 17:39:23 +0100
Subject: [PATCH v3 2/7] dt-bindings: mmc: arm,pl18x: Require the peripheral
 ID on STM32MP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Linus
 Walleij" <linusw@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Russell King
	<linux@armlinux.org.uk>
CC: <linux-mmc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-arm-msm@vger.kernel.org>,
	Christophe Kerello <christophe.kerello@foss.st.com>
X-Mailer: b4 0.17-dev-a1972
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C4:EE_|AS2PR10MB7348:EE_
X-MS-Office365-Filtering-Correlation-Id: 39f40570-a9f7-436a-3564-08df56dcb324
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|7416014|376014|82310400026|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|22082099003|18002099003|3023799007|56012099006|261102123227099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4MWf40xZiSSGzs6DZKW54E45l/V1qSuCWahjf7dMNJlVxT+qz1qPyKj2NjkdofhjTENbTkKCk3Xrzr2mi2gsnSOMorGL6gtAJfhSLKTY7BHO/WApaSKIaRlPislkKGzXruY85SGZFrNagaw95UME+5AMIxC/Vjj+vbTyjP9AuAzp4+VUuTOfEuTJhp92GPc1UAA8EtLqiAkteDbS+3GVAgW1vf1CQnaMJFCvNHlaooQ8tEbo+0nbpNAc2whLCa8cywffcl7Ewy6C5Shnsn+zr6O/wcEN8CPkxkjQ0D7+iqPxizw2PeVFR1ntQCjyvMBQcOaXF2yMAQ1QVPKs5zZ4Uqh+reN7d3oa4UFDXZHgdQahC7FeGzSO96AMmu8PITfyS+hkBOv+bQ8lyyXJneiXiXuqBYvHI9z07GqrInxOgv8iIHh3s8lzAE2nPEVV+cN4m4Qcu8y4ugoxsc+FJDo2BsIEiWu7LA+/Fxo7Rzj+Z7CESTyQjIRvq5Vj1ewGY/v8NoZzi49nsZMivpMuroHJEdEO3HHC8BMHj7HZB519py4QO/acHzMAaXvoJ+84IOb66yviM8P7nuMv9cnMydNgr2xLzQOHsywj5hhfxsrKy6SATs3eKPfqMsMoDP89Ik6hRU9EUW8TLTchJ9+9qU1+y60RYJj+cSFucI9nGMfQDM0aNB9WE/GX2nkWcYYkv48Ra6PpxNlICI9jn+LXPh7wqQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(82310400026)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(3023799007)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oQQXQWgmbIGXinOmF3QEcXfTWCA2bewaGGHVqU5mkGHOsvLeUpaP8lt+wDMqp887zEBuZV25iPC8naBMf7lS2dB46DUz7vWB1WpHDagIbLe//7jhYpFZQEo/bIRlefbliXyUjhKi94Tzydukv5AXTZQFlMzACpOT8JK+YsgVab3qDi5pKhktXBdsibC2DbQ0sucUPoG1VWWF1NTc4zUeBlcqB8y1SflWrO0ROoSPbsVa2nLIeI4DFAcEvuu7j7oN32rDiL2NVZor5Whh/FS3JovWiFN6bO4RzAneEjNokiHJxg3z5EvzjDmXtTdiUPmPu5Y2pNJUmE/Ya9h95ad+6vxHNoqai1hjR3aq3Be0yBZVKm4sMyqogdypqIowSw5vceQUZaxmc0P5+7Ea0o8/4QAV1Tvx1XLtFF4FvL7NG2/TD4c2E0hENNSoAIn5u8r9
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:43:20.7095
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 39f40570-a9f7-436a-3564-08df56dcb324
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C4.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7348
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_084332_048652_08529A3F 
X-CRM114-Status: UNSURE (   7.95  )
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

Without arm,primecell-periphid, AMBA tries to read the peripheral ID
from the controller register window. STM32MP1 and STM32MP2 need the ID
to be supplied explicitly. Require it for their SDMMC compatibles.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 Documentation/devicetree/bindings/mmc/arm,pl18x.yaml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
index f3188b9feee3..b4d675d2b0b0 100644
--- a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
+++ b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
@@ -19,6 +19,16 @@ description:
 allOf:
   - $ref: /schemas/arm/primecell.yaml#
   - $ref: mmc-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - st,stm32-sdmmc2
+              - st,stm32mp25-sdmmc2
+    then:
+      required:
+        - arm,primecell-periphid
 
 # We need a select here so we don't match all nodes with 'arm,primecell'
 select:

-- 
2.43.0


