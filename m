Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48DD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ycv3Kvll;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=iE+BSY2E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3Ut11D46SHyitXbz1YYSYNT4orYqhWZhRwh2NbljOz8=; b=Ycv3KvllxWG5QM
	u9mi5opSzbB18qN2JztCmYmoyAD7Hkb8SVKYL1XLXAkztHW2qmjWadF8+qc93tzCdX65o7DqibVUs
	8MMUYiGjU4LsnYSURBGxUHhIO0FNApYFDQmix06/RNapr82YFZddkPR127l3Ty/tKm0N//NatfBVC
	pvjKsFFDRLJY8wbt+2QqsGK7xz4RmjQ9/ccgW0d/k2vzu5OjDzYFM+4LMtoLlledUEcaumE0YOx69
	ilJZBX8yBIytn0jpCBYirqBQ9do+4BwuoWxTfxA0ftBYkmbSdC6U9drOZvZdCZCwkZnF5YeOdcY+Y
	YxSRy1vhayaE1+7fYJlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTRf-00000004qjO-3vF6;
	Mon, 07 Dec 2026 07:47:35 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTRT-00000004qWP-0cgN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 07:47:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JhxPZwyUnlS6XayU/DS26JF43FDmXLp/91F5fw9/f3ro4O2OR0n29NOgW388ZZDpPeDUiM3Yv5D8qYG6/VAuXfmc3BUopybRbDv7dqmYiVIPb8Ntk+j/6dvbJq7sYVFhYnmVpemZyy3EF5FWslw2V4T2a0+3VzVZy99jX7Aml6qylq7wQAEeulAkDuQrujTc8lUqaVTBc5Oe/pPhtv3cesDIZGRpOVW4r+L3VeR5wHuo4TCkceA+MZlGeF/OJ/JvuV6FyeILuPxeZVLsv19ACq62u6hmbEtzikNBsU4VH6M/Sf8s07SxfYzgTwk5I/EHUTUEhqAuP/WvQ/2B+5fr1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3Ut11D46SHyitXbz1YYSYNT4orYqhWZhRwh2NbljOz8=;
 b=AKidKB2+JVBHDJ0LMfIzv8/QDIC+aJFhm+eJ+JCbnDF9sQmgppK5AP7eGIZEkeIXpoMKQ3LaXuNu84MkNmgV3nfpNqwS5iLR5Wie/aZ79XLYJ22f8s9+77llaVXPmcLrIiNEpFUzhxw182VTptEuxNpne6N3GwZButmz/WoQjt6gKd73bSEBt3dDXA3etkrvoQWXNNCwx86QY3uOTKXe07K1FLujP10SCFlET6G1FxjPw3TWJpcLHqbRtMLfdT1YKhNlwSgrS/QzeDSr7GzPkfXSOFITAyeX/93jh5H8KX+4lrR21cgLSUxhN5AHOfMWyNH1ecisN82NxzoASWBCdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3Ut11D46SHyitXbz1YYSYNT4orYqhWZhRwh2NbljOz8=;
 b=iE+BSY2ECO7FzoMu+3Ku7IijtI6xE/MYTF7pEzuHCjQzRw6W7/GPBUkaFQ/yVQ8BXre8LrZ2D6s7CkU80YRtd637isJv7/Wir7RbtzHjjX8WedYsSgo2U4kNKByv0R4qKGoeyzU0bmiISDiP2EuAjXa4Jg7TqTJzO2GtjigJHYMCFIOpimbG7sE7+wou2c4wA52YCkpLsFsoth73qqWv5EYukxK5SbllAzzmRQdDgKLUb7i9thKHLSyjOd39BDNzlXgyLR155tYkjjiEuh8lbYCI2W7x4LerxWzTe4Ymc2fPwrlFu8Stu3MTKbLjYYAZMH+GbUKtL6MlkHJGRBOF7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by PA2PR04MB10515.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 07:47:17 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:47:16 +0000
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
Subject: [PATCH v2 net-next 13/14] net: enetc: add a generic helper to add an NTMP entry by key
Date: Mon,  7 Dec 2026 15:51:06 +0800
Message-Id: <20261207075107.1711731-14-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0155.apcprd02.prod.outlook.com
 (2603:1096:4:c9::18) To VE1PR04MB7216.eurprd04.prod.outlook.com
 (2603:10a6:800:1b0::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|PA2PR04MB10515:EE_
X-MS-PublicTrafficType: Email
client-request-id: 28893e71-556b-4665-8eb7-1479623511fb
request-id: 1fa08c45-b018-42d0-6465-08df54365093
X-MS-Office365-Filtering-Correlation-Id: 1fa08c45-b018-42d0-6465-08df54365093
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|7416014|18002099003|22082099003|921020|10067099003|56012099006|261028144727099003|261026121527099003|261102130727099003|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: Ckfa/Ag1jwWUj27mSedii4tLKuehiz5Zp6LITK89TIYPt8HaRFbHqK/kZdLqZenuqj/7LkxL2aTLbaXodyyMNrTNAh8hWW6lFvuMVCz7jUsGMBmiL+lzyxexnsz/D02YKqEaFUCOhyqOqXccu6QLeucbwEk2FKJoBTVNBLqaz3TQe6C/ilwa7U8BCu+BDVTqA4dRLTq9RuyN41VuHqL7gLBo47t7PNsaMkoJwRCmAi1w9CwfMhjUaKWnGRbquTFkB2pLj6M2KVgXAjcmZkoQhdkx1e9GZPUumB/upJdJ5aJzqUPUdBAfelCZMOx/psyNjgz6xFqM64dszM+HROI89BppiAFoksUdQOLTgWY68rpLavgqfPE1T1sV8P3xKBd2dCDnpBvR1EW30ONXTnHPEkFhTomikECHh+sUb1BJzcL4Q1QG8RC1ksddrUZoOSIp8HmsO6ZJQWEzUNwgzLrJ4jkiPv6r8GBfEULYuepqsI05oXAKPlieTsjFo0cCCIFdaLIrn5GT0ucehskGyYDu/Uru8Q2XkuwUr/qd9bYKkazKjHem/CdYSfa08t4xTCdLcIhKx1Uch0QrcFDHpdsAYRT4VhAWrMq+oaRyrbj/yttrlV/gsm/fbey2jP1cuLb5TAUPCGX7c+GYjI6R+ouMbFAPjyqpAKn93w+gOmbUhgHRtltiyEI04NZQsS9vknp1OcNKTUs/bf8tJTUADMBMHQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(7416014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102130727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KpSpDF04PFIFQLscuf1GlaeemdRtno9c67c44Y77aR/aVnptAr3ei8C7hRWZ?=
 =?us-ascii?Q?lVmNOuTp2KstYf0JS/6Rt40N0UE/CPx6iQpSb8nZ8m86ebs38L38CsWDwt8S?=
 =?us-ascii?Q?ezca+Q9IYt43XHe9KlrTzoQZEEI03+ZXppEJP4mTjTlPt6wA0d6q3ldLjXBg?=
 =?us-ascii?Q?ri5r5qLb4VgdEyeFNSFWa5wSbnV9mc/lZcdJhjGCF3UzLKsAaJB/2DKOJvJc?=
 =?us-ascii?Q?6aIpOCYqGLOxPODTphukmukOsROjDXk4GbVhlZ6FGeTPcXY1hUALDQaZ2cqC?=
 =?us-ascii?Q?wacIIEktNHUfFB4rLF+DoQ6PP8THme/jXDhoxLrK7n16HV4QaSjZLITn4s71?=
 =?us-ascii?Q?ka9bgeZEYKVPyGoxRef9M9w3IPyhkLHKNmWr+zsbbrKeEncC1YoewJ1F95k7?=
 =?us-ascii?Q?urisxE/9eJ/K/pwP0NqDpXE/NU7kBFZkVR/1U1Dc5GByo0HTE1NqzBNxIfQR?=
 =?us-ascii?Q?jU/GUVJS5enYZmiD4Za4eWMda+dSeLEXZM1pQHx9b/D3DNyM9tolJC6e5PSG?=
 =?us-ascii?Q?KpA2qROxZelhu/NuvKeVI7XkbnllfA6MBZiot8dkl3/KBjm/0n+UVkqP8tMF?=
 =?us-ascii?Q?B4sCKKUxbN4BDozRqstkTa3k014KKqWCrc4t5QMyYJamEVuJMzSpV1ChxQzJ?=
 =?us-ascii?Q?mhTcL0WHcKvCtrdK0Nt30WSc9sWXb3wTdzOCG4YaC57xRnfhnudIVZX0PhHb?=
 =?us-ascii?Q?KhUNuagUS0vT7/7RCRuaXQYFvDUCAD/s0ybgiVPHoKUm6cwtUVkkQSHwZOqp?=
 =?us-ascii?Q?e4tRHgTls/LwTVcrnwOYRq9Ec7v3Stm9/APLJPtK8wvRpBy19ys3GTwyuVsy?=
 =?us-ascii?Q?k17sEwEXI8hp6uRkHqyx4ypC8atyocay3cPG2Y9IJ4NkO08i1jlQU3A1Lfpg?=
 =?us-ascii?Q?8FCf+LP1lzZc2x6uRIxiH/r1WI4ildk3EhG0Zfo7Bl2tNMdyghaSJ+9Zoxd5?=
 =?us-ascii?Q?Zz8E3LWHdsCH3yHG0UvAqMT6CInYLC/iIcqUbaZO7MG1tMA6h4sQDDtdDc/6?=
 =?us-ascii?Q?Urkm/Jj76GNqKg/n3OCOSQCdzSkbWPBAY0Ct8kebw0BhZI2IHUFuUB7MDqt2?=
 =?us-ascii?Q?0dVP53XLYyh1A1F8MiqGnBuGiedPNMz72tBfxqXswW/I1NObXLt2okYAz15N?=
 =?us-ascii?Q?goWIuOHEhxuGM+RVNmF1+5urd0HefUWpOpZa6/5FSI7m++76RdieirjSHM21?=
 =?us-ascii?Q?sx+8VYJamqEo8Pd4SYOl1OpKtz5ZvnWf1rex2G1vwJXQnfSafjCPzWPO7P91?=
 =?us-ascii?Q?K0P67dAtfD5Cfg5KoWcBFdgltVXDaiJ2f+vxW/6X6nrsQIPnE0qXZNkzAMWQ?=
 =?us-ascii?Q?PDd72oNw660mhEEqAsY72Cjw4YSBozvqxGOstIxGCxAeUEXM1M4nMqtTbFU7?=
 =?us-ascii?Q?V1vSLFakN+MPIYfa4Yrv6qso0TEqiOgHEimsz3k0Ochtwj8Lqz1byuZgCCEs?=
 =?us-ascii?Q?MJwv0qTYrM8y3mRQuC5k8Z3iP4bg7gewLcSZhWlwLI3jDqJdD9DZ8hSsvOWc?=
 =?us-ascii?Q?nh1IUJYGh6WiuTvwzM232W2cjjLazSODu4eUR0s3a6y4JT0xiBkyvF10N5L4?=
 =?us-ascii?Q?GDGrYM5RBCE+NY+zb4CAydCrVEAL7iV0ts7OBqJzIQrqPFBV0gmNBqDciIR6?=
 =?us-ascii?Q?n8brCx1gPmdGz/GitFzVoAHCMWqhqluuNHF7rIsL4BYTPaM0MwKx8c4e+meH?=
 =?us-ascii?Q?v+fyFGD5WwEpQChgI+xmT9oXp/4CIJgMEjEcEqaioZftFAeMzAviBLJB4vnd?=
 =?us-ascii?Q?6QvLiO1LjnJk5XaPKvibMNGOpz9Yf3Bhsko1KsRhxXtIM7ef9MdN?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fa08c45-b018-42d0-6465-08df54365093
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:47:16.9003
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sVFSy0JIyWtK/UP+NlKiubjqq9K/leUl6UKqGO2KjTa91QmFMXajO4Km0DlAkuoM/Q8wJmSEAgeim4mlXTlcmRed0mFZjIkFuFWukXa9PWk1vY9b+WhxbkyjWXHk7LwN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB10515
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_234723_398109_1DE59C1D 
X-CRM114-Status: GOOD (  22.70  )
X-Spam-Score: -1.0 (-)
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

Previously, ntmp_vft_add_entry() set the query action to 0, which meant
querying all information about the entry. However, this is unnecessary
because we only need to get the hardware-assigned entry ID. So the query
action is changed to NTMP_QA_ENTRY_ID.

Therefore, the Add operations for the IPFT, FDBT and VLAN filter tables
share the same logic: pack the request, issue the "Add then Query"
command so the hardware-allotted entry ID can be read back, and unpack
the response. Three separate functions open-coded this identical flow.

Add a generic ntmp_add_entry_by_key() helper that takes the table ID,
the update-actions mask and the access method, and convert
ntmp_ipft_add_entry(), ntmp_fdbt_add_entry() and ntmp_vft_add_entry()
into thin wrappers around it.

With the Add path moved out, ntmp_vft_set_entry() no longer needs to
handle both commands. Turn it into a dedicated ntmp_vft_update_entry()
that always issues NTMP_CMD_UPDATE, and drop the now-redundant command
argument. Also the entry parameter in ntmp_vft_update_entry() is changed
to const.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 254 ++++++++------------
 include/linux/fsl/ntmp.h                    |   2 +-
 2 files changed, 105 insertions(+), 151 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 12045f8ac9de9..4e3aa41ae826e 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -910,6 +910,73 @@ static int ntmp_query_entry_by_id(struct ntmp_user *user, int tbl_id,
 	return err;
 }
 
+/**
+ * ntmp_add_entry_by_key - add a new entry to a table by its key element
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry: the logical entry data to be packed into the request buffer, the
+ * hardware-allocated entry ID is read back into it on success
+ * @ua: update actions applied to the entry, 0 if none
+ * @access_method: how the key element is matched, either NTMP_AM_EXACT_KEY
+ * for tables matched by an exact key or NTMP_AM_TERNARY_KEY for tables
+ * matched by a masked (ternary) key
+ *
+ * A generic helper for tables that add a new entry by its key element. The
+ * entry ID of such tables is allocated by hardware, so it packs the entry
+ * data and issues an "Add and Query" command over a CBDR, so that the
+ * hardware-allocated entry ID can be read back and unpacked into @entry.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+static int ntmp_add_entry_by_key(struct ntmp_user *user, int tbl_id,
+				 void *entry, u16 ua, int access_method)
+{
+	u8 version = user->tbl_ver[tbl_id];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
+	struct netc_cbdr *cbdr;
+	union netc_cbd cbd;
+	void *buf;
+	u32 len;
+	int err;
+
+	ops = ntmp_table_ops(tbl_id, version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
+	if (err)
+		return err;
+
+	/* Request data */
+	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID, ua);
+	ops->pack(entry, buf, access_method);
+
+	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
+	/* The entry ID is allocated by hardware, so an "Add, followed by a
+	 * Query" operation is required to retrieve the entry ID from the
+	 * hardware.
+	 */
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, tbl_id,
+			      NTMP_CMD_AQ, access_method);
+
+	ntmp_select_and_lock_cbdr(user, &cbdr);
+	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err) {
+		dev_err(user->dev, "Failed to add %s entry, err: %pe\n",
+			ntmp_table_name(tbl_id), ERR_PTR(err));
+		goto unlock_cbdr;
+	}
+
+	ops->unpack(buf, entry, true);
+
+unlock_cbdr:
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
+}
+
 int ntmp_maft_add_entry(struct ntmp_user *user,
 			const struct maft_entry_data *entry)
 {
@@ -1029,51 +1096,9 @@ EXPORT_SYMBOL_GPL(ntmp_rsst_query_entry);
 int ntmp_ipft_add_entry(struct ntmp_user *user,
 			struct ipft_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_IPFT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	u32 len;
-	int err;
-
-	ops = ntmp_get_ipft_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Note that NTMP_GEN_UA_STSEU is used to reset the statistics of
-	 * the entry. The STSE_DATA is not present in the request data for
-	 * 'Add' operation.
-	 */
-	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID,
-		      NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU);
-	ops->pack(entry, buf, NTMP_AM_TERNARY_KEY);
-
-	len = NTMP_LEN(ops->req_ua_len, swcbd.size);
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_IPFT_ID,
-			      NTMP_CMD_AQ, NTMP_AM_TERNARY_KEY);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err) {
-		dev_err(user->dev, "Failed to add %s entry, err: %pe\n",
-			ntmp_table_name(NTMP_IPFT_ID), ERR_PTR(err));
-
-		goto unlock_cbdr;
-	}
-
-	ops->unpack(buf, entry, true);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_add_entry_by_key(user, NTMP_IPFT_ID, (void *)entry,
+				     NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU,
+				     NTMP_AM_TERNARY_KEY);
 }
 EXPORT_SYMBOL_GPL(ntmp_ipft_add_entry);
 
