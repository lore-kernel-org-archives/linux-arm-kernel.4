Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 554F2606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 22:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z9MPKG31;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=PLu77Dfc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WlVIFebfhCbkrIgUNVar90hAm5rXBfEOE0IDi8MFgfk=; b=Z9MPKG31Y+M8jU+aQvQxDRZB3z
	rqbl6quFRw9G7fD0s4pC1RyketuZwjmpHqznOkZyvpP1AG/FVjH60GoQJFGSlW61p/9V+FHrLBGjY
	/2x2Kk0LHXygyuPbDyb9zbMQJM0sQYoztfQa1Mbz/BzPROX7JeL+Oy7LxRO6Ual1WbJHB4wCs6Cvn
	AguKkVdwcp7EIP5zFeyINFxnJpELer1GhBGR31KcfUij4xP2pO6lndLIaXXelHSvAM633B/rBzFQO
	KeQezt+WIL5hgxAvzh8ykrhmMsuHKnRHmcGpm6ElzD/bi6YaR/WYPzqyECU+QU/1McFf3Y3k2phtR
	YVGdcHtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsZI-0000000CugV-2SXD;
	Wed, 02 Dec 2026 22:12:52 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsZE-0000000Cug7-0mkw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 22:12:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tLV4rC2ce0lAgM8UGB6divx11HQjAcaF+TEVlIny8WUjvwOyKOCptEoOpyo4yUpQ66X/yLobhttcqYVkqWJH+CAnCcz2Spcw8f2jBDwk66s+f9+URR7BHAoN94gOOq42s4Wzs7/4Dds/HiDXY5c4U0IQomGWuV9y2wBqzxBogfZOiyUVqIzES2B3dsuzuO35DCpnwP0sMV/rX7V/C9mELXaJKZk9g4t/k0KHDpFBun3xgXzsHOeFUoLe3bHQvErDIVvn8zg2yN0ZaTZ5l2Sk5YLicDCiS2qQ06Zby4CM+A7e00CSb3X2Tx3ytb4C/XVUWb5c1ceuJQQ8dxDJ9LIh0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WlVIFebfhCbkrIgUNVar90hAm5rXBfEOE0IDi8MFgfk=;
 b=cK1HRCp1oK9K1F42LpzNEqF7vfsVkr+5+WlnXmGgmzAZia5Pp0hBmwD2ULpsnqzVvKr5IJz4ZVY8lc3zWII3fzGg/0pstaXf55zlM0ORgEnwegiSWLnqTipp/idHHN+RWsToczVmSKvrJMXgg8YNlGUh9NbKy889oOeCv5zBI+zeMqpP4JEHT/NnIP2VUdnk09Lgi1fubYxr3+vA5p8jTPyv610gz9S0oWgWY4ktaCeEQwZ5N/Sx6v296+CM5kNugsK7+ekrtP8k2IAmqqUumvalr3t9AsJvl2gCzA2UJHEV7gYnNQNxbf9Wc8X+DL6ppL09VRsfkzjpzzvjzd4yVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WlVIFebfhCbkrIgUNVar90hAm5rXBfEOE0IDi8MFgfk=;
 b=PLu77Dfcnw3p0Dzm1bJ6+zSIQwkJW4BsPELa8tLHJ2xiMXnMG+hQLCHfycpZseBNMTywzlcLQnhamKtzv2VwN+3bMkBBcXWUYwcIFyQQlCCSQosxBb/4b7MrLm69hIrIUrde3B6e7P7B/kou52nmWqsFNgBgAg+5HSN+B3PQUUeJsElMRCNJWFT0qrxiK3Aqbe1jXJ61uFWGOyx4TWq0quwZ6Vkqngu71zjzhFwfQaINX8OORxTqVXJsNbMWqqkOeijiVxBEsqin21YO3TJE7NPrsF/MOTYqdp5jNykH67NhM3ACULFDgHCGeuAKtGorQIdgYS5A5DTDkwHRGWV+AA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS4PR04MB9507.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec 2026
 22:12:43 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:12:43 +0000
