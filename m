Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7A2606A332
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 22:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FWsXqCHI;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=R/T1Gltj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mXRkSIbK/5rYSMX/h/krooVuEZeq+EHUS49jpluDc6c=; b=FWsXqCHINFQqWMoJFVjWs8JuL2
	EEq8XOfNG28p6ncegiwCbpfCkF7Fr2f6VIWbKc+9cPNjzJLOdcWsdETdabdCicUIwfVcAS6i6bSbw
	2vIjS6Pvs0lCZHk6dLMsAw2wUNZFO0JcYNd8uGI//2wjbbhKQYb72nbl0s5wzm63xNg6qZ3FaEWap
	4ge9VHUg6gf0cdyKUJqUdLI9GQbpyLJWuQcisSWH6n2QveIvcNFj96+yC9xqNdPl7LE89bem/ttBw
	bebuUNPkntXcef/HzI3OF2CJz/r8VbX67puL2kYnREkfnL3AjqkL394c6B4J4jc5fueGsGHb7kPiz
	Ws03/WAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZF3x-0000000G6Q7-1dGU;
	Thu, 03 Dec 2026 22:14:01 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZF3u-0000000G6P9-2VCF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 22:14:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QHM53nT4meuX8m4ev2cDO2o831cxw2TGRQJyQ07ReKrIkzTxvxsjNKfckbwj3CFnt9NwXhjZfWIU1hZLYWAExz0xphlHcy//kx4Ffq9OH1tVB/RCycrLgUreTJ09nDO8K0CxF3yp8a2Hu6q6dbcx+Ps4gFkPkZQqgViYeBJIUlhegODklSvUb9b6c6w6HZpkmhJ83y9/ZHqUn0ggWVqJUplAfio8aGzmR+q+OTxcuRGMR+0/j+R2Zmd464wPRpCKLTNFDeFNKWE5MKSCLv3FXvpLXptw4VdWQ5ljwa0F38pcKzKcv70XdS6YRiiJpoikh3lPeWCySd9L9/BWnCcA9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mXRkSIbK/5rYSMX/h/krooVuEZeq+EHUS49jpluDc6c=;
 b=s/MymxVVQym2GrVvaqeMgLQy9j2RGVCgTlzhZcWuqa6Vp11dSC8yFbomNyN9NngJN1jZ9rZeMK+DqV1RTPQOjMo2oPDWzCNb6i3E0uowysGnBNNnNUYJ8CwJV78DvMGSbz6VYfuvpiq7xr3VUrldvw6sLIk19jOPj8zw9tQAtZ5Mq0HdtM1BiSKxbmRN2bJaE/XABjXMB9W90rAIf17mjAGWT0J6vT1Kbsj+LPRnG1OkptNzEEzs/qM7e2gJlzxYPIz60UIPix0xZhle54ONhuc+yj68C2dHHbvrl/wfMcMZ/FLcW2Zj8tLTiijMGHhz9Nj963kr6JP42zAj/fkfPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mXRkSIbK/5rYSMX/h/krooVuEZeq+EHUS49jpluDc6c=;
 b=R/T1GltjoDP6//09eMaZSasFO6YfJ1zgkp1G2vOJm6g4Kf+AZudYFXgm9D0Yu+6uvPdbH2oG0tWN9GZZ76pg5QcInzQeNq6pZuoxZfCy9oljK9ON4Ixa4WNcaloYnRMOanknVZP950oLIM/Q8CX7zExUmWIzoKFy0bIuXLIufusN0gI0eF0UcNHKRiayjp/Oy8c57wAtm02+MIrx+5hMYj7twWgDu7FMH7wUTS9Px+3ofXCprlMHF8lhVJAY3KXeKkHqMc/XhelvRMFAU7TkI3EX4TYtbj+cwJHIcgYvvU+d3OaFs3JwH5rvCgl+YBkGarCadgkCR+OQDIbxXbirUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMBPR04MB12335.eurprd04.prod.outlook.com (2603:10a6:20b:732::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 3 Dec
 2026 22:13:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 22:13:54 +0000