@@ -1105,50 +1130,8 @@ EXPORT_SYMBOL_GPL(ntmp_ipft_delete_entry);
 int ntmp_fdbt_add_entry(struct ntmp_user *user,
 			struct fdbt_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_FDBT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	u32 len;
-	int err;
-
-	ops = ntmp_get_fdbt_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Request data */
-	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID, NTMP_GEN_UA_CFGEU);
-	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
-
-	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
-	/* The entry ID is allotted by hardware, so we need to perform
-	 * a query action after the add action to get the entry ID from
-	 * hardware.
-	 */
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_FDBT_ID,
-			      NTMP_CMD_AQ, NTMP_AM_EXACT_KEY);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err) {
-		dev_err(user->dev, "Failed to add %s entry, err: %pe\n",
-			ntmp_table_name(NTMP_FDBT_ID), ERR_PTR(err));
-		goto unlock_cbdr;
-	}
-
-	ops->unpack(buf, entry, true);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_add_entry_by_key(user, NTMP_FDBT_ID, (void *)entry,
+				     NTMP_GEN_UA_CFGEU, NTMP_AM_EXACT_KEY);
 }
 EXPORT_SYMBOL_GPL(ntmp_fdbt_add_entry);
 
@@ -1419,17 +1402,34 @@ int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port)
 EXPORT_SYMBOL_GPL(ntmp_fdbt_delete_port_dynamic_entries);
 
 /**
- * ntmp_vft_set_entry - add an entry into the VLAN filter table or update
- * the configuration element data of the specified VLAN filter entry
+ * ntmp_vft_add_entry - add an entry into the VLAN filter table
+ * @user: target ntmp_user struct
+ * @entry: the entry data, entry->vid is the VLAN ID and the configuration
+ * element data provides the values. Since the entry ID is assigned by the
+ * hardware, so entry->entry_id is a returned value for the driver to use,
+ * the driver can update/delete/query the entry based on the entry_id.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+int ntmp_vft_add_entry(struct ntmp_user *user,
+		       struct vft_entry_data *entry)
+{
+	return ntmp_add_entry_by_key(user, NTMP_VFT_ID, (void *)entry,
+				     NTMP_GEN_UA_CFGEU, NTMP_AM_EXACT_KEY);
+}
+EXPORT_SYMBOL_GPL(ntmp_vft_add_entry);
+
+/**
+ * ntmp_vft_update_entry - update the configuration element data of the
+ * specified VLAN filter entry
  * @user: target ntmp_user struct
- * @cmd: command type, NTMP_CMD_AQ or NTMP_CMD_UPDATE
  * @entry: the entry data, entry->vid selects the VLAN filter entry and
- * the configuration element data provides the values
+ * the configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_vft_set_entry(struct ntmp_user *user, int cmd,
-			      struct vft_entry_data *entry)
+int ntmp_vft_update_entry(struct ntmp_user *user,
+			  const struct vft_entry_data *entry)
 {
 	u8 version = user->tbl_ver[NTMP_VFT_ID];
 	const struct ntmp_tbl_ops *ops;
@@ -1453,72 +1453,26 @@ static int ntmp_vft_set_entry(struct ntmp_user *user, int cmd,
 	ntmp_fill_crd(buf, version, 0, NTMP_GEN_UA_CFGEU);
 	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
 
-	/* Request header */
+	/* According to RM, the response data for the update command will
+	 * contain a STATUS field, even though it is a reserved field for
+	 * the update command. To accommodate future versions, the response
+	 * data length is directly set to resp_query_len, which is large
+	 * enough to store the STATUS field.
+	 */
 	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_VFT_ID,
