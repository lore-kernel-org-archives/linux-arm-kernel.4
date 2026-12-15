Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FACE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y0xnG0zK;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wjIkqliz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cHqxwFWGgW4iJ2wnBjb6ICTDK2skTc6Wlh9baVU0/SU=; b=y0xnG0zKg0b6I/xZrqG0p0HWYO
	GUSfGUrhm8TyGIp2NiCXszUi//0oYNhnEAmAt4nCO9HO47/hWK7lkEWs+DZqQZZ9sUcb+FOPzQJqu
	CBGEza5zM52fnItD1P7708uJudVeE1tmunNa0KIDgKGLHka2vi/5k+dAca2X8j/rGumF7hqpgk9g7
	zNbVN5QLZLI0/qL55yPepk9sfLB5ARik99UlX8lCT1fNICPHXKSLYQ5dBIvQnlJRGRUo8/Jj2l7jS
	x0BJa18GhaifyKfnFvgizIH8ZuwhwqNiubDmmi/UfqdU9wA9d7zX5wPYo5LCwWK8XUO4WO1piKrln
	yQ10isAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY3c-0000000BRd7-46GW;
	Tue, 15 Dec 2026 19:19:28 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY3Y-0000000BRbl-2iyQ;
	Tue, 15 Dec 2026 19:19:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LdtmV43Mwh7wKUj3+dbgcIDWoEvqS3RgJGFfAhokP1ZntxCYaCOxctj/yMLCIVoR1DZxwtbs4MamyiKlxOGWJSVJqf5tyBq2De/XrGQ8Fs1yvgg/mtQwwhU1xlqa5MzvIIpLUQk/QZu4M+u8W1lgkt9phK94MiP+z6eCVFubpGDIu8SvlKN6qJ0ZExuCG2YuWSYN2flFuZQoq0TkqLlqEC11Y02KaeNTxpejuJbzagO9XkmKcF0slGLFhYJcTXKtsF/lZ0teSW9i8wdpKcSGXninS70s7b7H7QI6KwcRBKAA61/QvKZT8hWw2PXvHKnQOt7Mf6sCB41TbDAekPQCyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cHqxwFWGgW4iJ2wnBjb6ICTDK2skTc6Wlh9baVU0/SU=;
 b=KvpuBEei/fEseCyfL5i3jlwL4spQ/547snZItp7T+ndzTBCW0Yk4PcUjtKIbhpMzEJ5APbPhkrB2q93fyPCFaI4mmmAiO014GMv7ERz5xp2tdX0jDDgZPHeWhPM/qDMYyjeyIhRx2XPiLYtESzEnZQNtmGcMIJkw7t6VAumTyAySOu5rfoVXf+t2UCCtBy36+KmMnfjnngRwKOcHPlBXiC7XbtJcka+mJmCoXkuLtngE+LZrzK8tYMlD6Z+0RNti1SlkIkbq26XpSwR1iNS1G6qIJLgs1BGnmNcCvlG6MdY/ZAz9wYLmXw6oKG9I5h9kn+eeRUeTSImLR3dJDnlF4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cHqxwFWGgW4iJ2wnBjb6ICTDK2skTc6Wlh9baVU0/SU=;
 b=wjIkqlizJWc3XjaHP8oGT6VkIjrWJvQmcp4SgswRMp5CSx+FidfXW1yDDWxWizrfr5Vob8mJF37UKmgJyN6dRUKZUtX6SMMijWE0eLV/f12V/rDmBADl1bLD9XvhwVpLOguli2q3LvRhE/GMUk1RLTCBV4Pe4+RUHQytUwxL631BLwJ5iRoYL7fj+O40Njva57mmADZd/+mV/NsxXqbfxg2hXMeit1aYIi+xfu0F6GM+GdvChpmjj9KVgIRhDKmzE8YxeIPT/aRiVB12gbku+1jNUOIWXr/4DCJuKXSmsUhy+farYkgr/3vHVSYvVqmOi8XRppikmMn+V+2w5YluvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU6PR04MB11205.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 19:19:19 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 19:19:19 +0000
Date: Tue, 15 Dec 2026 14:19:12 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, ray.jui@broadcom.com,
	scott.branden@broadcom.com, daniel@zonque.org,
	haojian.zhuang@gmail.com, robert.jarzmik@free.fr,
	amelie.delaunay@foss.st.com, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, dmaengine@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH 1/3] dmaengine: bcm2835: Unregister the OF DMA controller
 on teardown
Message-ID: <ayGSsJYws9R2aNOY@lizhi-Precision-Tower-5810>
References: <20261210115256.122293-1-202300460064@mail.sdu.edu.cn>
 <20261210115256.122293-2-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210115256.122293-2-202300460064@mail.sdu.edu.cn>
