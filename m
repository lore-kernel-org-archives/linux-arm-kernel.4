Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4058606A6A2
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=440AOeLA;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=M6ihMv54
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ns96MrCYT6efeBB5E03kP9CMMjKuDM+dCEjoBRXs5Vw=; b=440AOeLAepUFSDypStX5zSST4g
	+X/r/1frk1vu9NjuAX5rneWdvuI12VQ49gpzWRwoWvPMmI+3e9dlIdmV8QeUhCvbMEIli6hRtkS/f
	CdL4aXKNz3uy664a9ijyoUQYStmAOOCbxyNkk80ktxJ2SjbQBEOYXcnQ1a6S2ecr7Nd28qKOH1f5Q
	fDzB2tMZhVu6dd2yt7ueoxJzTgXt5zeh2bfd54wiTqiOmcIT0McbZc1axT3ULNM8rLll3OZ2salF6
	JkT+JD+mTYASqQppu9Eo3My9bOem538Z0SRkmwksZIYoPwZ+rpPsgYJxtqbkoXSze1KHZPtzx8C7z
	mNAC4JUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9fA-00000008Lqu-1v2L;
	Mon, 14 Dec 2026 17:16:36 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9f6-00000008LqZ-2vGq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:16:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ytAkTBlxFFqahanPCi8/Pka9bjZVYK4Q0qslTtSv6wFDJQ4NcTqvmbF316NNff8SnLyQxkLP9fASPub3neSMhGrdu1tg0/6Ja9IAnY2hyK6jbNBo0Z4Nrlw4u3+FVMYfem4IdUTt2af2gPrUB8kWaOVObnbVHw/7fBnplcrSM/SKk8pilWwqCsCylySRIGwSKQGajL58HWWmRINTfjhbLqXLi3/8BPFr5CE+Of599Rg8ShTTqTWQOOwnDJZCa6kdlyktuWAkgc5oIe1wJ2hkcwoAyQnUpY/9ZV3QDLitgKKBehPYUhGjfFQ8NmiQbnqOXX04XiZa/nFYntAdAnPwrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ns96MrCYT6efeBB5E03kP9CMMjKuDM+dCEjoBRXs5Vw=;
 b=mMGbpcitUVJJrS8uD3IaklQrVbaYvlqp7gnTkomYn3zZWWOYitKvpaZs7Lxz3rRj04cOIqP4QPBRubahf5XMkOj9VOPcPQ9GAVr5SjQd0XnBMyA45iHvFk5WqQvym1QwecMvPwl7y4oew23MMFqtDOPEx1Pz08TkUHqg1ANE5ajy0pSDn0+B/FIhX/eOBDpk2QrVcYcsoZcf7e67nAfkdt7YoNxlkSJTZp2nIN9eZaB2hAa64h8aJcbtnMsexIGQ3ebysTFx7VIhXJ+9JL+0bXJ3rlrfO9M+t1ot/QoGN8tQo93lu7MnbLV8ZYNlpJpLDk/Fk1u2GLt5kPbixvUevA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ns96MrCYT6efeBB5E03kP9CMMjKuDM+dCEjoBRXs5Vw=;
 b=M6ihMv54Jup6WZUesaS9alnjczhRbbchPQpYSQxqKMeuStKFAPNKI/Wsj2liHNkK0zrXQB5rTXEY2tHsOvUVLl7Ksos+QffX3CbXF25aixN17KbTqYnUdNuItGmXOnN6rLTX/U80ZYCn2S14aeK95zcQcF6fwoNwBluszGeURntGzgichsAiUf74steat0gVxJFlYRiKyTiCFcVd5CVlutJbd3YV/1cN1dHYtCltWqydE8KH+zkXX3uRNlmT1CmDgqaA0L5/Z5XMLrG29aDSGRNJKcWh2Y04zR+dkVeD7erfJamSqm+urUK/B21Ap13Yf2d0gxmzTGGuiNTtPtfzfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8786.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:16:27 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:16:27 +0000
Date: Mon, 14 Dec 2026 11:16:17 -0600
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
Subject: Re: [PATCH 1/6] crypto: mxs-dcp - Do not submit an empty bounce
 buffer
Message-ID: <ayAkYdO4krrSML9V@SMW015318>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
 <20261213231310.397182-2-tomaspaukrt@email.cz>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213231310.397182-2-tomaspaukrt@email.cz>
