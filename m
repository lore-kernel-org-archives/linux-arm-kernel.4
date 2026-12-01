Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B27606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 21:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xQecXqJG;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=oYhzbQvt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	References:Subject:Cc:To:From:Message-Id:Date:Content-Type:
	Content-Transfer-Encoding:Reply-To:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OH2ny9I/FIEq6c6Ezf9arSJAeg/aul2x+CnEurwB7FE=; b=xQecXqJGE4vBfgzEBvYGq7mAbt
	BjG6whHDQrMGNun07SSesoyvc6t8Q5vBPCixmCFIKMRGceaVLIU0XQzGuGi5JiOr2kzNqVI3tzvxO
	MfxNx1COCJn2CWfM9lExTffFbKC+FpV3efufAEtEUWYJWEt1+bvHfbjA2MkaULEjnzirL9qjQmxmF
	TeIDmzX6N8932kXN9IN5v0N6NRa2SzpV9ZHDPzFpKRtsfNTvC7mEZUEEBXlf1Y6YjcwpBtFC1WsGk
	BsabbPZlS4CrBBc5l1r77W7GDiLl6+2SkwNFXsxphpHaU4rtIsM4HbM+ZnJag69I/lzv0YWB7xsHx
	jnKUXvtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVLu-00000009TQs-1JZh;
	Tue, 01 Dec 2026 21:25:30 +0000
Received: from mail-uksouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c205::3] helo=LO2P265CU024.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYVLq-00000009TP2-1t7k;
	Tue, 01 Dec 2026 21:25:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TYWCuowW93SMCEgHq1n3lrrB+maAmvD/s1gNRJ/gYsXOoI0qfSXb7CveI+lkiOyC53Tqi7mgB+UsClYXTGVTxcLZUkGatq0hh2ZsvpLiaWvaTsIgruhgTMZERfI7OdrC9CbFE94KagWnjiNa9+8ibUgkcCkQj3iPEIMvSWV6FriyiZB34Z9jMkaNy5uob/9jZUwcD6a+Vs9TQi/ghfbGVb/a8GbRkGaajw7n79uXdwoX0zomyogWbhB/xsO1MbdpD8/HXkWtD2ggDgOAVV7tdbUrtze/A7R6WWPNXgmsMdRcM9u9vwsQqM1KZHuTyBwT2ee8oOGwNP7n4UQWAz2aZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OH2ny9I/FIEq6c6Ezf9arSJAeg/aul2x+CnEurwB7FE=;
 b=Fkh8hx0eNrgKseHyy3FGrk9nM2tgeeGBML1G739lXMWceivPycEOOsHlsEIGNKBL3BNKBLq1QaezGg8jTmrr3K2xMji41qKqmYNMAN5AaCBDygfylnDqxJ1/ZPT2xgcypkZ8zg+XlEKCa8eJI8KGSA81pFr/ZpMwDAPP3EjvbluTbZTf6KoETDpVUTpPWdnzMlvsp/jo1LyEWvh/LFJBfhmp9938obGyY9IIQMVSt991196qoP1V3cnoxgWXBzS/AFf/6oGeAJnXb0lBkeRzjML25qljpMvvWJrss5oKkbSsfHkzvmM6OA0wflhWGcwI19n6nDV9azDBDyCCrrjstA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OH2ny9I/FIEq6c6Ezf9arSJAeg/aul2x+CnEurwB7FE=;
 b=oYhzbQvtThN2PLuH1WbW9l4u7tpWKW4BXooctnoGlUr7tu8SLWAbpf0hMU4BIeA0+KS6XLsHnlePXbsMYP+9b5FNB7IxL+YwTTl80KPxUMpGUK6AP8/3vcC7KJHPR6IE7BTVGp2k1Be17DlKCDAO9Brvzx3wD5T8mOv5ej2YtR0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO9P265MB7758.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:3b9::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 21:25:20 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 21:25:19 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 21:25:18 +0000
