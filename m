Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E919D606A6AA
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dFW/t2VF;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XQXTaDhT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q1rerPWi00pC2tn6L4VIbOCmgM1MoF+jBXxF0aW7iRw=; b=dFW/t2VF159yXpRb9asKvxYWYz
	RDoWn1ljWA7kUOAfURXHFK071qsMk8i50HKUWPlFPLQsyC6j1CxihzenZCnR5tfg8Jf7tWvGN3cC8
	yny7i8+DlkJL87mRo9C3tI/eE+0ApkQHLgWjhOeVCUkxmqN5WNhoKSUmve3F5JV+aqCsXH5/HXDqd
	eppg6d/tmCSwa2HFTwyZ67ev+uCLLzbGBMxmI7lWzXyz/+hgUGpKIFg5S63+fEz2j1LpR/rU4mRj/
	Xj6NHZXtNIfVtOV3IJMYb/Zbg/TfWoJaZRtjaho8ulrHNfKNMptN0COhMj2YAcIYA6OJ7ri09GxVe
	b8NbA0WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedQo-00000003VUq-1f9c;
	Fri, 18 Dec 2026 19:15:55 +0000
Received: from mail-northcentralusazon11012039.outbound.protection.outlook.com ([40.107.200.39] helo=CH5PR02CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedQh-00000003VT0-36Nc
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 19:15:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CEgywHZ2zckwSYR3KLUWglsMGWzuYo1pDXknH8Geeqpo/OGTJar8na8lnjjJ6vMC4KsHQFemt2OpaIz5NLrafOaMoSumN7bWumMGKZ3+s3/j0Wzj5ULWBxyG01f5PoqEU35N2K8fFiDl4krZh2PLXCCmaHInagjWB70Ee38jB3dlFwVivwbGb9utl711/wnD4hfMb+p63NMMMf3cdeAbSr7gTkoUu8+JSK3cxUyrrlGBLOjMDREHboZyYcrHqDp2Kn/osdh9sEC4mVRdw+ylcpdGV+BEBfH7mx9uRSiJDq0xlxJueUamLbqft9YQJByHqJpdsXhk+ng4Yk/jXfqF8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q1rerPWi00pC2tn6L4VIbOCmgM1MoF+jBXxF0aW7iRw=;
 b=RX2Hk6YS8sPNVN1WP5HEavYhLVS8oVT0z/CEY3KQ0Bl7knbNC/yMEGMv3mhOwPpyoueBH1Ey4NDP6D+JonUfvb+ujK6XjH4rgsJUHh/40uQS7gv8dYpA85qjC7FC+DjQfODYJoMpTI1iS7tHBPwJA871nha3B5oVevU7UpzdOMzIX5PeVwqy6EEAyAea1ihWTWrZ9M5FUPoNoWuKDUgKTthX0A4/2eD5PWcz39IMFhCR61Kt6uGUxrPFgkNCxr7hZs3myueJ8llyBeLr4j55CrWVVzE4CHKddXc/6ItxrBIefBqgbk1WhDum5IhXlo1zdmj/fxiK6fFnwRJDPrme6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q1rerPWi00pC2tn6L4VIbOCmgM1MoF+jBXxF0aW7iRw=;
 b=XQXTaDhTXykKWvX55EQUgJDurTHIY7mkBGm68r6dijzXleTSS5KVQ7AwJrt19hPBlG68vaj+TiHa4OHHhjYPtFP/fjnYxsL7/ymS4KP2b9z/HiKdCW6w5Ol1nZ6a/EIQqiyOvGwwXrKjk42JmedUgLWqSok4oPWqS7DIpXPiFwk=
Received: from PH8PR07CA0034.namprd07.prod.outlook.com (2603:10b6:510:2cf::15)
 by MW3PR12MB4492.namprd12.prod.outlook.com (2603:10b6:303:57::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 19:15:42 +0000
Received: from PH1PEPF00062F27.namprd02.prod.outlook.com
 (2603:10b6:510:2cf:cafe::71) by PH8PR07CA0034.outlook.office365.com
 (2603:10b6:510:2cf::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 19:15:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH1PEPF00062F27.mail.protection.outlook.com (10.167.243.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 19:15:41 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 13:15:40 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 11:15:40 -0800
Received: from xsjblevinsk51.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 13:15:39 -0600
From: Ben Levinsky <ben.levinsky@amd.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>, Bjorn Andersson
	<andersson@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, <michal.simek@amd.com>,
	<ben.levinsky@amd.com>, <tanmay.shah@amd.com>,
	<linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v5 1/2] dt-bindings: remoteproc: Add RPMsg resources to AMD BRAM rproc
Date: Fri, 18 Dec 2026 11:15:32 -0800
Message-ID: <20261218191533.2655637-2-ben.levinsky@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218191533.2655637-1-ben.levinsky@amd.com>
References: <20261218191533.2655637-1-ben.levinsky@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F27:EE_|MW3PR12MB4492:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c3add7a-50b1-43d5-2d03-08df5d3b4ea2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021135927099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: NNAS0DTi9JIwsBFCd4zKsqBWplw19kE52peRldd5+kYL4dPa8ZRUXct8TM05M+W6tUeFBP84WpWELKelx62B+WXb4lw3JDzB32mxIqCAGPbDBgdKwLAArFHouCIka04gEmRKwwxbZ2FbWcIvuUQu5HzsU2c6BhKJ+sWVwljKvg5H7oYM60tNyvlVVRRhUOsAWgAchh9Ges23Mp3TblbQXpzQtRHfKtmjzppjALQDMNdt+PFf0mbE1ZeWxXIOKJl4y+y803WoKpEAeSlgdCYb9OGKRbCA3CMKSl36e/GuyX5kZt8MMrBFlSEQ8tgodIChbu/Wvahp+ZiwlXTQ1SdVx6G/VNUOI826cB6Md+jaABsBSugaYzyV9xNgr6xVtgSFsd/e0nvbhjcDl9lnasMtQrqr3jufZdI2uLAALFn1ZTvjX5OAdkrhjwg9c4bExk9OPRobgTVZ+IEfWGE1Yl0qOEHCFd4HMsZxzoM2dpdThKhqW35sSjQ0tLuXMqHcLac2j//wl1z6NVpQUoehPlPTLSozi61VogJlUtcwoAYqsE4gKJ6mHESvgAdJF8WeUqBWGc6JGAwa409tbBLDqWdMwlRg+MSlh6Y5Z+Nq3BBHgDrfDFEAZM4UfYQ8mKRjepWNR0MMgYKrLlWWnBXYzmRnHeryTyMzf/8+FUT34Qye7q7tlO813ruP8m5S+EDUX9Hy4FnqqdPLAIekC35BIGx05w==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AdNfjnIr43NcQWZVakiz663xGdCuoomi5Bo3QEhDQasLpQgCTR01RRFyvRrcElrOP/rzPUBz2N6RIjDGhzqQiV6tqOI3B4CxaQccyD7v003xFx0/aXDWYOqg0NYX3e3cyxH3jqTjDRhfERaCUXWL6/pNB51v7w4Ke5G0CGJQFJrnHcNyJdzKhd8HSGN+LxTFoaI7MAqbrekAZv/AZfVQlVqXEg+n8fbw3LhM4ilQNJzWWSS7W41GdjEeKodbL59RyBbpHn5/zKmKPKO7B/MFr4kAlbLUB1Q74h3Gw7WjFEa7muYmft0NMOsdusIJSvOgC0t57NIo5H87Nf5E0CkZrLMEP8xGfkOqk+UHwMW+dVAgTFZmOiN0GBdF9gGDDbJgGt2/Fln6CEsFUc8FXhVIy83x8t/bFh2+xyOCWmwLv5l3NsjWVj03yI6DC5GwTX7a
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:15:41.2482
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c3add7a-50b1-43d5-2d03-08df5d3b4ea2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F27.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4492
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_111547_778949_87CF6D5F 
X-CRM114-Status: UNSURE (   9.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add optional mailbox channels and reserved memory regions to support
RPMsg communication with the remote processor.  The memory regions hold
the vrings and the RPMsg buffer pool.

Signed-off-by: Ben Levinsky <ben.levinsky@amd.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/remoteproc/amd,bram-rproc.yaml   | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/amd,bram-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/amd,bram-rproc.yaml
index c0359f447ea8..462bd4be087d 100644
--- a/Documentation/devicetree/bindings/remoteproc/amd,bram-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/amd,bram-rproc.yaml
@@ -84,6 +84,23 @@ properties:
     description:
       GPIO specifier controlling the soft-core reset input.
 
+  mboxes:
+    maxItems: 2
+
+  mbox-names:
+    items:
+      - const: tx
+      - const: rx
+
+  memory-region:
+    maxItems: 3
+
+  memory-region-names:
+    items:
+      - const: vdev0vring0
+      - const: vdev0vring1
+      - const: vdev0buffer
+
 required:
   - compatible
   - reg
@@ -101,5 +118,9 @@ examples:
       clocks = <&pl_clk>;
       firmware-name = "firmware.elf";
       reset-gpios = <&gpio0 0 GPIO_ACTIVE_LOW>;
+      mboxes = <&mbv_mbox0 0>, <&mbv_mbox0 1>;
+      mbox-names = "tx", "rx";
+      memory-region = <&mbv_vring0>, <&mbv_vring1>, <&mbv_vdev0buffer>;
+      memory-region-names = "vdev0vring0", "vdev0vring1", "vdev0buffer";
     };
 ...
-- 
2.34.1


