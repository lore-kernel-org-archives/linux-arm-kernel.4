Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66782606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r067Z8l4;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mVPG30AP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GpbYpB5Mm5173luh84x40QngSk12YG54JCBxDyOnk4o=; b=r067Z8l4XGc8b8h/SvNd3rk4wg
	2fakfttRIxH8wDr+9mwLegO4z5TZFX735ajBxUsw4/AtagRfPaajKlCVCwNZKIRRgUEGv7AyHVdVO
	FVmy7vUXtDS/gk2bptYVptGkcGzDEc1ArvWcxxsmlCsqRHU+Un4ADW0/P2GTL7LcNiUx4FadOvsu5
	zJV2HIP3wsYp11E8Mo2Gj3Fhd7mljdys4NfdjRkJood/eHgqp6YP8z5YuBF+lnH8V38Y460dGLmNj
	mqQUVDczV/XGOwAQ9QR5h7ZmCGsZDqsBSui73wvOgKr/5M81er4K43iTmuB6I8ANDIn3rRDKkeHpB
	Jt3FSzPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYt1-00000001HGw-4AXC;
	Fri, 04 Dec 2026 19:24:03 +0000
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYss-00000001HDd-48n7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:24:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vlyk/m5pNSM3g5PgvMoh+Tmc0FYGC4m+nCEGTzZKTScFZQp189XJB1a2biqqU8+MKc1W05w0csUAwn1Ghgs1wjVigUxQZNLB07gP9RcTqe2r39fGP0uAqOxTvHXJsWxpMDpUmcRIAdnOZbFyeBK0fz06jN6LqoDi7oz8K7nxPl+ia4X8B/+rSg6VRWXKGkIOzN7BUeP/8vfHZkj4xPAZCiydiyyiMRD1DG/w/EyyzImwA0rIn7OXqudZwpFApVVzeD/xVaBi3wQcY5+GpcUxa0pw8FJz4mNTlKEf/iFYM+QNkGPFDcC1qGEhnM0pCZDoNluJy1uCHU2ggLiIUru5lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GpbYpB5Mm5173luh84x40QngSk12YG54JCBxDyOnk4o=;
 b=AR4L2xV4FnOU+XoMpCkFlufl9uIi0HuuwzaPENRXBKz98OuZb0xDlHpc6VejQVxxwLmwc6Lb5kN2ooyRN9x4Ix0GS6Q+qDqDAqyUDm0LkhvYp/aqHP33dy2nwKzP3SB3KBoJeYdd5P9VPV7kEE4pSexmHuqbYY1WN2uVapVN81oy2h5UUwO8H+MlHWt2pYB59o/H4j9ugOB595SqkCNC56D32ypxR3bWQQcr/0Q20Yna/APFbMJzjng/59/N6CXcT9O6i219IhD6g3+7lEVUCGJa6Gc3s8eyMm20DK8yBJ4LebjiOkDZyqiBHuvLurnkQ30axLo+FcF1EkfFMW/C0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GpbYpB5Mm5173luh84x40QngSk12YG54JCBxDyOnk4o=;
 b=mVPG30APlgcTSFYMeRFGniq7pUBnjMHTT6D5VYHwToHbmWrIutivSxJZBu8mw+7OzKZlc2NAZYteblyuGduZHGTXwl7s9vBDr0gcAWmuB+e6UGIsyot3J7ZGiTl8vkt7vUrNfcBkDT+BEHxQmp/amXcUPTf/1eLBfbUfQ5OO+zdt5XKARbNnFXj3YGfbWyJ1X2k5blfBzRhrTbQmRnfdATFpuLAcUjumJx5FDe7A1TOJiQODk6nsVK5C/r6U1E8vd0LH17L8+IrZ8HNeMfUQDxEcbbuKGdP0lK6hONVh2Kt8+ftU/o1BFooV789RcKVgLn6UUsJn1yraAyXA8N/ZKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBAPR04MB7256.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 4 Dec 2026
 19:23:49 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 19:23:48 +0000
Date: Fri, 4 Dec 2026 13:23:39 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <Jelly.Jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 07/10] dmaengine: arm-dma350: Track descriptor byte
 lengths explicitly
Message-ID: <axMTOxEhAHESlVKu@SMW015318>
References: <20261117094335.1393735-1-Jelly.Jia@cixtech.com>
 <20261117094335.1393735-8-Jelly.Jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117094335.1393735-8-Jelly.Jia@cixtech.com>
