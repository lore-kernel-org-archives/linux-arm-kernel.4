Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4A0606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vVA8xNLy;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aOuzLIVP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-Id:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+f1hzEFRYYE1Gzi13Krp0Xdrp62+uat5Np9NYy1v4b0=; b=vVA8xNLy7HmLguFrJn6/gywbV6
	tHY9KhXctL28n4igjwL+XK/zB/pF+0GrkWV4n2+tXWW2CJ+Zd0f17jkK5aajtCmtmSO9nGA00OHxe
	p1mSTb5h/fu3RcXL0pdkeluNiRW4SAYqVyiu4cGzh9JbO+/RA40fr0TC4VTFg+gli2sOEytw7bihN
	wFb4kML2ntgP4DHTuLa5iIIBKN9dtseArk2eJeSmYMUNK6AsoAwFVrpdz2jm8iRr77QCKym6ZxvGQ
	q/NHzI9UtCgmDcQqDyMUxtEEWaSeavBsHwsDhJq+rQCLmlYMMOIUCxgWgj/B8XEH1uAQZgOp+dWZ5
	iMWzZJ9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTQQ-00000004pnU-3xyq;
	Mon, 07 Dec 2026 07:46:18 +0000
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTQJ-00000004plz-3uRg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 07:46:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GMR8nZoylySQt9iZHe34122e1DxS9xTC0HknnKNqyUwf/UsB0RhlQ9jO75gS1LWJ2B6pY9JobYZMkCGG39wwT+9aZWhB+S9elu4hdenqT8nwQDnjYcG+JSJJnhiJqWATiPXz9F4LSfiRHcr1rw85FCuhy+yR/m7q2eFok+fvo+Cx9eqPUKrBn8O93MW3QRaBD60YNT+cOOc5KG8CU0Ay53X/rmesSeIPDFhISBjtpDccs37dl5KA95uBde0vMK3Al3an+SmEw/Z7JY5uKUGXLfWyfvgQyfttdU6RaHHbWhTLAq8ADA22ntXe/Q7xGAal8M5mvH4isGljZe6crpqJBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+f1hzEFRYYE1Gzi13Krp0Xdrp62+uat5Np9NYy1v4b0=;
 b=ogInBw6VNfkDDOCz8fMarEcNyQB2202nKaDAF7wPLA1cPwt4Z0EVaJkmZ34MkxIWnyCSoOuNO7fS0jz2+aXhEdqKhZqdf6O3aUb6aRVwxw0n9dmuN6VJv6w5tgROWmHf0uDouklWXslTsZfm2hRGxYlkVuu+lQF96VaXgd8u+h2B0W3Tv3RZXnA6GPvBYG4eNZTDoErdi6hTn6OzfWFxhD2nTs3UiIWhlzWQjo5LESQv3io7QVcQr2ArG8Uy8U4/X7qCX8RWc88hOslVKSDEG14dAVsHZ2HmYTNjSWvkjQMpw7R1aY0mjy/N+QbFZvfbf971bzZTl96rVlOuWralnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+f1hzEFRYYE1Gzi13Krp0Xdrp62+uat5Np9NYy1v4b0=;
 b=aOuzLIVPuaVyPkzWFcjdBu3KGeUNCnrpps4qkpR1G1crLvYi3Yqd6EDxwh8zEfsAXGi/lOKFp2wtEzOt4i23lp/8JjzV7fS9fM9H0AdT4aauAkaH20tKRckPQVUheCDwLtRD6dpVZ+A0g0bz4UKkCq+PRSwICI4DHrfzuWlDWGfLmrFcXqnQdGrcM2g46XxWIrURrRjmH3rtDdFpWXUergeVE2ZyBYDHKUes8cwfN5Bi5QsEUEkbbqIIvtAYI+Gs+lkd3mCXRYoLx3SSMOeSQ4Ig5H4MSMkWE2Dwtnyb6eQc8WySghYSREWSyukba/7qAJh82AZcO6zH/fGsglJCqQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by PAXPR04MB8143.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 07:46:02 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:46:02 +0000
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
Subject: [PATCH v2 net-next 00/14] net: enetc: refactor NTMP table handling and add generic helpers
Date: Mon,  7 Dec 2026 15:50:53 +0800
Message-Id: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0020.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::6) To VE1PR04MB7216.eurprd04.prod.outlook.com
 (2603:10a6:800:1b0::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|PAXPR04MB8143:EE_
X-MS-PublicTrafficType: Email
client-request-id: fcf64089-e672-4db4-95d0-b9a0e2d39c9b
request-id: b6d656f4-4675-400b-e19c-08df5436242d
X-MS-Office365-Filtering-Correlation-Id: b6d656f4-4675-400b-e19c-08df5436242d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|19092799006|18002099003|921020|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: oekO8DkrQegKueEKzdgfpgUsK0WVKVN9KJprqVJeXE5pcD8ZuN9LhNZQvFoXOgcUNU0SY4SWicwo68jq4xQgNwF9vN46xald5FJlzuHgjExDwukblBr+qrA+3YEEPUUndFb8psSyG+CWznsht/CpvCRnj9ODu53J0XpglM/mJxu4TFh8NM7AzmhFupZ/ASSvc5pm7j21ws9pFSaxU/I4yQdolzEHd4CJmaOI5VT8rEi54+sGPRzW0TitL8L7SskpqpgsVsY7kNEwy4QZ1zTORy0aTxh02OyUuJC06T63AfE+reZRVxSRWMDbmJIi5g9raRRKtxXehDTpQekXlQAl0RYHnEVdbeB0xHcPISVRnAUVztuYUFMBy6rLBaPsYDn5TMleJt2ve+FOyBT9Y41d0KeQS+vGPXEhJg0gwTccteoODwRJvYRWQjyhSYSeafm9Bf+yZAv+JGe9XY1nywYbyYhTxFiyxeqvHosXKGpvdrjfPaelH5GhnTPqA83W+kLDcYu2E4uxDASnnzOAfZzAr9RKinUW6imVXTRucOygcLKPFaDSyosrbhIaJoR1TvItlNKzYtmM+8coG8L5viRohINKfOg4cnoHTQAeVMHcAUaGEd0En11zoR2LuY/fAlxKycnnD+nNWhJIxdkhev7mbmtIVxlzkUA2bX2elX7R7nU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(19092799006)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4Tw/xOzKj4e82yJzLkPpGDiPyiuxyTnoQ3UABF5Tasn9yMcq1yKabIVSPz3c?=
 =?us-ascii?Q?LEW6bx6oGrac7rQRgdnIsh73CQD/+XFxDtPTrTyo3N8nIuBkGaHsX5ZzQDXB?=
 =?us-ascii?Q?tTwzUiuUKqzcLZ8ZMujW3d1h+APxq5FoS0ywKvoTTt2eWJc3+n2EIgr17djE?=
 =?us-ascii?Q?XK7LJJoJ2grCAtjaecK3bzHO/rE/Pe6eK1fjoB9+Vxba2ByI0uOkcyvk+TuW?=
 =?us-ascii?Q?6C75JiQ7l0UCSQdK6I2KsWn+QR1JG/B4vpP9LnOh4mhMbLfxF1sJi/Zfp0tZ?=
 =?us-ascii?Q?UIOLvK3uTOAcjJlPi0KykRsOnrd+qRBkTsYeC54+wsqw86jYAFF4Cf46Siv7?=
 =?us-ascii?Q?c69tJCP3Wz5c7uRoE5USNSNIdsUlR8M+DPAUaigoL1TcuzekpnJwrFlq+Ify?=
 =?us-ascii?Q?H0845YdjPbMDEAa/PFfPBLcPx0GevMwnaFnsA3GXaELmDC2w0J7FAac68G/7?=
 =?us-ascii?Q?u6YiA83WKa6Pmv37vL1HNtUa9/3hx8zW8DfGCPaEvCdEcL58AgHVr8YMkEYu?=
 =?us-ascii?Q?yqquQL3CR5teoAneyS3gvlZYFqcbu1SvQZLD3QKLfyROVsZynNIIj+dylBzD?=
 =?us-ascii?Q?8Z/Q8xsEomyWI6FGivxDF18PVQYZQm1q0DN97+C/AVsOSZwuOBor9YsN2PVg?=
 =?us-ascii?Q?a5pdamoRUsZRy5zSQTig18gHlxDk9c7UZI3GgAGGxZqQpcPCIWH6rjuTyQa+?=
 =?us-ascii?Q?tg8roboGQdixZtrxa1ietFMyo1dNUQQOxmBEnSAqP2PzFKBVPezC3GcquFBj?=
 =?us-ascii?Q?U2OVcJS5XZCiIiELg2pEtsdxV6AXsQYp5Ie9xj+pfKFS5ZzIbUDn0mg81JwX?=
 =?us-ascii?Q?fA0NpMGu1+mWF1Zh21y+GENJe+GyU2HpXsFahQfXR2IQSH04+1grBhzFyF5M?=
 =?us-ascii?Q?e/aNQiVYvUTvuU8Ph1fdtcFCFv1DaZQ5gfzqXAQbQszJwssWBstJ7Og5mZYa?=
 =?us-ascii?Q?9xj7aOUkfsQnzERHj7PoAnbQjNJT9V/zh3rzd8DFDXlnvYUhQscyRJYRqNp+?=
 =?us-ascii?Q?UNEvQF624pO/qmm91fVcoEtCUkWymXgTYlgm/PCdeQ08sU2evNoPmRpG8JrA?=
 =?us-ascii?Q?FEuJ9SaWHlspui7XDP2AxwTGZo4W5KuuilK29ZAhHEMvkpddkEj6D10d5dGO?=
 =?us-ascii?Q?XxJwcifncMqZsElG3v5/2gpT7vqG2phkkp06Sz9FblroOe3n0UDHfEBUIMv6?=
 =?us-ascii?Q?+FtmwFqBXjEqCtO3agSztirqIL5kA+N7596sRolY1CZgVXQ8+JEfb4DM48v9?=
 =?us-ascii?Q?m9uEb8AMcPB3f9rGKMkNNJflnPWb9SdOYKzMlzCl0IOjztUU/EOkRCrDs8qe?=
 =?us-ascii?Q?9Cpmu9zvez4z2AwWSFWL2amnZdLGst8ZAo923DtVks5QC1ZZ/akiEvm16gL7?=
 =?us-ascii?Q?fSNhjZWNz6tzJ6zhYVR6XFmahhwQknsekzNPn5oXdo1GSh640fDPvmWFImk1?=
 =?us-ascii?Q?3X7txxS8FYm1revo2U/GrjPL2Qc18OOQOzorMhAwdSw7yqsr2ZjlBu7EzS5N?=
 =?us-ascii?Q?9YqrlKoHKlTmv7yKcUf3GRC0rOkc09ecaXZvaBEJq4X75+qRgLJP192BfgUf?=
 =?us-ascii?Q?OBceDZbUXzOd0RyJ7tdz332JVrMr/Cwlnt9W8ml34QhlZborQkm0AOnvf/zB?=
 =?us-ascii?Q?9Kxh8NV79odh4qIkUDNkWkhKLTYSEpCOx4YRBkOYT5+EpA/LQEUutS/IT2p7?=
 =?us-ascii?Q?JAKnVEvfo6+FirSIS/W7cnfxhy9nCNijauizQAHWKT9X2R4NNOzyGpNofe/j?=
 =?us-ascii?Q?8ZqPXFqqiWqB89j1xIiIx+y85SBqb9vcW4SgHfhRVxHEdqaMhbMT?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6d656f4-4675-400b-e19c-08df5436242d
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:46:02.7315
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /bjXKR8RtcyyvKfOn90O95XtQKhbIngI8lzyW9QURfyb75m+zc0VtZaeXfGO2SDAc7JgNs+Uzex3n31Q4KFRmmhagF5bcN+I4UDbzL3sB+4N+NVKUC7laPUUEiqMYdYQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8143
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_234614_596952_1E496A1E 
X-CRM114-Status: UNSURE (   9.02  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

This series refactors the NTMP infrastructure to improve maintainability
and future-proof the driver.

1. Introduce a public enum ntmp_tbl_id and an indexed tbl_ver array,
   removing per-table version fields and redundant arguments.
2. Add generic ntmp_add_entry_by_id() and ntmp_update_entry_by_id()
   helpers that encapsulate common add/update boilerplate.
3. Provide ntmp_add_entry_by_key() for tables that allocate IDs in
   hardware, reducing duplicated logic across IPFT, FDBT and VFT.
4. Implement ntmp_query_entry_by_id() as a unified query path,
   eliminating per-table query duplication.
5. Convert specific table update functions (ECT, FDBT, ETT, BPT) to use
   the generic update helper.
6. Decouple logical configuration structs from hardware wire format for
   MAFT, IPFT, FDBT, VFT, ETT and BPT tables. New version-agnostic
   *_entry_data structs use native CPU types; wire structures are moved
   to ntmp_private.h and accessed via ntmp_tbl_ops callbacks.
7. Add kernel-doc for ntmp_delete_entry_by_id() to keep documentation
   consistent.
8. Register table specific ops in ntmp_table_ops() and expose helper
   getters (ntmp_get_*_ops()).
9. Update callers throughout the driver to work with the logical config
   structs and generic helpers, simplifying code paths and reducing
   boilerplate.

These changes make NTMP table code easier to extend for future hardware
revisions, improve code reuse, and provide clearer documentation.

---
v2 changes:
1. Entry parameter in some functions (such as ntmp_bpt_update_entry(),
   ntmp_vft_update_entry(), ntmp_update_entry_by_id() and etc.) is set
   to const.
2. Refine the kernel-doc for ntmp_vft_add_entry()
3. Pass sizeof(*req) instead of swcbd.size as the request length in
   ntmp_fdbt_search_port_entry()
4. Improve commit messages and comments.
vl link: https://lore.kernel.org/imx/20261204071410.692071-1-wei.fang@oss.nxp.com/
---

Wei Fang (14):
  net: enetc: use an ID-indexed array to track NTMP table versions
  net: enetc: decouple MAFT logical config from hardware wire format
  net: enetc: decouple IPFT logical config from hardware wire format
  net: enetc: decouple FDBT logical config from hardware wire format
  net: enetc: decouple VFT logical config from hardware wire format
  net: enetc: decouple ETT logical config from hardware wire format
  net: enetc: decouple BPT logical config from hardware wire format
  net: enetc: add generic ntmp_add_entry_by_id() helper
  net: enetc: simplify callers of ntmp_query_entry_by_id()
  net: enetc: add kernel-doc for ntmp_delete_entry_by_id()
  net: enetc: add a generic helper to update an NTMP entry by entry ID
  net: enetc: convert ntmp_ect_update_entry() to the generic update
    helper
  net: enetc: add a generic helper to add an NTMP entry by key
  net: enetc: convert the RSST to the generic NTMP entry helpers

 drivers/net/dsa/netc/netc_main.c              |  231 ++-
 drivers/net/dsa/netc/netc_ptp.c               |   28 +-
 drivers/net/dsa/netc/netc_switch.h            |    9 +-
 .../ethernet/freescale/enetc/enetc4_debugfs.c |   10 +-
 .../net/ethernet/freescale/enetc/enetc4_pf.c  |   19 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 1300 ++++++++++-------
 .../ethernet/freescale/enetc/ntmp_private.h   |  149 +-
 include/linux/fsl/ntmp.h                      |  220 ++-
 8 files changed, 1165 insertions(+), 801 deletions(-)

-- 
2.34.1


