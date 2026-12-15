Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6B8606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LOIpgfrd;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SfkIraK2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rJtH+z2ppE4yvJEikc7twALKDvxnBFVphmg2EjFQuH8=; b=LOIpgfrdPlTqQMgxtUDxBt/QPE
	F/IQAz6e1JzuSh3140nuNXlxzwBF5m6/Djy99ZNjymDRoAetp3rO0GJVyTcAsNJX0o4OUxRHBPFYW
	weSbS7rnFW0ezl+sU8qfmEDZ+yoZY4of5LReqKVC5C7FsNkDGzfi2eDubamfUepA6kVtS7rfAmGdp
	UDwQKU8s55xfWiH/mNdZS3qUWK3YEdjcbkG179i12jcJWkD55m77+LrM0JY3Fe/48djsxKSVi5yo/
	V5kr2edOXHj2w+vlLj/EdbkcOzAVuTLG8othLU9vB5cQ0GDE82lnD1qxlRgxci6F0q0tskuHryf4h
	QSRhcXOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWX8-0000000BJn3-0jHW;
	Tue, 15 Dec 2026 17:41:50 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWX4-0000000BJlm-3E5Y
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:41:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MFMoDlmkbT2kQU9etBWgdzpxcQfbAmc0Pk0Drw3HMn4Yt7v4sHPPJJfpmIvpHFvD8nfadxFR2EpFRVod7sNUZXErem7HA2ljaqKkES8rNyEbyqxv0+R82VJK2MwB1S9u2ljO4N1sNYDpARWfQ7rW6qleIiqryEf+Htt73mUnpflxYvKRF7UGtRAZ17eRJW3Rh49gNmTundjMVk/LE83xlaw+vIq25HlKqPEAdoBiyojjvuZMejLfqn2lutUHZMTysjoYK2ya0GOmr3tWVXVBEKuE2s3I6Vfw7gwTPSkg8g893qADS9HWKvw+sa0P0gpMXwqbcV0I0Kqcs5VOxTjcCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rJtH+z2ppE4yvJEikc7twALKDvxnBFVphmg2EjFQuH8=;
 b=ak+oIMiMdaN3AxnSUPxQS/RBY/KS3lWTmfGhfzivn+Ib9en7s6+VoGR+mTaE48WeJmstcmFaTwQwCND2ELVBamIuKFbv0BNbPm2BG3KNw20GmOwBZpjtV/rTLn41tpAvNO9jAn8koL3NooKRbbMM7W9UJI0rKAQe46DsTxTGYXd7OQSR+q4tl0YnL34AIoTeyiUeNuyZKs8E9wM+HORu/yfiEtf0yJFSz84ia8WQdClBS+flTNOBKezRj49orHj6wmI7j8xBqTSmfhOhylRZoE9rNAQDuMLoR4KfxAhzvonRmVCwK1T70duR7rhJMjzDFxGEauiMLVzeZ0YMB6D2zQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rJtH+z2ppE4yvJEikc7twALKDvxnBFVphmg2EjFQuH8=;
 b=SfkIraK21ELFSCIw23BeaLNil2CG2cFYYQv1pVnUvBAoiWBThTwh3Ocy8vJuAnBSOQ9B7tcokk9gFaMFQ7GpxbYMvWHNZuX8cKK+Cjrx/TXqFa80PRyxBdr8YG14dFI5g2iAPXuaAzFxxvIsdYnXxyFYHh1X+SCgm9HtcNhPbGwrmMMtoKku0yNa+JyfFeQQmOZG9lrMFV/9IV6Jq4qZCokGgSGcfA0r+T4II/SO2SWEJ5dHanSQl47MCRdwG5YiXr2B/f9Jp6KRcpAfiN5ibdiVLiMSqT53j8nEacmE0n1hMizrNZ86V48b3Jhs5HvtaRkslUPwfTkX3hjyav/hqQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8801.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 17:41:42 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 17:41:42 +0000
