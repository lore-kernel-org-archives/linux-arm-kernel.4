Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32811606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 03:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aY7HwfkO;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ex51gIrR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=chZcfqt2gHs0A13r50IikYQRgBGcv8kFAkmP5vmVGHQ=; b=aY7HwfkO5w5mRx
	IyHYXHdl45/mLd/XDKT3WXJ1b4BHozndJBs3Z6wK7XKx1mKox0k5dNBdRqcqBwFDaR1B15529/Tln
	22NIuGIlzfx0B4zS6cgVxRwY1DUqON5kTDLinsdOkNaYM8k8FiOQkrW3Qv+7eRa9m+f8BhSgS23IE
	CyyxxzAYCRIKXWLpnyrPEB0lDPagHWTJL3aLkM4h+EpWrloW3fQ3KsURUFLvcQeFCCknIXhFTHd9S
	n9mC11R7KdELGQraYPEvlXGIQfO01GnPkaDFZzf6+019tPzqE4YR8sUHaHr/1NVcS85tW+yt62kib
	dIGrEHfywRuoFoM7F21g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOHV-000000015YB-3LjP;
	Fri, 18 Dec 2026 03:05:17 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOHD-000000015M6-0xP8
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 03:05:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ap/geyTfSgoY/vYZXCxA1yZyQ9CD9v00b1QdY6icjsTKIqi2FylglbdgeERzHwJiunppUVkKrwBaUG2tDd22Zp6tV5j8T2YX4ir5h0IRP5Yeevuag6SEjBl8s4dnc1vCbAaVPbBB/Foe/L6KIDWBInTc4NuMtHivEMZ+rNFbNDCr+MGHrj7QB5ENnwCBbIvsAkyHBN4Zbz+V9pfOCUbkcubCxiMaVt8zRoK893CyyfO/+etv4euvLscCHrprgbzK0IPYUrdMHoz8c5uSyYfm4eble+oG7U0jnN/AhHThAI53vU0n7qgYTO7R+xZXKzHy2uJpwq3CWeu4iUnp0v1y9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=chZcfqt2gHs0A13r50IikYQRgBGcv8kFAkmP5vmVGHQ=;
 b=Hi6JetDRAB8m/UJgUq89OOptMHbJaCkKkv++xMF5JqAjCPPJMOdD035R8rdzChwuLt6BBiaeCyj8oTKsdMu85Izd2bZ1hZTNiFOv9/x5vW76+oTv5pAvPIj1E1cKV/GViFb/CpG0g5b6yXr6fNMIvTfjBEf0+78yqUVULkU+mgf/3YcMlWO+LiwPAyB7ySOApL5bE7l38Q8XG5yCFD5JZiLHGRuHGHedB4MUtsPIZS6/5JNxuffdQr66yoropvXILM/f4MIOYDUBBWmBZ6L4qDnqand3ZMBBQbeHkkr02lu3qQa9/LcU8l7PRdbMFkm3WocFb1uDWs6pejB8tlTQTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=chZcfqt2gHs0A13r50IikYQRgBGcv8kFAkmP5vmVGHQ=;
 b=ex51gIrR7FfHoSfsIiCItbDTcV6jWK0ErUXyq5aAY7sAGdlPbMyMz1+FtXcm0LMMGnQMB8TGmkgqj9PR2w7jug5BfVkGpKlpyzVOtFqwxpEeP9mS5O4JU7ZH+3zUMH50P+/jiuT69we6N72gFYeDaALH5yPKEkUruf/Phx33Ns4D51xLwnCd9ANe/zfmC5YEg6zO8ji8rc7VSxCxJwOMYWkxbFqGNWJ5NuFrKDXanhgV4SUw0Tvry2nrAAabZz+rzVtAhwM6+IFaa/xM7k8DMa4dgsI92q7Gr7O62g66NYLoM/ahyppdGGpWOcyDinirT/VYQX2906uvoXbOBxWZSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by PA1PR04MB10891.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:04:55 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:04:54 +0000
