Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391FB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tyTM30Lv;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KfaHA6a5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pYdWKeWIHaWBM5nA6YSDsH+MZxBMKMmnmIoxh6nvyn0=; b=tyTM30LvRFNAzWHN4ijNVvwtMR
	8w0e6cUTfihQK3mt781aXCvM9cCmvPriwy9C+uSlF6ncEe9i9gaO+vDxydM8lJHQELQ64fIuIauTG
	LGCuPG4Zs0K2DAOwddk2dVBl/Z2fdoOidnBHEeIrHx6FFd34n3DQyHWJDciLGMeOvM6Sz8rFaNkVP
	lN6gJqIq5QWMz1LW/5Jjfz5CFhvdW52V7p1GfLlmkWxGs0dgdUHXMnwJ6NNolv0I6Tbtm0izzD1XD
	fpEL3Oz3MKt1elSdC7bgTaOi82BX413O2BS1nxYBc/O55LNPMYdcYcMT42rwC3jkJ9r+2ipuxjzEQ
	irniSoig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Xw-00000001UC3-0HZG;
	Fri, 11 Dec 2026 17:36:40 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Xt-00000001UAa-0NFy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:36:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EFN8GJGH/R9nrtIEKVjnYFNzwZXPtSEQKUz8lxLCi2jjmkW36gdpU1r6bNmrSECN4jnsAFKAwe2MV8RwO4EHMB9rjuPjBUUghskofNJ6hvEGUrSCP141OdWSiPjc7/A9XxEjnmqishxeub/TGn6ZWlUloLz/JhpxbQzhCPNN5/APz/aOo9/uJ8BOxDTnSgsrCWqSwsaI7kTNz5fap9OuLmeZ2tCCDkbK69inz+q2lIP+hjGKKkgGXqGJYqNJQBTNfZ4jQJq9o/RlBKUJfoXfIcXe0l7/nwGostsFLB4zBsjShU4qh4Y1IEi00oiXt7YCdesuqDGH7QUBz133LL707g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pYdWKeWIHaWBM5nA6YSDsH+MZxBMKMmnmIoxh6nvyn0=;
 b=HDlb778lEYJs6EeN6yFaquiSVTs8m+gYSlmXjCQjtvA+JClBg4upDsykknbVNvPNGNJTm4IIIVWsM4S6X0PFBLYGRhSBHjsEJLa1V8mWL+uPilzLJ4f2Hm42rTAHGZ3gybt68aUMm36e9fbvbXbKS2jNrQYPVoomMZmXvpev0Ok1QRouXHIME9yR6bL/WWuKj//3vFGBa2DHbsre8IM/2gVbRnVNdkBh0J+7ME9P1cETbKHIW4FzPYMG1edS9txjOLOJnPvxczye2KHgrX0Xj9WAJCmJbd++W2n2wfCpt9EANvY0O6Cuk1ZllvMs5uV0Ku/O88LhAeVOE51N/ok7Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pYdWKeWIHaWBM5nA6YSDsH+MZxBMKMmnmIoxh6nvyn0=;
 b=KfaHA6a5C+L6mYCJCKzxQ6gE3dCu6bOtApffZiu1keK0pHdBhky0fDjaH5Op2lEpMp7ORIh+1oG7oIOHKzeVY8/S72eRLBZT5zXP7MYvJBISmUIvl6HxdxKzxeRMAZSQRqegigyAIixC4xd18BCoM5Xoje8JX34rIusmDPVZLL3pIEzvUFFNqNZRWzxQGpgTPzqtM3Z7p/JRqKpzmGHJ9oRnqVIa3HXHNB4U6Fl2H/XBPVUf4ltSajhLufMXMBqY0IuqIeVvloWSJDYvI0VdxMD30TCqnbcia7/dEe1FRg86eQ/3bR996HQe1rVEPxHquuYPw83bdNNh1UzqHizz2g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAWPR04MB10007.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 17:36:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:36:31 +0000
Date: Fri, 11 Dec 2026 11:36:24 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: Frank.Li@nxp.com, gary.bisson@boundarydevices.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY
 addresses