X-ClientProxiedBy: CPBP307CA0020.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::6)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBAPR04MB7256:EE_
X-MS-PublicTrafficType: Email
client-request-id: b3da4464-b86e-4334-bd74-e352abc48e70
request-id: 48050729-b7e6-4297-320e-08df523c1f07
X-MS-Office365-Filtering-Correlation-Id: 48050729-b7e6-4297-320e-08df523c1f07
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|366016|1800799024|7416014|376014|23010399003|4143699003|22082099003|18002099003|3023799007|11063799006|261026130827099003|261022113327099003|261026121527099003|10067099003|56012099006|261028144727099003|261026140227099003|261021121427099003|261022115727099003|261102123227099003|261022075727099003|261021135927099003|261009223027099003|261026135527099003|261021133027099003|261021130227099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: weX+wy1Lh72FZuxDWeyBMqr7wlOK84jD8zz3uIdsRrYDPI98mkmuYy+bNmT93C62vW9o303wCTG201lNjczXXJjH/eXpqIaG1myNOQlkhcvE3nJu9/A7T73DZBJB+pm8OLIweBdNg9rs2JW/doPIH6uMiHkEgxA7ozfafrkeLQ/uOC3WIXbFHN3zm0Cb7HfRE3CghrldnATu/6a9/dYA/xhriivdiO1JQNfzWcOp2BJi/MTI98wSkVw86jAZiHVJmUjbUa1kJr2FWp8jjE36mtevOP9ImbzTXunc5/5A1dqeIXHWwrsr/8EJmskazpJnOwoNTfyO5iI2oOMlpMojq7revcXCAhIJfKckZU26T3qiHgREJ5RY+F8l6FoOtwDlkzx6iydaLUmD1EcZbi80sUEvMsWSu8ujqokx52vGdSZzLUCx7JK+sFknfVu3LckyyIQWti39XeEXLozn7wdTZS4AFEsCfkPiIRJjhd2IqIh3eJnKt/NLKtaKKKz942CUVp1xYKIUBU6cu/Fb1M8a/+CRh5Qub70hr0HLw+iaC0xoGKKlG5jQJfVcUd3vHTTR4Vs7NKLEUGZdOpXknT0RDF3NvtODTViBXBWvAAhPFJgJNIfSk+XBU5KBsnjpO29/WGDM/x/DVb9gII0MZ+4UsLdJQgIWApujjz4OiF3G5TI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(1800799024)(7416014)(376014)(23010399003)(4143699003)(22082099003)(18002099003)(3023799007)(11063799006)(261026130827099003)(261022113327099003)(261026121527099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021121427099003)(261022115727099003)(261102123227099003)(261022075727099003)(261021135927099003)(261009223027099003)(261026135527099003)(261021133027099003)(261021130227099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4mDWpGwfMXn09ggu1ihGqUyz9zzOeoASO+6v3Rea1YcVis4hSFjut5yVcS9t?=
 =?us-ascii?Q?OrfELHBKhi1Z/xajeJioCJeLvf2dnBQfL7LgraQMAVs4is2u7jHOOcxTG7/M?=
 =?us-ascii?Q?7eM73KhKUFNh2aQlxJidXRvv+Ma2zIEggRGlxerJ6ZditEBddSZ9ZpsKcG/K?=
 =?us-ascii?Q?s1wbI6Lwnrhmrb5reAVsh8qSHjNv+l8pIesEoBfIM196oeBnH7oLn22UfNLB?=
 =?us-ascii?Q?4R3+tuqmo0H8OebzbGWliETwbdaaU+RVskW5aEl4feMyGREcM7Vy92An7cVt?=
 =?us-ascii?Q?8BlC8Ch9YIaywrG4B/R7QO6bUWGP6RA0vg/eGTRwphsh2iaTf5x4QpkmQHAo?=
 =?us-ascii?Q?OzOS+lxFT0I364aINEbogsIFI/TUbxFDA/y0e24avARDEo02IGEd/+V8HZeM?=
 =?us-ascii?Q?nxDccqA6nlZKL1mkugmyiT0HFDU6VbiUgF4I511lOgshmPCbjDeLdZREswqE?=
 =?us-ascii?Q?Qj0JxduWkn2+IgehYgyVxKGsIDxAHSAIQ8aNH/hYVOBkE2XJ5Y1oyI4SJuKZ?=
 =?us-ascii?Q?23318Y9V55uOEZBgsdwWelWslxB8FrEOdaHTc6a00UZ8jUv9aQ2181N7FTJV?=
 =?us-ascii?Q?jvNmClwPK+dHdhLw63OU9FOacZA2uCpFjKD+/lZu7OJhLex9QRagQUp9Uyy5?=
 =?us-ascii?Q?uVlvC+6KlZGORWziMqxZSWYYLWI3Hza4LL7s74LoiV5go+jdnauDb+0u6cWm?=
 =?us-ascii?Q?Oluj5xiZcphSxN4JAoj8DEeItnBtoMRqM3LkQNQPTZz99MwJs653Fv4wb8xp?=
 =?us-ascii?Q?2uMRYwEfBnQwloHQTJfERHDodJ3rvycz8xGVJspUct8Gihudqz8DwOpXKfDZ?=
 =?us-ascii?Q?UNbXD7E+aYJHRNXHoX7GkmrBVEN5Y1+5DBrRk3f1rW1SyGqYBMvqPMZkPs37?=
 =?us-ascii?Q?MBvdaUHbHgf2XEY2MoJAlt5+bMm7OPxAcgknLbzLVnPxQIm+SSatSVo+zDb3?=
 =?us-ascii?Q?dojwpYkB0ZCPyEriYum0p3TiJ4tL1es1pkyUHdtQdPrcq/lOXAi5t6N9B5sR?=
 =?us-ascii?Q?EFjwXqs11Sk4OS6V+R0Brg/o8ERZW6x3FIl1OzyVTB/6uaNKpx86Svu2qf5Z?=
 =?us-ascii?Q?E+uE1+U6mNRbySz+NTy3OQuK4nvWI2/6XIUpKPtk3yqC6vob98QsrClOBX9E?=
 =?us-ascii?Q?7E4qBA3wkzqZUkFtw0VsrE5X0m8p5GMMjhtNOAlmb2ucGLMeHFzCr4PCz2Qz?=
 =?us-ascii?Q?fjKAbLgRtEsVNqcopdf9GN0nS6qqFuGgF0lWDtbcIQt0/Zj3vniaac/GzugJ?=
 =?us-ascii?Q?uNtJjvOr+xFSLwkt8wCvSh6XgC3p4QHQapPEAHtr8T6xMFv0evtKGwL85Bln?=
 =?us-ascii?Q?7wponCSM2Pm2MHdH9abINbQzi/C4G1BPzKD5gjJZWof/o07Quu3o3kMmab++?=
 =?us-ascii?Q?VffihEIK3cWD2uDwirq6cihrCEAZdrSpIrZowwUI2yhFXcv/DxuDRW/v/ElG?=
 =?us-ascii?Q?mE1gFrvoWs0DGkC020Nj9YSbZ4d4xJylpvqj+W9sDNug+uo9Uno20JuAPDEm?=
 =?us-ascii?Q?Y5kMKcvSUko/Ei0T1zdcE7kdH/j12gjN40C4IOsWLDgWGmlhm4cA6O4mxNY5?=
 =?us-ascii?Q?Qxo3emmK0nWnAf6+PIwhoN67K+JDOh4XKCDPeKAxylVhatCxsocV1Dphoq2N?=
 =?us-ascii?Q?5wQoRDmKu68vO+fkFf33dM8d153tOW7ImC4eSEjnW4GeDgnhBr/BtHJfsCuV?=
 =?us-ascii?Q?xKmGC4jxIFcku0tr9VPMPDNTcAGuOXfAsIPTnmaIweyFipx+C+6aLcX0pnp8?=
 =?us-ascii?Q?v0AvkL/WrDSksGrL5Mp4D13P/VjjMdOyBSAJD9VO4oBeh7lZ+KaN?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48050729-b7e6-4297-320e-08df523c1f07
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:23:48.4643
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yclIhJkW04mj3yp240qJS2Hqsl84vRMtGqemrzcXZ5mHCEjKtinQXWBEEZI1Dv0YcXnL6If34/+PDffMIu/UxW+N+EK6lciHI30i1RjfKrow78Zpa/NOdwvqdPS/zhFb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7256
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_112357_847838_2BCAE9BB 
X-CRM114-Status: GOOD (  16.11  )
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

On Tue, Nov 17, 2026 at 05:43:32PM +0800, Jelly Jia wrote:
> Keep the total transfer length in the descriptor instead of deriving it
> from memcpy/memset-specific size fields. This allows the queued-status and
> start paths to report the total length for linked peripheral work.
>
> Use local size fields when constructing existing memcpy/memset commands.
> Keep these CPU-consumed command words and their MMIO loader in CPU byte
> order; little-endian pool storage is introduced with peripheral support.
>
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/arm-dma350.c | 27 ++++++++++++++++-----------
>  1 file changed, 16 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index bf87460c1c20..465a8b9b722a 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -178,8 +178,7 @@ enum ch_cfg_memattr {
>  struct d350_desc {
>  	struct virt_dma_desc vd;
>  	u32 command[16];
> -	u16 xsize;
> -	u16 xsizehi;
> +	size_t bytes;
>  	u8 tsz;
>  };
>
> @@ -224,15 +223,18 @@ static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
>  {
>  	struct d350_chan *dch = to_d350_chan(chan);
>  	struct d350_desc *desc;
> +	u16 xsize;
> +	u16 xsizehi;
>  	u32 *cmd;
>
>  	desc = kzalloc_obj(*desc, GFP_NOWAIT);
>  	if (!desc)
>  		return NULL;
>
> +	desc->bytes = len;
>  	desc->tsz = __ffs(len | dest | src | (1 << dch->tsz));
> -	desc->xsize = lower_16_bits(len >> desc->tsz);
> -	desc->xsizehi = upper_16_bits(len >> desc->tsz);
> +	xsize = lower_16_bits(len >> desc->tsz);
> +	xsizehi = upper_16_bits(len >> desc->tsz);
>
>  	cmd = desc->command;
>  	cmd[0] = LINK_CTRL | LINK_SRCADDR | LINK_SRCADDRHI | LINK_DESADDR |
> @@ -247,8 +249,8 @@ static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
>  	cmd[3] = upper_32_bits(src);
>  	cmd[4] = lower_32_bits(dest);
>  	cmd[5] = upper_32_bits(dest);
> -	cmd[6] = FIELD_PREP(CH_XY_SRC, desc->xsize) | FIELD_PREP(CH_XY_DES, desc->xsize);
> -	cmd[7] = FIELD_PREP(CH_XY_SRC, desc->xsizehi) | FIELD_PREP(CH_XY_DES, desc->xsizehi);
> +	cmd[6] = FIELD_PREP(CH_XY_SRC, xsize) | FIELD_PREP(CH_XY_DES, xsize);
> +	cmd[7] = FIELD_PREP(CH_XY_SRC, xsizehi) | FIELD_PREP(CH_XY_DES, xsizehi);
>  	cmd[8] = dch->coherent ? TRANSCFG_WB : TRANSCFG_NC;
>  	cmd[9] = dch->coherent ? TRANSCFG_WB : TRANSCFG_NC;
>  	cmd[10] = FIELD_PREP(CH_XY_SRC, 1) | FIELD_PREP(CH_XY_DES, 1);
> @@ -262,15 +264,18 @@ static struct dma_async_tx_descriptor *d350_prep_memset(struct dma_chan *chan,
>  {
>  	struct d350_chan *dch = to_d350_chan(chan);
>  	struct d350_desc *desc;
> +	u16 xsize;
> +	u16 xsizehi;
>  	u32 *cmd;
>
>  	desc = kzalloc_obj(*desc, GFP_NOWAIT);
>  	if (!desc)
>  		return NULL;
>
> +	desc->bytes = len;
>  	desc->tsz = __ffs(len | dest | (1 << dch->tsz));
> -	desc->xsize = lower_16_bits(len >> desc->tsz);
> -	desc->xsizehi = upper_16_bits(len >> desc->tsz);
> +	xsize = lower_16_bits(len >> desc->tsz);
> +	xsizehi = upper_16_bits(len >> desc->tsz);
>
>  	cmd = desc->command;
>  	cmd[0] = LINK_CTRL | LINK_DESADDR | LINK_DESADDRHI |
> @@ -283,8 +288,8 @@ static struct dma_async_tx_descriptor *d350_prep_memset(struct dma_chan *chan,
>
>  	cmd[2] = lower_32_bits(dest);
>  	cmd[3] = upper_32_bits(dest);
> -	cmd[4] = FIELD_PREP(CH_XY_DES, desc->xsize);
> -	cmd[5] = FIELD_PREP(CH_XY_DES, desc->xsizehi);
> +	cmd[4] = FIELD_PREP(CH_XY_DES, xsize);
> +	cmd[5] = FIELD_PREP(CH_XY_DES, xsizehi);
>  	cmd[6] = dch->coherent ? TRANSCFG_WB : TRANSCFG_NC;
>  	cmd[7] = FIELD_PREP(CH_XY_DES, 1);
>  	cmd[8] = (u8)value * 0x01010101;
> @@ -387,7 +392,7 @@ static void d350_synchronize(struct dma_chan *chan)
>
>  static u32 d350_desc_bytes(struct d350_desc *desc)
>  {
> -	return ((u32)desc->xsizehi << 16 | desc->xsize) << desc->tsz;
> +	return desc->bytes;
>  }
>
>  static struct virt_dma_desc *d350_find_queued_desc(struct d350_chan *dch,
> --
> 2.54.0
>

