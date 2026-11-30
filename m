Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3C4606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 07:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MqlJjeLg;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RCZVz6FQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NV387yywZxJfwnPiD0pVTWa3xhMWk60/q+K5gJwEUt4=; b=MqlJjeLgKh086IoyrE3pi8eAGC
	4UfRRhJnmybda1KH23Fl3GYaTh1kBYZGQ42lp0m//p+4T8iUfgj+9XN1g2veEc/tScANa337nkjLR
	Js58zIopZajwBcTQ9OXYH3Q7mBvAvyrgM3HFkkMM/ZqeggfBQ0U3M84eSa23Wmf56B0r/z/jtR1na
	O7lUFKN9iaNBIWBEjOqicqMDo096KfSlHVbbGVWE37d9N6pS43JvxgKCI5iBiuijwh+T30rstlcEK
	fxUXh0hO2GPCFOwcXfgPMdTe837wHFjoYa9O1ycINJwnr8XhutJH7hWhZXVFkAfkHipD3RiOxKnXG
	tcoGRILg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvXj-00000003W9u-13rm;
	Mon, 30 Nov 2026 07:11:19 +0000
Received: from mail-westusazlp170120002.outbound.protection.outlook.com ([2a01:111:f403:c001::2] helo=SJ2PR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvXR-00000003W5O-1KGS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 07:11:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jhxzUnLPBvCPh992DPYP+N6+SehfTGqfIq7wTxx9bZBbFudumUzRQcdo5uCsa8IZOWRzfGeZVD1p5mQQN75kgvmIPwb+stugfTwVT/IMGgjpM7jMU2W/1CfPLX1uiCI/uQt4cRl55qC/FfCaYqfxOv6MKSJWDXloPH6Tk2cL7P6lbpJYVsk3Rdeq1MsqHox8Xwm4VWq/BZuwAuBfom85Qw9PVkksqdrcsXpKQJfCrj07zKo5MdHtC7/2WlPKppdA8MvEp4KSnSFnqteXTuSqBe9wVSVQKDNa0pZfT9aN8H4eAfKQn0lUmoQBfgewlvqsJXzOy6Ui6EQ/r2Nsn8/SpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NV387yywZxJfwnPiD0pVTWa3xhMWk60/q+K5gJwEUt4=;
 b=hQEVX/H0/EqzXdmhORds0jZafgORKrx1QwCbcrNSAG2a0l3g3eY3vP2HAE38VimmVTQ0cwOhI9JQPwUN998t88w0kXw7ARi/OGqZwt+RVbK6/8xAxS71AVQKCNBdg+zyF+wqM9hkrq9vJEM680TbxiIJP4gP5Kat7uUh9ny4dpjeYSfdLcr9icIZ5F358Y2o+j1lG8KwRMGNv5x9w06QiTMDpX3qPFcUuWJa03AL9vsDvLRazm0YC6d9cxpBob0bpHnD5CcI/n9PiSS0h5eO4l5HIgk0DLJWMQ4nIuXrb+cDtit7QfLgaZd1YaE+kaCQ0ZG4dCkEowjiFjGl8pY3FA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NV387yywZxJfwnPiD0pVTWa3xhMWk60/q+K5gJwEUt4=;
 b=RCZVz6FQ5BmLtnzcaLm9h9ce1yZQc5WmUVRC/agp88kh120fWrITktxWLr4BN/TDfeUHTU8+q3M8WXer74VhcAN77+Z+6x3Mpm6VxWa3KTVPExBNROOVw4xkiAczUlwpIu6H0YAnPcoBFE2WML6t35QrtcBL5rG3xWLkw0IXYlg=
Received: from DS1P222CA0011.NAMP222.PROD.OUTLOOK.COM (2603:10b6:8:454::11) by
 CYXPR12MB9277.namprd12.prod.outlook.com (2603:10b6:930:d8::19) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.10; Mon, 30 Nov 2026 07:10:55 +0000
Received: from DS8PEPF000000E0.namprd05.prod.outlook.com
 (2603:10b6:8:454:cafe::4d) by DS1P222CA0011.outlook.office365.com
 (2603:10b6:8:454::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 07:10:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS8PEPF000000E0.mail.protection.outlook.com (10.167.23.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 07:10:54 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:10:46 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:10:45 -0600
Received: from xhdrdevl202.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 01:10:41 -0600
From: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Michal Simek
	<michal.simek@amd.com>
CC: <linux-sound@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<naveen.gaddipati@amd.com>, <git@amd.com>, Dhanunjanrao Katta
	<katta.dhanunjanrao@amd.com>
Subject: [PATCH v2 3/6] ASoC: dt-bindings: xlnx,audio-formatter: add xlnx,addrwidth
Date: Mon, 30 Nov 2026 12:40:17 +0530
Message-ID: <20261130071020.2144873-4-katta.dhanunjanrao@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
References: <20261125114839.3642735-1-katta.dhanunjanrao@amd.com>
 <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E0:EE_|CYXPR12MB9277:EE_
X-MS-Office365-Filtering-Correlation-Id: f7b0694f-38fa-4ced-6607-08df4eb1131e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|7416014|82310400026|36860700016|1800799024|11063799006|6133799003|4143699003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261022075727099003|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: nZAz4lMGe1U/EKZRDZAI1axdH0Gmve5TLK5SBrNF7SX6r/x7IFFXUSvZOLCf46EXhrR8P/AAKUfyYK4CsPZeooWhUfqRAKwIr6epNozF43yKey2butxvsEI08tyl+capCgAKfQIMtdSBjrYYAP/j0lei/bEzCktDWfe6DsUoM4YPFUJC7N0v+99oi4xbhNauKCKawYI7E1IZ0Lxs/ARo6SA58jUDmcxl+F1LmSJ27ttQBE4dNoC4sUk0QJTGBbsyyGIcC5CrHVNg4NPVwzFqYOuqderWyqEEvKcaqzgtE6CpkMIVCtdSUCUoMuwURXOxD6nXBcYRammAks6ubh0TfmmDCfSIeMqWtc1FokMbqQQlqRStx12TWxkbwtqnHuo8yMh5L16wsBRhzT9xbKlPKteYVYYyDOCUOyDGeK8hA2ywCtwKRanrchGsfQew5ez0qIaHojSAv0bnnZ1qOYkDgZPrv6lEvOa6kzr/NH/GOcQELPHaCBFEjYqGJ/hZoEB3z1wpCK9Puu+BmYmdy8ErUjhS2AWIEmdYzJrNVG4yr9lBG3WNvjvzyt9+QMhwC/dtILhoa921OypX2EscJ+BrQZ1/bCWzQlqA4ko9rglBzH6djZVnFg2+UgkfNvJupjnh6eQ3zANMdGukznBKcsxeqjuBhTXXNLpo8SU8z09fxLGqoM9BX42BI+GtKXeaZ2EY8VmUtToPtkO8XZIu7k2ckw==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(82310400026)(36860700016)(1800799024)(11063799006)(6133799003)(4143699003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 23VSh4Iea2ropWfrShoaRaPPW3nEYUVly229T5VG2N+jXLZzS6SkQLDzfB25ao/17IZmWxIXBGIh5cRpvoEefxsN3okmQOLfnbcOi237QlS0DdoFxYqyWc+XVTO3FnZNR33UMGhN8dVub36Uv6alwltEI4D4MwK9kM/dy4FsipJl/msyP38disAhuC9hNZZMzSVsq8SVDoE6xvb7LTx9JVh4/SdLrWVLJ9p8GA8vvYs8rfAg0YfzCqBoN0L/FXMvsW2B77kMGz8FYLhWGbv+98nYGPlRmKc67BXeB8ae1SWyNIOlTdcHcJmE7W5wJH1cS2t2blbH58eOv2zFtjO+px+OlFKzIqu1R4c6NeLp8cuZ0+hAd2VGZEMwCRCSlh7OwwfG0T8b9OmxKJpUPu8+8F195xRnfl3Wd+yuJ627xphAEPxgMJy9Yb/CUFg+YIkZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:10:54.6205
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f7b0694f-38fa-4ced-6607-08df4eb1131e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS8PEPF000000E0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9277
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_231101_363688_33CB9C3E 
X-CRM114-Status: GOOD (  12.23  )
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

The width of the AXI4 master address bus is a build time option of the
IP and the core configuration register does not report it, so a driver
cannot work it out at runtime. Describe it the way the Xilinx DMA
bindings already do and default it to 32, so that device trees written
before this property existed keep the addressing they have today.

Signed-off-by: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
---
 .../devicetree/bindings/sound/xlnx,audio-formatter.yaml    | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml b/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
index 4e9ded5c12ef..017cb2557321 100644
--- a/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
+++ b/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
@@ -49,6 +49,12 @@ properties:
       - description: AXI4-Stream clock of the MM2S data mover
       - description: AXI4-Stream clock of the S2MM data mover
 
+  xlnx,addrwidth:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [32, 64]
+    default: 32
+    description: Width of the AXI4 master address bus in bits.
+
 required:
   - compatible
   - reg
@@ -73,5 +79,6 @@ examples:
       clock-names = "s_axi_lite_aclk", "aud_mclk",
                     "m_axis_mm2s_aclk", "s_axis_s2mm_aclk";
       clocks = <&clk 71>, <&clk_wiz_1 0>, <&clk 72>, <&clk 73>;
+      xlnx,addrwidth = <64>;
     };
 ...
-- 
2.34.1