Date: Thu, 3 Dec 2026 16:13:46 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: s-adivi@ti.com
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Peter Ujfalusi <peter.ujfalusi@ti.com>, Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org, sebin.francis@ti.com
Subject: Re: [PATCH v13 17/20] dmaengine: ti: k3-udma-v2: New driver for K3
 BCDMA_V2
Message-ID: <axHpmhtX_9hYPVHU@SMW015318>
References: <20261124-dma-upstream-v13-v13-0-bd4251fdc6d4@ti.com>
 <20261124-dma-upstream-v13-v13-17-bd4251fdc6d4@ti.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-dma-upstream-v13-v13-17-bd4251fdc6d4@ti.com>
X-ClientProxiedBy: CPAP307CA0011.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::8)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMBPR04MB12335:EE_
X-MS-Office365-Filtering-Correlation-Id: e0a00915-f877-48b6-7f07-08df518ab7c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|19092799006|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009221227099003|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261021123027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 9x4UHRMgzGlOazQ1UmHX7IMrAaFdUtDAWouSIMneJYrNfWsiLK0ubP0YHXAOMQyuUSsdIOTy+4SNcAg207DunZpMJFfA9yYCAmvKF7xftNgvbLU1wzUSBdQA4xfmpXEqrOGZoUftvnx5AaZ4sr7b4K2zZtcmFXtGG1Pd6zl5yoCLT67I8DeQa9/GAq7Bxd74bmW2W47x7c/aehB/d1NuUIdj1QZOvvLbmAQrR/yF+Wq00KkIrOgwmRBpCd0iERhq7xilMWrizy772HnOS2cn8TdgY/wgshYOWdtWK6OuyDZcOBDNsC3Z2O0o3/RjyaYiXoHZCYk3ofprqI9wN9Ei6CnNNeXr3yPdgexwzFmlKhnBCs1nVjAf6wcjRUBMvkjMysZPYpytzUuLMnzuwZj083kXEUh9wlaXVliwObGA2VOxfgwZOzZJeNGGZZwTOfi/7mnQ/HdpgdI4fcgXbfihn0Im1lzu7k/drn8TEMx6nFABaEwgZSR65L2cBowHhewNcZOeEUbLzF7qgMFfLpDCjVY8vVoBhtD0xmBcQmwpBF9Q2LzQ+3E7Mc+IybbJW3kISGkwMzijSe45rT1FQNW0mVuad9XuVKzT8812NDgAJS8Q9CrONUq1qMx8zFewQaDNHWcyd99gGp5NiLDD4VbA0U2StpMJYoLy1IYwqlOBt5w=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(19092799006)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009221227099003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KZOLyexiER4fSCmCeJNJ4rPGg5EZAEcDbN/9uZmxOWlLAkvUhaGUGcbBSs6Y?=
 =?us-ascii?Q?tJN7XjMRf8KPZZZvKG4WhiXbpbQg5T+Dprawk07U4305CCad6L2X2HDR3oSa?=
 =?us-ascii?Q?DpRKzeBNBR+KGaXaqKW2qvkXJTkuQ7drRcm6ncR61XZsAGqxOfdd9orPYZU2?=
 =?us-ascii?Q?hgxwvHzj6XM8VzCnKjdeYcRgNJBbGNMCiYpq9BBqHHeIwsRo3AacXQFUSF+c?=
 =?us-ascii?Q?fa0+Iqes6QEP7SAqKKyivAmvzhvvbjAMhMg1ZMD0gCHancvvqBp4aTtcKcTh?=
 =?us-ascii?Q?SRw95mH5sFk2ragiGpjNElwdxdRyQzTb3QDgCLrbcR+rkn0D7xI6KaZAJRkR?=
 =?us-ascii?Q?05mxYix4dWlTOC0IIJcnNDBhA7wTwMTbFDW3tLvCNstiVaOYbKpd5iQpSYB1?=
 =?us-ascii?Q?E9LFT0xbF43qJN2quKqUQYDBb0rjqFpLDXxkbVIXOyxtO1q64c3HypIecE2O?=
 =?us-ascii?Q?DXVTTjN0cZ2EodJzwp/dV/nRHOVBFohsRo14/xCTFbP/7ES3jFF/0hJrDwnu?=
 =?us-ascii?Q?Vbm8iBOI5Cu56XOv6lIEEsj2eHGWuVUsZNGCe8+sygEgK1EZ/Ov7gAz6FUj+?=
 =?us-ascii?Q?mLZeolCNdzEMx6GhpkxqUVHvsT4yfQyh6g+qX3voonEVn4Ar/ZAn1xUvWC0K?=
 =?us-ascii?Q?UTCOVKRddWnOIvyj9xElaEJaxZ5scTuSI6P3eXcaPOir6gHqbR9juW8PwtvR?=
 =?us-ascii?Q?SYpvd/LQA02GE8JYqwVAoRANjKYpSPQ6r4/BnSQb1jAx6Yt5X2Vri0DZQIX1?=
 =?us-ascii?Q?N6yUG+Qft+CJqoONPfahfG08yYgmagxCdY/UVjVKXL/qTFp3AyZQfHIiZp21?=
 =?us-ascii?Q?PTm31pn66LrS4nFTx0BSypKQV1E3p/8xvzTfcM5y1cuYcM3lWhR4s8MypPte?=
 =?us-ascii?Q?cwxfWoBD+QQ2ytPVroRwPvk54bfGqZ5Wr0/XULhT8AN/wB0vb4+0D41kdm9B?=
 =?us-ascii?Q?20MP5QmX+GBbkS+3k0WOibNJsRr3IxsglcKxBP1xD68lM3pEOYL31QpvOfkM?=
 =?us-ascii?Q?O5zZuepk3fgprvkhi0nLxbMH6QHPPd4r4grcu1rld3gGrTCrDEEVpTMY9vLk?=
 =?us-ascii?Q?pER+1hpdMNl7C5GbPe4sfMio1w2wMbOXK9JyKNhlmdyKmLPZg784Jgn06ToS?=
 =?us-ascii?Q?NulOY/bFUFHIM+5+JTuXmyMyT2fGy1SSW/h3kUlgD7YohpwaastO9GT++Upd?=
 =?us-ascii?Q?qnP77VTwbCH/wUUdKzQkPYtk7k+cumZRVx8sKf7+8vK1IxQy0v4Yx95V3lwm?=
 =?us-ascii?Q?kgkJvNn88kirorzEeAC3tmCHxnLeSMoYHpNDjNbLLqDzIbd7qlY469LA/7+l?=
 =?us-ascii?Q?/dSw7nZUCjIwXzEetp39dwSZ1Nhr5oGAkvfbkOX6Bf6rYk0Xjgho5bfOZx74?=
 =?us-ascii?Q?ZDJuJ5Np7dGCzDnJu2lVUfRsuAQSxzFxx+nTTOTbE/PVbOvvkd35scHfcuiG?=
 =?us-ascii?Q?QIR7YD3UK3FUI2QV+3Mx0EQ6MV+x4/rsJ8/cE32hBylvBtGW8VjRsOkzB7IJ?=
 =?us-ascii?Q?ngMD4Me/vhoHYxSIOtPGhupxrThWYMp9d7POoSFdIDUJLOFA6rW4e8bvvlaB?=
 =?us-ascii?Q?leNNyr9KhqW5zJcpK6Ibr23XCf3UA0RSUhwcNqBu9V8oh30f3lRhX5xwOKoW?=
 =?us-ascii?Q?Wu0GfkNJEgCy8tPAkpUx4u3MVEGJow/BczmBsOD4sRg8pRIijPmUrPgXJ1rQ?=
 =?us-ascii?Q?CHXOjYPRGnNC/exD0ak5xFIopoknNLUeDwOZfxTttS8qa08od4fz7nQyIpi5?=
 =?us-ascii?Q?JkYnG/eeIVE0IwoaaVIWCOumyxjmx/HdeXFIMqwjke33wlh6BFJT?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e0a00915-f877-48b6-7f07-08df518ab7c1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 22:13:54.2456
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RZZ+mlB5pTJP21o7AlZ/SR4gFUhdP2DmlI/+KDjg5kLgITj7xotF+DsvDU29sE6d97HUcjSfpI/xrVAYg1JVtXNZ5un8jS/d46COVyuWTWm2HTtDbYRxgJWXBWGlnR5c
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB12335
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_141358_798112_0603EBCB 
X-CRM114-Status: GOOD (  29.50  )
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

