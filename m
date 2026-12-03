Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81196606A680
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ewqufWqS;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GaW8yz1E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yOxnKgJa90NFOxYQf3ulZyh8LpEZVaiI2WxDAeslANQ=; b=ewqufWqSKMUWYCUynN7Mmwl8zA
	OT1TbvL1lzDMce5EtZ3Ua81qtNm6NrE0ijqObo32IhUbk2dQ7uNlWIrIKAbyR0SxqfpYe//qynfKk
	bYV2TyFsmAz2YLMvALdcD5HR5D1hNANJ3wnZ55g0i+8y1hGj81ziEy2Vm1GupxbqhtP2cQOcVTBIz
	LF059sNsa77X2LkJNzS7/APy49J0YjxjfgDsoit6RmhXlMeuECkfVcOdukRtQbBPK6Iy4REcp4wNn
	kiIVfmGRKaah7c/j6aek42LqQzBSHQyTbgD7w25r82P/vqXnCnJxLsdfVdZkVNg1GCJqyaV9oitdH
	qB1ycOXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx3h-0000000DIam-1vv8;
	Thu, 03 Dec 2026 03:00:33 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx3a-0000000DIaC-1GC8;
	Thu, 03 Dec 2026 03:00:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xDPDJyOYY1aOac9gqSns8JKTPzWASTJyshuN7NzT6P8VEuLSdrXVJf8fBWb+Sg1wVqCP6J/bfMDPL/Bb8Ezkt2KMOMKSmLCebW0xKWGry6/F/8QLVhu+pdWlghWWUa1iZ12DBlqLPQXY27qW4AT4ROMtGY8clioVoTQAPAqeZzL7/t+qvWmN8pX3Qvk+VWlJSO9tN93z6t+PhZ2mK1rxjOMQv9+d9qpXsONPXgpRW/wIo4TMQ1wL2wAi2oNfsbbbFqzTAfvjjfliCGTmwJPN4l3L6xz1ldjVSctkhY4F4vee9SgWubH/8JK5IEohiQ19nMoJ+NtihVHzPUYA1MwHeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yOxnKgJa90NFOxYQf3ulZyh8LpEZVaiI2WxDAeslANQ=;
 b=svnJF1RKsGA6XDdSkhsBC+XtcEoD4MKGB47zUG0XEJgU+AWna80bu95lf09UaGiFapOukakZAg2e3Wis0huMgu3mmXnnXjCz7UtvVnOx1G6L4dXdm/Hp4G+w+9/9B99I/rmDbVcTQcaF3/3rBiu8WKkihyjf+4saXPIc/9YLZCq75BBxLLnA4fPUDbBvqykUtQ5ipqVQ5RCfgau2XLTEVcsN2nqR56QEVUUckQWlCFhYakQBrgDLVTTyx/e0DOpqs+SyAeFLm5H32/HK6T4dYYWAynKHrZDfFJjgcfeYU5niIYK2m/up6j9SrdhCdobrEBrkhYetPytD+z+yQohzlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yOxnKgJa90NFOxYQf3ulZyh8LpEZVaiI2WxDAeslANQ=;
 b=GaW8yz1Ew32XSMv98AEmsQHX2wrQYN/44i2xRcjYfCLyFMYqVNPn39wkZ8OaGXgbmGeCWsg7LJzK0n+LQ/S9kD3ijKqkTKX8rru4qg2Xubzec6XfWvsvW6N4WTn2O/jxIWf472WJJQhOwQ+MR2KZdBfl8K5AvCIVcZpayf0CejKc0qjWZ/856x383fPtBuCz/S+GUjisV3y6O87h8SDYytaoAxmFWjnxPxI9HznPiovll9gjQyb1VPVRxK9+q0wxB34DLaB014RuzRS+8HtyyL4reunjJ2kxwb092ZQAHDSAXhxHo7N4AZnUdBsS0jeRAEbUI/IBoRp3Eg4RUdUatA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI3PR04MB12659.eurprd04.prod.outlook.com (2603:10a6:290:80::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 03:00:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:00:21 +0000
Date: Wed, 2 Dec 2026 21:00:08 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 09/28] dmaengine: bcm2835: move CB final extra info
 generation into function
