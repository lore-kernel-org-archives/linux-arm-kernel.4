Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18861606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 12:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4+MNvRMk;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=xEKbEjOm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=caYKlgquixbYnL4Cj/uJ58p4H51Q12Ofr5V+URVWH1M=; b=4+MNvRMkSOvJgSmr9fT77piotN
	tjTY/R/rKUa5s0tCRFYrBfbzpdGvCC9aiA2fZGwUWEDEEdQArolo6POKfoDBOZ3OpuNdlC/6EmFYG
	hZLFpozQGU2dR+MXhqHcaX2jq6fcnZs71z9GiiKh4rZFdmogr51soSH+65yFF6BHTGxg3FlLAle9O
	pq/63caSoNLixedjS2dl1U6K+rKjsjd1oPQhxKhbfJ2NS/9g9+thuaJ3vRoCwAExsSbYVFq5qjaMw
	GeXUDqPwD0RTxImyYGMhAECYtuYsboVN/3XUJdMEqZ35Lza5KY0i5o4Gr41U9jOeFs1In6XG+1I1W
	C+bArqjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcQd-00000007zLY-3KNC;
	Mon, 21 Dec 2026 12:23:47 +0000
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcQa-00000007zKi-33Pz;
	Mon, 21 Dec 2026 12:23:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kF2BwDaLbiCQQRz2+TH/r1Xa3dxLpxT9dKSsDsvEtjKbosm7ZR/JgSwR0+fq95opOARrwrpK1kpl36ja2DAIuF85Xb7es6gmIhroQziGzRgiNlGpcDeEI0unWD7+cAxi2gU+LiYLN+eOkCNfAZBfyr7zTshW0tZhxXz8H7EDXeMV5V7pQfHrxrZNO3p7owSZ04ZNgI3RkRBoqEFiHisj6eVxGvVpRAbDsjqDk4svIeZd6HxnVTbP/hRfeMkVD4QeUVZ6P9RoSaRHyLb6I6QHqfyURGdRf8Px/Wjhr0r3hn7DwCNwuQXrudaJcwyzlsEWPTnevAJOaxEMDHDeJmh9Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=caYKlgquixbYnL4Cj/uJ58p4H51Q12Ofr5V+URVWH1M=;
 b=XGuXriidKZvQZ4YEWnwqcfozp4swBKiToeS4+5Q5ismDUQxbOn7910O0FmupdZCGfaM0J5XIQB1AE92Qt9tBOSoUZ9cU3snvEcnoDOpT2uyGrsnBlkC775MYTqfshsEFZYbPZKGIc35cFYkX/xrhmXGFjM8m6Asn4JU+E+IXHNEPMkLPeOfJ2JZm0yXqBRkY70DzhKUGnZ0RlYJpHvlod7yLC+XrA30G6CenLdCzpon8pRM1FAqdAgmNJYDbNHzaW2M1p0JYrtubRYTJWGBoKP4yNBvfagJjsLgxwBxDQpbrprRtJbChtTJrgjOdEnXAPIx7V/gZGsyywXjCqxZm3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=caYKlgquixbYnL4Cj/uJ58p4H51Q12Ofr5V+URVWH1M=;
 b=xEKbEjOmqQ2/l91mMcyhY/ACZSjSQVWc8Mz7YvFrBsZb7h/5rt3eVeL8tWELyuZpl/4GdxxETRS8VhIiA1biD1NoLwo1p11EPUxowGrjScePUFLmSHm5TDkNyxZmumGcDgoL/9WqmNxoAXZ3lMdHjlDihQxp6MFwAc0mj9wmYL4ojuT2dRrYjZveDp/mI8jOtIdDnT8KjdcSNunXItbgLTc0xUQlmrHH606+cfQhO2dmIHuChCuXgoy4/EaWUay69nmQXl2/I2hQ05ekwXcvMVlToon0x9BJQnFqWkFN+5xK+xlF3ALnd2ErfSgBp35y9J/oe9APNzD1u2/9l9yyYA==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by KUXPR03MB10632.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 12:23:32 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0731.010; Mon, 21 Dec 2026
 12:23:32 +0000
Message-ID: <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
Date: Mon, 21 Dec 2026 20:23:28 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Mayank Raut <msingh2127@gmail.com>, Jerome Brunet <jbrunet@baylibre.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Yu Tu <yu.tu@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
 <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
 <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SE2P216CA0012.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:117::12) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|KUXPR03MB10632:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1e05b6be-5602-4a7c-a4d2-795f514bf125
