Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE48606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Khqt+sC1;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MXSamBb+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nPjMyfAYudDoWFLXVbAWMnb8tek4X49/s3GXX9XoH5o=; b=Khqt+sC1XoakEzjDEsVvBDf/ms
	a4UOekxC2lSLjLLPQbDxQpbT1/xYAPX5e+Nc6DF06fX82zTs4DiPZlP4OUviPZrh1E9jyw2wbn79U
	NrAtbN7YQ6G6iAO4KxWXLoGGSHaHnvYPwjey4zs5rbGcP+v2VLCMW9g0K5FR1xi7cZyd/+Gz7XMTo
	8aJ0puFJtTyN2NVGa1fK4s197Z1z2iXpfZo/VFHwC9KQNTuA5/H7MPCN4kk7MqMT4g5xW7Dn0eAHq
	2jqBPQD/7pwAEaiikD+BzJrk52LXEYbnzpUuGJlbT5oRMSaLHEnW3WQlkWiYn7Gkx9nlrEXhUz/+T
	stMCOT+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabXT-00000006TPy-17Kk;
	Mon, 07 Dec 2026 16:26:07 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabXQ-00000006TPL-0Trv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:26:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OVI6XnSaT35PxQcv/p16aHkq31XFHYqqJyZIu9zfKOurOn7EUxg9xUest6ffGS4wKetALbRI96/RqZHF6eUS2SNcd337+J6XeJYoCttrlhNal7ZhR2+9+DOuN4d5khmMPnBwaHSw9f1urFPraIDAiIHWSZ3Yhn3x6Qk4gdhDLOFpVAMMQpnLLTokUN0hYB+Ol1qJ5zt+rP6SrxNW91bnMHyOoe5+qms85hWrOcxf77Itwg/CmrXCdvi4CB67undg38S+WK6ajlvrE8umHBSZBT0qz+rQGSDrzh8Cf5b6IeJAkhUnT+9kURUXLWvaZjmJ1x+qvIXgYI6+xFwrUhFFPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nPjMyfAYudDoWFLXVbAWMnb8tek4X49/s3GXX9XoH5o=;
 b=YRRv/Vcr7z2DCSugr+BCFp70nrg1qZd/N8yk3GREDHv/CzBKmm30LwQV49cHSJzqSIFHZJJ+tCP8waaHtxHgpK7df8Qm7OLoiuuNnVe4IZXvrqZvhmymCHERRa24iDsozBv22e+T8O9Uj7jALqmTAcCRxuNk3y9zRSciesLVJsqFLpmdbXHsfdg1F6YjFSd6JUE6G1kTI2E3+nTdemTPCBN9VvytZqwVGwJ1s9+oAWg4Ghz3Nj7FxJ9d+wnTVlAF3UfGTplxCeu3RS++HyqIzlHnYoIYELjNwDr4bfwKV+4cPuYooMNwx/TJ5+g2TN9elP7cQedHLPj6Uk/t22h5VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nPjMyfAYudDoWFLXVbAWMnb8tek4X49/s3GXX9XoH5o=;
 b=MXSamBb+zUCtmu3/YSAfmNgH3Z08bto7KEhVnAGxqTDMW6tje12NoyTKvTds8DAxSnkY968uG8md79buqQD+c2wCrixXQfi97n06fHqKTsRc7aurz510ZnTqtnHuDuaCe/Ll99GBkZQ2Y8BZEPzOMEgWNmInpYWzvxXXkmkZR4q/V5oWPiaAsTePGbWNC/9PM4tjVYn+pirMcgKIR5GnxACn6Wbgoq4Ve6tobnc4DDb7XwR49LStuYfQjJjz+5r4C2uVCAWycF1TD/c5NDno01s0XtHQSHdec4xRWak7QTKhzKKA1Ox7BYieReO2VJ0+Bn+8idnCd7tsz+F2SkGoGg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBBPR04MB7913.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 16:25:59 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:25:59 +0000
Date: Mon, 7 Dec 2026 10:25:50 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>, Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v2 1/3] i2c: imx: do not carry the interrupt status over
 to the next transfer
Message-ID: <axbeDmUszIJxoKRw@SMW015318>
References: <20261119134225.265242-1-mehmet.fide@gmail.com>
 <20261119134225.265242-2-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119134225.265242-2-mehmet.fide@gmail.com>
