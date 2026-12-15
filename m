Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D76606A329
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 14:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=goKJ/MI5;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tMLhcmhx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tPDWzQ+3Knvc27OrXeKDkIaxgpuNqClJh1OpL0fgt8M=; b=goKJ/MI5j6o3J6agUmI1j3UzCi
	tB851FFn3xivc/W41Soe3NQqM2KDGFl/ytTJvJBFye9kSf8jgaqE2zRrt32ku2WFM7NX7neOEmez8
	BRatENEIWg094TEJirurrJRq9HWCD+RdzmrTzU3IkUBU+ibUBzk0VjGqZ8y5dXbiG3xKlJtNM5bkE
	faL9ZkUZv4CwJ5/EHcW9eO1CuKvJdQRQaNB9RIQmorW0mAXfjxo6ToPFLJqxR9p/R30gQt3NFepck
	PgdhcJBVF2fkLXPOYq29z64weAC4L3Flg75q2WfcCoD3YeFdt03F5tVO564zq9NVf9FiNsgVcb8fc
	STY9H24Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTw6-0000000AuEt-1HBb;
	Tue, 15 Dec 2026 14:55:26 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTw3-0000000AuEK-219N
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 14:55:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PuDbdei6yZLx9G3SyDKu4wMYZ07H6eNRwPUzH3V7EEFL7/MmaF6n7tHuHV3FataZUFR3hs2ISd45a8b3o9Atp24SHhTdWrFc/RSE3EZVDgsCWDs8xBxIPki5/qvZVYikkBq7UrSfBJlhbd/+5KXaaPqi84HHaJWNr7IHx26VxI6P4ceU7Y5yzFkYkyz0YIYCz2BRVZRbNvxR/LQjjoOow0NaZXdjlTUltYFW1VX/Yxnm3GFRWj/L4LAw7ZPHl1IZ7Q8JXMCFyTCD5tOItDOvZx7ONo8bkHeRqPkYFfQ3YiRg10VWnDxPpZv6MdmQLvytIhrPLsCUzMoQ5Wf9jQpC+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tPDWzQ+3Knvc27OrXeKDkIaxgpuNqClJh1OpL0fgt8M=;
 b=mSSvo4igXCgxRN4ZljTjeMGv09gXiXpvlZWQb9R2CZmFzqVFKYIW+cXfPnJcu0Lvxb26rJv83S13h8ScPRLjWMQ4YdCW1bUYd1fMAR2qrqKUXSQZlYPDYK7kz1EGTnVW7mSD9feDnvNyZT2ky+YL2M0sffZ4aDL8VxZEwCm9KGnyOGMCmmhceYVdihPoGNq/G9SBD6eDQqyJwvMIXApVvvsTWbnx74iyLSJSNpCfwRhFDJ2E4dgfpedz+AbthlCNgZnixUQdnhRPtSJSZv9Cn9r+CrX9VDTRPCNGoZgePr1xJxiNaCkvKTYCdGdqHuK7j/7w5oRZ6MaNsECblRRadQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tPDWzQ+3Knvc27OrXeKDkIaxgpuNqClJh1OpL0fgt8M=;
 b=tMLhcmhx0SDfXCYPql2Kwa9789m48Os6bueYiYaOOlvvzMvvoBvEHlDbV1uG/kECvWnapWfsdi7Eh5DeSVNPJyJ43CPu6imNYwTUVp820odoMxS28lsxCf7rRuhYW08v3A2WE34mGfrjJjSOAR5GZfsUinPfNucvw1DsQ/chldYqHc/H0n56sZlWW2Bs58urlkiVlIM4N6fvIqIBTs/KTTulMsn2Jz4rXVvW6RRjZ/aPQT+OIbhTQ6/nLnHY2PA4YFdoiNhaRBLE+Mr1suKdE0KigpFtLgZ+k5tEa8ysTm+onESpRv9K7f1k1A5Y+mM2DINX9JvfwG97jOw82MkKjA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB8PR04MB7129.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 14:55:19 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 14:55:19 +0000
Date: Tue, 15 Dec 2026 08:55:08 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Frank Li <Frank.Li@nxp.com>,
	Frank.Li@kernel.org, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Alice Guo <alice.guo@nxp.com>,
	LnxRevLi@nxp.com, linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/3] watchdog: imx2_wdt: Request the pretimeout IRQ
 after setting driver data
Message-ID: <ayFUzF9AOwuGcjmI@SMW015318>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
 <20261215125024.2253228-3-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215125024.2253228-3-stefan.ghetu@nxp.com>
X-ClientProxiedBy: PH2PEPF00003848.namprd17.prod.outlook.com
 (2603:10b6:518:1::65) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB8PR04MB7129:EE_
