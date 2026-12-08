Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F76C606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TOFA5WY3;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=Ku9BePEE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6eq9qXW/ny363+1PbHpNJOKpSck2odQNcy0pzGD86yU=; b=TOFA5WY3yapFzSTnattMYKbSFy
	PPO8y6rxhMSeL9ZtU/aWdr+MKpXwWyNno5dT0iiANPP4SIazDnr6xhmTiIUwA0w+rS2TqnZ6PZD3m
	6dOKWva1/mWl8X59ekqm71qeDv3gvYNu2EySpNuuOPbvBRJVubz7bccwZVllB2dF4ReSFuQEwl2Xg
	N1eWNbUPyL2GMU9QOJHjaNLbtKR0u3KEtOzWcgHmf4/kNsHkeTk2/Zwm+WDEQFwlWA5wEjlQOT3q1
	y4xcQloPDzqLLVy/pEP7pS+opMhEd5WOs5vemMpbmWYs47ffTULl+ztlkehfY3eX1jkS/6tJEBf/b
	ghImuxcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapEH-00000008Md5-0RLn;
	Tue, 08 Dec 2026 07:03:13 +0000
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapEC-00000008Mbv-1w7Y;
	Tue, 08 Dec 2026 07:03:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G4UsAs8IxAdzrLHjC7LfmfuOMFCGa6Z6RMrMsCnakZOSgvM6vY0wgP15stqajN7oYeF52yI71/t/BbAtVNP4Z+Byc6qsuBoCv1G6HViF1///7SFTWTvy0AG8QGdEs50/T7XcZVQCYJX7qp1X6jLvWU7+TucDaz5OabDEySwAbhHSizZ5rDX2D7p3FgFLpzMrx2ng2aVkH6YmZSz53X9qcUdcinuNVGFIO5WxgDmvJyWEfer9nN8oOZAqhmAU3bd2GBD6oXZPc5Ul7mco1e5ILu5DQaVeQ7p5cOYHgfECXQAx6YT8tFH8Kh5jlLRAi4HSSggRozKzz87/c2vB2z44qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6eq9qXW/ny363+1PbHpNJOKpSck2odQNcy0pzGD86yU=;
 b=OiRN54b+4kXZ6gOlq+0+eVvktxprm6AclW3MdRfpBmIXJ1GzoF4vGZtgb77ND+rpcTM06hxfbzwAhKZ3NeozeNlvqfjNztNj6SHgwSKW0v4uswfj9QFZATYkSPnHNV4Kmkcc/4bfnFiRl0ou2slyryT9fRq74RuhobIL24XvHiO7J277B3uak23/ETMLVNbdTo2gfLBHBC9K/BdYCKA7/xChFzWb3iH5TdliXOdnIS3+TDo4enpMAJQyXB6T8xkU4sOS2dg5OL38bDm812YHr49w1CW/KqsDmIVmc+DNy9m+lcTFNYpLphXEAbwaKnwm6BBerdOs2DoRG8pS7qo8bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6eq9qXW/ny363+1PbHpNJOKpSck2odQNcy0pzGD86yU=;
 b=Ku9BePEEajFqa/cMWR/2xI28Rt5MUZkqz58dNcfWDXPJTYptE98MzVfvUSu0W8EE0istTDQ4oLTnR+vfxlQwFFeW7ZGTIvJNfMVaJ7rC3tSz6cXCFNOC6WduoondBSXwPBL7ufT/6nTY3mdbUXuMG3zdn/WNV7rIO8HVM7WhBUchn98LmVg0wekjwKfeC+37vHhsSq3PqZWc757E2upmyBM8bdiSftQFMd9jRdNWrznZq/4x6+CaJmIFl2ztGpZMkLPk8uVhXeo4d8E/TJcgIZQPVeC5A23JR9dif/wTJ4kCZyqwAbjY/drZzl8dsW83Lnzc7OxrAcxF+y2zAxabHQ==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SG2PR03MB7278.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 07:02:58 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Tue, 8 Dec 2026
 07:02:58 +0000
