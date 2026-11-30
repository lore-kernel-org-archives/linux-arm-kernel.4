Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398E4606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VGLVdK1/;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=b910UuJC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cms3bWIP1vgr6bHIMKwi0ooHp+nc5dZu48CQYh5OIp0=; b=VGLVdK1/OWzSjelFEyD16TPTKi
	19g3v0bHD5mTU/OfjwFj5ebNuPc4FRTW56lZlX8eU8/GI4p5KM25fni72flraeqqffvapH/DXHkC0
	lpeQRcfmP6b59F/xNv7mgQRZUPdjreO9EBfBpludi5UwgrcYNHI0feMMq+KKsbHRTvS8wYFRQzrGW
	/L4wGcXaPgqAN9U8b9MJ2uPlDQn2/+GZNAFQfWYutcjHT4jdGmQja6BzQhsxU+70TgBMw3wJAF7fa
	3QkZWwt7gjOc843jrwLnge+iCZvWJ1TonXyo+8MjZigt8KE2lZb+VhTd3Ey5yfnHAE6/7IZ+XLtcq
	AlHKr5PQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyEs-000000042gj-06dU;
	Mon, 30 Nov 2026 10:04:02 +0000
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyEn-000000042fl-3QIh;
	Mon, 30 Nov 2026 10:04:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AshPEXvKbaBMOS512UAkMUdlm5+3QwR7gdr/9wA1v4eGdQyou0IMnWIQHgAdkOIFyt5yWKJ5n9ZEL3NecjVDlD/ePQG9UtyJ6iI9gmR1ftwM5HtisaCSI1a9L0lslRG6fh0RV6tycKsiE2Uk+5qlwBToWA/84KCdtuj5hJdr38pxAZsSZ0SyLpIhAPlrUdsjKQlEH5sySF69PxfjV9/P4rEcit/oZDAwzquhB3B0K5Es6nEoQhlkVflfi/dXMZzzf3u4fuyMfNZ/DdnNlICSRgXjjVRoGN92OGd61pe1FlEMj5AYggY/Jlsegm0wVrney6A6HRuSHclhWtOZRpkYig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cms3bWIP1vgr6bHIMKwi0ooHp+nc5dZu48CQYh5OIp0=;
 b=qTBq+1fgjXunw0EJnwDfF7MGRyqBzAFelY7RJpp3JXhzyaXl2sZNBaIAuMdVcTWEDs/8xGHCzP+sD+xjVE3V6Uns7M2+26dHF4GMsZpgqWJdp577ToKDv3TlXYUhzzeXLxG3ploueWt7XSXVA6lTM1Z6YckaC/Bv7vQNkbRDQ7KO7kW/YqAtoZArS6/mWyYDOoqIrPaEcakMXiVz4CDEQvrnAP30/KUIRHQ72RvOw69Mw5dzejFvVS8DW9C+c6eGt/VrM+y3ioHp1dXvc+NA6uzUEIgoOoOwIRoRT5UAUIk2UdjnYWuxCrrCbsk33l9WDb7INdOQ6QwvQNI9TC9t1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cms3bWIP1vgr6bHIMKwi0ooHp+nc5dZu48CQYh5OIp0=;
 b=b910UuJCdTxhqiiIz4fEDXCegtkxyucFh2WUYlS7CjituPYrVgLRU0StAVl2AgRQAAst+x7uJeqwvMp30wev8FRqLoOT3/BxM45ZT6ZLr2XChUjDUasKFTFgo/+X4UT2hvBXNQJ4bTefGN73dsEXL52mymsiWEdlQ+yGEeopGOsRi62TvyflAcMYicVwc2CDnenu0ggsN0MucAdWfsqyb6ySsHMXQ8BL+31RFm+lGHXeyV2so2sDlCmbyQTy3+2wlp2BC6mszc+XKrQC0Jiv3a5OaDMV6T+dpyGm9XdpnCPcryIGdZ6KIWGwgEdmp2ZP2jqE+EHmcsDEiuQ69Q0vKw==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by TYNPR03MB10067.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 10:03:45 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:03:45 +0000
