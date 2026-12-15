Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889D3606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fSlcHuE6;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Nu2yEyzn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FuSVzMDrtyb+gTNJBTa6d0fND0IIN/Y7xFVNATKxcu8=; b=fSlcHuE66FfxNUx0MAn/3YxVVO
	fHYyPMnSLsfaljxtr/MNvrs5j2Yb9Vx17JpsAEqUPbUGm1jcmWOn3WPgg0QF500tdkzC7ZqIxmDol
	6IC4e4wec0FSjym7goqFfxeYe8/yjx0ItTPeyA+MzxGJJOMW1Avv9C80L6cpbYYCth9G4i8x96XL+
	FIsrMdSvJn2ZAkybl/XQ5/l3dZ2sJ+7IBGGOYdToTZfJ3GZ10KUhABQwX9BlE3WUOUjnpBNMupfCH
	yFugvmROKKn/WEOwK2et9vGSDykvk0WB1GLnaNC2Zs6pltsJQSFKN9lGsgV9VZP45XQ4PgX0n2/iJ
	oj4O0xcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUHD-0000000AzT8-0OId;
	Tue, 15 Dec 2026 15:17:16 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUH6-0000000AzRO-0l9R
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:17:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=spFeLrIG9yj0kokvVKWhbqczSv9ET9+/IrNhi3+Bygff+G5Ty27qCNfCQxx9NRwSqSZA6CGQh5KFebz7p2cdDD2+iNZfxvtRQe4u7UfgftyhDhQhTv63xrTMECXUlWfIzqkH4tqPOeB1dAmmmGGJ8GPoh8ZNkjgPfID8y3ydWztJKKZ7viF0Du5B/QqiDetKEqEWfExBquGbO3FMabcYF9ekH2H8hm7oBk8J9kdUEPLBnbT/Zl1SYuwHZ+DGkaqN+L+cuqrP8SSOLSVF3GbBPD3KEuC6y18hjL2/OYDHzU6qrRy+AOpw+EoZckjNJvksCvmsizu4fTcORwyFDO2RoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FuSVzMDrtyb+gTNJBTa6d0fND0IIN/Y7xFVNATKxcu8=;
 b=ExW3uAUvz0stiehl2BQ5c42aBXYJ5sLiwmC9bsVFkd9kdAxAvkdID8x8jYDBjd4g3PoASIfi8h0hNR8YfB/KA+jpwUVcsfvCMJWOztNT3LkmMvxjGSaSgOL9Vd4ES9GBBl4HsS+vxkfWobCtRlLCfnZyBr5nNAvFx6hzBYAZOWuZauXSKKdJcoh1qzvNLJgzY4RDfeckMLRoODUbKj8ximoCP9Hrkf5hLojK340qWALqTjv/o36PTLdGLY3pd72ViDRSqFmNmM8yGaHSZI2M4b+X/6NY16LjB3lH83ZpwoJXfhmi1dG1V+A8sLNSk5N9OVzSis+/yUrIt59prmNLNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FuSVzMDrtyb+gTNJBTa6d0fND0IIN/Y7xFVNATKxcu8=;
 b=Nu2yEyzntAe5etZx5vYGj6jTJBDfqmlPN0KhuMCQ5NNcp7jMZVoLWc1nZoaUurWgTwafO2Hm6eX9z8zksq23+FDdrMX/0K7aaHtwUn8HXnFvGigxGOJtT/KA2HztRXkvKehmZ8mOi2ez99DvBJKCFaj1tR1tCPaM5UAHPcNymK4Yt0Eb8wC1xSaJYRcby98EzwyvrI6P7sQYgwvR/PwNrpYn5Hkq+iwwlvdflVGsf6OSJ3J1m35HLdigWDPTbvOWFUoAVN0VVM2AaujK1TDmBTE5ayzTYb+Z097DtlMd65GwUqB33NNTpIIgqKw6jqhA5FAq8FkVPaxvjX6HjN+xdg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB355282.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:17:01 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:17:01 +0000
Date: Tue, 15 Dec 2026 09:16:52 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Adrian Alonso <adrian.alonso@nxp.com>,
	Mihai Serban <mihai.serban@nxp.com>,
	Viorel Suman <viorel.suman@nxp.com>, linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: Re: [PATCH linux-next] ASoC: imx-card: Release DAI link node
 references on teardown
