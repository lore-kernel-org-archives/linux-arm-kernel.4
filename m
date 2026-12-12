Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4399F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y9dOyGmF;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UNDTK1tj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2oXmlnJ2dP33kFCF1g9cQeLmsOoobZTvrBcsGvRI+F8=; b=Y9dOyGmFXXVscf
	3a5fBn3by3dYFXm7R5KeXxsl+DKxjIpQCVvTlpCqEXdnXO2sEvnDAmZejRWEnYoFeYsJ4hmGt0Uaj
	HbfkWuS1+AuOjyEgtNvQzrTwNYASDX5yaqpPXITWGAR9569r7NQu4qqXDzs3lR0qAA7gl1LzmoFwM
	Nmyavd3QvE4V66HE1SkyBP1niTpLbhTU4IELMpoCaC48+dtcsrR/zajpnqm9ogkHa60lEj2g++iCx
	P/gE7+OJU43HBA8skLclXDuMfyJshTUHpgCH40A5MeUFrfctRhvVg/OlxNNhQpTfZ85+nFuNPNuMt
	EmbyuoSXpSnnNogQr8Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDYI-00000002MmF-3iji;
	Sat, 12 Dec 2026 03:13:39 +0000
Received: from mail-westeuropeazon11013065.outbound.protection.outlook.com ([52.101.72.65] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDYF-00000002MkR-2DN7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:13:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xwKBQhdQAbBfY4UdP1mRZrfCWWjM1+GMIikqOBglx4+VinM6CNTcdcyOuW6rkz9YBOL09vqyBbzWnJ7rxTKOijNQIJS/yF/rbEf3AOhImdqmGbYsOWJI/o4tK7TjDCTF+X4x5j0YMiV11WYX1D/ZXjDMvN6FshWQAu2RdvtC3emEuSzHqT0k5Dx/APs8HQQqvCXs4CLlueScNspXyGyoz71AGqXkInxMd3wM+IFydmZVrrfgJF64JUSddDdmwqbLfRn6DkztyQOYVVsELeUUFgsrEElg24DsxI4cUyUkGnp3gZVBvOg0vOKq1+BQ3UmcUoFyXPmncdPoZBBR67kLlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2oXmlnJ2dP33kFCF1g9cQeLmsOoobZTvrBcsGvRI+F8=;
 b=xsT0SKPONqa0hAck1tg3NF6XbEC9EB4SUh1yBQhnjp9HJ+l0QPOzl+CGpIttPKR0M9DTCBSbmDUietO+aT3z2dbza6FrvvjfP7LKNvDn5PFlmq6Xa632ZqJRhkm3Mc9dGMP/8Tf/n2UDNQ8WsRAmqGkJ11HmSNjFYFsvkTvuzDJLl9tzEbD1F1kYdcSMWG00v1eadCif4mfMLaKhqAXpP08sss+361f9JZc9wrV24PPKqWUMhdyYS7sVI0UDPy0/nnCSkNEMtQBgS+S5eYNkndNZW1iEYOICkLUflpvF0f4gUvaSDMzZ1ySiWdnUJUXEluvtXUrQx8sbQqIpHgldzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2oXmlnJ2dP33kFCF1g9cQeLmsOoobZTvrBcsGvRI+F8=;
 b=UNDTK1tjgzklyCpUssNfHB4gDG2cOa3EPG+Mh+VhQcUA6kwnhDhzQihTu1Yriu7AGxbIaBpLzSEcl47pxW85SYtL1nBe8fCVuYQ9CTnfWxErHUGoUANOscw9zFyIu/W9ez0yNOFRsAjn/f/bQOmNVCTWjqfugePmZyMeqnlzrVuE41Gbk7q0iQbRB8NQc/4xJM8uTXK7njApCFk0+V3++5jLK2tk3xu89CklrJeNkdmDGFfN1s7DyVzI8CpQL3zatKiVF7gSF5e3JSw84ytOmwMQSDEj4MajFYV8Spf84mZ1bDj06WX/tYd7iNI202cn3xMjEjzc8Y+t6D4BjGmZDQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com (2603:10a6:10:1e9::23)
 by GV1PR04MB10331.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 03:13:28 +0000
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb]) by DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb%7]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 03:13:28 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH v1 0/6] arm64: dts: imx-verdin: Assorted collections of small fixes
Date: Sat, 12 Dec 2026 11:09:51 +0800
Message-ID: <20261212030952.1489585-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261211172456.218207-1-francesco@dolcini.it>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0049.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::13) To DBBPR04MB7883.eurprd04.prod.outlook.com
 (2603:10a6:10:1e9::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DBBPR04MB7883:EE_|GV1PR04MB10331:EE_
X-MS-PublicTrafficType: Email
client-request-id: bc163673-491f-4c0d-b466-01010545086b
request-id: 58e52ca9-89a6-460a-f641-08df57fde49e
X-MS-Office365-Filtering-Correlation-Id: 58e52ca9-89a6-460a-f641-08df57fde49e
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|19092799006|23010399003|7416014|18002099003|22082099003|10067099003|261021121427099003|261026121527099003|261021123027099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: JialeChyek23cq0JIJ+tQ5OgfXEymG0WpcgiHt0KLUw/EI3f7fSJe6d5oCQvz6DimBAET0SWz6G0jbSwKx1t30Uzqx6+d6DDxoltf8fTGhzVJgGVuAgvCWDl8GF3I5qZi+KpLbAMrkFO8Y+D8qdvtQMDRb6McpEFxXKBIhL0lsazMAXN5F1ZPNRqxtFExEVDnf1XzeL9er0UBfKmsq1BS7KwpcWOrjRaQ2y32Q7ZcE+OwN4h8MPjd+mlF6cI9nvjmNbxLcJfNa07JXIKUqgTGO0ifnu0WtNgdoEkCDSeT6Uucs/q7PBkOQrawj4/Jgh8Hgg5OapZU8nnjidugNYNYKzNiXoNVyh8rJlFGBhYQiNWZE0WTe2B+jqreu2Y7Vo4OAUPS0DpNRm6XX30mfAkDfk5WsLOaueqNrweHxLujmhe9OFJ0nA0HAEoJEx0lrZf9hKF6qjMUpE0Wmyu8oOciX65BTJsB1iasH0la6l470KrfJEzZytjRdJzf8ivvx5IFumITjmW/7LMaJFUKkt5LfCqtTrMFS9PqlUov5uOHeRrlR1y1OdDl1YJ1TyZhwEG4Pqa8Eng7kyLWtY14/d7m3WAnD7xLMXoBm5zVvbKSmAQACTHicOWZW981QSR1t9SSYvxkV3C+IocZeMPhKwWhu2Gjri3sZDtd9AgGp7FPlU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(19092799006)(23010399003)(7416014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EgqHxzS6GyFK8AGLqEHCu2EvIipKPDMoi2pOPkcwfjZoYcFnsIWcgs/Yi7Qo?=
 =?us-ascii?Q?roJX6L6TsHSKrLnKTyPmZeYcMVGeLt55VnkY8Z23WLXf/UL18/QPA0l1csEz?=
 =?us-ascii?Q?fwGa0wfyDg/aIepYH1nvd2esZ9+hIUys0sRu4UPWV8heudZAsX8zsrCyq7/5?=
 =?us-ascii?Q?Efa32mFB+xHzqROx0WKvTi63dCG7Ipswe1UHtrd0mHJOTkXjdqaKil8JZtrP?=
 =?us-ascii?Q?e4gquTB6kF5thV3Zb8KT0yYmL/LlZII9nO4RVxmaVwTd9/AmBSp0g0+tdDOu?=
 =?us-ascii?Q?D9tAabeltyh698a9jiJ7cyyG4XhimQaksIP7xyHV3Mhs+kQATequ4/kZRbAG?=
 =?us-ascii?Q?iFgFVtIVDIJ+nJndMYH6CkUZl3+9ZPFfa+J7nXDLe2VzagvPj3gNJQA+f24R?=
 =?us-ascii?Q?y1IRoQJOLBon7AAavvapDRsaAj0ace8UxoruYSW4k+Li4yNJRRUYAPjvN0mo?=
 =?us-ascii?Q?FSVVoPj/O/i6lg6+sXeHO+Vvwo0EF2ANjGwmX0oyBlskNyuRolTa7ivTHwvT?=
 =?us-ascii?Q?NZIxfJSKulenq282f+UW7S7uHlZPn5+4rlgAUBVjBEOSloAfKh8r6pWc0QY7?=
 =?us-ascii?Q?3Fk+Uex0VP4203WpAGPKNHbUpZgj6nldRk2GqtTAXVMvcZszJRSchdwD00Ws?=
 =?us-ascii?Q?eebzFjf7v+LGwNIUNp/0jiAjteNjh0KaNpP2M9KoqFgy2X+bnL1wVIyGbOPz?=
 =?us-ascii?Q?AeYPxu/7xPP7zxaLCufiHDG1FXE/j6oQK1TCw/E3h6L1kPAyj9mbeiWV1Zn6?=
 =?us-ascii?Q?qlzodnaQxweks+2t8t7Mv9r1w2YaCg1BdN817t5AmOL+OlM4Ae53gPhg8nWh?=
 =?us-ascii?Q?LsPQLiCe4XoHaFeadgXlVh5zucWl8olUWkpq6IfnmR1hpAznPwJZVL9HZ/d4?=
 =?us-ascii?Q?Xd0VM7SkK69jXC+TDT7nvFxYYpWXwFprk5Bl/yVdY/bARzckmF5Tmevk7U/X?=
 =?us-ascii?Q?12kRxwse9/0MAxdvX4WZ4OQFEAKza4xsyveHKSfO4Q/DEcfbPWfPyxWZsvN1?=
 =?us-ascii?Q?6cGvsvpPzAMbPvETubkzj+1Yc0cNYu56eeojzjqPKmnHJjmuNmZjsU7PMDXe?=
 =?us-ascii?Q?hEOp9p7g4kDfRNs0nw1KfQzhwm9ecy4h4Z0D1pPTXOOqZUD7luUE5L41g9AK?=
 =?us-ascii?Q?JY64/WBbmdOs8uImjNuaEDMxmpj/p48g6aE22T7EVjLKxA8zMWRDKHwqhK3N?=
 =?us-ascii?Q?rKg9jcu6yAOMvxdbFEtNxB8TitCr+qB5UnFQCqMAQ6Pxlhrm5A5A3xpSe7Ge?=
 =?us-ascii?Q?gLzt9FW8UtBJuT/7Vs4PWosRH8Pv0x4qHhxXlC9hN1GjP7PR0RiQReWO+jOz?=
 =?us-ascii?Q?PApSo6NG09G2Cmfgo87lPoYn0s6yZrsiAxTauAcXn2lL/U4uvNxVivpbwpQV?=
 =?us-ascii?Q?JiMhzLoUxu+q/CfnoQrGfIo5iorDhyTnIgPCHLMS1ZARRubfI3H6hkFzhmw0?=
 =?us-ascii?Q?JO6H7ISHQuSxAkdFvy+zx3Rp5wUADxLlfu5JBVGk0BE+Kuxy/mILHBlwbY47?=
 =?us-ascii?Q?EDtmBVBoQR48XrPIlOvyLZZH9Vs43hMDc1/DBWNAw7Pe/rIpZ17000NISjwF?=
 =?us-ascii?Q?DfC69Cr966wxnbMJvMs/7pYe5TWkIIhqshik0wGV291XcQjCoxpxhI2zHnh+?=
 =?us-ascii?Q?2ppmoSY1UooxBmQitjIO4vj/ezBnzqBPQvkKj2YzLzL5xRn21p6IMXST05nM?=
 =?us-ascii?Q?c1/iQIvFdk7ivv5kPmaYyZJ/JrJrthXtZ3IJX0o3ZSbHRvMUv50lmngjRLyp?=
 =?us-ascii?Q?92RWhGuGZ04DtY/Vl5O2tHPqLxqeJfAVYhNijHt6ImP1Dv1iyLQd?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58e52ca9-89a6-460a-f641-08df57fde49e
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB7883.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 03:13:28.6153
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IKPSa3g+BzlvR8Khcy3nS7RaADgp3w+NoiozycRUCPDYMm/IdEJUv/oRpTGXhrUxzCz7w/1xO1gcV7vSCzJq9wq/0y6E7K2i+KrUjezxeeaTTyQHgppXghTwUgLXldj6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10331
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_191335_743887_B55A284D 
X-CRM114-Status: UNSURE (   7.78  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

On Fri, 11 Dec 2026 18:24:48 +0100 Francesco Dolcini <francesco@dolcini.it> wrote:

> From: Francesco Dolcini <francesco.dolcini@toradex.com>
> 
> Assorted collections of small fixes and cleanup for Toradex Verdin i.MX based
> boards.
> 
> Francesco Dolcini (6):
>   arm64: dts: imx95-verdin: Fix Zinnia UART_2 CTS GPIO pin group name
>   arm64: dts: imx95-verdin: Fix usdhc3 200 MHz data pin comments
>   arm64: dts: imx95-verdin: Use lowercase hex in CMA alloc-ranges
>   arm64: dts: imx8mm-verdin: Fix CPU core name in UART_4 comment
>   arm64: dts: imx8mp-verdin: Configure the ETH_1 PHY interrupt pad
>   arm64: dts: imx8mm/imx8mp/imx95-verdin-ivy: Drop unused mux.h include
> 
>  arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi   |  1 -
>  arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi       |  2 +-
>  arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi   |  1 -
>  arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi       |  2 +-
>  arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi    |  1 -
>  arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi |  2 +-
>  arch/arm64/boot/dts/freescale/imx95-verdin.dtsi        | 10 +++++-----
>  7 files changed, 8 insertions(+), 11 deletions(-)
> 

Reviewed-by: Peng Fan <peng.fan@nxp.com>