-			      cmd, NTMP_AM_EXACT_KEY);
+			      NTMP_CMD_UPDATE, NTMP_AM_EXACT_KEY);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		goto unlock_cbdr;
-
-	if (cmd == NTMP_CMD_AQ)
-		ops->unpack(buf, (void *)entry, true);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
-}
-
-/**
- * ntmp_vft_add_entry - add an entry into the VLAN filter table
- * @user: target ntmp_user struct
- * @entry: the entry data, entry->vid is the VLAN ID and the configuration
- * element data provides the values. Since the entry ID is assigned by the
- * hardware, so entry->entry_id is a returned value for the driver to use,
- * the driver can update/delete/query the entry based on the entry_id.
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_vft_add_entry(struct ntmp_user *user,
-		       struct vft_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_vft_set_entry(user, NTMP_CMD_AQ, entry);
-	if (err)
-		dev_err(user->dev,
-			"Failed to add %s entry, vid: %u, err: %pe\n",
-			ntmp_table_name(NTMP_VFT_ID), entry->vid,
-			ERR_PTR(err));
-
-	return err;
-}
-EXPORT_SYMBOL_GPL(ntmp_vft_add_entry);
-
-/**
- * ntmp_vft_update_entry - update the configuration element data of the
- * specified VLAN filter entry
- * @user: target ntmp_user struct
- * @entry: the entry data, entry->vid selects the VLAN filter entry and
- * the configuration element data provides the new values
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_vft_update_entry(struct ntmp_user *user,
-			  struct vft_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_vft_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry, vid: %u, err: %pe\n",
 			ntmp_table_name(NTMP_VFT_ID), entry->vid,
 			ERR_PTR(err));
 
+	ntmp_unlock_cbdr(cbdr);
+
 	return err;
 }
 EXPORT_SYMBOL_GPL(ntmp_vft_update_entry);
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 0a8f8c9afb3e4..f438174295310 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -313,7 +313,7 @@ int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port);
 int ntmp_vft_add_entry(struct ntmp_user *user,
 		       struct vft_entry_data *entry);
 int ntmp_vft_update_entry(struct ntmp_user *user,
-			  struct vft_entry_data *entry);
+			  const struct vft_entry_data *entry);
 int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid);
 int ntmp_ett_add_entry(struct ntmp_user *user,
 		       const struct ett_entry_data *entry);
-- 
2.34.1


