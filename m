Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA39606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gMzqdbIa;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=AGpMUCYG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DYtfSkYJZvWznA3XLqAQkuG4nc0Ya3t52wz2+IqFfkE=; b=gMzqdbIaQ0HpvHKaJ2Vn39B9kd
	vb6WsZfpWZqsUyXygHq4NhH/spe3zWlnsi3y9Rb+Xqi9IFjOizZW7YofyVjl/rVDVGu14I8wcItGx
	f5Wx2qhhOWFYKQFFkQrv5q7BD5ENCp4IvHlyGv7BE3EqOndusAZntLxm4tB5NI4ShLRJ5HsKLnFz7
	CupQkzhF1MUYo+ZbmZrqfEnT4kZME4tpv5G94CKMaHhaebQZz21tlIqVxW5X7QJMMLYZxALtMfEFi
	Y8kla5muTTOncojIwGJES171fHApVEHYq/TfclA1Ykogt4UphmvcQLXqGrrjMT5YzDze3Xd7HjG3L
	6uARkIfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaseG-00000008moh-0jNx;
	Tue, 08 Dec 2026 10:42:16 +0000
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaseD-00000008mni-2YOT;
	Tue, 08 Dec 2026 10:42:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y594yw2XW+o1prdFmHvYl754Ig6At11NR03GXyZqlmN5vuy7BBpZc6Sy5/zILHUbX+Kf9XPICQAEuUyDHLs2qhXygMG1EvpChNlwx9RwMtnodbhh8hj+qnN4taS7dhlaxEr3WB8DlYkCf49zfDzDbThi9EcfCs+BPKBQT2SN7FGwdIH66MWvoQS08PoojMe9qlx/020oGn6mC8V+0A2UgnIO10x4aHdedbcQpi2KCKR7mlhpGNLcBR7pJ8p738NZE+MoHIXE6EXoyub1/ox/FWPSGVBTO1emmu49ZCz3wZo39nryXMtish5GFyZwCZwSqYO8PRj79v+kBUsovsClmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DYtfSkYJZvWznA3XLqAQkuG4nc0Ya3t52wz2+IqFfkE=;
 b=tbQcHhVETpOfW3PQxvVQJWr8Voks6m4MDBXtV1s4z3cT8DvZdUEdGJa73NuabP3NLRjW7+6K+BsTvN2/YCBrrFiS4sp5Q/+sRy0zMa04D2Im1r2OvcWnvO6kLUwL4rEtS08JoZ3YH6Tb/rUiCrcdg63YdF8nzcdUOu4seJnLRtLenC4SFOlYGuatoy5tJOWrmN3J+pYgC5vBEB9Dl3Mi+qHKFtpcXc9Qrv4qMB5UynGPIaeW+f3aSrpAxXW7W9SujeVtXKk3NQ6CXz9VYuCx0ilcxQ0wCrj3nn3m24e5/FzbmxIVHBnO96dzopSjSXWlhC4oiWAYoSrl065sL9UXGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DYtfSkYJZvWznA3XLqAQkuG4nc0Ya3t52wz2+IqFfkE=;
 b=AGpMUCYGi0fPOAFmnYIGiJ1L+iiopwjkVWCAWbm0n1/zT88OpOb9hGot1R6FCdnwppatlaopxG3Ebvqi0JuHV6i7UefOC9mMPGDtEL9bo8FqUTmTtRfXT2+RLG5va686VUpFmgmkD9n1Y4br9sLIXd9qzMqfv91rW7sBnmWQYIvO1fyC0O/LNEBzjxH5CprguP3m5taMZ2uK91vA1oTI3bfjOMOO4Da3zYKh2ni854Z0b9bj6ofiKuhOX/Qf4w8P8uYNnh96QuCkgpyqH3GSCN1VESMbRMbhGSnAW8SIMFnpoNrUDhevpbWhSMYsNP7eCYFeKjbBDtSJLjVhbYGbMQ==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SEZPR03MB8442.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 10:42:01 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Tue, 8 Dec 2026
 10:42:01 +0000
