Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1BF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uzRUrM5s;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uTKnRZzs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y7KqR7aeYPI+0e/LJNPqmOYjFf6EdmUGcCRPHWJ4Nfw=; b=uzRUrM5skHSkQi
	1cfLLldEBh0MI1fIipkLL8O1KGV1vGTjyths/WI5qAWt6DpUwjJraRAeHG4AYn9vzAa1e75AG5NBk
	tDDchsJ0/uSaKcdRX8lJGWptqxcaltpvIwNinprcIrSY5SNN2+36/U0489zBbnOgwUxQTDIFrrPmy
	3P0DaDGtoZ3cSvLf43yPj1zH8vqUcth6RHQlohiWOd1BK0BI+t1c+LM2l3cCLvSzAidss0UBpTnlX
	ZWBsao7kKoqpqbJNPXS3f36Vm8G4qXNBupjlvN3iNJ7wX9Qr2MK4y7oeVHmIgC6tyRGp/ziWh1Msh
	G3RyywLdwSOwyjXFIkQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrCN-00000002zqI-25wu;
	Mon, 30 Nov 2026 02:32:59 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrC2-00000002zTF-0bo9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:32:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nvidV7FTdCQGGnPJAnrIBu4QSDq2W+5+Yj3S70c4UvktVjFfI7bIhDj7DmFgLsJaN25pznPyNPYfv/3h7QbqZDors3eHN3ss8kKB5N9fetkWjFBEfcwnBwa1WLV7JtVqkotuQqYujSBw7NfxOUPt0+2o8Zd4Lp0sx6coQWf9CgK8wiUzuR8HHLVZIrtuYbfBU0wDyoZg0HMjH0ZsaV7ZIXjnG7oS0PbYw8NqfwP4uRdIzp4FH0wdBRq0/oFMNdQok/n1EfNO1iHAH2NYwoSHIiJguBzMjchZazyzok4TFLGrP4cCK2gYbJbb8hzq5QmN+g92nM1tnlDsNMMgiXNQWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y7KqR7aeYPI+0e/LJNPqmOYjFf6EdmUGcCRPHWJ4Nfw=;
 b=O2G0z9MWgaFkBYmeZ4axb1iVOruyNCFIkq3F+M3ft4tY5kGSD1l3M+bOVkkahM5jJKo4IeCm3ArYtFeQ+Z/3TUqJHZxrQZ7s/lgvpZ+Jfpk52PznZftljdRLMkAKSfM5C28DodnfMN3lG/nLT9el3+YpHzvCECHz7mlF0Gwk8ZbYLrjVSdHA00vFfRkEH5N1aC3usTGIcPqrJr/T2svv+MPblVUMD9sOmIsvn59orF7F/rFMmPqL5qqy5i6p/nMNTRgWn18cgLsNTca9mTB7Bojqcaa18YUfpx5MxeROcISzg0XCgrELw7yEZwk+g47nBS1WgCBXClRyRnUv+UXIdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y7KqR7aeYPI+0e/LJNPqmOYjFf6EdmUGcCRPHWJ4Nfw=;
 b=uTKnRZzs5U5fItPq002JduhBGEYeC+wEHH+qSRsnVNm0Oe02+a8jCoe77wRYOaIQUGoGI6t7U5uOms605FSuMry5pbco4O2ph6iURCiJipQbsppwU1/wBpCOf00zeagnEfk3oxy4csyfYR7K4HDQb/S2A2UWgPkg2VaPrGuafs9arP/2nhUySRYyzLmdLvqKa8ge7odKCd8lNfYOTBwqp5np32nEb/FGxdZM9ZFKfrC34ariksP0umDtrRez2+TQnxNxUfu/eHTVWvkiZVW5S0OvGwLDwP29Cr/YkFAx1KjuINOs2xM/s4PlwmyMCd00pOtq0g6GlOYKBE8WPqXlew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by VI0PR04MB870005.eurprd04.prod.outlook.com (2603:10a6:800:365::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 02:32:32 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:32:32 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Peng Fan <peng.fan@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] clk: imx5: Check the IIM clock before reading the i.MX53 revision