On Tue, Nov 24, 2026 at 05:15:19PM +0530, Sai Sree Kartheek Adivi via B4 Relay wrote:
> [You don't often get email from devnull+s-adivi.ti.com@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
>
> Add support for BCDMA_V2.
>
> The BCDMA_V2 is different than the existing BCDMA supported by the
> k3-udma driver.
>
> The changes in BCDMA_V2 are:
> - Autopair: There is no longer a need for PSIL pair and AUTOPAIR bit
>   needs to set in the RT_CTL register.
> - Static channel mapping: Each channel is mapped to a single peripheral.
> - Direct IRQs: There is no INT-A and interrupt lines from DMA are
>   directly connected to GIC.
> - Remote side configuration is otherwise handled by DMA, so PEER
>   register writes are not needed for START / PAUSE, but a PEER register
>   FLUSH write is still required during TEARDOWN as a hardware
>   workaround.
> - Unified Channel Space: Tx and Rx channels share a single register
>   space. Each channel index is specifically fixed in hardware as either
>   Tx or Rx in an interleaved manner.
>
> Also, since a version member is introduced in the match_data, Add
> version v1 in match_data of SoCs using v1 DMA.
>
> Reviewed-by: Vignesh Raghavendra <vigneshr@ti.com>
> Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
> ---
>  drivers/dma/ti/Kconfig            |   15 +-
>  drivers/dma/ti/Makefile           |    1 +
>  drivers/dma/ti/k3-udma-common.c   |  132 +++-
>  drivers/dma/ti/k3-udma-v2.c       | 1377 +++++++++++++++++++++++++++++++++++++
>  drivers/dma/ti/k3-udma.c          |    9 +
>  drivers/dma/ti/k3-udma.h          |  124 ++--
>  include/linux/soc/ti/k3-ringacc.h |    3 +
>  7 files changed, 1586 insertions(+), 75 deletions(-)
>
> diff --git a/drivers/dma/ti/Kconfig b/drivers/dma/ti/Kconfig
> index a389ae04ec930..e6a2cf37062e7 100644
> --- a/drivers/dma/ti/Kconfig
> +++ b/drivers/dma/ti/Kconfig
> @@ -49,6 +49,19 @@ config TI_K3_UDMA
>           Enable support for the TI UDMA (Unified DMA) controller. This
>           DMA engine is used in AM65x and j721e.
>
> +config TI_K3_UDMA_V2
> +       tristate "Texas Instruments K3 UDMA v2 support"
> +       depends on ARCH_K3 || COMPILE_TEST
> +       depends on TI_SCI_INTA_IRQCHIP
> +       select DMA_ENGINE
> +       select DMA_VIRTUAL_CHANNELS
> +       select TI_K3_UDMA_COMMON
> +       select TI_K3_RINGACC
> +       select TI_K3_PSIL
> +        help
> +         Enable support for the TI UDMA (Unified DMA) v2 controller. This
> +         DMA engine is used in AM62L.
> +
>  config TI_K3_UDMA_COMMON
>         tristate
>
> @@ -62,7 +75,7 @@ config TI_K3_UDMA_GLUE_LAYER
>
>  config TI_K3_PSIL
>         tristate
> -       default TI_K3_UDMA
> +       default TI_K3_UDMA || TI_K3_UDMA_V2
>
>  config TI_DMA_CROSSBAR
>         bool
> diff --git a/drivers/dma/ti/Makefile b/drivers/dma/ti/Makefile
> index 41bfba944dc6c..296aa3421e71b 100644
> --- a/drivers/dma/ti/Makefile
> +++ b/drivers/dma/ti/Makefile
> @@ -3,6 +3,7 @@ obj-$(CONFIG_TI_CPPI41) += cppi41.o
>  obj-$(CONFIG_TI_EDMA) += edma.o
>  obj-$(CONFIG_DMA_OMAP) += omap-dma.o
>  obj-$(CONFIG_TI_K3_UDMA) += k3-udma.o
> +obj-$(CONFIG_TI_K3_UDMA_V2) += k3-udma-v2.o
>  obj-$(CONFIG_TI_K3_UDMA_COMMON) += k3-udma-common.o
>  obj-$(CONFIG_TI_K3_UDMA_GLUE_LAYER) += k3-udma-glue.o
>  k3-psil-lib-objs := k3-psil.o \
> diff --git a/drivers/dma/ti/k3-udma-common.c b/drivers/dma/ti/k3-udma-common.c
> index ff5c9aedaecf3..42d918c6ba168 100644
> --- a/drivers/dma/ti/k3-udma-common.c
> +++ b/drivers/dma/ti/k3-udma-common.c
> @@ -178,8 +178,13 @@ bool udma_is_desc_really_done(struct udma_chan *uc, struct udma_desc *d)
>             uc->config.dir != DMA_MEM_TO_DEV || !(uc->config.tx_flags & DMA_PREP_INTERRUPT))
>                 return true;
>
> -       peer_bcnt = udma_tchanrt_read(uc, UDMA_CHAN_RT_PEER_BCNT_REG);
> -       bcnt = udma_tchanrt_read(uc, UDMA_CHAN_RT_BCNT_REG);
> +       if (uc->ud->match_data->version == K3_UDMA_V1) {
> +               peer_bcnt = udma_tchanrt_read(uc, UDMA_CHAN_RT_PEER_BCNT_REG);
> +               bcnt = udma_tchanrt_read(uc, UDMA_CHAN_RT_BCNT_REG);
> +       } else {
> +               peer_bcnt = udma_chanrt_read(uc, UDMA_CHAN_RT_PERIPH_BCNT_REG);
> +               bcnt = udma_chanrt_read(uc, UDMA_CHAN_RT_BCNT_REG);
> +       }

