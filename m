Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947F7606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ggDgpfkA;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=iFeKSb65
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZDPacD8vxFmD3rHHC/uDha9njMTssEurX1s+maEvhGQ=; b=ggDgpfkAQ//JxcKsipxYxf7/Rn
	hmbF7DW1OVFL5OPEE9QSEz5smZg90BeW2QwkolrbeOKXYyc1p0FKy5MfxAmzBq63cdn1ceUUlfSyT
	UI2fFb+z50r4/onQICXFYMSX80NKqJwkfRyd/bnk+QKezlOuKfZQoxKtKWHiQD/INuqnOQSYemy7M
	Mv/zmLSXFDwBMWxi06u/6UZmTVatX+76U1HjxXCHke3y3a9MBDZjY2yFg28y+Ey5fEctmo4/Nmjzr
	Wvcmf4vZ+IIZl1VxEMAa/zpJGF0R9jlw7GeGAQKrivZ0zj89jIrHAjgRXKAM8M9bB59TKsVs4hBmn
	vBjuCH6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYoq-00000001GXw-1Anb;
	Fri, 04 Dec 2026 19:19:44 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYof-00000001GVR-2JNP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:19:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LWgLVsyV4n0Bcxc2cta3KgfbOlVtUwvdXXKncwtfyDNV3C8GA3U2RWh/dDIZGjNmi0k9hRPzxdIOxcxgYgie1j9cW9d6q63KfNuRhfk3XJSFQvYYbr7OYMWTPXG14zUPrVVCAO3aU4U3WBQd/Sh0tuhyQ9eNsDDCdon/Nd+KPRqpf4dXQ+hM7jwyn3nsCtTd8hrYxUO/xmBRO9aa6r/DWel/EnCKJTEM7g6mla6rw0P7IwooixtnxR2UDDbcLgCJ6DEf4UFAVdXLwa2I1KVElkucV377n7w70K/0dLGA6KlU+xFZYDzy9P38KpTG48gaFU1PAYH/QbJN4XSyMC6Qfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZDPacD8vxFmD3rHHC/uDha9njMTssEurX1s+maEvhGQ=;
 b=YE5HjPGstw3CMGTIQcYmK3E2VG6nlF3LTX6PrHx+dRsxcPKrzFQPbrWmrNrpG4tU62VorCEuaYlJNUXJwhGJQPrve7AaPAIPmuoBju02kvgL5zdgiIqOS/i/OkcUI77j8wrS0zll/iUgSdlqIryJ/gAUDdFJNRolPaNAXVl01YvoJI0vsECXMKoN5k6jVTGixu63WcxBogEfAypCcBoFm/eFB6jCKhrJ+a2gJipBwMdq5UdmxNKkv2srku6IbfL74GhHU6+9ZknJSfyGs6pZPCaE/TtqJPVcPFqwk+HJiuVD9otAgrZaV63v0pzAKny+XQ75ngKOznhfCm8VszbBEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZDPacD8vxFmD3rHHC/uDha9njMTssEurX1s+maEvhGQ=;
 b=iFeKSb65mrMfZxMupEBuQlan47lFub0FkH5bEYPf8GSXAWliGD+ZN/Cji1lReazqRXGiEc9WTeThVFOPdxb+UGX/8qWaCLcH2+1xz4Sv53CwzBX2+/5jdJm2x8UrCtaxxtKp+Iazq/SzOskvNYXC51nJUhfW0YADxAgpoguNXGr6q7P9/JcvXYMExcIBCZ6Xk/Vzw8RcOEaQfARuECMLcYsIss1vQ2VM0xl6JrLsBhdoJxQ6YObKOV48A7RNiOwiXWEKRgHbFUg1YNfjKnY+RkqzAFoBEPCh4magMKNHd27cNq3awilT+1NlsV9aBN0qti3DsjaoWqcy2ayT/GDjBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10615.eurprd04.prod.outlook.com (2603:10a6:800:26a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 19:19:29 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 19:19:29 +0000
Date: Fri, 4 Dec 2026 13:19:20 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <Jelly.Jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 05/10] dmaengine: arm-dma350: Report submitted
 descriptor status
Message-ID: <axMSOE878y14TYUM@SMW015318>
References: <20261117094335.1393735-1-Jelly.Jia@cixtech.com>
 <20261117094335.1393735-6-Jelly.Jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117094335.1393735-6-Jelly.Jia@cixtech.com>