Message-ID: <axw0mJn6rK93onna@SMW015318>
References: <20261211155536.916824-1-festevam@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211155536.916824-1-festevam@gmail.com>
X-ClientProxiedBy: CPH2EPF0000012C.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::606) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAWPR04MB10007:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1ef53e7e-e324-4361-a804-62719f2f3315
request-id: fc8bc842-c928-4804-c1a3-08df57ad4b32
X-MS-Office365-Filtering-Correlation-Id: fc8bc842-c928-4804-c1a3-08df57ad4b32
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|19092799006|22082099003|18002099003|261028144727099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|10067099003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: hIt2WCB+KwL2ilqO1FcLs7M+A9jOGRuoih1ojlKo32LSWmtaOzS86dxj3P+A/nMiA3FsadDRNF9pK1rB/sWZ5x6bq1LTl/WK7BTntkWX+Fe9KOG01ond/Cr5svudL2xBxcKPVvgfsyDa5vF4Y3+MhfmAW//M3aK0KuffDosAh92cySD60cHLroBCzr5528/SEjb+BBullfJLpxTHjE9BTOOdPV6GOmU+ZWVGPVYrxv9tajk7/z+sCLsUV9ZGqKFjPlpyhpcne6FqWKBi6byLXA+OryNz4rx9ZrqkbflzNAejjWAN9Qql5Gn7Tk0uPjfkJcew4tEXvB3Bc7K9TCWcxa0rANHeWhzl028MQJdB+tjFqRaZoat3VvRLWHUv1vGOiCnBj7wY58jYJvsERRaJ3frCY/krcnI8NyvzYzpCmMaNLnlcqZXMugWVnDCxki6CFBVXhrYD86HryLCADZdbKWgPdJderkcda5KmfMEtmuvixsBzY7ZDwAfYncOEsn5odsBfp1i2nXxeX6CdtvzEVPyi0p2sPpA1/Cf03ssLHFgUWHISnpDXDy4BJ0G2DpMI3O4KqkQ0fNE1LJdiWA/rntYWOAwXCEJb5b1EUWuBDoN9DKQ7MUOaGBvE1M7l/dR/
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(19092799006)(22082099003)(18002099003)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(10067099003)(11063799006)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dboWp1CkTnBtow8P4G8KPkF+EO8pmkIOSY299cF8I3sS7gmuMAnD843ruVP/?=
 =?us-ascii?Q?LdXIWDmeeqs7yI3uqWHBEXkLYRv387YDWgK/3ttP6iUgCng/bLSjHYqqDm6A?=
 =?us-ascii?Q?b6bFFHXU/vlixvtzTJFoVIC7Apme0hAUADizlyPdjrfQnIZdE6SWEI+V3udr?=
 =?us-ascii?Q?WzMNnmm/7edGKA+n7NXfihkc7erzYBmZLZtN2adyoK8XMKKXBv0Rds117MGl?=
 =?us-ascii?Q?X7fNdE2l/raKderFbovnSNGECutf8RP1LQKYmkKhxWtl5ivHSW5cYRsemgbL?=
 =?us-ascii?Q?WnGhWVme5/0ll7Sv2HjxbIsyH65Jw1lVZt2+lsWnI3SQjPVsyuPFxAjWy8F7?=
 =?us-ascii?Q?WNnXbgh9a/B5A6UWAc8BtJiYQAiioSnkCeDyRjlesnGZaQoMgX/uR5cXfL6G?=
 =?us-ascii?Q?h8pCy2qG2FSGYcTg7vuXq4CNAVM6HJFNCxHamYROxkq9HpH0J4ycWKscRHuV?=
 =?us-ascii?Q?Avr4BhzN4FtcxlkBcwueEzQ5L26hs+IB2zVkiR7OyXUrmrthjlmiM1tlwt/d?=
 =?us-ascii?Q?JLHHTxs3kzhnbKz38q4WxyBFlL/PcD2HN+cEtJLDM6gk3uLybS4d5+xVDoi3?=
 =?us-ascii?Q?SEEpLQrtj/9c5/hh3LXzWBV9jkYT/uAKoC8nsUhq3dIRvzIKiQONLv0O+6iB?=
 =?us-ascii?Q?KFxF7AvYc05Eow/rj0CEHibzd8WpK0XbxLwW8vH8fEvUxaBUcbC3TDEnZaUY?=
 =?us-ascii?Q?5RAmezroKIuigiEc97cD51FNdTQZSBEfTnoQHyxvheL0vRG+fiP+l6dMkbsZ?=
 =?us-ascii?Q?+Sv1RhTaP77mPN6sGblD5wCp4XBh5lard84GZK0Lz60CFHjz/weDzaxviCEA?=
 =?us-ascii?Q?jT4raECWO6FMyxHpZkv1YV3bzpmEuMjGPCqjEhJ/zTN9z/IjZshjkTpaok+o?=
 =?us-ascii?Q?4nQj+ZaZpL5VH1sEp9jgPeVz/+RxIqixnc23Je3op0RANAvmcqC6cT+2x5Kx?=
 =?us-ascii?Q?s+IJTV6WmiA0exQKPjG02iT7lWaFpck2QYv+4VbJBrNUsSdwoV5Jwv56ID9H?=
 =?us-ascii?Q?cAVPnrEPnjjYQ/hUReJAn6swlhNssYp5q7I5MKncHWNEMBZ2K/ArKqd+S60s?=
 =?us-ascii?Q?WErNLJEpimnZSyFtESg9aoOxaTTMK/4G0fFuJtmJ4PbpxmWrIail/+bQuF+n?=
 =?us-ascii?Q?s1fojlXTlNjiaiaOKsgLIb0e87Fe0tZvDZ9FU31k4mQXVBvKYJcynDkoMRtP?=
 =?us-ascii?Q?k4bCq3vIbqLteOT/MCzaGIF9vv0YFtz+lSc40yOuKe2+PtscujiNxiCBL4Sz?=
 =?us-ascii?Q?Z+2yXG1NPIPzXs/UX6duz5c0sSXASKZPrw2B+nM/bh6PEL83At+bAcu7btya?=
 =?us-ascii?Q?3bxLeOvSKXUNUipss/A9RsBp3W9j4QXz3lg1j0pEFr020nmygj93x/ZYJ3xS?=
 =?us-ascii?Q?PHfpBV4BrA+aSIBO0ZoSbwuhXfI1rDL7IGD9TgPukCg+WO33CNqzB5Jicd7K?=
 =?us-ascii?Q?EH9N++xaYyqlhW22yAJOWrI0JCW0pt0erFq3c74W1ROVHeVnRtu55P3wkg73?=
 =?us-ascii?Q?uiNMGF6ou8n55Z3WExImbB25ZbLwqqDRBHTNcTYULGEixBIWaZgQIPmkpWhY?=
 =?us-ascii?Q?NH7EaILiK9Nup4Te8nxcoZl8WHV1IpMiUp07Cp8X82nbAR7HnpHD34o9UD8V?=
 =?us-ascii?Q?RnrrXQgvX71rlyQeUKyeQXJqWN6dLFHN12cxK6FaiV+EuXa+xLUaoomJTA6e?=
 =?us-ascii?Q?vIiVRUDI4TtkEUDP4ExEBvHIMi1Qj/oPmoVffzbNHgOrPIMgN+lEoQLkfJLH?=
 =?us-ascii?Q?HHvD0ciQf9Qtu5gLv91gdgBKXJXEBoPeCpM3vxpUrKuVCzKHkD+S?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc8bc842-c928-4804-c1a3-08df57ad4b32
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:36:31.4707
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OAQmrtcScTo5vCMXzUKXgU0tUEyRIS4Bwwv4aA3BtdsB7DaQEjSSRTv9X9R5ULdUlw/ctQqW56KXpaGQlNEWj54ISp83MyElOn4vILO+LwBOxxDhbNqbwqhlfR6Qneh5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB10007
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_093637_136341_2AD43E2C 
X-CRM114-Status: GOOD (  13.69  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:55:35PM -0300, Fabio Estevam wrote:
> The Nitrogen6 Lite, Nitrogen6X and SABRE Lite describe an MDIO PHY
> without a unit address or reg property, which causes dt-schema
> warnings:
>
> mdio: Unevaluated properties are not allowed ('ethernet-phy' was unexpected)
> ethernet-phy (ethernet-phy-ieee802.3-c22): 'reg' is a required property
>
> The PHY samples its address straps at reset, and the jack LED wiring
> can affect the address. The mainline U-Boot v2026.10 nitrogen6x board
> code has a probe mask for addresses 4 through 7:
>
> https://github.com/u-boot/u-boot/blob/v2026.10/board/boundary/nitrogen6x/nitrogen6x.c#L287-L294
>
> Describe the candidate addresses in a shared include and retain the
> RGMII skew settings at each address. Omit phy-handle so FEC can attach
> to the PHY found on the bus.
>
> Signed-off-by: Fabio Estevam <festevam@gmail.com>
> ---
...
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
> index cebfd622df68..409fc889fbcd 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-nit6xlite.dtsi
> @@ -4,6 +4,7 @@
>   */
>  #include <dt-bindings/gpio/gpio.h>
>  #include <dt-bindings/input/input.h>
> +#include "imx6qdl-boundary-fec.dtsi"
>
>  / {
>  	chosen {
> @@ -181,34 +182,12 @@ &fec {
>  	pinctrl-names = "default";
>  	pinctrl-0 = <&pinctrl_enet>;
>  	phy-mode = "rgmii";
> -	phy-handle = <&ethphy>;

Needn't phy-handle now? If true, use sperate patch remove phy-handle

Frank