X-ClientProxiedBy: CPH1EPF0000054C.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::657) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU6PR04MB11205:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8cebfd5c-b542-4d73-a28d-f66fa37956b8
request-id: 07ec7463-f842-447a-0c47-08df5ae0513c
X-MS-Office365-Filtering-Correlation-Id: 07ec7463-f842-447a-0c47-08df5ae0513c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|23010399003|1800799024|366016|7416014|376014|11063799006|56012099006|4143699003|261009223027099003|22082099003|18002099003|261021123027099003|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261022075727099003|261026140227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: iz1X2LTIW+BEOm36oXnNgohj+ESIS4B5d3NXBPzRky8DF7k9Tl9/KdMjnEj92Hj2qGO5jUoo7W7vi4VJQZ8atK7MroHD2wWhf486yv04fv65pc0MBIeTTP1jqEvNtksu2sj06lhLEttb3MtK/gwL0V+zN+YkHMh5NgI79oRvF9oBlF74rgWCIVSmLmTX5skgkKDzEieMQLzSGQjA4oarfWT9rndBjc98mvWmw2H1cqSYXiX1jQKyvxcbCwK4RWCa6Stp4mB4qMcP8VDVcR5FMbxDCME5WoOCeWyihAnCPmDcHpGf77mptsUiy77HPFEc53qhyYiVkS5aqQ4J0q2i3Z2Wd2ckNM29g1Kzq1Pe4O9QoftLoqZXKcHiJrkMpkiYcfhfem0eqf31VdBCdkvsiNZFfNlkki+zRpOOxpfrbbG/Tlw1/ISqCF4DuaJOLmVpV7gzEeO82NQV9bTOm1W9UI+0zuJhWIPR06SnX83FDGYmEQM/+20Nw6cmLWF+1l204/mBLzKa4CinsnlqyBl07BTXqB3foqLYESEewEkqB3/eNc2hY0LfvsLNI9bjIUmP6I8dOr79rsCA2yDhvbObH6HlF+JD2Jwz2RlwWflZH0BdAUxjeNg1pOQqYIrGbSH8+NBr86Or56EnxxwQ56lPa30WsVj7q+f5jQkzImSvmsULgmjSZcAZPNNe6LtCzbQAacdmM+RcaomW21B4dMDbKMkQp+Kxv53PKn7kjs+oFnk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(366016)(7416014)(376014)(11063799006)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261022075727099003)(261026140227099003)(10067099003)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CMNEqjzsNFrIMBUfug/VKzw7OCU5zAcICrRapDGGN4IV4vuCjpzOuaHmHK79?=
 =?us-ascii?Q?ghPcF2dLI7s4RiK0eZmlXrwJBS3sxsmqrowgvzLIC1A087mANI8IZZlSfdSo?=
 =?us-ascii?Q?qUHMJe18WYqFRgMrVPP31CL268j/gQW0oDVQF/pRglUuPH7+mh52NKLumEp2?=
 =?us-ascii?Q?CgGBlxrx3TN55KqhNB7xrYMUmQXR6SChZExUTUT0IDJwCic+lL02bDKHWME8?=
 =?us-ascii?Q?Y+YZLmM3tV8Gb28pRlWfLMV350YqUaMScj2llvwz9+FnscTN1JJg81D+IEcO?=
 =?us-ascii?Q?c84RvA+6D8wr8RJKC9qqEm8IoVxmBV+L0AAjOqPBDYyTEXK/H3rNqX9zIT57?=
 =?us-ascii?Q?+39PfHYdk53w2Cm3/uibch/UT+Io5CW0J4p6Xr8OxAvtzXdpXM1q+JnPi+aM?=
 =?us-ascii?Q?Jr/0hOilMmnNRMiPrKTCMxMF7peYl46DmkNIAd6gAwR4E+iXXr5rGRfzNu+v?=
 =?us-ascii?Q?pOaxjgmGgtmZsUkzsccZgcFmw8WBwjQn7YLcfuMmwjVXwKcerzaSnlPmkDu0?=
 =?us-ascii?Q?SrXQqUc65Q/lqIB8o11eik+5F3+vWOSIIzNzwz5X3nOJRN8RoDFLOdgpIAGs?=
 =?us-ascii?Q?82nn0fuSHkc0QL80s0LTBpabpGDetoXmlxGB1bQ23ey5cmOOTamavZWf7InA?=
 =?us-ascii?Q?v5bXuJ9TtxnSvZfxfTjUx9hXvecbsw/YN0O8pcjsLmuo54k2vC424MAxKspU?=
 =?us-ascii?Q?MtaAIYX3urU6FADNdRhGsGRTKrX06wnGobwIx3Su/B+zZBBhz7cB5UicKAP6?=
 =?us-ascii?Q?AvhkoHz5A3ujD91j6OfyiuITeX63s3Hy+QM4p9fet1bsc0ihsNszHGusvsQt?=
 =?us-ascii?Q?OTN0beUu0dDdij+UsxS1IZhQcbD8iMXUNamiLC+YMzvaxRthxb4jyu/VLh8T?=
 =?us-ascii?Q?QShxDNPTd/p1A+zZDuTADK5XQXbLBejMtJosTZczyAXXK/MmT3xewOiYoVbR?=
 =?us-ascii?Q?8Yj2evyucPCGVweGUbifjQA3zgtlRuaWDCGwEBVIFNlWNWoYT5VH+KgEJjFa?=
 =?us-ascii?Q?N586JXDCRYFDMsNCdldWtjh/8IJ8HiXkSuHLx1NGxm5F4zsZ2eyV/Hp8uftk?=
 =?us-ascii?Q?8eoFc3+MU+A1ykylVCsjWsgpP5EOZrUF4JxMet/gwear3leXiLzfU9hJBxlj?=
 =?us-ascii?Q?bNsI8ewpAG/TEadCsYlhugj8LTNU1eRCYC0pnemASEvB52USQPG1cacG4a5h?=
 =?us-ascii?Q?GMUn4TnrZVswGxH/nAmk18ZtDT37KlINFRPjUAPaDtjefRZ+/wdIdCRJEL/q?=
 =?us-ascii?Q?zPjJ6RMtnPrGm217/xAy9B460XjE36ylvGxPqGq/DjtetFx8cPRK238q49rz?=
 =?us-ascii?Q?gxKggHtnbppiD9mMrlVtRIJ0oSR6PHLEUiBxvhiMIfiZkCR9oR4AlgH6FCni?=
 =?us-ascii?Q?11xTUXHge4g0ExwUYTeIKOh7uusRsNCpf6dBF5IYZkox0F4dUrF7/KLNM+aF?=
 =?us-ascii?Q?amElWselU23Bs6XiMi44N0PUeVelkCLYdoPxnyy70z6Bsfj0hVzjkV3idYl9?=
 =?us-ascii?Q?BRmuRX5MfNUBwbZmDiU0PIauQgJWAt6OS1jhYe3qiA77bXF02wy2wqIKBkIw?=
 =?us-ascii?Q?0qMO1qbX3IUNsSXsNh7jYCsHsIgbnr9jpMOXCLzt39q1LWOgDlrI4S5gs8Rn?=
 =?us-ascii?Q?nVjh5IiwvOLA+X1h0ONJhZAYh1EDyayAvaxvLOL65CkiECihh4oIHBUznzrG?=
 =?us-ascii?Q?g3LTeewZHCOvBlCsspaPDhq32u3x8h9XlJRlogW/FIjWxYF5OmRY/BdAPGV3?=
 =?us-ascii?Q?dedBt+6jzWB3FTuIGPdawzRUynotgQzjW9Vetphh1o6gtCFdEKFg?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07ec7463-f842-447a-0c47-08df5ae0513c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:19:19.2917
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B0Ld5Vp1MidNOVKKDmYue6V8JXxIn5UabWHABSJj0PG1mJQFO6lNMlLjROxz/zTv4454Q8bRi29mvD5onNsQHAvbUKRKUrHLB0Btu6D/35xiIhzq6pJzzFCFDC6ib57m
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU6PR04MB11205
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_111924_695588_26362A23 
X-CRM114-Status: GOOD (  17.86  )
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