Message-ID: <axDZEUySR9TxuAcJ@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-10-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-10-andrea.porta@suse.com>
X-ClientProxiedBy: PH8PR07CA0020.namprd07.prod.outlook.com
 (2603:10b6:510:2cd::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI3PR04MB12659:EE_
X-MS-Office365-Filtering-Correlation-Id: 066f6c3b-bca1-44f1-af40-08df50e991df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|7416014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: LsXFdopxUkMMaJMKZpgIMuhZuTTq1qhPj3G71PoXA70RJelJQKm1VpmtOJ0gLxDk1xHrsEdDCMA4CR7abmG5q8X8R3jeF0CDVk6eyO6pxnEq7l6riBblCcaCm3/rpDiJZmADzD/qP2N1P2b+psuywJfNvZzt6r2PGyDYdV2rnxxfzdRk6vMl5VE5dHWlc2n5gpdk4FPP/yooSML0R4iIR4BrNqeRjGUtMPlIngSXnufaDQyAGErXjz4NU6h5+Kf7IEkTjQS0oVFjzKh50r4FJsg2AiH/vD87FpmH4Rd1rrurpJMIponr0GeAA677oBBnxD18iMW4wDMZ1k82md8By7lgm1PM3H7Po8JU5d8SY/+iYmbJy731hXJTsxaVLFyXdWm41um1sXRmmcsykqI3aGZjLakAQsjoyTw55Id/Q5i2pn1alhvp4aXz7PAwVuW9b+uxhUTew6JHXiBlhttCbV5/50wYk0Ccoo+oyEV8fiyujhtVWrQ3SPXRDOh4EOhR0KTbsKsBtwcclgqrFUNiFoCt+ubqu3ZThq8BpZSYOecDw3ciINPLyR9t4vJ7TckhjG4ocVL3+szkbUPa71FGLkLnyDam7WWDDykAQ2jk4/ug81RCNMxBY2ndEY4W4OBOOPnF/5khYYU0c0UQ0rS4/47Fr2oFB6vFjPdIPJwDnrc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?D4E/gFokUezFATcbESiMlpqGLokgup5ZaMisxpY9IGdLtXnc3QRuJns9QnBV?=
 =?us-ascii?Q?Yeutf5w8cwdWPag5IpodBKWgtGztf4IBMU+MoXVzexkaH9aXbXgF3kbpRrgm?=
 =?us-ascii?Q?BI9w5TxrNkBi06n70E8zXkWdMr63bcwUCw4A31vxQS1Re18+PdDIw4LyMdpU?=
 =?us-ascii?Q?Uih5MgyG9pSh0jcoapp8ncXUhGGsiClhCO6tg6pWr/Dw+nw+Hc7rS4bp6tX6?=
 =?us-ascii?Q?rqUGJYwGCGF26uJrrx2iY2e8E+uEZwCVbq16Q2SDGnRB+qdQWj/8hsBSeXSw?=
 =?us-ascii?Q?S39lEP5DeII6geDp14ifFeLRxDrgJx6FX5diSmeIEWksz7zRqZMeiNWamw0H?=
 =?us-ascii?Q?xQpqAirWnZjby9G7ughxR5V/BA8zsCscavOYaaysDNmYM7HxjBoPuYCS+XC9?=
 =?us-ascii?Q?ape6ws9walpnl43tJ6f9LS5n8LGvcS2vgNV2uaYLrGsncmVDL8g3JjqfX9gh?=
 =?us-ascii?Q?1mFjlv+HLuGFW3HsLjeQVpcEo+HF3vyv4Bpz+k65IrmqjF7xU06cXNrcr4Hi?=
 =?us-ascii?Q?iWUCcHLLLVAFirAHo9GVnhbJoFKT1Ifo3N72CVuAyMJF7CMtwqZD0EANK7S/?=
 =?us-ascii?Q?f8fEU73x409pVDAMSeJfxmCOEIdl1SRv3MrDqIH1QcFBM8YXfmPpGl4wY0/c?=
 =?us-ascii?Q?iUXWUKEPwHP5P4OFR29NkiJRU0Dr14AX1cZCSxMBGpLUrglsK+RNbz/ATtgz?=
 =?us-ascii?Q?YVSM3DHo8gMtLJPD2A640qxKCf/jcE/6e+lw+Pc2DBkVFQLZl8ORdGKxO4vv?=
 =?us-ascii?Q?xEbiB/w/ZBvgJKLWOj0a9XXL0mqfoeiBSF+9VvOL2J74irC4qhiXr0fFetmO?=
 =?us-ascii?Q?CansF8ASTgdovFAtAistZLII6s25SCFRK7Je6WTTgiGVm3qEmxPZ9jDuvGmS?=
 =?us-ascii?Q?Q1O5FDmathhhDxWServ3BvKojNsO4thMTpHJ5V0jXMK1UEZlVaxSVPnWCq1o?=
 =?us-ascii?Q?ww1dj5pxs67oUT/e0XcWxDiTKwnKlqf9efPYzKUzik2kw5K5G/CrWJX45qOM?=
 =?us-ascii?Q?pcWGP6kET6QyVaHOxUyAyJwUSYXrC3UyPkPJGmgRAXTmRMuuY5ygNZnqOTtq?=
 =?us-ascii?Q?QB7GXQ7utgzLinJ5vXMmA+TVifjLS7gELushsbzrWH/I468ofUOdwsDpFBqB?=
 =?us-ascii?Q?Pxtd70mPq86xzbbddDP1+lvd6xNGhE0lwiCrfNKnzrN6PsRg8pyAY+81RhgE?=
 =?us-ascii?Q?xjFszYPQU0jjjXX2N4fWUMUUpQo7PTPLWWfUJRqm95Mq8kbs/2vWhbmnuVlG?=
 =?us-ascii?Q?CuN/iF/bc6H2CTB3io6QyGUX91G6Vui1+ch9phjqt5wt++3fdesUI0XGMy3a?=
 =?us-ascii?Q?eAGtA2NQJDtwvE+xJskjDZDriEvX99RagPCGgEJHqklgnDLCF72DEucmnnaq?=
 =?us-ascii?Q?Xf8tNXISN5ZmNEUvKZaXE3pyG83zSOh2hgkIDIRnQI98MwJlXA6Cmkb+IrBC?=
 =?us-ascii?Q?MQXQnobEU2O1/IZQDbKmu+J6Ug6Zrr+V1rOnyc6sPtoLUzl/PwjmPTPQxfTN?=
 =?us-ascii?Q?eVeoXFQzrT2t7RCMa+zON9saEutHkRhh1/Hf1EXFa2QkhDjFKUQL7Hsju0cW?=
 =?us-ascii?Q?1MckgNEmIyGhrCX4YbhILE2wh6wFM0Et/jx9mP+1CNZeZDoXupZfsR3Y6Cgs?=
 =?us-ascii?Q?w4wVTAzS3uwo0nQyDW2UHoJ1IqsvaQYAgzMXG6ckFr7aJfw2OMsHn6Ry6bU8?=
 =?us-ascii?Q?EVUjJJ1SvLnb3giAzBw7t1Xea71O1hCp3rB+Db//Lm0affne97q/tSkiqRaG?=
 =?us-ascii?Q?2Wpht6xCulI1aGJlaIcisMJ2OOBhDdRxqFzmwScbcd5bERf7b6lQ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 066f6c3b-bca1-44f1-af40-08df50e991df
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:00:21.6909
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TKjbLRc6q4EESZSUY6dD+tWOnggOe9wtw6R5ZPdpzN16fxFXROKVzqyb5kY0SKGkuAilsQZb1Okcq2eci51SMg5OGaC8XA6NhmcNYkuUPWV3gmH2hli3Q8bxN8efuHGX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR04MB12659
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_190029_900391_070A4224 
X-CRM114-Status: GOOD (  19.46  )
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

On Fri, Nov 27, 2026 at 01:21:59PM +0100, Andrea della Porta wrote:
> Similar to the info generation, generate the final extra info with a
> separate function. This is necessary to introduce other platforms
> with different info bits.
>
> Signed-off-by: Stefan Wahren <stefan.wahren@i2se.com>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/bcm2835-dma.c | 32 ++++++++++++++++++++++++++------
>  1 file changed, 26 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index eb306397b0fa..0ba23ec6b6fd 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -255,6 +255,26 @@ static u32 bcm2835_dma_prepare_cb_info(struct bcm2835_chan *c,
>  	return result;
>  }
>
> +static u32 bcm2835_dma_prepare_cb_extra(struct bcm2835_chan *c,
> +					enum dma_transfer_direction direction,
> +					bool cyclic, bool final,
> +					unsigned long flags)
> +{
> +	u32 result = 0;
> +
> +	if (cyclic) {
> +		if (flags & DMA_PREP_INTERRUPT)
> +			result |= BCM2835_DMA_INT_EN;
> +	} else {
> +		if (!final)
> +			return 0;
> +
> +		result |= BCM2835_DMA_INT_EN;
> +	}
> +
> +	return result;
> +}
> +
>  static void bcm2835_dma_free_cb_chain(struct bcm2835_desc *desc)
>  {
>  	size_t i;
> @@ -659,7 +679,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
>  	struct bcm2835_desc *d;
>  	u32 info = bcm2835_dma_prepare_cb_info(c, DMA_MEM_TO_MEM, false);
> -	u32 extra = BCM2835_DMA_INT_EN;
> +	u32 extra = bcm2835_dma_prepare_cb_extra(c, DMA_MEM_TO_MEM, false,
> +						 true, 0);
>  	size_t max_len = bcm2835_dma_max_frame_length(c);
>  	size_t frames;
>
> @@ -690,7 +711,7 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
>  	struct bcm2835_desc *d;
>  	dma_addr_t src = 0, dst = 0;
>  	u32 info = bcm2835_dma_prepare_cb_info(c, direction, false);
> -	u32 extra = BCM2835_DMA_INT_EN;
> +	u32 extra = bcm2835_dma_prepare_cb_extra(c, direction, false, true, 0);
>  	size_t frames;
>
>  	if (!is_slave_direction(direction)) {
> @@ -738,7 +759,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
>  	dma_addr_t src, dst;
>  	u32 info = bcm2835_dma_prepare_cb_info(c, direction,
>  					       buf_addr == od->zero_page);
> -	u32 extra = 0;
> +	u32 extra = bcm2835_dma_prepare_cb_extra(c, direction, true, true,
> +						 flags);
>  	size_t max_len = bcm2835_dma_max_frame_length(c);
>  	size_t frames;
>
> @@ -754,9 +776,7 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
>  		return NULL;
>  	}
>
> -	if (flags & DMA_PREP_INTERRUPT)
> -		extra |= BCM2835_DMA_INT_EN;
> -	else
> +	if (!(flags & DMA_PREP_INTERRUPT))
>  		period_len = buf_len;
>
>  	/*
> --
> 2.51.0
>