X-ClientProxiedBy: CPBP307CA0021.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10615:EE_
X-MS-Office365-Filtering-Correlation-Id: b28c0643-803e-4d59-c785-08df523b84c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|376014|7416014|23010399003|366016|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: VQhdyqtcKs/eAOZ6gErcL69/x5H7u/ocqAG+doUtSKI/hHGKuDrDZNzs0AJZMyi62X2xfjWK836ZGF+lxT9D3THTzKnDAnSz0qtcctdNjbfLyGcVd7P3IZ8l3eu1jyVrme+AY6hgmb0XKCQAQCFRkicmFo1wm7X0eHl+HeseJpgFLnsM/yct29sQscAyA86K2/vMBBrVfo/Db1Fz4KXuFcW5toBGb3mqFZBYPZyX4cPfT4rg5UxUjsUB2SK+aWC7iaUvbfKHap/nMtWgV8hhBqys4evesgmulsC43GXKnCLyZP6NkZNebc3Xeys5tIFVqzwsMtE28sPtNxMmqjnDG3vGbOdmVTr97dS9N/7swKRC/8gyeSYeOgafjkWRm3FcP4WOD9+0C517ov+7WcQkO0skquDyMM9X5CqZN4bxkf1Tbv50W/vq5RxdvUwp+jNXm8hunkt6f6NfNXxPihnFqwafCHBLOwqKt5rN+LxuKieQ74yYj9ZneV0hpZkge61jvt1f7Rv0s+QBmj+QjhEzLvdbMSmwRDaC8UCwxVNTzi98PARSNDmpiqcP5kN8pZTLPbNCu8CDRTa03stC/93+XbXoBagZZ3g9cGk2b5zMaeBsz277YFa8T3oBCglFJPS+XEnFjVhYuNSL0DVWxFnCBLcvBKVkgbn8Ry3Bv1Jhd6o=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?elAj4ZnXEbGiCny448S8h1u4/fGmSq2a+NPThZBl2OyTJB9bK0+CEpfr6I0K?=
 =?us-ascii?Q?g0yUqOUjrGlmgyqT/FjQioHzCj04QiE4+ASAdGesZ7/aLj6spN67bAVZPhbP?=
 =?us-ascii?Q?8V0AlvOCgKhguDY3CgdjhbXTZ2HpuNb1hZHyTTBAc8IBhG1YGNtHHWPXYv9B?=
 =?us-ascii?Q?e6qN85vzT+pOOKhcIw9LfIwuSczNN5h8o3ClBzcEhPT5XWuE2Wd88fn0EvIo?=
 =?us-ascii?Q?RYITxYdlvMWgansgPJ/BqtS9l78DtTZEStaxsHE/JuAfq0Zmwdhk93qHSrqY?=
 =?us-ascii?Q?JAR5RXiZ8+crLQPul8PwI7sT3Wy3Wi8x9TsxoSJ+v+zs5WUuecftWrMTbydP?=
 =?us-ascii?Q?8ZPuS8z4RTz8cSJt14waHmfU4IDa7C0KKxxAs3RMdrU+D1bv5MOi3XktQkYb?=
 =?us-ascii?Q?LLHJG92Euz9jDwyYGPpfGp0vHsYkJzs+7nqIdAAMeS3Oq1L4Ik4ly+F4WxOT?=
 =?us-ascii?Q?bmH0ayweNcidM801C7h3Ilkzwphq0Q8MjoPUWPOTWGfyMsezQznZ8liDmGiP?=
 =?us-ascii?Q?ICn9lVcg7rVf7VRMgZYp5Tkph9kqgNQCMM7izvW937wbhIcHVktJTj/A8zLb?=
 =?us-ascii?Q?9mrPdNNl2VK6TAHwkI/Tf1bTHSh0cKm9sfBDBxlefSiMhR8yBKfbp3nAAibI?=
 =?us-ascii?Q?fyK4qjXquXbEgOWGftMLipfe28CkXMGpLgDa67gAZjCNBBDYSmu8sH8r2Yk7?=
 =?us-ascii?Q?fCsyjIzo9oaIxxBtwgET50u/6uyueHHp23rorODbOni772Uuc80t6MofZ+IA?=
 =?us-ascii?Q?1XddOXkrEysv9bPhYYzYYxiAK4V0s+nS6fymJU4J+JPySQsWwe5duS84yi9b?=
 =?us-ascii?Q?Erw3gl9CEfKw+O3z1Yf6E54qxi2d/EZUusioimeoxAsBkwzQhFIYpkRxIs+g?=
 =?us-ascii?Q?gIlCsWMdLg27x9BU3POZBZv4fRkR6ELwGIf4l9L7uRFiKX6oYzhyY46SiBZ0?=
 =?us-ascii?Q?A2XdPsSAQTj/b9yWJkCJ64VjBBFEO/PHiFyqtoIV+fN8bNHi4Bvi4CskHOzU?=
 =?us-ascii?Q?wZ54iYbX6qSNb7vOuv4ourmKYuCaNZjvyYWUy5s9Sy6yUQluQDfChwXEIq9x?=
 =?us-ascii?Q?2HsMHH8QQR2TkRf8xGOfQf27Q7KCj2dulR9lyEGfladFOXKQd8Lk5aSQ/WjX?=
 =?us-ascii?Q?dsohsXWXEcYGT572Ku7iQ3hZp0tP7s2XeLfmHpT3JYPTJt6ChmN9LvctzmcU?=
 =?us-ascii?Q?d8Exh2dBd3QK3GnV2mNS0FrESoCnxyvGsA2p96nicMrbq3GsbexpK9y86kUk?=
 =?us-ascii?Q?A26kFUfZGKfzgXzmjm5pXs26I0IcPKmzsMxLxQJ4SeZ0SUL9G4ZI0pV9g+kT?=
 =?us-ascii?Q?DKdH4HMi+Ijh+IHg6nkyTIRw1r8tX6BKCssIG3htF2uIGLLA7GUyKRGvtxuG?=
 =?us-ascii?Q?vVuVIgSLkWBxZA14PyxgPDPfBphz3pma2EDOPsbqFdOk0wJrG6XN56tshEk+?=
 =?us-ascii?Q?jbMGtN9ECLPE0HDgcDBHBjGVZq0rx+BfDDDD6YyHt83+EIG3gPKTisDvkfy9?=
 =?us-ascii?Q?WVt/1N5+bWp/qibz5yuUSojG6xviheh1/6ITIqozhLVzdRAz/bgrU+hpjDsp?=
 =?us-ascii?Q?ybsfUeFK4E4RYSRVQPekivo7f5fS26SODum+SQwxhJMdX4x24leF9TPTmlDk?=
 =?us-ascii?Q?ufwhE8aWn3jLEvV2Vx/c9YcYjx63ziqL+1oScttAb7QU1nLAZelYhFjiQ2jG?=
 =?us-ascii?Q?zZIF+HdpJvtiT7+fe/w+eamCaKXYGN1Mot7QmP8Hs/AdsszlylhL7spuh0K7?=
 =?us-ascii?Q?ZSjvOM3trlw3M0DYn+0PwH76QCkhRjDMA3v4LHa3tW5+sV64p3g0?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b28c0643-803e-4d59-c785-08df523b84c8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:19:29.6825
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qt/UgOgNKK6e4SiIkOMwb3lYw/CeAryeYZWirXgDn3BWi5jcsyWPW789YjwukOkfvMNRCHl1k/913wDH7A16WwapAbedx5UKygyEFl1e3a7Rospj1/7JR/RWo8J2J6UK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10615
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_111938_157102_42858CC8 
X-CRM114-Status: GOOD (  18.79  )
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

