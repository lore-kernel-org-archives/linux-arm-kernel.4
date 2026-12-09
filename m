Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7FC606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 05:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rT4TnQMU;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hNEfb71O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FKh8F/5Nu4wPGKItlJKNIey6gxHXaoO65Al0tXIUx38=; b=rT4TnQMU6TIJaV
	WtoOAsl3p51wtu0//WsNhYgDb7bX27sxTeWLKMzL/YbUqVKIbWGMV55At9/ZtdWaec63TsP5whUgl
	enEoWTLCDKxQEKujrADlGBhBBd5fMkabDS6Wss9IMUnY6jDHNnsFaWPgEPTZHqSQARUi8xqPp+m2D
	nLlRpOCEcrkL6TvfCMV3BIJ7F6XbVUSkBCm14XsU6Vx6JrYt14hnnHbuTUCEi11M43/bgDhjs1puP
	l3yxGVsevZDN8FTjmtcqirt8bgZO7kStlJkfre96u44T5Tv8ubUS6h/kMFF33WcQHcz4IBXmNkI2a
	3KB293RmSxIZM9ktoCyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbA5B-0000000Aryf-2wRE;
	Wed, 09 Dec 2026 05:19:14 +0000
Received: from mail-westus3azlp170100009.outbound.protection.outlook.com ([2a01:111:f403:c107::9] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbA59-0000000ArxM-0fQL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 05:19:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jxCD23ie1NxHr8nstCVFWb+aaEvVtHRQJgfl70bFgWUfV9NuhnvH8d8O1K1+GKTfdnUdCYmAmzzY88NiCpeKsJKFwM+dbajDoOezOqm3FnEFCLi65OO17vdM7PGD3mc/UzuG9y6Zlt1MycyRLCE5JJVgmQiZmZGKmMuACT5n0IDYiXYxA77ODCAvQ72XOECb8id41JwblFRHYp5pH2vEVpFDXP6frlmyUfJms0rGfgZ0bNJtenEqpmKGPqRgfxZSJ65xmFKhdkZSX0BFMIErsPKdA9lGEfWkeu7OfMik2qs/Y38NS8DLK8llwvp/q1VjgLJFMDli8javv+tBCMr0BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FKh8F/5Nu4wPGKItlJKNIey6gxHXaoO65Al0tXIUx38=;
 b=x0uYH/ZCb8GtrR50ZUXWaxo8R4Le0bY2WxubRAXzAJ5wZCCVoDZo5/n6hUzUxJTRj75e5hl3UrDo/aSoRLgmZBvJm4ewRpAGKFhHMV7WhatK2inL5qZchFTGIpCYP8XnKHkqKrURIlhlxgbrb+pyfXjql5cLexCgPQ61+e7k1x5DeeqtTZso2jIH46AVvSwJdgpqWaLOziqi8ftJnrdX9FB/WynuFYBmgegrZDOWwSEVuAnipHgfWFFhzYqzY38urADupsKVY5W3srunyhV//uPLIzWxPUl5TTBJt0VVeqgCALG65EHmyGrggw2MPKdS8YcMMcq1zZTT+yfy3IIoXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FKh8F/5Nu4wPGKItlJKNIey6gxHXaoO65Al0tXIUx38=;
 b=hNEfb71OgfRpXwmcLX4nu9ma4iOM2tmnBEgDDWq+UpL/uuxneaXhXhLd5Emn0tsTc9JLOeH+J7UDE6ZiaO+KwScNthcQutBVvh3x3NXElSUwQjExYAxBc68tBC1RQuBcObfteDnltmWCpeXJGPNzi/+c17ILfo/HDzeO7KT5quQ=
Received: from MW4PR04CA0259.namprd04.prod.outlook.com (2603:10b6:303:88::24)
 by BL3PR12MB6569.namprd12.prod.outlook.com (2603:10b6:208:38c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 05:19:03 +0000
Received: from SJ1PEPF000037B9.namprd05.prod.outlook.com
 (2603:10b6:303:88:cafe::21) by MW4PR04CA0259.outlook.office365.com
 (2603:10b6:303:88::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 05:19:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF000037B9.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:19:01 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 23:19:00 -0600
Received: from xhdappanad40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 23:18:58 -0600
From: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
Date: Wed, 9 Dec 2026 10:48:43 +0530
Subject: [PATCH v2 3/5] clocksource: timer-cadence-ttc: Refactor common TTC
 resource setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-cadence-ttc-pwm-v2-3-824c712006e4@amd.com>
References: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
In-Reply-To: <20261209-cadence-ttc-pwm-v2-0-824c712006e4@amd.com>
To: <michal.simek@amd.com>, <daniel.lezcano@kernel.org>,
	<ukleinek@kernel.org>, <tglx@kernel.org>
CC: <linux-pwm@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, <linux-kernel@vger.kernel.org>,
	<meherthanmaiee.vanukuri@amd.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796793529; l=4756;
 i=meherthanmaiee.vanukuri@amd.com; s=20261007; h=from:subject:message-id;
 bh=eeLdeoH4XECRp4yFndE6JyN4+RfU/7cO6aSF9pqltzM=;
 b=LxmMcLCMk79FcWO1ZpPeqJc6d/9vZkDzRePD7gz1l/kfPwN8hd5sHPHsxqI8JpS9exXkTcvyq
 y2AHMHNazylBDjV+txAsql/41xAIhI7Q2q90ctUveNgWBoUQV3hZ1JF
X-Developer-Key: i=meherthanmaiee.vanukuri@amd.com; a=ed25519;
 pk=m/+ON8/+ewj5VLb55p7J9gAopkLKj2mp7iobBZdhi0Y=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B9:EE_|BL3PR12MB6569:EE_
X-MS-Office365-Filtering-Correlation-Id: e86a2455-58a1-4397-d3c8-08df55b3efbb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|56012099006|261009223027099003|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|22082099003|18002099003|11063799006|10067099003;
X-Microsoft-Antispam-Message-Info: q2hhisos/a8wkmp/vNArdvuuUXbL5TSftoafsTm/9oY76bO1wAEBe2DxkLh8vQ9/w0t9IGVPJBY9DZI3lCkx70j9la3e6udmrrtMhyrMj3rriSk8zlSU6zmsd63fSRea78YzROU4wwqSDabYJgK+byRS2DN/BrxGnHjNkCT5hnigEINO3XWplc0HdbsDepC4/7DOOqx7mp7rPe5X1L7imto3bQGC6fBXv3kB5r2m+AXp2SZNBJBr4p0qSjH464xIJ+ixXDv8bEk0MYfklcp7OloeNbpjw3MBQK+dGzjfcPdW0nexZZG4rDKrw1yeTHZ77TOTAxoUunBvvOr8GOtJsHRSq/qp3HmlfgE63kC6yg+N0V05CF63ZhBWSFWW1A2MT8/dBWyw8TCIQwhJdmUbqoS1uYiDiOG/QAk9T7vEgjKOIiNu3XoMYbcT85bn9KpBBljh0r8KXDXGIYrphYc2XlzvCATLPycfQJTFePeTk8fsUInNPolLA1gL8mzokgmTqlbahI3Va7BqiTRUQjjvK3oWUvcsWO87h/I0FOr+edaYs1KtS8ksHLYNm+BY5Lk2AmPDf9qcJwJrQHJ4RU9xyL4aFn7f/NP9KX0YgtkQN+qyNjKHgh1ubD3NocObKTiQgiEP282pz8TY9RpFn5/6Ph8+tjx1XygExJNIl+u+mKKh8QnvsZCAuwSDIuMN+BJ6M69AEdgKYhp00oMxgneKgg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(56012099006)(261009223027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(22082099003)(18002099003)(11063799006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gnAfn0d9ZvYzBne/XkG0BZFYjrpgXF/1JDvEDFMC5JC426zzelIqlUTy3P9BP5nFQuMWbTIl6EWm+5NiMBusPUpMc52jCQjIx/U3Q6JkZ/KmidIVFA1Mu3f+u61PkvO4XUtLyUykIvvfZuXHz5CBw726riqVn6JE41a3A+DPjFwAC7G1DYepgrgtSE61o/N7vDs37LHZXwh8Grj3JIUvvBZqoXID8MFXj7+YY8repHNJ9kBSeVcEiVsq9GIcTk9UDdlMp7Os1nK3nOiKB5loajYW9QsOKH9HTYIGSQrzkfKjM6Dgs3CoSZXJgMAIPX7VmG4+1RUbopeI4VkUi84v4om6xQ8/UdAmXbnKkMPbFhwA23nDXuBDwdo+7b2rH2RkdQQC/tPyQVMelWW18PZCRj8m1riGxAKKlsYxDj/18kL5f2PR0GFhDw8hNe7F+Bid
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:19:01.8116
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e86a2455-58a1-4397-d3c8-08df55b3efbb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6569
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_211911_954241_999DF535 
X-CRM114-Status: GOOD (  19.91  )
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

Factor the TTC MMIO mapping and timer-width parsing in the timer probe
path into a helper.

As part of the refactor, switch the timer probe path from
devm_of_iomap() to devm_platform_ioremap_resource(). This is safe
because each Cadence TTC device tree node has a dedicated,
non-overlapping MMIO resource.

Also replace the hardcoded default timer width and channel stride with
TTC_DEFAULT_TIMER_WIDTH and TTC_CH_OFFSET, and switch to
device_property_read_u32() when reading timer-width.

This prepares the timer driver for later reuse of the common resource
setup by the PWM auxiliary-device path.

Signed-off-by: Meher Thanmaiee <meherthanmaiee.vanukuri@amd.com>
---
 drivers/clocksource/timer-cadence-ttc.c | 51 +++++++++++++++++++--------------
 include/linux/timer-cadence-ttc.h       |  5 ++++
 2 files changed, 35 insertions(+), 21 deletions(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index aeee95b3d876..5efcedd70af7 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -8,16 +8,16 @@
  */
 
 #include <linux/clk.h>
-#include <linux/interrupt.h>
 #include <linux/clockchips.h>
 #include <linux/clocksource.h>
-#include <linux/of_address.h>
+#include <linux/interrupt.h>
+#include <linux/module.h>
 #include <linux/of_irq.h>
+#include <linux/of_platform.h>
 #include <linux/platform_device.h>
-#include <linux/slab.h>
+#include <linux/property.h>
 #include <linux/sched_clock.h>
-#include <linux/module.h>
-#include <linux/of_platform.h>
+#include <linux/slab.h>
 #include <linux/timer-cadence-ttc.h>
 
 /*
@@ -463,38 +463,46 @@ static int ttc_setup_clockevent(struct clk *clk,
 	return err;
 }
 
+static int ttc_init_common(struct platform_device *pdev,
+			   void __iomem **base, u32 *timer_width)
+{
+	*base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(*base))
+		return PTR_ERR(*base);
+
+	*timer_width = TTC_DEFAULT_TIMER_WIDTH;
+	device_property_read_u32(&pdev->dev, "timer-width", timer_width);
+
+	return 0;
+}
+
 static int ttc_timer_probe(struct platform_device *pdev)
 {
-	unsigned int irq;
+	struct device_node *timer = pdev->dev.of_node;
 	void __iomem *timer_baseaddr;
 	struct clk *clk_cs, *clk_ce;
 	static int initialized;
+	unsigned int irq;
+	u32 timer_width;
 	int clksel, ret;
-	u32 timer_width = 16;
-	struct device_node *timer = pdev->dev.of_node;
 
 	if (initialized)
 		return 0;
 
+	ret = ttc_init_common(pdev, &timer_baseaddr, &timer_width);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret,
+				     "failed to map timer registers\n");
+
 	/*
-	 * Get the 1st Triple Timer Counter (TTC) block from the device tree
-	 * and use it. Note that the event timer uses the interrupt and it's the
-	 * 2nd TTC hence the irq_of_parse_and_map(,1)
+	 * The clockevent uses the second TTC channel's interrupt.
 	 */
-	timer_baseaddr = devm_of_iomap(&pdev->dev, timer, 0, NULL);
-	if (IS_ERR(timer_baseaddr)) {
-		pr_err("ERROR: invalid timer base address\n");
-		return PTR_ERR(timer_baseaddr);
-	}
-
 	irq = irq_of_parse_and_map(timer, 1);
 	if (irq <= 0) {
 		pr_err("ERROR: invalid interrupt number\n");
 		return -EINVAL;
 	}
 
-	of_property_read_u32(timer, "timer-width", &timer_width);
-
 	clksel = readl_relaxed(timer_baseaddr + TTC_CLK_CNTRL_OFFSET);
 	clksel = !!(clksel & TTC_CLK_CNTRL_CSRC_MASK);
 	clk_cs = of_clk_get(timer, clksel);
@@ -503,7 +511,8 @@ static int ttc_timer_probe(struct platform_device *pdev)
 		return PTR_ERR(clk_cs);
 	}
 
-	clksel = readl_relaxed(timer_baseaddr + 4 + TTC_CLK_CNTRL_OFFSET);
+	clksel = readl_relaxed(timer_baseaddr + TTC_CH_OFFSET +
+			       TTC_CLK_CNTRL_OFFSET);
 	clksel = !!(clksel & TTC_CLK_CNTRL_CSRC_MASK);
 	clk_ce = of_clk_get(timer, clksel);
 	if (IS_ERR(clk_ce)) {
@@ -516,7 +525,7 @@ static int ttc_timer_probe(struct platform_device *pdev)
 	if (ret)
 		goto put_clk_ce;
 
-	ret = ttc_setup_clockevent(clk_ce, timer_baseaddr + 4, irq);
+	ret = ttc_setup_clockevent(clk_ce, timer_baseaddr + TTC_CH_OFFSET, irq);
 	if (ret)
 		goto put_clk_ce;
 
diff --git a/include/linux/timer-cadence-ttc.h b/include/linux/timer-cadence-ttc.h
index 4f2b85e0ff78..37ac775d6d50 100644
--- a/include/linux/timer-cadence-ttc.h
+++ b/include/linux/timer-cadence-ttc.h
@@ -11,6 +11,11 @@
 
 #include <linux/bits.h>
 
+#define TTC_DEFAULT_TIMER_WIDTH		16
+
+/* Per-channel register offset stride */
+#define TTC_CH_OFFSET			0x04
+
 /* Timer Register Offset Definitions of Timer 1 */
 #define TTC_CLK_CNTRL_OFFSET		0x00 /* Clock Control Reg, RW */
 #define TTC_CNT_CNTRL_OFFSET		0x0C /* Counter Control Reg, RW */

-- 
2.34.1


