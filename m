Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FA2606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W1+AKXGy;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wrA5fhYw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/LDjXokdrMwlSIWuFWVAkcc8ojI4VD1tiUlXIa/u7iA=; b=W1+AKXGyufVhw9
	bFHTzSUsxjPXF290ll+CyPgkqVDDhaGcU1CyxXH0OpJucAbUGhS1tsl9C59eTUX3kGwdzdSa4cUdc
	IKB2PjyYhufSDYNptg2aEzjNU1mlJqploXHLhWVp8Iwb6q5srfT1z0n2lzqSBJFTU21gx2HlOMBlR
	NzIW9JpMDLXAZgauUmz+BlDbir+oCsvxLzRsZvK7eCzkicSuVTxjV5xvfdt52sj5jNQYxDZ89eGrT
	7AoTeglIuE3uSJCZ3qKqfP8WYv1X8tf93HlYWhC6ZKUN6qIqDSrWKOZ89LpV5L3JI3CvBS2UgLxnE
	R/qjpW9Qp7all/iMmQTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqwJ-00000002wNr-22kV;
	Mon, 30 Nov 2026 02:16:23 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqwG-00000002wNL-2yF1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:16:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FBmd8PUJfDaxVyElM+GdYWd+9PRDXC4o4R7+0Dbu6/hhVTXcm3WF34TIJJQA/JTny8Aic9l6XRgxfGbBB+KAvN3eOCbmhzgovajvsydXZCceJfr20VEtEIm6BAX2FGpYvNRku8h58+AcRbIF2DCFN5w1sFTIoxJyMg3lUIu2qn/8WI8AixFSlHfQPHz21u0BIAC6NhCjKwFjzEOyuW93m/sLtuRxaoNcSs5pkGN8Iq1668Drqqw/XV5IS19ssgvGNlkhC3NfZ5r9bni6H3JX3pOdKqx70kMB2K/7fAzzRNPX7BaDGzPjF4eMYpkjJhAlPIsKImPBdbcUcyMy+mH1JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/LDjXokdrMwlSIWuFWVAkcc8ojI4VD1tiUlXIa/u7iA=;
 b=pS2psz2+8eCvlZ55KJiopcxPdCLX0ENkIgyMduW7/yS4bORZExtYITZcF4zMlkNaFLnJ0i5lKyTZMe93FcE2RgfhEJLt3sXhIxn3UEnL++FQvVmUI0BFeAa6wMWP6hbb33OsNinMgPsc0qy9NNNVZFzM+PnLW+vtF5PoSB1TG4Wy8fHpLe/lRRUcLRc9DmyxktDbM/BbYIomprlCbGp/z2CYcLVXig5rEmmxl0AtrVsio4slnLERPZwddQvQPFggmib+FyvlqAHgemCtByTK6LICU/82OqofQuftnQiBP6UNcaLEvmDxpLeESt1iaOdnAxa1cCap20s8XishEs0hwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/LDjXokdrMwlSIWuFWVAkcc8ojI4VD1tiUlXIa/u7iA=;
 b=wrA5fhYwkAAqUSHTCbUTlueRZhxxVdj/2r5VGuYrCI6rcwUvUf9mkj0lwqn/p11bGAxkdF9sssKn3/fThwLu91vSQ+qrCveh5QRJqDluWITnkX2YfkQ3CmUfxPKX/HAONihoQBXpo6IH6bu/81XnDQgkktOZGlxLsLo5UvAf84Ytwo1BksLhPwhTCO20MFN/VB9RhLneFqFBDmhD18smkqxT87Bs1gxQuJgJQIajs9jqyn/FUbCYXHovsGnQfZxbkcnRdb/ZRjzJhEOMy6wAETG+R3UOItNDuuPBpPCYnF21TdoUbGe5QH/WBnd79Fs+g+afOFeQT3NyvU2HleVf5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by BESPR04MB272827.eurprd04.prod.outlook.com (2603:10a6:b10:12f::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 02:16:15 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:16:15 +0000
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
Subject: Re: [PATCH] clk: imx31: Skip EMI enable if clock registration fails
Date: Mon, 30 Nov 2026 10:13:04 +0800
Message-ID: <20261130021305.109117-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <179598034123.2.11447790855133926836.pattern-ext-122.19@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0013.apcprd02.prod.outlook.com
 (2603:1096:4:194::21) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|BESPR04MB272827:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f739d2e-22f9-4494-13c1-08df4e87e956
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|19092799006|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|260925022911599003|260925021911599003|260925021311599003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: qQzkwGR80MvKgCs5P+67wCgjhsTvPG8+H+Df1qmjGKunppDx4RrgZ6aW3sxBOT2ZIwYZb+MfJpJF5WoohK5MrUKBfJ28Pv+cyPkwHClHA6Zl5aKzSGE6wBJ4QsFj26Ba8WS/PaoMWDtGu1G1991kM1UJPmmgj5RjYsvbAm/hrm5983oTYt0ZGpoXAT7Ts7i2mjU1ryTU1uBSeH8MoosdmPL6V6en9zD5HnFFSEsY3H/9za7tyUHzPk0PH1uPt+RdjgNxnEbvnyDYzyhD5lR8bmtRcMxlikG6PAJbtsYgSmcNJXqCZI6ckQZkW1K3Vc8PQO0svoawEGyImkjccd4G5kBJlEfgPm35hDFxf/nKNmaWd+kPt/021olAs1tYs64Hqq47an1fOShIcSVH6W8qzzkTBvpdNDyv6j0hu9ypC2EihD/7Jdf3s7REDqet5+aFk5JdKQ+PNflktLse59GwXOhNtH78fLCwPkhCV9/gh/sLYtlh4MdlEC0M+kWsEEL1Cx0FJb6hRWdVMPOd6f+EiAYU5QoIQLGLfsh+rk4MXzPoluGJReNQMIJ+1RJWxh0YUTjaaDYPpfaFkXZComk3JTtqdofbMf86q/KURlxuIh4LazfMdvgo0rdKIPO5rQK5cRNj0zhzvYl+xZ5YzFC1RumD/RZTPJCKhEDmOxeGLV0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lUNkXA5cIINIVz4pPvK2+XFYjnmpZV8m+HBDpbDIOMuhC2lth+cW7+A3h+R9?=
 =?us-ascii?Q?zOIYkEDt3O1f0lku/DqVHwibdTdBVsU/8vn3CRtYcl5s2zh2tHwcDz+y1iAQ?=
 =?us-ascii?Q?lW4IFkOXtka8c2J6n0sRACMRrDs7kW9Qz8nZa0p7cq1j/gLv0ivophR61SbO?=
 =?us-ascii?Q?KM6Efsi0JMvPtTW40heI2LULR8q7X2sHfDD9miUAUWspX+RRyTXM2qB9IHe5?=
 =?us-ascii?Q?Co29EcIqFBFZhCpS+m3tfUB9gJ/zuEOHrxaNdnV51LCKeQm9+I8q0xCaVMOM?=
 =?us-ascii?Q?62L066IY/71PdeOVm/EeVHS9BTZ4+DrFkW4sPHcQavuOw7QnnC70WBlo8nWR?=
 =?us-ascii?Q?cH77pun0g2zLGaEyjQ7g/k27r0lrp12DuO7SRQhtT1ThIM5JAIzoCDBNUeGN?=
 =?us-ascii?Q?+wh1GgIqKQUXeJPOLLGFmHVfGMOSLO8qY7wFb3XHFEuzuiXTpi0noLuMi/9U?=
 =?us-ascii?Q?9PX3lWDs5tUJeOv/Rp0z4arBxBxMO835/yzNasm2IkSOkMDqFM1QwaBHigNI?=
 =?us-ascii?Q?o2sLqRVKqhMpLTs5ValUF7XhYd9UkhfRJFkHeGbyH1CrNzjMgjOdg7E0E6Q8?=
 =?us-ascii?Q?ueolBLV/7WwT1N1LyISGFszm87q4Y0T3uMC/VlGPORVRXf5nXEciWfIHS7lF?=
 =?us-ascii?Q?DVmUEyhCY+axTSOZBjVrutAshnyVn6ogfnJHVHdKZI1pKGoEPCOq6SwK/RAn?=
 =?us-ascii?Q?8tdNmJeyW7KscJVsY2yn9aOdX5TQt15Mxf6Kl6kXjK33qT/HS54/uJPUn7/h?=
 =?us-ascii?Q?djxLm92MkGums7qCb81sycRUasY64YvkfrCI061zqp4zF9QCY5SbyGVd7h+c?=
 =?us-ascii?Q?RKynW9TYoHN/CNGUV8LYezysLsSISImsjpz0X1v3bNdm2eWB8+0chHtGW1Fo?=
 =?us-ascii?Q?seO4eWFxVmcZ7gacfxQhFIfRHd04pEy3BmZOCAd3yA2LmSUaR06/iKdocavt?=
 =?us-ascii?Q?xNiSVj69OTaKiu2siOuleol3XtKxeNvuZRaKXdmabCDXzJ9miWcMMwZv10tm?=
 =?us-ascii?Q?qzY9H1byaPKHb2dmLAjxeLoBrrsHUs8rRt8gb2QgrdmzzuOydZa/WRb16iNU?=
 =?us-ascii?Q?uWo+HAsZsTww03HhmWbKm/xoARWUQJo5nWPnhJavzmTyaQnOJPGm84QzrDO/?=
 =?us-ascii?Q?kodUlTcXol2FhoWPzHpNpWu73vRZPtp19moqKweN4Od14Xl6ok42PuutMc9S?=
 =?us-ascii?Q?hmxUnWSGh4jmQbn0EkQZfKEweJOs047u24FQEV+ssH4RxaU2ZomLTjBMbgDw?=
 =?us-ascii?Q?TVaQXjzHEsgJD0k9EChDvxYfguCiCCS/jdHELoa6IXXUNiADnBG4bWG3JB7N?=
 =?us-ascii?Q?ncyOa7znOn2XYJyhq2nk71UiebRnoZ8jq+85coR/1XghpDd0UO3CMYA2/PHc?=
 =?us-ascii?Q?V99NcG9YEqCjl+P96mSdqmqBGp40BlboUO20jNH0xX9Rh0qapKokih35VPmf?=
 =?us-ascii?Q?699GqhWsCimlxfGSQIiDSu9hgs31G6+zSxg0ewxRbK2PjwUdNu2bxhDaqGyz?=
 =?us-ascii?Q?yWdfS25+qK3L9niQqJetdMJFtPlv1ikF/3VDZM02qarYH42uyXk6FKPcldH0?=
 =?us-ascii?Q?SXLevvOJcPFQkzx+wxNwZ7PG1PDg5ra89Zq6UGlMTBBNiMeBQXpx0CMa6eZg?=
 =?us-ascii?Q?QadFvi+k+3TE6AnP7/XXj3EyKN318YlxRCPhnsfOacTJyFBaK4sCl5RdU1si?=
 =?us-ascii?Q?46bPq9nyptclH+TSwaeQaeHGzI28nyU6QI1XZHBknsDEx8kI7YwP+//6dHcq?=
 =?us-ascii?Q?0JbPfMK1MXj5hzxc9RfsLEJl7XW4g8vPPZ2y6vuaECR3+yhUHBqm?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f739d2e-22f9-4494-13c1-08df4e87e956
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:16:15.4217
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1xTEYPKVEJrfw2nkoAgkeNPkZFdY+9cgMQyj7USQohx1HgkClwYWcbcQGqHGO8i+B7zAy/iBu1U8+O/b4/DJ7xhVl9FNEJc71GbHmwqj68XZ2vFgbSGLUnBJcC2uyHqH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR04MB272827
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_181621_621716_666E0DAE 
X-CRM114-Status: GOOD (  16.80  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 19:25:33 +0000 Jiawen Liu <liu1298662399@gmail.com> wrote:

> EMI gate registration can return an error pointer during early i.MX31
> device-tree clock initialization. imx_check_clocks() logs the failure,
> then _mx31_clocks_init() passes the error pointer to clk_prepare_enable().
> clk_prepare() dereferences the pointer, which can fault before the
> clock provider is published.
> 
> Check the EMI slot with IS_ERR() before enabling it. Keep the
> registration error in the onecell table for provider lookups and retain
> the boot-time enable reference when registration succeeds.
> 
> Statically traced both registration
> paths and built clk-imx31.o with LLVM 19 using ARM imx_v6_v7_defconfig
> with SMP disabled and i.MX31 enabled. git diff --check and checkpatch
> passed. No runtime or hardware reproduction was performed.
> 
> Fixes: 95878cbed895 ("ARM i.MX31: implement clocks using common clock framework")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/clk/imx/clk-imx31.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/imx/clk-imx31.c b/drivers/clk/imx/clk-imx31.c
> index 962eccac63cea..4511abc2bf7d8 100644
> --- a/drivers/clk/imx/clk-imx31.c
> +++ b/drivers/clk/imx/clk-imx31.c
> @@ -115,7 +115,8 @@ static void __init _mx31_clocks_init(void __iomem *base, unsigned long fref)
>  	imx_check_clocks(clk, ARRAY_SIZE(clk));
>  
>  	clk_set_parent(clk[csi], clk[upll]);
> -	clk_prepare_enable(clk[emi_gate]);
> +	if (!IS_ERR(clk[emi_gate]))
> +		clk_prepare_enable(clk[emi_gate]);
>  	clk_prepare_enable(clk[iim_gate]);
>  	mx31_revision();
>  	clk_disable_unprepare(clk[iim_gate]);

Seems generated by LLM tool and wrong patch.

NAK!

