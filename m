Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529B0606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HF3OxDQD;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oLVUg4C5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Lh/hwCvyDKqbisQJdtqF7BuL8c6twoCsZPJelyls3qM=; b=HF3OxDQDlyheFlsvuk2fuTZwOF
	iwJSqQzXAmtgo4hTcINBibVWM/KzfuxXWmDLtQglrT5TLyW+YN/1/AnMcUPD4KYxf1nJnXjgO4mZz
	cDqnYRDcZQhXuixGVnNdHdYOYNGxbqDlLXnzpc0Zgzicliw7LiyuyhdC0+tzYJzRWbmkvjwo5VJe5
	zEmeSnmOEnpgzdJUl/VmNA3qyPIuFFfHeB3EkqCgqrhCAYAQ6AfPeYpNU7+VxjZAMOZhebGOEY3qq
	mAqLlcZ7ROq5mGJjLd6DvYqE7eaxbmKyipOKAi5i9nL+csQZVOSBUtJ/yhFneXrDfN5KNgHW0qv5H
	OGCRyGyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYhf-00000001FnR-3hBE;
	Fri, 04 Dec 2026 19:12:19 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYh8-00000001FlG-3NMl
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:12:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IOpUW+SEuiYg0uatw1IQm+xmh1RHcf5MMNwzrG8OX4gIC+0oW79v5/ro6da7zSbFje2nrurxd/Qp8R4jxyDIQQlpOmPrvx+ErZzfd2AAItcYdHnYTjF77+C9wrY3mzxLqRvwgImyXwYjeaeC+GIC6dGSvDvboZuEZ7+a5rr0wJsbMW/iBAIV8B+Z5DJ3nBiF+027cwnooV5wbfN7DgyO6Z/9LH0oVyPG5Zz6xUkGeLSfxoE4uVngVFHd+y51V9e2oOJO8znUKCHx7g1r2FFYZ4NEwIaTUWKA7GsnHrxn0vEXWXyMbSa0BMBDLXigLzzxtuFA/5CBgfYxEw4sv7FLDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lh/hwCvyDKqbisQJdtqF7BuL8c6twoCsZPJelyls3qM=;
 b=SDHtmNXEOoE1oiX+jGU8z0Moz2o2AK+I9AYi61PNBbZo2VHGznPdMoNWSjPDXpIz81Cy6KgNVvKw2/9IJLdNCNezIsazmdjmfzNopzQ9rzv9OMCiGzDtssUhFgccCf7vjtCbnXXCo1LbHfqiNPyum7DcttZtAGLDBMtE9fgHJBQw+Y9B4xyV9L606DPvMgTpqvOL27RjAnEfHB47sIIjhsCA2mGwAKJfGfRnDaG0zpZaPckaZk9ZiW8r6eucCZcmYypLyulzIj8L+Q+S35TgFLozmOgC/aTyKBqGAt40/UgI3qGxNzRtuolKh2+NERZvHuYV8grew/trYGorv3RD1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lh/hwCvyDKqbisQJdtqF7BuL8c6twoCsZPJelyls3qM=;
 b=oLVUg4C5Cb40TT5bqmR+YEYtozh7UsrEzSG2nwO3LfFsfQFp9ZDwnXftQUmjxWQjxwh/gBraDbkPAZE8Yh1/Lj/WKHS9RHYgi8lD7SvOUPOL8L1cS2+rnTX/yC4htFEHBi/s2/V8so+GW6g/qfzjNhkdI8zJUC4Kr0E0xByloCg/zj9vbXMw8cekj5BuImAZhxI71Zs39K3D7GwzDEAZ7HieKCFRpWySQsFrdj1fYnlLzv/23OYqec81bo1LQIO6wOD0h3MQrocOMgN4jrk5RmVePEf7AvPvw23M80aoKrlf3N1O4xycUUPtSsXY2mZtVoPBwsBQFNP7l+xo17rBzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB9739.eurprd04.prod.outlook.com (2603:10a6:800:1df::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 19:11:39 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 19:11:39 +0000
Date: Fri, 4 Dec 2026 13:11:28 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <Jelly.Jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 03/10] dmaengine: arm-dma350: Initialize channel
 coherency
Message-ID: <axMQYJLkD9DvfQ9a@SMW015318>
References: <20261117094335.1393735-1-Jelly.Jia@cixtech.com>
 <20261117094335.1393735-4-Jelly.Jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117094335.1393735-4-Jelly.Jia@cixtech.com>