From: wei.fang@oss.nxp.com
To: xiaoning.wang@nxp.com,
	claudiu.manoil@nxp.com,
	vladimir.oltean@nxp.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	chleroy@kernel.org,
	richardcochran@gmail.com,
	andrew+netdev@lunn.ch
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 net-next 12/14] net: enetc: convert ntmp_ect_update_entry() to the generic update helper
Date: Fri, 18 Dec 2026 11:08:39 +0800
Message-Id: <20261218030841.2664848-13-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0026.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::13)
 To VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|PA1PR04MB10891:EE_
X-MS-PublicTrafficType: Email
client-request-id: 89666048-b88c-4a0d-b566-60b17b04d73f
request-id: f036609f-b000-45ff-47fa-08df5cb3b0d3
X-MS-Office365-Filtering-Correlation-Id: f036609f-b000-45ff-47fa-08df5cb3b0d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|19092799006|366016|23010399003|11063799006|921020|22082099003|18002099003|10067099003|261102130727099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: 3NyclN4KCkpZGKAKCvsQkiayRfvDE6YJVvhOoCjk5WRf7QUbM3++fMY8btAEB14QooKiko4IbFEflLv01A0wotzT6jOJRM8J9yHddYqAId0q3uabTAQkj2fD7TaRhwSFD9igICPTb0aT7MkEguoSG4Ck+HRNuHgQye0ncw1dySQ8HIbtRP3XLwzD0vcR36nuqZfR2QcXltZ9AFRreA7hXcSrHsyu7JpDrkaFXq/jgpH1Rh4kcW4k/6UkcoKjPnnBa4K1VGS57bZVSRsL5IgDPjx+Z5b2npP0Xkl58u9rAFD8bMauZy/+RgF87BhJOrVNksBtcYvZfjL9Hli3PihAf2kpDu7x02neAuJDk/1IC6rlfEKBCT2bBC3N8ZkLJ8NChYwGw7odR5sFhrubwDGwbL6BZ9LBF1LAvJRngviEwOBdSyWo0u3nVvwbaYkS1YfUUEuqQsVQWCyD1l7GGPKCfEsh3e5ipKZU+MidzoB82vp9sP0tK7AbgnelWMJczuUcBZbSfaOZ8JTmWAbR/Bq+lwYMsSmWec7Q5Iod4DaXRj6B9FQd+22PO+JYU5BQhsFQYvWfSIzfYnfrtlndzji+5DQzjK5vZ418PwO8DH8Bmt3u7rKnhZpHLCExja8tLAP/yiV/q4Y9yC4EzdFv05A7pR6Du2EdgA8WPnFTICRRVULEIAx63PR/EIxwuMZDBPZ/7OJuuaQFK4F/wnOaDyzHDQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(19092799006)(366016)(23010399003)(11063799006)(921020)(22082099003)(18002099003)(10067099003)(261102130727099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?e14CzRTSXQZgYoQie0hm8nlbS0WQanlX5J8N7e1fUUnqod3fXNySLsztk0d7?=
 =?us-ascii?Q?81Xsi05PbO3Vj8WuDZItsk1skzOAIefHsPflFt6lPgv41FK+tlRRuHYw1W+i?=
 =?us-ascii?Q?VTpsSurfl4V0wn5HCSnll5mhzmjxCkghTBGaTrWhnLs/7NEk9MmPalNIoqtZ?=
 =?us-ascii?Q?l+92pyU4KPKdeynEG7ZNOsPwu0OtVDCvB0WTrpqA4xiWiOI+roFStTxnod9G?=
 =?us-ascii?Q?kvtV9eUCK/glJvGBxF4MvJ7dndg8oJbdy7X3dm6a1BshbIhjuldJLDcr+84T?=
 =?us-ascii?Q?OsmO+XbN34ZzhgRy+055Kr1OPRXQnvy+kb/tJqhPiyIEbjzpXTNCDUyC6TC4?=
 =?us-ascii?Q?14Pd/0oAfNhfK3+iE600BPJVojK8O+O6Q45gUpvCUERdVRnPcCOCiB6RnoOl?=
 =?us-ascii?Q?brJCeSmDjmn7Eso9etWKOZqWsywPi9r/uIxvMGsxOVqXFGQiwii3QavlFkbf?=
 =?us-ascii?Q?po4LgJJHmqHthpVe2GHQNouAWMbZCYBeYh839Oz49g1Sb/n/j9w13EeK38bF?=
 =?us-ascii?Q?IsV3k896CWTVyOOdnp2Xo+fc11f/JYEbnRXNAr4Q1cQnB9yA77wazetfXx7B?=
 =?us-ascii?Q?qsDf9hiGTEyRAGkQJJVYLwdleJar5Ve45vLpRP1/mhE0RftLKK/vhA1Nom2z?=
 =?us-ascii?Q?DQ7y2Z0qdPt3p7uUTKgfKubSajyXnVfJPf3KL8Rk9k5A5UQ4cz5KhxL/wPfh?=
 =?us-ascii?Q?DLQn+pvO2GQ4LCCcpQsV3fUAPfVwViU61MzjRSeb+n/TmiWYDMSzw/RX9L6m?=
 =?us-ascii?Q?UhgOJvtKl6srj4y0AkAn+Rgmb2jfWFvha7Ua1WM2gtUAEcK+Ee2C8nRbv7kW?=
 =?us-ascii?Q?HQfQvOhz1L8TplcvxfEZiA6hjLH+JKNVSQyGaVYVCy4Q5bZFQ53mnLKqm6a7?=
 =?us-ascii?Q?yuDOXeysXVDnRZJ0lcm4z7+R5qU3b8RliPwc8T2J0EoQcobAywxFQSljhVn2?=
 =?us-ascii?Q?bpWP1gtehofeX6/q3sviicfcYRDtrGbi0O3J6eI27j+YiwqPUWhZh4GM/eSN?=
 =?us-ascii?Q?EByEROrL2PPeMQysbEtSsq+PYIAzsXKOeK6ZHtIXinldjJY8bnFG5PiFWlJV?=
 =?us-ascii?Q?hCkR0+pVcWRTDzv6oW1kY+5g9IgIY5EC0+5DLkaTXAC0OYckCY8LX04CrNHH?=
 =?us-ascii?Q?b/chOy7Jl07N/k2kavHNpvZpC7WBvIROnY6mJzTF0e+8upj7ky2droY0e9sY?=
 =?us-ascii?Q?kbtw+o6TaldJNdEFf2TKokI6Uq/hL1FHLVTIydeM1wHw4aDclG1CqxZ+6h9x?=
 =?us-ascii?Q?LbyPKbP0sXFk1WgMqav4KWGkDdKQz1CKufbhUFuWf9Ia7E2X38uoa4BP0g3X?=
 =?us-ascii?Q?Kg7LiSOs4iskS70vtkGdJXzpRlVDzBNlHFUyZv5wjr5J0H41lNRBbMJUHxWN?=
 =?us-ascii?Q?oUHUJkHoXbOx6jYxYQzLczstCIT443kQhEuT4dMuo3zMrWZUSd9KiOOXUvfG?=
 =?us-ascii?Q?p3nSpk4gtpzVFTVxf/ldnWXxB8N74ogg0Mm0w7fnVbI3XI2EObBVGHlcoulC?=
 =?us-ascii?Q?4OOSho1JKfe6kQg9xJdP297eICdMRlyteALRDCOudM3/ygiAGehvB/aZgwIY?=
 =?us-ascii?Q?eBrrWAXf/16JNZqn/2H5yLu5TZIxXDY8NMwn39zWDAX95eNEGpFVoXADH4+Y?=
 =?us-ascii?Q?kWwp8/ru8sc5AsjGdmoD63p+m6nfEfLWnU+AjxBunwzu4MsWeDCV46bSIwNt?=
 =?us-ascii?Q?ABOAiAZ/q0uj8t/zRSmf0Q9npP2jbbrobvVjG57lRh+xFhMVUOAfDky7LO8U?=
 =?us-ascii?Q?EcMhYTN2MNG06WZzTovNBkDlJvtRpW8uXl4sxuzK4b0J6QspZCms?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f036609f-b000-45ff-47fa-08df5cb3b0d3
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:04:54.6497
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YHxsFjT1qObVHfee75ttr6KMdvuIamrbZPMScPEp4Il5x7fotgktRjgW0RcrucQIB0HUjPjZ0zYT4HJTKju12m5n4X+4ULlKzwvXhf+TclHxlnnm252pt999TLdaC1yo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10891
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_190459_412133_76DBC0F3 
X-CRM114-Status: GOOD (  11.79  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

ntmp_ect_update_entry() still open-codes the update sequence while the
other tables now route through ntmp_update_entry_by_id(). To let the
Egress Count Table (ECT) reuse the generic helper, it needs a table ops
instance.

Add ect_ops_v0 and register it in ntmp_table_ops(). The ECT is a static
bounded-index table whose entries are always present, so it has no "Add"
operation, and its "Update" only resets the counter with no CFGE_DATA to
carry, hence its pack() callback is empty. Convert ntmp_ect_update_entry()
to call ntmp_update_entry_by_id(), which removes the duplicated
boilerplate.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 58 ++++++++++-----------
 1 file changed, 29 insertions(+), 29 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index a892b0903f11c..fcdbcdc2c5481 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -608,6 +608,31 @@ static const struct ntmp_tbl_ops *ntmp_get_ett_ops(u8 version)
 	}
 }
 