Message-ID: <7aca152a-007e-4732-8ea7-28cd743e6911@amlogic.com>
Date: Mon, 30 Nov 2026 18:03:39 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] pwm: meson: Add support for Amlogic S7
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com>
 <20260827-s6-s7-pwm-v4-4-d28a2015177d@amlogic.com>
 <aw05vMvxlINl1pwu@monoceros>
Content-Language: en-US
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <aw05vMvxlINl1pwu@monoceros>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TP0P295CA0003.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:2::9)
 To TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|TYNPR03MB10067:EE_
X-MS-PublicTrafficType: Email
client-request-id: 48809ab5-09ce-448b-a3b2-104849b708ea
request-id: 120d034e-c724-43ec-597d-08df4ec93890
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|10067099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: B+0oFDhj/3iPhVj7IiouR7yXO31/KmCxSsZimzeHtq+J6hwWezhJwuu7pBT4TU1Is67sQWWDbLbxSdcOrxLfsgpDwPCRPkD5xt6LsepAN86Zf7r6UWFG7dvhJ3HwwhxTZ3ZC55+F83b8Stx9dGAZ3rgjId54/4p8uARndMPz93inkJklqXJlNlDeXFv3kWWCUtToBNOZOKbvXbpqr84jRStSsFBmiDOzGDX40jxa2QjXAocpOYEqfXrdoofzXFSKqmKwmQNF9TwPhdHB+vgakKkDNf2v/kDB+Io9Vdh+W0s8C+LBIFLzIDlzoXJp6hhcUHHUz5MVYLKze2Rt4ZaWTj7QVu3lxsWYMEMIMkInsquxFAvjIi2qUqsrMoJdnHNkYCHCRH3FjPDJLC6mzW8SXAX9PoBUdxUucYKzYBdMzuNO8u8cU6ZL0ApWyji81lfGAnv7L1f+TEBfbrIynxWF9TjGMQ8sQ7ynUDk2UryA+wSOm8mi/WHvhNlwrQFgKY73h/FsF9OzsDHbNCARiGION/YHAMU5MWlBcI6qtMsEu0PQKXsQnooGzYPqe6gOJujvoleT7IEbgBcisYX72G1/iYQ40BFduc3OjudV+5bedUCYwBBdg2X1kX9I3RvppJnBk4X2lznR3ixBNs9I12xWAL8wzZ0JMlQvCSeIXSIDcHw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eU9ML1c1VzhkK1VMRjQ5ZXo5ZWdkNWVMdytscmxyeWFQWWRFMlBFc2F1NDhN?=
 =?utf-8?B?NFVJTCtyenNaQjFESDZZb25BR3lveGhNamNNaFl6cmdNMjBZRTMzZDM2YTZ1?=
 =?utf-8?B?QXRSb2ZqNEZJT3RHOExKY0I4cEszck9MemwrMW5XN29DYXVGeThYM0k3d1By?=
 =?utf-8?B?UTN4ZXU4NmtHdFUrWHB1V2RVemd4MXErMHc2cmNNNE5uczJHelJnVlhZNkg5?=
 =?utf-8?B?aE5WTDFNRVdwVC8yM0lXUUVHQjBwTnRaNjE2Y2hacEpETWxDbktjMC9rYXIv?=
 =?utf-8?B?MjYwQXBuUVJzMzA5dUloSmF2aGxFSmtaRGw5ZEtVUFlkd0dvZ3ZUdDJVRlh5?=
 =?utf-8?B?TWFsbnBUM2xvTVhqS1hFcCtUeWpxbVJrRDJYMzB6aGdkcndUbVRETzN2TWFi?=
 =?utf-8?B?bG44SEdXcnA0VFd4UFg4S0pFYkNpdWZ5N1E1WW9MVVFuekFLMm96U3dnSlRB?=
 =?utf-8?B?K1RHRmxSdVJCVHdSY1JQWk5tRS9iYkRLMHZlL1dCNjAzRlR1ZzVzalpwS21U?=
 =?utf-8?B?RnNlMS9QallzZU82UGkvdUxaaUVDbVFoOTg1S1d5a1R4blNaK3pEVHJFMHRt?=
 =?utf-8?B?VUtyQk80WCtjWjhwYlJLNUMxNS9icDRsRjRyTEdCTkFtVlZrcjJ6cFVaTndp?=
 =?utf-8?B?NG51N2Jid2kzVzlJR0pqcjRYQXJpQVBMZmZnQ09DVVovbjFHK1lRamU3UVQ3?=
 =?utf-8?B?NmViOWt5b0RPTFlvblEzVThsSTMvZ0p5WXBpRmsrdUNPbWE1ekZGNHM5Sksx?=
 =?utf-8?B?cmhZRzFyYjI0ZFhaMUFIeFBIN3JTbTVMSlFrUXZOZGJtN3NtcHhzT3h2TS9s?=
 =?utf-8?B?STRFQlZyWmxUblBlWjY1a1U3WC9PYzJUQ29sU1k3M0l3R09TK2R0ZUttaGFS?=
 =?utf-8?B?YmN2MWs2NmJpcENHeXJJM1U4akVWRlNTYzA1WVZ0VmFvTUY0eFRoUzF5RFNt?=
 =?utf-8?B?MnYxVFVNSjJxWm53QlphTUFJWGRRUjFESXBoVS9QYXE3UjhUc25OUmM2eXhK?=
 =?utf-8?B?YU9IM3pBY1loS05JMGhLeWF1S3c0azlkVDBVUlY1dnZQY3NUdkpOSFJNMVA5?=
 =?utf-8?B?UmVvZGNJN3lUazJ6ZGF4MENMMU5ZOURtMjNPT05rd25RU1o2S3JTOXhwMkp6?=
 =?utf-8?B?Y1daaTZaa1RCSjNWYmlMQzNxU2k5ZFJrY0tTaS9WVnpnSGk5OCsxckNTRkZr?=
 =?utf-8?B?TXl2NDBkR2NRbkZTbDY0NnpINk5Md0c4bHFjc3JGT25DeVJGNFBFb3VrVzdi?=
 =?utf-8?B?ZUJXY2loTWl5bjVubEtpM1BrU08vS3JBeUwyV1czaTJxWlRxZmNWRTR5R05r?=
 =?utf-8?B?Zk9NOGtxMlhDZ1E2ODgzRFhtOFI1d1FWYnloazdMdWJRcFYxYUUyZXFOaU9K?=
 =?utf-8?B?eVBpTEhQQ1VRbkR6TGJqR2FlUlZEeVVybjVTWFgrQTFySWEwWUszdkxRazRq?=
 =?utf-8?B?NkFsdllJS2Y1ZGR2eUpFYmt5MnUvSW9sZkdBSHFCd3h0SVEydXROemkrYVlz?=
 =?utf-8?B?VFY0czhPMkVwdEtKWWoreG9KbDJQU3l4WEFhK1FtOUhPT1NsdlVXWis5MGRU?=
 =?utf-8?B?N3BrTm1hampZV29SNnc4MVZDckFzRWJqYS9lcmcyWHZhMlF5NWgrZXBzR2Q0?=
 =?utf-8?B?TjRGQTBlR1hCTEZhT1pEWWd5ZGd3Z1JHUFcxQ0hLRVdrT2dUMEFQT1llUWdB?=
 =?utf-8?B?eit0L25OYzQyTmtIQzh3SUVoeUdRRFI0aXR5QWU2RjcvVHpTeFhpOFRCSi8x?=
 =?utf-8?B?QU9xT2NyZFBqRTVyblRWQXFWUVIyc3FKZXlsQmllSUI1UWY0WkloTUo5YjB0?=
 =?utf-8?B?TjkxR1N5anpHRnZFNVRQbE41dUtlblJNRGM4elY0YnNIYVBQd3JMd3BiTCtm?=
 =?utf-8?B?UnozTzFHL2w1eG94eW4yNjRKbTZvbUpVMmErV1VGRGhyejYvTDFPSDlXSjRD?=
 =?utf-8?B?Umd1ZXBwbEFFWWlzeVpHOWdkdFJUbU4rVllrTmhNME5GYUp2azRJNStYWGhY?=
 =?utf-8?B?QVd3UlhaUVYwSWZubzE1aHlTRWJHUnVnZ1ZHNElXMCt0c3UxdGtxeXpIQmZJ?=
 =?utf-8?B?OHdBWS95NnJzRS9Vc2s4RGJsbDVpTEN6OExhVXBIdktUU1BTdHFvV1BYMEFv?=
 =?utf-8?B?U0NvSDJMTnljWlhXVkczaFFKdi9oQS9QMnViODl0RTl3SUprbmttdlJwWU1R?=
 =?utf-8?B?S0FuekViTGx2UTROWDIvU3lld3h4T1hMRVZ2U0VZc1NzRjliekh4cFpXVGtW?=
 =?utf-8?B?TEJUQUNXeUdLcWxnR0c4N1M3c0dQYnpIdzRyNkNJbkVjVDMwZ0YyTEd1c2dT?=
 =?utf-8?B?Q2lMc2hyT3h5VGgwclovbldOZXc5N2FqUkVSNGNBSHAxN0I2UHJTZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 120d034e-c724-43ec-597d-08df4ec93890
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:03:45.5665
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IXoOn4WQIUbC3ptP05ba0ZvHZdJC5FcgNgHJUS3goKa9z+ABQM5A3Al6EmMs+mL8OHPnaEDcjpHRoN5xDN5VFVTnPsSP/1mT2wVRbpX2KNw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR03MB10067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_020357_861393_F9B39889 
X-CRM114-Status: GOOD (  20.49  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Uwe,
    Thanks for your review.

On 2026/11/30 16:57, Uwe Kleine-König wrote:
> On Thu, Aug 27, 2026 at 08:40:13AM +0000, Xianwei Zhao via B4 Relay wrote:
>> From: Xianwei Zhao<xianwei.zhao@amlogic.com>
>>
>> Add support for Amlogic S7 PWM. Amlogic S7 different from the previous
>> SoCs, a controller includes one pwm, at the same time,the controller has
>> only one input clock source.
> nitpick: s/,/, /
>

Will do.

>> Also use the kernel coding style for the empty of_device_id terminator.
>>
>> Signed-off-by: Xianwei Zhao<xianwei.zhao@amlogic.com>
>> ---
>>   drivers/pwm/pwm-meson.c | 13 ++++++++++++-
>>   1 file changed, 12 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
>> index 6f151464d7cc..2da958231719 100644
>> --- a/drivers/pwm/pwm-meson.c
>> +++ b/drivers/pwm/pwm-meson.c
>> @@ -595,6 +595,13 @@ static const struct meson_pwm_data pwm_s4_data = {
>>   	.npwm = 2,
>>   };
>>   
>> +static const struct meson_pwm_data pwm_s7_data = {
>> +	.channels_init = meson_pwm_init_channels_per_channel_clk,
>> +	.has_constant = true,
>> +	.has_polarity = true,
>> +	.npwm = 1,
>> +};
>> +
>>   static const struct of_device_id meson_pwm_matches[] = {
>>   	{
>>   		.compatible = "amlogic,meson8-pwm-v2",
>> @@ -645,7 +652,11 @@ static const struct of_device_id meson_pwm_matches[] = {
>>   		.compatible = "amlogic,meson-s4-pwm",
>>   		.data = &pwm_s4_data
>>   	},
>> -	{},
>> +	{
>> +		.compatible = "amlogic,s7-pwm",
>> +		.data = &pwm_s7_data
> Missing , after the assignment to .data, but that is a pre-existing
> inconsistency. If you want address it in a separate patch together with
> consistently using `}, {` (or if you prefer `},\n\t{`) between the
> entries.
> 
I will send a separate patch to address this later. For now, I'd prefer 
to keep it consistent with the existing code.

>> +	},
>> +	{ }
> Further above there is a note:
> 
>          /* The following compatibles are obsolete */
> 
> I guess that doesn't apply to this new compatible and thus it should
> better be added above that comment.
> 

Will do.

> Best regards
> Uwe

