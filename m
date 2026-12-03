Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0D3606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wXPlAdMg;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c/cOvKBL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hvs2EcTVWZaOrIdmtSS5zEH66Fpz50r2RLDGdWeVoOo=; b=wXPlAdMgpYeNKOMnmJZD96L1Ja
	k6UjPCtuGuQBxP2PeoKvDgp6JNG0fos4ptahvWmmU5ApLaf2jAnGMXMGzkBgsm0KNIp1ahPhFvnqt
	Cf2Dk425ZXMRuMUkUUILdh2nzhvYFAHXAq63y+EmhSfQj5HMmEFd+jXayeovmv6lE1nTxRhXjtlZn
	zyGoxpzY7P/f1wLwWGcZUhBGHdgVFDs/2byj/KupzhJ4hcQqHXpuLlxWDfo/AIwY/SyD/ImrEdC/r
	YQW7Qoqq/uPnGnhhQcvfdapZ+iJNWRchrZk3ZMFA45j308HAok5B03BSALVX8AIhUNKrqz6BY3lQx
	LfF++6dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxJR-0000000DLLg-2eZJ;
	Thu, 03 Dec 2026 03:16:49 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxJO-0000000DLL5-2SSR;
	Thu, 03 Dec 2026 03:16:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sKHYaaR6Vcf0diR+O8GbAIsby/4qjCnJ3a1AsNs/AzueVRXFlsYkjmidyn7wpDqhV0EJmdWElNCwyDE1tfHCpunpIb38tSVJvXVvJ7I9RU8Yo1IUlUi7A/NaqCAq70Bbk+yZyKCXnjKoXOWytUwwjMA5FFmktQgtyWAfllVj/WYUcwlJkn3UJ9qep4M9dAOrtPeGgZ6y2Aqiq9Pl8J9va0v3u8kToMPLzbA4ZCVMvwO6/hjZb+Yd72tV+aEC4J2O+q864vCC3CHsg6ElfAI4d0d52MyH75nz9M8/Al+xeA4QeRiYlrLOhPPq0F6/UCVgVtpEG1iI5Opkqnzj1W723A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hvs2EcTVWZaOrIdmtSS5zEH66Fpz50r2RLDGdWeVoOo=;
 b=TQSDPneXoh4rT2saXJJR5W2eRy3j96068Ktb4fsGA/yJ2JOynEYkHUmpJQPrf/A8KaCmyJykUYjJ5RQo1AuifAeMBL6kLXMzL5oIKYr4tq3DtfmidigMXllNaeso8FtZjKlARNvZN8T+fgdrWMGNjd9VD6j33yyig4j/CKgUJ+chMzTmzv4m4ojqa1G9ftuag4JcoFOg3iHR1/tYnVAZCIO8m1yZUWbw/vr/YdKVte5BS/DvNwTBQDM5F2bsxK78uD3yLy3Roara/tIBumy+B0H3fLbaP8pT+K+QRjJl4qMjIYa0CCJ5xB1IeHBF7UoCNvxpKnfYOdGVt4kZCmzabg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hvs2EcTVWZaOrIdmtSS5zEH66Fpz50r2RLDGdWeVoOo=;
 b=c/cOvKBLZQNPGxb+jaSyK5wpbtuKHB9q0vCa4jQ3bkzjB0j7ve6X1kZ5WVN++9e611N8IKHfqhnS0BIgody6q8v+ioLGLM/nwEsrWYyLRuN8ryP0UEK8RL138a7p338vponqMcRvzKWjwFy6PxA9dytXbV77bCkTpRHhLuBsW97q2qiJ3IEyw7l7TyAkOLe0CYn/Uv9+T1cl12Ui83eDHeyZmSB3I4htCxN/vHd1wh+yyLbRvX9UMqS9EpDIs7pdGHd++cQhV0NBL8QFVBKx5aU8NDqvi/B4av5VG7JtlTTIYgYolTzPnhKJSrZY37oWcPQRJXR5X/PS2xtsdDWozQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBAPR04MB7253.eurprd04.prod.outlook.com (2603:10a6:10:1a2::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 03:16:41 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:16:41 +0000
Date: Wed, 2 Dec 2026 21:16:27 -0600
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
Subject: Re: [PATCH v4 12/28] dmaengine: bcm2835: pass dma_chan to generic
 functions
Message-ID: <axDfCxbRwZRHB3OJ@SMW015318>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-13-andrea.porta@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-13-andrea.porta@suse.com>
X-ClientProxiedBy: PH8P222CA0029.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:2d7::7) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBAPR04MB7253:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a3cc4d1-907d-4c95-ff68-08df50ebd9f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: k6a9zHdm+A3miI0IpsvV4OsCXIs2nsryKeHywata+zpNW4DGmaRG1N6Q4HwW06trjxXAW9Pj0xcL9mnX3e2IQFyMCh0eMQTVQ07KgdpZ6gnhwdhZFdA0AaG+JgTe4BDoP3CZqgnfRkvpOWfrhv4mQk4aeldpuG2IK977NjUQkQDuuY66xClDKYVZp5U9w9pmqcGbj6+P5tQDbjO+GoyEvy5jp897T5pY7x5k+WFVH9PJ6oOiRnv7BWfFJVVP2pQRBgY6+kTeEhkkfYEmmPyos9++kBgVe3f65vkE4Zpvx6/47c4q6cuTOdXMY72E0AVfD/JuCSAl0FW+rADxrJpmUF4oTkuHC0ZcRfR4tKTunPCxgdCZnB848OIOk0KGbJaw4cum8Z50SiSw3bBEhzddocUPFAs1ETN0cFp6HJ74WoKpsnYGzAvOoc07QeT98A6+eKerZpb7SNC71iIog74/Gc8iV99OBMtnSEfcJk7hXpPeGwWNY3HSdShJJIOoY6QWbX0DtVC8hjYIvxENol1bju/pJ5XZpW8/SXo/Q0jFs61Oxj7lpGVeYE+UJ1pqtMJ9kmGEzIESr/oZl6Beug6FMSP09vdXORpa/6WiH18Y7OS4DSlKBOhJBqUWAX5ZFxEnIjvDslf3TDMC+gCGFJnkIKMx3BsDD3xkvzp/lV96bZM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wxoqPZtAFF9DgVxS2OC+QkPY+rY1hdzYmGZGoGDxAZPvfnpkPBIZ/7SfG24y?=
 =?us-ascii?Q?tHBN2rhcgw2xz6TYCcWLQbkgFD3Jk18YTpLhR5UJ557VKuOSEPHTocjO4VJV?=
 =?us-ascii?Q?W1JDO3DOEfnuoZjaqGBXH+VUFee5wdNqaxZ125pTePmXq/9DotFANaYnUJWS?=
 =?us-ascii?Q?goM/AIkD4L1w+uWewETLd2LSpbjfU0OV7Sj0Ffu2Dt3h0TShU5sytcFzGn/b?=
 =?us-ascii?Q?/PaLIzzEvT90Ycoh5EQZpAfhNQkvMulJOSkynxBSuLbdOvbQeTYHKcqGvA6k?=
 =?us-ascii?Q?h0H7dmuVmh6Ox0YboFpRaHIOMv8SX83ZZuRUOeK2flJh05mVolwC/LrrfBxx?=
 =?us-ascii?Q?pzW5PBIN72j1OLMibmcugaXUoE1m2Cb/v2Q3+soC0p3og7j83//FzKQm+o1t?=
 =?us-ascii?Q?zGgTQYRGQX5Z6R2bUXaZ01uFyov/MvCixjobMfDNuQtrW58h6Zfq1z9qzliG?=
 =?us-ascii?Q?oARdDz/4z6zwRBp1YxumLc3h40Yv2++dKIF/kBnCNVHmUfpNI24jlpguSFv4?=
 =?us-ascii?Q?aJsO9oOJ8djntNye8aD0KLUsW+046jZ+QUlzQMe6FnIZ0hxhlIasq0qy7ZzA?=
 =?us-ascii?Q?PYz7QpX+FTqsvmlMic4fgqe/m/uPt3geTXoxE8g12I6d01pOfLBzsRMaHIjd?=
 =?us-ascii?Q?bh7CrzZF6t2/i1KJvOck4Sh/UPJN/ct+Pk+09pIeretG0o6gas8PO53d5FLq?=
 =?us-ascii?Q?EAJwWninQ5OBHLeHuwM38JPQaR29n8aUMDhXvF47JjAFfcOg2O3aiOGf5EFe?=
 =?us-ascii?Q?0swFd8zO0+yggHNGg/GRRgM5GtOcaCwou7qu39xon7/gcGhEA9TdTxbEtm2b?=
 =?us-ascii?Q?9yQAFEzKBZcSTRdQl7vHulVqdDkxQdBdmwTdj/3QWDxM1k/eI5QKQL0q7ysR?=
 =?us-ascii?Q?DCqssCFGadp+DMvh1yBnUaTSmhNEZtx+4zpOcu/+Lbgdv4e3YeTX2TW1+Plk?=
 =?us-ascii?Q?PAEv/F4qbtC/yieyqgvfftKuAl/KzPZ+jmbp8toiiBUqqTovULpxVjSd8puK?=
 =?us-ascii?Q?cf8sSpIyjTzwq5TdWVJcl3TIGye0YLOTiojamdjOeoyIQfTNJG35LtOOcd2g?=
 =?us-ascii?Q?4xcKVHCSLgogDqNSXOKtR7R+k8taiBrw7F38y8KXpfBhgrYWtqgk6eLntyTG?=
 =?us-ascii?Q?XtfOcDRXgz3EYqbQ6abHcwnLREc0O0M6kzLRDORkdrMs4KrZHDfxy2BF5KKg?=
 =?us-ascii?Q?D3EdPPWy5nNHki0Sy3gQL7oQKDp0LdrEf2VJAvm91PTxPyKXSHZeUG7ctf/h?=
 =?us-ascii?Q?0Wj4PreNVNxQE8h1vTH5fQk0OX/ry2jzzrPSbKnde989Gr/7j9LDHHMAjJP4?=
 =?us-ascii?Q?EWGF9qAagzTmBz4rXZVRFbf36mliJoXJElhjA1MaqTz9NY50hyK2JqRki8er?=
 =?us-ascii?Q?QVwgdjyF65v+61UF5kA3d5PnA1OQ/E3J+KKIlUNkRQzaY2Q/JEDzIbdgptY5?=
 =?us-ascii?Q?yNRWkIb/kXOfBViOdWUmvkOpUtUQhd+ovVVWrXR26+7h2F0xrBkd8H2LPN/0?=
 =?us-ascii?Q?zeeipw+imsQsSQbxdCYvA9HBT9iLJ/az3y2EEKB2NuxlX4x+/Rnw0UJOu0nc?=
 =?us-ascii?Q?jwUVHkY9G0DJ7l7pY3aMUkegDINGFjqA1CfPuNoL+4t+bAql4AKpl5wE9OIG?=
 =?us-ascii?Q?Fu1LaJ+RZ2ZPlO9STKWt0S7GSxIi1PCslMofZNHgwLmwyXBeQxx7GypUV6Zn?=
 =?us-ascii?Q?vQrW2DQouk8cjNvxLke2jByBZp8AzZEjcsgHBcy+17B3XRzUvZZFqXrvs8P+?=
 =?us-ascii?Q?FRBeIqTLuLMOI6vdTizeBnFoyY8C+859BxQ9My5hgrQDQGbzRIYe?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a3cc4d1-907d-4c95-ff68-08df50ebd9f9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:16:41.6888
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BV0DzrPOpU0d4hLsidr5kkLZnGgP3uwKHh20exB4r+z7XZ+uhFL30iZuUJJqTHTLs5cAiUOX79cZzkMR+AMDfKfUHa6lRbsTStXtYHt7o9czJ6JDrTWZgLFBcJZkuEFF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7253
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_191646_637923_D613A6DA 
X-CRM114-Status: GOOD (  14.35  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 01:22:02PM +0100, Andrea della Porta wrote:
> In preparation to support more platforms pass the dma_chan to the
> generic functions. This provides access to the DMA device and possible
> platform specific data.
>
> Signed-off-by: Stefan Wahren <stefan.wahren@i2se.com>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  drivers/dma/bcm2835-dma.c | 26 +++++++++++++++-----------
>  1 file changed, 15 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index 416d9882aeb2..42a7e6eaff9f 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -305,13 +305,14 @@ static void bcm2835_dma_desc_free(struct virt_dma_desc *vd)
>  	bcm2835_dma_free_cb_chain(container_of(vd, struct bcm2835_desc, vd));
>  }
>
> -static bool bcm2835_dma_create_cb_set_length(struct bcm2835_chan *chan,
> +static bool bcm2835_dma_create_cb_set_length(struct dma_chan *chan,

No sure why need this change, dma_chan is embeded field in bcm2835_chan.

Frank