Message-ID: <ayFZ5PGTENuPtt5m@SMW015318>
References: <20261215092317.3027652-1-shengjiu.wang@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215092317.3027652-1-shengjiu.wang@oss.nxp.com>
X-ClientProxiedBy: CPH0EPF000005F5.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::62e) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB355282:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0e347d0f-092c-4c67-857e-6e91afd94017
request-id: 1154d2de-81e6-4d3f-2be0-08df5abe77df
X-MS-Office365-Filtering-Correlation-Id: 1154d2de-81e6-4d3f-2be0-08df5abe77df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|7416014|19092799006|1800799024|23010399003|10067099003|18002099003|22082099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|56012099006|11063799006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: lI7X9392L8rC02ZLSWnf4FHI/Ja7AFtc7HVIEtmiOdMdbXYgVa4af7HsXzjo2+73x34D6olZ3likoUGzxgTbLUCxo7T8UmxLfh/XBTl/wzt7yNSJ08782LbP1y6tDV/D628kcvhkLWtcPEf1LJ4Q6okdzumau6bFY36fK4X+vKlXhl3QPe9DGpwYCdKFj6vQw71XG88o06qlwkdClMpjObCUsOqMnHQkk1jlDftrOJ/OUmN7YUOu8dp/SvMiwfGTCx5YRz/4GFhFIYQ5DDgbbuUjVPGUzQYEgQc3d+TGTXaI43PwI1fZBr8y5D/6YN3dCQTZIgYnwOJdGobV7zIJdBIH6/+kov5KFxf/aFkoMxj9dm4roYC0RGKClieGqZBeLum3RFEx6uNDuiHQwI/B4jEu1gPcCHiPOWY2UtPZPRHLKvuH+wZ2nX3ys8QTC3AuFRfdp8TThk/F3JBHxQ+r6xLQlgj6WzleWarIUizQPCc5x1o8ynP0x7o44fFXI2qXu8gXYmbqwozTIwjdOIDjU4Wk5ZEaCeGsgk3Zy9Ji2vmreMcihlpUf2XrBe/MJ5zDy9ukaDpv06AhFmUNxmpwR+5iXPuB62DTjSfQMT3misMjiDdKBZWySrwq809KzwDBUYUN3xUNz5FqO34lcaH0HeUqWhlNYnsQIF4eP77ucy4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(7416014)(19092799006)(1800799024)(23010399003)(10067099003)(18002099003)(22082099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rWcJw4DhEOxC7xBJC7x2NtxTUqlui4wWiyi/YZIi4t3n7wJwun1dP/NrOSBV?=
 =?us-ascii?Q?Ywr7pM2whMHOqgvrNXLY4YpOGlnjPDfGrNwRcegAc0Vhtx31UG/2naoUdsRw?=
 =?us-ascii?Q?5/MdVL39S6w0X87fxV+6Y/3oGhF4dq1dv9pLUerEIy0HHTJcuDR0360f5XDc?=
 =?us-ascii?Q?tfYkqNzUnFad74Tw/rlooyUcZBp2UWV6GdHexrgItDiIjXrmGUtGzFjp74DK?=
 =?us-ascii?Q?DXYQkLQ0yBibyCqF5nJutwGk8lxZTHwCPNee5YJXEptcwC4EKpxjvaycbOVE?=
 =?us-ascii?Q?JOTxpDv+GuFHIHiHAqNx9E3L8WPq3YV1LJspvqjZtAXKsXRQb2ROFMRTGPdy?=
 =?us-ascii?Q?EqZ/zY99mFoQx0ZiA021F3ctNDuMtUO/K2+6tWwGZYgo5BIX6x5DcDGxKNIA?=
 =?us-ascii?Q?wE7XKcHBaL1d/1EcjRnyDdiKANYEaDsuOfkXBtPbQ41bcVa3YnURg4xMsHnv?=
 =?us-ascii?Q?ffYM+3ptA3TM86dFRXH+VNDBY0cgeeFC2hJgENjnCjh5awhzdjKq9t7viEGk?=
 =?us-ascii?Q?KC66JacFTIhAtuHflEWU39h3GWNA/xQGx1iIAl9kSUALy5XOwZjLVJI7IOZ5?=
 =?us-ascii?Q?3nAn8kYYX9Q9wOImOJPpvHHclCiDGR/4SaV3cooQsSASlMjAcoJg0efVio9D?=
 =?us-ascii?Q?dPR8fDG52AeVi+y199coWrBJjsoSHmrUMeSglcz/uUM7qICgUprohFO3V2dQ?=
 =?us-ascii?Q?1dBxBCjkzeE+qYe1tYwgVxfd63H+Mn8Vb1gDfkJ/vAkTg3t427dfGjqup10u?=
 =?us-ascii?Q?iRh7BdF4IxHlu/dtR3jnto8LGUHpaspPzmF2yBi4ZuboQAiGmMG4KPlD+uo0?=
 =?us-ascii?Q?hIKtFfrwxgdOy6QQ1N9oebBQQgaob/HxL2hZbNYY6aCdsRRC6Vx5kt4+8MCD?=
 =?us-ascii?Q?fg3xe7LL+AJQsOY2fZFT5+98lHi83Sp0I0lSDosa3ygY5BxcXMmuWNP7Srqt?=
 =?us-ascii?Q?gfg8tL6gsEWsJtvE44kGOWcz7BrrCAUiaMI1FtdOaPlHpiVLjikxqsKNeS4Z?=
 =?us-ascii?Q?MAj2+cOIGFAx8KiMh8iMrYLQrPkpSWJNIpVYX/l0CGGMwkIrsgJaY9C2QIfL?=
 =?us-ascii?Q?91qUR7dOqLewt+BaU7IH5MP4O9UODzFjuukELte/L85sCQbp7iZCyW2G0WzT?=
 =?us-ascii?Q?ODomrQkCyDie5nOv5FKGTG5hIvPbTdXRobdJhEgAXvMrXs6xv0CANPwVSEJb?=
 =?us-ascii?Q?RBTNMoVXVrxakELoLxQ8xVipid+b8MN/i4PO5NLehVnwWNF3h+Kdjw0sgQIG?=
 =?us-ascii?Q?WALKCTmNQtkWHt7ZI8U6TSB0LDEg1xpiVxmTk0kLQ/3RvdX3aXP1xWAN/KLt?=
 =?us-ascii?Q?rOUw6s+k4Yzf4IsLdTOHF8187Cxt5doLVrywWySorlQcXwOsUNTLFhnqTGEa?=
 =?us-ascii?Q?JYZXbfO72wpHJkO+nNKqrmW06iOemG3Fc9YsFVkOZUyAXTsC08Mix4JU8dTA?=
 =?us-ascii?Q?k6zHlJrbVDpfJ8JqhXdsy58JmNhpK+j6esD3bMD7LlOCp2DfqsOndOARRiZ/?=
 =?us-ascii?Q?IkWKdDLOv+Uya8x7nT1GGgPXXOwRiavLuwZsmSzKuiKGPOkeQHD9+00WS/Hs?=
 =?us-ascii?Q?PXlj9nCKhZwKWRExVdXjEOuqEhVn5TUArhbEhc90bEMa3MK7Ljfh4kw4h2CP?=
 =?us-ascii?Q?iQJcSLr22aUvkVsObOe+mNvWAAS0IWQ4HJE0xXx29bYqL5RBnfjviCY8H79v?=
 =?us-ascii?Q?MsEiXr7983HfgVRoQEkB8oLIKpQO5o2iA7a7fS4jFJTchUmXwpxOOFWHeYJJ?=
 =?us-ascii?Q?FzYUhnrDQ+lGUiLxFFWCCtazvsHJdNrbXldTv5hH6FY8rZ60e8lR?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1154d2de-81e6-4d3f-2be0-08df5abe77df
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:17:01.3682
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XPMXYaQ7kBTQ230u0Ral+2NRhblUdoUYX/c/i4ZXG9xUng0Z2tE5EGr052dsIB6auPbdi7xq2D6Z9xzY7bI5/PAZiyWtjka6GQDUU20TKQiR5mtLLrbhRN1IOvqt18Kl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB355282
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_071708_276087_AC4ABCAB 
X-CRM114-Status: GOOD (  19.30  )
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 05:23:16PM +0800, shengjiu.wang@oss.nxp.com wrote:
> From: Shengjiu Wang <shengjiu.wang@nxp.com>
>
> The link parser acquires CPU and codec DAI node references, but only
> releases its temporary child node references. The link references leak
> on parse failure, later probe failure, and normal unbind.
>
> Register managed cleanup immediately after acquiring each CPU or codec
> reference set. This covers partially parsed links and deferred probe,
> and releases the nodes after card unregistration but before the
> component arrays are freed. The platform entry borrows the CPU node
> and does not need a separate put.
>
> Fixes: aa736700f42f ("ASoC: imx-card: Add imx-card machine driver")
> Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  sound/soc/fsl/imx-card.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>
> diff --git a/sound/soc/fsl/imx-card.c b/sound/soc/fsl/imx-card.c
> index 1f59b7e8892a..6a97b3887d5e 100644
> --- a/sound/soc/fsl/imx-card.c
> +++ b/sound/soc/fsl/imx-card.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  // Copyright 2017-2021 NXP
>
> +#include <linux/device/devres.h>
>  #include <linux/module.h>
>  #include <linux/init.h>
>  #include <linux/slab.h>
> @@ -536,6 +537,16 @@ static int be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
>  	return 0;
>  }
>
> +static void imx_card_put_cpus(void *data)
> +{
> +	snd_soc_of_put_dai_link_cpus(data);
> +}
> +
> +static void imx_card_put_codecs(void *data)
> +{
> +	snd_soc_of_put_dai_link_codecs(data);
> +}
> +
>  static int imx_card_parse_of(struct imx_card_data *data)
>  {
>  	struct imx_card_plat_data *plat_data = data->plat_data;
> @@ -613,6 +624,10 @@ static int imx_card_parse_of(struct imx_card_data *data)
>  				      "%s: error getting cpu dai info\n", link->name);
>  			goto err;
>  		}
> +		/* Release the node after card unregistration, before freeing dlc. */
> +		ret = devm_add_action_or_reset(dev, imx_card_put_cpus, link);
> +		if (ret)
> +			goto err;
>
>  		if (of_node_name_eq(args.np, "sai")) {
>  			/* sai sysclk id */
> @@ -649,6 +664,9 @@ static int imx_card_parse_of(struct imx_card_data *data)
>  						link->name);
>  				goto err;
>  			}
> +			ret = devm_add_action_or_reset(dev, imx_card_put_codecs, link);
> +			if (ret)
> +				goto err;
>
>  			plat_data->num_codecs = link->num_codecs;
>
> --
> 2.34.1
>
>