On Tue, Nov 17, 2026 at 05:43:30PM +0800, Jelly Jia wrote:
> A submitted descriptor can still be on desc_submitted before issue_pending
> moves it to desc_issued. Searching only the issued list misreports such a
> cookie as failed.
>
> Search both submitted and issued descriptors when reporting queued work.
>
> Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---
>  drivers/dma/arm-dma350.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index af1b030b955f..f785251935f4 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -390,6 +390,18 @@ static u32 d350_desc_bytes(struct d350_desc *desc)
>  	return ((u32)desc->xsizehi << 16 | desc->xsize) << desc->tsz;
>  }
>
> +static struct virt_dma_desc *d350_find_queued_desc(struct d350_chan *dch,
> +						   dma_cookie_t cookie)
> +{
> +	struct virt_dma_desc *vd;
> +
> +	list_for_each_entry(vd, &dch->vc.desc_submitted, node)
> +		if (vd->tx.cookie == cookie)
> +			return vd;
> +
> +	return vchan_find_desc(&dch->vc, cookie);

Update vchan_find_desc() to search desc_submitted

Frank

> +}
> +
>  static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie,
>  				      struct dma_tx_state *state)
>  {
> @@ -407,7 +419,7 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
>  				dch->residue = d350_get_residue(dch);
>  			residue = dch->residue;
>  		} else {
> -			vd = vchan_find_desc(&dch->vc, cookie);
> +			vd = d350_find_queued_desc(dch, cookie);
>  			if (vd) {
>  				residue = d350_desc_bytes(to_d350_desc(vd));
>  			} else if (status == DMA_IN_PROGRESS) {
> --
> 2.54.0
>

