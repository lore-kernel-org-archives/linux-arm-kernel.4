Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308B5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wFWwWaVC;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XtoBGxYm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=57+nMLVZRDs8b+DXRK6USA4GPiVsMQYU6XzkUZDA77M=; b=wFWwWaVCJIWg487rFLW5XfvRc9
	gFDpR52ybbP5lg18MTU3PxDPQmqTU/K+bkpnmzNn1dNw1cENtYyM5Q6lQMtakjuaCKP2NpN6usDxs
	c0PuuNIGYGDUQlGOE7/N3TmR7pFvP7x6nC0s1A6tuQ5dyFSt7YM8jqvq3pKbxobGyLBuH9gNxqpX+
	U1D3bqnaiLf0L+Iu/+u5GSUVwQ17bOT8YUYD8I07+4XJlDhAGJsrrUAeaTOZTbVUsYUwYSDcNJJS8
	3KB86fXRMJNgYkirqV9852DnXv5EGc/atu3SYHlq8wGtslObnsLhO5bMcp94cXd5esKCAD2q6TSS6
	4+SMdJpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1pu-000000010Vh-268Z;
	Fri, 11 Dec 2026 14:43:02 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1pr-000000010V5-2mFX
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:43:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m8tlcRmZNrf65Wg+CK8ylbWlYFCp9lbitJUfY2upIQVl/8Vp2Y5YjimCMJa8DdOUq67kZeEkNxnDfcvWxpwNp/m439a4qr1Lrh/6qcu1fXd1i+7x8FKXTVinawQMRuhQ6QRZimfu2drXGnRV/A2/5Tkn9JjJwBSxCj1WcYvJwg7D91eUzlvBTdaPU0iO2iUL+DsEPwzioF1BupjcuimgLohgUNQhfIC6vd3zKhESx9m8VqbO0FSwX+OeVZJ414+7IcyNH/4fiTJS6ECZiGKFAQpcxJdQLgaGMhUmuBXnwArv0uaC7wG+xshUDjJZQqYEnatW8UcW2fCkm9/dwYZtUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=57+nMLVZRDs8b+DXRK6USA4GPiVsMQYU6XzkUZDA77M=;
 b=GVm7uVmqY621yCZCL379zYEFdxmmmJjwpgdVXGQRwt72QP3jSdXKSrpWD7/OqbDfzCMTSBPawKH/dfp+MAXrdtJSmDZ7p5A1Iip4DellHmI609rJAZUOLGUzeSGoITtTrtemXR4GrjloHubwSbXbErca5G4ytkXZR3wc1a6AwABgH0M9G22NSyU3lRNgwTsuhS3dBi2iOd2mAiYInXxQnxb7Vnu7a7B065Y6piWZgpaHHGg3PFEWzIH+fXZ3rkus1bsMTuhi0Pqn0wZRzBhPzY5Sym4Z21I3m9CT5dYwQ/zlfnyq4MBV0nhjKWfP++qenozGpTb+Tvq6hSLMV1Paig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=57+nMLVZRDs8b+DXRK6USA4GPiVsMQYU6XzkUZDA77M=;
 b=XtoBGxYmxCZrm6Bh7KU9SrZFae3jHmzw6ZfHrZlQBMf3h7y3oyaqa/tjlxY+hTL+Vbjt8GrjH+eiKhr24pstmXFwWzDYf2KQsP0+XmnOiLgHNDZFpp+hliFLw7SveA5XSXkEvFZOTopjXVGYfLlhhSGT+U3wikjKECSaKTezLQbiPpgVJFs+OeVfuDzW8kNiuUzVPNaJi1lYukLfbMUSl6R/JHX7WxfSbOdTyggFc1eoKd9LdJy+45NqInA1Ka6FBMsGVniCtQrS8eoqcA2U5+hBo8sc0eV/jp11Ezalsiln0qdOgxnTLmoN//Znf4aGWy2tGqSVG6MnRklb4adBOQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MA6PR04MB799950.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 14:42:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 14:42:54 +0000
Date: Fri, 11 Dec 2026 08:42:43 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Golla Nagendra <nagendra.golla@amd.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Michael Tretter <m.tretter@pengutronix.de>,
	Harini Katakam <harini.katakam@amd.com>,
	Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, git@amd.com
Subject: Re: [PATCH v9 3/4] dmaengine: zynqmp_dma: avoid duplicate probe
 error logging
Message-ID: <axwL46hpNg4XG_c2@SMW015318>
References: <20261210-v7_reser_series_adma-v9-0-381e4198ffe3@amd.com>
 <20261210-v7_reser_series_adma-v9-3-381e4198ffe3@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-v7_reser_series_adma-v9-3-381e4198ffe3@amd.com>
