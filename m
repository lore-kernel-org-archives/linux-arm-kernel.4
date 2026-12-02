Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41707606A329
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=avdzDBRk;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oPY/JKmz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RLIOEyTU3P9fsNe92DW/Vsj/ERZ/hgOx/iwyBP/8f7I=; b=avdzDBRkJ4A5pj
	7qdQrK2mqTUjcgQ4jRU3G2xNLblDMeUSOQ3OZ9bLfA+da/b1WP84sR03M51qbmATFHOc3441SDr/a
	0C+8Ym4ckfocTlv57F9fWkJqAptro1WCAXrHy4eLTGZByQIZz9vmC+On6zmC+8/5APkz55fuVJu6B
	WVqEFeAor/wvaI8J4cZRNmAze6vZGOqmHr6CyT6USGZqZt51pKlBONLOkAhrtGljvXGXIy6CNPxUy
	3LbRwoSLWUfV2XQt2bkrjIOZkLeoE/NXLCgApdgtspQXEpo3tl6gqGJXNHsLPv2Vghx7rO0p6D7ut
	w3Kz3cxxkHm+kr9+1e2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYj7K-0000000BQKI-3xRs;
	Wed, 02 Dec 2026 12:07:22 +0000
Received: from mail-westcentralusazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c112::7] helo=CY3PR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYj7H-0000000BQHk-3lNU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:07:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wj2GLH+fZzyPCOM2QJoI4q4WrhIhmK0Ls1u7uOxuqJhpxSYBFO6SHj/5wu9snW7EfNlqdcfAJM9Fin9YsCIhb/qwumyCW7ghpOu0PZwTtm7nXdC/rk4WsgHPOgOlfBLAGfYS6UZq+AcbGtEoKEWAyfztHSmgHa1hzOocc1jX1ykHzu3JqcAFPOJ8kPQIEVSyx7VzYAodIDpgbSs3hhL0+qT7UjRlllqKuJYnLvTy+osKNhaElxgKJNwYLk5M7x0phpAEyB0gryh0ANvJPUqlpCJ7D7X2MCHDvK2XLk7K7dGKeUC5oNx8Aj/d89iwt50Ik7jUFfCj1KFC9u6nbH0tZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RLIOEyTU3P9fsNe92DW/Vsj/ERZ/hgOx/iwyBP/8f7I=;
 b=BAIk7h5lJizn0JzcvwPZ4SmDcpUocWshZ1giRBzZIeoGcRPXpEs+j5ZZNn32lCQXn5Da1g90GD8s0ij8ZM44WKaKGTEwRuoE9j17twhlRJJc/D15sDVt9qUKGap1QwCnQ/oiJl6feKjzXXuFc2vWJHR5miymi3f7PEAGrsx4eCLsrBbEaywUGYh1GYvFh5g9FehnWYSWoEf14DRA14XTrv22AZs54rDDo/Hb63FIuPSCXE2kJui3LBA+rGhp0tK08JSnERX1KtI9LeP5L6/j8Z7oUwjP+Aq+nYhzljJIe3oeTE1zFCx7bulb78MiAd30DKLmtsvXQNk97/94Wnbesg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RLIOEyTU3P9fsNe92DW/Vsj/ERZ/hgOx/iwyBP/8f7I=;
 b=oPY/JKmzDkd5G0li6/qSRf2Cyyesc12YKWHsrdzEBRhqQAZnLX3yquh1R+T3dQF+osppi7j4uAZnrlXX0HtsFJtyb7pRR4/p6lmLA5mFAia4UNDB+TJ+rQ0kmMuPtzqqxVoo6H4Z25LMH8S9GD01NkDd8se0TUSTlit0tlq0ghY=
