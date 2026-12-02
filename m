Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF46C606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 22:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r6lnwcyU;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KZVzMSuN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3z6TYgfFPqCF4pf+VcAge0gHqzLjSYf9/AevcseVr3A=; b=r6lnwcyUDF9gvY0ygr2cQegc/s
	26VzDKgq5atJnwUTutsyxwmOCamYF3d3JyuEiNOlMFFtZdYMPrwArPbK//pWSsfots7oswbeLb4CW
	yi4+EAY1gRw1mfD2nZeks0lSXCDg2M649p5DWCQYzA14tbOMBjm9i1SV0u0axdTvKGnDBn1CldPGl
	GWhEsWrYzOAmXHVSBqmHbuLCj2HkSRYVDellw40sDkIhT/6mKi3dWDy0bLr5JNJgdgHLck5AVaKIu
	UTmV6XHDsB/sEo7t7HofRnMrGLeX87QpgM4Kjc/GMt0o26ah4nJJJ5LBzhrWEKnSb6pVghI6WJAvW
	vGsflUHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtDN-0000000CxQ4-09Oc;
	Wed, 02 Dec 2026 22:54:17 +0000
Received: from mail-francecentralazon11013045.outbound.protection.outlook.com ([40.107.162.45] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtDJ-0000000CxPM-2w8D;
	Wed, 02 Dec 2026 22:54:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NR28/pJ6R0y0Qy7CQEbNCr0jLIu/7XUAIE6AipIDPAdHdGClmrlah/yYA0hFM1N9OMZaaHN3rHfDhedaLdi42i6BYzlmb/VeFDKdCLxXlmst7GBRmfVQWakToGnIlIFOQoMtKcWFcxb+p1Y+MF+SCZFilSfs6XJRiNQyjg6AXWgyFYfMsHLMAFZLki7x9v94mW5W3Lr9AzLcUHCnhTf7VnesRaVmhE5Mxzf2q2trI7QFBN/6P8GGPdl7k5o5IAAcovnK9YKhXvyi+YwRWeMjwHKVf4wTJqtdLbY/HCd5hfcCFjvc7qI7/A246uulTD1A9rQ5KFX0ojjigEdnW9Dzfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3z6TYgfFPqCF4pf+VcAge0gHqzLjSYf9/AevcseVr3A=;
 b=pwg4hKrfl4a5nquDHoLhHtO7wMCU2TevsWwLd8kn1fUc10bMvUlRnskW5vnH4B1SnOzin3VsoClifwYNjfE4N699gFWC1YOKs7/rv5M6QnPsQIsJknn2eqAu3dXfVciOSlBmb9XAJkj94OK7Rrt7G75UgRXvVPxlNfDlmaFOOz1Al68R9LMMmQfFc4trbuu0aLR1E7fU5j24OracengBZupko9uuuQknKDVbafmk+cLjZSuHeIwPwaw6EjOYixDBmRU92upvaec0m59uGGHJpu66esrO5qO5y6E12MtchBro+KKrmv7kEDphJWVu6a87Hzc9nDI+gmGJ8AhtJAjvtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3z6TYgfFPqCF4pf+VcAge0gHqzLjSYf9/AevcseVr3A=;
 b=KZVzMSuNlIfCY9g13OzgLxPz0Y1zKNk71wPtQ/SuPGGfgdlOoFfHNfQS53vIKrIaydJeNEcBslZ5LaksSj3L1hsq0fE68sKusIubLmh4gaYzsvwec3la9dnSG1I2xun1uCyWzsBCeYZ2lhDw+Y+dw+G4fS0nAxEhZ6Xyq/4d8kBilStUpZf7ihtqLfZxkJDn40R6NUnBq2E6Fae+89f7D7vT7mBAGsZVZEbNvC7BN03xY3Mv3DGhajWtZY4TUKaV9T05W2IUvmGq0tzSvt/rZX5HQ9PNit6pXLT60ZUUjdQGB/Lg7o8dFdskycH44PBtdUmTg5SmBxLvkBP7YP9mRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI2PR04MB10595.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec
 2026 22:54:07 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:54:07 +0000
Date: Wed, 2 Dec 2026 16:53:58 -0600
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
Subject: Re: [PATCH v4 04/28] dmaengine: bcm2835: Add NO_WAIT_RESP,
 DMA_WIDE_SOURCE and DMA_WIDE_DEST flag
Message-ID: <axChhqXuweWTVyNN@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-5-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-5-andrea.porta@suse.com>
X-ClientProxiedBy: CPBP307CA0015.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::9)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI2PR04MB10595:EE_
X-MS-PublicTrafficType: Email
client-request-id: 97ee8ea0-f5ae-4764-ab89-337de8966c59
request-id: 9f06b5bf-9d08-4634-34a4-08df50c72baa
X-MS-Office365-Filtering-Correlation-Id: 9f06b5bf-9d08-4634-34a4-08df50c72baa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|23010399003|1800799024|376014|7416014|366016|261026135527099003|261026121527099003|261026130827099003|261026140227099003|261102123227099003|261028144727099003|261022115727099003|261022075727099003|261022105027099003|261021121427099003|261021130227099003|261021133027099003|261021135927099003|261022113327099003|261021123027099003|11063799006|4143699003|56012099006|10067099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: ZS+4PeXWykrLiWqltCkTjJ71y2MlJQjJ9+lAeN+tc8ngyt7/1XNmCBOgrEaqAy1z+K1gKs1fs0Gwm1hW03a5K2p/lFHmPPK0zcQnBrLVHuUSJCZJHxaTbZFQlcpyFlcJgeeb5v8bioWD7oRxdAOlzjb9GGI4AH9KoW8aN2Y1r5xjaDmWPpBfgNQIzMHUHKBKypA4MwoB1aFuAq1bWVvOLOsi3cXkKiiY82viyF8cKaMxZX5tLqtTiOBboWLpCBeebA0kwEPMsgc+7VncdzplgBXGpjxHMMAOmEBsFBcqG7H0xEzmdyv6THsRYgbwL5lv18Dr+ZijL84EhoLHmb96LNe4CRKbFKloWxPNganR6LKATGzl8crXU0VWxmypbKYDNvlvpnJbfF2hCR9hx8JNh2mKzRZkglW91VKHjIeX+Nl83uKlExhJRd+sSSjfN6uBtATeKXdAeSmvZgoiWR5ZcyweKcvZIq3EI9twD6rVsCWm4ZLCV0oEK+vZfD0zX+bdjy40msHgOpcrUj4AHaAmCFdrHqe0BSLcfHJQNHMtJ2QJ/XERqwcX1dM5P6ldHranOuqbt3ZX8qB2LQHBUJdoM0hboo+FVuXPAWqBc0AJPRnsEUIDlV8uFHgdlOp74xyanizKxCQG6XrRcMPo2QIyVg46FTphs0O+BaD9FiwTuWM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(376014)(7416014)(366016)(261026135527099003)(261026121527099003)(261026130827099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021130227099003)(261021133027099003)(261021135927099003)(261022113327099003)(261021123027099003)(11063799006)(4143699003)(56012099006)(10067099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rEjwuUXIy+nVaaHyDO2Ymk5NLokICDvxc4c0Q0wHtmAlY2tfOfUNRd/dzs7n?=
 =?us-ascii?Q?qtxI56GrRB/SprxI+UteTWZNA/CW86+yTxbmlIYBwWBdxqPNtXp+vJQ/osDj?=
 =?us-ascii?Q?92t0gmRD/66VcdkB8jfmPIwSTG5gMVmjRSc1JtlNDMk/v2GQXfBB1DfvgQ61?=
 =?us-ascii?Q?ova0WbbLqRxPNphxYqK42rZXryee7uV0maVVleAbuAaABuoKGbI7YFxsX+mu?=
 =?us-ascii?Q?7NCwUSm0DSkPE0Zc3UP+Wij56n0KR6rUaAtXw5qTWvD0WehKpw9lQXKA7Aoh?=
 =?us-ascii?Q?Rdk4/QfO8yY/QwgRxegZxIMJ960+jXg4A4FtmNHcrbkHUgE+7LS+hg/loadJ?=
 =?us-ascii?Q?XuCt/g4LvOMX8c4S+zH+Fh6jHYBRK16UMzawqsyRSKHfHeospKcGvZkoeLKB?=
 =?us-ascii?Q?+ru5AYd/23Ar6FOHDl7a1O+C/P/Iqn58yx84iNTNAqX/P4nw4H3EoDmPiNQ+?=
 =?us-ascii?Q?qZA/olMKpENkHePjLdSHYkqIfZP4twIzcR+7jB1Ul8DYoVMfi5AlL0Igv17Z?=
 =?us-ascii?Q?pHTBLU9OTqh2ld4URZ0Joxy1y7LMNkxwgF2hr4Saay1t68MwjsNyexNZJEu5?=
 =?us-ascii?Q?o15zPXyct70R95srnlPVcdNEN4ToGxU+cmIuePhNp5gi7Hv25Pe/WtKVeUg3?=
 =?us-ascii?Q?gxLxONhD+ZO9mhCdals+SosEytG5WTuqYcBoffL/eLP/thiNDZ1vNGnnM7Hb?=
 =?us-ascii?Q?78aZ4XsSmsXamedpQpFmt3Tar8XLvEnC1k44GZfmd8WjDCsuvuK/2skV2vOH?=
 =?us-ascii?Q?xMgkT93ubBdVtg55tSEyogEHtaStvfAwvkXfx+BQQwSiQGTXn+xOtCEQ/rVx?=
 =?us-ascii?Q?I39ZxjfbxuhaSpqu1XmQxi+iuJJoEpkGLm76JasWtos9odw02zxYd4r1SQMu?=
 =?us-ascii?Q?2PqRfY148HDxwDlcTbXmfdY31l6n1iKj/Lr+ix03KBNoecm6oKaCWHVO1yZO?=
 =?us-ascii?Q?wswecnyayZB+yIHPJVml1SqKvV1QYw2ipQDDteeRnYftzvoxcKIHaoNKXXhL?=
 =?us-ascii?Q?wo1Wxl9BOrmVxFaa0X2gkAZHj0IkyAAsy/+w2J0DYz+SIMSX/Y2ZsCXy8Smy?=
 =?us-ascii?Q?DzgDANCZcNX4MVFicbrhj6GZEE+nWsOjJNbTOnnN9ZUL7nvwcd9ExfOUX1TC?=
 =?us-ascii?Q?UXaGt6ncqweofPxJ3l0jWR3Hqrq4CV/I46kXc4EUPlmIyQIs7V+S1gfJWRsP?=
 =?us-ascii?Q?DUiBqG1EZzLgDeETFhqsBQKvbV5h4eqaqYxB99r+GsXKEE+Ig4jIGjgghrzS?=
 =?us-ascii?Q?4waZdHWm0uPe7XpomG2ikQqxqnXA4iq0j6GweEa8WyrR6HJj8fV0RCfgcQXd?=
 =?us-ascii?Q?pZZj/MYAJ4HFO2aSk0cCYAW0joxU7vN/6fOx7aFqvzztQ7Lt5nzdzYApElzM?=
 =?us-ascii?Q?vEGcmexnctyraUyKI/m2R/7fEBNVip2Gqynyf7qUYiZGm3drP+1O8R76uCm6?=
 =?us-ascii?Q?j16exNAEAd0QmRLDGj6V1ReHLj9ZvAKng5WcRSd8jcfH1z3F7XEQAWS98g+Y?=
 =?us-ascii?Q?ZMe5iNHPME4rOxplQv9uHvZ2tkkqnqBqPI1tIEPqeW/HJEvvL+AMoUVMXyts?=
 =?us-ascii?Q?EVAxHsRlk62s0rl0lbsa3rRaCh4AErL+04TbwVqeTAa2YoxhzTFtpUd/a5wL?=
 =?us-ascii?Q?33jYmLEM/mDh08H+VhWbtsu/M5rsJLI9UUay1wQjIgTg3WT5iVMBwFFJzFIT?=
 =?us-ascii?Q?EwnKRVXGItFESIlCo5x86tPPoa4E3opBfUSXHFqpQKU6pBzLfYxNVS6crYiZ?=
 =?us-ascii?Q?TBZtroGhuDxBzC1oLS9Zl/PLtPxKS6xNZ1tJbQnsQ9MvMkq6qftl?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f06b5bf-9d08-4634-34a4-08df50c72baa
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:54:07.3266
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WQ3owgR5gsLlwV25A8VDa1uws55kPNTM0ZY+X1W5T7Kq8YDSoGMHtw8cNmg5xElEXVCiQJLhDEQpg5+EwArfeUdkkVLqJc2vLx9WZAQp4rHEd0h7PhMH9+GK1J8EEWiK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10595
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_145413_764749_6732ECF2 
X-CRM114-Status: GOOD (  22.47  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 01:21:54PM +0100, Andrea della Porta wrote:
> From: Phil Elwell <phil@raspberrypi.com>
>
> Use bit 27 of the dreq value (the DREQ cell of the DT DMA specifier) to
> request that the WAIT_RESP bit is not set.
>
> Use bits 24 and 25 of the dreq value to request that wide source reads
> or wide dest writes are required.
>
> These bits are only interpreted by the driver, which translates them
> into the corresponding bits of the TI register (or of the info field of
> the control blocks): they are never written to the hardware as they
> are.
>
> Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> Signed-off-by: Phil Elwell <phil@raspberrypi.com>
> Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  drivers/dma/bcm2835-dma.c | 22 ++++++++++++++++++----
>  1 file changed, 18 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index 5a9854a3c08e..7bd1fbb2c36d 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -154,6 +154,18 @@ struct bcm2835_desc {
>  				      BCM2835_DMA_FLAG_WAIT_FOR_WRITES | \
>  				      BCM2835_DMA_FLAG_DIS_DEBUG))
>
> +/*
> + * Flags of the DMA specifier to be translated into TI register bits. They
> + * are never written to the TI register as they are, as they occupy bits
> + * which are either reserved or have a different meaning there.
> + */
> +#define WAIT_RESP(x) (((x) & BCM2835_DMA_FLAG_NO_WAIT_RESP) ? \
> +		      0 : BCM2835_DMA_WAIT_RESP)
> +#define WIDE_SOURCE(x) (((x) & BCM2835_DMA_FLAG_WIDE_SOURCE) ? \
> +			BCM2835_DMA_S_WIDTH : 0)
> +#define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> +		      BCM2835_DMA_D_WIDTH : 0)
> +
>  /* debug register bits */
>  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
>  #define BCM2835_DMA_DEBUG_FIFO_ERR		BIT(1)
> @@ -617,8 +629,9 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
>  {
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
>  	struct bcm2835_desc *d;
> -	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC;
> -	u32 extra = BCM2835_DMA_INT_EN | BCM2835_DMA_WAIT_RESP;
> +	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> +	u32 extra = BCM2835_DMA_INT_EN;

why remove BCM2835_DMA_WAIT_RESP?  or previous is wrong for extra?

Frank

>  	size_t max_len = bcm2835_dma_max_frame_length(c);
>  	size_t frames;
>
> @@ -648,7 +661,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
>  	struct bcm2835_desc *d;
>  	dma_addr_t src = 0, dst = 0;
> -	u32 info = BCM2835_DMA_WAIT_RESP;
> +	u32 info = WAIT_RESP(c->dreq) |
> +		   WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
>  	u32 extra = BCM2835_DMA_INT_EN;
>  	size_t frames;
>
> @@ -700,7 +714,7 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
>  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
>  	struct bcm2835_desc *d;
>  	dma_addr_t src, dst;
> -	u32 info = BCM2835_DMA_WAIT_RESP;
> +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
>  	u32 extra = 0;
>  	size_t max_len = bcm2835_dma_max_frame_length(c);
>  	size_t frames;
> --
> 2.51.0
>

