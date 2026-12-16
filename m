Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB09606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CSz1W4Tb;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=thASK7p0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uJwitS6hqyfOKEZs5MmK9PxfAJnGWLjbb3h+Uq0pkTQ=; b=CSz1W4Tb0+dmOvIjYXG4xUmFe1
	RptgM6Tmb10gNRkVobsb07vqsqhFDdcXxxmVRuw4Q4alW5L6WdzeKr7Z6nfra0dNruGWwSpVkcV7i
	LJuIz2pfbV1qIGLgHGWji4Ertwm3bJb5CQiPcWJN+VXeMVC1ismMVeG4CRS8yYlVV2fNtrNDYqk+X
	mV4RCt3JeepzqgEJm8rxmnIDfF1xtfJwgMEo99osprVEUc6Myk69naoZ3gwH8Lrdybrje9fbAd4Rc
	o7NglYMyDg3y3INPFPtIfTrfn1azTP/f4ddtucpSb4qpt574zqEdCBt/aAN4bM0k+r1tAmCR/QLFe
	XJf/VJdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrjG-0000000EMdK-0avs;
	Wed, 16 Dec 2026 16:19:46 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrjA-0000000EMZa-2bNL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:19:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qfT/KqaX1O8i+5u5FEP+OsRMnNUTn9odSvvE2EbUXRk8oQZPY2Hx4k8MuboWHFju3RIV7rHmWvyvFGny2m+qMW3i8sq8TtFoC1ErEbaQ2T3GAauYJyit9MANmXKMhyluILd5uJCque3ukJIBQSfwWEHG1V2Kd3+58QhK8zGu0SZ59NcImd0HE8NSRHsv5nRBGg3RRC2R/CmtVly89fx/6sWW+PEfY2dHIVrInPhTpbPx2GabqKhhcDrteDvDdgndZgfxcc03La+bhNWi71m+VzuA6efZPh2cUhRHyefGqVd0ks5cKqAu7+fXV1tSWgvDBLxvBFl+8VKl1dauwM/iXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uJwitS6hqyfOKEZs5MmK9PxfAJnGWLjbb3h+Uq0pkTQ=;
 b=QgWE6LTRSQ2DuiiF0gIJSeLo3ygn+g5B5TdhOZQiB73yVin5DuKUFKJqMHhMhmov8jJznRIQ+9sZqDh96lKVJ0a21Us5rQNqZRGIOeYuSCzxyGLd9WPgt3uXezwQSrQCgZtxh4s4T68x8hT9q/47KXc4XHl8kAY1ckoFgMIA2wvQmfIuIM3n9PkRRLcenhBadPSTgTFAbhlYUWAf1jcZ4g3rDCsnM0lxVE8PBzJIqY2AK/AxN3Ky+0tUzWoY1lYC11wxwkX3qrOryuAzx0fJqwmPqV3CAihNJQMD7nAi3VrPuKaFsIqWRPh6s5nPz2Ce6gm4abtSLRzC288YpP+g5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uJwitS6hqyfOKEZs5MmK9PxfAJnGWLjbb3h+Uq0pkTQ=;
 b=thASK7p0e3HgXFtdtTKE6H1M1vTmhWm5nEYDD//6lx/Rk+2AfsRIE1fqbfRrGM6aPzJt5N5y4ydFEi8w+0XtzjgMjX66yTsFYGDlzmykqSgXDY5EKW6vlsI8QSOPYSrZJawZDugSuyPvethQ4cBtQc/LJEODf1fFF4Yc7tOjTSN6Wf2KhhWo1gpI83Syppo37VkevJmRnojKfYuzwCxpXSK7EGJqNhytM1xLO0LRFfx3qUYd/Hf/nRdPs1OPSJ53bsiScBJGGXu0fyYWAqF1UpoIE1F68XXvfQRkj3TWmiAOFx0OAOYeLMAT2x/0/Zl+nV05aCDPY1/bed4R0kuWvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB9516.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 16:19:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 16:19:33 +0000
Date: Wed, 16 Dec 2026 10:19:23 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Minwoo Choi <binast.c@proton.me>
Cc: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	"linux-pwm@vger.kernel.org" <linux-pwm@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	Thierry Reding <thierry.reding@gmail.com>
Subject: Re: [PATCH] pwm: imx27: Disable clocks if PWM registration fails
Message-ID: <ayK6C_--S9lmfmHW@SMW015318>
References: <N7vSC00efTO42cuCOxhJ8Org8kP55zLJW0d3uupwBeBp_mVIJ5Ag_geHxvUwcqnfEcyah_35h0j4REwR_0JbN_3bkAdInKmNwVN5g2zY98k=@proton.me>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <N7vSC00efTO42cuCOxhJ8Org8kP55zLJW0d3uupwBeBp_mVIJ5Ag_geHxvUwcqnfEcyah_35h0j4REwR_0JbN_3bkAdInKmNwVN5g2zY98k=@proton.me>
X-ClientProxiedBy: SJ0PR03CA0164.namprd03.prod.outlook.com
 (2603:10b6:a03:338::19) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB9516:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9bc46c20-a71c-41ca-8b8d-a3a9d05022c4