request-id: 8b260b73-d2fe-465c-182e-08df5f5d3a1b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|6133799003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 6+/OlAEc/KW8LA4yTOWghxdzr1aVqnsKX8bPJFbyiEBrsFCpQL19d3ZY7SlYFbHnv39sAxoHzN1BRDB6rwPcPLyox07DtNztCjdExFywmANv43s3+oZsAq/S/ihe/Z2jxFkzNylx8TyNq3ELjXFVyCsXyzKaFI6s3C3eKPvg9RUK9hea9oGgVyQhC84k3pMu+XVALGjP1TLnYQ4x6uNfmN2W8jX51s9Q1hjCB7lkC2w7aUqxst1nklxQ8JkuZGwtagPmt2QQumr7FwuMXXkN05zJQT3PN/y35O5EUkLeTlo677mKHHGuBmc5gu8/tBgf2w2I4hFCd1G1SOq8fEtwl9oNIwSN7HYVlcU59E3RgcOlcdK9Vrp9szIa+vg7mj0vceCuXfPhJT5+/EwXyu1hfHElArEYlaz99rrq84xtaSDEc04UsjZxFE3EiQLvHFW7rYAQZXXdnjxJ0xwAlHHMl1PxAkiFUU2dLYrR+EUIcwO7HMEOnUQ8v5mItHxLie8PpiQEdnpyjtz9PQ5OD+3/bOJEooIlo02lcUC5fpvvR0ARKB1J10ZBK3zEXX3A2whEsRUT10wpSu3QjHzSH7mf1GvvgSIHGoo0eRNYYaG77P/SYRKWzYlwKFK9bMPK7Slp
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Vkt3djlMd0ZEQ3l5YWtFTm9sTmUzSnNmZjlLSStjd3JxRlpna2ZUdy9JZmty?=
 =?utf-8?B?OFRqbTVyMUNMeU54cm5wN0RBRHQ5TXBKVFBubXBkVUxLUUdRWGFnaitqZEZV?=
 =?utf-8?B?WEIveklGZWlqbG52RWdjdU9MQlVQaHZqZzJLNlQ0ZVFQbjJWSVpHU1RQRk91?=
 =?utf-8?B?TnM1Z0ZVdTVJc050ZmVCcXViSFF2Q3Q3WXdJUHAvemRoQlkwamtWSzAzOVFl?=
 =?utf-8?B?Y093ZkdYMkpMVU1pT1RSdzZ2RkRpb0UwVTY1UTBkbmhYYXZQbVV6VklFckFK?=
 =?utf-8?B?b0VjOE51dWhCOFlMVWFxUmgwa1BvenoxL0tBVjAxeGFFdngzdmMyR3ZJbkxz?=
 =?utf-8?B?NmlYL1cwYWloS0kwOHlRSEVla0RMMEpxYklsNU53VXErMVlEUlN3clM0eGtL?=
 =?utf-8?B?SlFpcENXOUxZYUdTMGl2WjJUWFdabHYrYjdYUW91dUp1SGZ1cmpvSjdOWDFN?=
 =?utf-8?B?cUJkcDJOQVdFR0xzUWY3ZHBoUUU1aUNkbXBKNGsxd0k2d2tSS3g5KzZUYXk3?=
 =?utf-8?B?eFBVNndHM2d1blZPbHY1ekVwU1crKzVqZnFoMmNWWEgrbm56VWRHc2x3VkNx?=
 =?utf-8?B?NTRsUWgxZFRleW02YVd1UnV2dWYzWVVlVlhDU3JOZ2p0QVI2cmNOYXp0SS9y?=
 =?utf-8?B?bG1HQk9qeEwxVEtUZ0x1S2h6MW80d1pRQWNJai94K09LRHVMY0VMVGJuOExj?=
 =?utf-8?B?MENYY1lhTlVXTThPTTd3dTdJeE9YcFhSRW5jampadnVYNXQ5aTZsNEVlc1Rt?=
 =?utf-8?B?cXFpSm9waTRHTnVWS1pOYWd4S3IxYUlOYjlMcHVrNFdTSGFSeHJjZzRDbjVn?=
 =?utf-8?B?cDVxTWo4anRoTW5rbmR2TkRIbHllSWsvYWNTd3VSOTIrUmN6WEpJckVNbHpy?=
 =?utf-8?B?RkMxL3dDbXg0Ti9IZjVLZ2g0QjNzSDM5M2x6TWVObE1pRXZCaGFPWXBPVDFa?=
 =?utf-8?B?aTR5VXRIYnVKOUIzRGpscHFab0FrQUdudTFQQllpdjJHUXk2N0NqVDFJL3FX?=
 =?utf-8?B?TG51ZmplS3dWZWtHYm1qSVVXNTdPbFBKV3hFKy9BNHE0YlRLVnhhc1liTlVB?=
 =?utf-8?B?UThuUXpiS2duS2RwTXBQUzMrbWFqTUFXYXpJalRxdHV0Ym9BM1h2c290MUxH?=
 =?utf-8?B?aE93RXE2WVBDbTkzOUJqL0pnbDRUcUI4MElwNU1iSzY2QWtRMTNGbTh4UlpX?=
 =?utf-8?B?Njc4SDF5R3VGbWRENVA3K29KeE1TYWdzVzRNWE8yMDEzQmlOeDh3eTNNcnB1?=
 =?utf-8?B?RGJ4YUJZZFpSRnFodmE5dlZwWXBROUJ1cFRpZjVOdERDNWllWFE0SFF2RkQv?=
 =?utf-8?B?azNlbCtNNFhlVU9YbTVvelhhZkRwT2h6REQ0ZG13OU1mNUEzQUhPVksxSVBq?=
 =?utf-8?B?VWxBK2MxQ1QxYXlCTTByNGw5VU5OVGV0RkxLTkJJMVFvcFZ0blU0MkVnaTV5?=
 =?utf-8?B?akdJbWgvR29xYnhPL01IdWNOcDBnVlpZc3pHRWp1M3ZRVHk2YTk0b3dNa2Nq?=
 =?utf-8?B?ajFJVjBNb2ZQSERJQ29UNnBKcFJWejZyZXJqQWJJVzJ5Q3FPNkcwNytHS3JU?=
 =?utf-8?B?elF3allSSEJjZFZ6VUJOaXhsWGxGbVYvdk81eTQwMXZRVm9UdVFPZS9Xbjla?=
 =?utf-8?B?L0xtajdQZ3RsZUw5TUF4U01pTnF4ejEyL0F2UFNRZDhmTmhHQ2hDelNFZkd5?=
 =?utf-8?B?a2ZYalZ4enFuN21McHhrVVgzMGRoc3NicFdzSjA1ajlnZ0FLcW4rZFpDUzEz?=
 =?utf-8?B?TEtJSk5GSjBTZ1BkZC9jTkNsNDN5YjVhZEJVSW5pcTRKcitoc3NMWkJobnRC?=
 =?utf-8?B?dFdzNUJrK2VWSTVZMEdLVEZ5R0pKMEFoMy9ZSUdwR3ErT3pRNlJUaU9yYldK?=
 =?utf-8?B?S25rS3FaNEFMMDNDb0dTTkVUUFpNQ1kzVlNHWXFqRDVVUW5ka3ZnV3JrKzJp?=
 =?utf-8?B?R2hRcXZjaWRTZkF2OGFnZTRmVG1yTEFDL1pBRVZPcXVLLzVUYVN2Uis3K1JE?=
 =?utf-8?B?cnJIWWZYbnQ1OXZpejlPdmR4YnJsU1VxN2JlcUc2bWNWUnpXZ2piMHozN0hO?=
 =?utf-8?B?dVVQUG5LK0tYNW1rWU8wbCsxTUVZdktncWlpYzQveHozSHlvWFNEVGVpNitr?=
 =?utf-8?B?ZnAwT1FxVHB1V3FxZ2hqUjZHalRmREZlUWRSRnRnNlN3Z29iN2lsYWlBZndB?=
 =?utf-8?B?ZWJCaHN6YTlOamhPbXlBNnNJNllqU1RiNHdrM0plRHJSc1o2a2I3U0hEYVlU?=
 =?utf-8?B?cWcwN3VRS0ExbXUyWnlodTRieWJibGVOMFc5TnJGcmR2cjdWdjhyalBwaW1n?=
 =?utf-8?B?bGU1MHlBeVZiOGpSb0NYaTY1V0NHOGppSndTRkpRMG1LTjJCcjBsZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b260b73-d2fe-465c-182e-08df5f5d3a1b
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:23:32.3407
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qK9qtePT9aXIDHUSlsrIc6y3uwtidkB5kVPXKBc5lloT9A6SGrz26/Ik2BKNC5xQParlEsiFKo2FpEJE1vPrfA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR03MB10632
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_042344_774749_8B03117A 
X-CRM114-Status: GOOD (  22.76  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/21/2026 5:33 PM, Mayank Raut wrote:
> Hi Jerome,
>
>> Being that close I suspect the ip are actually the same ip, just not
>> documented or implemented in the AML SDK. If it is not necessary, I'd
>> prefer to not add another match for this.
> Thanks for pointing this out. I overstated the hardware difference
> in v1. Amlogic's 5.4 SC2 clock header [1] omits CLKCTRL_DEMOD_CLK_CTRL,
> which the S4 header [2] defines at 0x200. That doesn't establish that
> the register is absent in silicon.
>
> My concern was that the S4 demodulator core and external ADC clocks
> both access that offset. I tested SC2 with those clocks omitted, so
> the boot test doesn't tell us whether the full S4 table is safe to use.
>
> The PLL already uses the S4 data, so I can drop the extra driver match
> and use an S4 fallback there. For the peripheral controller I'll wait
> for Jian's input before posting a revision.


Hi Jerome & Mayank,


I compared the sc2 and s4 clock controllers.
They are close, but not identical. The differences fall into three parts:


PLL:
* sc2 has a PCIe PLL, s4 does not.
* The hifi PLL frac precision is different: on sc2 the frac base is 2^17,

    while on s4 the frac uses a fixed decimal weight precision of 100000.

* The other PLL IPs are the same on both.


CPU:
* sc2 has a DSU unit, s4 does not.


Peripherals:
* sc2 has dsp, 25m, hcodec, hevcb, wave and spicc1, which s4 does not.
* s4 has hdcp and demod, which sc2 does not.
* The sys gate clocks are also a little different between them.


So the two controllers cannot just share one set of clock data; sc2
needs its own data while reusing the common code


> [1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/sc2.h
> [2] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/s4.h#91
>
> Thanks,
> Mayank
>
> On Sun, Dec 20, 2026 at 8:10 PM Jerome Brunet <jbrunet@baylibre.com> wrote:
>> On Sat 19 Dec 2026 at 11:02, Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org> wrote:
>>
>>> The Amlogic SC2 (S905X4) shares the S4 clock register layout, but the
>>> Amlogic 5.4 vendor register map for SC2 lacks CLKCTRL_DEMOD_CLK_CTRL
>>> (0x200). Both the demodulator core and the external ADC clock use
>>> this register on S4.
>>>
>>> Reuse the S4 PLL provider and clock IDs. A separate SC2 peripheral
>>> clock table omits both clock paths and the demodulator bus gate while
>>> preserving the IDs of the remaining clocks.
>>>
>>> These two patches apply independently of the other SC2 series.
>>>
>>> Testing: Booted next-20261217 with the combined SC2 and thermal patches
>>> on a Jio JMSC200A (S905X4) into Debian 13.
>>> eMMC ran at 50 MHz and SDIO enumerated in SDR104 mode. The clock
>>> list contained neither demodulator nor ADC external clocks.
>>>
>>> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
>>> builds, hardware tests and drafting these notes.
>> Being that close I suspect the ip are actually the same ip, just not
>> documented or implemented in the AML SDK. If it is not necessary, I'd
>> prefer to not add another match for this.
>>
>> Jian, could you comment on this please ?
>>
>>> ---
>>> Mayank Raut (2):
>>>        dt-bindings: clock: amlogic: Add SC2 PLL and peripherals clock controllers
>>>        clk: meson: s4: Add SC2 support
>>>
>>>   .../clock/amlogic,s4-peripherals-clkc.yaml         |   4 +-
>>>   .../bindings/clock/amlogic,s4-pll-clkc.yaml        |   4 +-
>>>   drivers/clk/meson/s4-peripherals.c                 | 243 +++++++++++++++++++++
>>>   drivers/clk/meson/s4-pll.c                         |   4 +
>>>   4 files changed, 253 insertions(+), 2 deletions(-)
>>> ---
>>> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
>>> change-id: 20261219-sc2-clk-c3c16df667f7
>>>
>>> Best regards,
>>> --
>>> Mayank Raut <msingh2127@gmail.com>
>>>
>>>
>>>
>>> _______________________________________________
>>> linux-amlogic mailing list
>>> linux-amlogic@lists.infradead.org
>>> http://lists.infradead.org/mailman/listinfo/linux-amlogic
>> --
>> Jerome

--

Jian