Date: Tue, 15 Dec 2026 12:41:35 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Hans de Goede <hansg@kernel.org>,
	Emilio =?iso-8859-1?Q?L=F3pez?= <emilio@elopez.com.ar>,
	Maxime Ripard <mripard@kernel.org>, dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/3] dmaengine: sun4i: retain cyclic descriptors until
 callbacks drain
Message-ID: <ayF7z-ATfOGdxEWJ@lizhi-Precision-Tower-5810>
References: <20261119-submit-sun4i-dma-callback-lifetime-v1-v3-0-3935aef58db9@gmail.com>
 <20261119-submit-sun4i-dma-callback-lifetime-v1-v3-2-3935aef58db9@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119-submit-sun4i-dma-callback-lifetime-v1-v3-2-3935aef58db9@gmail.com>
X-ClientProxiedBy: CPBP307CA0019.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::7)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8801:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9f7344fd-88eb-4002-ad60-2118bb129aa3
request-id: c00d37ab-c107-40fd-18fa-08df5ad2adfc
X-MS-Office365-Filtering-Correlation-Id: c00d37ab-c107-40fd-18fa-08df5ad2adfc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|19092799006|22082099003|18002099003|261028144727099003|10067099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003|261009223027099003|6133799003|5023799004|4143699003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: oKYBEOOWghxSRTPtjeaeCzt7kxpIkoAPfg8cu9m/2JsP1EXvVGLE4jnTKBgcIjPZ/W6+YOAz9E7hxphQyP0ZYqtpPkFp9yDwZADoPEbCvtcSa/nXV2q2JbLYkpdhjxkRi9SGitLl+BXDVmDBc8soIwVu3eeRqAcLC/aR3tJPblIEFt78sZZ5jCpdb14DE+yXS/Mj32JsWDTiIfmu5rpqG/ihZdyoOw5jxEbvOPOclsldkiUJ2BkHFJu8QTelQndVFpXT9+tz9APn4LaLdg2ml/+WSa8feoViiNpLSwv0qFgVtTcV31njmhaKXbDHMtcSr5umI7yv7dknL8d9JBX9oyQIh+I816vPrc6MY7PjpVVnviiRZVRKCZcS9x3dMor1pNYRuGIy7knSvxbR/usc9FmDNlCvH680qA7TbDV36pzTQnuoHYMHjtGaaia9Xh1IALPiCfPNEj1+hNNNG8hsWI1vrikLXCy/H0EcwjL/YBdcrX7fD8eu3aCUsrCRYcsMGvQ+AFbZ0n61M2ZXx/UzQXOAJcam/1mIwN3TT5N4Qz9KtlAP471UXPMZvOSRWBnwaSMD5LNenDybTeG5r5uMA9Jvd64O39nZxWNcwzvPYONro6QVEV53Z/UZsdtxEwKuJSjqGvR945ETnMLT1gM95V0gaApKGPQ2NVMl2Pu6Ivw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(19092799006)(22082099003)(18002099003)(261028144727099003)(10067099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(261009223027099003)(6133799003)(5023799004)(4143699003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?w/uHTTlFX7kXDeqDgm5TbfED4AK3WqmE6O5Xnq0kX0mfTg0/N5O1bESQilzj?=
 =?us-ascii?Q?BS3DFphLRpgK5s5K8THmQdYQyCZGlP7277ItNoJV1Hjfa4z+IHnxA2BkEY10?=
 =?us-ascii?Q?DYS+NiBP80pxjKlam0VenS7XVPNPOZC6L2W+YWf8gZh0hDnT2TsjUXYOSWq5?=
 =?us-ascii?Q?kBRQ9/5IHVRcC3DA1n5GEF8BKFP4CuwMgMoTogLeIMbEsvT8G6lKcPl9NVrz?=
 =?us-ascii?Q?4l2WVOL9RU/mwP8ps6OPW8c15EqmSHHbmOrJZWvvhtzKPY72ep22YM+S4QqH?=
 =?us-ascii?Q?ttSOzGV8I1xPlwkCCQwgdImjti3a4Gv2Cj0YgDbnqa6a2UXCrVvm8mehlFEk?=
 =?us-ascii?Q?5smu5dRkOdEbnj13QHUPmgEkTocXSIV/ILn9+u+c9WZZ+S6bQAPCpfjs//YC?=
 =?us-ascii?Q?Nk63Xu8CVmjBtQYNERjWj6iwpBicmku/W5E9+v4n1CTWoIWCyrLWLn7dYsi7?=
 =?us-ascii?Q?f0VSUAmBGRNKWOlUBpnCxsyQFL8XmTWaqI4/4hAZlQw6cx9Pckz0xR30CyzV?=
 =?us-ascii?Q?WzBWe0wbK4QgZxXDNb6tObZdc9kyPm6Afc2Sk2I8jetOtWUk9dZtjXuk7dB2?=
 =?us-ascii?Q?m3XBLiIWubmVHHGLM8Frh3PWcTpa7olpFy8v1Z5eoUztEU7OX4vmUiDuOcUk?=
 =?us-ascii?Q?yGqFHYbqSxqj1ph6f/6pEIKWp0tEW4sKO+Rr7rMgEykJXsInx985i9rlGs5f?=
 =?us-ascii?Q?WvXROHMaeaaZrRvmFAPdSGlIF+tn3hijszjEqMQchiISFRQALJrp4ApxtiZJ?=
 =?us-ascii?Q?daZE5FhQ40+3ncqdYrXLLbAg1536XVBAjMgKImvzbY+attXGsLQy1vWKalIh?=
 =?us-ascii?Q?XvXxaXiKHQFJ2jgJgCTDfGhBsKBn5LoLOv7W6m4j7QAB5U243l+SyH8L6Flb?=
 =?us-ascii?Q?Z/U4S5iLk6yFjy+xj2ZH8DQaz3sEvMXklqpEjJ81fjAdIunEkQymTJpFN2gN?=
 =?us-ascii?Q?867++BxifLl7+yEWJHfNp2APRskw7dC48Dc2LYlrzVhFYHxGoj830K7vCqGh?=
 =?us-ascii?Q?2xtprox/MUA0sbUkP0RZv2eHYr/tn2gpaRAyJRKyy/CZZ2L4dWcK7nnoM3nd?=
 =?us-ascii?Q?tf+hz7LuUwakhAhDMKUkjHnq4LmnSlTsjTq3miIrQ3tLhoqHnZCO/r/H+YaG?=
 =?us-ascii?Q?d4tOU/CXvagphHUy0WKiaH2/kz3RC9ggXgBpLHJUvhahzetngX4vPfOdYANz?=
 =?us-ascii?Q?kWLwjirmk3zHdWz9P6PWSs1NIgud04/2IwydwgQyY2LowoAombSbBL9WvS0x?=
 =?us-ascii?Q?ddjVe/YiN/9wkPCGp8MPYh4HuX1INcdbqv9NcA0vXTrW3jqx1q2aDMi7/chw?=
 =?us-ascii?Q?gMZ+POn92VdxX4awrrZX9PF9DcclxH3mv3BKaHa71dwIoNn7+vRfgBY1iZj/?=
 =?us-ascii?Q?MXPwcolOWiFLAtuekBKk+oykcGVQUQnA/mKUZ6fvtDy4Bx0oiyLeSf1IcS0e?=
 =?us-ascii?Q?cxZoIgue3Tey5wZ0jXcaXqqfn9XCKY0LjGsAzstlR36Hg2G4uITDwym1llGx?=
 =?us-ascii?Q?2NbFMlmyzQxqCdjuhwf5FG7P2hm+VABOSM8yQjiKdosXyag+ehUOUCq1ugWf?=
 =?us-ascii?Q?nbFdqhspUEvhDnxcnIQmpQfDF2Lm9De5ziYjlk0pUpJoCVCf9P6rEIkPyK0c?=
 =?us-ascii?Q?/6gYXnllo9uInbMty2Dok9rb6PmIYG7WrhFymnBzlPvh97sk4RvxMzV2MmZO?=
 =?us-ascii?Q?12jev05airAldsfO1QlOFQCXgPoSdu+agAMVKdZsieRPBvInvF7zkWszzMXw?=
 =?us-ascii?Q?QjVfSBkBMF8aNlLm67tN/d0XdmZO+Vf+4whfpuqz+muU+bdw3dCY?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c00d37ab-c107-40fd-18fa-08df5ad2adfc
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:41:41.9298
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gxVGu8QmcAt8N9++iJRlISzIuXu//ND6csT/AuvkWlkCCI9XrS8MnahxAjgYun0gfI05iJe1j+bgXoE0E1ILKXJjhcfF7MSHWgsmom+EvmrZm4KTowLI1FEdU9xPueQw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8801
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_094146_969602_A42456BD 
X-CRM114-Status: GOOD (  29.93  )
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

On Thu, Nov 19, 2026 at 11:02:22AM -0700, James Hilliard wrote:
> A cyclic IRQ queues a virt-dma tasklet with a pointer to the active
> descriptor. sun4i_dma_terminate_all() frees it without clearing the queued
> cyclic callback or waiting for one which has already started. The tasklet
> can subsequently access the freed descriptor. There is no
> device_synchronize callback to let clients drain these callbacks before
> releasing their own resources either.
>
> Serialize both half-transfer and end-transfer IRQ handling with termination
> under the virtual-channel lock. Recheck the physical-channel association
> after acquiring that lock so an IRQ which looked up the channel before
> termination cannot use its detached transfer state.
>
> Use vchan_terminate_all() to retire descriptors until synchronization. This
> clears any pending cyclic callback. Retain them until a new synchronize
> callback has waited for the IRQ handler and drained the tasklet. Drain
> callbacks before freeing channel resources as well. Termination itself
> remains usable from atomic context and from a completion callback.
>
> The shared helper retains all collected descriptors. An in-flight
> non-cyclic callback still owns its descriptor on the tasklet's private
> list and retires it when the callback returns.
>
> Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  drivers/dma/sun4i-dma.c | 41 +++++++++++++++++++++++++++--------------
>  1 file changed, 27 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
> index 225e4a53502b..b0c91dab62f0 100644
> --- a/drivers/dma/sun4i-dma.c
> +++ b/drivers/dma/sun4i-dma.c
> @@ -293,10 +293,20 @@ static int convert_buswidth(enum dma_slave_buswidth addr_width)
>  	return (addr_width >> 1);
>  }
>
> +static void sun4i_dma_synchronize(struct dma_chan *chan)
> +{
> +	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
> +	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
> +
> +	synchronize_irq(priv->irq);
> +	vchan_synchronize(&vchan->vc);
> +}
> +
>  static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
>  {
>  	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
>
> +	sun4i_dma_synchronize(chan);
>  	vchan_free_chan_resources(&vchan->vc);
>  }
>
> @@ -322,7 +332,7 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
>  	spin_lock_irqsave(&priv->lock, flags);
>  	for_each_clear_bit_from(i, priv->pchans_used, max) {
>  		pchan = &pchans[i];
> -		pchan->vchan = vchan;
> +		WRITE_ONCE(pchan->vchan, vchan);
>  		set_bit(i, priv->pchans_used);
>  		break;
>  	}
> @@ -339,7 +349,7 @@ static void release_pchan(struct sun4i_dma_dev *priv,
>
>  	spin_lock_irqsave(&priv->lock, flags);
>
> -	pchan->vchan = NULL;
> +	WRITE_ONCE(pchan->vchan, NULL);

use seperate patch to change WRITE_ONCE()

>  	clear_bit(nr, priv->pchans_used);
>
>  	spin_unlock_irqrestore(&priv->lock, flags);
> @@ -970,13 +980,11 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
>  {
>  	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
>  	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
> -	struct sun4i_dma_pchan *pchan = vchan->pchan;
> -	LIST_HEAD(head);
> +	struct sun4i_dma_pchan *pchan;
>  	unsigned long flags;
>
>  	spin_lock_irqsave(&vchan->vc.lock, flags);
> -	vchan_get_all_descriptors(&vchan->vc, &head);
> -	spin_unlock_irqrestore(&vchan->vc.lock, flags);
> +	pchan = vchan->pchan;
>
>  	/*
>  	 * Clearing the configuration register will halt the pchan. Interrupts
> @@ -991,13 +999,14 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
>  		release_pchan(priv, pchan);
>  	}
>
> -	spin_lock_irqsave(&vchan->vc.lock, flags);
>  	/* Clear these so the vchan is usable again */
>  	vchan->processing = NULL;
>  	vchan->pchan = NULL;
> -	spin_unlock_irqrestore(&vchan->vc.lock, flags);
> +	vchan->contract = NULL;
>
> -	vchan_dma_desc_free_list(&vchan->vc, &head);
> +	/* A tasklet may already be using the active cyclic descriptor. */
> +	vchan_terminate_all(&vchan->vc);
> +	spin_unlock_irqrestore(&vchan->vc.lock, flags);
>
>  	return 0;
>  }
> @@ -1128,9 +1137,15 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
>
>  	for_each_set_bit(bit, &pendirq, 32) {
>  		pchan = &pchans[bit >> 1];
> -		vchan = pchan->vchan;
> +		vchan = READ_ONCE(pchan->vchan);
>  		if (!vchan) /* a terminated channel may still interrupt */
>  			continue;
> +
> +		spin_lock(&vchan->vc.lock);
> +		if (vchan->pchan != pchan || !vchan->processing) {
> +			spin_unlock(&vchan->vc.lock);
> +			continue;
> +		}
>  		contract = vchan->contract;
>
>  		/*
> @@ -1138,8 +1153,6 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
>  		 * interrupt (odd bit)
>  		 */
>  		if (bit & 1) {
> -			spin_lock(&vchan->vc.lock);
> -
>  			/*
>  			 * Move the promise into the completed list now that
>  			 * we're done with it
> @@ -1173,8 +1186,6 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
>  				disableirqs |= BIT(bit);
>  				release_pchan(priv, pchan);
>  			}
> -
> -			spin_unlock(&vchan->vc.lock);
>  		} else {
>  			/* Half done interrupt */
>  			if (contract->is_cyclic)
> @@ -1182,6 +1193,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
>  			else
>  				disableirqs |= BIT(bit);
>  		}
> +		spin_unlock(&vchan->vc.lock);

use seperate patch for irq lock change.

Frank
>  	}
>
>  	/* Disable the IRQs for events we handled */
> @@ -1276,6 +1288,7 @@ static int sun4i_dma_probe(struct platform_device *pdev)
>  	priv->slave.device_prep_dma_cyclic	= sun4i_dma_prep_dma_cyclic;
>  	priv->slave.device_config		= sun4i_dma_config;
>  	priv->slave.device_terminate_all	= sun4i_dma_terminate_all;
> +	priv->slave.device_synchronize	= sun4i_dma_synchronize;
>  	priv->slave.copy_align			= 2;
>  	priv->slave.src_addr_widths		= BIT(DMA_SLAVE_BUSWIDTH_1_BYTE) |
>  						  BIT(DMA_SLAVE_BUSWIDTH_2_BYTES) |
>
> --
> 2.53.0
>

