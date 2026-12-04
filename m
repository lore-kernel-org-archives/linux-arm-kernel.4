Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E156606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QLhGBQwx;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KEOlKMuU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2WR7f7hlsgm50+eCCo6eHqdw3a5fByQMxto/MT8E0FM=; b=QLhGBQwxCSIYDDBfRMm36SIraT
	JcQxYLyYsYDiuCHReRd9V6PpUCtOuknkiHU63ElX2ldSp8xcqyIrqr2KbXi2Bj+/W3hdRMRKGbPPy
	O7JJlWq7CV7iUTR8Vhp06ubrEXzyb3wSJfGqDdjw5mDJBKF2NYKFnXOxl7W1HqEzvzEQ3ugkU8L4f
	9dHa9OGcIFilddxPwYwIZOJOiXfr7ZwSfECOCf9G3vaeSLJt2nGVIRCLIWJVSvy5ulk1581iIrpKa
	Allqrd3C1FiStDcrJetWsDgkkUtly2/ryP+QqnsUPfHtvWoXWQ2DvIlsPxa3iYPwO9sOmGa5rufJ5
	GhmCbdtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXX6-000000017XM-1cF7;
	Fri, 04 Dec 2026 17:57:20 +0000
Received: from mail-westeuropeazon11010061.outbound.protection.outlook.com ([52.101.69.61] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXWd-000000017T6-3uzj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:57:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J8ylM3wSefEc+TIiaz9DKrzl0OFZkQTUlndXaW1rXH+YWl+Zyx+RB70/cx6tHqvMuN4gdFS1sxU8GSgvnDP5rmt/9qmVU+hX5xM80JlfdFceLPCIeXLmHNHkS0EME0aVdoDUlonJtfAtC0buaqkLyDT2Ed3KMjCizA3wRKIvQzvk7EEyIRk6ztX/uFcMgjl7jJEjnVFv4DFnY99RpAw9K/LTWLdyBgKWUTJZQv3XveicwbtF4spNV+tGWVrePb36mgoe+jLeyId+EqvNcRfccPSPWDGFRYYcsmisfGBSK7hjuQ+9tRr/ilXdeQknKmV+MUVskKvXDko5vuYQiaftdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2WR7f7hlsgm50+eCCo6eHqdw3a5fByQMxto/MT8E0FM=;
 b=nXnvNkrnWeoHVGKbN8DKYjopiMM3//rgGloNmI8WOO83SeuMNXcw+U6Hp9Zw8Pe7kIqlUWscGdeL6Z0bKiRXJBtFJOd66+3ZjhK58yqPHL3Aljx1QuGrjXA+56A/4pazoWD3/ZRN5BYV7xmGWLx1E7UrYB8NIjVjdBqCNPgGLSYUnZwpr0s0F/JZ62ZJRkBb+WFj++2b3iO6dFr7ZueVtqlFny73IBApoFgEl7Oz6SSuOEQa1u9c+2l2SbyCXnVprQQfaD3hvvcJTzH7tEA4qVE34FCppU+NOnDMwcgVFrbwkAelSqq52jh6Seif2Qv9lWULuioDrqSzB7ztBPKgEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2WR7f7hlsgm50+eCCo6eHqdw3a5fByQMxto/MT8E0FM=;
 b=KEOlKMuUZJemExOqHviESziyxq1vNzYdBwwC6xln35vAuuwcL963BQIJmfcsF42EZiFVBsEImA3nv57q3E+cxdD8MoBclOW5e+CyhV+OUKz3pE09IhsYqEyheV2cVdiicBM+dECUJoKmAZu1DE6RqL75nvY9TODd4OAk7djfel47h95WpXgoTMv+p/mMjy85YTiYZ2kXKDwniF42ujn8gI47v+760d/7/fok9CfUqzyNn1kxC4/E+61MTYdhqGG073ZcKv77wzrEz+HcjsU54idKK1XiY+CaVyB8peTHYtb9pVmGshfF706YpgkHqbzWiupSt7KP4OOpVEzwpquqmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB9555.eurprd04.prod.outlook.com (2603:10a6:10:303::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 17:56:48 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 17:56:47 +0000
Date: Fri, 4 Dec 2026 11:56:37 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, dmaengine@vger.kernel.org,
	amelie.delaunay@foss.st.com, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, cedric.madianga@gmail.com,
	pierre-yves.mordret@st.com,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 5/7] dmaengine: stm32: Disable manual bind and unbind
Message-ID: <axL-1Vi6ze3ZM5K1@SMW015318>
References: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
 <20261204121630.1720746-6-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204121630.1720746-6-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: PH8P220CA0032.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:348::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB9555:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d7385d2-6516-44fd-f942-08df522ff757
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|376014|366016|7416014|1800799024|23010399003|4143699003|261009223027099003|18002099003|22082099003|261022075727099003|56012099006|10067099003|261102123227099003|261028144727099003|261021123027099003|261022105027099003|11063799006|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: RCa0+MTv4VI9KlllPHmK0t0MrtXGNX8OtoflkNWbYnU4im/1PWdI5bxbZJpIZVUH4kuSvSFznUT+ZtG9R6Gy3q31oJQMCLUWZ1w7TsS7zI9QahxhrUO5nlcOzZahqkdHaWIPR78Sy2dgcJIxMqgC2xLjq1e9bkCd2rnXI+Bj8+WF35TTG8A65N5/iSn++ih8Th+gXlWK2kF9Sb/aq7zm9LqQk0W2mv6FQpHWMRgIhAt0iaaTl0WtV3QbPTlTxrEfHcpRGNLKQuJ+y7NFGQxldOMMUwEmQ3yW1+H1enR0Kh9wo+0LQWNQcpf7o+X49QnaruyC9rinVnftmyWKnY/gZXD99IXnhQT3aiyApRG8t5RwKujag5gYzUOm8B+oB5ZZbIDmNa8U55AYMUC6S91ufotzzaBUqAtbUR45jpRC/AZ9c7MZ6pnI5y4Mk/dABYbpI2rW/VU5t1xmzDZol4ZOvo68WE9AjSJ2MNYWFN0PHowsjWjujVKBjWNvCEnpoeLGpsdio3qCb40qXuSxLl2LjNDo78SS5Ou8tvBfgWHGMlNQu/ZwvqlZrVVawyZMB1AGv210us9DOYnMEMbSJ015aR9unqjIxBluJg/4YZqrCyAPR+gWaTX0wd11GJGL+YYo
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(7416014)(1800799024)(23010399003)(4143699003)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022105027099003)(11063799006)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eYZhmz8s2iG2nUbS9SvVQ0EjBbhIH1vJnEhkF31pSrucj8InN4D1ij0wAO85?=
 =?us-ascii?Q?NnH5vbvYtn4pe4S+XFywLndwU+eN8OvdlmnryssHT46fL44gc7Jg6mQkgKkT?=
 =?us-ascii?Q?/Ucj8voMNtwB7AIzl/r6WmSzjdsqkbLDTJpM3krrluxI0r4BXmpUbkPVZESH?=
 =?us-ascii?Q?f+dhF/IZOXZd5eSmGon9vHvIRdh3YrS6NQk0PcJgcDBhu66j+misJJdKBu5z?=
 =?us-ascii?Q?cKurLj8quhmLbShQLKFypWvqsXraVAL6gVxnjr2ORCFBP7SugFZzkEje5pZv?=
 =?us-ascii?Q?V0KGgiC32STW4qzK6pB353GagkYV8quOI5d5LakY0T0b0aILeFPWxPrMXyTq?=
 =?us-ascii?Q?++YAOSIpSRz6n2aiddMlJPWzgtHpm5v78Ia93CL7BSU6qEBTXWNFHvwKh5fB?=
 =?us-ascii?Q?eIaU1vSSRwWxLjh1NQdaRMV6J0EOEv5lz1hg22dBRv1JB6rxdoGlujOW/q/z?=
 =?us-ascii?Q?TPzHFe0JTLSxu5rG/qp14PF+UMOeUggC5sVlD015xu0nH+E/XtrRt6pLRv1k?=
 =?us-ascii?Q?R+arlcF7dqEP9d+BwJV4zd0Mc66MbkuMcS0Ua1CrAGpV+ULFhOsBQF8B3QMQ?=
 =?us-ascii?Q?yWHad2NoJjsQ4QEj1LlAOMZ5UtG8AHILPNpZrOZ30FrWTj5wtvQpmIBvGFWP?=
 =?us-ascii?Q?7vRZ/wbaIEGpEqlXQJsUkaUr/Gt65qrnDrgkdWr+xsQGW0swUYLFh4kS2Zjz?=
 =?us-ascii?Q?vWRMXw1TOzzVc6wL0GLoswc+MBH38lhExbnoQyPeEiG2QHKNvJJ7oo2bU5ft?=
 =?us-ascii?Q?LNg7eAAnaU0q6Tig4C1nC71ViykTb1lU3O+BLVX0/6d8dEVTCTEac314Saxs?=
 =?us-ascii?Q?YntcQ1dgyJr/92Oi4p0ICZIqJ1kOwFzt83pXiCOzIH9CxZypbGGjdm37bxEx?=
 =?us-ascii?Q?10EAAerm07uuFTr7XFM0MKcaJERmFDNkBtOHFwG6LPQbQ6fjZDxK6m49T07L?=
 =?us-ascii?Q?wVl3hEuI2nlsaeN/cnfgXAJc82g2wYJ1+0/kw8aFQIb661T3i7gs1lTbtgsK?=
 =?us-ascii?Q?B6mai53EVpjLq22UGgwabTHtOtiElZ0UaeZWh5W5VHX5dL8ppBJi0EU7K7uU?=
 =?us-ascii?Q?woytECo1JUAb0oOKYBdNItnYY4A8iYcIhWVX/ksX73gM3PAeC7H+X7qLmwpv?=
 =?us-ascii?Q?T+EAjRT5dqSfiYlEdWvgWeE2IwvKcbEG4J6bZq0zrKyJa0K64L50vndJVg+g?=
 =?us-ascii?Q?CVWOq5X3Pu6Uyv5aInhryo8NfqiwYiHE5XWyRwI/fhEvdPJNo9xaDqugBEf+?=
 =?us-ascii?Q?gloK6GUygaFAB1Vcb5XuPSgLXNVpXZrtEMwTWgyXqMqJxvKKtoKYsb86UaBw?=
 =?us-ascii?Q?Q2fNFib4kB4Y9KQxToh3bMm9HsveL0yOUeteFK1EBl+DkwxRk+S/5vSIXGUu?=
 =?us-ascii?Q?h85l02oMjvg+VQ6M9Aj/4Cbh6FJngIakhrKnMsyYMjlygp/IBDHGibiMWZO5?=
 =?us-ascii?Q?Xpll0q7O1W6jtx+c0wOj5a8mrMtnMM48G9AUvnuRIRPv3asTu1Kz7Dpdh1jE?=
 =?us-ascii?Q?D878MqexNSqnzprLe1vDNseo8JkVCI8fQYlyKMg2DfGJoyBXe2mVhRXhjUcS?=
 =?us-ascii?Q?uhmkKI1KOto+mK43n5sboOAuykCh1BaoVBd37uWSJERa/qpJXmXDpeCWt8vu?=
 =?us-ascii?Q?zfI632H81j8OpoX1+jLXQhhzSxd8l0vDlawUhKBofO2j3aJO0+23U0tBU8VT?=
 =?us-ascii?Q?Q45XmBjqzImCcYu64gStLVHV5S6HIt9GIq+Pj5Cvc8mphgChLxTEbly4QP1W?=
 =?us-ascii?Q?EI9q03V8OjWRg6oewxwD86wAkDrWEsHnDpFgfl6RxN3vtO6t/5wQ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d7385d2-6516-44fd-f942-08df522ff757
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:56:47.8637
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kMvuNavi4d01K3YT3Yuw5xP9mc7UK0QJUqL/UHdCwXf/C5ii5UvR3eCG9O+tE2WolZUrzzjewE2HdLl4MJdk6dX8nEpPsh2fp97dABRpSCzRtG8ZbDmpJEXR2yxaBvcY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB9555
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_095657_703894_F9AB0B08 
X-CRM114-Status: GOOD (  18.33  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 08:16:28PM +0800, Tian Xuechen wrote:
> STM32 DMAMUX routes peripheral requests to the STM32 DMA controller,
> and STM32 DMA and MDMA channels can be chained. The three built-in
> drivers are not designed to be unbound while those paths are in use.
>
> Set suppress_bind_attrs on all three platform drivers to disable
> manual bind and unbind through sysfs.
>
> Suggested-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
> Link: https://lore.kernel.org/r/f2a156ee-55d4-4a00-ac75-bb51f1785a9d@foss.st.com
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

This difference purpose patch. You'd better send seperately.

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/stm32/stm32-dma.c    | 1 +
>  drivers/dma/stm32/stm32-dmamux.c | 1 +
>  drivers/dma/stm32/stm32-mdma.c   | 1 +
>  3 files changed, 3 insertions(+)
>
> diff --git a/drivers/dma/stm32/stm32-dma.c b/drivers/dma/stm32/stm32-dma.c
> index 4688cebaf..f34e5e36f 100644
> --- a/drivers/dma/stm32/stm32-dma.c
> +++ b/drivers/dma/stm32/stm32-dma.c
> @@ -1764,6 +1764,7 @@ static const struct dev_pm_ops stm32_dma_pm_ops = {
>  static struct platform_driver stm32_dma_driver = {
>  	.driver = {
>  		.name = "stm32-dma",
> +		.suppress_bind_attrs = true,
>  		.of_match_table = stm32_dma_of_match,
>  		.pm = &stm32_dma_pm_ops,
>  	},
> diff --git a/drivers/dma/stm32/stm32-dmamux.c b/drivers/dma/stm32/stm32-dmamux.c
> index 57318715d..b3cacd57b 100644
> --- a/drivers/dma/stm32/stm32-dmamux.c
> +++ b/drivers/dma/stm32/stm32-dmamux.c
> @@ -393,6 +393,7 @@ static struct platform_driver stm32_dmamux_driver = {
>  	.probe	= stm32_dmamux_probe,
>  	.driver = {
>  		.name = "stm32-dmamux",
> +		.suppress_bind_attrs = true,
>  		.of_match_table = stm32_dmamux_match,
>  		.pm = &stm32_dmamux_pm_ops,
>  	},
> diff --git a/drivers/dma/stm32/stm32-mdma.c b/drivers/dma/stm32/stm32-mdma.c
> index 04639e4b5..e2e638a1f 100644
> --- a/drivers/dma/stm32/stm32-mdma.c
> +++ b/drivers/dma/stm32/stm32-mdma.c
> @@ -1806,6 +1806,7 @@ static struct platform_driver stm32_mdma_driver = {
>  	.probe = stm32_mdma_probe,
>  	.driver = {
>  		.name = "stm32-mdma",
> +		.suppress_bind_attrs = true,
>  		.of_match_table = stm32_mdma_of_match,
>  		.pm = &stm32_mdma_pm_ops,
>  	},