X-MS-PublicTrafficType: Email
client-request-id: fada4361-c724-4744-aa14-d9f54c962008
request-id: 801ba045-3f77-4e86-af4f-08df5abb6fcb
X-MS-Office365-Filtering-Correlation-Id: 801ba045-3f77-4e86-af4f-08df5abb6fcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|1800799024|23010399003|366016|7416014|376014|56012099006|4143699003|11063799006|3023799007|22082099003|18002099003|261021123027099003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: gz2CL1UmHclpu0LZyNnc2OcLOIHbaOOFFbVLZYermBvdHjpb4oYL6ge9T1Lg3WGcRUdDjI0CJ7KDqDbhnXF4hqNi/dRKq/plsSE9YZWM5+oap1N5rcnbaf5Y7m/seohGG1QeyRqxtzdw9FrQR9eo4tOXV7c/j7wADDGOFjSaDhdoyxoPDfyydBqDzX3Uj/Wn03PEj+gF7g6Y88HvFXki7YMa3aHwKXBi97Ne+QvO2kq1iqXmuI0wilQjNWWmX0ltOiUF4x+Ps5lshcYnJA3LqWFCbJLuSsKBDFXp8UYIsdLfMJX5sh5ookgc8guH2Lbi27pes6MYgm+6d5qb/TSPrUZ0lanAKunQvANb/CFOeWZw4Ib2JDcleuGuEMz1X9whmjeOMBaRLRAj+XoG63XNnm4hAgP4TiVIqmu8TLxpwKTaFQXzSFpdH+iAmRQVzDk69q6FGD8m/pvAlGL4HlTQv9dfiWYUBVqZaBGiltCmQVRk4+bg4jWYB6c9A+pQqI1AbPx4XwaVh6MzPPg2N8R12kg2+kvic77zjtWwSbBqA9EN514pykuNK2+k1N+AxEwR+AT9zJqYQ8isXubMoB1ygbEZGRilCdq3THi2AkpTCz6zIw7eJ0XIagslaaE1G1Evrdi6gZIgKGjPGP93vYflXlBKBiKy1W6IAu3wo6PnxOM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(366016)(7416014)(376014)(56012099006)(4143699003)(11063799006)(3023799007)(22082099003)(18002099003)(261021123027099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ac8UUIQEJ2DiBUYG7wub6Rq+4/uYCkxluziJXPippng2cmixpUUsE9PV/vl/?=
 =?us-ascii?Q?ty33JPslFjYd2L/Z601gPWQuZj4+U9+oG4ZouP1dbt0Ue2kX+tQm+WKgDN9o?=
 =?us-ascii?Q?As/LTnYGkP5VV9sSkR9ThduaWw6Cq7eu2DtJGYKdtlOd3/lSs4nO23IT8VEp?=
 =?us-ascii?Q?bKdOX8m0aSjY63NWsRV/f8cFHCpbjEsJuvhtCDt1Q+FEC1RNDgnmHqJlH/lI?=
 =?us-ascii?Q?KtyxIhvH51yrAEDnS0h9Bl9I1Yn/Kv1mbacoB3NwDbAVutK5bsoCK799Lz85?=
 =?us-ascii?Q?5eBmgXs9o4iIc6vH2Cum7a8HLJVpzlklLbntPqcnVMFD6Bcw+yLzjp3rKmL3?=
 =?us-ascii?Q?qRW52YQhqyOgOW4OQRksm2l+/sRXLjm2BTuUMzOMVwk8ANssN0E8zDw0/sF0?=
 =?us-ascii?Q?JrMogMJjB6OJZxIuqecSMnw7WQx/4/dUbK0wGSS0CmaIMH8kuwxyJjRjWQQP?=
 =?us-ascii?Q?U2PEDihje9UcbUZByKDL/oe2tm70UElibrYVYsdpw32oydPhh9VUY8tCt3Oc?=
 =?us-ascii?Q?u0aYvcEOGGe1LkaQ0RCFEhePhGPGz0BlCoyGNFNnyvBR2GY5HBFMXw1WCJgh?=
 =?us-ascii?Q?Z/y+1+XY8uWLh4hBhrhFkAQ+nJBo/mtqV0/peYEXFtEt5hqFGG05wDoAVa9Q?=
 =?us-ascii?Q?gnh9hEIa2VvWlmn4boM1x2eiMedUPhf7Wcx5GJ06ygswQYFQIGosq7+Qlu6X?=
 =?us-ascii?Q?HMVLmKIxrFXiQabUa5ao3AdVfLx3JQT7s1KF4FGerBYF6nVugum5Kta0W6/9?=
 =?us-ascii?Q?JU+rRO5wFWuoSd/A1viY/RTEF1lDCxWTDVA9iJCQcvAUfcRn6LmuPDOz+Zgn?=
 =?us-ascii?Q?DssEe5f6RxFdXSMZ0uIdLIhAmzBAITTLJnYwqUJgcuu3A+ooXogztYN4HtM9?=
 =?us-ascii?Q?8iIxQCLJSUriR7KSEMoasfO/SCQGG9xJ2qGtOzRAnHGbmYpUu4hjMLzCRECZ?=
 =?us-ascii?Q?OunaGGnVZABIFkQrNzV8VLlnOQtO6qJC2JgaAe/Z6OxpWoBKadFYodbDuOZI?=
 =?us-ascii?Q?UjRHBKcz06iCypMS7loiXwufpAgzEMDuHH4cZTJof63fxf8E+G0F1GQvlICm?=
 =?us-ascii?Q?l/Al3dNh6aV0Hr6gfrQ22IpID+2QOIQz2DAGAvmnFSd3SfNjMDYWyHJrAuqv?=
 =?us-ascii?Q?srDPng1kBgkd3y+kQK94IEGAh6OuBzmYMEn8l5c/QR0Eer/KOAp0zuudao3X?=
 =?us-ascii?Q?TWYXrteJsBVZXL/UjdLio+2QYHRfUfTcQICxcvlICTD0l2snXxs9JVpK5/nK?=
 =?us-ascii?Q?MvhWtdryjRPtAuHAa+o5GQvKt52JBHRUMhfcJv7zTuePbD9U39IeEcGCVc7t?=
 =?us-ascii?Q?3RC2tgyFzvX7rZDVEj9IZZKQX7CrR/O7UKPQTqAaAmDVgXeqtT3ks7nDSiOC?=
 =?us-ascii?Q?Zu+b6DyliXESvvT/etyOY6N0P0Zkw3oElM5lsf3rNRDnOltvme5mRGudmySX?=
 =?us-ascii?Q?KbcyitEAs2z9sG7Hsdl1vDIqKv2C1FFNK6md7kTQm/2zMqQgRr5Fs56YfVjQ?=
 =?us-ascii?Q?p89Ka+e/2yQstUEX6JSj1Q147mekNJa0hnpruoflMoU1LxFn/TEspvWKjiCN?=
 =?us-ascii?Q?/9VIi7PNgKtQTZ61smCXGOu7p7RYHc7DqlgIK9VW/IR1RkdQ+OTAlrNdv46J?=
 =?us-ascii?Q?h/tJAuWkjjLIVNKZPl98LC90P8mYRIr2yOK5kiGQxI/BpsUdCbHxWIS9pVe/?=
 =?us-ascii?Q?/Gimv44nFI22VrqtdjcjzxWsGBcvNmiWp3QthxheRTbrrdR+OBKonK5uSvBM?=
 =?us-ascii?Q?WUyC+Lp7twHRIfNvIU8VKbPNqtta0srOdJ69y2PUc+Q4IC9Iskj8?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 801ba045-3f77-4e86-af4f-08df5abb6fcb
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:55:19.2526
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fx4/+nTVQSn80golZYUJYyjW41Z4Aj3h0J6fSM6YCuyI/h/O2J88wMD4pDBRCQHSxGbuRYtShePnzKD3oCqSFMbuj2ErmATgoNwm6BnLOQ7QnREZUf8+d4DB04mlRPjq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7129
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065523_546828_709AB7B5 
X-CRM114-Status: GOOD (  22.03  )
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

On Tue, Dec 15, 2026 at 02:50:23PM +0200, Stefan Ghetu wrote:
> The pretimeout interrupt is requested before the watchdog clock is
> enabled and before watchdog_set_drvdata() is called. If the interrupt
> is already pending when it is requested, for example because the
> bootloader enabled the pretimeout interrupt, imx2_wdt_isr() runs with
> a NULL driver data pointer and dereferences it.
>
> Request the interrupt at the end of probe, once the clock is enabled
> and the driver data is set. This also means the interrupt is freed
> before the clock is disabled when the devres actions are released.
>
> Fixes: 39487f6688a5 ("watchdog: imx2_wdt: add pretimeout function support")
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Changes in v3:
> - New patch (Sashiko).
>
>  drivers/watchdog/imx2_wdt.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
> index 5edb9ef8c7cd6..1ffe693f832b6 100644
> --- a/drivers/watchdog/imx2_wdt.c
> +++ b/drivers/watchdog/imx2_wdt.c
> @@ -303,12 +303,6 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
>
>  	wdev->data = of_device_get_match_data(dev);
>
> -	ret = platform_get_irq(pdev, 0);
> -	if (ret > 0)
> -		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
> -				      dev_name(dev), wdog))
> -			wdog->info = &imx2_wdt_pretimeout_info;
> -
>  	ret = clk_prepare_enable(wdev->clk);
>  	if (ret)
>  		return ret;
> @@ -358,6 +352,16 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
>  	 */
>  	regmap_write(wdev->regmap, IMX2_WDT_WMCR, 0);
>
> +	/*
> +	 * Request the pretimeout interrupt only after the clock is enabled and
> +	 * the driver data is set, as the interrupt may already be pending.
> +	 */
> +	ret = platform_get_irq(pdev, 0);
> +	if (ret > 0)
> +		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
> +				      dev_name(dev), wdog))
> +			wdog->info = &imx2_wdt_pretimeout_info;
> +
>  	return devm_watchdog_register_device(dev, wdog);
>  }
>
> --
> 2.53.0
>

