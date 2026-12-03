Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF208606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 07:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zdMhbsaE;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bjyW8LsE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RLIOEyTU3P9fsNe92DW/Vsj/ERZ/hgOx/iwyBP/8f7I=; b=zdMhbsaEuA91az
	kbOqHFaQLyaXdRxsedZDb3k9IbBko7O6Bk1nswXSuO6aGCNzVuDh8BbE9OvKPxi05QIpU7asHJkEO
	d9NKa9oUk3ZcBvYnTgKEOhO0bvrOtDeICMPtYXyzjmr+rjrnULdwIqj1GM9ngER+2ItprcVM0NoN0
	eCzEY6Cy2yoibL6nQcxsmE097NvMYSB2kvjR2M2eNookk5uTTnULIetECpxP0V5AQIrkNKorwaX0U
	SQAEOeEQ5GZsexG9GcCqsgvCoB2n8xIe5A38zOaTMZHbZ4s/dBbzQ13eNPmWZ6laceJsoGWPnm4qF
	i/nJEU+QpusfWesRZ4Cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1Pw-0000000Dla6-0lTx;
	Thu, 03 Dec 2026 07:39:48 +0000
Received: from mail-westusazlp170120002.outbound.protection.outlook.com ([2a01:111:f403:c001::2] helo=SJ2PR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1Ps-0000000DlYC-1Ui3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 07:39:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xC4kx/u1UFctMo8rRH0ACJI88mqa4Dd0BLWwWqRjVJ4RmGLYHHJv4aukG1HmJl6Q1Bt/4Hx1GIaxw8RGLFCr86Z1gXAXKayXiWwYemxgxqraMKC+ibWFYNZP65VyvjkDVCg0mDIyM/Yrc+2iKNzjho9JakVEEDqPcFtY9mDdhjm79WPUI2pMtnCiqjLqpU4C5epEDOYwjgBVEfJ5kUIJN8soOvwzo+T4GnHk+5mFqW3OKxjBt1+JB+RQSYU8wVUtWJZrhoTOToViA305zFRxTM7wcF2PfWwfJDsQWVLusQ5+qwRLGidiFJc44HSr4pHqqVo+0SjYjTL914a8vkJlUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RLIOEyTU3P9fsNe92DW/Vsj/ERZ/hgOx/iwyBP/8f7I=;
 b=NCLp0wyVWn55+7Y5Cr+9RWLyAYWz2hW4D4dAvRj7H2QGHmXzVZMkMSy22FrSitmdSoZsx93N7uddR+c20bDaHr2k2ERoN9R00uWA5H2nmpTTXmDfe06JbQ6dQEdXXt6nTTGqKK0xdGo0dNbtXqWFSkm1En+SXON1q2fUwhlP4CbUFa0uy85isoLDuJz7BsINtHvTuzhfyAFRY8/0GHDO6Xg0HLzN1aOUaIfDvfOrvrb35QBlbE0C6JdCtjq9uDv7TJWQ1UXnQ0sw1KiUjFu+Jf1Hric/x7lTgOnfTJSTASxwbdYfh3RtoEjizv0q0ZS/YHewq9JTQgjp4zqYFH3hPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RLIOEyTU3P9fsNe92DW/Vsj/ERZ/hgOx/iwyBP/8f7I=;
 b=bjyW8LsEHQBDElBBm2yDc4Ea7uiBFvHpxxbMuE9Sue9ZrOseAwD6+0byZ0UodT2QbbJdgrOv0B6c1C3v2/ZXLfhD+uVRLdiGdegOvhmmC6O0C0ixhvgLYQQzywvKszl9FtZRZCb8FXNh2Ok8J3S04R9cY/vdMQCusmExIsuwrns=
Received: from BN9P223CA0027.NAMP223.PROD.OUTLOOK.COM (2603:10b6:408:10b::32)
 by MW6PR12MB8757.namprd12.prod.outlook.com (2603:10b6:303:239::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 07:39:35 +0000
Received: from LV8PEPF0000006A.namprd03.prod.outlook.com
 (2603:10b6:408:10b:cafe::16) by BN9P223CA0027.outlook.office365.com
 (2603:10b6:408:10b::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 07:39:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 LV8PEPF0000006A.mail.protection.outlook.com (10.167.248.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 07:39:35 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 01:39:34 -0600
Received: from xhdnaggolla50x.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 01:39:30 -0600
From: Golla Nagendra <nagendra.golla@amd.com>
Date: Thu, 3 Dec 2026 13:09:21 +0530
Subject: [PATCH v7 1/3] dt-bindings: dma: xlnx,zynqmp-dma: Require resets
 for Versal Gen2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261203-v7_reser_series_adma-v7-1-ed9378a63f70@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796283565; l=2406;
 i=nagendra.golla@amd.com; s=20261008; h=from:subject:message-id;
 bh=6YHYi3fTn/ZzM2g/VOrTi5P1nFs5LQUp4qnElOuOz/U=;
 b=sshySGggBGqesNIHodDGTGU7EGXTXC7+akkB72ghiBObXrodohACItLWlSiXqFoCi9ivpK271
 1PRcKSrOpeACtId4U2sjHJD3wovgSJQ2+FnCHlxviFgr+cR3ufODjdN
X-Developer-Key: i=nagendra.golla@amd.com; a=ed25519;
 pk=pCRGj/0mb0C3aDMpVVZeyBqOIQZUKGJjCKL4QZTu7nQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000006A:EE_|MW6PR12MB8757:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e948bb7-ede2-4c61-d8b5-08df511093d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|376014|7416014|23010399003|82310400026|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info: M9dNqF36nNZ/rcbcoHrHgz1DqQJuYaH4pb58t9FhpelXnB6GimT6zD9+Xc0HT9x7zyl7NmYfcgKAik7Q013u1PZj8X3r3cWntjAYD3/iPGmAtQ7PQl7thiPUtcb54XY1CsVdQHLCXeHqz9S4ODtHKoq2Sv6jQoCVYVj+5qwVO8hqI4FQEwtWfrhrhulmJ+Yq7uNYqlazLd79uusydqPhilHEGMCrnU4ujFGqhSK4tqslMlwKy+uU+5XcbS7FsLRS+n43VMiKOs6ljLxFJwdSGp1RvgfiFX/u+YaSzaCGjgJN1C0vHb2PowFHL8uBJ1j+Vucbeul8hK5eZlsp2Ojpp8jywG9U6vgbanJ+gtFI8rdjXeC89bq35V+4fHjsIzYhF12iz8l5UXZjoX9vfM2F6vKVluQhFnsbIGTg54hIlRsatX1UonwAAmRJvhbcK1Z3V3VS9JU723LoA3Aq+qqClY/uEkSqqBjQytKlzwdq189g9CZcAZIKFAIHV12tqKoXaNLi80gy+dm7d+XjKOTrgcNQiHtbG3qtgy9xrkIYqw0UuHH2aNC10T+g5QmHZNmdNr3pUuxkl39TBTSlq85Xg6N/2Wez9eAy7ZtylwPJMoIazhEbgHoemCepAPiVayQZhiHSd06+8Pur/mEkp2R/Nthx8HhcaFG24ps6v241z7QCHgiKfmfcP6TqKwKqZOc6HRQoqDffoRXKsaDthTj7/Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(7416014)(23010399003)(82310400026)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ns4NPH/wxbAQGBW5BESYCOnkinMhX8iD+j/8J36QBxmjeBjbxxT/aPXtOzlkuOo1eWii4zVWbusHh8H8hotmaTHIiRiXNDIQNr8b+Lxl3SCjktsXPyrmLtFMqua2b6sZaZO5jLtYNNo6V5zf6igTS6GbMjHoR8NjkUm7hQ8WZKE5Z1Azgym5i5BAz0eEGpOKoel2iDWLEgekYkw496NrtZnKRMI5AcGrg/s0ocM8gopMvXitllq07XOwPs4Pp+6alovipMeb3MjdcXjpzjzOh8d6y1iXa9fhc+Ep0raqlkFNd3cc4kbnBkeMrFwWLkrKpt/ckTepcW2TQ6EkJAigsKp8nwXoW1Mu5aKfu0IWeUsxh4ebejj71AH75lacdXbozOfo0WC+4XfC0uJfdy44ro788SKXLRFV7OkjVEiHD0YfjpmzCKVAtYHXAk4+Hsqm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:39:35.1319
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e948bb7-ede2-4c61-d8b5-08df511093d9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000006A.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8757
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_233944_398221_8325281E 
X-CRM114-Status: GOOD (  13.07  )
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


