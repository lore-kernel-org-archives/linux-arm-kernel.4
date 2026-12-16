Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53410606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=obrOECDf;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RHVYNw43
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KV5HdrhzQ2pTb8uAGP1wqsfYvg4jBKQuR51Z6sXxw7w=; b=obrOECDfKIP5MB
	dshsifY4vWoJrJ+gCtNCPCAXH0VDk+LLmUod3lcDzP1U9NY8DpbHEQFRgGx4D5KQKAsE6OPI8K/By
	n457LumJdVyc0tvOPSHwWbTvgaBZ+uL5KEtmbedW85DBNwY5MIR7kOmSp8TcjN6kPyuLM7orKzXjn
	NLRsKXq8rtlbKqRhkYdZjghPta0SAVUKm2c9AZ90c3ji/8LAXmbjfc/9dwEOkgUnbYFS3kbr2sDFS
	qIjFMb0uqsUY888bvT59KCVvWCxTv90D2+igK7tXxgNKWi+9V5mLUVAAaTmMd+0freyCnFKbmfTVS
	ddl/4O6AXtUulNhffR4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtLm-0000000EhL6-3Ia5;
	Wed, 16 Dec 2026 18:03:38 +0000
Received: from mail-southcentralusazlp170120001.outbound.protection.outlook.com ([2a01:111:f403:c10d::1] helo=SN4PR2101CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtLi-0000000EhJ2-296g
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:03:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I7Of08cYQazIwg6sREX9fAaCLP6rgiIMaUOV+ok09i/cNRaH4Fa6xHd+a1PtkneTZZzem8uRhdTyIU7qUZew932XhAa3cqEtxFUGQOhk189ol0w4br6xpMMj19Ikz8ZHLN78mngUnPB0shdCNoAFWCUVtwrxEwG2M4TDAr9cFxkkujlVk4k6ROC4jc//xxpAy+U2FuZUD/m/ydTJ+bV4Vbl2q8Iy3Qg4fVUbRf2Fpzu3EyldhJ8KrCQ54I3pXqk47hWKHpg7NcOzL7dBu7kLObB/R/u0qY6QiZ9hVFxawhgyIc7tR+2ZwbJc5lZ4DSUuQvHfhS0UuKzRiZo7KwcjvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KV5HdrhzQ2pTb8uAGP1wqsfYvg4jBKQuR51Z6sXxw7w=;
 b=bh9kaIO/YCHboAG5qfwvRzwUc1Dr8r8y9TOIXS5jCjhV3TenDjJE98uiOpqgN/BoM2fH0DQPmCvtjOneuiorvZ8D3aqhE5N9b/5a6WAN9FcYl4QkZm8uzOe7CNCUXw98dX3IvYS3Gj1e1XRe2sx2wsMJQnNXZc1Ls1u5lPrjCQyuHFk9WOoSY8M5J96EQForAdBwaXcpt62vDXqoZE6+B3cFWfr1tBiKlCShIchXXGaWmC3XBQGyfD5SkXqW8rFKmBZ/gvziIb/3akhoStn0CmiIncw01rKOiC5Hj2lsz77kx0+AN/ZlA+chcNblUUEANR3EgF8TT2pgmxn8NZHySg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KV5HdrhzQ2pTb8uAGP1wqsfYvg4jBKQuR51Z6sXxw7w=;
 b=RHVYNw43qIHCpPHBZGRiAEh33j67/YtahOB8F7D/YRzpCYeXeBMoOq7TGdEFyNOuXseiiBzBjR57eGhg+/Rijsm5FqeYdWB2BY+gUTatagu34JcHNcPfhZkNZlVlZKg7sXFMgS/W5o6YtEQOtiAnHyRqwzg3OySxnuxOQLdk5rM=
Received: from CYZPR14CA0018.namprd14.prod.outlook.com (2603:10b6:930:8f::28)
 by BL4PPF49B541AAA.namprd12.prod.outlook.com (2603:10b6:20f:fc04::46) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 18:03:28 +0000
Received: from CY4PEPF000392D6.namprd03.prod.outlook.com
 (2603:10b6:930:8f:cafe::6c) by CYZPR14CA0018.outlook.office365.com
 (2603:10b6:930:8f::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 18:03:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY4PEPF000392D6.mail.protection.outlook.com (10.167.247.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 18:03:27 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 12:02:35 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 10:01:40 -0800
Received: from xhdsneeli40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 12:01:35 -0600
From: Srinivas Neeli <srinivas.neeli@amd.com>
Date: Wed, 16 Dec 2026 23:30:59 +0530
Subject: [PATCH net-next v5 2/8] net: xilinx: tsn: add TSN endpoint wrapper
 driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261216-patches_v2_external-v5-2-94be9c41fec7@amd.com>
References: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
In-Reply-To: <20261216-patches_v2_external-v5-0-94be9c41fec7@amd.com>
To: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Richard Cochran <richardcochran@gmail.com>, "Michal
 Simek" <michal.simek@amd.com>, Sebastian Andrzej Siewior
	<bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, Eric Dumazet <edumazet@kernel.org>, "Eric
 Dumazet" <edumazet@kernel.org>
CC: <netdev@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-rt-devel@lists.linux.dev>, Srinivas Neeli <srinivas.neeli@amd.com>,
	<git@amd.com>, <neelisrinivas18@gmail.com>
X-Mailer: b4 0.16.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D6:EE_|BL4PPF49B541AAA:EE_
X-MS-Office365-Filtering-Correlation-Id: 719de241-a3c4-4c08-db36-08df5b9ee272
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|11063799006|56012099006|261009223027099003|6133799003|921020|18002099003|22082099003|261102123227099003|261021121427099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: aHbbGnkWhyRptIGfj4I50WPktdLMSHXcJXY4iiFFOYM0G0t3VNUTvDsVqp6+YPCwqLAhii94dxYqJNIX+5Ddn5UJUutTKxcB4ikmHT2SrZZ7DWOSQxJDx8BJfOAVQuYirloRcQ6NEcYBgy6zbDs/kwiPyCeOkXBDvlWX0Wp4YJXC+xzSK0haiYw7RAfCNHzrlpQRKbcavw6zzBvtWISNOlYqOZKYqK6BW2VmpUHxBOMJW62XxAwjT9pZnGOb42OezJazCp+OyT/CvFEsddlEmTefS5rtJF1t5KFtnduX01EcsUBqSnhyVteN/3swtWLJSmUnzazoB1HMoLjCYpFwnxUXsVQaFOWm0w4agPkflehp89HnElilPEICYQ2f9UuPquOCdqO5BYe2T6ved5h8dphYlrONG8PKqUxjsO+Ul5L6MF9qeshcIkaBnXkfJhcPMHGxD0N+4byxvNwU+RLdDu3uk6ETR/hnX3FLuM9Uu3sLHEqK6lTTgsRq5TvZBKp3sVio5UaA9nbHT3cWQBwWlWUec8STdBaC8Z8Ar6RVtK7wRRFh5wwVBr+7tbbFC5EwpBI00VwUzRKtJbwql0AJtAXG2A9DXngOZrLMPfraiN0pBL4PrLrq2nKm3ovf/mXbTMdqxtYyfZt5Y000UUQL6qozennNCFvMTRdjqEV6tDcCPuVpKlgeXM2YDxVIWblIY4Xd5sxWpujoQCOFOH7vzdoOaiDDpETWkw0u+N9voUyc9g/PpXRgbDvXxdi4XhjD
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(261009223027099003)(6133799003)(921020)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: rPQ9RSBBqqkor0Srh9canKsmIKd+VFdyvGesDGxR5HIpBsDq7GxNzOG3+seP6YeDymnaR3t8DffbbJMfU/KHqVLS2hOXLN7g9k92sQN0xhfmYRhcogs2Rwlg00VRnCyDjcpLo1nfldUaM1kXvUSFyGlu9MPwIMXlHeC/ECYoO5yVNFNP/TDJdqqniYCKpoka9W3kkiA1x57LQdJs9lh3jS+zEFdsFB1rcJYFN753uiCeMaq2KW4A6K69kn4ldJLQKN75LdSx6j+yUBGyEGxnIJoqOCmpXsTsaLMSxJk6I7pOl3Lam5JF7Vc3aZOSnRzK4KNdOp8wcXY1il7TZfe+4zSl8tu+SYMQLyBbGdRWxNlGUcQvFKJpmM3u4I8peJW3EVHLwRA8xy8iMP76qy7jRoNCDosYW80kQ14vb5uMmklq4lT5KplsH5xOoT+eAjMy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:03:27.1403
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 719de241-a3c4-4c08-db36-08df5b9ee272
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392D6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PPF49B541AAA
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_100334_558885_901934D8 
X-CRM114-Status: GOOD (  26.33  )
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TSN Endpoint Ethernet MAC IP groups several sub-nodes under one IP
node with a set of IP-wide clocks. Each sub-node needs its own driver,
and the shared clocks must be running before any of them probe.

Add a thin wrapper platform driver for the IP node. Enable the IP-wide
clocks from the device tree and bind each sub-node to its own driver.

Co-developed-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
Signed-off-by: Nagadheeraj Rottela <nagadheeraj.rottela@amd.com>
Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>

---
Changes in v5:
- Use devm_clk_bulk_get_enable() for the IP clocks instead of separate
  get, enable and devm cleanup steps.

Changes in v4:
- Drop the Kconfig reference to a companion DSA driver that is not in
  this series.

Changes in v2:
- Depend on OF_ADDRESS instead of OF && HAS_IOMEM.
- Point the Kconfig help text at the companion DSA driver, not a symbol that
  does not exist yet at this patch.
- Drop the mod_devicetable.h include, platform_device.h already pulls it in.
---
 MAINTAINERS                                       |  1 +
 drivers/net/ethernet/xilinx/Kconfig               |  1 +
 drivers/net/ethernet/xilinx/Makefile              |  1 +
 drivers/net/ethernet/xilinx/tsn/Kconfig           | 14 ++++
 drivers/net/ethernet/xilinx/tsn/Makefile          |  2 +
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_main.c | 90 +++++++++++++++++++++++
 6 files changed, 109 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6e71049322df..27f42178c12d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30748,6 +30748,7 @@ M:	Srinivas Neeli <srinivas.neeli@amd.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/net/xlnx,tsn-endpoint-ethernet-mac.yaml
+F:	drivers/net/ethernet/xilinx/tsn/
 
 XILINX UARTLITE SERIAL DRIVER
 M:	Peter Korsgaard <jacmet@sunsite.dk>
diff --git a/drivers/net/ethernet/xilinx/Kconfig b/drivers/net/ethernet/xilinx/Kconfig
index 7502214cc7d5..c6d704c8d3d4 100644
--- a/drivers/net/ethernet/xilinx/Kconfig
+++ b/drivers/net/ethernet/xilinx/Kconfig
@@ -41,4 +41,5 @@ config XILINX_LL_TEMAC
 	  This driver supports the Xilinx 10/100/1000 LocalLink TEMAC
 	  core used in Xilinx Spartan and Virtex FPGAs
 
+source "drivers/net/ethernet/xilinx/tsn/Kconfig"
 endif # NET_VENDOR_XILINX
diff --git a/drivers/net/ethernet/xilinx/Makefile b/drivers/net/ethernet/xilinx/Makefile
index 7d7dc1771423..66dab012650b 100644
--- a/drivers/net/ethernet/xilinx/Makefile
+++ b/drivers/net/ethernet/xilinx/Makefile
@@ -8,3 +8,4 @@ obj-$(CONFIG_XILINX_LL_TEMAC) += ll_temac.o
 obj-$(CONFIG_XILINX_EMACLITE) += xilinx_emaclite.o
 xilinx_emac-objs := xilinx_axienet_main.o xilinx_axienet_mdio.o
 obj-$(CONFIG_XILINX_AXI_EMAC) += xilinx_emac.o
+obj-$(CONFIG_XILINX_TSN) += tsn/
diff --git a/drivers/net/ethernet/xilinx/tsn/Kconfig b/drivers/net/ethernet/xilinx/tsn/Kconfig
new file mode 100644
index 000000000000..3164d1ce7caa
--- /dev/null
+++ b/drivers/net/ethernet/xilinx/tsn/Kconfig
@@ -0,0 +1,14 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Xilinx TSN device configuration
+#
+
+config XILINX_TSN
+	tristate "Xilinx TSN Ethernet driver"
+	depends on OF_ADDRESS
+	help
+	  This driver supports the AMD/Xilinx Time-Sensitive Networking
+	  (TSN) Endpoint Ethernet MAC IP. It provides the wrapper device
+	  and the endpoint MAC that connects the IP to the host CPU.
+
+	  If unsure, say N.
diff --git a/drivers/net/ethernet/xilinx/tsn/Makefile b/drivers/net/ethernet/xilinx/tsn/Makefile
new file mode 100644
index 000000000000..6f99226f3dc8
--- /dev/null
+++ b/drivers/net/ethernet/xilinx/tsn/Makefile
@@ -0,0 +1,2 @@
+obj-$(CONFIG_XILINX_TSN) += xilinx_tsn.o
+xilinx_tsn-y := xilinx_tsn_main.o
diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_main.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_main.c
new file mode 100644
index 000000000000..433287088175
--- /dev/null
+++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_main.c
@@ -0,0 +1,90 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/*
+ * Time Sensitive Networking (TSN) Ethernet MAC wrapper driver.
+ *
+ * Copyright (C) 2026 Advanced Micro Devices, Inc.
+ */
+
+#include <linux/clk.h>
+#include <linux/device.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_platform.h>
+#include <linux/platform_device.h>
+#include <linux/slab.h>
+#include <linux/types.h>
+
+#define TSN_NUM_CLOCKS		6
+
+/**
+ * struct xlnx_tsn_ip - wrapper-private IP state
+ * @clks: bulk-managed IP clocks
+ */
+struct xlnx_tsn_ip {
+	struct clk_bulk_data clks[TSN_NUM_CLOCKS];
+};
+
+static const char * const tsn_clk_names[TSN_NUM_CLOCKS] = {
+	"gtx",
+	"gtx90",
+	"host_rxfifo",
+	"host_txfifo",
+	"ref",
+	"s_axi",
+};
+
+static int tsn_ip_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct xlnx_tsn_ip *w;
+	int ret;
+
+	w = devm_kzalloc(dev, sizeof(*w), GFP_KERNEL);
+	if (!w)
+		return -ENOMEM;
+
+	for (int i = 0; i < TSN_NUM_CLOCKS; i++)
+		w->clks[i].id = tsn_clk_names[i];
+
+	ret = devm_clk_bulk_get_enable(dev, TSN_NUM_CLOCKS, w->clks);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to get and enable clocks\n");
+
+	return devm_of_platform_populate(dev);
+}
+
+static const struct of_device_id tsn_of_match[] = {
+	{ .compatible = "xlnx,tsn-endpoint-ethernet-mac-3.0" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, tsn_of_match);
+
+static struct platform_driver tsn_driver = {
+	.probe = tsn_ip_probe,
+	.driver = {
+		.name = "xilinx-tsn",
+		.of_match_table = tsn_of_match,
+	},
+};
+
+static struct platform_driver * const tsn_drivers[] = {
+	&tsn_driver,
+};
+
+static int __init xlnx_tsn_init(void)
+{
+	return platform_register_drivers(tsn_drivers, ARRAY_SIZE(tsn_drivers));
+}
+module_init(xlnx_tsn_init);
+
+static void __exit xlnx_tsn_exit(void)
+{
+	platform_unregister_drivers(tsn_drivers, ARRAY_SIZE(tsn_drivers));
+}
+module_exit(xlnx_tsn_exit);
+
+MODULE_AUTHOR("Srinivas Neeli <srinivas.neeli@amd.com>");
+MODULE_DESCRIPTION("AMD/Xilinx TSN Endpoint Ethernet MAC wrapper driver");
+MODULE_LICENSE("GPL");

-- 
2.43.0