X-ClientProxiedBy: PH8P221CA0034.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:346::27) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB9739:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f5cc9f5-9c52-4b52-88c1-08df523a6cb5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|376014|7416014|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 39Gxcpfn1H7iCMGzZS9/VS5hmd6PDTINnQIyoFxEhw1EIAAOTFDlw2FX06C/26+zWvkWOP1Xn1BQgFvlqXDlzd4RU3ss+8FWU/2qNLhaD4uROK/bK6RKfMqGMGELZtK0RmpdkI5b82UkMpSdzIFIb5AYWQlUnkzuhZc5XITHyQ69FIBuBj+0n2F2edmUxet4NhUAbabYIqJKN4JWjY1poNYyf1hbpMTsUOR3qk39wlPKnmGDlUDyoFMHdr7pEYDa+LdsV1LPHjYsY1BHuwvqDA4Ako1tw9C++vkmJXI3DIBSniBy13P754Bar1YYBwhF0Mtah7RB2Xh8dhIblTK46PR3laBNLjoeTQHAGARLak8j+UDjdI/JfPCXJbDsmS5qCBkcu7tljJZU7etGJkL/52hx7h3A6R9b43/hZx2IZ++7MQCk0iDCC+LqmzoFkfHJFE+ABoIVNPsiKVJE1a2bOeukScjARwR4RiEMjT0lmkU7LU9WiPS5FOYRIYV+Q7G4awAXzdP3Z/rJmqZV3Sm02Wa4AGE9mCW2WKAMudaroAirjaXFzHV+ypMlhf+DWuL5OEeoJcX/YSiC8WxxXZQVHVRqWk7Tpep7Vg4kGo5BVgUGc0VoxD/q/AUbTi0Gia5FWr0Y3d+Jgmy15vUn2V8UYAfJ1iac4DCYKVST0+kDIls=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?h12WmU0h5MqdnABl/YUBj51UdpZYyI7gJr5TqApj7DHk/F5cmwGJlMTJQi9d?=
 =?us-ascii?Q?faMI/QT5uAaGUzOckHaJKMSO7pt3GW3o4DftVaJf2+8F965a0kdR6uDML0XS?=
 =?us-ascii?Q?dz5GRM2HDSUxsM3xkqkCGxtQ7kb5BvVZunOxadWlxLrcARaIZ5RvkT/XCKOJ?=
 =?us-ascii?Q?nZm6eDEy3pImzaI9vpn7vlPxsLawTMpcZif5ynjMoOr9WyxKFDAnbzmGewz/?=
 =?us-ascii?Q?coKCRO2MoxDikUsArhrpuSJcGYLbcOq3bykPe9DqQtAt7uZG8kK7k9Et8e/P?=
 =?us-ascii?Q?nk9o2U90oJkXByGd1WiJEQiF+FDAk9oijaXoHvSKyZFpO+hAMVfByKu700A8?=
 =?us-ascii?Q?KIksj9KOFtqjH1ldKH/AMIKUbl9Wg+9omsX0W1Q2873wlamhZYx3IaQdH403?=
 =?us-ascii?Q?Y6jFEwC6kp/SyA9MbW72hkwnE2hbKkv6K52OKGpIVo1LRzbsF+0nOtUxh594?=
 =?us-ascii?Q?+tFUp5YNsIfXFyLVJpQ94aD6PLBSEMFxvVjgWf9j8fd6DFsFAYqZngXiG8RD?=
 =?us-ascii?Q?lhvKn+a8h3BfBXcxjrUdAvAd3EWoBEdGXBN32SIgyrLUZahYru0Ns38IsBhA?=
 =?us-ascii?Q?0RG20NFJbODD0WjwPCxv+lSzwkVBrwmeW5UR0XqHbCdhBXQQ40AAiB9RHMiU?=
 =?us-ascii?Q?hRMOeZOliFtfpyn9gH2Qg2RjGAnsBIFgcZegvHeVxQvwaSnmZHJ/jFm0Gtm7?=
 =?us-ascii?Q?3V9K+jc5YZTnZd9w2tKtKNfBUkNbFFqEn+5VTehUsn6fbd/zLcpo0Mnciwsy?=
 =?us-ascii?Q?QJbKVu2wt5/FBLtvs9/DRTxXfgiPYim3AJC/p03MG6GvuwKZHO57//qVqJSn?=
 =?us-ascii?Q?jQpLqc98j1AJqFESzV1TEsJy/YlOwgqdj41l6H/8Bq7tg9Fd6Y9cJXXY9VEj?=
 =?us-ascii?Q?La6q7JNbS4ShOC0ColHwnwGUUTZ3oZgA1fiwfK/vsdjC2/wtyc2xD+pIpCkR?=
 =?us-ascii?Q?339XGq32cH2dYTL+Ruie0Xy0uJGNDwlMrddidVo7ubbMPhTsXBe7uoUw/nbJ?=
 =?us-ascii?Q?CcJi9AXd76VqG3arb79bQI8Ey71fRrPqhfLL/qVryGDSNIEZ7IKwDuLBuw6m?=
 =?us-ascii?Q?htMCKvTLmK4o14XgBITQQB/t3egdLirZksnXp4Ynu6FVtLL4Bsv4of+W6AwQ?=
 =?us-ascii?Q?qk8qWTYu57x7xxJ7CywvzDLR+Ta479VZdUUWd8j1i75EChDU3jjuGB5au8Vc?=
 =?us-ascii?Q?QChUx8hNbMEdGBrZm2+cYtb0oU2fk5/iWbE5FZZsgVRfR6LUvKI1muYJ7ASE?=
 =?us-ascii?Q?8eBomXsxEBQjht8hkZY1gXCYmZgH7vjOz617zaEAyXNg58ov6chMNeE/UFNv?=
 =?us-ascii?Q?yWIMrEPaUR1xPEA0pnjSw6lOyf+KyJpzbcdTZu08JFy+XxCIWqDbsZj4AQPt?=
 =?us-ascii?Q?t10n0zdR7ilYWlqxGvXM3L2jmELjGUAcBKSwpsBhNuSWQGQ2sy68aPLzYK63?=
 =?us-ascii?Q?x07USFUsjZb5rhC/t85kE7V/nbyIuQ1luh7IJLu4HQ4XoXLknon+40Z3pP7V?=
 =?us-ascii?Q?X17nER/uH68MkLdqhWR7RL6n01lQXgupEgcORwatgKZC0X3I+h/2TkJxWoZG?=
 =?us-ascii?Q?Je9FNBYKoKURKT7HESUjI2FqNlUhzmzgzwM1JUJKAgHcVE2fUze5zCOHWhzQ?=
 =?us-ascii?Q?IrpudRJrb927on+zJcCCP9OKFvuwO5J2dgRgGPU/MD/pzzjoFYmMliCxMx9X?=
 =?us-ascii?Q?WZZqLLohjrburUC8D01TaENol5y+20q9rcVm88eW/RjEfdHsyhtF8gttHAX8?=
 =?us-ascii?Q?hEP4tqOfYObYXXJP9XkRhEFoyA4aXNivB2Hd94jT+hQc6YlLT2Tl?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f5cc9f5-9c52-4b52-88c1-08df523a6cb5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:11:39.7731
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9GUhQdAhni3fu4xrCqXchWdEcAeufZuOHhE2O0iP7037AyPfIXC9S78zLOzcETtVpynhNdgZCxGnGl0VC44aDBxPx859/tGgxAKbqnBobpkqIHZPIthkkkW/9pd783Wv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB9739
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_111216_451667_3611CC40 
X-CRM114-Status: GOOD (  14.79  )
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

On Tue, Nov 17, 2026 at 05:43:28PM +0800, Jelly Jia wrote:
> Command preparation chooses memory attributes from dch->coherent, but probe
> only uses the device's coherency for the command-link attributes. The zero-
> initialized channel field therefore selects noncoherent memory attributes
> even for a coherent controller.
>
> Initialize each usable channel's coherency from the DMA device attribute.
>
> Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/arm-dma350.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index d9f1d2976034..266df7923d7f 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -625,6 +625,7 @@ static int d350_probe(struct platform_device *pdev)
>  		reg |= FIELD_PREP(CH_LINK_MEMATTR, coherent ? MEMATTR_WB : MEMATTR_NC);
>  		writel_relaxed(reg, dch->base + CH_LINKATTR);
>
> +		dch->coherent = coherent;
>  		dch->vc.desc_free = d350_desc_free;
>  		vchan_init(&dch->vc, &dmac->dma);
>  	}
> --
> 2.54.0
>

