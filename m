Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC66B606A685
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 06:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tJzvhuFQ;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=d1LtBcPQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-Id:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4y6dq2ktUT0heC95bNIh1g121lnFb9KQx4Uw84/0tz8=; b=tJzvhuFQQX86UsqgfYBbkh2GVE
	iLe5qvq8MI8XokH+GTq3ZtbXzomlnC8AIDKubT5bkxJrttRZ0j1aB2U4at8AuC2WWZQNdVdHByI7v
	1Tgk4ADlfCJzO9pupsSp4Y9rugS7dymCtKHpsH9HUQx8Q4xxZ0jL60PL8d7dLLjQffUX5B+Ja28GU
	ehE9czXOUg7yhGVszA6V5/sMQpzDTIqH/nojVRxpCjWGK1aYdsbQck1UzrFoYiO3m8MtfZwAjtDnx
	Yv7ctpr3uyXjWZRjaskfJw+bR+ykuHXbGRV3vf7LAEjlkCQE6WjhhcVm1jW19pLV8Jv7OM1/dqyOl
	Ycprr9WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGx6-00000006llU-33Pi;
	Tue, 01 Dec 2026 06:02:56 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGwo-00000006les-1wbN
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 06:02:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KT9zBaBdCXU/Z6TJCrkEf4Prlg+QlPtoKdyqVIJLigrVHs7NSjw3VltGi+XVg6AoUzOnAnDqNPpW5D2XRRinCVuNjpK8eZKbnor8q71IKMVQuqhz4ZTT8uMgO8lrV11VI1BfSl4Pvy+BVJ1bslTNxWLctzCYVQPG6q+2znMSO+nvyXuaD2BH8adxD2qFu3d2hI66qRPdeOg/B5rvw7FUgjyM1ic8YwPNgza6rIgLLBFLfO1FKktI36T628jYGVh6gw+bjl5qEsYP3gKHDUiPE1s2U8JRC4HpEDRtFFL77yustefuqBTrxa32/fpD+e1GX0m8RDUG2FieSe55l4EcFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4y6dq2ktUT0heC95bNIh1g121lnFb9KQx4Uw84/0tz8=;
 b=NGRdhc2cn7MNXTqywfReys/GrJqBlBLP2r1LNVdTaet6WCjRLki6qzvdYad+XzDUay4fQS0bVeINoJ6xlggDpBRsVbudDN7kRQSf1/HbUSvZYjavjGy+/mP4dKcWYzqzH7Raz2gV8TW9ehs/tsOSU0WCUOabsLat4/VuYk1HYI3EsgVkg7li8JZmhYeaJrPAV/zcYzQhkuWFXU670FynjKKpl6ir+zhTOQBr8X/whAQFsBxn9hoFtlcuwzY0/67l0d5HIUuaeOZfoKE7UgAzL/lo8bx5iHjqQdGGevI8wRsNpPAUEwPenEgyn8dlj9b+HCAezt9aYs/LeSsosMtpZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4y6dq2ktUT0heC95bNIh1g121lnFb9KQx4Uw84/0tz8=;
 b=d1LtBcPQAB3omKcat2809BNr9t4K3Z3a+t3A3qJKTK/19KnDju0iBG/NnYJCImOodVlpKXGUYS5wsZKErkrHscs5RdlBDkJbTCm9GW5Q9XFik+bHemo3ezXpS1UF+8UJn5MFsQScs0xxNyYJRU749UfGaUOEF6ku1H+jTexGSkfggE3XGNjvEIhdVs9bcNsu0/qBu8M9ceNyqq/dP3rVCA9VjN3l0YTRHXHJ1h/tDxIai28upNeBd3gpipWwPyZUIN0saSmB0PtLGOGBstwrQ2CqclykyNuY3+vnhqaKrwi7FeyOttEO6ZjcSFlT0QU5V9GBL2vdy4uCPO7+7ptTmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by MI9PR04MB524225.eurprd04.prod.outlook.com (2603:10a6:290:c0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 06:02:23 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 06:02:22 +0000
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Frank.li@nxp.com,
	will@kernel.org,
	mark.rutland@arm.com
Cc: s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH] perf: imx9_perf: correct event IDs for counters 9 and 10
Date: Tue,  1 Dec 2026 14:07:23 +0800
Message-Id: <20261201060723.1610435-1-xu.yang_2@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0016.apcprd02.prod.outlook.com
 (2603:1096:4:194::9) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|MI9PR04MB524225:EE_