X-ClientProxiedBy: CPCP307CA0003.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::12)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBBPR04MB7913:EE_
X-MS-PublicTrafficType: Email
client-request-id: a477e61f-658f-4a87-9e5c-e5a4890a4285
request-id: b9c480c5-8d44-461b-9627-08df547ec71c
X-MS-Office365-Filtering-Correlation-Id: b9c480c5-8d44-461b-9627-08df547ec71c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|366016|7416014|376014|23010399003|1800799024|4143699003|11063799006|18002099003|261009223027099003|261009221227099003|261021121427099003|22082099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4GPX7gXnE3IiYuC7/M6rUh3Kgd1jbnfjBCRiIYmIA/fgH5w29XsffGKyx2SYv1NW2HAVtHjVO4X+NZv7IW75+KfAfKrtuEQ0Bcs1nEUWDBsYaFHLOeZxce/3wXNfgxKe6MR93MjOclqsKKVTzYfIfSdrpH3QRo56qJEOsQJSt+zdrUjsB/PWvkiJWj8JdcyewSrcG4VJqSzdWt+ZVnG4F6FUfg/TWW2WYiQtcV4mHIEzE3vclv7tVEnDmk9Nb0hzkuD9V4o1pG6R5j8ifOWG2eH/ykqQ2Z1Igk+SPohNI6Y6S4fOjqptXbE65o8ErULAS9lVI9MdL4a7ugZOXsJq7/js4YqnaOtoRF25A9E5ZZ/LvJwUPBKctDyGxuIPGSwrLU1WVNSNSxlbjOOuzP7SCnjs2BwbTW6pXygFMRwvLVNRrhxZyYEHhl91fjdo0/AAIFtvNFBL9VlOyoqo+sG6DBKxqemgsnieAeFGyvA+c9/iT74zleQbpBkFQl3Yx/BqMJu2615Js/FUkc9iYXxcgiRr9zHuG48fqfr4xZg7Wgn1je62zsWoKVjHiPhJXf79wdv/AKMJVtYudyhsyNzRf8XkQ5RpMIz8XvJLfZuQU3iLk6/q6Gi5Gl8XVqS608VSofyHShR8RcB5XmaLGzSX015yIUSstFHcHxxXEKIoW6Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(7416014)(376014)(23010399003)(1800799024)(4143699003)(11063799006)(18002099003)(261009223027099003)(261009221227099003)(261021121427099003)(22082099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zDjqH7fOcoLiFl5ks8JHGCpB7SIq7Jq5u/C+F7+gG4wb/cc/a1hYrgrVcKXO?=
 =?us-ascii?Q?sdoyUiGLdW+GddaoTPiWsiPjGxJYoTg8dMCEtu2HfQqcX7XjtttBKp6EfndS?=
 =?us-ascii?Q?OEXOGk6WcIqxypeQVUgkzmYEoYxehD5qUnMP470ZTZoeMydhTW7Gsv6infIn?=
 =?us-ascii?Q?Ule8cu7UNa7ZQazzmyVTUWFejQOyPHpJNbZLkdmwU1atOR6Y0oV5VT3xaYsA?=
 =?us-ascii?Q?SxeRV14HMXFSBwmNFslmrU6yTWkOGkPQ2z81M51F9BfKWD5r5BO8lCV7IMB+?=
 =?us-ascii?Q?qdbCuQGRiJlysbYSmjFrt1X3brkbgvYxSQa1fz4400rkjqztWSjDIVyk8c3c?=
 =?us-ascii?Q?6ozac8RtiAoJQFB4UloHaoT87a7Yhxzco3tafcm3+7ToqHz7/I21YSZpNOYk?=
 =?us-ascii?Q?ZOVMMEXztb2igmFjNVLZLBuEEHyGd74z+6e54Lcg9gp2WQYDcKR+Naw9qzTM?=
 =?us-ascii?Q?Hfs7SMaBhS4AKBvW59xqFm5qYAD4ycc/hHLgm9tHzYEcMaqXPXScyZBOIqzZ?=
 =?us-ascii?Q?3325i9d1M36izHSQnLAccDg7/m+wvqNjGxla6s4DyJToHiz7/S6XTN6R6Fmc?=
 =?us-ascii?Q?biJpn/wUfY6xMZe5lRC6qMOasPxxV0McNiy6GxB9TsYEJiUo+zinFQZsWFvS?=
 =?us-ascii?Q?oycQjkwgAYKLcKxqWsZCNN2+zpnEpb/vIe8PjEta43m93/m3Hp+JYlHhMIPI?=
 =?us-ascii?Q?jNQXB75IIS1J4Tog2D1Jmw+IJ2E+B8VioPBDP6y/GI8FPVgdY1KZGFEw9gUZ?=
 =?us-ascii?Q?2hj0NjZZ0+8Npl1q9yyc/wPJtGdiEiqai3MpLOKxv7RB4+7aopuvwQdbfaiK?=
 =?us-ascii?Q?uzFR1+f/sXgSyFSVchnd0y0IXBXZh1c5rUKLu1XvMAfufKKS87fr/pw3dNlL?=
 =?us-ascii?Q?gGUal/qFdrOL/SDvS04dRtKcWPZg/otYX+QghwOgOoFW6F9H24STQvOs5iWo?=
 =?us-ascii?Q?O1hTENPVez7dpvIJqEFceRIX0KxDG+C5PxMiKtc1icu4WvLZIIjxxzi1bnLQ?=
 =?us-ascii?Q?ZpcqrK+0Y+i+FtjfXESLDtgh2Tb+clm3JilCWJF1m4lDiAeU0shvU2pDl+N3?=
 =?us-ascii?Q?HHGxpp4VTr6ooJ78jBjP60+I0jztQf35ssgH9goDCsacB0vUQHtcnXnyhTmK?=
 =?us-ascii?Q?pZx44v6/pt8M5P47mAbLABsRZdrPxDUt1g1sIMsw9rwbEMtqkQv25hYTwzTg?=
 =?us-ascii?Q?dWoTkbXcb782+mtsRrRBMz9En0Uz1IokLPjSB2giSTtXq08rmIuQNkCJdv/x?=
 =?us-ascii?Q?1uD3bYgXDydWdWfN8zWgsJ15fHpqS4ZGpYj8I0TiFaw6IOpylBuSkC1aXRxq?=
 =?us-ascii?Q?QPyt4M4Wz3hC1/3tBw90zMn4MYcR8ja/319D1bB7X19WSzU0gl8N0cwnPtpz?=
 =?us-ascii?Q?eQugkc6gnUvleNRkIAwihodWkmmzVqo7nZ+kjF6UeOnKJQnWtgF+6DAWVkGL?=
 =?us-ascii?Q?RPWtxmvKfRI9WgZCCSg+gfYQFuoO/PaR6D8bYL/XyuRnXdkGMjAttmWBeW83?=
 =?us-ascii?Q?CLB6pKzD+0GTDykPflSLrQtlxMwGvgn5SoZtyaR8by5iVbTPB4qEEC+F/IaX?=
 =?us-ascii?Q?+URIlLOJRzjyfPJr3GyoMvmFKM7F71UgImT6a3pK5nUxZXngq4OEFqUth0m1?=
 =?us-ascii?Q?bKepmtw93dkC9GloLU5JRM909w7f/GKBnetDaDg0F/X07sU2JtLc4LNys0FW?=
 =?us-ascii?Q?XKeOdm/sG3QWEEOKXWJ3qcDkr2gb9UKUR5VATeug7xY3u3a0bT0EjPmFUgrG?=
 =?us-ascii?Q?ZlN090PE8L0YqHK/yHa7hywoGHMfuscoqhItFVd7jWbKxfpkH6kp?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b9c480c5-8d44-461b-9627-08df547ec71c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:25:59.5731
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DnFlggInEXxbMFiT1UuB2w6k35BrGGO8IdtsPdBiWUqqbaTc/rNVSezqzKDVdLoTQNO4ictEXWiiAVYsabtCLhOxBpKS42bTkpsqRLlrl5JKodQhhwgk9u2Bia2t6Fsc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7913
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_082605_576333_3B944293 
X-CRM114-Status: GOOD (  17.60  )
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

On Thu, Nov 19, 2026 at 02:42:23PM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>
> In DMA mode the interrupt handler stores I2SR in i2c_imx->i2csr and only
> i2c_imx_trx_complete() clears it. A DMA transfer that fails returns
> without doing so, for example a DMA write whose address is not
> acknowledged.
>
> The stale status stays until the next DMA read. There
> i2c_imx_prepare_read() calls i2c_imx_trx_complete(), which finds IIF set
> and returns before the address byte has been sent, so the read returns
> 0xff for every byte without an error:
>
>   i2ctransfer -a -y 0 w20@0x03 0x00-     # unused address, -ETIMEDOUT
>   i2ctransfer -y 0 w1@0x54 0x00 r32      # 32 times 0xff
>   i2ctransfer -y 0 w1@0x54 0x00 r32      # correct data
>
> Clear the status when a transfer starts.
>
> Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i2c/busses/i2c-imx.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index 89f2b764bbc4..f20727ffb5ce 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
> @@ -1657,6 +1657,8 @@ static int i2c_imx_xfer_common(struct i2c_adapter *adapter,
>  	if (result)
>  		return result;
>
> +	i2c_imx->i2csr = 0;
> +
>  	/* Start I2C transfer */
>  	result = i2c_imx_start(i2c_imx, atomic);
>  	if (result) {
> --
> 2.56.0
>
>

