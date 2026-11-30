Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37344606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oaWCMJcn;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TQ2VcTLV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MMrZ0tlScBv5zfX5V5XvadkovBMuq7CMX0nnitcZKf4=; b=oaWCMJcnl+TqEX
	NDKO0llKXTIANT8zuAyhnHldzn7lFY2I9U/fcX0aJra3bNu1aavAQTIw8s9Ep2V4Rh4uIaSHh9Et8
	V5m4nv4jiqJ1B8au44Vgy7Cj9IuCV2huELozvdE91BK9oE/ugGlzvy0ZuMH/XLBPpwhpMw3jw2WZu
	imMNtnpoCaLb6Y1F1WxMh4n7CuJfHf8opBEU6tXDSoBUUmK1iKnl+k1az1vz68AdGg+mSC2DLgCiG
	5PnPt20eGEKHrPNlIM7dnEtmXe9G1cQv+2eAb2BtgAVeSyZRNNpFsUAv+AX60d0Z3Nxm8zPngY6Hx
	j6OuIuRyOljiQjDPTHrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrSb-000000031sx-20ze;
	Mon, 30 Nov 2026 02:49:45 +0000
Received: from mail-northeuropeazon11012030.outbound.protection.outlook.com ([52.101.66.30] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrSV-000000031rQ-1L7g
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:49:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U0HnFAXILJPAg2YMH4KBj75vxoJ9/LIZRZHIMIE+F93wUhpBZok/7JpAHUcc66fkag8t4XaAuMvJe0H4CKBZ6DvoGcXSvHI6B6EtjJjcKDMLJizu3ZmWkOAbOJIXaXyD+/sB+IsWo42Fz77DZCHjPg71YfyM+74U4r19brGOIKhORKIxP2KQtDqBV28xvhwj2AuqrIogd9xViWoAvHYAvJMizXD4URVKTrPYzat4pxwmtjrvbUdrR6WA/s/OFN6aDBXD4NS/hvAhyC8NgN4ysbOa9HtwVqGWc/2C5nuwMUeEzroHqHNW8+oC5hAmzaseKDLQ/XFgy/a1AyZ0duRxjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MMrZ0tlScBv5zfX5V5XvadkovBMuq7CMX0nnitcZKf4=;
 b=wzOdtwz58+WHsUqIuSj43nG6A/SScgxT9HOdH6xo6JsFITb2hnFP2BqPMVEo0ff4vb7wH/48oHaFusvOE1RHHH47cn/NOSVSw+JxnkiGYzmxewbzb5Gb8Vz/Cs8+qUJvgJNF0ogtoxBq4UVzMq5KF0s5IfB33g8QBjORl/bM4E07++rruLkw3+f2ofW9e1lEXbJTRzh+S2BJY/HCUBdHjN9qacNljTTCUFXhyeoO6+rDZYfh/ARBAZbjKiHveVuR6czz7OdlhtqtMKnpCYBhgPLMB7/SdddlOVgdVCrHDh7GmOceqjDwbdPr/LYXPwL2BlXzUM42GMbFxcBYIvVfmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MMrZ0tlScBv5zfX5V5XvadkovBMuq7CMX0nnitcZKf4=;
 b=TQ2VcTLVN+94Te/+KukaWr2AkxEOm4nNib2hWzu/ClMrWX8i94yheqstAsU+hBBqxC9R8uKFa/YhInxgLAxq/o+15AihHBI3+ryw/aSeuYpLsck5XWfu6czG+X4SbrqFtHPXWnOg6P1Q6f7ulxe5OerWSPpoPBesYtiJlN7wS/ABExNRYBU5/L+4kQ0KEtMI7ZvXsZgwEbNp8AJYB2dQPKQE4Qj4y75WiDbCEZd/lj0cPUgheOD9MUB354lPinoEdb7UkLUxx69OK3WN066V7p49RhbAUSY0AVzwWVxmDjKWt5/KF2BuvEhf//0+UV7pzOkRslX9AOdmMdYZcQI38g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by MI7PR04MB196864.eurprd04.prod.outlook.com (2603:10a6:290:10c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 02:49:35 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:49:35 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Russell King <linux@armlinux.org.uk>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Peng Fan <peng.fan@nxp.com>,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH] clk: imx: Check the i.MX51 IIM clock before reading the revision
Date: Mon, 30 Nov 2026 10:46:26 +0800
Message-ID: <20261130024627.109241-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <179598033589.2.9243721461155150068.pattern-ext-063.5@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0009.apcprd06.prod.outlook.com
 (2603:1096:4:186::17) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|MI7PR04MB196864:EE_
X-MS-Office365-Filtering-Correlation-Id: 5475a209-4d57-4262-adda-08df4e8c919d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|7416014|376014|6133799003|261009223027099003|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|11063799006|261102130727099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 4Ry86kU/jSTulJkKtmDT2y4X1zeTd5FIO/kuMzIY6GA6OclKai3xT84zxaQMBWT29NP/0by5GTxOMMAngRPVjTJDhtOrUklTwBKfLzB0vxyw8ajbhq1DWs1IK1TwhsLTXv0W912m7r4/WI1PBZ3A7R34Qj4Etyh1wT3fPH1ak7AwnC1hIgAwaW3oTw83vKP/1oi5Yw7MzPHQgAx+Nk6w9fUUb8SNEcvXNjOclG1A5WgNbIdvVM0pw52vNm0pVVaUh3QwLQKGS4Tsh/l1T+V+GUdhZHOeY2lPt1jlm2Rpr76PJf+YsiiE/uPO6wvjzK5kQGQYtKTIrDSAa8V6slY2mvWXQHWSGJZ++x8/86WRGB14EGM2eiumboR+xEW0Oj7ySijYFjgD2+aI2tI57bE2TlT9wI0jrn9Rw63SrQ4JoKR1ly0fwNiqLeDbj2m0qMbKpkhxPParKFg1o5bPTHLEPQQJJBRmAbW104zqkRYwBE/gm44cw8y7m+95+wcYg4udMqb0cxzmnCJo+0rrXORXxlq4O7p4pJNkdvQHJIpPezHR+Ki7UbXA+eexG/J42vieNAYOtef9KnQjxSn12zVJZ5mbIZAOd652ye8jaUy6u83Q5HzJQ83A7kXpvJDW3BECRmARi3gaWCsm4pPXfAnOo8S8YpZ2pS2M5OGewnWqsIU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(7416014)(376014)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(11063799006)(261102130727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?me5nYPIDhVNCZOSeM3cfqHFjrFZhbnRvdurSITtK2h+fQwAnE5kU2vr5k+0S?=
 =?us-ascii?Q?dFsy6WUmvuIvezev8sQHrWF+FWSIJPHCDuy5LPLpO2/DD/NvxlZMsL3w8kmi?=
 =?us-ascii?Q?naIW2q4HpqxY2eP84h4Q/Xl+XJLeiPuApjPWI4DutJ8Fgy1wKTuYBmOTIrNk?=
 =?us-ascii?Q?2JpojTF+3xfZ7eplSAW1WjTY6tevtUGw9DeapmurSSLXVYwkMH4XpOh6uikR?=
 =?us-ascii?Q?5D2Qd0HzR8XGWlxFjZECxg48Dg7wND9ZKDCZHSLIVGyKqKJyOvm1VQGpJw41?=
 =?us-ascii?Q?cF/5x9tDUJuUid+K911a68BSnmptTkjNYZUN160CboOHz2He7jelMPkDcbWk?=
 =?us-ascii?Q?fbRarvE4X857I3Yz/cZv/ScT0bYuWdBmbR1xDpKaO+Bn+gqn9MdtUV7hl2wf?=
 =?us-ascii?Q?cnYlxTINKigBijGfDrlq6NbixnjuIO8jdrVKQbqAbQejUli0Yjip3Pz+CauR?=
 =?us-ascii?Q?fua6wqZzNUALq4FXODrrpyKBRHsRSVrjOEtoR4+vrTLqNT2oatgnd3oStFYf?=
 =?us-ascii?Q?uNM9f5EOoq0vom8qd86bgvXywBG5bx2KKaPXemYW/X3ZyABXjL9GTRueVkAV?=
 =?us-ascii?Q?xD5jOjvek/Fp6yz6JEcIPYXXl6xuqXLwGcbUMvkP0No7IuIJuT/ZmJW77tkf?=
 =?us-ascii?Q?Frrg2H+OKk/o+32xEErvRFO9fs9VCA5EO1Q7rGi6/n/IssQoja5Lo/uN83ek?=
 =?us-ascii?Q?YOEnYknvuA+JmITqFlYCOlNlC5ge0mFfRjj//nWRHos+ZxZ7S1a+1qodmA1r?=
 =?us-ascii?Q?m44lKBP8h3vp2LPY3HgWZ6BL7QgCqrAbY93KRajwtGXMpFwhzS42pKMfKlrz?=
 =?us-ascii?Q?mMEXTEY33BPDJnwfAG/iapRBO8TR72YA0ngJbfqAcxpqqplfe/tlXJb+AqxV?=
 =?us-ascii?Q?GNbtv77ggcH2jiNqzUaBh3gFhzTflDR69L4rrl9GeWQHeIwFlPXJgz8py2Cj?=
 =?us-ascii?Q?ULkgQ6AS/ydkjvdXl/Qg+soff2Zc8NcQWoP/S+09ujyBCC3+DkXCHtFGbESZ?=
 =?us-ascii?Q?56PUKwV/y0YviVWA/O5ZCP2pPaUOUyFwLHkI8q1Xw7+YYR8Br8W+0yzFEsrE?=
 =?us-ascii?Q?9H9knZqea4/8q4H1gbIHSTvai9sdtcq+XEMv4P4gNqYfxaVamfrhdbxqNmaz?=
 =?us-ascii?Q?aZQrj8pIxxT1WKFtNBrAPBgDLKs8YJ7eXmxp6r/wmG8e/46hC2vG1xn4mEEA?=
 =?us-ascii?Q?7cd0JCT9+q6ii8fN8mve0sdO9CY7CfqXRsnEDiWfersRbBHP2+UIJ+TdRY+T?=
 =?us-ascii?Q?o9EeMAY4aZw87sAayhfHCo6CXu4HTNzOIAhH0rI3e5M5aWorBvMVm7PAL9+W?=
 =?us-ascii?Q?jQ9X/y4yRwCUGLU5nCixX74Hzyojdpd+mWS/ehMNPLFuvaRTmm4O8MS382SA?=
 =?us-ascii?Q?SLI/6ws6gUzdZ2LUn4iFz9nD+tEPobmASytpw4maPDwmN9NvunP0IRwCncA7?=
 =?us-ascii?Q?R+o/rJ29eSPG+kys1+1F7kif1k8AcUYiPr0y+MEjfPp2RgBslNJj2oiRb4UL?=
 =?us-ascii?Q?cIQqIXsC1I1E2wtJad09BBvhFwix4TouBksSaJcLGktugi3uDwlBBjGKQqSh?=
 =?us-ascii?Q?PcILmGnbKpGpuKNv1fuvApNvxq2Ad/rtpnXcA5y4T+DdHBVzu1po/ogriRv8?=
 =?us-ascii?Q?j6TwDSWc+iPFCiKNgBVQ5rr/W70mD/h7OCPYTNoGGIbkmUHG0hXJS679+Ppt?=
 =?us-ascii?Q?l2h0OjM5EGDtrr4SDGiraLtOeHOr946hOas0AfG/aZDpjiMgSNiKaezytvVU?=
 =?us-ascii?Q?DahBxsYxn4bxQtNSzmIWj86ea6grqof/3zI4xDfW8hT/jWNeTWk1?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5475a209-4d57-4262-adda-08df4e8c919d
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:49:35.6514
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cd9eJsRJHtcFuXvFqBRFozqqzyVkpWGSmsseBMQjScPr9mglYv3pGkFPiRIprC/BzOuonzDefIaqU+E5VCzrwr1i+BxRZBJJ3Rfiwb/or1Wbf30mGdZ8bFQSA88fBLxG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB196864
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_184939_361538_EDB90C1F 
X-CRM114-Status: GOOD (  23.95  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 19:25:33 +0000 Jiawen Liu <liu1298662399@gmail.com> wrote:

> During i.MX51 device-tree boot, mx51_clocks_init() enables the IIM
> clock to read the silicon revision. If IIM gate registration fails,
> clk_prepare() dereferences the error pointer and can fault during boot.
> If preparing or enabling a valid clock fails, the code still reads the
> IIM register and releases a clock reference it never acquired.
> 
> Check the clock handle and cache the revision only after a successful
> enable. Release the clock after the read. On clock failure, leave the
> revision unknown and continue CCM and UART initialization. Make the late
> NEON fixup use the cached revision and disable NEON when the revision
> is unknown.
> 
> Verification included source and
> ARM object inspection, targeted ARM builds with CONFIG_NEON enabled
> and disabled, git diff --check, and checkpatch. Runtime and hardware
> reproduction were not performed.
> 
> Fixes: b8d4176fa59e ("ARM i.MX5: implement clocks using common clock framework")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  arch/arm/mach-imx/cpu-imx5.c | 41 ++++++++++++++++++++++++++----------
>  drivers/clk/imx/clk-imx5.c   |  3 +--
>  include/soc/imx/revision.h   |  3 +++
>  3 files changed, 34 insertions(+), 13 deletions(-)
> 
> diff --git a/arch/arm/mach-imx/cpu-imx5.c b/arch/arm/mach-imx/cpu-imx5.c
> index a67c89bf155dd..a7c48e3e4e7f2 100644
> --- a/arch/arm/mach-imx/cpu-imx5.c
> +++ b/arch/arm/mach-imx/cpu-imx5.c
> @@ -5,6 +5,8 @@
>   * This file contains the CPU initialization code.
>   */
>  
> +#include <linux/clk.h>
> +#include <linux/err.h>
>  #include <linux/types.h>
>  #include <linux/kernel.h>
>  #include <linux/init.h>
> @@ -16,7 +18,8 @@
>  #include "hardware.h"
>  #include "common.h"
>  
> -static int mx5_cpu_rev = -1;
> +static int mx51_cpu_rev = IMX_CHIP_REVISION_UNKNOWN;
> +static int mx53_cpu_rev = -1;
>  
>  #define IIM_SREV 0x24
>  
> @@ -58,13 +61,27 @@ static int get_mx51_srev(void)
>   */
>  int mx51_revision(void)
>  {
> -	if (mx5_cpu_rev == -1)
> -		mx5_cpu_rev = get_mx51_srev();
> -
> -	return mx5_cpu_rev;
> +	return mx51_cpu_rev;
>  }
>  EXPORT_SYMBOL(mx51_revision);
>  
> +void __init mx51_revision_init(struct clk *iim_clk)
> +{
> +	int ret;
> +
> +	if (IS_ERR(iim_clk))
> +		return;
> +
> +	ret = clk_prepare_enable(iim_clk);
> +	if (ret) {
> +		pr_err("i.MX51: failed to enable IIM clock: %d\n", ret);
> +		return;
> +	}
> +
> +	mx51_cpu_rev = get_mx51_srev();
> +	clk_disable_unprepare(iim_clk);
> +}
> +
>  #ifdef CONFIG_NEON
>  
>  /*
> @@ -74,10 +91,12 @@ EXPORT_SYMBOL(mx51_revision);
>   */
>  int __init mx51_neon_fixup(void)
>  {
> -	if (mx51_revision() < IMX_CHIP_REVISION_3_0 &&
> -			(elf_hwcap & HWCAP_NEON)) {
> +	int rev = mx51_revision();
> +
> +	if ((rev == IMX_CHIP_REVISION_UNKNOWN || rev < IMX_CHIP_REVISION_3_0) &&
> +	    (elf_hwcap & HWCAP_NEON)) {
>  		elf_hwcap &= ~HWCAP_NEON;
> -		pr_info("Turning off NEON support, detected broken NEON implementation\n");
> +		pr_info("Turning off NEON support on i.MX51\n");

Why change the log?

Regards
Peng