Message-ID: <4959a6de-69c8-46d3-b040-e86f1e035298@amlogic.com>
Date: Tue, 8 Dec 2026 15:02:55 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 07/13] clk: meson: gxbb: Model the PLL
 pre-divider as a divider clock
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
 <179631186464.3767986.16469582315273042322.b4-review@b4>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <179631186464.3767986.16469582315273042322.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI1PR02CA0046.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::14) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SG2PR03MB7278:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0f6e101f-5825-4dae-b908-e8552aed97b4
request-id: 8c73fa02-eb81-423d-299b-08df54f94a70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|366016|22082099003|18002099003|10067099003|261028144727099003|56012099006|261026121527099003|261021121427099003|261026140227099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 4bS8NcR4bhW497vzzUXEut+u9IHb+iLxT7iV8dgnkCsfWe5F2O7uAJI1nW+bS0mS2A0v6Ni+nXOe5pooDwoP0z4zClcFnp9f9esQmBS/FCBRW/vr2nQZSQp8r95UyZdb8weVmgnraODQFb21lYnzfAWFMgQNUYh42aRiDhIgL4qA6K3LSW/wuCTfO9NaQOR1I1r3jc+nvxKFbR8iyC0PeA+xLmpzlfA6GLfD2sEh4Fn8KOhw96nItwZVUp+Eze6ieetOqx4PxVPEH0YlMuZGmQ+9OwD61RJXnRIZMaYUBf1hI765FGvNDjfhs/rbPnw0F7l94gWRvYlGPtxrUF1eFJYtB1IW0r0Wo3n36vBVdYiJV/3DhOWvq8HRn/NCn8e6fmUtWEIepUM0/JZRP90CIGU943Q2AI0iKUVTQI8oYHyfnRhW2HoYdPjC3Z+mfnx0Eflps0RsilzUZnSC6GC5qe/1GjNvpAUgAGs1Jz2h9LLYS9SObcj7Yulfs2KjTSI5ZiwwghWUQ+z7UKxlgknNnuLLyHSjRG8nCLj8Hoq7nQ+YXKon5IhPxRS2jdxoo7gUhfCDG/3xrPezDppJGDHsTfOdmPA13E0WXs/mUvoIGIpqf0fQ0BDc8UalUbGFwvmMxtZK6R+mRrmGplSxKz+adhbGqpE5X9ln+XnkjofHFUU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bVhXM3ZZTGU5TWw3ZlY5RUhIUjZSTTRNZGpKaFlEMm9VT3lYcDN2NndBSW8x?=
 =?utf-8?B?Y0t0VUhhTTRDREpvVHROTFRndkEyT1krcERoMXI1YkNNWGRDQmJzY25DYW4r?=
 =?utf-8?B?dWhFdEQ4dlFpT3dVcStVMEpBWWNZRmJlTGltYURCTXR6UjhDUks5WERyNzJq?=
 =?utf-8?B?aTdqYTZXeG0rTE9iem5UQ2txdExiUWQzOVNPTGxTWVdKbG1VNTlPMm1jcjE2?=
 =?utf-8?B?VVA3OFc3S2lQdG9EeE56dklYaDhVK3FmNG5GWjNkdVhSOFF4YzYzZHJjZ3lO?=
 =?utf-8?B?a2pqbjhpYzlVUnZWbDNzNEhpaTNzOFltSWVFa04rczlzdkNqT2NmTEJWRFpF?=
 =?utf-8?B?ZEJmUEFMMlhjRWlmdzJqZjM5QldxZnJHTlo5Tkc3MWhGMFE2SGcycitQOERQ?=
 =?utf-8?B?ZTdKMG1WdGtXRzVDVEpYNCt5MTRKNmw0U1JwRUtXOTNvWVFOdkFKMkpEQlUv?=
 =?utf-8?B?WHBZK2ZtaDRpcURMakkzS2tXQmJreTZZM3hZS3BhaElOYWtDRzhidmEwc3Uz?=
 =?utf-8?B?L1BmYkI3VG43NWVGbzZnK1VrdHpteFp2em5sWkZQRDk4a2w1NEdXamM4blk5?=
 =?utf-8?B?UnBhUDdhZXlPRjhyRkJ2NG1sY1V3UURWcUE5UHYxeVBDVXErWGVnUTlmVXpj?=
 =?utf-8?B?SjJ0a01oN1NwV1N6VEpTU0E4ZERHeXBhSW5FdXNpbGxSdk9NNEgwN2w5ZDN5?=
 =?utf-8?B?VndtOTNoOERmTEZtenY0NnRVSFRCVWZKQ1NGdzF2SUFCOGk0QllrcmMrNGdC?=
 =?utf-8?B?c2EvVU1aK3RTQ25PY0VJU3M2ZkgvcWVnS08zQ2NaL2pVUmROOXpnSk5zc2Z1?=
 =?utf-8?B?Y0w2aDJjSitTdzVaNjhRU1hwTlJlckFQTjRmU2ZnYitCaGJ1dDlTeFR2Z2ly?=
 =?utf-8?B?TmthL3huc0xtYVhWK3g4L1l5bFRCeDZjMXdBWGI3Y1ZvR3RPVTJBeDdoNHov?=
 =?utf-8?B?cmV5R3kwSUdEcTNZQmZKcUVLRUpuVHpHWWpjK3k3RDBydXR6QjIwZnBBYVFD?=
 =?utf-8?B?Uk1JTnZ5YWU5Lzg4T0YwSW5pUkYrdDNpcWpjZFVpVjNlTFZTKzBxZXZTWGpC?=
 =?utf-8?B?cXJGeEZ4NzY1NGM3SlRvTGlwTWZSRFFPaTBTUElkUWlLdU4wZC9ObVZtWk1z?=
 =?utf-8?B?YVYzZWRINFZaR0grY2p5Y0FtL3dJV2pIMHNpa1FSaUNlNlcvY0hsZmhuRVp3?=
 =?utf-8?B?QVh6MFNIOWJuMzI3cXE3SWMzU2pXbld6a1orbnlnRzEzc2MzUGZtRlFZR2h3?=
 =?utf-8?B?VkovWkc3ZGQzZFMrR1J4c1ByWFJCZUp1R3JYUFhWdjhBN3NDSlBnNUIzeURx?=
 =?utf-8?B?cU1DL0orM2N0T3IwT1RoWVA3NUVkc0NJMTN0aXhXWGpGd0k5b3FnQWtkL3JN?=
 =?utf-8?B?S3JPNE5ZZmJtYTVwb3ZobklvQStsenlEWEJwWTV0Y1dlS3luNlpISEVXc1lZ?=
 =?utf-8?B?aVB6ek1SalpxS2FWekNYNll2MFV3TVVYMWJ2TEh6Mk9CRVhtd05VaHBKWmhB?=
 =?utf-8?B?K1R4MkE0cTBLaWlNd00wbEZJQUJSUUpHZDZpVzB6TEhMSHQ1bUk1QmIrNUlQ?=
 =?utf-8?B?Rm5oY2VMYzNqVkpHa3UwVW1hakdPSkh2UE9PUGlyUEs0WGExcnQ5UzMxQlZR?=
 =?utf-8?B?SEg3NVRvWXhGT3llcUxYR2RKSC95WXltTm1YZUppMnN3NytxV0wzTm1HTWZH?=
 =?utf-8?B?SjdzMUhybEJwaDl2QURVMEVuRmJJZGRTWGdwcE5Mc2crMFpEWVJ1SnNEd3Qz?=
 =?utf-8?B?WkZBL2EwcGhCR3VLUGlqZ0g5K0VqWmxrQ0JqWWhWeHBDa2I3U0JsRHhSbVVr?=
 =?utf-8?B?UnNMZG45OXZEVlVaT1cvMEkvS3hRMFRTSWg2MVVJU1ArakN3aW5YdFhuRWk1?=
 =?utf-8?B?Q0ZVZ3V1WC96bGJudHNKRG5idnc1M0xHM2VpN0MwTjBGMmROcVh3aW1nRG80?=
 =?utf-8?B?QTZ6eUpqcFN4MU1rSzdRNlFGQ0wxZGc2bHJnTmtQUitKQkdsSmJ3d3dZOW9T?=
 =?utf-8?B?UlRHMFF5RmhudUVtTERKdzRmM01Va2V5UEtZVjhZSjhSbndCRGUyQ3Z1UC9S?=
 =?utf-8?B?RnpoMGtoOVZRVWZHNXA4NHFScFpySkYvMGFQUGdZMmVhOStic29tQWwwMjlv?=
 =?utf-8?B?V3VoakFldWRZbmtYUVVUN0VET2R4c3FTT0dnSFQyb2NxSmU3Z05BaitlMTds?=
 =?utf-8?B?d3lQYmJ3Z3A5Z1lLVk9oRDZydXdWZ1pBYXNWQnBuVEtUcjdVWVdtYnVPYnky?=
 =?utf-8?B?MWRGNlZaZzRjWFZlajRkZ2s2dzB6b0FQU0NucGVJNUJOMTJHRDB4VnVmcVk0?=
 =?utf-8?B?VXlQTzVhZm1IUnBlTXhyMHh2MzIvUm9BS3dUTUJFNWxvUU9scnBiUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c73fa02-eb81-423d-299b-08df54f94a70
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 07:02:58.4127
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wC+30Pk+SlcR6LU+Pp3Zeb0DOkzEO2/Vou36E4ms+wjGhbImUbykNVFpct/QPmFwHh/F1ECpjkRDz0Lg2jVOWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SG2PR03MB7278
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_230308_515015_A20A91EB 
X-CRM114-Status: GOOD (  12.71  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/3/2026 11:31 PM, Jerome Brunet wrote:
>> The pre-divider is currently described by a dedicated n parameter,
>> although it is a plain divider between the input clock and the DCO.
>>
>> Model it as a regular divider clock and make it the parent of the DCO.
>>
>> The GP0 PLL table lists contiguous multipliers, describe it with a
>> pll_mult_range instead of a table.
>>
>> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
>> ---
>>   drivers/clk/meson/gxbb.c | 260 ++++++++++++++++++++++++++++-------------------
>>   1 file changed, 158 insertions(+), 102 deletions(-)
>>
>> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
>> index 2d5128c0bf9e..b7350788b73e 100644
>> --- a/drivers/clk/meson/gxbb.c
>> +++ b/drivers/clk/meson/gxbb.c
>> @@ -115,6 +115,29 @@
>>   #define HHI_BT656_CLK_CNTL           0x3d4
>>   #define HHI_SAR_CLK_CNTL             0x3d8
>>
>> +static struct clk_regmap gxbb_fixed_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = HHI_MPLL_CNTL,
>> +             .shift  = 9,
>> +             .width  = 5,
>> +             /*
>> +              * CLK_DIVIDER_ONE_BASED: the register value is the divisor
>> +              * itself, so a value of 3 gives a divisor of 3.
>> +              * The hardware design sets the division factor of this prescaler
>> +              * to 3 to produce a 2G output.
>> +              */
> Again paraphrasing doc.


Ok, I will remove the first half of the sentence and update the comment to


         /*
          * The GXBB and GXL fixed PLLs share this clock, but the
          * pre-divider is fixed differently on each SoC:
          *  - GXBB: divide by 4, 6 MHz input, 2.55 GHz output
          *  - GXL:  divide by 3, 8 MHz input, 2 GHz output
          */

> --
> Jerome

--

Jian


