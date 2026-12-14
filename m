Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56187606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=znOdq9t8;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RF4fzY1a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R6rnIzJOQjn8xkhos6cTWxlxPluRajYs3W/tDR3v+iY=; b=znOdq9t8iIxX8FVodobrWsga3R
	1cNqWtmBF4NqglJNQxeWSfkMgtqjUJCbkUgp+t+OfU3ztyfawjA+8J8iKWhC56AdZD6JASaqHT9EI
	dvVvQsSeUq0EO8L9j5FzTljgyKqE7JJSgJkxCEjjTuSTBGcM9VYL9uVP/LKVbC0RwKiYcYvcUZqvN
	+H/RkVEsRaf51+dP45huDuWLIYvnYZ3souPNJGhA2zxrbw04LKdZjM/sSzx9vPvamgFQAvWXOTMnS
	WYZe9Koo3i5ScyN5j2k+ws4lgHrKzgylG7TRwEFJahYdM3MjzoGWafX2hqGBsn1Mg8/8zeWKw05RQ
	PW7b7pcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8CP-0000000861c-37nX;
	Mon, 14 Dec 2026 15:42:49 +0000
Received: from mail-northeuropeazon11011054.outbound.protection.outlook.com ([52.101.65.54] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8CN-0000000861H-21Dm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:42:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WbIG3NlL9vDsGNJBGix+Pqb7XKfyjgba6RJYvExeBIzfpjeL8Z4RAl35sewpeIC/82T4CKmQKyRELZKl6Y1MFoUKcFi5FYspdVYaMr86qMxficVgvpw58O1CMU0TNMFukJ8BGsjED1gUABN7uvHS3qqcMkx65+jlh2gJEKgidsoYPDrNnET6JKnM/Z3I5h5lEH2MCyCvzecJ/KRBjwHt5Qs2baFErZtOhpAqVk4cXhxsnN1dWMxyZwDqIFzlXZ4XowZ9lLweH0pEXx8/mSsmTdmelpHNGSB1oEoTmWKuQIqULHry5ZFWV24COBdGiaMCAw8e2NFGuE/RdRmYY68bGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R6rnIzJOQjn8xkhos6cTWxlxPluRajYs3W/tDR3v+iY=;
 b=UaoSPeeDPe8r65attwLJOGZ8Rggk6z6i4uDwT4C2pkqbkM1xRhjWlR5HbNs6z8MOWE7bgVvsBVWm/XdDECZ1bg2zrMiPMjLZYMRdxWVP49Ah0v4XT5SWuxANM0O/8SKbObm/vvMeEnCxnQwOu7KXaJgfbV38lPsw77tQrQKME0bM5qky++hPCDdHJi0naMRzpopMubCalgaUezrPOeOKg7H2PaeM7mXKOE5vePTUrlNEG7zZ2EibjCdPqiQiKMSU4SzT4VpCErbcF8Vh2se5epB8brdKV3FUgUTKTxKAY4hZADFpC/ujQqSA6yPGcKevam+fBtbBPlQN3NSRVf+Z8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R6rnIzJOQjn8xkhos6cTWxlxPluRajYs3W/tDR3v+iY=;
 b=RF4fzY1aqFIbaTe+9azhasPDF50NQ3krqP2vAg24bH2TdzM4MUPoom8GaV1SOMYgdBpcfuwooDyljFTU/Ye0Auu4lWNwqUlX66NxYSI7WiWVaqDRZBndSwFyTvhLO0SMmAn9Y8UBNJXXeTu2dg3jdMl8ju9z2K4s0lXpmrlN0iT+xjoRn9K8qkh+WHCbmtAwMBoHbJjyKitI5BxA/vdemnqtaStE7huXDTYNLMHwxH2JXL3EpUQ0+ncbWNB8LL9XpTziBxnP18rv5LWijZYQhHP1VK6PnyCNmEA+MAvP2GBNgMx5gZIc1/LNw4fyv+AI6QcgUGpEtQKHI+HH3/c3iA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB9277.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:42:41 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:42:41 +0000
Date: Mon, 14 Dec 2026 09:42:34 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-clk@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH 07/10] clk: imx: imx6sx: Share identical clock parent
 tables
Message-ID: <ayAOarCFOiGraw4_@SMW015318>
References: <20261214-imx-clk-improve-v1-0-847cca65b083@nxp.com>
 <20261214-imx-clk-improve-v1-7-847cca65b083@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx-clk-improve-v1-7-847cca65b083@nxp.com>
