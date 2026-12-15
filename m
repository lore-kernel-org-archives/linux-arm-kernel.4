Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB2E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2rEhf2RV;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=bAdHVCBZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rJsNTYmmNxCAH1eOCnnIsRc4e6a7S2vpXT19YLV4Ysw=; b=2rEhf2RVUkQAHxxqYcrpfFnCTv
	4gPo18nNSqMmxJPOcfqqO/natzrP/wGpSnN/rj98zJG+GLQmycfiYn2IlowBGHaAuBT+13IT3CHNc
	LbUb4s4F9d+HZUv9A5AlF2ZDkg1vnNtyU45F5g/4+adSQRBLxqvO3YiOBLnEwLzoJGml82jnlBV1b
	zpgSCowDUN1h7ZsNDP8oevHUvzSoQNBwHtAaUcr4rSDi65Aa9gUcNyfJCrXKSs/V/0mQ8bXFCR59j
	YDo4vi6t/tiygWVzpR87HTvIvkDekfNVJbHQkUFeuAkH6DDpsSftPdhNXqi2VY+QvPVti5Q7SCIuj
	qq5tI+YQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRzq-0000000AYPH-1qCk;
	Tue, 15 Dec 2026 12:51:10 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRzb-0000000AYFA-3zfE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:50:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WZLywFmaZbrDsDLoeA6g76KUVaJHtqZSgRzro9iefUvRuiFlf0CSP7j42uGA/8XokfxzZ0MtymxlKuT820ljd1FNQuRO+TgSqbaBA0XTEbC75SRkFzSWThqIvtdZrqVSm9Gtd8i2tGmERqxU/Osf4Ycc7mbGBCOCsx483mu4+08fi1gt6VHaIFHdLj0X51o6EMUIVezyiXzKOIDKriiM7ZTD+/Lw0Dz8TF8zvhU+H2aGsLITzqmOIYjRZd1EW63fa2JeMsjx+OQ4JVcmUiLjb0ew5X6noJFf/CTRk055wcrr/6XjE3FhWdaoExrl5nHdZ8S7KGYWbubbALVChe9GJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rJsNTYmmNxCAH1eOCnnIsRc4e6a7S2vpXT19YLV4Ysw=;
 b=SbCPX1fQrwHROLVD8kTGTC0EY78mCpZTOuRdfOHI+SaKWND8vah3kp+4koi/2g8YblM/I9TpU6A5QGeASEejpu4FR1ieIiz9k1YqBi47JJ3gPvgGmHuYaaNdNv7S6ZKHFO7UljfMfK84aMWY5XybOgrdI5/6r/R08wx3mVYYk6/tYGygrcNoyJItn2bN8AofNOG6B/t2rUvIeYYwy+wV2MZuzZeLf1yzqqABZBn3jPH9/+9A2+dfmCsh4BH2rUr8Yh96+Uwdxs9ERLhkt+wrhKIT7q9kJzLrbWfDmyRMdDeBFu/I0l7TncRmqMNubVZnYBxmTEd3yLzAEmff3Mw26w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rJsNTYmmNxCAH1eOCnnIsRc4e6a7S2vpXT19YLV4Ysw=;
 b=bAdHVCBZj1Yen93qYj6LbJhkduZgLPm3mNUISKKH9irv4Mqlw0w5Wn3APvKdVMmcwWr/sT6PjmoiD7r7ZEfpIorlvN4YgljAYLdQT62w0lSd48ILluqBVkdlpDtFt5/zf50xLIpSggGH4fZknWYZgg0BENMBMMY5ZbTL/rjD+MC3JuEA/mEpaWj399oaFKj56mThz3uwnJC0Mlv6Uag47NIf48/cvxX4I+lmlZlt3XO+Nt7MSEtiXm4YcMQEvAGd3GL/LY/dXbtzTWAkeypHd6dlLy/UXCpgsUGiYE1boW/qlqKiCrqxYniTKSVHdMFFL6j4qr2WG4EhU55hdgFcfw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AM9PR04MB7699.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:50:50 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 12:50:50 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Jacky Bai <ping.bai@nxp.com>,
	LnxRevLi@nxp.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH] soc: imx: Report i.MX6QP in the SoC device attributes
