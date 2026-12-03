Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1998F606A691
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fjjOJw0z;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=v785N79H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q1rerPWi00pC2tn6L4VIbOCmgM1MoF+jBXxF0aW7iRw=; b=fjjOJw0z1tbYHXoo4YmEiKPK57
	PJ9Rk7brXdSTmCC2hxRZ/wTjgyBDfq+FQ9TTDzbc9voy8wGM+pY9O+eFXn5A7EWJ0d0vLtLwsiiQR
	ag+sAW13lV4JYijv8Y6NawyCt21YQJKrq9vLhet2yKkOmgSpeTdmfvbPbMfyABrIwOWuTjmPho1cU
	ffj38DQQDkw7KkGgL5wsU/sxK8TM6gadnIsojujHIrD3q9x20tC/1s4HW5XNIZtMqfYaoUZGK3utY
	8eKA5ZUzdiZvmsPWnfaCSSG8SlA5ZglObYxQikeYjAEzfliZJEV5aU7VXLdm2j7Vwfk5WQAUrpCh9
	DjhpeHsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZB41-0000000FWo5-1q6Y;
	Thu, 03 Dec 2026 17:57:49 +0000
Received: from mail-eastus2azon11010019.outbound.protection.outlook.com ([52.101.56.19] helo=BN1PR04CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZB3t-0000000FWjX-3y9o
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:57:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qZDPK6iodb/B0b9IHWVKqgj1ngnScYa51DU6rmx2DsmrILCnr+qdqmH1kjMqXC0ql1VQAUK/+hGsKViRMWzi24krR4Iac/q3KV+aTrM4i8jlGfUnwrKbTBJR+3KLcbwYuBPj2rQ8n+Oq/g7kLhimK0jcN/vOIivaIqWZTmQiHHVqDuvQ6BRKapN/ksaM51IOeZvtttyPTLYSYc8R02T4kqkQSj4+F6zeOaAkiOJ7RfzkAT6DQSxhU/1QgrWGVtU81iGL41qoO6ssk5cH+yCsYZVGb9l/xiKW9LvRiVrQs5Y/TDQVSUGQ4Cktb891d1cs0f4a2KxPgtPeG94oQZXH0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q1rerPWi00pC2tn6L4VIbOCmgM1MoF+jBXxF0aW7iRw=;
 b=CxBfdd+M6K4RwiL76YHRijjvTXzqCQ6QvPaNRd7F+pJoNmS8bZWdXoNVJPWF/FC1N44x4+PnM6SNqXMlfbsPqJY8HFlsxahOXbM9V4gFww+qVEPQX0NdygelRRwKIXCnolD8jR9Ec69aZkdNnTU84JFNQBLVOAJ1McI7uaNnfgq0KaVvoefLEFtQLJW5DRdH3QcTo0w3Mcffam2+wkVoMZRXRJcjSdBMPah3BL6jKDj0uhBzAWXFlHFa1x1DnWopwzVPANpUbgwrytcWwGR9/bxlZb+0dyBDtsuyhLr+5UWuzHBTVq/LiWf5YmOzkp5dZkmhHMD1ksfLPbcoGz+iYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q1rerPWi00pC2tn6L4VIbOCmgM1MoF+jBXxF0aW7iRw=;
 b=v785N79H0UGuALa7IiCSdu3Qq3ezviEZAAruXhHJepMB5phwOXZed6oiU2rHl9p7H6nUQF/S4wd/laJNes188wp8BziteYxlG4tykNJF53P1Vg003FubnZHG3F+LOPcldqNp9zT+hOmmNGyk2OHNX7Hn2zRXj3e3nk+1D2bQMeg=
Received: from CH2PR12CA0016.namprd12.prod.outlook.com (2603:10b6:610:57::26)
 by SJ5PPF0170DF9F2.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::985) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.615.8; Thu, 3 Dec 2026
 17:57:36 +0000