X-ClientProxiedBy: PH8PR07CA0025.namprd07.prod.outlook.com
 (2603:10b6:510:2cf::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MA6PR04MB799950:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0779d699-2d1c-4ee7-a1fc-02a43c940977
request-id: f52f3273-92a9-4a5e-fd72-08df57950a22
X-MS-Office365-Filtering-Correlation-Id: f52f3273-92a9-4a5e-fd72-08df57950a22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|23010399003|366016|19092799006|1800799024|376014|261022105027099003|18002099003|22082099003|10067099003|261021121427099003|261022075727099003|261026140227099003|261021123027099003|261028144727099003|261102123227099003|56012099006|4143699003|11063799006|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: hdp0xc0UqFd9LtK2Hh4o9dF+h9QDyyYqU8j1XEwkHN7JKdFv1yxuVSbllvb1WrgRC582/opjzL57wggHkElMJhWV8LukXmzY6500hsDHW+/9Uy2RDfjdLaPhtBrt5MDrfrRvtKhJoagU2PgXFHerAaHuMQ+q9+WjgfF0FEjjRn76eORSRh3PUkiAFo1eWEnYlsuHOEGNEPtiEYLjWKgqqvlX1VojAADn4mgSLWn0Mgrz6kXgNhUEkTz8ieML8vuePpHpd5v+2Brn5pHy1LinLjpWZj5Ppe2z0qC6hfrgYwNfiShUB0lr9ZVQZ5PdkZP1hSsRRSbJnPZDsuuMY3gnMiK1N37t+/qqrnYKIOHp6rLTrQaQv4wZ70kGwhsekHmnh7yREjOzp44c7OCLJXfDArZtGQBacz2LXAb1rFIn133BdICjoNrE0q0I6TvdvutLn2VXr6r9M4pKmC2W/maVJUzSOFXYhtcFxz0ckiGg41zA6hxuE/i0DL5rZ8UtHPbfro9/Evj2gjb6mJpO+ANGhpNfoooCvbHve7/rQu2Gzkw4cUb64G+r14cG7JsXUL9b9KEm6qkUdr/hVnIqjLqaL+B6fVFItwJbJsEBgC1n5oOKqJA3YAT+QMqmYBgfGIQcgaFrkOgd1VpchqQRR5l7GrVvZy/q6URf8t6PmEuC2Xk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(19092799006)(1800799024)(376014)(261022105027099003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022075727099003)(261026140227099003)(261021123027099003)(261028144727099003)(261102123227099003)(56012099006)(4143699003)(11063799006)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wLyizwU8BDz8WFxwGjzrDLzUanxujPgq9Rx4IpAPIaUUP0HDUwq7Dv03Q1sb?=
 =?us-ascii?Q?0axGvHB49EBW9c7prhcupE++kpQZCdT1XAOW0SA5d5vbMIqMoJPQn834+Pcz?=
 =?us-ascii?Q?qfwPJ6lkPXxtyj6BUGr3fTXWyAdoGCAk4vnEPVbsLQEoGUe5eSiLdKW1JVut?=
 =?us-ascii?Q?QAVv02Sf99TooP5SmSYatEGn6CWKmPyuHEDqFazfq7Nm1vuw49fqhJI6tEU0?=
 =?us-ascii?Q?oratZFnVobVbNxcRQwrBiKo7xg+mRjzsC2TO0OfVMbOsMMxZ6oTw8dmObQ/u?=
 =?us-ascii?Q?9dWuis9el5MTnE0egAEcJOU1BvGw7lGeqVpxhWcax/+nfOgThKjpCmZNQP5M?=
 =?us-ascii?Q?mLIYki/7Vf3APdghNpxl0HjOovtV9y3s/PcgMAJG9gTTTtb6JOXEUZc2elLY?=
 =?us-ascii?Q?pqOyEFZptGYDeOnQEi7Mw+sGlA+e1kx/2izE+diF5Zsvi0Unpg4yA9pGJ3z4?=
 =?us-ascii?Q?6iw5D2Yk1jtp/x66Xi+vYRCVf9cMqACsRu4wsYIRtHEuyAyg54XKShC81UDL?=
 =?us-ascii?Q?7xSiDkuLT2db7CDkpzha+IY/ExjsyrHt+mNVoOei4IjDvEK4lyqnsISyu+K1?=
 =?us-ascii?Q?p9EQX8DXIDUKHHn04iLggIAWHzvtsxqiN8GFZt8ORWCwqUpBUa9tHOnd6em1?=
 =?us-ascii?Q?apBuJ9kjbzPTLTs55Ac0b4tZ5RSrkankeO2OVfUiva0oK3lA2HQ4cdxIwZoV?=
 =?us-ascii?Q?AnDL8mlJOVBJXObAiWNzPLrXQE/qLXJR1DnZMGHcfqzFDXbZiOf3FH89ux1H?=
 =?us-ascii?Q?bzHUrRtgXEMSisTEv2pHHOzyBxtJRtlUMzrCG7HyxQ1q9O3RHHCHiggWzPEQ?=
 =?us-ascii?Q?/2hPoxg5zoo0z43+HIK0fJWZkAzgeT+hWJSzb0wJB96nTPSWRfZvbFWqhAkm?=
 =?us-ascii?Q?+KVCkI//XSAja150rq/hNdEj5p63OE9su/akhSmvVctohqWjwFtz6CnvG6UO?=
 =?us-ascii?Q?3NeSkcPwVrSkoAfkSpQN4cL6lpQXmggPWj+0Dnu01vhftcb5gtuu9ZxkEzfI?=
 =?us-ascii?Q?e9rhd4aXXWhPFshrPQ9X8T8kZni6HimudZnQ3SefRBjYfs7Vb+rhsQW+PsRR?=
 =?us-ascii?Q?FwpaeFZCKXG+bNt9nTC2DkaosqbRtDEwkLCMbi6H301gIwLgVQzK457gCCLv?=
 =?us-ascii?Q?vQmj5AI+hXsgpuJ5oGDyqRs5AdSMyrzuAW1c/w76Vn+v4mHNLwlis9xwulkc?=
 =?us-ascii?Q?GrV182cpFEWUNFy9b6cme4CRBSgqyqjKUuEaf8+CMYQIKyfKWtGWiIwiOxYz?=
 =?us-ascii?Q?l79XHhyiA4vBMEKNypw3QLXDfyvwdwgsUA4ZLg4VgrzHgVsfeajTbyL2T/vv?=
 =?us-ascii?Q?9Wrm3sYhHHupFdvoVhgdDDCxREgB3kbzq6OF47X37jOcP706WH7hSKGmbiWO?=
 =?us-ascii?Q?/7MNDy8/T7vyQLC9udseLKL6RukbcNHu+MVxI4VWECk3u1O8zH/MjkKc/M+3?=
 =?us-ascii?Q?3715M6mVfxpivdCnru3RLR3pDiINVGtSsjdI7HWDeGVyXUQnjWheTRb2Qp6e?=
 =?us-ascii?Q?qVaxHnwBQNf6gjq2OL6rtCXv/ixglRdE7t3YZspzVHbumsvy5VMtYHJCXC/I?=
 =?us-ascii?Q?kvuC4R9zaHqBLALJLyOopkg9DJEPp2224Y/aYkSxzQYKcgpPobzegZO42Yz7?=
 =?us-ascii?Q?WZfSCVBcctdzZ8585MHFIB6+gvuo2anyqpR4DzU1o57gxRT5rjtnii824sja?=
 =?us-ascii?Q?+fUvbQVjYuIbFafoNEbeke/j+FyZmMcBpsWSRwP+kq9Lw82ivRz4Ogecqcox?=
 =?us-ascii?Q?Owx4Twcr5g0Bf18c34EQmACFPHaeNlBe9V/oAzZZpoYMN0BT89EG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f52f3273-92a9-4a5e-fd72-08df57950a22
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:42:54.3735
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QQ7tmHUwkZgILnn9eBiwClKyvqTbywK59DiCXXz9LjcLyNPp4U1G6U2Cf6oNm90e3bEx804Sm8ziartsgfZRUIncJLJYf5xP4ItkGNi0nBdivH8+akohFuJUpvfLECjf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA6PR04MB799950
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_064259_702266_FB2D3CAF 
X-CRM114-Status: GOOD (  16.48  )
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

On Thu, Dec 10, 2026 at 02:57:37PM +0530, Golla Nagendra wrote:
> Failures from zynqmp_dma_chan_probe() are already reported at the
> failure site. request_irq failures are covered via devm_request_irq()
> internal dev_err_probe() reporting. Logging the same failure
> again in zynqmp_dma_probe() adds a generic duplicate message.
>
> For -EPROBE_DEFER, the second dev_err_probe() call can overwrite the
> previously stored deferred-probe reason with a less specific string.
> For other non -ENOMEM failures, it produces redundant error output.
>
> Drop the generic caller-side dev_err_probe() and keep error reporting
> at the original failure site.
>
> Fixes: b0cc417c1637 ("dmaengine: Add Xilinx zynqmp dma engine driver support")
> Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/xilinx/zynqmp_dma.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
>
> diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
> index 3b7dfa53f972..556b667f659e 100644
> --- a/drivers/dma/xilinx/zynqmp_dma.c
> +++ b/drivers/dma/xilinx/zynqmp_dma.c
> @@ -1140,10 +1140,8 @@ static int zynqmp_dma_probe(struct platform_device *pdev)
>  	}
>
>  	ret = zynqmp_dma_chan_probe(zdev, pdev);
> -	if (ret) {
> -		dev_err_probe(&pdev->dev, ret, "Probing channel failed\n");
> +	if (ret)
>  		goto free_chan_resources;
> -	}
>
>  	p->dst_addr_widths = BIT(zdev->chan->bus_width / 8);
>  	p->src_addr_widths = BIT(zdev->chan->bus_width / 8);
>
> --
> 2.43.7
>