On Thu, Dec 10, 2026 at 07:52:54PM +0800, Tian Xuechen wrote:
> A failed DMA engine registration and driver removal both leave the OF
> controller registered after its channels are freed. Withdraw the
> controller before releasing the channels on either path.
>
> We found this issue with a static analyzer we are developing to track
> memory objects that escape to kernel frameworks.

Needn't this paragraph.

>
> Fixes: 96286b576690 ("dmaengine: Add support for BCM2835")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/dma/bcm2835-dma.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index d41b0f6ec427..aaf67f97ac6c 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -1011,13 +1011,15 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
>  	if (rc) {
>  		dev_err(&pdev->dev,
>  			"Failed to register slave DMA engine device: %d\n", rc);
> -		goto err_no_dma;
> +		goto err_free_controller;
>  	}
>
>  	dev_dbg(&pdev->dev, "Load BCM2835 DMA engine driver\n");
>
>  	return 0;
>
> +err_free_controller:
> +	of_dma_controller_free(pdev->dev.of_node);
>  err_no_dma:
>  	bcm2835_dma_free(od);
>  	return rc;
> @@ -1027,6 +1029,7 @@ static void bcm2835_dma_remove(struct platform_device *pdev)
>  {
>  	struct bcm2835_dmadev *od = platform_get_drvdata(pdev);
>
> +	of_dma_controller_free(pdev->dev.of_node);
>  	dma_async_device_unregister(&od->ddev);

Use devm version API to fix this problem

Frank

>  	bcm2835_dma_free(od);
>  }

