Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38897606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LQoqHc7I;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UPOi2Rya
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=svMuxHIPW36cadhLyegj6e5cZ8viOQegC2AuTkTYGVY=; b=LQoqHc7IVnbP9AyDH9VTchQDes
	xhebqegCv70w5mp+tmkgpJ4K6x4snD4HrAPHRzT66MLJ1KCmRy3YGGbyo8ZVCIzxSyUnXOEi8j5ne
	9s7At+fpPZ0fUpTTxx53zPkid7tPEM8rc+0ogAYWX3si7fWcnqUkM6LQ1iI8rIXZu0YYwmOAgjd5Q
	KjOp0+GKSij2rh1X0XgjxjtHf99rhmVw84Rraip+pFEh+p1+LXYHKIkQCY0WZ3j1kHuRkoMqjZcRA
	2XflZuTLy+iB2TFJgth3/5gwYkCHW37yJLY3kbluLhBEl1R3tIVNzg4wQwtLqmymNJKUIqA8fFCnu
	HB1iLLjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafHx-00000007E84-2tqP;
	Mon, 07 Dec 2026 20:26:21 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafHs-00000007E6a-31w3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:26:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NgEXB1CZn4FpvoZx5Kad0VFb1tRSQjPUQYpX+qU6OgU6RC8O4oo5duTL8aF1/0fHyw2BT9V3YmCght9QaXV3di+QQADAIoJ9XUhcLdFnZwwoaIrUJ9ebZxcoFcYNdxJpumgutkoSA5IkgbenyWpkDSGkhvno2+tzLDdKIdxWxX0NrGF3NL6mv5X9+ggNNYAWmPxTjbOEcCNkvieD2KRYjCdEBRs/sWh8vyUZ19iKLjWDJeELwa8p2uucMUQOw00BvVU3NqV3d14cIYK4BhehdUSZFfgHjFrbZ87lS9ag2deifXr2Hf3bwW1T3XpxpBqCurqwD5qrmM/oFa18oj6RFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=svMuxHIPW36cadhLyegj6e5cZ8viOQegC2AuTkTYGVY=;
 b=EQUCQraPXf8ecO2r9x/0/azMg6eRBxxPjkMquaO2Yg1zlkKFUG7XIv8Qf7AnIuzW1HXVkGiSVWMMjjJvlkVIEQP9Swoq8V7pscmCRnwOtwADQJSJpiJTP6L5lTpWKS/aJZ/Ef44uD6DWLgc5vBkFhF1yzBzMj1+QRnOmXYvzyZlQru5zAodjgLRcNtnDSEXRnn3eWf9tRuzyhqJjWbo9EyUEp2At7lvoLXqAsfpkIW77Sr5pGVDlBwNDxskN9JYx0CdQSLp9T/E9rE/c7/nKRdlrp51MuRzzydkAsXBHAJL92Taizbz83lIgeAE2g56OV379pLKRDyU7vB+fthpc9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=svMuxHIPW36cadhLyegj6e5cZ8viOQegC2AuTkTYGVY=;
 b=UPOi2RyaVI9iCQDoowUWBAGAc2PgwsiQ+je6mwDaf/YKmx2WHH/o8b2cSnsQmlkPIKYBpuhdKbv3mP89aMM9Rocx+mVcSiQNZ+foij5ok/k7Be73zFy4VEodMWQjwAcz89y9Czz3RvchtLvIcHw2eaaLWTrAVjdRheCR16IxaXRanKlgWF6JwVZgLDDEuhm1Ql4utb5VOPf1UCYYZb3w2RQOyJxIWpc8bHTMSV6POFxt4wA03xrrULNYtTel60YhmC1zQRvNJGvclO9VWh1S4Ap5DLOXp4uNegsfNFUtTy3XzlgV6sGKAlS+xF4rlQY5eiRhoZ21GnrZujVZHGUzfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAWPR04MB9815.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 20:26:08 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:26:08 +0000
Date: Mon, 7 Dec 2026 14:25:55 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>
Subject: Re: [PATCH v6 06/13] ARM: dts: imx6ul: Extend Variscite support and
 add a DART-6UL board
Message-ID: <axcWUzRIBg1g5i9S@SMW015318>
References: <cover.1796660600.git.stefano.r@variscite.com>
 <0ab8f912c9780cc000acd791342ae3336e85cbea.1796660600.git.stefano.r@variscite.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0ab8f912c9780cc000acd791342ae3336e85cbea.1796660600.git.stefano.r@variscite.com>