Received: from IA1P220CA0040.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:462::10)
 by PH8PR12MB7025.namprd12.prod.outlook.com (2603:10b6:510:1bc::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:07:04 +0000
Received: from IA0PEPF00000038.namprd03.prod.outlook.com
 (2603:10b6:208:462:cafe::44) by IA1P220CA0040.outlook.office365.com
 (2603:10b6:208:462::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 12:07:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 IA0PEPF00000038.mail.protection.outlook.com (10.167.249.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 12:07:01 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:06:52 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 06:06:51 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 06:06:47 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Wed, 2 Dec 2026 17:35:53 +0530
Subject: [PATCH v6 1/4] dt-bindings: dma: xlnx,zynqmp-dma: Require resets
 for Versal Gen2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-v_6_reset_series-v6-1-935f9338ea1e@amd.com>
References: <20261202-v_6_reset_series-v6-0-935f9338ea1e@amd.com>
In-Reply-To: <20261202-v_6_reset_series-v6-0-935f9338ea1e@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796213202; l=2406;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=6YHYi3fTn/ZzM2g/VOrTi5P1nFs5LQUp4qnElOuOz/U=;
 b=bUkCo81tlrJsMyxodzhtSJ3Plc/Da/jOV9h0Z9WdC0z+gHjmLxFVUOJ+/g780/gXix00e+reF
 yMc+YaE60GxD54fDwfgLF1gtoGjUY4lWM/J6Yf/kDc2nV/fKKMjPSa6
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000038:EE_|PH8PR12MB7025:EE_
X-MS-Office365-Filtering-Correlation-Id: 806e22c7-9fb7-4083-c2cb-08df506cc60f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261022075727099003|261102123227099003|261021123027099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: jNIqayKgrP8+3seu/ZWwxihGPokVXswcDOvV5lmFXOl6xF1YTqar6kD0zcg+96sAGdagJHl/rHwoVjOQZzkHHimQXRGci0JfBjjrh9AAPv2qM5z1/cnu5hqTqhcReDgrKHac7vGgEuMrpVZgfPUrh4MNLvxHrGqpLJS07rN+dUr9oZ/LEc0muIWMmPYQnsd2nGW//KUJOTBHuFXdySPy3QvjS2sV6W2DsBksoeZPh9lQOGI3hZeIehNZu7nVE21GfC6Lsugzs0Q1inu4x3LiHyWhhNKv7KMBIkn0W8sGjDdss+v+eDXPTrc4tqypSqsUtgQBP6URbbCfpW1qqd8WDL+39HG6KdIHtIbDXoJrDJRbC7Yol0GH3s35eZfcSktGtRGgKh6tPo+v23DvoG9SgXilSlKugVn4k0P9ZPxKrtK8oOUKIzunDspLv6gQvbROqFXa/TUASAEiEn2Ndft/y/lO4kMWu121v+nUnyVcXYXpKuV6H64PIf0DC3WET0XI5X51OXiSJiqw2sgsagQ+sEcqKAkWJiEUiVbh95NAvtNj6Ax8LJrOZjp/g6txe8x03Yi0aWZ6zmuxCPGmmKtm5tCpmkUMnBNQOeBAMVxrgu948054UIVubriukx+8YEJj4AU22vXwY9grIL5+7N250A4PPUlwuuSzCi0pJK2ujb73tL5Vgu0d/PJAD1niWfLjll/eO1zJLjYmqEbSHod1OA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261022075727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: V6yMaVtQJaYIMycFneuHCbgFn85EQL44XN7w/ManEhwGPFFkswTbXs8VSUDIgzTYj2CqRb6vaKOaQt4vVyJCJZjZ+LXn2SCYWhzadYWCJO8cW7FopvNiHSNdpvgQNvHTQjPdONL9riw/oGnI67Af/xvzeHiUefz6GqmsSY6fNB+o2neuBnNzc12LzWE66VAieD/ZIwKz5lOQ106LQM/t2IShl2aL5i6kGZP+ruWkaJGtdGs7SpCh/96Ptxrvo6msYPds87RClWN8dGD9RKJNfq78aSFgh6MpqNUKCo2UM5eCR0A9h1aflgZNiRw5BoqlJzNWdZTWPVKThcD1HUgPv0OaTn6ToTTlF8CWOaJX09/leojDp53ce0UaNm3CE0xW1i/e7XIgHagFzy1e7eTz54tzPAzo9xNlU4lAb2jhbIIOJo5gJjdcjdNi4+RCjUCg
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:07:01.9071
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 806e22c7-9fb7-4083-c2cb-08df506cc60f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000038.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_040719_946409_B375BB46 
X-CRM114-Status: GOOD (  13.60  )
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

Require the per-channel resets property for Versal Gen2
DMA devices, which expose dedicated reset lines.

Making resets required for Versal Gen2 results in an ABI break, but this
is unavoidable. While the driver works in many scenarios when no other
firmware has used the DMA prior to Linux boot, there is no guarantee the
channel is left in a clean state. In observed error scenarios, a reset is
necessary before Linux can reconfigure the IP after previous use by other
firmware components. Due to configuration differences or the DMA being
left in a bad state, DMA functionality fails when sequential software
components use the channel (e.g., firmware before Linux boot). The channel
can only be cleanly re-configured after a per-channel reset, making it
essential. This ABI break is only applied to Versal Gen2 and where the
per-channel reset capability is available.

Fixes: 36545c6a68b8 ("dt-bindings: dmaengine: zynqmp_dma: Add a new compatible string")
Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 .../bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml    | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml b/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml
index 2da86037ad79..59dec441307e 100644
--- a/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml
+++ b/Documentation/devicetree/bindings/dma/xilinx/xlnx,zynqmp-dma-1.0.yaml
@@ -16,9 +16,6 @@ maintainers:
   - Harini Katakam <harini.katakam@amd.com>
   - Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
 
-allOf:
-  - $ref: ../dma-controller.yaml#
-
 properties:
   "#dma-cells":
     const: 1
@@ -59,6 +56,9 @@ properties:
   power-domains:
     maxItems: 1
 
+  resets:
+    maxItems: 1
+
   dma-coherent: true
 
 required:
@@ -70,6 +70,21 @@ required:
   - clock-names
   - xlnx,bus-width
 
+allOf:
+  - $ref: ../dma-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - amd,versal2-dma-1.0
+    then:
+      required:
+        - resets
+    else:
+      properties:
+        resets: false
+
 additionalProperties: false
 
 examples:

-- 
2.43.7