request-id: ba9d62ca-fbe9-4230-b640-08df5b905ecf
X-MS-Office365-Filtering-Correlation-Id: ba9d62ca-fbe9-4230-b640-08df5b905ecf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|19092799006|376014|366016|23010399003|11063799006|56012099006|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|18002099003|22082099003|10067099003;
X-Microsoft-Antispam-Message-Info: xPN46RVUc28nwMTCYab0lM/XpizjLITgu1ep06nuxSo1fGq6Bzw145zBRjZ6CFuJB/XP466cZpvo62kJLHplXOB+QaFAIrBSrJGmrnX3WQdsI0Uo5xKpDyCH7y9Y6Mpq4gTzndH2Hz3Jv5uVPwpoFTUyYX8d7V+nzFoBWlhSYtVDyBzLLTeQz8CkNsaDi+N7dihFEW5hszo3DSJrVi7d31lzFXF191Y2dQP38aoWgyKDQj+gkGZWaV/UpfPEwbhNRUsM7LBc5EK+QANoZKiLDZlgqTndvZP05hWipLIuO7thJGrRNvhdUINi5vrgt8j7nLZUcEu5Z+TNxTqoyqvOMY42FkuB9Nfld21OPKlJfNVZDoLglgsIQOhxfleb9XBxvtKmajR/2gUVBQwXIs8lbsY5eOt6uENCILK1SDEneEQgXT39nd7aNSQ0mdi1CO/G3c2h+tUKpnzrMgdzDZ/ZvDaMdZawO17dWrXhixAydIp6jg6Uo0xUYLEYN4SvaaO7Oof/nASNeWHegXSa1PMuw9f1cgAvDF+B5CSP155y6BrCFtuXzwDx+WX9qJoWDOXzLusAGYFbPwfd+DugK9IygN5pDVCxuFoeSUKAMgxPy/+3LudL+Dp0Uhq598nvbxiyK76LYtHA6Baljon2G8RrC5O0PSZximiQjm2SYw2cmdA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(366016)(23010399003)(11063799006)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(18002099003)(22082099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jjkz4uMy8DMAfGIHCXNJ+br+gPw75zBEVbogYKJ1QB0r+RpUEPi/VwcGomDP?=
 =?us-ascii?Q?teniZa9n62OOMvvrg+XZvFcSSmEUQOk8MnTKkgZZSZP+1DqeCEtBhKC25Laa?=
 =?us-ascii?Q?CXYFOUsEDnligFuoJxTLu2G2X2zurMb5vAB9OMwtl6bsqWhS+5l7EXIjR3jz?=
 =?us-ascii?Q?VTM/wD4jOvAzVeOnzNTH712EbKNRjbeFCZarPmq5kJ38Miy/fHMPXG73JAeE?=
 =?us-ascii?Q?oqh/Ppu55r3Rgeqi7sESvaTA7/WWUGW07sZ+QWPBXZ0qOBP4VB0Nj2GN4b+V?=
 =?us-ascii?Q?uTJHBfXsBp0knLwEr45U9kqrnDCdpt4tOiKFxJV6TrBHMCz4XkjFWEpf+y0+?=
 =?us-ascii?Q?aQIyYy0KMvSkZCTVEBBK+AjRhHF3+zeEHWxQTygyeDIxHOboiXpjaMTqz8zW?=
 =?us-ascii?Q?/8Jj6zFzKMgKmG5fjf1lJHETyejz7uSa4uUllWl8C1nFqwIy/hwroLYyesAv?=
 =?us-ascii?Q?hvnrCV/GGWbmF/7XZftkw/dwh+96oIRwybyH/BuWvLIDcocQwe4vgAd7SZF8?=
 =?us-ascii?Q?VwUolrQyme3ql77snTRoaiEDc//S3ll9kuZmtI9NzAIngHZU0fxSsu3Ixgp/?=
 =?us-ascii?Q?kCiITYNGXs/Bog1otLbr5lpfSpd0+sJfRyN6lVAD0ktS3/lk5eqlPHZZVDSm?=
 =?us-ascii?Q?hpeYjHwoTrjX4L7scEqUePvSLtqzLGw0HrAi5PutlegailUmX8+oD48YuRMC?=
 =?us-ascii?Q?OT4WPwjJxG/z7TQpeInje3ctZzs4GmGw2+3Ztk1K5Wl4WxL0CT+Mg9zvZ/gS?=
 =?us-ascii?Q?Hd3hcWUTg9NXL0Sg2J4KTrW1NwG2dx/K6UVzMrfd3e8QBPFCc4hUEAqxcNl+?=
 =?us-ascii?Q?1lvghS7e05McFHIbH0NeZwiQqVyz0DC4mCdvz+t2f9x6QRJtBN+8Uz+uUBYF?=
 =?us-ascii?Q?agiC4S5VymHk++/0yWhqqk6HIWodU0H7wfkmxmUAUtxSU2vr/FgPKEPUoVif?=
 =?us-ascii?Q?DPkstTQ1Pyy+zo/w0AR5kKdEkQxNs3ejK5mRrQoy5R+08I5+JE4BLCO/FrEk?=
 =?us-ascii?Q?+dl7KI2s7CY21a6cvzt58IOMatgMa6IkxHXd0/ugaTiUtXeNBotZfrI7l4/+?=
 =?us-ascii?Q?9owF40vbutvSxzD/C35S8QfMasfRqoPvtd6iqDJMx8Q47UseF+lByyY9qmBV?=
 =?us-ascii?Q?sTBLDBZPL93L2pskMWi5MQ0SBEhKg50pnj8RZhdB4MiNPifL3FHztu4tWiFl?=
 =?us-ascii?Q?SnfQu4yUjAf0EfhfJSe66pwemU+VQwCsUEu897+q+ruMK0DxlExoK66rCkaE?=
 =?us-ascii?Q?fkM8TkyyykXh6BjxuZf9yTy9f943v1VyiyJ+5wD//NyRTjguBj1McdVqPPW7?=
 =?us-ascii?Q?W7S7f3yjR6GXIkrdfnmJkBU4Qozd84RXsFi1xqb1ZFNhVRrIDH3dqSO9AHgy?=
 =?us-ascii?Q?JROlx7NiUHTI5iHr1vCjhoL7bB3GueOWDbQTTdbQAA3umz5ycuCKfkJoLhLI?=
 =?us-ascii?Q?w7oUdkE/ABTRV07mV2PtESQAthE7bCTPk+1DUcGixrVbGfAmtkqqZSAwReT0?=
 =?us-ascii?Q?CnwSnwcLYmKrRe1NkFNII5BsN6nnqAS21r1fEYDCY+Bgvz60X8f8QGx6RNjb?=
 =?us-ascii?Q?1J5TOOSqdr+zvub5mZfeZaJsvcSfvTkhMAgMPf2NV0/g8NjLnuQrJ3i5aud2?=
 =?us-ascii?Q?iYvRw7aiTc2JgayoCfno9dtetvBm5+A7gDUsWrqn+FEccNKn7DzwDisXkP29?=
 =?us-ascii?Q?qcxj3ZPumptRhs5cQQYJaZhMmJwuwcd6mrEg8CQFb5ybcz8Nz3bUgpggvaFv?=
 =?us-ascii?Q?tTUg9CUWOvBkypNR/vpEl0FU1hocKvr/NgB/t5oFo/iaE0UljpKI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba9d62ca-fbe9-4230-b640-08df5b905ecf
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:19:33.6393
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QuJ4/2DjcvrKhMEXEwSIJT9UOPW8M+1G8Ncdy329mDGCRPxjAz5zKWVJ31m+bqvjM09iSUnLHxXX+bj8uZynMXrbXnL/jnBKez8w3i7KHe4x29ed4eTOj0EplFU6mLv2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9516
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_081940_672735_8251B1B1 
X-CRM114-Status: GOOD (  21.19  )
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

On Wed, Dec 16, 2026 at 01:51:58PM +0000, Minwoo Choi wrote:
> [You don't often get email from binast.c@proton.me. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> When firmware left a PWM running, pwm_imx27_probe() keeps its clocks
> prepared and enabled. If devm_pwmchip_add() then fails, the probe
> returns without balancing those clock references. For a disabled PWM,
> the clocks were already released before registration.
>
> Disable and unprepare the clocks on registration failure only when the
> PWM enable bit caused the probe to keep them on.
>
> An x86_64 QEMU KUnit test forced registration failure with the enable
> bit set. The test clock prepare count remained one before this change
> and returned to zero after it.
>
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.

Needn't this paragraph.

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> Fixes: 2cb5cd90f4cd ("pwm: imx27: Ensure clocks being on iff the PWM is on")
>
> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---
>  drivers/pwm/pwm-imx27.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pwm/pwm-imx27.c b/drivers/pwm/pwm-imx27.c
> index 7c1ad15008d283d1e7c6d8d58489910833603301..9364f03188ee4f9d5221a3f516f7b01f819b1f36 100644
> --- a/drivers/pwm/pwm-imx27.c
> +++ b/drivers/pwm/pwm-imx27.c
> @@ -421,7 +421,11 @@ static int pwm_imx27_probe(struct platform_device *pdev)
>         if (!(pwmcr & MX3_PWMCR_EN))
>                 clk_bulk_disable_unprepare(imx->clks_cnt, imx->clks);
>
> -       return devm_pwmchip_add(&pdev->dev, chip);
> +       ret = devm_pwmchip_add(&pdev->dev, chip);
> +       if (ret && (pwmcr & MX3_PWMCR_EN))
> +               clk_bulk_disable_unprepare(imx->clks_cnt, imx->clks);
> +
> +       return ret;
>  }
>
>  static struct platform_driver imx_pwm_driver = {
>
> base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
> --
> 2.54.0 (Apple Git-157)
>
>
>

