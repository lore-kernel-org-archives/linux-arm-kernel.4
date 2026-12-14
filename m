Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0306C606A685
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zB9lu5Go;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ph+YArTC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V2ajU2Jy1tksco3JZYh2M9QHBhNVw3Z0IxdYZOxh1/s=; b=zB9lu5Go+/XlahxFFEekOI355k
	zmpyb0xgslG31hl/9yTxXLuAUOTZ/6MyBY7jHnOeDShHCoXxSnUAd+S2yHBkuQDXrTucTPOD1JU4P
	UIH+k2/ohaFP5vI7nvPWjxTbq6fSpRhhlPxzUd3s40Ws98VeFykEvUcmmDwLdswArg+v7pmk0eK9B
	F0J/g5n/5lgG62olhQUfdBsDcBpaeDYLmNeMtLAGrjjUvXYflIvOPto26Zhgv1bUiNWE/+vqsP9PD
	KTo1nL85S5RKl3PzXYnTmpYmnBNBKp2RdWZfkN/x9jPEN/iRJCgmuJVFiZFYzeJGBZBlLXxOrdjVM
	Yg9m8q1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9l7-00000008Mi4-0QoJ;
	Mon, 14 Dec 2026 17:22:45 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9l5-00000008Mhe-0SYJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:22:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sHK9XifFp5AQmmXOR6ue7amwTscbn/QV4SeKoiWDoK1aOqQbX/WTKoQRmY2aM94bj5nNi/VJlxeyKlWSTPO2225pgKUXN/zksLPGD/n2+QCcvT//6KNYySbdJcFE/uy1FTobSWz2Atxww/1TJ+6fWIHqOPNKGq9BvT6wdy8jRHUvvCqZ5kghS+VkJDNnD4josmV+T+IM0mEHyarkku0vTimTqZWf8M5LFogwf6pR6JwCdDz4wtT4+wMOdo4ZSxQuUdhf7tQE4NLJYNxvHi7etKxmsKdzvay1ZDOXx+pdzYw5jP/RXRmi+P4nBiCAcsZo2ZHOT2mobN7NiRmj5FHUSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V2ajU2Jy1tksco3JZYh2M9QHBhNVw3Z0IxdYZOxh1/s=;
 b=SLZiMrgHzqgU8gjlhdhrFwHRXI+qt7N7+aeTZ+gqdAlZ18euZWUswSuaFvAhhuAN6rmdXMgwEwcH1MriplCSgUxgevG0UcITTQge6N2uD0DRaaVjKELHgWuaKnYtb6EQ5et50Vpeocp97foP+ZJkWpBb+FnZR70CvD4hW90gkklh7IJ5sJDX2XfaD2U8ctUD9L2Tzo3x5s2CkonSjVSpWI506RfwlY+S163SKjtSQ9GmNb0OqCCZ4nOj8vxjj4zc5HU7LpX+A/ibfhrCcJLDNr8bbkeHKl015/So5rZz2FpWktfrN4TQr5qPBDXUMm7xxHftpLpJXsAQafto+lDrNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V2ajU2Jy1tksco3JZYh2M9QHBhNVw3Z0IxdYZOxh1/s=;
 b=Ph+YArTC8QDcEkChS++6k7L/GKHHoz4MEQENAdk2335DngIAR6kg7lEvvBkpRVJSKTn9obHtd+PqpNAZLlM9yg3jq6MuferJwr5sAiF17SawlWC3mIMQY2QN9z20j5gxpe/044SFcgZpAJIXjlUoPB7l15aD3Ql6uYj8JBreNUy83kDV/QKCSPbktTfsZjUD5PgZa6/m9tSzABTxL9SSFypmHzIi/S4ndGQJl9eBQBy9quLCZTCHBKPKKToOEm7duDalq+6JmQU4pznsVHI04pp/mTyg8lQ8/2PiRfK2zdt5XmeuhDHkHUNHWrG5soGYsxK2iZTW23eM4Qeucby0NQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB11215.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:22:37 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:22:37 +0000
Date: Mon, 14 Dec 2026 11:22:26 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>, linux-crypto@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/6] crypto: mxs-dcp - Register only the hashes with a
 software fallback
Message-ID: <ayAl0mU5_w33OucS@SMW015318>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
 <20261213231310.397182-3-tomaspaukrt@email.cz>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213231310.397182-3-tomaspaukrt@email.cz>
X-ClientProxiedBy: BY3PR05CA0051.namprd05.prod.outlook.com
 (2603:10b6:a03:39b::26) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB11215:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0d557733-83e2-48be-97a7-bf39e5025616