X-ClientProxiedBy: CPH2EPF00000130.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::611) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB9277:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4bd349c3-9f6d-40a6-ba29-ef56dfab5976
request-id: e092f0cd-bc4b-408f-4bd5-08df59f8e392
X-MS-Office365-Filtering-Correlation-Id: e092f0cd-bc4b-408f-4bd5-08df59f8e392
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|7416014|1800799024|56012099006|11063799006|4143699003|261009223027099003|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261021123027099003|261022105027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: bYDVKgHoRKgXyaj276x197z3XWu/mLZu6AZwv5bQ+KLhzh6Yj21yHX3use9gUdIQgOD2VFUSoBCS/n6WsasJ6iQhhYOXsD30+yH5DP28mtSTujivW4MEnGTJJC0GA1P59s6O068+zsYYyPSqBbWVE7NhSQVeQUhMs/kgkFTyaU8fsknXEl6GLVARadcZopi6QaxKFif3lFadbR5zUsx7BiAiwAfxrChL8/SaB00whAH8V1+s5dvJJtXhIbJsrbvQ0hO6qB+Tws0f9b3At7K0Ih4S7zcYk2tgGBhciYifjj2wjhNsMuHQ6Ms/x2E8KRi8v5LFpBXx60aE6ojkX/1pMfZQJPpOvjPZcHw+VO8tXBln2JVzYdS6cln3j9uxyZIYs8jJiprd2mgFy/qNENUpQXmuNLjT95ZMvv6iw23rXY1oYinKDlxUGGSuuoXpkW863ScvbxfLe2k9GjQf1nMY65jkzigAM3iz9yJb6llmHzEmkzz3h8GBLXnUecHYVPAGzj/Z+TYrw1U6aBXrUtrxs/pGYXjljbHi1igbK3BrsecIpdH/VGUAwzzY/vzsPVFVEhJp0KQkP/b4i6XomHtjK7ASVzVtNTMmKklrKwI3iaUNGADEJQTqh3atFhCwlDM3Z/w35EwFEMo3WUylebjOLfsE2Ki+S6dwUjAFTokccbk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zzM449VlI0mvT68I33AoSObSLftLsFK8Lft53ySG58Dft57Wq5sCg26GH2Vo?=
 =?us-ascii?Q?UxY8Q8ME9IRwxTCmniXcoI3+WQmVh1P55LnK4PeMjVwaAznldMsT0+yaxHXA?=
 =?us-ascii?Q?oKpdxAjmE33PDeMHeoTAxdS3P+eIIJ5hN20FXHoAYJZw/O4xIq4PStP4/KPw?=
 =?us-ascii?Q?iK8gZJz5kPkjBMPq/xW+vGkETwTK8US5IXHd2JU4LnM1Ea15dLog+Xjd5oNf?=
 =?us-ascii?Q?6kuBl/3ZuDo2n9JCCRMQ9iAwpFBT5RML/mhcgwK6R8IScpi897p4LpMWI5kR?=
 =?us-ascii?Q?tcfI5zPl3Kbv7ItbKPLyOFMwOOz7rAh7sOjhBooM3iwboN+8d2MNiBtN0sIL?=
 =?us-ascii?Q?OlYDeHhKgg2b0AOAbbUU/sM3ibatpGU64OzJyTMNtOpBWe8l6GOJ1fAX8i4a?=
 =?us-ascii?Q?VbMBYXaamn4iBLj3kUZXnd0AntlRwjb6sPJJ4WniwvPLYRir5GiPBG18uUn+?=
 =?us-ascii?Q?uvqMHdkEbtrCyHsIdMjNPZNtQF5MWV4cu3gsxSvgDiA/5ZTQ8b2X84MB+Yrn?=
 =?us-ascii?Q?bxvJt5aYoUktyaIoXEEluGy2yTuL4uxiK5QWMwhggzIE1JolASXoI7t/CYsP?=
 =?us-ascii?Q?ghaRxnjlL4NVtBwphqEDkSrsgv84qC7XyFP02W3sVLmnL1ajsRIOA2bIKNAY?=
 =?us-ascii?Q?+OcVSIj5/N9CGMKMuBkwQTx3XnA/mKysGJfHCRfxpd8+E5v58WXhGKFDLtEO?=
 =?us-ascii?Q?6ed5lC94G4xPbptPLhpfiCUOpjYfGLcEGwWJB+btoVjQi1j0V40i4SjuyyX7?=
 =?us-ascii?Q?6yicO9XG9n2G8u8tujOBLu2macmybHXoe8I0IrDojf4pN/XVNTD3X682B3aB?=
 =?us-ascii?Q?gbxHjh3EdjctvVBLcIVg0PqojgEzsjpWsDnvMOUXsFQ1kEApc0+wAAc8pwDC?=
 =?us-ascii?Q?e93DsUpgcaYOv+0uGdzfxUTFeY2t8LMjrfakmcsZ319dQyjiVaDXW4bi8NMx?=
 =?us-ascii?Q?lfvwLgPc63JZULOcZCh5oMJ//s5mQDpJngfSEceMovf8wQsdY7APzBrrH0nt?=
 =?us-ascii?Q?iXV2dUyvKp5N+3nr+TjpV8g7hBqi3ckZLHC52Cb8NE2fg1tHKn9NTcVRH3Dw?=
 =?us-ascii?Q?4KC9Pv3gkbdhixwIc67Dsad+XpTy6znR1W1DAfI303g9XmTLJPDbM5U8CDoU?=
 =?us-ascii?Q?nz3bLDh/1vABTC7pjPIYxvXizWH5in9Edz00dkwc5J3zQR3w8+232N6zHLrK?=
 =?us-ascii?Q?rO+BV39sozLaMrTZYO68pfMCfAK7gYidBxvQX5hC/gTW96ADWLzzNm44DKPT?=
 =?us-ascii?Q?4XwuDg4XSMqwkD1Qv40Jnuczl2hJM/1sN/jEuYdqwdLwOhruhep94m6pTSrd?=
 =?us-ascii?Q?qIT4rmWuCaGjPaRB5iufx2Nt8WMixJH035JMJdexCBwPSUHds4sO/PqSlQYz?=
 =?us-ascii?Q?B2MykQbLyNbli0yfKpcI2BQ+ZndQlcwUi5a5sUiv+A3loetdsOT9/gCcedZd?=
 =?us-ascii?Q?kzHhuFpdvn5wuANERW2BkyQXnIHOEHm2RPSd+lT5A87T8KEJvv/gJk01WIxm?=
 =?us-ascii?Q?lWWGSleNr+I0J5jHUkXStfiY5Qn22tvHNe7U8ZKlobHWRNBPKWTBWSHSOxwF?=
 =?us-ascii?Q?ybNtgIfWDzoPalETN6rrOY18AuefE2MXE8ehp6+LDTJw016VxyNj8WzJPKmI?=
 =?us-ascii?Q?/OVgOuSq9hZ6X3MGvP95JM7nLCI2GBNxmy0e4vaZVZioAYyiyW5uAHHST+nr?=
 =?us-ascii?Q?mVNPOWmK5DqaUW6FfFX+XSEX5tdqirfRHz3FyA6hQ4H2biBjQF+64OHZK7eL?=
 =?us-ascii?Q?X1hoTYVgPpZ3zcoxwUR07Iw48dO4yzpwO9MsSe4FGmm2SxLK5BXD?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e092f0cd-bc4b-408f-4bd5-08df59f8e392
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:42:41.6998
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vW73mGxsC4IDxkAWpKBEWeS3C/Bd7zDMM6U7ImLMQXKhVJD3QRvNkjqB+MiJCXOM3sITwYg/whlex8MWXdXXa+8o/D3ciuCouVaGdO8ZKuQwbD9CYWv3WENM47LsK7YA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9277
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_074247_526434_0F3A7B06 
X-CRM114-Status: GOOD (  12.46  )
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 09:41:25PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
>
> Reuse a single const table for each identical ordered list of clock
> parents. Preserve mux indices and clock registration arguments while
> removing 1 redundant table (24 bytes on 32-bit ARM).
>
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/clk/imx/clk-imx6sx.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx6sx.c b/drivers/clk/imx/clk-imx6sx.c
> index a7266e20258d..d25da3810700 100644
> --- a/drivers/clk/imx/clk-imx6sx.c
> +++ b/drivers/clk/imx/clk-imx6sx.c
> @@ -33,10 +33,12 @@ static const char *gpu_core_sels[]	= { "pll3_pfd1_540m", "pll3_pfd0_720m", "pll2
>  static const char *ldb_di0_div_sels[]	= { "ldb_di0_div_3_5", "ldb_di0_div_7", };
>  static const char *ldb_di1_div_sels[]	= { "ldb_di1_div_3_5", "ldb_di1_div_7", };
>  static const char *ldb_di0_sels[]	= { "pll5_video_div", "pll2_pfd0_352m", "pll2_pfd2_396m", "pll2_pfd3_594m", "pll2_pfd1_594m", "pll3_pfd3_454m", };
> -static const char *ldb_di1_sels[]	= { "pll3_usb_otg", "pll2_pfd0_352m", "pll2_pfd2_396m", "pll2_bus", "pll3_pfd3_454m", "pll3_pfd2_508m", };
> +static const char * const ldb_di1_qspi1_sels[] = {
> +	"pll3_usb_otg", "pll2_pfd0_352m", "pll2_pfd2_396m",
> +	"pll2_bus", "pll3_pfd3_454m", "pll3_pfd2_508m",
> +};
>  static const char *pcie_axi_sels[]	= { "axi", "ahb", };
>  static const char *ssi_sels[]		= { "pll3_pfd2_508m", "pll5_video_div", "pll4_audio_div", };
> -static const char *qspi1_sels[]		= { "pll3_usb_otg", "pll2_pfd0_352m", "pll2_pfd2_396m", "pll2_bus", "pll3_pfd3_454m", "pll3_pfd2_508m", };
>  static const char *perclk_sels[]	= { "ipg", "osc", };
>  static const char *usdhc_sels[]		= { "pll2_pfd2_396m", "pll2_pfd0_352m", };
>  static const char *vid_sels[]		= { "pll3_pfd1_540m", "pll3_usb_otg", "pll3_pfd3_454m", "pll4_audio_div", "pll5_video_div", };
> @@ -280,7 +282,7 @@ static void __init imx6sx_clocks_init(struct device_node *ccm_node)
>  	hws[IMX6SX_CLK_SSI3_SEL]           = imx_clk_hw_mux("ssi3_sel",         base + 0x1c,  14,     2,      ssi_sels,          ARRAY_SIZE(ssi_sels));
>  	hws[IMX6SX_CLK_SSI2_SEL]           = imx_clk_hw_mux("ssi2_sel",         base + 0x1c,  12,     2,      ssi_sels,          ARRAY_SIZE(ssi_sels));
>  	hws[IMX6SX_CLK_SSI1_SEL]           = imx_clk_hw_mux("ssi1_sel",         base + 0x1c,  10,     2,      ssi_sels,          ARRAY_SIZE(ssi_sels));
> -	hws[IMX6SX_CLK_QSPI1_SEL]          = imx_clk_hw_mux("qspi1_sel",        base + 0x1c,  7,      3,      qspi1_sels,        ARRAY_SIZE(qspi1_sels));
> +	hws[IMX6SX_CLK_QSPI1_SEL]          = imx_clk_hw_mux("qspi1_sel",        base + 0x1c,  7,      3,      ldb_di1_qspi1_sels,        ARRAY_SIZE(ldb_di1_qspi1_sels));
>  	hws[IMX6SX_CLK_PERCLK_SEL]         = imx_clk_hw_mux("perclk_sel",       base + 0x1c,  6,      1,      perclk_sels,       ARRAY_SIZE(perclk_sels));
>  	hws[IMX6SX_CLK_VID_SEL]            = imx_clk_hw_mux("vid_sel",          base + 0x20,  21,     3,      vid_sels,          ARRAY_SIZE(vid_sels));
>  	hws[IMX6SX_CLK_ESAI_SEL]           = imx_clk_hw_mux("esai_sel",         base + 0x20,  19,     2,      audio_sels,        ARRAY_SIZE(audio_sels));
> @@ -304,7 +306,7 @@ static void __init imx6sx_clocks_init(struct device_node *ccm_node)
>
>  	hws[IMX6SX_CLK_LDB_DI1_DIV_SEL]    = imx_clk_hw_mux("ldb_di1_div_sel", base + 0x20, 11, 1, ldb_di1_div_sels, ARRAY_SIZE(ldb_di1_div_sels));
>  	hws[IMX6SX_CLK_LDB_DI0_DIV_SEL]    = imx_clk_hw_mux("ldb_di0_div_sel", base + 0x20, 10, 1, ldb_di0_div_sels, ARRAY_SIZE(ldb_di0_div_sels));
> -	hws[IMX6SX_CLK_LDB_DI1_SEL]        = imx_clk_hw_mux("ldb_di1_sel",     base + 0x2c, 12, 3, ldb_di1_sels,      ARRAY_SIZE(ldb_di1_sels));
> +	hws[IMX6SX_CLK_LDB_DI1_SEL]        = imx_clk_hw_mux("ldb_di1_sel",     base + 0x2c, 12, 3, ldb_di1_qspi1_sels,      ARRAY_SIZE(ldb_di1_qspi1_sels));
>  	hws[IMX6SX_CLK_LDB_DI0_SEL]        = imx_clk_hw_mux("ldb_di0_sel",     base + 0x2c, 9,  3, ldb_di0_sels,      ARRAY_SIZE(ldb_di0_sels));
>  	hws[IMX6SX_CLK_LCDIF1_PRE_SEL]     = imx_clk_hw_mux_flags("lcdif1_pre_sel",  base + 0x38, 15, 3, lcdif1_pre_sels,   ARRAY_SIZE(lcdif1_pre_sels), CLK_SET_RATE_PARENT);
>  	hws[IMX6SX_CLK_LCDIF1_SEL]         = imx_clk_hw_mux_flags("lcdif1_sel",      base + 0x38, 9,  3, lcdif1_sels,       ARRAY_SIZE(lcdif1_sels),     CLK_SET_RATE_PARENT);
>
> --
> 2.56.0
>
>