use callback other method, don't check K3_UDMA_V1, incase V<n> change again
to make compare complex.

>
>         /* Transfer is incomplete, store current residue and time stamp */
>         if (peer_bcnt < bcnt) {
> @@ -326,6 +331,7 @@ udma_prep_slave_sg_tr(struct udma_chan *uc, struct scatterlist *sgl,
>         size_t tr_size;
>         int num_tr = 0;
>         int tr_idx = 0;
> +       u32 extra_flags = 0;
>         u64 asel;
>
>         /* estimate the number of TRs we will need */
> @@ -349,6 +355,16 @@ udma_prep_slave_sg_tr(struct udma_chan *uc, struct scatterlist *sgl,
>         else
>                 asel = (u64)uc->config.asel << K3_ADDRESS_ASEL_SHIFT;
>
> +       /*
> +        * BCDMA V2 stalls and stops processing further TRs if a TR's ICNT0
> +        * is not a multiple of 16 bytes. Setting EOP on every TR (not just
> +        * the last one) avoids that stall condition. Intentional, not a bug.
> +        */
> +       if (uc->ud->match_data->type == DMA_TYPE_BCDMA &&
> +           uc->ud->match_data->version == K3_UDMA_V2 &&

Add new field at match_data, to avoid complex check and direct use

	extra_flags = uc->ud->match_data->extra_flags;

check others, avoid direct check version number

Frank

