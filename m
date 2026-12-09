Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20A2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JtVSGaBm;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ca9fj5kB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hRe0nu4Flzw4PwZBVXLoyRJKSlx4Vq1hgzErkLNsjeg=; b=JtVSGaBm8I+aQY9AvhWnm0WKZ6
	hvRur+nkL9ekDWlAot7WKOIX/r61J3gun57VAZNTl1sxSb+O4AyhcznkLKGy+vhQNwYqDK9o+La+y
	81ewCbj9O5PFAz0uClzdOso0Rv5ieJAHVelYVietogFN6c0J1Yc4EWFgsnLeCmP5eXFB/yLgmt7KD
	DjVt/aaqoswiukrRTiecFV5OatjfQPwLwbchb4TiYSH5iRudEB/i2UTDjJZQC+WfJy4o8WFMsIqMI
	ZQXcmbofOpKTE1jGyoO1LxNeWoEXKI44GZodgmIgfhMj3vFttCZ0L9Ziqgn7HgRIEsMoEBiG/HrbZ
	bhfRm+Pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJiF-0000000CT4f-1mqh;
	Wed, 09 Dec 2026 15:36:11 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJiD-0000000CT42-082y
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:36:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kDWhGrWBp/OnyvSNNmx9kUHkr9cqQAUJf96KwyxXQ86TeNjIpfv7bpz3VtiP+wGQdisyt7mCEvYvnd+Dr9ukGeUGj5uW6lRwVTvvzFW4hobo+xaY+Zzjly4G7zPrIqvnyin5IDg0bTey/CNB7ijtf+xOZR3KRknU0LCLyEugywLKmXbOuWMGgheI2+bGARivqma43cycpq3IwDZljFoArW5Dshqa6l5PO2p1ZAMGstbv1WqRL2c7Gy0G5J0hhrWdNIwf6c77PwcL8rjy6TnzQIvGzvG0T424giGITleoSCGMWD0T/AYZrdRpeswi5GQsKXmB1E/GC00KwknZKcT1vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hRe0nu4Flzw4PwZBVXLoyRJKSlx4Vq1hgzErkLNsjeg=;
 b=NuGlwPD3w/Gpk5heiOelZIaLS6DQfKBMMhzAsIdKUO8o+LICIsxyf/A2NO2aeruXbSY/CC+3k7tY+9YhbshHujCM0p5YbOCGfrbKSMVD3gaOfK2UxBmrsLt2gTcLMyZ2z3hzDjBQRswKuVvuuBwzfHa0N9gSZG8Sr7jWdDI6NDoKMz8AUKiH7ClpY2Qamg+0nMFyJpPFuhlGPfowZo7+vbBpiE4wDeLPsQJm27Yoiv5os/pNzR47f7D5X/C0+RH2MHEpoFCnbXPl/KCggJjs2LbtpxCpKiTD+qwIietqQydZOghq59mlaAcwaxJrB4eX2UJJLUTzswusP2vbhKaGPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hRe0nu4Flzw4PwZBVXLoyRJKSlx4Vq1hgzErkLNsjeg=;
 b=ca9fj5kB2Tgv86zbIta44ZEpxCP+UWyo5JPaM/mVr1jpuJN/qOa0KvzloR7RMjVRljEgXiG7C+Pv6ZFnVqLcShODNnCTDEtF3MDCmf+XpQCCmfLVJxIWHVYlXilXtTg90vtmQEZI1S4sUlbb1rE02rTOISJa+A5tQ03yuwhreSK2EJ+hkQQmTPClozlMVO5aU86Z5JWJtVsDKFCt97abKEab/K4lB+XF2G52LK1m6iPEtxl8Zkbr13yls2t2IPx0RJgCKoCUr8Pm5bcd3Xn+6DN16B8mAgrCHyJMePURZn12WCHqVjPnFmyf3M8aTPg/SzhDrCOf8QngjIUvJHf4vQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB11378.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 15:36:01 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:36:01 +0000