Message-ID: <12ffe797-3b8d-4fe0-8250-dbf35567e6ec@amlogic.com>
Date: Tue, 8 Dec 2026 18:41:59 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 12/13] clk: meson: t7: Model the PLL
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
 <20261201-meson_refactor_n-v3-12-f85a4460fd80@amlogic.com>
 <179631186464.3767986.12375491563355304515.b4-review@b4>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <179631186464.3767986.12375491563355304515.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SG2P153CA0025.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::12)
 To KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SEZPR03MB8442:EE_
X-MS-PublicTrafficType: Email
client-request-id: 492c4ace-b572-4795-a989-78c845e82628
request-id: 659280eb-3a04-426c-84de-08df5517e433
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|22082099003|18002099003|261102123227099003|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261009223027099003|261021121427099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: 5tKZ7V9AvUZAxieY6F3bqEr2NbdYdyn8cpnUo4QVDOMlsTa1+NraSdQyYeQxp58yMlRcavSr9IeidT+PP7aW519cJrpV/B08HBtYILq9i35JDRNq/hllb+wncva7K/fWwjF2sRUVdcdFQ3EtJp7rdElPeX6jXkONdacZmGdV8YyX+K/RiopT4lxe4u94QmNNYNPHyMbtOKvvamw5mkdy+gOkExg4qDAwBcSLqZVQY/YFTBjknATHCsMjD/Bm/s2RKbXe2KImZKUkcen49DZ+kyGz3YFjfhHLz+7rY8FXs+pus7nogjzpw4NTlcb8Zjgus8BsmQq4oCW2Epd3Beapb6b8kLkmoZTtaFBeN/gOqi6mEgXxwTVlQGj5/hFRmoEL18bQK6fAl9QOFEvroLnsqUmPEwkCCEM+Tt7MQT7PEdQT6zTqEE497at16/pR0mObxXqqEo+7fCWDSbnUu97gn+XofckySvHCLmHjM4fQhb3iZv856f32yOUjN7gsYoWuO6UUHmbOc/DnjAimD2q/oGkjpYFANuvgPkYDESj8BFn9I9G5gPiMQ/h0e5Y/8NbytCqg0xNlnqnmpxoE5obEGxyE7lpEtXO/MUEfczeVaCDwD6/kGu7hdmDK8Qe70zykEzs+GYdmfcG/9iE3U6hrhTnKTPNPkKVtKNRBMptdMss=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261009223027099003)(261021121427099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eWN0OUF2QTBiVkZERVFITVgvTXFJN01xbEhncm1TeGJWNUN6azJVaWJMcHRP?=
 =?utf-8?B?UmJ5Z3UwTk11MmFhKzlwekhROVZaUGRkSnd5dm02b25XMy9kQkRLS005dDgv?=
 =?utf-8?B?eEYrNGZuajRzbnQ5aGYxVzZrVUhnc2d0aDZ6eUVmZk4wSjVzZmdDNXBnakZH?=
 =?utf-8?B?eThUdndBT2wvQkM5VlkvNTNlTTM1NTArWlY3K0VzSnRwSlFGcTRuTUpkcVZF?=
 =?utf-8?B?SnZOQjlvTUZGUjRPZ2JSWjVhcisyOXVKZjhISExmUjB0dVQvS2htZzVIYUNP?=
 =?utf-8?B?UGJkUU1QNkY3dGVFZ05KTFdEelE0VlNwQnZxcjVIUmY4YnZQdUhEWDBXdmhx?=
 =?utf-8?B?YUlqVHBRejQrcmp4bUxCdTMrRFdBTzNGcktuLzE3TWEyMnc1Z1N2RmplY2Mw?=
 =?utf-8?B?L2wyL0pxOEw3NSs2am5FdGhqK09CS0ZjWjJOTnoxeUp3RVpFSmtDemc4Mnk0?=
 =?utf-8?B?WGZVVXR6Z2t0TzRtck1FQ0xkMnlTc1B1OWRoM04vdUJrV1FqU1R6Skk2R3ky?=
 =?utf-8?B?L2w3SGtPU2dQbzl1aER3YmFidVMzVmM5NjZSdmU5cDc1SDNqbW1mN0N0UzNT?=
 =?utf-8?B?dW83NW0yRGphSExpSlVDOEtmVmZEUURKYnN5SU1MS0xmclhEZExVQlU1Lyt5?=
 =?utf-8?B?ZWpLS095ekVOQ0lkcGxjbGZLckZpZGlURXk3d1hoaks4dzZzL0VOc2FVZ3Q0?=
 =?utf-8?B?V2MzUkpxMzkrNGVpRFlxcS9MakVlNGVwVmZLNUZaeWtkN0NTVU44WE0wbWhj?=
 =?utf-8?B?dTJuYzhTUXlZUUh3N2pEZ0c0WGRDaTRPN2RYdi9ON0ZVQWMrSkJIbDNnWGJ4?=
 =?utf-8?B?TVAyWXJBTFlHeG9teEhlTlBlOGRuWkVTdTNpZ1k4SXBVenNDWmxPNEFpMS9x?=
 =?utf-8?B?T1MvMnJuL1FIOHAzVHBwc2phanNWandxN1VmbmE5RjBxUHU4Q082eTlpSkFX?=
 =?utf-8?B?QUhMNWpTM1RtT1E1OE04Z2tqTUhiL0IwRThSRUl6Y1BKWkFtSlNvOUZsTm9B?=
 =?utf-8?B?TWg1RGdUc01SVDl0NnI4UkMyNmJEdmJkL2dONXRXcVdjR01Ka3lDMHFLS0c1?=
 =?utf-8?B?N1Y4RGRZYm9qT3BxQnBYem9FZnVtYVhhcE1QYXJKR25lcHpsb0lua29JeDBC?=
 =?utf-8?B?NkJoZHV2aitVcG44T0hocWVNVlFQMUJFN09EclFQbHJmYXM2Mjd0UHNDc0Qr?=
 =?utf-8?B?SVM1QkVlS0VONDhPQkg0a1lESTZyWWZTWm1CY25laGxsTjFOUGd5amdOWm0w?=
 =?utf-8?B?b3VaRjRNTWlxZUdDQ0RWL0V4MTFpZENHRG5QcGZHUTlkem1TY0hRRmtXVVJ5?=
 =?utf-8?B?QzVmZFdPRnlWY1RqOEZ3dnQxRlFrVTlhVkxuRjk5RGNlY1UxNzJGNy9SZ3RW?=
 =?utf-8?B?eURZWjZWVHIzVU05V3Y3WlJxbTE4bUFDTzR6L0p3Z3ZqQlZ5czJvTC96NFdu?=
 =?utf-8?B?WHVKY3ZrK2VCT1VQNUdWQmJQcGNPK3plVWd3dk5RZjBoTDd3OHJQT20xbHZH?=
 =?utf-8?B?OUtkQWkvTlc5WUpDbkxnVDNBTm1LRURvcUlZazBTbnVTdUV2dnpaVGVpKzFN?=
 =?utf-8?B?L21NYnlCbm93T0FqN0l2RHdrbmdYQlF1NE51dUROZWMzSjg1OW1TY0Y0WEtr?=
 =?utf-8?B?N0dIMEpncE9XVlpyQm1DcnR2R0dHZ05zL3ZaYXJPWlhTMm1IV1lCSEVRbndW?=
 =?utf-8?B?eE9JZmlGOHBzVVdzT0NsWHlTWGFiOE9FZEd3UVh4MGdTc1pUcmIzQUtVWE45?=
 =?utf-8?B?TkRsMm96UldTWkFCdm9CU1NYZHlNNk9VQ2E0Q1U5MGZkL0FscWY2T1d3czV4?=
 =?utf-8?B?djJLdGRkcUgrRDJZdndXNFVmL3UwRit2ZWFFWDRCVUlRTGZXbURoTkZPdzJh?=
 =?utf-8?B?TFllZkdBaDF5ekpXemY2bVpkTmtublIyMys5THJxYU9WZElPdXp0a0hPYWlz?=
 =?utf-8?B?TytUOW95NEkvUG9oRHVRblNzU2h3eW0zNUJwSVdOd1FHRUJJczNENU1SamJk?=
 =?utf-8?B?eGtoT1AxUjNvNjJtbnBBK3ZLdHFXV2RHeVR4QkdtdVd4VkNqSlJlYlV6QkFZ?=
 =?utf-8?B?M21PeGdJbXVGUi9TOFpkNS9raUx3OEUvdXk1SmdPbVI3WnFXZVdZWFVuSmJ6?=
 =?utf-8?B?RnRyRzM0T04ya2o2VjVHWEg3WHJ3TlJtcGU1K2ZnUEtyVTl4Y3dCc1Z5c1NG?=
 =?utf-8?B?S2dxRktSSlF0djd5dUVTZTdtbm9UUklNeVdjNnZNTmhxanpmRzRjZTM1azFp?=
 =?utf-8?B?Q2NqNkdhL1JxbTlnS05rYktvMHhETXRLb1RoMmNEMzRIdVRIYmNPVjVUUVdU?=
 =?utf-8?B?RE15ak5KVnpDNnZDQWhKKzVYSFJMNEwzb1JZVWZrZTAraW1wam1Zdz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 659280eb-3a04-426c-84de-08df5517e433
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:42:01.2480
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YGK6foxxG1XfUkVXcGh+9hRG1lDLPoT50mxswXQ8bDInzYM5dhrq3BAGlld1IofKlG/7dBbDVbpLMcjUrob6eA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB8442
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_024213_671655_92DDAE87 
X-CRM114-Status: GOOD (  14.06  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/3/2026 11:31 PM, Jerome Brunet wrote:
> [ EXTERNAL EMAIL ]
>
>> The pre-divider is currently described by a dedicated n parameter,
>> although it is a plain divider between the input clock and the DCO.
>>
>> Model it as a regular divider clock and make it the parent of the DCO.
>>
>> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
>> ---


[ ... ]

>>
>> +static struct clk_regmap t7_pcie_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = PCIEPLL_CTRL0,
>> +             .shift  = 10,
>> +             .width  = 5,
>> +             .table  = t7_pll_prediv_div_table,
>> +             .flags  = CLK_DIVIDER_INVALID_ZERO,
> So it means the valid value being, it divides by 2 at least ?


That's not how it is. The pre-divider field encodes the divisor directly 
(value = div) on all existing

the Meson PLLs, and the valid value for the PCIe pre-divider is 1, so it 
divides by 1.

The single entry table pins that value.

0 is not in the table, so 0 means no output.

>> +     },
>> +     .hw.init = &(struct clk_init_data) {
>> +             .name = "pcie_prediv",
>> +             .ops = &clk_regmap_divider_ops,
>> +             .parent_data = &(const struct clk_parent_data) {
>> +                     .fw_name = "in0",
>> +             },
>> +             .num_parents = 1,
>> +             /*
>> +              * The PCIe prediv register reads zero on power-on.
>> +              * CLK_DIVIDER_INVALID_ZERO makes the first rate return 0 Hz,
>> +              * which gets cached by CCF. The PCIe PLL enable callback
>> +              * later writes a valid non-zero divider value. Use
>> +              * CLK_GET_RATE_NOCACHE to avoid stale cached rate.
>> +              */
>> +             .flags = CLK_GET_RATE_NOCACHE,
> DCO registers first so the no cache is not necessary and would not have
> been a correct solution anyway


Ok, I will remove the 'CLK_SET_RATE_NOCACHE' flag here.

>
> --
> Jerome

--

Jian