Date: Wed, 2 Dec 2026 17:12:34 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Benjamin Hahn <B.Hahn@phytec.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawnguo@kernel.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Yannic Moog <y.moog@phytec.de>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	upstream@lists.phytec.de, Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v3 0/6] arm64: dts: update imx95 Libra for the newest
 hardware version
Message-ID: <axCX0gjRhKPMf6th@lizhi-Precision-Tower-5810>
References: <20261126-wip-bhahn-imx95_upstreaming-v3-0-a2bda009bac8@phytec.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-wip-bhahn-imx95_upstreaming-v3-0-a2bda009bac8@phytec.de>
X-ClientProxiedBy: PH7PR17CA0056.namprd17.prod.outlook.com
 (2603:10b6:510:325::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS4PR04MB9507:EE_
X-MS-PublicTrafficType: Email
client-request-id: 15e7bd81-a776-4570-9a7d-26e405d25880
request-id: 5611202f-ac08-40eb-ef17-08df50c1630b
X-MS-Office365-Filtering-Correlation-Id: 5611202f-ac08-40eb-ef17-08df50c1630b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|1800799024|376014|19092799006|23010399003|366016|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261009223027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: Hj74VZ0KyquQd7hoxK2QZhAwUMPPEhb1cahKcophR3Eq0jdpav9xaHWRkjq5yge81M24EO0WFZsWb6eiD6dxziuFvuemejtpXF7ySFPTu5Ps6kPhbca4za2kYTjyObi65muOasg9nzvL8nKIG0Fa5CwRLlRgsBjkePDjeyM3yhS5xKat37TF/zsVIPGRAB5z1daor90b1wnr6UDlGbBYGu28I7j+b53GVemkFQrd8/ReafjpAsS/o4uZ3SLas/oGc6J6jOriZ+hBrD3v1aJUcUyUIvhG0uxUBS0e07n7cOx8IHQovaRSpRN4wehw2YRi8s4vwo8l2ZjZzEAd0vf+D3WqYPnBs4U+ZhqnE6hwLH0ndmVZmB1R/JDB9MdjEOYlD3+r9pN9Et1b0X66Nw83CRSzlRGcrqDrHMWGx7KE6c5ycDW9Q405m5W6vYnGnW70qSr37EGtk7OuCFHyOtzFtBY29Wqhq1pjeszAbBHIm+ChJShGNv7RLJr3QFb1TrVZ/7TMzOW+JQnAwFFsd7FAArMMGLQnJmOQb5RhsktjUx8QyX7/QcFi8Fr4XEb+0CkOjgNF3gNPFOsppik89taLdUFSp99cXmW8oLI/wZc22vhWjRQEhECic7FYCoO9Nij1
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(19092799006)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261009223027099003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?azI21oRl/9Xt5tMGF34VEw0ABXAeyH2Ftdq3qWzk14/pctnnJVgwrP8Kx6fP?=
 =?us-ascii?Q?TBcIqVhMv7UIbl4z0LpCYycYOZDvALdR+LmGGZFOHgCbWMlcAk60AxnmzYMp?=
 =?us-ascii?Q?2sGM+u8Sbi64z2io+r96U1F1xqMQbfcYdUTERgXmceMKyBLzDioj1HBwXPcG?=
 =?us-ascii?Q?WQHskvWSaPk4c2Lr75n5fj2tHFPlIZFkdy+K1e5XVwvaPq5xjKhNLmiAASSh?=
 =?us-ascii?Q?FV68E206WJcSrRgiRUScOhLdbkD1i8u/sizBN/TtlZ/eTsn+/43qkz93riJu?=
 =?us-ascii?Q?QG0sDk+Mt5HWgXDu1F+c87MkjF/MKEBPaATIQ8+TREz6u1q7TxLClMO930/Q?=
 =?us-ascii?Q?l2Rg0Lfw1zgATY2hD3NbN+NK4CB3o/IRA1IK9gc4r5RdMEaViapukHcQqcBS?=
 =?us-ascii?Q?2KchAMoQv4RSJ0l9EW1KAMinuxH1YHHMA0ZZrhFWmip7zZSIgSvXEC2MvyM8?=
 =?us-ascii?Q?uJhhf2QEqRovMCVhoVoBZKVdffjbjv5sN/tGTXIWKgNXSEyvf6APfMPjXOpl?=
 =?us-ascii?Q?BCmh8vT/zoaHjDaE4LNpQ/7lIn3Rb2nEGZe0qVqWM+e0IUxq9prvpk6jROEy?=
 =?us-ascii?Q?N93rbD5S8wbsRPg9fZobrEHG3dl0jb8RJ1gEjQzhMzqY0F3I2xsREPS6MWez?=
 =?us-ascii?Q?27KGq9KD4iCBgZ6o9MbvhJ1e93OtEbfO/Rmv6gevOnMEH+Yn5YBbRydOq7e1?=
 =?us-ascii?Q?559EF6FjFQndhsl5CHgSgaYeP9LdC1IMBCwCzrq++NnbMm8pCD3xaVGcKybh?=
 =?us-ascii?Q?HlyrgVHh6to0xvAFG8Pa2HuBVTLB15R7vVoxPcEBdhdgy8qy8rUTBRuc2ylh?=
 =?us-ascii?Q?k8aBxN1/g/maey4gRXFShFx9JiezE4KzQ56pbtddgZnNa3YSKuKMoNodT9WZ?=
 =?us-ascii?Q?OkxcPn3KwNPKbvUt6Qg/FFR+6tUeICc8HvBCopwnBZs9glX0sAhMApORAKQe?=
 =?us-ascii?Q?JJ14a5+7sn1uvEH+i4Be7ALhh3JR8b6OkqV9r9qyyRN5R5W1+oGQtPqTloUj?=
 =?us-ascii?Q?MIfbYtc+7VGqhWj9Kyy7qVEtxykSSFdpWDVStniGqOdaRu6aZHsxxdGnT56s?=
 =?us-ascii?Q?ug5lIn4+T00uk6aoimXuCB1/uv0dxBmtcUP5/dAnggo3zs4t8FUyoKGsoyhY?=
 =?us-ascii?Q?o7WIR+tEtofpoH6DIKbY3lYx7RCWe7EzKqbieqsX0K9Bp+sh6QKJWS3AKbXe?=
 =?us-ascii?Q?6zVt6pC+yJDqsWdPAQifKOLDK+W9UHHrD8Ud2pjcVFmsovUQhCxqJg0f7msQ?=
 =?us-ascii?Q?m2P3PELrmis+hLqGg7ysCBjhS00uwfS5ucuA8HrGJL/8OLMl8F2J/hADcScE?=
 =?us-ascii?Q?wjaQ7QbTFtXkbcgMgq9E7ohTUcifv0yDOQwUa/w8XuEHDQcDGu09B9EHKL9y?=
 =?us-ascii?Q?cu4TXJ0Go1z0Y4+2+0D99yBj+ZVweHMGBBoMVPyVEyDpy8uZvpqGR2qk8Oqg?=
 =?us-ascii?Q?cFgTstBIIhdAkoxi4c48+XJ+eSXYVf4I4WxWpHD/f6i3PRmH9bdkDg0hc1Lt?=
 =?us-ascii?Q?TdDzqZ0WcTrusSK0xa6FokMxG8fZizLj1COdbDRqcNR7I5QHI5MlZ7cdxUIt?=
 =?us-ascii?Q?kNQbm9wVSryaI4hEuDVZhcGDT25sMp3wCtN/8S2qKcAAq2RMzwF742T5ESaM?=
 =?us-ascii?Q?Rt3LHnbVy1V9p8g+RUm9Ov3k/Z9ZzEtzjuXq/aSf7f0mC9N1Ka+JksIk5SHh?=
 =?us-ascii?Q?hWgaKAODtRPz4mXtaptj41a7jJuK2cwVeW5zUr5pwEOujLf1fDFRemXd2V24?=
 =?us-ascii?Q?pjY/1gcg/BjFwOSCxv8r26/KTZkA/hh5I4oFYlPCnX13zvdrz4cU?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5611202f-ac08-40eb-ef17-08df50c1630b
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:12:43.1380
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6VvekyCFuAmwty4OIQnXgX4fz3lVahJS8OZdl+LSWJDzk6M5sRVBLwN0xdfgHYWum/hqgAVE9FZ35hppfweA53+FVQ5XJqhrj8NX1tkGe0f9FrVqR9jAt4rATJnSHFU2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9507
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_141248_236105_201041F6 
X-CRM114-Status: GOOD (  20.55  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 04:04:51PM +0100, Benjamin Hahn wrote:
> The Libra RDK and i.MX95 FPSC SoM have been updated with new hardware
> revisions 1618.2 and 1620.3. With these new hardware revisions they also
> got renamed slightly, as they have been integrated in the phyFLEX
> series. The baseboard is now named phyFLEX Libra RDK and the SoM is now
> named phyFLEX-i.MX 95 FPSC Gamma. Add the new devicetrees and bindings
> and remove the old versions. The old versions of the baseboard (1618.0)
> and SoM (1620.1) were only ALPHA hardware and are not longer supported
> or manufactured, as they were based on the i.MX95 silicon revision A1,
> which is no longer available.
>
> Signed-off-by: Benjamin Hahn <B.Hahn@phytec.de>
> ---

Can you rebase to my for-next branch?

Frank

> Changes in v3:
> - use gpio-mux for bt_rs_sel instead of gpio-hog
> - fixes according to dts coding style doc
> - usb2 add dr_mode and move vbus-supply from usbphynop to usb2
> - fan vbus supply now works (usbphynop blocked the regulator)
> - switch to 24c32d-wl compatible for SoM EEPROM ID-Page
> - split overlay patch
> - Link to v2: https://patch.msgid.link/20261113-wip-bhahn-imx95_upstreaming-v2-0-3ef58af5e689@phytec.de
>
> Changes in v2:
> - fix indentation for new dt binding
> - updated commit description for removing old dt binding
> - fix naming for pinctrl_usdhc3_200mhz node
> - fix misplaced external-facing and wake-gpios on pcie0/pcie1
> - fix gpio2 gpio-line-names
> - updated prefixes in commit descriptions
> - Link to v1: https://patch.msgid.link/20261030-wip-bhahn-imx95_upstreaming-v1-0-1c1cebb5be99@phytec.de
>
> ---
> Benjamin Hahn (6):
>       dt-bindings: arm: fsl: Add phyFLEX-i.MX 95 Libra RDK
>       arm64: dts: imx95-phyflex-libra-rdk: Add phyFLEX-i.MX 95 Libra RDK
>       arm64: dts: imx95-phyflex-fpsc-g-som: Add temp sensor overlay
>       arm64: dts: imx95-phyflex-libra-rdk: Add M.2 Key-E 88w8987-bt overlay
>       arm64: dts: imx95-libra-rdk-fpsc: remove devicetree for old Libra
>       dt-bindings: arm: fsl: remove outdated PHYTEC i.MX95 FPSC
>
>  Documentation/devicetree/bindings/arm/fsl.yaml     |   6 +-
>  arch/arm64/boot/dts/freescale/Makefile             |  12 +-
>  .../boot/dts/freescale/imx95-libra-rdk-fpsc.dts    | 318 ------------
>  .../imx95-phyflex-fpsc-g-som-temperature.dtso      |  23 +
>  ...ore-fpsc.dtsi => imx95-phyflex-fpsc-g-som.dtsi} | 220 +++++---
>  .../imx95-phyflex-libra-rdk-bluetooth-88w8987.dtso |  19 +
>  .../boot/dts/freescale/imx95-phyflex-libra-rdk.dts | 576 +++++++++++++++++++++
>  7 files changed, 787 insertions(+), 387 deletions(-)
> ---
> base-commit: 7c590854a7fbdeb6049a1e8bb6eb958c79b4b45b
> change-id: 20260911-wip-bhahn-imx95_upstreaming-99947bb5aea0
>
> Best regards,
> --
> Benjamin Hahn <B.Hahn@phytec.de>
>

