Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA94E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 07:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E+cETwHH;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=m9TPe/2p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=; b=E+cETwHHS10DRP
	49RuBfBYRJuNBSs+Q9D9WUBBGQFetX/sgX1U/YUjNOtVDsYHF4VId1vaQpwdzyWFyLva9wDyIGCMn
	uPfX7+RCRL45b9i7e9w1EaqD4+mFqkcRFx3A4TNDkRrKcmlCPFUFnoqP/KjQmAG9ZZnbg7fMk1kKn
	BlTjTBhlEgJD4v7T2F5h4us3x9+MlBKHuPzWBVN9QAmcPApt4dZHYB+Hgs/SEUdYbfX8GDuYee0ln
	6RmjBKYH+Xdpf1H4iE7GTLmVU8w3897pg/pjVu+pqLmboVjnuBXVSP2Nej9OmAFBDd+K4SCgXocrq
	ERxfDDyfYYNscTdWNjTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1Py-0000000Dlc7-3xl8;
	Thu, 03 Dec 2026 07:39:50 +0000
Received: from mail-eastusazlp170120007.outbound.protection.outlook.com ([2a01:111:f403:c101::7] helo=BL0PR03CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1Pu-0000000DlYl-1MrG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 07:39:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jUjWOn5PGJpvNvOp9CjWLaq9TH6fPIA9WkuOp+gqen45Iq7ZwKGAbTDFlT+Rve5cxLxBoz9sN3bCdnKO3X2E+j4/Xk2lraq4dNPvrAtD/sC1JVqYWuiKsdcs3x5Y943Gl7MORjBeDLdcfHEjVZddDmcPAqMhIKdEW2w0Z1HnkFnCBwipVe8A36lKhNqoH3z9VWHwZXsco5iQRslMHMaATd+y0mJpahfFrdWn6AEUXdPSEFRo1Oo3meKAO1iWLUQDVCyCGOTYF2sKFFmGKYmiIQ2qaTumTHekUrRtf0CIOe0XC3dRWiHZSzmlQFRHGz8k6i6FgYANfHj7Yh+5iHKLBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=dJXXow1/RY/iELtY60num5XNWDFGMoo7uL/mCjjQg8mri+Pa8lrUV8vh4mRPVGVM3X8DAxPZO5JLbJf5F74GrWnzjFGlMKhZCdNwzdZIIyEn+926AFlmpvMR9e8ZOMy4wJFy1o46PqKRGlP8c7vHSKd4gRBD41b4IUCOz7qPskUbdXOlEtbZA1qxGg8edxx1na8XVHlWz2d9asYenD0dln6hWiasu38vMcOvvBkju4wx2dtB4osd/QY2G8U01bHb53E4uNzuFCRq13hgCEtxu7poHJatxjXLo1V87V1YT9i25fKjQT92RgfZXBQbhZ3V/abzc3ytWmyLFXcKvPHDNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2/Rj3H+jn+2EPM34pcVQEYOjrPN3HeSvMOTpJOAIekE=;
 b=m9TPe/2pOpxzubUeul+ZY15TH4SWcZThVMHl4gvDtgH9/Bsp9sX5iKlF8TtIuX5wYR37oKS8f7RxZ9CV/URTmfPTXS7v4UKqWKU2UVp9VEMAHbmByJ+RuqNQCAULdPyJNahAqIvKVCQ2hnyykhkmCSBSpSVD5Z61KSzCSzQ/Gws=
Received: from CH5P222CA0019.NAMP222.PROD.OUTLOOK.COM (2603:10b6:610:1ee::20)
 by SN7PR12MB8026.namprd12.prod.outlook.com (2603:10b6:806:34b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:39:40 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:610:1ee:cafe::a2) by CH5P222CA0019.outlook.office365.com
 (2603:10b6:610:1ee::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 07:39:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Thu, 3 Dec 2026 07:39:39 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 01:39:38 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 01:39:34 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Thu, 3 Dec 2026 13:09:22 +0530
Subject: [PATCH v7 2/3] dt-bindings: dma: xlnx,zynqmp-dma: Add Versal Net
 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261203-v7_reser_series_adma-v7-2-ed9378a63f70@amd.com>
References: <20261203-v7_reser_series_adma-v7-0-ed9378a63f70@amd.com>
In-Reply-To: <20261203-v7_reser_series_adma-v7-0-ed9378a63f70@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796283565; l=2031;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=8Qoff09fcU/kD+isfsQE/dSew2dN+Zu4TtHTOAmsY9E=;
 b=kj81+I5C3LKuqaqKT22NauIcGJtNBMt7ow9kAndkSZVdY65kcdVCWkCoWd8pModeDdb51ZoDy
 kQZjlXWOLHoC/JLmE2EWqGJgjhZrzuTDRs6OvPla120jLEODU3EyeOZ
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|SN7PR12MB8026:EE_
X-MS-Office365-Filtering-Correlation-Id: 030d4cbe-708d-4d93-d0dc-08df51109685
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: hTkfNUkrN0Hhbr7HPXdj8XFIZSul4vsJmJvEq9iD0PzEecXvQH/55AWE/Y53ULuh0v54WnD9DkP354HvxJhilz+tMgBtSRbc8XqjL4EDHAIWUuQ2vugS82SC+t4VxPzTDvd5AQcAmTUwyaftyaqoRJ2UC6YMfJonoENLOpaVZdot1BWRvdJwnRoaqx1bsNqJ9o6utWssE7F3+CKMN++6oQVJ7BWiYDnNJwkNuUo7CWh2iknxF2zdAtQP2SAWcDsfVHL8fxtdc7qZgIskHWqZMPw4dDvB7IZVGBSAdRQkUyDuCV4VRtUnOlAvbNSvsp8Ww7hiG4+70QikrB3FarN+jdWd8virhb7kxHN5RHNfqR7DoTzQxy5oVLDGAzVAXX9qn40KYhnuq6hHhA717bza4WmJ+2UxHXLyxmMnU0HVdHPteiB8o8JQWInJX9XfxTnMhiIMrMVGFhTLcqqRFs8voHMpt7jh4KZ1y+1sO9AoWlfCVWOJFbLW2KI2sR+EXOnlUobcnuhugIkcrIlSVXv0xHdTr0AkuggUirTbd8DuacULrARRFwRCdKPJJw6y9Ye+xsiPf7PggRDLrST1S58hgvJD5W6JKHy7kYyV0lNlD5tQtj39hRqMEQolEtEumgilzCqkO+TrXSVeIqHTxbiagLeEUqStEq99MCQqceqB75pD5RQoU/vVgnhaZxCQXSeOhA0mtFb7PIDAe/ga2L2+iQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ajyIXmJf+0DtUSLuRBQYa04tz/SgmY1z+RKB5bt8+RR89qEC1ZJQStEndDS5RGBI5x3YkC14fuBdfXhbB+G9rvCLZy+dbuzzHCegxjUWb2hmFfJi+O2nhYdgeDRZz93BTMEJhFu9neleY9JkeH7f0tp785hxHY0cMXsmR5XkXqlXqruJ8Ia2YaxlDvWBvhViNnQCkgvUHazrIujIqqbWh6tu+TaTwntrMSlQwCyKMPW2wiYVIcqD/UPT/WyU60GPZubKVH7ZwzSPrs8sNwFBZZLI7+AXwR4HWmlc2pXZkbjTLvcwjRzENdmc5zYRf63EmdlsDYGJ6epNhSdnffAk2pGUJAXVeddJe8MJjBZAMVyCSizm/ovJKSZGJHYCsHLLUObXIHJW7NVU23cQup+qQuSUoceEekT8fYfjpxuhRiig0vre7ZiuopobGgCq9H/j
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:39:39.6015
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 030d4cbe-708d-4d93-d0dc-08df51109685
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_233946_369176_16D8A7D7 
X-CRM114-Status: GOOD (  10.52  )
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