X-ClientProxiedBy: PH7P221CA0087.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:328::23) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAWPR04MB9815:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3b62b966-101f-404d-bb0d-b9f01fef4611
request-id: 10ba55da-f8de-41a7-7767-08df54a05371
X-MS-Office365-Filtering-Correlation-Id: 10ba55da-f8de-41a7-7767-08df54a05371
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|19092799006|22082099003|18002099003|10067099003|56012099006|261022075727099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: OotJbrbHi1g8qqXqISuseVXjWFAHOsfszCQxxLRe1dxQV8mNTa7xykSE5KKJsuGZJPchUCT218s5VjzxbP/C7E2GlbhAdrqEfxTg0aMTIWHTuxZsemNyPUEvY5HY55YcFxgDvvx2Cg6J27B3iAJSJIRI3ZlPTE5thKKvX0535Q8qZoEtv7l0oznEyYt8sHTmdnYs+lx4DBW7P2FygkGwaGof8yUXM4FYkC8Hl1hWtOc5z4+2pwfl9BeoT8WVEu+3n9wGg0NoPnxGMCP8MbYRRMSqXQx0pL2aBBQzxpAKqKr7jTmgTtz6w6usamMQINCP5p8mpCAkkV/YfvZYMZ/TbHTE4LhM43ZDxUVveCfZdqZ4Ymsau007asAv3qlSic6xEvjaU3lsp+DPBxieIbS+kqEcRuI4c0yOMEf+m33+sk0QEbWx2VnshT0UQJaKXu1hcZOgwIGFYd14kgouM762H5wOEgwqMzfPf7wbqZARDmywDR4DDWIblcBLTnqs4JiIvTfqV+4SE5YSkT8cXbBUDESa+FeqNueTXiObv/sLOfE8fRwURC60qE5P/CwCpet2ir9MbK0PqzUK4AXnpHErNHzqdJB9OpBgpEEgI92gXVo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(19092799006)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Wt1sUhd7UBCsOIbykreG6okTstKLvMz1gsapceHrGk4IBJsz0+S3N2rsOk9+?=
 =?us-ascii?Q?ocaib/+OnpR0C7GijkFnRwhKNFwn8POxZ49Ohi8VsTr+iN2WeS+Ren/lYyhr?=
 =?us-ascii?Q?GigeicE/Vdx52Afct9HNJALtfFZupVg2vf5PbdEWKuZ9HFPENpaUEjcDN+zT?=
 =?us-ascii?Q?9G1nTwRhgw4VBMs53aMBbvy+RHuaO+UNbsyHiPZ1i+jsXks0NVAb+AMSBle/?=
 =?us-ascii?Q?w8v2N/sm6Ni70Z5FRXdaZHVyD1E+TzXOtLCORVF9hAidEKlIb5EmjJ3HSEuv?=
 =?us-ascii?Q?yU/gF9iVrZoKJxn4W+tCIxA3h/ZYMkd1TTBu820CVErbmX1P8Y9yOAbZRrO0?=
 =?us-ascii?Q?rxFlqr0TNItUD+YP2zsMKMeQU5Ab98NT0w7t2vTzny//UesRjQEA6y6tKI9E?=
 =?us-ascii?Q?sKF+ir5sW5Rc3PoD7Y/vT/4mmfqZLWP2ZOWDyyJLmwx0XXnpgXOMs/O7skTb?=
 =?us-ascii?Q?GYXwW1JPuXSFsc0OgOGCQaUwiQnqgmgnmUghrKjrN7Qs9e6ZIKWiIjbdezfF?=
 =?us-ascii?Q?+++IcChitT9q4fndkaf5ctjP5vkFNsXYXYDrV/6DTz/RpMQXRnrtVlB63nOf?=
 =?us-ascii?Q?25yJtBULIDMazo1NqUFvoci7O3iVdajWWK1YGq6h5ELRWzaww9TgHl1q6amC?=
 =?us-ascii?Q?Sf6k0JqxtOOO0MCUiHuKNS48IAWAAPMZt42anvgCyp71vwlw7pD4XCwevYQN?=
 =?us-ascii?Q?PBrqzRrUqA0QPqJGzVBUTAYT7LbSb/ZYmcU6EhHUZFNInNk89teUfVsmniAc?=
 =?us-ascii?Q?Xh2+TYeaFbUImbEUxeUId+bIEYsnZNYxRnKpWwDiBZmzGlZW0PA/Rg6ayU8b?=
 =?us-ascii?Q?u4GEuhFYS5h9idEqjnYIp+adhdvh0YtbRn8QTIwcQMrNZqnVOPGdA5Po9+Un?=
 =?us-ascii?Q?ArQrXeKlIRWnd96JX1yTBPUh8tYnrJK1UaDFungviz5uUn5u4dtOjGy2QcT8?=
 =?us-ascii?Q?2Q8m7n/X5pxFR7cUBhx1+/13FWStix7hTJbWLpyKFDG37Qs/ZqCf5Np44UdC?=
 =?us-ascii?Q?kNrAwW4ZkyT9P2ZpWompXqtDDKlYS7gVUsweY3nheitWK+tkquauRY5Xn3VG?=
 =?us-ascii?Q?KlTmrzg0i7v3UcTAAM7EAGuh2MS1I485V+KEOSlHRyWdCEVpQWkS4YNaaTiI?=
 =?us-ascii?Q?TN4BHyrzvzNEjLnfVJrcMypvJ08H7vH2+BQgtHZFXlGATvojhluEkH3PWZ7k?=
 =?us-ascii?Q?uCsawO4tVy4zTkCwahev2oonVsfB04KISJ5PmbSGKBhbvYr608H4xanDs4Rd?=
 =?us-ascii?Q?rakLkZFW1Ad74RqLcWGrvVUvtwYTvvLd7KIXT6+GJjwML2Xgsyc9yyOxwhwr?=
 =?us-ascii?Q?dUhHtmy5i1wEJuaClTxvMFsRMcxsicyKppX6jfkS4IqysVCfGDBZytKPLxuc?=
 =?us-ascii?Q?yuEgj9NVsXhWF/NM5YlKU9fN+RmMz9U1K/74aU7OOtmREC2KrpTA5xtf8HWO?=
 =?us-ascii?Q?OTf+8w2G46NnxGX+BAdD73f2k98yMjSXsdLbF0eOeocG8xmjZdTDlNBosghp?=
 =?us-ascii?Q?zYqPGjXLZTJGD5H1GbDCF43KxXAPB+v3JizHtiSCZfbvNZtfBx0/NOesivpx?=
 =?us-ascii?Q?CMaXENXFu/zNWUe/bHgKs1UCHrgptmMw2DJqylISO4BKBpwQWA4giqLUbfg9?=
 =?us-ascii?Q?9z/+JAjXtHJQO5BAn12G3cUwhydprIBzifop/r4ZWBG0mLIt8MfLek4/du7H?=
 =?us-ascii?Q?qnCEFHeAHgMXa3kLTdJrlGu03xKcKDp5fVucUPoMEH17M81wIGf6wxJDB6U0?=
 =?us-ascii?Q?ufjQohPk8SIpK8HSgwdUBti/YGIM9SJtRwjyGRLG6rVHviFetZmi?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10ba55da-f8de-41a7-7767-08df54a05371
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:26:08.3513
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jT4G1PiWHF9NvaIylYgeEGG1UqBfxtqvOKkupsQTXkz0VeqlupWZOwIkXjKo/G6r43foZJkSLf4BDM8QTA+wVC0hG9SoTUQ/SrmDP8Q42aYwXL6hUz4lXe18u3rwserT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9815
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_122618_610621_78305052 
X-CRM114-Status: GOOD (  13.25  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 07:25:49PM +0100, Stefano Radaelli wrote:
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> Describe the shared DART module and carrier, the i.MX6UL SNVS pads
> and the VAR-SOM ADC reference. Move the panel timings into the LVDS
> option for reuse on DART with its PWM1 backlight.
>
> Register the eMMC VAR-6ULCustomBoard with microSD and WM8904 as
> the first board using the DART module on this SoC.
>
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
> ---
...
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
> @@ -0,0 +1,21 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
> + */
> +
> +/dts-v1/;
> +
> +#include "imx6ul.dtsi"
> +#include "imx6ul-var-dart.dtsi"
> +#include "imx6ul-imx6ull-var-emmc.dtsi"
> +#include "imx6ul-imx6ull-var-dart-wm8904.dtsi"
> +#include "imx6ul-var-dart-6ulcustomboard.dtsi"
> +#include "imx6ul-var-dart-lvds-panel.dtsi"
> +#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"

Can you help split to more small part? Like just add basic function for
imx6ul-var-dart-emmc-sd-card-6ulcustomboard, then add lvds-panel.

So It will be easy to track include toplogic

Frank