Date: Wed, 9 Dec 2026 09:35:50 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Lee Jones <lee@kernel.org>, mfd@lists.linux.dev,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Denis Carikli <denis@eukrea.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	Juergen Borleis <jbe@pengutronix.de>, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: fsl-imx25-tsadc: use raw spinlock for regmap
Message-ID: <axl1Vp323iH1PnKC@SMW015318>
References: <20261209114750.283399-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209114750.283399-1-shanshanzhang711@gmail.com>
X-ClientProxiedBy: CPBP307CA0023.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB11378:EE_
X-MS-PublicTrafficType: Email
client-request-id: c6eafe09-0ffb-473e-86ef-ff31f165fd90
request-id: 0763d16b-ceea-4763-f27f-08df560a20f0
X-MS-Office365-Filtering-Correlation-Id: 0763d16b-ceea-4763-f27f-08df560a20f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|19092799006|23010399003|376014|366016|18002099003|22082099003|261022105027099003|56012099006|261026140227099003|10067099003|261028144727099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: +/5485vayMGQH9MHBm54qwbgQx5dePHNS3luuLka0e6B+KVUBJFS0OU3soG2LISv9QlxSW2Rt5uv4D/N6oh3IDF/rowsS1CGpExSNFp4jJjlenlzYlSHXPK40dkFh6/2SLvnWkUS6I8cQkdWpLJCbtJxq9XBt839RHTdMyAqia5/cvradOlCp0OfB2E/a99pJL7gF8QCHPsWxN/KJZw7myl9xAP4EDJzdByD+qzh18X1/ZnwDZo9ldSiaFq1upGoZW/RMVwPTlCAykW6fYpoLK+I6sIWEsKsBKd/tgrXBJiZhfaC1ag4pcrzDD8XF7tNsiEYeZ9KpczFo5XiRGeHgCEU6ATitCrVx1GdjzvolX+/1HfFe37mbmE3AT5uLP3ED0MDUic6sVuoKEDAUSZcU43JuVKJMocWKXSabaxWxFCMdGhrSb+66+kxCzkJMeeacEdxoB+EEi9WowcomHvngNaBzI9ZWm2w1e+ziU5usoM1k3AQs3yO9f/xlpkUI/1FWU0dRiIqTMVnRzpNxvIxh80IDY+4AoADlNK8Zk3CnTPkRK3xFzU8Nf41yb/MVoYvvWXQaoMFAMD7BGJEP9moYga4TH+WcJPWWB3H/5CEp7KqNXoKHgAzKdnOPlGK3AN02+giRhOygmjMy+Efx6+3d+bV+cQQSaMczaRLLo2CD08=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(19092799006)(23010399003)(376014)(366016)(18002099003)(22082099003)(261022105027099003)(56012099006)(261026140227099003)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cBtseDCZ0hMAmu3LYWAk3AryQfy/w80RXTMMUtIbRYZ3z64onlkkZH9V1B+F?=
 =?us-ascii?Q?+b+EMdzqGXl/RD303UDXEki8dnv4LNBR8N0wBwUpNdA9FyTduH3JaRJlBfXi?=
 =?us-ascii?Q?b492XLNLayfXSjCsLwJ97WAvMb0ZqdBx+gg2BkzI6xoAXR4HyASCJ0Np36eL?=
 =?us-ascii?Q?BuIswQNEhptMQPCwQEgKQKNQG9BfCq+aFh1rrSzS2I3Zx48Dsi/M87N+FHtz?=
 =?us-ascii?Q?bH3ETy9/12cK8/A0hIT+e03tnfIM61/SfOwqfyG2qZn4Lg5S6CsU5mfWmcy6?=
 =?us-ascii?Q?Ki1QB4h73Mu0lkHdfQnaDRckk1pRkH15VqbhRUyjlnLFMMyfioXZOZ9ZC2Ol?=
 =?us-ascii?Q?3B/6bb8eaRPWyqplxJmWpLU0NEWvM+0x7glLtsmOgNITmeWa4FaB6Rt7Zh/q?=
 =?us-ascii?Q?cA6zkvQIpCurtpitsLIQ+M9NVw86W7bLtZSbMf8QE4HgC6niujmpk9mI5+Um?=
 =?us-ascii?Q?cGqx6VkuhOPW1eishtI2LUQCl01CO9G6lphVfEGO6mdx6e148ZOuN17iVrCY?=
 =?us-ascii?Q?FMFzQ2VXmNnWCeTCE8+E1W9RTs9F589BqmnTiZyrXn1unUZNBAEqLyXbz2MN?=
 =?us-ascii?Q?AGnu3PzQvE+rGmdP9IM1mcczp9YU3x+SKBEtPI5UqwqMq84DqPKNP7zuOK5u?=
 =?us-ascii?Q?gnSTLzUhWaG2E942ym3oq08RCvE9Wa4Dp8myuWHlCyMs9rITiOFrTuxtPMO0?=
 =?us-ascii?Q?JBhjRzAu8UYJnv4iIynBtrYVd7FTVT8F8+UwMqEGSoEqXOpL8i8+VIZCzfhp?=
 =?us-ascii?Q?bP5IRCpx3C4SpYq3r0/e3qOagao32c+Kwxyz2J60Jomb01RKN0wsB/MdIGSM?=
 =?us-ascii?Q?v1y0+v9skfJvH/19Jq6HAo0yR4i7kY2prgJ19cq+icd5pGwTBJEp2nWWhcJY?=
 =?us-ascii?Q?xhhjgHljNheqAmZ1C0+xidZiy+IwvcQQ1GhnNVjPU9d0WwqPcUjKr18mJfEl?=
 =?us-ascii?Q?/3c+8DyI2okD3pcZo+cBejV9QonRtNPTvpWhK5fx09nHmbrKDd/Rkt51EqIX?=
 =?us-ascii?Q?zD7bdfQ+rElv64LKhCHZYn5qma9SbnCVIZi9L8orMB4uMOvWRlJGNO60UF8e?=
 =?us-ascii?Q?4LrJQhXBeNA0lT/QzcWaevrkJPz3twvkTuRa3LIighreAp9q4ljOayIjWhOY?=
 =?us-ascii?Q?8HAP/9kyGlyrFo9HTLTdIrTyILNdpdc0VIF+XW2CUagQ3SZQqb0E/hOo0xhy?=
 =?us-ascii?Q?nwtNQtdp6x0XbY5rtFi8oj0CH+N0quPidwD4j9DSOT/LLpw82qH1pWd6XP8g?=
 =?us-ascii?Q?I1LmWobt45mTmvpPVEdZBc1t4ufH+7/fRdUfNgp61xREZNFFodmFiCPmREBa?=
 =?us-ascii?Q?onEuDipkuAQKaHCxTMDyIq9VDmyLxrb4Hf2pyN6DZDuDrIOqW0PAJPkhsbzh?=
 =?us-ascii?Q?bxG2cmJmz0uc7f87hNP1ykqvAVRClylTvz9WO2HUHxH1Hc1yJ+jI0B2aV7OP?=
 =?us-ascii?Q?8OL6pQ+iXRNJcANna3HpXsuww40Mrrhc7C2AhEuvz9J4A2M3PDW32iaQpbBD?=
 =?us-ascii?Q?fN90enPvWfXcwuoWqxoL5vP8MsGob0CnnAAMjO+EKBSfKa6/wI2Ad3Mg+Kis?=
 =?us-ascii?Q?JxXmz7uiGfxN3cd0viUrruuxpNJeMNe6QKQSQlmCarlTkJsvuxNf3xfO31we?=
 =?us-ascii?Q?EzKUkSGDyA6HS8/ShkLnSvotBt4ZT8WD9HQLtstM7IBpAHT7ZhRr9jjBbGE/?=
 =?us-ascii?Q?d49cYZsBJ5wO85hNkU0MNzqwUkWlExiWE4oOOXb9QzlPvLEGLt+k29mYwCnb?=
 =?us-ascii?Q?golA85sKHo104IC8YqRg1A5OhP+N28CFCM6r+jlvCCyPIy5isnJj?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0763d16b-ceea-4763-f27f-08df560a20f0
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:36:01.5731
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PtVaaohCmYVcWaf1dGSdqO/ALMjMadPCKdeJzPu7lyHXAIubzPqZc8mG0lpRST1Mt9cc8mZa95sW9ju8FKMyjSevkLOwAZKgwPC8fXtRhzcHl6VG/sJtD0wpMf8+xhOY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB11378
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_073609_081188_BB7BEABF 
X-CRM114-Status: GOOD (  15.85  )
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