request-id: 35943d44-cfbf-4d35-7a69-08df5a06d94f
X-MS-Office365-Filtering-Correlation-Id: 35943d44-cfbf-4d35-7a69-08df5a06d94f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|19092799006|7416014|366016|23010399003|1800799024|11063799006|56012099006|4143699003|261009223027099003|18002099003|22082099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: oEj4d16uHBl5FltS+LxlFlci27rzQoHcu7EeBxm1Qt150SDlGlvrOG0HUkAgVeuI5ibwWRBpOA/oPL5/S219dMtq6kGhHNmXCKciEZnFUCDSL7PhDpud89A5FHvRBUyEO/8OPADoK23G0c0nQNXt5nK11S2Ix90oIISbcqztHSIvF0xAIPjbKFXl48O7w2qeX/v2o9uBZrSIUruMWeAkp0qV1JGqx+Qn9HpA7uccKt5PauHyJ87wHGxpv0cJO8JcE7WHvZNbfS4sFBA6WSfyWscbOcV3FHP7mmyz97+RA3jelFGVPYzAg/fg6vWJIJwvujN5PKoMjb/0xAwEpwScSgAOt9hstiDdUADmXF4QDxZ1tcrq97tIFAz7MTUaR8XznqXkb5vFhwfjMd692BdMJaJIJJBJ1kfdnudGxrjViEs9jcqjgRzXgYOyFiSwKehUB5hr3a3/jZ7mxZT4652OC/TRe1AMHAA64VkpJURYonvs15wfQ2jRCxwhk+C2Dplll5wnBvosfZv1HjASwJtcztA1335yfcK/fXFTsA/laRfFrQQA2GMlB0J6QDYtPF4bgyiv6dlGpU4detkEkVc2RGgepeugmYop4AS01e6nrQ821m5Ej1Jr6E2+1FfWlCHXkOQ6FPh+0qsIxwPx/swFV4bG/HkmwmQcxP8XQA+CLIA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(7416014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1sXoAGVctWTKUsEqiwD7qZJvKzu6fgkkTwNg6KRGufMji9z09BoXcgIaZJbl?=
 =?us-ascii?Q?3sw6EmVSQH5aLqVRW5nL7rc0sgyVsJ1ce04vpXmAcx8yL3O3Cq8RAjtBZb28?=
 =?us-ascii?Q?n/zLAPJ0BG/cRfDXCKR0hLT/xOOw2MJwjSqAjop8dqSo3+Awqr8oVPboK2NR?=
 =?us-ascii?Q?UH8bYq4h44DLZj3hzWb4GiE6+zozMeNDzxkO4RtVkijFB/K7Xz5kBRcLNMXY?=
 =?us-ascii?Q?mt02NYIL8PZc1L1xm2kevlusDEWZ8aXh8qi24LmYOqtvOaSEn8Gmw4bVwLVn?=
 =?us-ascii?Q?OJt11ztgsdkBlw1MbLiiSFMeyDreemIzFI821eDdp80tuUJYGvf5A6vLtJVe?=
 =?us-ascii?Q?VV8B8zsCKOMs8chiJJJxbFWOs92Tv3xyHSRSsH7xVRfawShuA/WKN9If4JvW?=
 =?us-ascii?Q?FDjJZd+1V+fZcTTKEJ35DpaI2DKoPGPbL2YtrbI/xD6HgP4zp36NjKosmylR?=
 =?us-ascii?Q?wmQa9gVZbFHt/1Ibu1yJ80MAp2UFu//mVVD4l2QsdtlgR9KPruK4cvmOLV1u?=
 =?us-ascii?Q?MhH1ZFT3kS1Gf3xeJa+POwLa3DrhKL0CWXxDpMhxFPN9lN27dSzItBOXnAX9?=
 =?us-ascii?Q?PZuvkTzJzyseE/l9EQD7T8gDXmISK1RDpimkka1amzLIcOJ8Pm8K2oKvnoQq?=
 =?us-ascii?Q?MNByR5lkIcTQ3n5kT5Mvv53WZ5ycgKa60ZPXfV1Y6ILLutdTAxyL44uXKK4n?=
 =?us-ascii?Q?BA59USXkabLlANJf+QkYaUtUoJhBwgR8Z3VN1kz9RajQ3kON7foE9CAUS0UC?=
 =?us-ascii?Q?qvSBvZ0dpJLsY1m9QHRYzh24/zTJpW+luqUNHhKCfkPowyybiZFZMQXh4Pvz?=
 =?us-ascii?Q?+e8mfzhjZOJ0iuMBo0dXZDdEs8US/e7tlDIoykGpBfZgIIeTSz7Oe7rLn4LF?=
 =?us-ascii?Q?WmwTPADxiVeJxO+m/F1NAJsM2HLgsSjRbam7ruxXaX8K6vfmXFoj1aUQCYtM?=
 =?us-ascii?Q?ttW/iB6M+3Amy6PQOlXYClXXVQYPxTCewQfPvjJUJhwSGaf/dYw47a0ng49g?=
 =?us-ascii?Q?HItwe9Wq/DXTd5kbkawPu0jQ5lQFXBNV6fsirqnL23CeowEUZ0OBRAsrf1PE?=
 =?us-ascii?Q?9PcPZhbsfm3z6O98UW1hOvq5s/gTMCy3Z7j6hT1NaDXicjAii3yGaygJMidC?=
 =?us-ascii?Q?ipa+YKV6UF76J0SWXR2ozdkg6AHiLIJXjPYsAf+ltaPM3FJ6gRnp5TOUa8sI?=
 =?us-ascii?Q?7Nb9DhXzOSTsiW6cuC3ackOnuCNaMZhpuTNx6tgMYK0MEvrtjdeY8/Ad39ul?=
 =?us-ascii?Q?Hqq87sr0GkYDhDPzMdN+7rUyG92zAX4Iw3mQY2q+sGIweiTqM196NkVXhID0?=
 =?us-ascii?Q?kGGynJ4EuR7uFjmcXvucO7EuBoE/6AO+nYQeF6eaYEmJCCWoxcm5kbk0RCVv?=
 =?us-ascii?Q?32s6rXNxe6YY5KIiw/vMLWajYQDWt/3elq7igrspTUHbw8tJArXP4PPRnyys?=
 =?us-ascii?Q?7Jk1PvJiF4Dtx31/r/m7vEQ2tQwjxcVS7uuJCzstzeAlxOQYjhLYeJhweEsn?=
 =?us-ascii?Q?dQWvbaH3so+3oR3dDK1qehmtJte+xhHtwJ4eMkN6H3+Xpij7doAB+QG0Gw+C?=
 =?us-ascii?Q?1a6pn/tJqT/JBIEKcNlqUFBtW9m11MkX7xgwslFTfPhfeca2K5F0QtdrfV8K?=
 =?us-ascii?Q?yGaTFOC88Ty9clHezwQAE3itmhoZ/LAhM+KK35MGrRFLfKAshF5OQA4qaq73?=
 =?us-ascii?Q?iAd3ebmQJ4CG6a1bsMHLFDky29ZOlIj3jN2qn8rzxfzMWHhGDeVCAfeMXCn/?=
 =?us-ascii?Q?3vZkPHUFaFJMvCXeZhivhfebrXOG4pXjqJ60nR5KgFgJcot9osGt?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35943d44-cfbf-4d35-7a69-08df5a06d94f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:22:37.4289
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wFtUiMEx3Q0YSSYRhWzZS4+/Re1hPlVW8PJYy550NVGKW/lvqPH+N1a3FQLrGyJp5c6Pj2rHgxKdlBG1ZD3uLEReNI0taG7HUOzDN8JQ2NQjDOW3XKfeXBlzl6HDvYsb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11215
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_092243_172114_19A85C7C 
X-CRM114-Status: GOOD (  19.68  )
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

On Mon, Dec 14, 2026 at 12:11:28AM +0100, Tomas Paukrt wrote:
> [You don't often get email from tomaspaukrt@email.cz. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> The core allocates a synchronous fallback with the same algorithm name
> for every hash that is asynchronous or does not support requests with
> virtual addresses. Without CRYPTO_SHA1, the allocation of a sha1-dcp
> transform therefore fails with -ENOENT, and the same applies to
> sha256-dcp without CRYPTO_SHA256.
>
> Register a hash only if its software implementation is available. The
> driver does not select it, so that a kernel can be built without SHA-1.
>
> Fixes: 04bfa4c7d511 ("crypto: hash - Add HASH_REQUEST_ON_STACK")
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/crypto/mxs-dcp.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index eb6170b90deb..0034be2be359 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c
> @@ -1178,6 +1178,12 @@ static int mxs_dcp_probe(struct platform_device *pdev)
>         /* Register the various crypto algorithms. */
>         sdcp->caps = readl(sdcp->base + MXS_DCP_CAPABILITY1);
>
> +       /* The core needs a software fallback for each hash. */
> +       if (!IS_REACHABLE(CONFIG_CRYPTO_SHA1))
> +               sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA1;
> +       if (!IS_REACHABLE(CONFIG_CRYPTO_SHA256))
> +               sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA256;
> +
>         if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128) {
>                 ret = crypto_register_skciphers(dcp_aes_algs,
>                                                 ARRAY_SIZE(dcp_aes_algs));
> --
> 2.43.0
>
>

