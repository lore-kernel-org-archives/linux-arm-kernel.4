Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162AA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YjXbR1yX;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=e+35Ealx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=khl/O9WqSC5OeHgtvd/HN3JvQ+MUyicfFKv124lpa38=; b=YjXbR1yXAlj1hcwfOO0/1Ohu75
	iBTH2S98Yvn1XUqkviNkLIfXH5Xu9gAeaY+wD3lo8QvbxZrxCGG1AVO254DLvLezq5wdXD9M0RMPs
	mD73g1D6KUVorC8+YMXiK6PjdA++gGIuLMc2UXoen2SSCePLXPBBBL1JV/iyR0F1+RjRx+rpjSl11
	iwPk4kqI/JRt/GxI60TA6Xtp/BSCczi+E5gNuTMV6dZYjcKdJDfxkYmU/mWPPmih5aMDpYluP1i/J
	5jJNxekYV843FBhO+USKMDuFSkjnVMTAXKGfETFlLK7ncW+PCKZ1IRmS/y99cw6puYF1cnVjzy77A
	EfuwlaaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1oc-000000010Lv-1LQN;
	Fri, 11 Dec 2026 14:41:42 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1oY-000000010Kp-1F30
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:41:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mReK4eMQxZ5jKOHAAYz9VCQ5unR08IPhDIJ3fcnBqbomxbhR0x5eg4t/CMjJDujytGFvEdgwtRVj/y97EepJbNz5qBYSw6YCpyJeGKEqDqt/S5qs3QF7alflIr3AtQT+P72x5QCpKYG+zko66xyqGySzzMNc9iNtP/4w02iqArdSO6F2j5pSRRJBvxjsKHYR3tRNs2ffnV11R0X3Po82qJcpUALc7l+ij/ldW9G1u7sfOtjTdY9mdhEzw7Bbb18AABxazGHat2Lw46xD3cixfjXyaGveONUKjUWIj8pxXYGxLgwc3AEOxxeny3sH+p5QhZr19Clo4u34mVswvNXJnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=khl/O9WqSC5OeHgtvd/HN3JvQ+MUyicfFKv124lpa38=;
 b=B8BevNXxCuy+rTNO73juTpzKwQmeEI1OlvXhoPqROWZyUVCCdsW1N0TFaHpWbxm9Br7M/1IQOfLhqvh3Vy4aLQilyJXnfOSQvcgCkGBtIJoPLYM0tvgxMPI5XTJ54UyCungPxH2gmbPMFiVC9wDC2xQ8omndN9e+l5vn9L4isoKztRYWdlHZD/OsGGAK7+alEu62PowbtruwxV3VV5SHqg5K69XTjZCm/tfSk0IYRkceWomffbGDCncp093jJJdAq03ztsx8m8muSiCD1QSStmsG+mksA121LPJ3jH6qCes/tbnD25gbDzydldbRCsrSFeNmUbiqa5OeAR9ohvAqkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=khl/O9WqSC5OeHgtvd/HN3JvQ+MUyicfFKv124lpa38=;
 b=e+35Ealxi7iv6Wz8rI58QQGzplEUJkmqP++HcPpAKJM5nt0uAtEwtlPTNZJ23E3G/KApG7LS7rfdGH3l/DZxO31X8oNUjZpNbLY+U/bAmQu1mBYvEiAUJVA+kBlQcZUvZ8DY0Qax4eo1sJlgS1pdyjoVEF7QGcfLhWJn6QcPWbCZWcCzw/UMhLbzm3XQVE9iC5OsKE5+xN+V7ZmOHB84MplH3LFMoL/ol/vXCRYMHIIxYYhddYdRiCN3NudesK6k/NVy4Cr8ft9PM+N6wnnSJOjqA/CoJegubbdQq1+RqTPqT9H/otVXgWysYnEV/RXRPPsgfRODfJ7IBUKSTE8zrg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB8PR04MB6907.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 14:41:32 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 14:41:32 +0000
