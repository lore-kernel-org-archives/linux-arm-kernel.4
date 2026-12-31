Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6777B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 13:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zxpYQVWF;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=C0RgdxeI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VAVr3OeMIphVeBdvgeULCo2E6UoZ9S+7rxJyNnIRcEk=; b=zxpYQVWFZx68fPCw2Dj130B0u+
	P4F8ws9mKRqG58ccJuOcNdmPTTHBJrUXfmKIy7GEbHhNnKE6CC+TbUaQX0nkRcuDw6WC1CdMxpLx5
	oTnaHMAnRuYZ2C2R8MTsFkNuMYNb37mfsSLsbbi3lFeZLRsoQg+ejS7S4MlxpcNAWdo3UQcQL1M3e
	viZkLaC5+VOUQa/SrdpkH7Ga+FfQeTx8zRvn9/kn6ho71bXXQPvmn9EjzTP+wWkVJGXW3yqvB8J5R
	Tf0YFzMySx7jdbkJWr4pP4Orsr5eabuaNHUxj3S90ozXEw94BcC353HTAjpSDRHhCWclm4PaQj5uA
	pcYFsg9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjFtW-000000007ef-3jom;
	Thu, 31 Dec 2026 13:08:38 +0000
Received: from mail-northeuropeazon11012020.outbound.protection.outlook.com ([52.101.66.20] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjFtT-000000007dx-3f7d
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 13:08:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=trj0uQNhnzmQ3B5ZylO9SoYrCpLskFyhp8gKTrB0i2zS0Pk2aFzNlkQdzkxScJJCSpaK4Nz3BjlPX+Ms3+++OZUVvsy8Fwkj3vUOIIleLzpOjiWOAf2Ed7yfhhftTTnV+maYL4CN8uYqaJ7YoyGtG22I9wlfNHrQW35K6d94NG1QzCnBQaAp42iZHAy2vB0fV632+JlJ52KUGpA84ALCqfip74axORLnv7fuKR1QDZjf2TFt/9ka4xEXR1GctT0tP73buohwIbltH/x1ekJmUWCiLcuK+LzE3qcx469uaDqNvZhODKqekJLS7pGVUwnbM0KAC8AO7KlSCLPthAWuzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VAVr3OeMIphVeBdvgeULCo2E6UoZ9S+7rxJyNnIRcEk=;
 b=GTCQsPK6uKPo9g6ok3jaRYifM/z+ls2LUtz/XxP54a7ieUvv1V3s1RoaMTFpq6ObIlGzWFgvI8lmvQmvo3bZJSk70Eln3p0pASxu7nVyF2VKYeyg/kaD9yxh8oc9PYG+n6iPj5T7uwUhTPd6G5/FsEJW6FkDuwWA/MDKdJfnsYNsjwzRdPGBR0I09fomFBSj7zXQgLoyioUVDPuIANz4WzQiaCZ/HBLnh4DTNEvRP+1RRB4iaDX/JAEBOy1W/l/ASAgmWvazUHS/JegW2yZj9OiDI85vU99GnVEzwTn0YdjBawbsqicLoXS7CVTbd/BnhmD16TGNOFI/VLZQIZMGlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VAVr3OeMIphVeBdvgeULCo2E6UoZ9S+7rxJyNnIRcEk=;
 b=C0RgdxeI9y+Ul/lDPvGC9rSvfH7dbo6BGJUeicpuHkp7hhCClGF11+Rf8JWe7410PyqRzEDV6Yajm4xFmPw5ZwXZnKotcT1xXOHGviJOGwSji3hHnxklhmKub7pBQqFN6juhMDYQD5JAkiP6LAWT/l+zSvPPlOZp6bXoiNCTzt4=
Received: from AM9P195CA0030.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:21f::35)
 by CPH1PFB973714C2.eurprd06.prod.outlook.com (2603:10a6:388::4cf) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Thu, 31 Dec
 2026 13:08:30 +0000