Date: Tue, 15 Dec 2026 14:50:33 +0200
Message-ID: <20261215125033.2253286-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0016.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c9::6) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AM9PR04MB7699:EE_
X-MS-PublicTrafficType: Email
client-request-id: c67c704f-1548-43f8-82e1-2a34b4f42162
request-id: ff0cb30c-a2be-4c5c-1eef-08df5aaa087f
X-MS-Office365-Filtering-Correlation-Id: ff0cb30c-a2be-4c5c-1eef-08df5aaa087f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: xGjlOOQHUqyAaADspV8C8j9QQKVNDRy1LueIEgA6fkSc3E1HfcOsXbNWS5fHL7w/w6nCjf9lKIAg9lmr7PVJ/ZETn95Bog1F5oC6e2fwlvzPTj7G5cxnuSmnKqmbSPtuL8ZfFsGjPW3J420WvTib4LrG9SB3PHCkHgY/4LuKEtpO+4WHohLy+tbFBAPEsx5uwX5l/056TeZwkK09W1zzwIY6kngoNd1NkC8jP+rVevdnM1iDjcyk+Km9ILau7juVsMJ9YE4xJ6+NAWrd/bwbC7kG2CCvluWE7WGbJS+mQzOvexwot9T1HDCHrIiJoXc1Ah3P0C8+v0xZ7xO86rcM4hZcDFyFnUq4UnkugOA5E8j+QdjhsUTtwgqPmUE6YykFOdU9TS8rXyLZyvQXC8b7TX1nbQiNfafqXr7s3x9Xuz/UDgLDnDyMNJ+06MVmSR7OgIyq/z5ttrpmvn18plhVCvSOXtKggoRZXdYVfTeE62eJfsOLwn7OoWDPrX3QL7RzmRgwdKn74zRxEfe0tvA2/s5JAzz2trvuyG2DA0GcF3vxd3N9lqRY2gXDvLH2EFdH2hYRveY1kCXZLG4i2JStZookw8r4UbTQeUm+0VXLh7/99bGRBjRVUhr3CK7V4eaTAcniBFsmEhhLVHhCC4SyuzR0QFCKni5LSpu9zM8YX20=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vA+zdf7HPcOoqDfqgguouVN4LGsVn06c+z3/V8bhOIgfo7wZTvkD9hOvv+WQ?=
 =?us-ascii?Q?53BUlPlSXYqhmdavuD5JDe/KZxLLBBxsADNlOzkWQ1COW++IE4oO3uvy3Kb5?=
 =?us-ascii?Q?otw9JphhtHszmmGv8JfVbPg6g/7um46wU+KmXc+qXt4eVOW8ZuuPJ3Iq27fc?=
 =?us-ascii?Q?1SwglUwtYrlK6PKwJufbiW6wbaafRro4dAL+2GxbYnRSaL5lvvo3bDgk9qF4?=
 =?us-ascii?Q?nnthal6Sch/ExFHPDq1b5fm/aTTvc2Gk0lNgdgZXcauMcuPj1D8HmHjAa/hZ?=
 =?us-ascii?Q?zIvymeh1420sJUzDRdmUiIoJzBVHELEpuai1aksxA/62GIbe6AjSHsD93PGm?=
 =?us-ascii?Q?yjeEdSckW8UpvqBmYIi70P+5gkNZyI7ejIsLkhl6uiJjyoY+MYLIQfETqw2z?=
 =?us-ascii?Q?SYnaW9uOYQ3UkmsyMNLRaV+WLkdgWJVNXZ/66FCtntu9yoqSr2qwFlw4ZyrL?=
 =?us-ascii?Q?AcZz1q1BAl2YHpxfz63pRVHXQ+a+e+Czgm8YNpfiVv8RTLjuq8I8vf2rGgC8?=
 =?us-ascii?Q?70g8emKfUeyY+cevULfpJ3GWMfK8AshjiY32iPpKtFCCmvCn3lj/jvekh3vW?=
 =?us-ascii?Q?f4avLXtawdI1Hqn33QiO/DZEwjMb9JtBdFMVWugTvbdsiWMaGPJcQFUozkUR?=
 =?us-ascii?Q?JUgE7EtpBUCwFwbK8vvQ6qeZfrvZyPMCVYL3Bd0oVMmX9uqLWPaz15E/kGQS?=
 =?us-ascii?Q?8J3rK/geojeq0Fm5SPXY/DlYQgx5Z4qOkUuhmHWgQvN4nAQcWi1SWegCzA9z?=
 =?us-ascii?Q?NvwoZEfkrLb10gFJSLd+3fT1tMaCMvhr0PQFlCpDGQAvAlQKkTjYdgonPAhW?=
 =?us-ascii?Q?zuDv12cwFvV8xYRgx6BKKfp/tVvR6pLUpVPv5Z0EHj71oeXQb2AZ5RIlybKL?=
 =?us-ascii?Q?N3Fuff/fjYBhvRDglC1cKcAq8PmTjyb8V+fUcTSj3pPS5YXqwCXO3fS8tKO3?=
 =?us-ascii?Q?H6+V/9HHnbG6b6RwXeNIf+ZdLqcthLz6P+oO7cIuz45w0oK1XRFWHSkFn62X?=
 =?us-ascii?Q?MPleJyvDNZO/d4652dQq2+Z3Meca1n1sVdYeKip2jwNk54iNw94jFASVvAOm?=
 =?us-ascii?Q?VplAErOYtODJjUE6wUv65s439ug+qRTmaclRMdcoOEAe0NHquQwOUdXzXKEt?=
 =?us-ascii?Q?uSEDLHmT/fm1RNJdWWrQNn9H2IUgFgdp+PxzbgWBE3xH1/rxaDm+jMxNmVtK?=
 =?us-ascii?Q?oCcvfA+xW6UK5e1T8gEWI1hg7jY51OQMv69K1NnK9ExFCSVV9iiPqJsPCsvK?=
 =?us-ascii?Q?ZXROKl3OOD/23wbWlGsM5BWBtCT0IAsvTMpQplN++pF4/Fo+Qu/IUSTDmypH?=
 =?us-ascii?Q?xFuI9jl4VpKIbAv1n1m+yIglVH3fzxIxzuDdHceaCbEI08fz1TY3xdEoD2zD?=
 =?us-ascii?Q?Y6fQh8jf6TeHWEy87zyRdkkzTdsn47Sc74svdKX96fuqkH6saUa+oR7micBP?=
 =?us-ascii?Q?v9p/9/GaJz7ZpSPDXwbzS3mjdxNuU1YGjb0FzD7WtXEEbBLk3FAGQ+hhWGhM?=
 =?us-ascii?Q?LtWyO7GpwHwRA7Ayb/vfalUtHHPeaJC1O4uHEKv1IofIWNzFSrIJ+9toyy+3?=
 =?us-ascii?Q?uIjI97b1VxEyetgM3xssg1DqJ80Nv3Lcj/YLyCEKnoGpMEMG0N/lOodLTPIl?=
 =?us-ascii?Q?1E+gmNCSJOhiuzJnChogpixKA1eJTIDGbkDiIWkvCRE9SwITtYiekMlSEQ5F?=
 =?us-ascii?Q?mUUFDWpjk0jaEY4NSoB3NpYaLGMAJBqyCs86rUWWIy8MywXYJxFrtuv1qZL+?=
 =?us-ascii?Q?DoqxycpXMA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff0cb30c-a2be-4c5c-1eef-08df5aaa087f
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:50:44.4260
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s+E/ZhuTFIiuRRv6OgJA0ivLxtAdP+RDYx5/wgkfH8FTR8mZvB4ltZWj7KXpLsxD/b1CjoCS8dtPOkKU0WLmag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7699
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_045055_992848_E20D4FF8 
X-CRM114-Status: GOOD (  12.31  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jacky Bai <ping.bai@nxp.com>

i.MX6QP identifies itself as i.MX6Q with a silicon revision of 2.0 or
later. imx6q_init_machine() already handles this when printing the
silicon revision at boot, but the SoC device registered by
imx_soc_device_init() still reports "i.MX6Q" in
/sys/devices/soc0/soc_id together with the raw i.MX6Q revision.

Report "i.MX6QP" as soc_id on these parts and apply the same revision
adjustment, so that the sysfs attributes match the boot message.

This changes the soc_id and revision reported to userspace on i.MX6QP.
No in-kernel soc_device_match() user matches on "i.MX6Q", so drivers
are not affected.

Signed-off-by: Jacky Bai <ping.bai@nxp.com>
Signed-off-by: Dong Aisheng <aisheng.dong@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/soc/imx/soc-imx.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/imx/soc-imx.c b/drivers/soc/imx/soc-imx.c
index 504ebce18793a..08763b11777ec 100644
--- a/drivers/soc/imx/soc-imx.c
+++ b/drivers/soc/imx/soc-imx.c
@@ -31,6 +31,7 @@ static int __init imx_soc_device_init(void)
 	struct device_node *root;
 	struct regmap *ocotp = NULL;
 	const char *soc_id;
+	u32 soc_rev = imx_get_soc_revision();
 	u64 soc_uid = 0;
 	u32 val;
 	int ret;
@@ -96,7 +97,16 @@ static int __init imx_soc_device_init(void)
 		break;
 	case MXC_CPU_IMX6Q:
 		ocotp_compat = "fsl,imx6q-ocotp";
-		soc_id = "i.MX6Q";
+		/*
+		 * SoCs that identify as i.MX6Q >= rev 2.0 are really i.MX6QP,
+		 * with i.MX6QP revision = i.MX6Q revision - (1, 0).
+		 */
+		if (soc_rev >= IMX_CHIP_REVISION_2_0) {
+			soc_id = "i.MX6QP";
+			soc_rev -= 0x10;
+		} else {
+			soc_id = "i.MX6Q";
+		}
 		break;
 	case MXC_CPU_IMX6UL:
 		ocotp_compat = "fsl,imx6ul-ocotp";
@@ -179,8 +189,8 @@ static int __init imx_soc_device_init(void)
 	}
 
 	soc_dev_attr->revision = kasprintf(GFP_KERNEL, "%d.%d",
-					   (imx_get_soc_revision() >> 4) & 0xf,
-					   imx_get_soc_revision() & 0xf);
+					   (soc_rev >> 4) & 0xf,
+					   soc_rev & 0xf);
 	if (!soc_dev_attr->revision) {
 		ret = -ENOMEM;
 		goto free_soc;

base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
-- 
2.53.0