X-ClientProxiedBy: SJ0PR13CA0174.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::29) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8786:EE_
X-MS-PublicTrafficType: Email
client-request-id: db3ec6e3-9e77-46b6-a7aa-f3ebe70e0241
request-id: e813ac75-0614-4462-bd6f-08df5a05fc94
X-MS-Office365-Filtering-Correlation-Id: e813ac75-0614-4462-bd6f-08df5a05fc94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|18002099003|22082099003|10067099003|261021121427099003|261026140227099003|261022105027099003|261021123027099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: uZFZY6q1PaOKS9okvWcx/kTenBQNFvDV3C6/9Ai0qxhMpn8UXyfitALaRcBXGkJYvhOVFWgK956CCzknSYWgh78G/ogg6FPNP7NuXaW4VPEiw56x//bNKxGcHdsZ+RH7j0YPkKuy4QYO1emWbRPLNhdCN8hbK+/MwdJtfiHcl3X7EZuZPWjU0JuBr+SCuCVNFaMgRvk0ENujggSTr0sHucSCAaijPOd5tT16SQ3oWnC613uh8a/Rg3KntqZxkOQNjIbC3lHZqMwsrayOnEAU8xvnDNfDh8DxnQAANu2IYZi///C8GaIpiyxsVzwG1uO8ZdFqhPf98EJXfWzUAmvVIXFKmotB+NsKClswk9rWZFmVoA+zcTcMJ6DMAleJK7q2yXi7QSqre41ZC0uSlg60ccATjOj4E7y3NDEuosmNztEIqmodjL3m/ivtcPggnJ4uXoGn0v7i/CPwriPjXz9oHkC+z/1NT3o4GdotubBuqXE3/XE1y6f8xlqLyzZuDhdbLTFkQAw693etkjTHd1B3KuuCBAFkxZfk+ZlSj7VbDEhN45tUZtvF+jun5KLiFH+md3Q47qTJfz1OdadXHBkDEtow4da+XKVPTSXe7PMce3XX7r/dOmTLecd5d86QB7kDp/u71/6JXG5QxrBQQluw2AKKjIcJA4moPEm6tgd2lVg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261021123027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+bYUMulGnG0VioYDYuvT3Xe3BSusvdM96OlHppxEGykzp+JBusLVQ40U8MeN?=
 =?us-ascii?Q?WKIyBIvmY0rg9stE9n9dvQJdHgnFGCbsatdcEsqIWtwXSXfOsdkw5oSij8oZ?=
 =?us-ascii?Q?asNjy2WD2at+MT6Y1t9CuQK0p6VveoYrLUrR/2/yfGCrqxjwP/0N8qMJLWMM?=
 =?us-ascii?Q?tRyDjQxG+4ChcJ6D3Te71gXS93IFaqHfs++E3S459pKVOgIIPznBwDjuPl4/?=
 =?us-ascii?Q?jlEFGEPGZNZz78clTCSYD97UMyE3xZPzztbru56/yKtrp/TSsa+PE/yzkVPW?=
 =?us-ascii?Q?n2PeLclHkDbN3aCDE3pDLVyHZbt/xGBRrBnzAcEJt3RWUk5nv2iKboJ3OVtf?=
 =?us-ascii?Q?iMAC/ryzBH84FKwmPKnOVT/yZmwSRUn5jSe5PP9GqxtDXLjU/SD/CwxbsBe/?=
 =?us-ascii?Q?hIzt4002hCoXyF25UKn/f31gaLDw+iKtfr95Z9Wg9+Kk/dGwPrw2OOQIy1k/?=
 =?us-ascii?Q?2pGQbbO7uXqcG7EOQapwyHvS5UORcI2tN/GQpGX+irHLIS//OmAJsFj9jqcq?=
 =?us-ascii?Q?vBpxw3ddpapptGaMhu8Lc8+2EffULDGg9dNrJxEEo4jJqUEwAiWMb2btLIUg?=
 =?us-ascii?Q?9pPZwfK7k56unKkDAHBLvzP82vDK6vngAXlHboScoV4fIR24Fyea+/lHL8OI?=
 =?us-ascii?Q?73vB2WPyIa0vWTGqWS7EOAJGgHdIFqvrS/Rz0aYf1rYSwtX0iS6m0uo1y9r9?=
 =?us-ascii?Q?CltFQ8HkFm/dWrt4uESAkp4O+Rd5YFmXuNX04CS9mOu1SwBs31aN5a7pZp2G?=
 =?us-ascii?Q?NefB7SD83ETUdkWwpEr2YSOox9kXwZRYgbcD9Xq7JpcREMzC6BPJ5GmT0Y5t?=
 =?us-ascii?Q?+nLxdMGOmCxDGrsRRCM1kOqJ3shk1U+r66Jb37KMp/ucx3COM3HH6/i4Ozv0?=
 =?us-ascii?Q?PfZiuMLicMgjw0oz5/xzuhc3rhexL5Fc2HKIy6lbMNW40eu56O7JtZvpFgwK?=
 =?us-ascii?Q?+uBlM7pjdC7+DqdqhOCCf+yYTxMaZx+/nf1BKYhiTey4sOyPhI1JGp12aYrB?=
 =?us-ascii?Q?Trm5Legrv9wBq5RAOE/TIf6Lp3bZwvmdnWQtiuuX1W8uIxKjufSXWOi387iw?=
 =?us-ascii?Q?1Q8vZI9WXaApcjvKpOS0rXBxCkYKwoiCsjuhLI+1FqxK8IG69P7Eml2bAOSk?=
 =?us-ascii?Q?V9RSeCLbHnDYmqMPXt/gfc8FJS++BZgzHEl9rMHGEDzV1AmgmZchJLq3P2Gy?=
 =?us-ascii?Q?eWBVLFaOUwOnymW5cVhlekqJRTI3rlPE903NA4DrNrTipWPyHH1yhrMYsGna?=
 =?us-ascii?Q?y6x8bYOY48J40gQTlWFijk9jwEBi4Ajc7pEMPR6qqCf2dcnB5wQHSOTArw8w?=
 =?us-ascii?Q?AXE7IOZEOBad8cS8fmbP7pkz8W//7kH/lgzG7f2vOJAb3EYdEdLqxfIgnRR2?=
 =?us-ascii?Q?Afu3kd2g3pnAzngyv0cspM4B2Y6fSdoCdBfO1U+JL8+L+Q6L34pqIOb8Bh09?=
 =?us-ascii?Q?N50rMnvxNHWrMT2pc5IZH+rnMG6b1exVs2nevpXp1w4/ryXKalx1Jm7869oO?=
 =?us-ascii?Q?lFO5klcccFhbT5mzya+NvFYVYyTkvqe5aPuXsJv0+e2+q4ZFuFmF1PkwM9zF?=
 =?us-ascii?Q?IWhTfJd+he5MjBbrMdfuwP+m8m/SCBM36MOUQyYqTPZw65gUXDKtJi+Pj+jZ?=
 =?us-ascii?Q?3VWgRCDFrfS+V1pLMDB6g7rrfc+N7PvPQ1WixWAD2lRFEJ6RdISM5gBs0Hv3?=
 =?us-ascii?Q?euoItZR7v/hmbrroUmm/uG6crcLJirLCpwkL3mktkBy0ednCf2CQqPGFf/vb?=
 =?us-ascii?Q?BXNLEYZGrMfbQbl9bARbXgcijroN5NUkbQ0NER8Gjm3dGjFf4gsU?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e813ac75-0614-4462-bd6f-08df5a05fc94
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:16:27.1075
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wZ7ZhB5ufVIoymiEwylTFfnDMVCIcKDTGdXUVFNbU0IPiinNXV2TK+W8YZl90XzKG7lQB+pku6EfOHDaYU4zPRy+z6cLuPXzXJpDzRuL0uQriaF2IynsXN9RKGq9UyL4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8786
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_091632_773526_5C3EFE8A 
X-CRM114-Status: GOOD (  23.44  )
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