Received: from CPH1EPF00000529.eurprd05.prod.outlook.com
 (2603:10a6:20b:21f:cafe::48) by AM9P195CA0030.outlook.office365.com
 (2603:10a6:20b:21f::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 13:08:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 CPH1EPF00000529.mail.protection.outlook.com (10.167.241.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Thu, 31 Dec 2026 13:08:28 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Thu, 31 Dec 2026 14:08:28 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] watchdog: imx2_wdt: Keep the configured timeout over deep suspend
Date: Thu, 31 Dec 2026 13:08:28 +0000
Message-ID: <20261231130828.3643484-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-OriginalArrivalTime: 31 Dec 2026 13:08:28.0552 (UTC) FILETIME=[06F62880:01DD9928]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000529:EE_|CPH1PFB973714C2:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ba58385f-2fb8-4cf5-08bc-08df673f2996
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|261223233116899003|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261022075727099003|261026121527099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Gc8g6jsBuqSRH571+Kz9tncWQazGIlLfuevrUNk6v+eEKWCzdBE+3X6uBeiYwqNsL/S3qsLsQVDLz3mfEDCnRQaqbvp44z2la4ZWOu/rN8ypBYSOfwaLoNOeNo4yvIwM2JYBhyXSdt5j7oMXQ4rPamqddNKwngj1cZY1KIGlBBdL04ZGwR4Se1isWrIcogm7PAuFKGKdCacTFWeU/FQIh3/VK59b+jvaOLh20eORrD2EDP46Whq5+y5p70Z9ppqRaH3ACgVeVC0nsZlZUCW1Zv4x6sJsSF19j8NXIlflAeLn8olXjsJlws1NUtiZqrrwEzxyICnTDKc9a2IKQltg5eFtNlGcLshMBeLbZFi8LxdCFi198Qve533ZwLRD1HaN7nGl363W9V3PN64qahRLBPG6ON1W3el9AYNajWFCvkGfsVGQv9TO34KpIeI1T1PyARGf84g4Zz1jHK9vdKwzIFexvN2ivdQWJp4GVlkjEoIkRr5nydevSo1I8ibHL8+CTSH2wysooNBqG3u4dWmeZTGxn/bA9h6X1CzRkM1WOP0CjOCptesSDgN3y/P4DlmxTGCeYazW8tZd4GiIX/U71wUQMBJVLrt9pgbs8R7OiOR1tnmHsdH5rOZOXHIoKXGJu2u3+cuZ07HJx7zKdqkDiMcZ/gj3CiS4MZ679HbjbeRENH12vtqI2+wgD1Sdb6nTzjgRXq4j4Xrx61E6veW+Kw==
X-Forefront-Antispam-Report: CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(261223233116899003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022075727099003)(261026121527099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2DOyZ80gw+0jzt8Ifd/Lxh1vnOZYHkpGYTxCi0iqwNNulwn3bCsP21ZYVS9FVntB6/rUTvIawopFv1j3VByjVkKLgC2qp+VhvX1oVVRwrx9kCGCNSv+a9e0SfsZYlTHsnXwZN0rg/byZHED1UO7EF07Ic1CK3wPSZsr49fmUiimeo5H2zxAMk0w9wOTHbUNi1TgCDVZR2y2mUvNP0ndtJT9y+8cA6oOPrq0+Cq+DCA/inJvWVNdokD/cv9SH4yvnBj1HH8z3Riw+m4PGEv0xjFMf9rZVa1ExRusW/xHoYUhVPnSBbThxrEsmdatonNM7YGxnQ/MP7jhMnX2TOO5+Laa1SyfviyfSDGKpDeKltqDRvZWLwYP8SpWzI4pcgweeraTdCJzDldEvfjOgaPMG2L11Wile/tNWpRTAW1spd7Jb67XwOE3f9Wq15RDuGCVx
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 13:08:28.7765
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ba58385f-2fb8-4cf5-08bc-08df673f2996
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000529.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPH1PFB973714C2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_050836_071860_EC9F270F 
X-CRM114-Status: GOOD (  18.44  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

imx2_wdt_suspend() always sets the hardware maximum of 128 s. When the
system hangs while it suspends or resumes, the watchdog resets it only
after more than two minutes, whatever timeout user space configured.

The maximum is needed where the counter runs on while the system
sleeps. With WCR.WDZST set it stands still in deep suspend, so there the
timeout has to cover only the time the system is awake between the
suspend and the resume callback.

Use the configured timeout for suspend-to-RAM if WDZST is set. Keep the
maximum for suspend-to-idle, where WDZST does not stop the counter, for
hibernation, and where the bootloader started the watchdog without
WDZST, which is write-once.

On an i.MX8MP with a 30 s timeout, a forced hang in suspend is now
reset after 31 to 34 s instead of 130 to 143 s, and 20 suspend cycles
with a 60 s wakeup alarm complete without a reset.

Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
Tested on an i.MX8MP on 7.3 with this patch applied. The v7.4 version is
only compile-tested, with and without CONFIG_SUSPEND. Other SoCs and
suspend-to-idle are not tested.

The hang was forced: a network transmit with the MAC clocks off. The
figures are the time from the last kernel message to the next kernel
start, for five hangs in suspend with the patch and three without.

Claude (claude-opus-5-6) wrote the code and the changelog and helped with
the tests.

 drivers/watchdog/imx2_wdt.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index 8ab25505b69f..7f6618244b93 100644
--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -30,6 +30,7 @@
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 #include <linux/stringify.h>
+#include <linux/suspend.h>
 #include <linux/watchdog.h>
 
 #define DRIVER_NAME "imx2-wdt"
@@ -382,6 +383,21 @@ static void imx2_wdt_shutdown(struct platform_device *pdev)
 	}
 }
 
+/* The counter must not expire while the system sleeps */
+static unsigned int imx2_wdt_suspend_timeout(struct watchdog_device *wdog)
+{
+	struct imx2_wdt_device *wdev = watchdog_get_drvdata(wdog);
+	u32 val;
+
+	regmap_read(wdev->regmap, IMX2_WDT_WCR, &val);
+
+	if (pm_suspend_target_state == PM_SUSPEND_MEM &&
+	    (val & IMX2_WDT_WCR_WDZST))
+		return min(wdog->timeout, IMX2_WDT_MAX_TIME);
+
+	return IMX2_WDT_MAX_TIME;
+}
+
 /* Disable watchdog if it is active or non-active but still running */
 static int imx2_wdt_suspend(struct device *dev)
 {
@@ -394,7 +410,7 @@ static int imx2_wdt_suspend(struct device *dev)
 		 * Don't update wdog->timeout, we'll restore the current value
 		 * during resume.
 		 */
-		__imx2_wdt_set_timeout(wdog, IMX2_WDT_MAX_TIME);
+		__imx2_wdt_set_timeout(wdog, imx2_wdt_suspend_timeout(wdog));
 		imx2_wdt_ping(wdog);
 	}
 
-- 
2.53.0


