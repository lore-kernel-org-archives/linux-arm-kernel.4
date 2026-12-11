Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BD3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 20:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HNOIxBVV;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BAFshMOz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+hsHtFJpfgBdt/ADu0FCt+HTnJLpY2RQVdbHnRvMIpg=; b=HNOIxBVVgi3EgouQJMG7Pd3izN
	QpatCwYAq674kiLQAbM+FO0H0pxQICHDROl4s+nWFyvBIbTjGILekTbREriYSu9siDjnuzPlMbsP5
	P7Ux2vFkJz8D1p/LKlfvr9Hto1506L1A5yIQqUJCUJ8OS8TIgWNZ+z933j9MJW/gbBih3XYtVQLvd
	RsEykeYeW6STGAnS57rMt0FBaRIuFLG9eRVkkZ/2SQYwFMc0I4FZ6H+lBRAtQmsmxvwE2jJbotRHH
	E/wIvjr0sGmZTUos+yFoY/QvEioS/fjTQPidb00RAARdPPlXzBTCmFxoRaEqI/KVWXQRP2HrWnxM2
	pk/sqbzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6qx-00000001sT0-0Gm4;
	Fri, 11 Dec 2026 20:04:27 +0000
Received: from mail-francecentralazon11013028.outbound.protection.outlook.com ([40.107.162.28] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6qv-00000001sSK-0tYA
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 20:04:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yN3d+6mxhcIB+FxB5fa7lQiMHtdUAIuOMDeazDT8NzYo48MoA9K/0+h3bdZriUBMIeKURfrt9Z1uhfeSJmAssdVD1nue4jtMTYU3AluFtmTDoyTNNWDCATlj8wurZpQjVo12uv85KKq00osfoA88RznqZuEl7QO6zThkQ9aOI7vf16aHMceYWYF6EIbFtgYu21mPFLNZP9ULGrm6R4jJfAIbMpFnLJA/EwkOMzNFf16B0uXKfSCLO8a9koxw44c/YbzZm1MSaSpfBkOFfyXa+g/1AKYZHOndNlA+RaPVa6UiPcQTCOzgCVbm//RFrV4KZx/cHgK9SwQtoOg+PNhTfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+hsHtFJpfgBdt/ADu0FCt+HTnJLpY2RQVdbHnRvMIpg=;
 b=R7oJW/YQSneCqLYgL9ess1YAcmioxY/MlRtiShe7bXvuMyVcijJMpJreQgj8g8IrQp10+OWJJrqCcgfxB/9B97XeOI/snog9e2xSMVDG8i75hcjjfelpHLkOz3avlIrN4J0YtvaEVs1RXZS4GgU+iG2kj1XC4JKOVAqfeax3vGoADuOLesLZuMXUGqSE6+Vf/kXT7w0iAAnqQPWC8Yn2n3pYb1uCBmbsVyLE08V0hxVsHodHoo/hBs9rZQMBntl8birTgbLVXiVByzL37lmgqQp00m97NflP2sGNjbFe/MhHt6LQTk6Ueks7Y+RwtnGjYBOfKSpe9rs9n7Ms7zscyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+hsHtFJpfgBdt/ADu0FCt+HTnJLpY2RQVdbHnRvMIpg=;
 b=BAFshMOzYhmUBCNUBE2J9Ah1/b2jALUAwMp7tRofDX6AdEGAmjUoFsmwhAJAjrob9r9L5udy0EgpR9jPHxRi5lxd3uVOf6aL7oRQOJRJQjTC5ghRv1ocPj4TCPxuIrcwurr3zele0b23zw+7S61nx04bHFUqMlBZZFNR6idhuXeiEcjfmCjtKVYQ7W99MUKM/dfQN3wRwHKGLedKC1JaO5k4YngOPOYgdxjL4l81O5Ze/hVC/iFjrcFfd81tVf3QjUOY/yu2Utdp5OAQL45JWW4roib11qdv392ZNgrupdcBuLy44IXLSD2HnbBPVSuIFjjT5nhtM7XZf1pwGRPy/Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GVXPR04MB10634.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 20:04:20 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:04:19 +0000
Date: Fri, 11 Dec 2026 14:04:09 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: shengjiu.wang@oss.nxp.com
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Robin Gong <yibin.gong@nxp.com>,
	Lucas Stach <l.stach@pengutronix.de>, dmaengine@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: Re: [PATCH] dmaengine: imx-sdma: Reclaim descriptors on idle channel
 termination
Message-ID: <axxXOVuiJGKNtg0L@SMW015318>
References: <20261211080043.2727148-1-shengjiu.wang@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211080043.2727148-1-shengjiu.wang@oss.nxp.com>
X-ClientProxiedBy: PH8PR21CA0020.namprd21.prod.outlook.com
 (2603:10b6:510:2ce::27) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GVXPR04MB10634:EE_
X-MS-PublicTrafficType: Email
client-request-id: f26fc1e3-6d38-4f3f-98ab-789504b9f8db
request-id: e7d683af-edbd-46e8-2976-08df57c1f11f
X-MS-Office365-Filtering-Correlation-Id: e7d683af-edbd-46e8-2976-08df57c1f11f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|19092799006|23010399003|366016|22082099003|18002099003|261028144727099003|261102123227099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|10067099003|261021123027099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: i+6qCzdUfgGibFK7wfZNpkwpO06CEEnZr6F6AlhpNhlJzyvTacgOGWqY8NeqxfFkLLYGkQbl/ZxYBFRPHTDvQUqKRQAgO0MuDT4lb2Qm8ufgo3iGVQv+4Fge8FES56ku/mnNINvCo1+wNHKjrZK5rHvLzSFw0/VgEOrtmt41mx/RW2ZcCiXDQesBfxvnpjjnjkb9WzXslyu5jjQHQ2EZmLObm/iJPee7DuLWzLjL+wkrjYA1aJ8OB8B4VYIdebEpjOtT74w0zFoJo8fk/ZrsFiyZ1lfxIRD5JbEqPaAwE82fBc93GwoPTRv7j4eEyl/5iiwPhgH6R7DdBZWi9kg37+d1kJdBTlaCMEHo431c8WI/M8nfAMr/rqBHjgnVhglaWRNfh1wPSC8txg7oPBlvqzyF02xd4CvbguS3RdpTYNqmmEKPI5/Fu3KXcBjp9AL4hlzLJx9R4vIOhcE7h+npKl0xmOSG5XJY78yjpeoYwuBl4tBWtdJ47Fq5FvnEpmyxLrjpEmQt8zNAeuiAUDfRP0MaC8cai6fcBOgXmB9YHP6DUBVGaPWhJ5XXkhUF7iYcFMvnwrFtaWQ6nuIIqqHkDpRuuCff7rR5CfbfRMJ7vqhak8KlkVuAz55GZo1WV8MZ
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(23010399003)(366016)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(10067099003)(261021123027099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nwXp6DiMZpWXCgEiMtK9gVaDyTOSwP/fueFhsF8JBCxs62PUrXGx6iRAXLUE?=
 =?us-ascii?Q?qrs50K4ySy1kA9qktUhkvARXlODo7gANdlfas4eSvfYyxiY5HNiBKSa14wb4?=
 =?us-ascii?Q?1KoBsH9LH7bryOye1n3BTBOfZC4DeGi3XCcN/Yn3Dg/MolX7P2ml1pgczvpl?=
 =?us-ascii?Q?KEBfPYi61waWpf/RddSae0tsQVJSOkUdgSF/OmutnCNAkWC11pjPNc2RbLnR?=
 =?us-ascii?Q?SgTAZepQF1yFXlXpolvoSt2bNQnOZC4FJKR9y1tIJ4HrHAlHGh/Z2gtzrx65?=
 =?us-ascii?Q?qDUnIj4WcLwT2zU4VfQhbqHtOuVj/T7Uf/ZdnULgVvSJDrS2PM98kmvJFZf6?=
 =?us-ascii?Q?N4644o815LzsZcvR9wb/SX+yf1dhEu2X6UZzQx7vtPFDNGb4tKz6SLhLK4RG?=
 =?us-ascii?Q?t9PD6vdmcQFl9FfFWQY2Pw3JAaTFk8O1IWbIrL0AS6mxWrFZxP3l93IqkOez?=
 =?us-ascii?Q?ZBeAeWVzUpHGmQtKxgLu15geSobBP+E41n8yoQu0Hr1XUvibCsleP+dlmhmE?=
 =?us-ascii?Q?uxPGTZsDUODB5s1A+Oi4Vxn/+MNOANqqLRk+4/GUH4Hwmykw4GGd17VdJdeq?=
 =?us-ascii?Q?esu/9/vAiJWHHW+l0RLRrADUYMsnfkAOP60aIRJhLsc9aUwGEqFCMl+0dfGX?=
 =?us-ascii?Q?tOp4+KaKlbNBF7F7NEnUiSXThTEbFareh5fPmYs9lSHLaR2Gu/6GqojunoZq?=
 =?us-ascii?Q?3/LCagEEBNbbjvIHCVd/ARqbPuw1xwO/8mYv055xABYsBZ0vkJze/q44lNav?=
 =?us-ascii?Q?baHktYNXDPmCdLPdw9kLw89lbC7Nxw5wJ5gAK4+DGs5yJnAPjU4VWJDXmVN4?=
 =?us-ascii?Q?ZuDkXEsg1v1d8euFD7pNltb7EsZdAmYjQXe/yFUomSgEKtPz9lg4OeGzxjbU?=
 =?us-ascii?Q?hTYHMt2mGCc9I+UcGVTZxlU0S22RMBtpqRVBB4ov6UDQrWWj+/sBqGnnoW6Z?=
 =?us-ascii?Q?j8hLK6QCDzfyD5YhvO1gVkcOmf24e+VCZp+2umcmH/Uq/oSZ3AFFQL//omPV?=
 =?us-ascii?Q?e4AEpdrPEAN8bABS7Pjf/KJOogiN9MU/yGW96X07yo+NpEs1cliRDHjbXjTH?=
 =?us-ascii?Q?+Dp11I0I664blDm1o58E8V5uWm70rT4Zt03JbRhyGzGkPJ8I750bW1yJCD7H?=
 =?us-ascii?Q?E7iIy1iSpywdMSbcc689VpHmROIDRDf1AePrxO2Sh5VUm+itfgQaO/0j8S5S?=
 =?us-ascii?Q?tr7Oje9z2nXIM1FA5GinXEbOJIhyvDC+cH3uTFAbDGJH96IROIL2FF/XeUbO?=
 =?us-ascii?Q?Vvtb6ZIZ0K7OJBEd2Qe9gF5Mr/T3KbuSjjrVRD4oYt7rkZeRzqTkcKdthXAr?=
 =?us-ascii?Q?Fv50xJFVm0RzJ05XgD7zw+vBZWT9JuJLCW1mhiMftjPkIv22xQhCIXoQjcA0?=
 =?us-ascii?Q?DmXczg2P1Isam4PAW3ElqqtA96ZCZC2dlY9QnvznoNgyEucrN4y+rJ04+wJ5?=
 =?us-ascii?Q?YFTyl8BapUpnpZXfB87L3zKZ1/bJ824Bty2UXFXyE8gDMtOrJdHQg4hzc4qh?=
 =?us-ascii?Q?YzmfWGXguxypaibAxzDh8CrMoISAjZi2+4BS9e3mI0DgYGNGp+2UDbBxkmns?=
 =?us-ascii?Q?40yCNZ7q7hyrDks1KpNzq3Nw0snr3Lf5ZdDX46JUJ+wXv/fJieHXeEfUJlY6?=
 =?us-ascii?Q?ZVCwb5n3MAigLKh430raume11/FHsOyNoSUgtpnD+QWft4Cs0GnGt02xPsz2?=
 =?us-ascii?Q?P12U/SYwi97Rty800JKLvWYCZPeMOrXEfM3ZWS0q37ih814oKFsnbqEQzTha?=
 =?us-ascii?Q?GzWLZ9wEFVt9qznU4yxxvKEU4bXdYZiknZB5L8i9gyL6QK4AK1pX?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7d683af-edbd-46e8-2976-08df57c1f11f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:04:19.8098
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T6vgZlKhdMkFwGQETEEpKieJUJSJjtm7ZI9Rt1KM7wq4rfDM/sO53n8PAE2KJIitjdYzR8HojwjY9PPb1oTfOdHWYoFatxaNpvTLd2tsm9N4PNaWtAsqDocUNpgY95Yh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10634
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_120425_258793_61E9E08E 
X-CRM114-Status: GOOD (  25.64  )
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

On Fri, Dec 11, 2026 at 04:00:43PM +0800, shengjiu.wang@oss.nxp.com wrote:
> From: Shengjiu Wang <shengjiu.wang@nxp.com>
>
> sdma_terminate_all() only collects virtual descriptors when a transfer
> is active. Prepared and queued descriptors can exist without an active
> transfer, so terminating or releasing an idle channel can leave them
> allocated.
>
> Collect descriptors on every termination and schedule the worker only
> when that call adds descriptors. This lets the worker reclaim idle
> channel descriptors without requeueing it for an existing backlog.
>
> Detach the pending list and its stop-delay flag under the channel lock
> before freeing the batch. Wait for hardware to stop only if the batch
> includes a stopped active transfer. An idle-only batch needs no delay,
> and a transfer stopped after the worker detaches a batch gets its own
> delay in a later batch.
>
> Fixes: b8603d2a5795 ("dmaengine: imx-sdma: implement channel termination via worker")
> Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
> ---
>  drivers/dma/imx-sdma.c | 40 ++++++++++++++++++++++++++++++----------
>  1 file changed, 30 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/dma/imx-sdma.c b/drivers/dma/imx-sdma.c
> index 049d08ee9dce..82c6c374f1e2 100644
> --- a/drivers/dma/imx-sdma.c
> +++ b/drivers/dma/imx-sdma.c
> @@ -435,6 +435,7 @@ struct sdma_desc {
>   * @data:		specific sdma interface structure
>   * @terminate_worker:	used to call back into terminate work function
>   * @terminated:		terminated list
> + * @terminate_wait:	pending descriptors include a stopped active transfer
>   * @is_ram_script:	flag for script in ram
>   * @n_fifos_src:	number of source device fifos
>   * @n_fifos_dst:	number of destination device fifos
> @@ -466,6 +467,7 @@ struct sdma_channel {
>  	struct imx_dma_data		data;
>  	struct work_struct		terminate_worker;
>  	struct list_head                terminated;
> +	bool				terminate_wait;
>  	bool				is_ram_script;
>  	unsigned int			n_fifos_src;
>  	unsigned int			n_fifos_dst;
> @@ -1178,21 +1180,33 @@ static void sdma_channel_terminate_work(struct work_struct *work)
>  {
>  	struct sdma_channel *sdmac = container_of(work, struct sdma_channel,
>  						  terminate_worker);
> +	unsigned long flags;
> +	LIST_HEAD(head);
> +	bool wait;
> +
> +	spin_lock_irqsave(&sdmac->vc.lock, flags);
> +	list_splice_init(&sdmac->terminated, &head);
> +	wait = sdmac->terminate_wait;
> +	sdmac->terminate_wait = false;
> +	spin_unlock_irqrestore(&sdmac->vc.lock, flags);
> +
>  	/*
>  	 * According to NXP R&D team a delay of one BD SDMA cost time
>  	 * (maximum is 1ms) should be added after disable of the channel
>  	 * bit, to ensure SDMA core has really been stopped after SDMA
>  	 * clients call .device_terminate_all.
>  	 */
> -	usleep_range(1000, 2000);
> +	if (wait)
> +		usleep_range(1000, 2000);
>
> -	vchan_dma_desc_free_list(&sdmac->vc, &sdmac->terminated);
> +	vchan_dma_desc_free_list(&sdmac->vc, &head);
>  }
>
>  static int sdma_terminate_all(struct dma_chan *chan)
>  {
>  	struct sdma_channel *sdmac = to_sdma_chan(chan);
>  	unsigned long flags;
> +	LIST_HEAD(head);
>
>  	spin_lock_irqsave(&sdmac->vc.lock, flags);
>
> @@ -1200,15 +1214,21 @@ static int sdma_terminate_all(struct dma_chan *chan)
>
>  	if (sdmac->desc) {
>  		vchan_terminate_vdesc(&sdmac->desc->vd);
> -		/*
> -		 * move out current descriptor into terminated list so that
> -		 * it could be free in sdma_channel_terminate_work alone
> -		 * later without potential involving next descriptor raised
> -		 * up before the last descriptor terminated.
> -		 */
> -		vchan_get_all_descriptors(&sdmac->vc, &sdmac->terminated);
>  		sdmac->desc = NULL;
> -		schedule_work(&sdmac->terminate_worker);
> +		sdmac->terminate_wait = true;
> +	}
> +
> +	/*
> +	 * Reclaim prepared

I think the below make sense.
https://lore.kernel.org/dmaengine/20261104-dma40-fixes-v1-1-48c5180f5210@kernel.org/

Before submit, desc ownership belong to dmaengine consumer. terminaite
should not free it.

Frank

> and queued descriptors even if none is active.
> +	 * Collect them now so the worker cannot free a later transfer.
> +	 */
> +	vchan_get_all_descriptors(&sdmac->vc, &head);
> +	if (!list_empty(&head)) {
> +		bool queue = list_empty(&sdmac->terminated);
> +
> +		list_splice_tail_init(&head, &sdmac->terminated);
> +		if (queue)
> +			schedule_work(&sdmac->terminate_worker);
>  	}
>
>  	spin_unlock_irqrestore(&sdmac->vc.lock, flags);
> --
> 2.34.1
>
>