+static void ntmp_ect_pack_v0(const void *entry, void *buf, int access_method)
+{
+	/* Egress Count table is a static bounded index table, its entries
+	 * are always present, so it does not support "Add" operation. The
+	 * "Update" operation only resets the counter, so there is no
+	 * CFGE_DATA to be updated. Therefore, there's no need to pack any
+	 * data here.
+	 */
+}
+
+static const struct ntmp_tbl_ops ect_ops_v0 = {
+	.req_ua_len = sizeof(struct ntmp_req_by_eid),
+	.pack = ntmp_ect_pack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_ect_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &ect_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static void ntmp_bpt_pack_v0(const void *entry, void *buf, int access_method)
 {
 	const struct bpt_entry_data *_entry = entry;
@@ -653,6 +678,8 @@ static const struct ntmp_tbl_ops *ntmp_table_ops(int tbl_id, u8 version)
 		return ntmp_get_vft_ops(version);
 	case NTMP_ETT_ID:
 		return ntmp_get_ett_ops(version);
+	case NTMP_ECT_ID:
+		return ntmp_get_ect_ops(version);
 	case NTMP_BPT_ID:
 		return ntmp_get_bpt_ops(version);
 	default:
@@ -1590,35 +1617,8 @@ EXPORT_SYMBOL_GPL(ntmp_ett_delete_entry);
  */
 int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id)
 {
-	struct ntmp_req_by_eid *req;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	int err;
-
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
-	if (err)
-		return err;
-
-	/* Request data */
-	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_ECT_ID], 0,
-			  ECT_UA_STSEU, entry_id);
-
-	/* Request header */
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_ECT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev,
-			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ECT_ID), entry_id, ERR_PTR(err));
-
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_update_entry_by_id(user, NTMP_ECT_ID, entry_id, NULL,
+				       ECT_UA_STSEU, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_ect_update_entry);
 
-- 
2.34.1


