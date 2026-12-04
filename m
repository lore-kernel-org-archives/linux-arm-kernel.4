Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D20606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NXm9hRTg;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xjKkS2B/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=; b=NXm9hRTgYuyQH/
	VA/+gu8kHufJJk/2TaTmjj31XAljui3cuev70FUGBWEEYarWN++BK6yYEMCeYPYWyuMUf+gr7fMCZ
	yM4w3RGiH2ZeS5b+D4MsMG5Hj6UTPLLKBHOyv3MR1OSvkl4VVz8PqJlRAeH4sF3b2K/VXH0qwgOJ2
	6a4fw6yl+uWmaCv7L9++hG0z328MEsw9qibpg5aFW7kjyIEWA6EXpguI6Dir5ZT6GVIoDFzF0HT5b
	BN5WXeo2VgwQnXqf3LO117DSokjcvNX93f1RGNy7MND5Kkx81ejKxSy0Wzv+bKpPsuCD9u3sp2YO0
	cPrIcJWBnwX5VfuMxTUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZP87-0000000HFLp-1utB;
	Fri, 04 Dec 2026 08:58:59 +0000
Received: from mail-westusazlp170100005.outbound.protection.outlook.com ([2a01:111:f403:c001::5] helo=BYAPR05CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZP7s-0000000HFHA-2b7H
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:58:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TQvwk7AGGDDYx4MtA3/BQrVlXKm+jLVn503CPupxtKAzDh3VZQyQ8qiAZLIqng60VJmsZLbzNoOmyk2uNbcyLUZlphqo1bnsxX4Sg3VDl+NBgsHb9mrqGEB+aN3m73TT64Ukew4AdAffoK4OpcirATUWhlxVqEIFmpsrA6iofrZpLSWuJJKplTRwN8qTEHaHaXQGG7wqlo1lNr4qdTrjaVtr1xG22h8yniL635HhR8LWBw2w5wLNHfnwhRV80s7nsVPNNRJnlImyQznLqxDNJ9fuu23kextG7t7Z0nvwEwyBjN7tzeF1AQJ7pIWh31t8UgjDkfh9vn1wAqDD2WJhpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=Ia9iWcQucHWtx2/mId8UCfY9d8x6dgyMfF4XG3GRZh/hPFvupWRKI11PmQNkw6IpelM0vc/yg+uxUt/cjIvLy+QqDTUOrzia5nNUJQYRYFJZGDJbbFzfi//1CFDeqkmTpsqssfYNTy3x9PRYC1N6FPyknuw3RHJTXJrhsgGLvW29KRLQ3dICjuRD7ihnS72YDEOTNKoE4Gi/vQsxRqsaXx1E80U4W0/Kxjv8RMVKrPO/d3rTq/FmKsGT5IwQ/w/riyn7kZrtKRLCPaRU6jR4hs5z2vgUvNkkjF+eCgIH9VyZnnH1eLuvDbMWSCFwUef6Iao1gx0zSY37qGv1AzRpOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=xjKkS2B/SIHORnYaYRdA9WjRMl/Vdey+reyEWnZ33Vd54Ej2NdqL8plJNOT4vh73CRKmB45Wz1eah2vfzxaXjhqYw80VBApyOqXHVuThYt0eE/WIO6vMAlH4whR7niwxHVDoQi7PW/X2B6d0G02EMUCg0ercZw8MU4JMG49yCdw=
Received: from CY8P220CA0038.NAMP220.PROD.OUTLOOK.COM (2603:10b6:930:47::9) by
 SA1PR12MB7319.namprd12.prod.outlook.com (2603:10b6:806:2b5::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 08:58:36 +0000
Received: from CY7PEPF000000F0.namprd05.prod.outlook.com
 (2603:10b6:930:47:cafe::2f) by CY8P220CA0038.outlook.office365.com
 (2603:10b6:930:47::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 08:58:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F0.mail.protection.outlook.com (10.167.247.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 08:58:36 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 02:58:36 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 02:58:35 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 02:58:31 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Fri, 4 Dec 2026 14:28:19 +0530
Subject: [PATCH v8 2/3] dt-bindings: dma: xlnx,zynqmp-dma: Add Versal Net
 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-v7_reser_series_adma-v8-2-f160586a3b9c@amd.com>
References: <20261204-v7_reser_series_adma-v8-0-f160586a3b9c@amd.com>
In-Reply-To: <20261204-v7_reser_series_adma-v8-0-f160586a3b9c@amd.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Michal Simek <michal.simek@amd.com>, Michael Tretter
	<m.tretter@pengutronix.de>, Harini Katakam <harini.katakam@amd.com>, "Shyam
 Pandey" <radhey.shyam.pandey@amd.com>
CC: Krzysztof Kozlowski <krzk@kernel.org>, <dmaengine@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, Golla Nagendra
	<nagendra.golla@amd.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796374701; l=2031;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=8Qoff09fcU/kD+isfsQE/dSew2dN+Zu4TtHTOAmsY9E=;
 b=7hYjQu3dABgp6su4vGuYxG1nqfpPQpX+Yt47qzbN07afZ+85wlgaDRgGkkJX6HuevEiBiMIid
 0yUNZR0sydzDQkDjxfe3ura404b2R1Y3l4dvdBbCJHmlaA7d+Fefzxw
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F0:EE_|SA1PR12MB7319:EE_
X-MS-Office365-Filtering-Correlation-Id: 34d04fc0-bf70-4970-756e-08df51e4c868
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|36860700016|7416014|376014|1800799024|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: EWiV0flwCD0RkXl5M53PKoRFrnVqJB9O9CrA/o2zqqCll3jv3Lv0woRsUVXhlWAaJiWAqkW3hCJe9ePietyOPbptq3zUsEzN3abIbCLmTsuPje2Mzl3LuV47Hlj86jmS87mlXCp6p+CFZj+9wljADhW15qeQcaSee4uqoawvrmebDPihZtVqjh8qKckXHvlVD532aht/rVzl7Ikm5O58TpnXP9lJuNAa2ZfxO5XPuhdkbFJNHDLCmwSg6kR7j3+CmOAfUVVA/f1zvk0x4+zrq/Y6AhtCqcBAeYNTSSfZjOIl3swweRqQ5VY3pOZRMv2WQcIoxoE6j3fpFPpj/QGoGaj4mm6kkOm8wgEG8gNqT5vJ2tduAB3ndhgDiC4qLKNOmLcdmXYmz3NPTatd5LkEvew3bAjFvl2Vt1lJuskldtgxlcT20if9eln8T0Mb1PE16Ee6ykSEx/GIxgncy1I28L7Cnc6f/Sx5rKQhkweNhcfztomvAifDl8z4g8N6dd9TSLw6uDkeEU4iW4JHf5eB/K3Z+mOMs4h/dnRQ3t2QyPdskoPlr7j/iKdI74q01Wvy5CHiY/C8JVm+GzFzLKWPkJDVB9qUBBObxVS10ZuWWGTuDRnV4rOKNUbsWHrIDIZOIk4GTcaQyYlhNt9Euh6tq2NaXKPQKV6BhAd44WYrk1iQroPQ4FQZ0aRq51QGYH03ef2al+DnLkoKudH6a6zMbg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(7416014)(376014)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: y78mdTmfVpsiOKNrkUPiDOW2uWeM6rNrViy1ebpvND3z4rYnrB+L6OefWt2HOG0bsyUe1+OYqkGxV8tuI2Lr+E4JWQLWWJQKrHZd6gvThQbbmQBFT4LMKdYaS1/kJb4QNyQdHbGZMvJZYU8sclWi1cX7ZV9vJYW2noietI4FWAsejDYEGIoITqcM8Kq3ewCCIpE/+6mm6OwW69QDn1kFMoTXPnHQbhE7SDOAihfhotlIr9nYor+XGar+O3GLOQcG+mLZ9K/CCIK8T5iYtaRGsc5aDdMRAlyTBOk/Q1/BG2Uh1LuvJQc/LpbSswQTVoFwmT8ocM0RfdSivXUMySwwlm/nSR7LpkI1N4COzxbbpcjg1xeLvjKQTV1NDp56+C5GnPPhcsQRoJ+1FES8I9DGf4l7ZqAx8/G/Ri0a1S+/+OPUOb316cuMZFCMRLS/S/F5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:58:36.5706
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34d04fc0-bf70-4970-756e-08df51e4c868
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000F0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7319
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_005844_702936_DA3281FD 
X-CRM114-Status: GOOD (  10.97  )
X-Spam-Score: -2.3 (--)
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

Add support for the amd,versal-net-dma-1.0 compatible with
xlnx,zynqmp-dma-1.0 as its fallback compatible.

Include the Versal Net compatible in the reset requirements,
making the per-channel resets property mandatory for Versal Net
devices.

Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 .../bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml           | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml b/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml
index 59dec441307e..7efbcf282a14 100644
--- a/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml
+++ b/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml
@@ -21,9 +21,13 @@ properties:
     const: 1
 
   compatible:
-    enum:
-      - amd,versal2-dma-1.0
-      - xlnx,zynqmp-dma-1.0
+    oneOf:
+      - enum:
+          - amd,versal2-dma-1.0
+          - xlnx,zynqmp-dma-1.0
+      - items:
+          - const: amd,versal-net-dma-1.0
+          - const: xlnx,zynqmp-dma-1.0
 
   reg:
     description: memory map for gdma/adma module access
@@ -78,6 +82,7 @@ allOf:
           contains:
             enum:
               - amd,versal2-dma-1.0
+              - amd,versal-net-dma-1.0
     then:
       required:
         - resets
@@ -91,7 +96,7 @@ examples:
   - |
 
     fpd_dma_chan1: dma-controller@fd500000 {
-      compatible = "xlnx,zynqmp-dma-1.0";
+      compatible = "amd,versal-net-dma-1.0", "xlnx,zynqmp-dma-1.0";
       reg = <0xfd500000 0x1000>;
       interrupt-parent = <&gic>;
       interrupts = <0 117 0x4>;
@@ -99,5 +104,6 @@ examples:
       clock-names = "clk_main", "clk_apb";
       clocks = <&zynqmp_clk 19>, <&zynqmp_clk 31>;
       xlnx,bus-width = <128>;
+      resets = <&reset 0>;
       dma-coherent;
     };

-- 
2.43.7