Received: from CH01EPF000BE94D.namprd02.prod.outlook.com
 (2603:10b6:610:57:cafe::88) by CH2PR12CA0016.outlook.office365.com
 (2603:10b6:610:57::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.9 via Frontend Transport; Thu, 3
 Dec 2026 17:57:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE94D.mail.protection.outlook.com (10.167.244.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:57:36 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 11:57:35 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 11:57:35 -0600
Received: from xsjblevinsk51.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 11:57:34 -0600
From: Ben Levinsky <ben.levinsky@amd.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>, Bjorn Andersson
	<andersson@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
CC: <michal.simek@amd.com>, <tanmay.shah@amd.com>, <ben.levinsky@amd.com>,
	<linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v4 3/4] dt-bindings: remoteproc: Add RPMsg resources to AMD BRAM rproc
Date: Thu, 3 Dec 2026 09:57:30 -0800
Message-ID: <20261203175731.661503-4-ben.levinsky@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203175731.661503-1-ben.levinsky@amd.com>
References: <20261203175731.661503-1-ben.levinsky@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94D:EE_|SJ5PPF0170DF9F2:EE_
X-MS-Office365-Filtering-Correlation-Id: 199bd1bf-a63d-4519-282d-08df5166e9e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|7416014|23010399003|376014|1800799024|82310400026|261026121527099003|56012099006|261022105027099003|261102123227099003|261021121427099003|11063799006|261021135927099003|261028144727099003|261026140227099003|261009223027099003|22082099003|18002099003|10067099003;
X-Microsoft-Antispam-Message-Info: WeiUiDgqDpsN30u8GGHTD58AihBur5TEFl2ByttsPTbQJOW5TnXxJWtW4N2N9yn2Y+csfyxQo2NRj7JM44X8Q7sO4xlqOmW4aFd7qg6yQSZHf0c6inWQvwRZvYQ8wAgCL0dgDDtUdan1biFx7E60lRXQagOz1qaH79lHSMhCnvLSpwhCRnfj0hnPkWYjPtewo7uY0TnEylCcj7QNZYYv7lCz0GQKKUQ7KSv2vJ3LgemPaPphcqqeGymI9znJdvAlAY7PHiaphIOdTEjsP989FIfxP7GXp9tyDUAjvmXp6Ef+/ByCs3U7wq2iAg2FvFgIZJPxMiG8OvJu1Pj8THijva8pTGP/L+S/gGgIukSh1SVaae2/nJNDgSVb/nD8r6XOxb2vQ2RMhQVD0abybHedsE0Vf5wxRDxXD1uinP52OZYecA9YsWO7Dap92V25AANw1rbxw+Ns0MPnhm/wR4XfdpqaYbObp5dw3YI3uNBK7PJBfoXr7kN9DL94EYuFYJPatOXqdbaRjr4WnmPHL92NZzFu6eRazw3ZWOqFQRN5vz58sBzo+n7+sKVZo+jAPy0R+/nO4ALyR0cfSXevdKgl1TpmZAEwID69vs5xY2Fyum14iUgMmeGqq+k/Hy4JXL8qPwgzQ1cbgMYf5LAuR63MYvEP2aY/ZpWz4Z2+Wnr7E/9ijxL6pXwV9hCRGRisonhggkUMdtoo/5AwAmtCUXipAg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(23010399003)(376014)(1800799024)(82310400026)(261026121527099003)(56012099006)(261022105027099003)(261102123227099003)(261021121427099003)(11063799006)(261021135927099003)(261028144727099003)(261026140227099003)(261009223027099003)(22082099003)(18002099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: obS5uD5OPcuMwgaIAx3SRwrkxgFTrcghussPg10F0EVpgBjl5oG5N6kXjegrVxQ/eWJAgmUbrpAccmaVSQhwX2ZJ5C7Quu/BJXjtMmVwBJtwfE457wra8w5P1F6+SfBkeOvs4hHYPNDH1M8tVhL8CAFJB/ZC+qQyVcGyhua8X1bQ8b/lxUB3OzQEWCUwQhsCEP/dccLU9LRkDi6OT7XjUAu/7ddhU9jQqrBFlupF264UfLk5DOAyuuBjzw8Q2z4ual9qNSJuianoRbuG4O8aO3Ps04Zv1xTEUL3OXbc/aJSXurkvQjjpU2ipagq4EkLKvgxFXBi101Vcgu+teTLSepULzf9a+FCDYVlTb2Y5IpDjVXFd9dRRV8KZ78nibUoNjDjt2o3Jm8yMnG5XO8hJPkLtNUeLZVpST+t3pb7+O5Qn1HYVbPlVH+41I5WjVlKW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:57:36.1967
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 199bd1bf-a63d-4519-282d-08df5166e9e5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE94D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0170DF9F2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_095741_982501_AFD03102 
X-CRM114-Status: UNSURE (   9.59  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