On Mon, Dec 14, 2026 at 12:11:27AM +0100, Tomas Paukrt wrote:
> [You don't often get email from tomaspaukrt@email.cz. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> The data of an AES request is copied to the bounce buffer, which is
> submitted when it is full, at the last entry of the scatterlist or when
> the length of the request has been reached. If the length of a request
> is a multiple of the size of the bounce buffer and the data ends at the
> end of a scatterlist entry that is not the last one, the full buffer is
> submitted first and then the empty buffer once more for the next entry.
>
> The transfer of zero length sets last_out_len to zero. The CBC
> completion path then subtracts AES_BLOCK_SIZE from this unsigned value
> when updating the IV, so the IV is copied from in front of the bounce
> buffer and the request returns a wrong output IV.
>
> Submit the bounce buffer only if it contains data.
>
> Fixes: fadd7a6e616b ("crypto: mxs-dcp - Fix AES issues")
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/crypto/mxs-dcp.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index 2273921bb176..eb6170b90deb 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c
> @@ -375,8 +375,8 @@ static int mxs_dcp_aes_block_crypt(struct crypto_async_request *arq)
>                          * If we filled the buffer or this is the last SG,
>                          * submit the buffer.
>                          */
> -                       if (actx->fill == out_off || sg_is_last(src) ||
> -                           limit_hit) {
> +                       if (actx->fill && (actx->fill == out_off ||
> +                                          sg_is_last(src) || limit_hit)) {
>                                 ret = mxs_dcp_run_aes(actx, req, init);
>                                 if (ret)
>                                         return ret;
> --
> 2.43.0
>
>

