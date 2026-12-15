Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5CF606A331
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gui8V75Y;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qpyDtoPQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=chZcfqt2gHs0A13r50IikYQRgBGcv8kFAkmP5vmVGHQ=; b=gui8V75YMlNkRt
	cm4peFcFPo/xdpOk/BbrC40s7mprUAPr5+6WvU+s3QfyQa+mcMPPM+xWVpmKoogvmNaUro+KNDza/
	wGflroTeWXZ0zYGZJeIkSgGIHvwaxdhkclFyClndfUwSe+/O/NifsJghUWzoZruhWLlA9K0QDJ+Ik
	wFb8QETTxlvFt77yUYI4MMzShnfyFI+eXmLE7XNCi5eQMjkNYQRvujT8bMTlPQCg4zmmlvx+I1D02
	40CUIeW5Q903wp+SdUFZhGzQrsSSBXtZ45jY90vA74hZxalgtuhSP9XhmZwdbVo+vd7YXTl14TMbJ
	LHD6M1rJean9HykV1tqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOcX-0000000A1H7-3eSe;
	Tue, 15 Dec 2026 09:14:53 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOcI-0000000A19g-34pc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:14:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=homcPDWqZpunCLdfZOSIaicaOqyVCzIZw674QwOu4lZHXW0RrKTHsWl3ydkUnrFx6s5t5JD2Dv/RRd3vgIgVunelZfVsEBpikDdLLdmFWGxFIi0V7NP5SHkiB0F1q1Fpo3qOh1qmLB79uAHP6F9AlgXUmdTW1vC4RgUhMrJJF8yCfMoLIoL/mou6f25poI1HZs/0p0qyqWf2yMOh/VC+OnS6plkgIb9MrfzYXrzub0ESdgAM85FCm2sDjAtDxdMnadp2ZDYxoaV3hgD6nPYdce1NWaSPOEqAnsxs1ce9ZjRt5w883izvKtDhqQU/RJTWMbl2qQ6QPj71lGoibg2K8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=chZcfqt2gHs0A13r50IikYQRgBGcv8kFAkmP5vmVGHQ=;
 b=FOlxqlD7AMEHpZ1eVxjy0ZdmfuKwlXb/ljKMUJd+6yL0fxM3wnWV/nUiz9++yqKRArEI33PyPxlynANVGRX6Bc6ohS7aj89eR+prmPFiLuIveN3KkgVqWQ/YBMTRcZeki2iTP1VZTqUVat90iQTd8ufgY1ISnoBIDiOgE30/sslttIxd+snL1rsX7AqGbFfj189lZcH5lzczjROJCACU8evH5KthL5K4vDsY/hgaCZX79S3BuGAz7NMBwkmMnP6SOARKFkUcsujmNCMyXcdIwdgF/ghiCy93UdPd6o6E1mTGifB3CWOv+Jflr4kABzrwWcf+fxXSSl4xZ1XMF4LSVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=chZcfqt2gHs0A13r50IikYQRgBGcv8kFAkmP5vmVGHQ=;
 b=qpyDtoPQXZLjqe0A1sJLCNuq62WpEetcStm7V0PZT3o24I+fC/Q+24Yjts2rhjbvd4EY0zoUjSRqqNc16idW1dERwE1PCOMcv4wlq0IaGETWbLOTtS1KhCb0bgnVeNeb2L0erjCh+yIjQpgC4/e8MBVpiIGFWaENZ2w8iFcgvWwvVyqa44uPEAWjWpGI5c4K9B8j0zUlixI42MIyW7A10hi0wq89YswJ0UXU7NP6ITeg9tNVhp3E2YSggL/uvpQlTh1lpyM8RvxkpmeuW6LsGD35e6Zlr3Jsq6+TM0XdsrOQ9KumUd9S/20leLmdIMQ4Ln9pwxSZtQN4ZCYxdg5Uyg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by VI0PR04MB12113.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:14:32 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:14:32 +0000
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
Subject: [PATCH v4 net-next 12/14] net: enetc: convert ntmp_ect_update_entry() to the generic update helper
Date: Tue, 15 Dec 2026 17:18:29 +0800
Message-Id: <20261215091831.3522881-13-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
References: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0212.apcprd04.prod.outlook.com
 (2603:1096:4:187::8) To VE1PR04MB7216.eurprd04.prod.outlook.com
 (2603:10a6:800:1b0::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|VI0PR04MB12113:EE_
X-MS-PublicTrafficType: Email
client-request-id: 60360d3f-2a9d-4897-9bae-6e7e1756e066
request-id: 64ce2d7d-43b0-4f3e-fecd-08df5a8bd456
X-MS-Office365-Filtering-Correlation-Id: 64ce2d7d-43b0-4f3e-fecd-08df5a8bd456
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|7416014|376014|1800799024|23010399003|366016|56012099006|11063799006|921020|22082099003|18002099003|261021123027099003|261028144727099003|261102123227099003|261102130727099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: xrC6yj6InP6/uF2cJtDWnY8Qp9qlSKeY3W+XDGgi8RaxJCQwRgPJgRLRp0ogBuEJO7ikXVMvY6tD8oujTE46laLa6OWd8OQsEAHdv6nQ7UcxRRt6AFyQjd9+gQ0zD5ir1ARoGTcV5lAxHlXsAnvjd4EDPNEYr+cfqVc7mXieHZhd9wO/uGt8WtIvaY4Xs8caAJcPjsffjuYg45XwxWQsfQDmUsR4A2bAKRfrn6clzEFw0ImS3a2Ndq1TDhBt03q2LFxJEWdNK87NCVTHRpI8dzm6CjBBa096+SRclK0n72xbFqLmf8Bf9SZWKuvjwdMAQGfSqNw+qsdR/UYQsM8X8dGTXNzEXOT283wOa3SDkLn4YVWQYJohDIjWe5lbrloP2L+7kAHrfHqxa4tiGs6jbWe8ncQrpii/5I4RvdzeA4vvw7pgKMYg+bj7vfIlVPnEdTQ5jvqlGHOlottqjijT8U1E5yrcUpVT4MdsQ1/C1p5GfGfS0ELWvAtHrCrwNfrVQ2zKv2D6avir4Id74iHPf8TH3dMmF+sjkh2E2MWdQmBRu29Y28WZDok5T4fP+diX2uxWe9vXyrmZspTwL8DK2hwZ++FNnoiQApvOSOqLiR8mqgWaWg21NKDf8maF7J1r05j/3/RpAyjU4jXYkdosDhbDWSdzTExBfsMLltTB8bbKMnXY6c1yDwl3sJ8dRGeK6fgpRmz5DWFTaPnxJ/vq6w==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(921020)(22082099003)(18002099003)(261021123027099003)(261028144727099003)(261102123227099003)(261102130727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DqAnhN6bvjjt5mV4Od7yhxzm8hehvL6lHKswGI+tA9/rafFLpn++htFSfo+Z?=
 =?us-ascii?Q?p2rjpKqlNBvcBLwnZvGuZGBqJtyzuIu3M/ajOb1cneHouKrjat+rOQ3Mua9i?=
 =?us-ascii?Q?c7Sp9GdDolfJOuwfrlGaSGmJjjlQFYFMnCg2MsYgCScIxXezAO8yfV5g9le2?=
 =?us-ascii?Q?V9waPXaMvkjRgLu8b/xClyUPa41r6WOldEb3Z+LrzUoVg75X9u1MQ77HjxGQ?=
 =?us-ascii?Q?3jgu8w6OADXOJi8ZsaJ0yFELXfymtuRf/1MLjDZPMPm9HCWTMHc3G2IxtwWe?=
 =?us-ascii?Q?+m57XLQIMaTNl8u2RDwl0SQw9aR1zLWjZwknbn9S67XwnmKz+cDinxmwyIMR?=
 =?us-ascii?Q?oQtP42RQbkrc1cGeUIkD6MihMcrKaJw70G988MieQmM9TnVSB/bP8q5aGmc9?=
 =?us-ascii?Q?KssEuQnjdARbmRr0HBTRaZCvylrAEpAv8QLSlHuPMtyS6s7OMXXXgNLDDMZ9?=
 =?us-ascii?Q?z+KmFz7kCwsvwpQGOraTzt/eBHKBm933Sei54jJPrQI1gpsZlDd5Bs7FQGRP?=
 =?us-ascii?Q?PijC5ElGVHeLgSVwP54g/Eig42HO+JdNrTGFZk6xrBnudHeRrmLyRaNsuEWz?=
 =?us-ascii?Q?/dyV196aSRfMKwgQNrOqg6b2VpdyBckl4G0tpA6d792flMGRjCeOPVxuBXVb?=
 =?us-ascii?Q?bthdR9UZMgAnEU5XTPG2KOUS/ZY9AscXEJQaRfrhZu5sY3qTajCo1pRnBO81?=
 =?us-ascii?Q?8pOSRBp+2AgnyajCgwUtYtyGhf24ZAPaG9BsWIfOgd4uRkmf9jKBehNm+YRa?=
 =?us-ascii?Q?3NTksL5DM1aQ1OkrBYjdNf+pe+C19NtS/1unHOqrOYINpvHZOevciPruyBQ2?=
 =?us-ascii?Q?nf5KxY0gfkFDC1chV/XWbTuLmOPftn5IfNobDiktPgrUbxtJnJbUggH+4B/h?=
 =?us-ascii?Q?rxE8UX9WSspQ9t+LIX9i5f1Si/SMtI9TO3jpZNg3ml8xUdBHv1+B0fOWAXtd?=
 =?us-ascii?Q?M+s/No+VscezAHOQXgBPK/egbdPDwejhfXRnhG1L4Thw/9IMvyRA2NgodGGM?=
 =?us-ascii?Q?Cu1mQ4Axxa4tg/P3DJxhGb4J+6F1dZ4f+kg26IQEsvzcmATuYya4skvF5twr?=
 =?us-ascii?Q?EIJGvaE95GlXDJb5Sm23lHod9SavCmnX2nxUg7Ps3fApeg039W9GeIuTfTJu?=
 =?us-ascii?Q?mBNdWcFl/I1K2h0kEF/PsquLfkpmv9iODz3TJW2DEY0EtK0xClOlWpND8Rxm?=
 =?us-ascii?Q?/VZ6vPl9NcYs56x2MiR7Im7An6jm1dJeYvTniKnrna1IT8oLlKcno8ekEWid?=
 =?us-ascii?Q?08X3TDDpUht/bjpntcCEDATiL5k7h5FCYoyNo83anJr4gDhyqgT/XTGAwa5P?=
 =?us-ascii?Q?s6gQMauWlPgmYsmg48uHkmDXdy2E0+lI8f9rquFebCtruiehriCzi3nVeUkE?=
 =?us-ascii?Q?4GbbpmSeqhv31JLPpRSNtPDBLN6Ls6KasDPk/MlRhyDdd4XHuHMTnvsTps3v?=
 =?us-ascii?Q?kJWUhaFxrdSvf+/26LuiwSYYXoDZmJL+7KcmKMjfg/iLHihYuvQ1J+kPi757?=
 =?us-ascii?Q?ATaPzj5YkOGLPgGRQFmEGsKM7Nqa+onojFch39mqT+22Wo28e5lqSc4IGyTA?=
 =?us-ascii?Q?GAFQ9kw1VOgosXTJk7dZ9S2qUIMMDQCN0KX5wBB9g2f5DYuU0+sztGEkp4L4?=
 =?us-ascii?Q?Fsr7f4nz+EyaJv9StoSiWKqQTmDyaAq7gRyHtlN6rEx+gsyBh1v3HPxJ7Qxr?=
 =?us-ascii?Q?x4iEgWhsC6DiWHJSzd0zfoIlep0HJA+6fWCuWi2es5DgFCWj22zwsYtXkeR5?=
 =?us-ascii?Q?84VQxfU1JH0RjixDBQta5EPV63VVz9pzCpmL/e5oiRgjWegzpF8S?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 64ce2d7d-43b0-4f3e-fecd-08df5a8bd456
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:14:32.0562
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CjQ1wl3B9ZU8wKDLcu/fLK4suxd0/2HnG2A3o4L83AZVU37vOo3UD58vr9IxyaX7qtraNfNgVv2q0GVz6EY/UJLl9Go5Bj/B5MDhygikjFK3IIovqnG5s2/cSVq8SdLM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12113
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_011438_824982_33597F2D 
X-CRM114-Status: GOOD (  12.01  )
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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