On Wed, Dec 09, 2026 at 07:47:50PM +0800, ShanShanZhang wrote:
> [You don't often get email from shanshanzhang711@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> mx25_tsadc_irq_handler() is installed as a chained interrupt handler
> with irq_set_chained_handler_and_data(). Chained handlers run in
> hardirq context. The handler reads interrupt status through regmap.
>
> The driver uses MMIO regmap, whose bus is marked fast_io. Regmap
> implements fast_io with spinlock_t by default. On PREEMPT_RT,
> spinlock_t is sleeping, so regmap_read() can sleep in this atomic
> context.
>
> Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
> accesses are MMIO register reads and are atomic-safe. Behavior is
> unchanged without PREEMPT_RT.
>
> Fixes: e2fccf5c1515 ("mfd: fsl-imx25-tsadc: Register touchscreen ADC driver")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/mfd/fsl-imx25-tsadc.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/mfd/fsl-imx25-tsadc.c b/drivers/mfd/fsl-imx25-tsadc.c
> index f2c204cc24fa..8ed17b5cc408 100644
> --- a/drivers/mfd/fsl-imx25-tsadc.c
> +++ b/drivers/mfd/fsl-imx25-tsadc.c
> @@ -18,6 +18,7 @@
>
>  static const struct regmap_config mx25_tsadc_regmap_config = {
>         .max_register = 8,
> +       .use_raw_spinlock = true,
>         .reg_bits = 32,
>         .val_bits = 32,
>         .reg_stride = 4,
> --
> 2.43.0
>
>