Date: Fri, 11 Dec 2026 08:41:21 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Radu Rendec <radu@rendec.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH RFC] arm64: dts: imx8mp-evk: Fix pcie0 initialization on
 newer kernels
Message-ID: <axwLkS5ZadCC4ElF@SMW015318>
References: <20261211-imx8mp-evk-pcie-gpio-v1-1-f603e8a2d6c6@rendec.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-imx8mp-evk-pcie-gpio-v1-1-f603e8a2d6c6@rendec.net>
X-ClientProxiedBy: PH7P221CA0067.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:328::28) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB8PR04MB6907:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0ae42291-197d-4797-be9b-9a8a4cb967d5
request-id: 2e2b7e80-6e15-43a5-00b8-08df5794d91f
X-MS-Office365-Filtering-Correlation-Id: 2e2b7e80-6e15-43a5-00b8-08df5794d91f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|19092799006|366016|1800799024|23010399003|376014|56012099006|11063799006|6133799003|22082099003|18002099003|261022075727099003|261026140227099003|261021121427099003|261102123227099003|10067099003|261026121527099003|261028144727099003|261021123027099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: Z/BQ7/8s50PhnL1YI5ZgQFBGJJ1IUvOFyt++OVmrnQlFwbSSYpTFvDJZwTNv8eOumCfVgdeiI1B1Crmls1/E4TN1HBWB2SESQU6drq6rOecEz1eFPkkskOdRlyGQbv/Eqj4QO0KP8gSYuljOLY+m00kVYeedHl/mg3+8ihlMA7RreW9xRL4eYx4BzVbKDoe66d6Lxg5ttMl1EsGY2Kot2us8zxa8Dxe9PkQJ6UnJHaqFK9bK6rk7VPU8Vcj5MxFL4yuUj9X0ZjPF/YBPi7CRy5AtEx7GnfKc1F997s8pnsb3EF1vnhjF6yKdpbJmKrBSDkyidsH+iXd7sAh5btdVI0x3g5LjPiXJNfTxwrve1DdmQNzK3S2vNgr0xK9AijB7LygJVf4iG8DmxWKDo1Z+170RZgM0+ZEso8fnAwemYdJN1N2jIUoZRxldJMu/v/AGDkuTQOuZTT1Y7/txW4MADos7XgMxIc2MJT3PEK6UWUd/feLQqbLI2KP0sQhg/nFxQkDIzXhfW7gIZn+HvRZOGK/uBeQ0U7A2MLMVQVB1CsMUypBzfm/0PJclbFFtuSpSE+scavc3tBJdAuCPzP66e0A2gz3hSBs8sQF+GBgKBIjs0Stk2JiNcRv1b+fdpujiQjrCgtxUsYklz+DOIRCeR2zH777c448sXJageG0QrLc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(19092799006)(366016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261026140227099003)(261021121427099003)(261102123227099003)(10067099003)(261026121527099003)(261028144727099003)(261021123027099003)(261009223027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fFyqLnqQnPEvhhbR5uvLg8ascMpLH/MApMvX4iWragJ1PrAyRH7tK5cUIH14?=
 =?us-ascii?Q?4XzHkeJG+5gk0URsS/aPD6jmBW4oZLfe6lmKhvnsXbqTiuG9/QNA1enSddYq?=
 =?us-ascii?Q?c5ppKkdOKTu8svViTD8lGCAnW7ylm0K3rZm5jJom13Nh2JrCFezpocF1Bhrr?=
 =?us-ascii?Q?yLB5hrI6nLj9nBoTaot/Q2G6RZx0Wonaow0BUmdgOZ3yRplgqF/MafJp41iK?=
 =?us-ascii?Q?XAFye75pE18ex+1OMUvb7kbHcINLnuD+oadGZtM+yrXd0b4aMlzXkoIdGddQ?=
 =?us-ascii?Q?OlLch/w4LhWzZJNoEcMjWZwi2tYAMNGGxw17Ho/lGjnbVqdxA+e+Rj3c7OFW?=
 =?us-ascii?Q?2OT8bVIWhIe2V3T6e3K/NJsA7uj7dtIKwCwIs/yEa2QAhXPkl3PPo0POmqpY?=
 =?us-ascii?Q?UZkuFZXPJMWpaVLpgBUTZNBFVBiqfngwUsO8dtTGnEikU6xdI4XhsyaExRjl?=
 =?us-ascii?Q?1jFsVA0nkry2h3PWEbw9EsSdtsG4q5nIZzbQVpph/rwbhuYJV1LuUXfRYpyr?=
 =?us-ascii?Q?xmYkg826S4D8y7wAFQcBT35NxSmJL/s/M2KUH54ZCCmdrgT1Rs9wW3Mp+O/A?=
 =?us-ascii?Q?9j7+LKKvSG6jLaxGllS+q/Fbw1CdTJ+3nTKXa0K+DpWd+ki+ja61Lpluh5+4?=
 =?us-ascii?Q?Pan+73Kz/vMy8VGHggrH2Ij2B61uIfjE1zeQzJCJHhABae3o/CeL5xT1bq50?=
 =?us-ascii?Q?HMNvG/S3W6vIyocKTLAPAgPqI4Xgj1sZW17ggcc0b0hI/NEylyVuqrXX05tP?=
 =?us-ascii?Q?h14UwmSg40j4IJgOnaPRo0+fttfkQPCNtLFH6ACxP6QTXMK/ANApN2/QOAps?=
 =?us-ascii?Q?KNseMy0nW6IeITuZN64mNPWdqupmFcSno0TX/5q9Z2V0wB3Td+Pd9G15khI2?=
 =?us-ascii?Q?wJlMcvHOboY0pOINAepNROjlmGWkNyRg+O/7dqGFWRHKFElc556B2OnMJDpT?=
 =?us-ascii?Q?YEqcCW/pkDviNyb4PtmkcNz7FQhO076lLwL5l48ITaFY46a2ZzHQ+izJSkh9?=
 =?us-ascii?Q?ir425Xt5ZkoODnXKjhzvcrdqdjr4ESXFki5Tlj1kjtol5kX5J1qHf04BE6my?=
 =?us-ascii?Q?bnscwKLx4PmEpjureCdSUeIrNwq/RpoGZj5j0ICz6d99uk4rQEd4fw63QYNm?=
 =?us-ascii?Q?ttnBUkOHr70hnCVRX/IJQ+arH1eQuabvpPeR1LCtmaUJLU/Gw9Q6Hrw6j3Ru?=
 =?us-ascii?Q?DnhhNPIRh7ltvmRR2RhCr/xmDoau0ZXS1FC5AKqwsckO5RshXEScMK9E1dee?=
 =?us-ascii?Q?U39mAY9mk8JhgmlrIF+Nbm9Gd+jtjJT54ULzMH+LJdUbU6Vo0RB0sEbWITdA?=
 =?us-ascii?Q?bof+snR+o/mbhejirTqK3GnFYi8vYSQii4w4PndsPCqvAVdYsg4ATIOhhjxa?=
 =?us-ascii?Q?NHR83jQ2dymOquKxfRoc6lZiGe0kshVFZYa1MfZwFuw4BcspQJBH+VqA8C88?=
 =?us-ascii?Q?fipYu2atj7S0kRnXNmJZFqpbzg/QYAiGb5Yr8c1vIpbRefQEV/fNYwyWZxo3?=
 =?us-ascii?Q?ezuDkQ+QoI7bZoztHEc/chrSqiel5W1/x93SGsB2Ghpt17nEvrM6MuZSCjD8?=
 =?us-ascii?Q?XQ3RkhH2Umzl8LDHfvR3IKE4AZDG+IwfA9Q5MRTyyBdYKaOOjGbBNsxNRBsS?=
 =?us-ascii?Q?a1UHaPRdHIqm4kTdftWiwC4lHHBC6YthBWAf+Ng/C+6BN+dRPCYQY9aKslB1?=
 =?us-ascii?Q?jgKqJBV85toNOD9K8AHytXANScWkxCaTecEDAS+pxqRtlxNnQOGzWb3LUtn2?=
 =?us-ascii?Q?7ILlEyHx0vrJlivEri9sGsgVXT7kd651g/OvcvUorkSnEYVnvpax?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e2b7e80-6e15-43a5-00b8-08df5794d91f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:41:32.1712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9EOuvxxHXOPvthcjzOrS/K6eGYuUpzLq57iza/9RxKjU5JqTsdNoE11ljlRRywYFwOfc3skGXxbXAbOC0NxSJZHHatvdeExQWdgJxBZre7FX5yavAG/Jb0QhWMNFvzxS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB6907
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_064138_337656_FCA705B8 
X-CRM114-Status: GOOD (  26.68  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 08:08:11AM -0500, Radu Rendec wrote:
> Commit 396fbe9a028d ("arm64: dts: imx8mp: Add Root Port node and PERST
> property") added a root port node, including the "reset-gpios" node,
> which is now present in both the pcie0 node and its nested root port
> node.
>
> With more recent changes to the GPIO core, the pcie0 initialization
> fails. Because the same GPIO pin is referenced by two different nodes,
> the GPIO core assumes GPIOD_FLAG_SHARED and takes a different path,
> which fails with -517. The error is propagated through the return path
> of the whole initialization stack, making the pcie0 initialization fail
> too. For the record, this is the (failing) call stack:
>   gpiod_find_and_request
>   devm_fwnode_gpiod_get_index
>   devm_fwnode_gpiod_get
>   pci_host_common_parse_perst
>   pci_host_common_parse_port
>   pci_host_common_parse_ports
>   imx_pcie_host_init
>   dw_pcie_host_init
>   imx_pcie_probe
>
> Remove the legacy "reset-gpios" node immediately under the pcie0 node.
> This breaks compatibility with older kernels.

I think we have to go through this way.

Frank

>
> Signed-off-by: Radu Rendec <radu@rendec.net>
> ---
> I'm sending this as a RFC because I'm not convinced it's the right way
> to fix the issue. Clearly the "reset-gpio" was kept in its original
> place to preserve compatibility with older kernels, which is now broken
> by the fix. But I don't have a better idea.
>
> One thing that comes to mind is that perhaps the GPIO core should not
> set GPIOD_FLAG_SHARED if the same pin is referenced by two nodes where
> one is a descendant of the other. But that sounds more like a hack and
> it can easily create confusion and/or problems when that scenario is
> intentional and the GPIO pin really is used by both nodes.
> ---
>  arch/arm64/boot/dts/freescale/imx8mp-evk.dts | 2 --
>  1 file changed, 2 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts b/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> index 7bdd641292fb61d11acd488837c387c7d97a7b7e..8986a0e2d727089b4989e4985e187d7a2406f5fa 100644
> --- a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> +++ b/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> @@ -819,8 +819,6 @@ &pcie_phy {
>  &pcie0 {
>  	pinctrl-names = "default";
>  	pinctrl-0 = <&pinctrl_pcie0>;
> -	/* This property is deprecated, use reset-gpios from the Root Port node. */
> -	reset-gpio = <&gpio2 7 GPIO_ACTIVE_LOW>;
>  	/* This property is deprecated, use power supply from the Root Port node. */
>  	vpcie-supply = <&reg_pcie0>;
>  	vpcie3v3aux-supply = <&reg_pcie0>;
>
> ---
> base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
> change-id: 20261211-imx8mp-evk-pcie-gpio-67ebb1f92d9f
>
> Best regards,
> --
> Radu Rendec <radu@rendec.net>
>
>