X-MS-Office365-Filtering-Correlation-Id: 31bf1f89-e174-499f-abbf-08df4f70aa4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|376014|10067099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: P3ZIYZFIznn12to5ZfpbFNn6iXLiMEgc7ETXekyfjcwTwgxjEg22xBqdDbJtpNnBUS7jkiYT/aeDBKU3+zufgsqB27MmhMcdAz2LCZhTqf4KyTsIxdu63fv96QzMUPA9Hd/bUwcoya6v+Jf9dAkTlePZtYjDc/3pAtpWBl9xAlGPKh/+4QKC9Rz9418FUXX2R/FVyZJ/auHvJN4mN2u8F/IFriLxct1A/wBMvzQmXRijG67wi9Xditz3S5nhJEVnX1oCDKH55UtOMPcVCPcAB6cfBhV6C4BbVr41vmJgT4mCPo9RsSx3YcnNfXejLpAd99QwgMEd4uLoHgN38LTYoy2JpMJGPvmwpqqvildVQd/eWzdHnqbn86D4o1M9PybF6w/49iYC9YM5O0iTyHiggYM6soPXQY1Ex6x3NS7ohzMZPLHYPBHlKMEPgtxrpFxEvlcCV4fMZd3DKQljbwPHkblins54WfWKZ8yC0cG1b0hTtwBYqSigiB0+HEIM6PfeM606lSqPtEL5ZkEcJh/t7808/iwA+iyLZ8lKcC21dlKj2aLwCESjI2O7qCHuoO2NDWLOB2YI3hZNn1GFjziQ3a5EOToKGLnpdsoZzNm7CT23urCSxVMnTvaf/s13rzi4ryOivg2l6z6MZ0XxCkt9Bw7Vd4XfWXyacN0la+FzpUs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR04MB9422.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jBkqo3USfu4IoYmDJMdzno3VTgbj/Zhbr5OZ9bT7lCGP7EtRljOX7BccFQrL?=
 =?us-ascii?Q?eIvqqXyP111+QBbr+Kv9ZA4/Uh2mgHBSyGc4fDctU3OxbggIVO7bv04QQ0R4?=
 =?us-ascii?Q?J8ZButO3fgtkVR9V8okgfCh5NaCYiLNcabHBZPtjpqIB5/DntgA4IF88AQna?=
 =?us-ascii?Q?PSMz5MIJllw4K1xDnDdePfxxYWWRhuIO4O5GGOxwcvMN+MS9O6gJU9KjVbLa?=
 =?us-ascii?Q?YYE+Sb1ZpPvtfR2ZRVIblhN160jKOG3x5DAFGGxX6uCOF2iCuxMTfQJ8fntM?=
 =?us-ascii?Q?XakJDeZWQYRVrfjJ1MniisCoZqKGiXNKmHuJZOkaQ9hSSy0Rhdu4pV/h2Drj?=
 =?us-ascii?Q?+Fh7Je0NdlWsVL9uKmNPi8xBwj0/tl3LEN9KnwDe58SMRgZ8NykynqFUCU+r?=
 =?us-ascii?Q?WjWFCjl6Hl27OBg8b31GKq5qm16O99Ny2ZinfbN1QJK0R+HWy5kaQjhaaxDV?=
 =?us-ascii?Q?spFEIZlhU6M/DtfslJOuVLzgxriihFDkArcrTXpuAbAenWYU/oBkCUcjncI5?=
 =?us-ascii?Q?8bLuRJenyawJyIUpezIsJmk+hTPvd93FtZxZDgU71npBIuQo9U2m5voVcB64?=
 =?us-ascii?Q?c+giH2B8L20gSWrW5TJpaL/GZG0CIUxBqNBjMj6cry/vGdY5/NBIYVu8IWFp?=
 =?us-ascii?Q?zs6ZV8NIpyKZ/8E2hTylolwzRXisUkQfj/FaJPQ3BQ+ERjsEFJ437k+Jj/Fk?=
 =?us-ascii?Q?hgAfMt3A4oCJrunICFco5n6Wq+u6H1DmKCTeTNdkejJWj38xycTqBa12t/Xv?=
 =?us-ascii?Q?mSa5UKgifV2FCQ8RzXpBbn0GyTdIAmH/zc6j1URWGO9Dau9est4ytB2MfrZf?=
 =?us-ascii?Q?ftUZwjDwiP+Vqpw/B8ZiKNzq1TjTP+gJ+j44rzIr3iGy9jMysLwWqHZ8T+YK?=
 =?us-ascii?Q?ZBpTetNzGbelKWNP9i0rRoR94tr4BYm2/fROp2tMmskje1O4+ZKFvjCATdzt?=
 =?us-ascii?Q?5N+htV4TZ6965zOyScbNFCKr9nb0VT8yQZCujIt4QDx3RbnPP+K8SZf0lc6z?=
 =?us-ascii?Q?psxtaISSUg0A6B3PT9RZbScEyvWprlH20eqrAaSSqplaIFbudeyXIDDIY3jL?=
 =?us-ascii?Q?bkaet0iDh26dSpyCTzZrStT1YdAkke1s7TJy1cxcifp1ey9pRGs16wj+nrjo?=
 =?us-ascii?Q?oXu2V9lvl8OyitCpxnVNa59PhKaV0Ds6H3SZoKvpkT9FMoM+q+xTCBDvGRVD?=
 =?us-ascii?Q?zoCf/yVvIeoUfJuVqSZSsFwx/pzn5ok9vGCg+rdQeLx99AmQyHEYnLcTdIM4?=
 =?us-ascii?Q?S3IHKGRPuBXGKk/6u1pDdFzz21dJq30nzYHpDWeXye28OuKjRJnbKfge/qrG?=
 =?us-ascii?Q?xkxlnNMNGOBJm3v1CnfLB0u9Ie3Adl5wZtwAx5pxfI/1WcJRaFVZLWTYNfds?=
 =?us-ascii?Q?njEL5dgKZKhf4+LfuoPj/EdAuxARmdiOiyy3/mNM63l9/nNQtrtjPKsnN0tQ?=
 =?us-ascii?Q?xqz6sec6eczHy5LNqVCivchcx5EmM6iorRuWxsa4uvE53SCu1zV5bLaQfdCG?=
 =?us-ascii?Q?EUs3za86hI3pBORaalaEfAzSBqWxI3d6/QD9xWz4ogzd9OHYhoGRXxG4nZEy?=
 =?us-ascii?Q?ZxUV/EFdiZivHp/W5BfbRY/p/hCCAUP1M2/jXfSQKamEvfjOZWl11um4CQ5A?=
 =?us-ascii?Q?Jxyb5ohUbDb/exujIprmf8bg/9XUqCpad/9fhtGCH+ZrnVTt66Mx9oKAwxc0?=
 =?us-ascii?Q?lCMuZ1aXMKSrHmQ2RutdbHsu0PQm50eV9yfZGV0LpKe/YU2Vdw4g9K+zmRdp?=
 =?us-ascii?Q?J6zMpP0tk3wK7Dt+asHuDTinQ1V5CgoNNmV8VRbPUbFF/byPq+1J?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 31bf1f89-e174-499f-abbf-08df4f70aa4f
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:02:22.7816
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H4y1IYSY6vEz+ogY8uRJqgs7JUJK2zG4zNIq6rKAyl8RBWFmwCagy/6cYm6Jkn2EQLPS8XcL/Zx6f9OJY3xLmvxNOO124arzcLZ10HVgBCKR3ruo7K/HcVNXqF5JuFEd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR04MB524225
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_220238_513086_96F61368 
X-CRM114-Status: GOOD (  10.70  )
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xu Yang <xu.yang_2@nxp.com>

