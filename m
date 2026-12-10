Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8637D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DxKPc6f6;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fukEZ26u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=; b=DxKPc6f6YJbDcL
	Qtv/LaZ2YiD+OJBfIPJOizgTLoXFNNSJXXZqD1SyWng/XJ5Mktmbl7SptlUvJX2j6ACz36lFwvMnS
	Ze7uIEUN6Ws6v/P7TPtm1FPC0UDIfWpc+tc8FOmRPdMA12oFER01N0pKD3IIfNOmITZzNRVBr3ZUU
	Sj29tuNfO2S7BIcIuagdJsD3yvHLVJTP1uR8/6ShoUlelXRjf+LASGCTDcyyL7tj35tjMCQxk217/
	/w15lkXpIGJZJPdJ9RqPpQQFhM7FGfAKbeJ+0eLwvGzs8BhhvkfMudILvbeupZvpOe9MOO6XZyW8B
	kDf7I8CWtemvv0brtHfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaRn-0000000ELyA-3EgS;
	Thu, 10 Dec 2026 09:28:19 +0000
Received: from mail-eastus2azlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c110::3] helo=BN8PR05CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaRi-0000000ELvd-0JkC
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:28:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fHOY2/qMFdbzl56csluLvyN5Fhe7qTbct7sPwSWetbSNa4/K+o8muqS0IbZSeMKjcan+E8635TvVjhkEkXbXfbd2pTzsXpOQWsGKsfhv+wS90MipvH6Z3m5TBl8LyhlE1B/jKxe8vNPvPet8CCV41N/dCJDZ/IrgmTxBgMo+b1Mi6mRkK+SQyAaZeRtUwRHX8L8Tfu1J6LBI0SI5aseUPmyiPlcuqUS6CYBc3WSTIyM3pc9lILMLMUN7rJ6tI+GCqM6ZJT+orIT9MqzwBflszimFaSYquy44MHUpCpXxn6fGAGE2aqxMLpLQ8kGJ43lupJ8xTK/iWKOVx/gXthFo3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=GUFOGCzemN2kyJ11aGidOKQ9yCfoQjofsaJcsqIJGAoPuFZ26cwGa1ykzIpu6WjQs6w04m6uZcHO5ReVYqY2aXpm49Lnkxq3HDx8JjQmsWq6bue3Z8fHko3KldaW2LOKEINEDC6AC+QYFM6xRfXVn3XC5Q7K2DcYShUV0acAr2KYEWtquRxsnOTKk+xyFaCuQx4y75tAfWC0l44/jqTfclAbNZoufQ0kPd6P4oGeZA9ccO5J+sIYu9bqOhwUTWr1GRJar+p9+Ngm1Gr1IwdIakk0Gx0d+C/1tVP1yWmaY/HXMQnrAkmT8qsRM0Khd7pTOlxZapY2aB1Ak+WUeM6yLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=fukEZ26uKsiuo7eRxWOQqKvc+OZaaVSU8c3h7ruRb896q+poj23K/zl8Qg8mLXWimwIXvHCTmnC0z6cEhGHJqce9CIjD5EfQZyH3YhBFrGuH5tMfnZF3qBwYAM0a7ckIcPyqy3P0ljxMBx2QJT5XvgzlhFdmByeJJAVj2qzfNm0=
Received: from LV3P221CA0004.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c6::16)
 by SAWPR12MB999270.namprd12.prod.outlook.com (2603:10b6:806:562::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 09:28:07 +0000
Received: from BN7PEPF000000A1.namprd04.prod.outlook.com
 (2603:10b6:408:2c6:cafe::8e) by LV3P221CA0004.outlook.office365.com
 (2603:10b6:408:2c6::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 09:28:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN7PEPF000000A1.mail.protection.outlook.com (10.167.248.153) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 09:28:07 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 03:27:54 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 03:27:52 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 03:27:48 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Thu, 10 Dec 2026 14:57:36 +0530
Subject: [PATCH v9 2/4] dt-bindings: dma: xlnx,zynqmp-dma: Add Versal Net
 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261210-v7_reser_series_adma-v9-2-381e4198ffe3@amd.com>
References: <20261210-v7_reser_series_adma-v9-0-381e4198ffe3@amd.com>
In-Reply-To: <20261210-v7_reser_series_adma-v9-0-381e4198ffe3@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796894859; l=2031;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=8Qoff09fcU/kD+isfsQE/dSew2dN+Zu4TtHTOAmsY9E=;
 b=bpfEthScPhQtPqQ3Ykjh0V3pbvAzVVLXAwOM0iDphmBtB0mI264dpBQPiBLlQtJu3d0PEJuRJ
 wJbrvwg0joGDy9LsENT0KezgnnpwIECuseeKXO4YlLk0Aj098ZY0wk3
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A1:EE_|SAWPR12MB999270:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fd34226-942f-464a-4edf-08df569fe692
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|7416014|376014|11063799006|56012099006|22082099003|18002099003|261026121527099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261022075727099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 2dtw8Hf3dFdjXoeJskUjSizoPLlmi8cbSWbOpQa5DvvH6q5JL3Rs4Je7NIGONx1LrMXQXuhsswSTIW15/i5IzSoDBaQ8UOg5Muum0CaKznl8CQ4kgJlvewKLtKTywXzA8gDGbCTg0/0wKo7PZg+rVoBvUsQIqZdtMuHzYjh2TmmMwRNTscX7eoXe+zXZSGNYb5QJQXIl9QPHpuT3KPP6EMS3S31+zU7VRIaoum4f9ijCBFJPjibfmphZkJvfyNE2iRA2cFuF5aJOq2MR0KWkkSftQAgiyzUTYl20vAC072Nbcpv4esQcvpIToCHjksc/KNhB/mIAi4Xb5Bwchs9LJZIQmWFUBHbQN6+AO8ylU3BfiPc9i1daeEwFh7xFoPg+DI8na1QpabkdPm1xJ0g4N+WAQiD3JI4XqO6eHmFHMLM9at0fnhKEsai6SIgrkhl6gnQ1z20LgvR32/e/0fen1JteasLbbxQtVXXjrNQ3EpSvBx7fsHZd7wv4sUcdhy6tFNvK1E53prPUfn6RyebvdKArlpC4iRV9m1reT/1578VIamky1GJPhu2uyDaUeb9ZJvORdtpcm2Fd55zP9lRCKp6HH4/E6f4Ey+h7mz3H0gVJgusb/fmedAqJaIXHpR/SXxh4lLtAonnJsUD2rwVNByMyo9ZcQ3ulq90cw42YLoHUB0L6Q9bYqlbfx+dJ2azc5AoRRhwWAwA8HWKbgFFgTg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(7416014)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261026121527099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4714uPLNAzCGdoX8oXb6bhPGzlmlY4ngFuJD7mJzOYBMWAFxmUiPyvoWy/KFYO5WLfoMqFws78VJvSzqKz2BhOE0OjF2YZK24h6+9aY2CfrvjTlpGbRH+css26YR5juInTsF7AXgFau+JakoQ+W/cPDpJIBEFYDMbS9EwzAzgnorAzfwNUmGIlXUyLg6I2klshvN3Mz3+GVkTafxtlQImoaUaA8aimPkZ2+5O0w06WotC2WV0X9pY0p1VnlUoDNYEAn5Vl0HBeJcgd1pmTTajluuZni7oSjByFoSI//CY4W8aYfyFc4vxAlIrascr8gm46PoQvWv63KOcMuXRu4zkdzw9h4G4Ij4jgaRKYYnEQ5Bvigoy4EkcN0DnzGXz3N297nZN258cyORbqEIk+OgfSxl79O+B4jJpkIB/FDjD4I/t28EJK7O2Bgo2d6hiyIV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:28:07.7593
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fd34226-942f-464a-4edf-08df569fe692
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR12MB999270
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_012814_212537_256C2C85 
X-CRM114-Status: GOOD (  10.02  )
X-Spam-Score: -2.9 (--)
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