Date: Mon, 30 Nov 2026 10:29:23 +0800
Message-ID: <20261130022924.109151-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <179598034195.2.4863762640537317638.pattern-ext-124.21@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR01CA0183.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::16) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|VI0PR04MB870005:EE_
X-MS-Office365-Filtering-Correlation-Id: 302b7a51-acf2-4951-8238-08df4e8a2fb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|1800799024|23010399003|376014|7416014|366016|22082099003|18002099003|260925021911599003|11063799006|260925021311599003|56012099006|260925022911599003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|261021123027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: v7T7MHSqaz67NK5oabZEfvN27tqDbx0NG1Wms2ZjyVDMytZFw6m7vaF/ybW4UPY0eUu5vTohiZm9GbIsGC6D0megycn4IMpEzSbdQhxonl7+jxolz5G74uQSv0za3RBTCD11khFwAB9ThqyXCrh+tZpV8bcQOk6hIXgnYgsw6eI4VWe+YE3i5QvidvzfLhhSyr0/hgFKOEjHy1uvO4p6Xv8qG6OhV+OqQZkvVzYexfC65H/4re4+RljaaFy1wFB13BLf89k4KxwIxFztOWTpbzPdgjVec+wMtWgjsWMJNxgIzcuAWpqeMbRWugdP0FrnpIGcXEL1O6aL5I89SZkPYy6pYC4Tc96uB+ejGbPcf4346h5k8DSvuNz8M+jWQ+6g89Ki0VKEGDr7jaad07R1wPIhYueriC0CeTwO+UpLJ0p6g7jED/tSXRiJfXLxHEJt9EBiSlxy8D8S/oJ2wsCTW858tUitRqoMdShU2t7KY+26oxj71RjL2ukS72ltlL+YGMu9n17M6XYaV/fqORpuBcnCSmMUkhzOuhZu//eHel4sQ1D+/AF0ibjgna057H/9Gx3BTOEFBq4bw3U8pJYvoxETZzIPMONvVM/xzX7RZeu1uUVDAZ5441jq0xSPLQl+I9vHYEno2gCNPT7FCRLQ9ZIrn747fiNpjqW/DPlVC1w=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(376014)(7416014)(366016)(22082099003)(18002099003)(260925021911599003)(11063799006)(260925021311599003)(56012099006)(260925022911599003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(261021123027099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/A+w5E3HxMCpBl1qVChuUgoSOaXfFD3MpBxPX9rSSTmTXW2XuyOnJNPlIh2L?=
 =?us-ascii?Q?uqmjoa37Tlj5YCBONTp4iQoUE2tpNbDCWpSM4dRxnS7ErLXWO9q6x3rnyWeq?=
 =?us-ascii?Q?COqcwKln9R/6vqkGLOXRzztNAfDbr3d69YH5dnxw1fHZKefx/QbYURVPmRxy?=
 =?us-ascii?Q?eyyH3zvRxloVCw1Qzji8MoYfpxYVxPpBLsHuCFWj22PCzdBQx3Fl2j24FCUL?=
 =?us-ascii?Q?xdO1Yygy1gxBq3b5j0LopneS+JZQtYZ6PLDY7Owb8q0xlUW4g3DIXZSXlySb?=
 =?us-ascii?Q?+FaYMN2lSwhePhizEAad6gEvGontpJAXgJRI8zI9TwRsNqbL7EgDRw4y7/nB?=
 =?us-ascii?Q?/xXb05xjZGWmU6Hy/sUwZ8l5FPCsXmVn0pTJo9dOA1Ug6D1RF/y8AZjPWq8q?=
 =?us-ascii?Q?pa2ZFJYjTvNeKLqWFFUntK5DjQC0xHQ6/WtTzXiodXlzQXmeqZFfvnwFGSZ/?=
 =?us-ascii?Q?FffLvkwCOJCmr1PcGhm/G/nYyA2kMB/6uWK0blRRaxQ+1+xW87WHD/RdQNfq?=
 =?us-ascii?Q?wDZVA7Uu1efHtPVprdvSuwVkZWQAl0RR0ZiW5nhrB/plXrMWVZUjvvmHzCI/?=
 =?us-ascii?Q?JMfhBKhWPCcQJ+Dg0mDRCAi2xUeTGlIKnyzI05O6UYkxC/prkIdnsTJsSjYg?=
 =?us-ascii?Q?roMu20UvVTdyxxesS326yMGn9Hk6MxL4NkhvnXPPym5n4fVvdaw/QO7EpaiP?=
 =?us-ascii?Q?8MtDzsA5Hn69nntblE71s43jnSrZdLLWuxbcuqZMR7Ev+AYEP9amSnc3hNMh?=
 =?us-ascii?Q?FijfQHGryoVQPd+LbDwgSN4mXwqvQ4GTVAj3LWhnV+33X9rigaKODVwgGAvl?=
 =?us-ascii?Q?uXF1nY8B1kLlK92L0jgaXtHsQy9sVK1gHdIk4XH4f4rODOqJ6CFiHm5pKNcM?=
 =?us-ascii?Q?Q5mmfIeK7D5iOt5ucXAB0QjHf1TrnpXisJGg4U/n9aCf3yAhkT7Be+ZnwvkE?=
 =?us-ascii?Q?SfqHjkeP6Uz7M/Gnp9RpYd06fRW4KK9iB+4cHxp7CdweHk4BNA1hOqr0YVBC?=
 =?us-ascii?Q?+D66zD96vra+YjBwWUfnpvyoayKzuvd51bg/junXSBMEfrNmLGAx3XC4N9uz?=
 =?us-ascii?Q?S3M5NqxkuTFhyH0JSEqQHW+TdorEB9L9oDNBlqXD7+3Fm7VKoPRG1tkC0E4F?=
 =?us-ascii?Q?fx3CzkEAvi5BsUfcimrUK9MJm0S8kLRo8MaDqkPKXNw1uwnYUq6ENL2kgpbg?=
 =?us-ascii?Q?LdlarDaDGZojLL8FrTP+ffcXnCCSqPS+1aME9Zv4T/Ey18eXLf6eC0dDMDc2?=
 =?us-ascii?Q?nzH34aKsvCQdBaT7mjKxYgng9eTUl6QvD0rThxsO/luFvBvohejjKdJvrgTB?=
 =?us-ascii?Q?Iqod0aycbw7CBUG1eeb9WTWSCRkQnzuDhKuXYqYbESoD6he0n+KpjCyA/3jF?=
 =?us-ascii?Q?ZzUT9OHXgbknxbzgNv1kin9c4ofRbfBKQqg5twjh78CBnzAqAbbd9+bgaqga?=
 =?us-ascii?Q?opvQWhs+iaAgsQjGEsJMTEmQ8HIIUwvGC+TFaT2j6P/w4hZEXrPUghkQpyfe?=
 =?us-ascii?Q?MsW4j00HfLI37J7Zqltb7wGbSyPK4RASSFDTCptR+gR7JNKLSh6yBoXutsvA?=
 =?us-ascii?Q?+cJgKKHszd9T1jAP+ggShzAHVN9/BBmdsJAy5WdJIPWugSwAHojQFPcYCmmW?=
 =?us-ascii?Q?ZONMMWi39Mhv+atA9s0mLhU79DtSxfQ467H89NS2NCBWC3u0RsxsZrQPuFAZ?=
 =?us-ascii?Q?26rCfYniMeSjpEbLd6xpTyAealg3sdQHyANdMYOieRFBRERmYavblCQ5X5SK?=
 =?us-ascii?Q?gTVZfplm5jcBIPD0AcJXERq0XtwJ/kYrpsX4hYPnkxgUSCPBn7r6?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 302b7a51-acf2-4951-8238-08df4e8a2fb2
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:32:32.3675
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gcHK3Pt8v/kFdbCD8QpxPDaVhCiNzsqwxrjapEMRKIVUbUPbWF1UHl9lxlW1ktH0ESD3Lsz9ggCI9AD0INEKA/fBpjLQ7zAK6AMSjY41L0zNVzNsF9dEBzOOKEplWQT7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB870005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_183238_256810_30043B52 
X-CRM114-Status: GOOD (  21.39  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 19:25:33 +0000 Jiawen Liu <liu1298662399@gmail.com> wrote:

> During i.MX53 device-tree boot, mx53_clocks_init() reads the silicon
> revision from the IIM after calling clk_prepare_enable(). The IIM gate
> registration can return an error pointer that clk_prepare() dereferences.
> If a valid clock fails to prepare or enable, the callback still reads
> the IIM without acquiring its clock and then attempts an unmatched
> disable and unprepare.
> 
> Use the existing registration diagnostic and skip the revision read
> when the IIM gate failed to register. Log prepare or enable failures,
> and read the revision and release the clock only after a successful
> acquisition. Continue USB and UART clock setup in all cases.
> 
> Verified the control flow by source
> inspection, cross-built clk-imx5.o with ARM imx_v6_v7_defconfig, and ran
> git diff --check and checkpatch. No runtime or hardware reproduction
> was performed.
> 
> Fixes: b8d4176fa59e ("ARM i.MX5: implement clocks using common clock framework")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/clk/imx/clk-imx5.c | 15 ++++++++++++---
>  1 file changed, 12 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/clk/imx/clk-imx5.c b/drivers/clk/imx/clk-imx5.c
> index 9c5f489b3975d..d3fc9fcd8ec2f 100644
> --- a/drivers/clk/imx/clk-imx5.c
> +++ b/drivers/clk/imx/clk-imx5.c
> @@ -472,7 +472,9 @@ static void __init mx53_clocks_init(struct device_node *np)
>  {
>  	void __iomem *ccm_base;
>  	void __iomem *pll_base;
> +	struct clk *iim_clk;
>  	unsigned long r;
> +	int ret;
>  
>  	pll_base = ioremap(MX53_DPLL1_BASE, SZ_16K);
>  	WARN_ON(!pll_base);
> @@ -602,9 +604,16 @@ static void __init mx53_clocks_init(struct device_node *np)
>  	/* make sure step clock is running from 24MHz */
>  	clk_set_parent(clk[IMX5_CLK_STEP_SEL], clk[IMX5_CLK_LP_APM]);
>  
> -	clk_prepare_enable(clk[IMX5_CLK_IIM_GATE]);
> -	imx_print_silicon_rev("i.MX53", mx53_revision());
> -	clk_disable_unprepare(clk[IMX5_CLK_IIM_GATE]);
> +	iim_clk = clk[IMX5_CLK_IIM_GATE];
> +	if (!IS_ERR(iim_clk)) {
> +		ret = clk_prepare_enable(iim_clk);
> +		if (ret) {
> +			pr_err("i.MX53: failed to enable IIM clock: %d\n", ret);
> +		} else {
> +			imx_print_silicon_rev("i.MX53", mx53_revision());
> +			clk_disable_unprepare(iim_clk);
> +		}
> +	}
>  

Reviewed-by: Peng Fan <peng.fan@nxp.com>