The event IDs of several events for counters 9 and 10 were derived from
an earlier RM revision that contained incorrect values.

Update the driver to use the corrected event IDs from the latest RM.

 - eddrtq_pmon_ld_wrq1
 - eddrtq_pmon_3_4_full
 - eddrtq_pmon_misc_mrk
 - eddrtq_pmon_ld_rdq0

Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 SoC DDRC PMU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Xu Yang <xu.yang_2@nxp.com>
---
 drivers/perf/fsl_imx9_ddr_perf.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/perf/fsl_imx9_ddr_perf.c b/drivers/perf/fsl_imx9_ddr_perf.c
index a3d9287fc774..fae0e5ca24fa 100644
--- a/drivers/perf/fsl_imx9_ddr_perf.c
+++ b/drivers/perf/fsl_imx9_ddr_perf.c
@@ -313,12 +313,12 @@ static struct attribute *ddr_perf_events_attrs[] = {
 	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_1_4_full, ID(8, 65)),
 
 	/* counter9 specific events */
-	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_ld_wrq1, ID(9, 65)),
-	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_3_4_full, ID(9, 66)),
+	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_ld_wrq1, ID(9, 64)),
+	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_3_4_full, ID(9, 65)),
 
 	/* counter10 specific events */
-	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_misc_mrk, ID(10, 65)),
-	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_ld_rdq0, ID(10, 66)),
+	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_misc_mrk, ID(10, 64)),
+	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_ld_rdq0, ID(10, 65)),
 	NULL,
 };
 
-- 
2.34.1