Message-Id: <DN9POZ0N51IL.1ZSILRZ11NKMV@garyguo.net>
From: "Gary Guo" <gary@garyguo.net>
To: "Andrea della Porta" <andrea.porta@suse.com>,
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 <linux-pwm@vger.kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
 <conor+dt@kernel.org>, <devicetree@vger.kernel.org>,
 <florian.fainelli@broadcom.com>, <rjui@broadcom.com>,
 <sbranden@broadcom.com>, <bcm-kernel-feedback-list@broadcom.com>,
 <linux-rpi-kernel@lists.infradead.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Cc: <naush@raspberrypi.com>, <svarbanov@suse.de>, <gary@garyguo.net>,
 <linux@roeck-us.net>, <linux-hwmon@vger.kernel.org>,
 <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v14 2/3] pwm: rp1: Add RP1 PWM controller driver
X-Mailer: aerc 0.22.0
References: <20261125162453.23573-1-andrea.porta@suse.com>
 <20261125162453.23573-3-andrea.porta@suse.com>
In-Reply-To: <20261125162453.23573-3-andrea.porta@suse.com>
X-ClientProxiedBy: LO4P123CA0417.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18b::8) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO9P265MB7758:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d3b70bc-a889-4685-2c6e-08df4ff199bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|5023799004|4143699003|261009223027099003|18002099003|22082099003|3023799007|921020|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261021121427099003|261102123227099003|261022075727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: EoctKPjfLqxv2sNOiA0vLL2Ibe7RCHIl+jOvLSzNVys5EYaZMZsDXKvFFBT78E0yxWqlWA4TvK+JFv56vje5Udwxvvy7yXF0SBUfq32qhjGiDO3Y7lYaMrNys4mjdg49dBjQfSGtld5deNQ7dayyBhHx0HLEQDgfWFiOnOWKRcZPeFTRnwJaoOaaXV7RfXxlqR/z5SFobC74GdjVAyj3rufYDp/kyGurKoZ2h7w+7BIbvTsAok8dCifIVt3ogh3cRQM1ODxHDcpPFGYGN6p++J47HdwVSevBfruhmg9uOgIutF7Zi/0gDQ+/LZgd2bqVeK16xmN/RBbouTwRTQFfnBi9DDplhQ2kPgy7kARNEksAX6k/stvYyQ1my9Cf+i97PRz745w4H4NkPFSIFXeQpyZhJ2sV6ao88dIzrSomohIxU/pFhkyzo4OphU2I/4SKQl34PR49qjzebwhBDCoZDkLGee7D3OtCCV55J1rEkbXWJ+uJhkXmo1fdRXt7srpanxIbTVsKYZsk64XogVx5ocFL+2YfrXN8KkbHnv69rrgy2wgzMNH3i2yrT8wrrhSUa6L+mRqQT0hAxnnbNsit5AJsF8g+yWh4clrbKmMBr5l0Z8k99pY02nS5Ygd9lJI9MUYNREQMPU641DCCYuSS7KFmRdHRQ/+1U6vBL6mOJVc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(5023799004)(4143699003)(261009223027099003)(18002099003)(22082099003)(3023799007)(921020)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N1lwcXJadjFJbndCRlJCMVZGWVg3VTYyZm5PQWN1dlphenAyMnFka2RqV0Vp?=
 =?utf-8?B?cDl6Nzh1SytUM2xFYWlFYjhZMnY3SDE5NVVidTR1NURMSlljV0thcTdSbGpV?=
 =?utf-8?B?VDEwQ1QrVjIzN2RCeWt4eVFaTzIvdVFXZ1JnMithbndKaXVHOUw4TjhjWWxr?=
 =?utf-8?B?WkVYaWVBMkZMSXpTQThtMlhjSGtQeHpDUi9aRU8xbFpnNzVBTzR6RGoySEpM?=
 =?utf-8?B?c1NUUHRVU3JFQ1JTU2FZVXBNaWlybnBXYXlTN203aG9JV1F2R01IWGo1bWE0?=
 =?utf-8?B?S0Y4ZWxLck1kOTk3YlJxUlppUFlNUHR3Mzc0a0pKQk01QXhsaE9ORUF2WWR4?=
 =?utf-8?B?Z2c5eDhabFNmRkJKdmd0c3NFWGNBVjN6bGdEK3kwdVNoOEV6NkRUcG9hM3dY?=
 =?utf-8?B?VXJjRmVVRnAvZVNGdFB3d0o5dmNabVB0a3pCS1dGVkQveFZ4ZTk5QkJ3RE9o?=
 =?utf-8?B?QmYyT2Q5Z3c3Q2pDS1lXZjdvQlIvU3NFZlMxUWd0RDAvVFI4aDlaNGd3TzZa?=
 =?utf-8?B?ZnVVeWtOVDM1c0k2Y2ptQXpoTHppbHRVSVRSS2hoWlRWQXNNZVM2NnJya1I3?=
 =?utf-8?B?NmIwbTRISzh4UmtmWVlYQjFhZVJ2RUxMMkFMUkNRblV0MW50ZjhKbkFDamwz?=
 =?utf-8?B?RS9tQkhlR2tDQm1maDNIdzBmN043RnlTcGVvZmJrb2UzR0hNVDNtL0c3alVX?=
 =?utf-8?B?dHR0VHZRa21RbVh3OUhidStUcm9yTVRTTWNvMnh6clVXOEdnWThxY2k5M1pa?=
 =?utf-8?B?RVRiSmNWM0dxelpCNXQwTHFab2dMTGZBbVNoVHZIMVE2SktaaVViOUdSWm1n?=
 =?utf-8?B?Nzd6MXNzdlgwc2pENlFYeVMyaERQTmc5dmxQZUdwem84ckwzTi9kRzN5VVpJ?=
 =?utf-8?B?R3RIUFA4R1lVRng2VmxYZ0xSeDNBMkkrbUR4bzNUZ29yekxwYXJWTjk5MERI?=
 =?utf-8?B?K1pmWDJnTGp4Vnd2ZGl2ajBETFY2TkQzVjkzcFl5VFV1bHg1c0htTTkyY2hQ?=
 =?utf-8?B?ZHk2NHVCOWVGN2pON1Z5cGIvTzM2SkF4STFiNjV5M2k1Z3BSTjMyVW5PQlgv?=
 =?utf-8?B?QWVUQ3F2OFVsMHNxWW01YXZkNHJnV3lHejVMWDZXZk0vYVhLa29RWjNPN2Q4?=
 =?utf-8?B?a3U5Ui9DTDdYVzIxeXFXK0NNbk1FcGRzalBOYmJIWDFOazdKL3lkM0FIUU1R?=
 =?utf-8?B?a1JQNW5yNE81QVZxR3BwN0IxVi9NT0h1c0h3QStpdVJSRFNYdWlmVVp0OGZV?=
 =?utf-8?B?SlRzYjBJamhJdXRDcUc1TCs4UndYV0QwUERTRFJGcXlud29BRTZ4Nm9EK1Vm?=
 =?utf-8?B?M1JCaG11djBMSG1QM1pZMFlCWllVVU9jVVBzRUZUNDQ0b0IzdStwS2N4YkdH?=
 =?utf-8?B?ZTBKbWhDMG9kMDVmWVZqZ25GUENjVUFuWTBkU0pqb3M3OEVudHRrOUVFNEh6?=
 =?utf-8?B?NGdhQnBQZzNaaDlocUFmWjg4MWFXSmpydFNoN0NCRUNHbXdCUjNreldjeExT?=
 =?utf-8?B?K01qdW9id0pTYkVZUUNJeDc0cW5CaXJEellzZWhoUFZIUktzcm9CL0o4ZTNG?=
 =?utf-8?B?YjRuTTFiRlg5bzFCMGk2TEtMTXF2ZE1mS2NaSm96aXFjR2E1czJBdmEvYkdx?=
 =?utf-8?B?WjhhdEc5b1BRUGhkcXBrZlhtK3p0SDRxMzUzd0tNWkxRM2phRXJTZHgvWWhX?=
 =?utf-8?B?aVBEbHR2MG1iM3hmZWloMm5PYmEyLzlRclVpYUZYWE9MY3FOcFFkRXhRaUhm?=
 =?utf-8?B?ZDFvR1lLQUE2TXoza2t2RzBDMVJub1BEb0VweW43R2hwWWZjRGZ0Q3lhVHlt?=
 =?utf-8?B?TFZJODR1YXpGM3dnVEtScTNPT2ZFTTVBdk1Xa3ZLR0ljTVRTalIzc0piK25j?=
 =?utf-8?B?VTZVQVJocHkvaHlIekgyblpON0lKNU9IcnJiVkxmUXc1Mnc4ajFxT01ES3ZJ?=
 =?utf-8?B?dFY3bHBsNUhEVnNTZ2tDS2huOWtGWHNaaFd0S1NhQ2RrL2dQdG5aRjYyWkdZ?=
 =?utf-8?B?SEdCNlZrSUNEN3NFVE5raXRmME81NmFQbXhEYzdwTWlvdGw3L3dyenBxNmhm?=
 =?utf-8?B?L2lsY1ZZSzBBcjkxemY4TFVnMkUzdXM3U1ZpQWI3a2dmNi92Sy8wQlByMi9z?=
 =?utf-8?B?NVpoNGNGYlZsTFhOWjFjQ25NQkV5cVhPSGE2RzhNemtiTnZJN0Y5QlA3Tlc2?=
 =?utf-8?B?Q3QwMWtlR2F6c0lQUkpZd1J0anNmK1l6Y1M0eHQ4d1podVo5UzRaWU0vVllu?=
 =?utf-8?B?djgwTllnWXFzUkhrVWkrZVV1RnByWExrbUJNdE1TckdxOGZkcmlTNW10UTMy?=
 =?utf-8?Q?0d2l+EqwEwjtKK+FeQ?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d3b70bc-a889-4685-2c6e-08df4ff199bb
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:25:19.6748
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qF5lURTC+2tozAnQ9Ms8p8iKATUcrPXHXTsE/nKaKXE4w0vH3UP4G/6rOtOVC9w+lKvGB/9VTRlQRqfGBzP3TQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO9P265MB7758
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_132526_640268_C9DE3CB2 
X-CRM114-Status: GOOD (  29.54  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Nov 25, 2026 at 4:24 PM GMT, Andrea della Porta wrote:
> From: Naushir Patuck <naush@raspberrypi.com>
>
> The Raspberry Pi RP1 southbridge features an embedded PWM
> controller with 4 output channels, alongside an RPM interface
> to read the fan speed on the Raspberry Pi 5.
>
> Add the supporting driver.
>
> Signed-off-by: Naushir Patuck <naush@raspberrypi.com>
> Co-developed-by: Stanimir Varbanov <svarbanov@suse.de>
> Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
> Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  MAINTAINERS           |   7 +
>  drivers/pwm/Kconfig   |   7 +
>  drivers/pwm/Makefile  |   1 +
>  drivers/pwm/pwm-rp1.c | 428 ++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 443 insertions(+)
>  create mode 100644 drivers/pwm/pwm-rp1.c
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065..5c7b280a2bdb 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -23376,6 +23376,13 @@ F:	drivers/clk/clk-rp1.c
>  F:	drivers/misc/rp1/
>  F:	drivers/pinctrl/pinctrl-rp1.c
> =20
> +RASPBERRY PI RP1 PWM DRIVER
> +M:	Andrea della Porta <andrea.porta@suse.com>
> +L:	linux-pwm@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/pwm/raspberrypi,rp1-pwm.yaml
> +F:	drivers/pwm/pwm-rp1.c
> +
>  RC-CORE / LIRC FRAMEWORK
>  M:	Sean Young <sean@mess.org>
>  L:	linux-media@vger.kernel.org
> diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
> index 729776086879..523789e82355 100644
> --- a/drivers/pwm/Kconfig
> +++ b/drivers/pwm/Kconfig
> @@ -637,6 +637,13 @@ config PWM_ROCKCHIP
>  	  Generic PWM framework driver for the PWM controller found on
>  	  Rockchip SoCs.
> =20
> +config PWM_RASPBERRYPI_RP1
> +	tristate "RP1 PWM support"
> +	depends on MISC_RP1 || COMPILE_TEST
> +	depends on HAS_IOMEM
> +	help
> +	  PWM framework driver for Raspberry Pi RP1 controller.
> +
>  config PWM_SAMSUNG
>  	tristate "Samsung PWM support"
>  	depends on PLAT_SAMSUNG || ARCH_S5PV210 || ARCH_EXYNOS || COMPILE_TEST
> diff --git a/drivers/pwm/Makefile b/drivers/pwm/Makefile
> index 5630a521a7cf..c07fd24f69f3 100644
> --- a/drivers/pwm/Makefile
> +++ b/drivers/pwm/Makefile
> @@ -57,6 +57,7 @@ obj-$(CONFIG_PWM_RENESAS_RZG2L_GPT)	+=3D pwm-rzg2l-gpt.=
o
>  obj-$(CONFIG_PWM_RENESAS_RZ_MTU3)	+=3D pwm-rz-mtu3.o
>  obj-$(CONFIG_PWM_RENESAS_TPU)	+=3D pwm-renesas-tpu.o
>  obj-$(CONFIG_PWM_ROCKCHIP)	+=3D pwm-rockchip.o
> +obj-$(CONFIG_PWM_RASPBERRYPI_RP1)	+=3D pwm-rp1.o
>  obj-$(CONFIG_PWM_SAMSUNG)	+=3D pwm-samsung.o
>  obj-$(CONFIG_PWM_SIFIVE)	+=3D pwm-sifive.o
>  obj-$(CONFIG_PWM_SL28CPLD)	+=3D pwm-sl28cpld.o
> diff --git a/drivers/pwm/pwm-rp1.c b/drivers/pwm/pwm-rp1.c
> new file mode 100644
> index 000000000000..30ab06b4cb75
> --- /dev/null
> +++ b/drivers/pwm/pwm-rp1.c
> @@ -0,0 +1,428 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * pwm-rp1.c
> + *
> + * Raspberry Pi RP1 PWM.
> + *
> + * Copyright =C2=A9 2026 Raspberry Pi Ltd.
> + *
> + * Author: Naushir Patuck (naush@raspberrypi.com)
> + *
> + * Based on the pwm-bcm2835 driver by:
> + * Bart Tanghe <bart.tanghe@thomasmore.be>
> + *
> + * Datasheet: https://pip-assets.raspberrypi.com/categories/892-raspberr=
y-pi-5/documents/RP-008370-DS-1-rp1-peripherals.pdf?disposition=3Dinline
> + *
> + * Limitations:
> + * - Channels can be enabled/disabled through a global update flag, whil=
e the
> + *   period and duty per-channel registers are independently updatable, =
and
> + *   they are latched on the end of (specific channel) period strobe.
> + *   This means that period and duty changes might result in glitches if=
 the
> + *   period/duty is changed exactly during an end of period strobe.
> + * - Since the duty/period registers are freely updatable (do not depend=
 on
> + *   the global update flag), setting one of them close to the period en=
d and
> + *   the other right afterwards results in a mixed output for that cycle=
 because
> + *   the write ops are not atomic.
> + * - The global update flag prevents mis-sampling of multi-bit bus signa=
ls in
> + *   the PWM clock domain. This ensures that all PWM channel settings up=
date
> + *   on the same PWM clock cycle. Channels start in sync only if they sh=
are the
> + *   same period.
> + * - If both duty and period are set to 0, the output is a constant low =
signal
> + *   if polarity is normal or a constant high signal if polarity is inve=
rsed.
> + * - When disabled the output is driven to 0 if polarity is normal, or t=
o 1
> + *   if polarity is inversed.
> + * - Disabling the PWM stops the output immediately, without waiting for=
 current
> + *   period to complete first.
> + * - Channels are phase-capable, but on RPi5, the firmware can use a cha=
nnel
> + *   phase register to report the RPM of the fan connected to that PWM
> + *   channel. As a result, phase control will be ignored for now.
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/clk.h>
> +#include <linux/err.h>
> +#include <linux/io.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>
> +#include <linux/pwm.h>
> +#include <linux/units.h>
> +#include <linux/spinlock.h>
> +
> +#define RP1_PWM_GLB_CTRL			0x000
> +#define RP1_PWM_GLB_CTRL_CHANNEL_ENABLE(chan)	BIT(chan)
> +#define RP1_PWM_GLB_CTRL_SET_UPDATE		BIT(31)
> +
> +#define RP1_PWM_CHAN_CTRL(chan)			(0x014 + ((chan) * 0x10))
> +#define RP1_PWM_CHAN_CTRL_POLARITY		BIT(3)
> +#define RP1_PWM_CHAN_CTRL_FIFO_POP_MASK		BIT(8)
> +#define RP1_PWM_CHAN_CTRL_MODE			GENMASK(2, 0)
> +enum rp1_pwm_ctrl_mode {
> +	RP1_PWM_CHAN_CTRL_MODE_ZERO,
> +	RP1_PWM_CHAN_CTRL_MODE_TE_MS,
> +	RP1_PWM_CHAN_CTRL_MODE_PC_MS,
> +	RP1_PWM_CHAN_CTRL_MODE_PD_ENC,
> +	RP1_PWM_CHAN_CTRL_MODE_MSB_SER,
> +	RP1_PWM_CHAN_CTRL_MODE_PPM,
> +	RP1_PWM_CHAN_CTRL_MODE_LE_MS,
> +	RP1_PWM_CHAN_CTRL_MODE_LSB_SER,
> +};
> +
> +#define RP1_PWM_CHAN_CTRL_DEFAULT		(RP1_PWM_CHAN_CTRL_FIFO_POP_MASK +  \
> +						FIELD_PREP(RP1_PWM_CHAN_CTRL_MODE, \
> +						RP1_PWM_CHAN_CTRL_MODE_TE_MS))
> +
> +#define RP1_PWM_RANGE(chan)			(0x018 + ((chan) * 0x10))
> +#define RP1_PWM_PHASE(chan)			(0x01C + ((chan) * 0x10))
> +#define RP1_PWM_DUTY(chan)			(0x020 + ((chan) * 0x10))
> +
> +#define RP1_PWM_NUM_PWMS			4
> +
> +struct rp1_pwm {
> +	void __iomem *base;
> +	struct clk *clk;
> +	unsigned long clk_rate;
> +	bool clk_enabled;
> +	spinlock_t lock; /* sync for RP1_PWM_GLB_CTRL RMW access */
> +};
> +
> +struct rp1_pwm_waveform {
> +	u32 period_ticks;
> +	u32 duty_ticks;
> +	bool enabled;
> +	bool inverted_polarity;
> +};
> +
> +static void rp1_pwm_apply_config(struct pwm_chip *chip)
> +{
> +	struct rp1_pwm *rp1 =3D pwmchip_get_drvdata(chip);
> +	u32 value;
> +
> +	/* update the changed registers on the next strobe to avoid glitches */
> +	value =3D readl(rp1->base + RP1_PWM_GLB_CTRL);
> +	value |=3D RP1_PWM_GLB_CTRL_SET_UPDATE;
> +	writel(value, rp1->base + RP1_PWM_GLB_CTRL);
> +}
> +
> +static int rp1_pwm_request(struct pwm_chip *chip, struct pwm_device *pwm=
)
> +{
> +	struct rp1_pwm *rp1 =3D pwmchip_get_drvdata(chip);
> +	u32 value, polarity;
> +
> +	/* init channel to reset defaults, preserving the polarity bit */
> +	value =3D readl(rp1->base + RP1_PWM_CHAN_CTRL(pwm->hwpwm));
> +	polarity =3D FIELD_GET(RP1_PWM_CHAN_CTRL_POLARITY, value);
> +	value =3D u32_replace_bits(RP1_PWM_CHAN_CTRL_DEFAULT, polarity, RP1_PWM=
_CHAN_CTRL_POLARITY);
> +	writel(value, rp1->base + RP1_PWM_CHAN_CTRL(pwm->hwpwm));
> +
> +	return 0;
> +}
> +
> +static int rp1_pwm_round_waveform_tohw(struct pwm_chip *chip,
> +				       struct pwm_device *pwm,
> +				       const struct pwm_waveform *wf,
> +				       void *_wfhw)
> +{
> +	struct rp1_pwm *rp1 =3D pwmchip_get_drvdata(chip);
> +	u64 period_ticks, duty_ticks, offset_ticks;
> +	struct rp1_pwm_waveform *wfhw =3D _wfhw;
> +	u64 clk_rate =3D rp1->clk_rate;
> +	int ret =3D 0;
> +
> +	if (!wf->period_length_ns) {
> +		*wfhw =3D (typeof(*wfhw)){
> +			.enabled =3D false,
> +			.inverted_polarity =3D false,

Hi Andrea,

I found an issue here: when testing adding a fan (with a local DT patch) to
enable cooling device, I found that when I set cooling state to 0, the PWM =
is
disabled and the fan becomes running at full speed instead.

I believe this is the intended behaviour of the PWM waveform API, so the co=
de
above isn't wrong. However the comment at the top says:

> When disabled the output is driven to 0 if polarity is normal, or to 1   =
                                                                           =
                     =20
> if polarity is inversed.

Which isn't true.

I think this should either:

* Skip updating the PWM polarity if the switching from enabled to disabled
  state.

Or

* Remove the comment about disabling behaviour, and somehow make
  pwm_enable_reg_enable available via device tree?

Best,
Gary

> +		};
> +		return 0;
> +	}
> +
> +	period_ticks =3D mul_u64_u64_div_u64(wf->period_length_ns, clk_rate, NS=
EC_PER_SEC);
> +
> +	/*
> +	 * The period is limited to U32_MAX, and it will be decremented by one =
later
> +	 * to allow 100% duty cycle.
> +	 */
> +	if (period_ticks > U32_MAX) {
> +		period_ticks =3D U32_MAX;
> +	} else if (period_ticks < 2) {
> +		period_ticks =3D 2;
> +		ret =3D 1;
> +	}
> +
> +	duty_ticks =3D mul_u64_u64_div_u64(wf->duty_length_ns, clk_rate, NSEC_P=
ER_SEC);
> +	duty_ticks =3D min(duty_ticks, period_ticks);
> +	offset_ticks =3D mul_u64_u64_div_u64(wf->duty_offset_ns, clk_rate, NSEC=
_PER_SEC);
> +	if (offset_ticks >=3D period_ticks)
> +		offset_ticks =3D period_ticks - 1;
> +	if (duty_ticks && offset_ticks &&
> +	    duty_ticks + offset_ticks >=3D period_ticks) {
> +		wfhw->duty_ticks =3D period_ticks - duty_ticks;
> +		wfhw->inverted_polarity =3D true;
> +	} else {
> +		wfhw->duty_ticks =3D duty_ticks;
> +		wfhw->inverted_polarity =3D false;
> +	}
> +	/* Account for the extra tick at the end of the period */
> +	wfhw->period_ticks =3D period_ticks - 1;
> +
> +	wfhw->enabled =3D true;
> +
> +	return ret;
> +}
> +


