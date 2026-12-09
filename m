Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC44606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PzUEbYRq;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=Upenl8L6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oH2YF7UYATspagE/g7z3KBwCvIcKku2rRb7dOX1IL2o=; b=PzUEbYRqfF3hjKNdn1LiDWHhau
	O9xnrFL962Thr+tfFlJvpL8BABY4qGxX8F/cGH0SzPnNOYPALuwUXlZluouFWNKm5NPRxCbL6BoCd
	SfeNTwAngSiQUHGUhazpJwpK0dPFdphYAXZ77f916nnyzRg+7+zh2DJOvO75cfnZQ+kmTyuQR+0Nv
	2tViy1bLsPZFyOZyAhCUGMW1TBmRV7XsrHCGVknNam/E8RsND+yveVyY/xXJ81bQFSbHhyoJi/xnV
	XltK3QQfkzfvNBZQsI2Jp8zPyAaTMKKZmYwkQgQc2b1UvvsSwMWesSNpgw+lAbkVoUWvQuYO6ZhS/
	fIbe5Jog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFQf-0000000Bii7-1ePs;
	Wed, 09 Dec 2026 11:01:45 +0000
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFQT-0000000Bigr-35OK;
	Wed, 09 Dec 2026 11:01:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=akWjYe1oBfmYh54Uij4girlhqzCLFbSAC5R1sYCGkhQ2QrO5L23nAnMEaskLH7isGudnpmzH7iIB4GpiIVo1MimHzNZ0woADszR0ga4DtD6hskTgyHGyW5URLrzXQgLtzuyqkEuu0LlapWon7+gUOWv6km5tWeQGrLs6THls91iy3DFAcfYpb2fNJr4Lcw0lM0QXM71daeXTABlMKAdWpEx9PtphNRGxc3zSMynZsOHCZzzL7gyNcggUS1cjQt6GW07Bm/lMysUPiYVQ9jjJsPcduIUxEsi0L6efFE0MMV99QKPuWH/k0YOlK2aIwcCF1SvKxYooFPiVMyTEq4T2Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oH2YF7UYATspagE/g7z3KBwCvIcKku2rRb7dOX1IL2o=;
 b=BT3/5gJw3RXr/tQ39c28EUwkSFqU9TfQG3HOnFLRbZ5AOGHDHnyYC2y5r7B0nYNR4s9Kd+PIo6VCiBH6OQXk82nU7aGFIVRzIT0EssA4oHZXlbL1CpCnNEMPt9Gx0wdQIs0jj7HwAGCHGU2WpPPt+Xy8WGW+zlw9FQ0vt7cao9pBm9gVJgqp/+zermB/KVNxigYJAIPgyURv0Y7/ZQ7sKMCy7DGZfqp0y1+7ZnOd47DuVwYjUbdARtfyjCWRymqcgy0smnQCB8/r8xcV74QnsZRry18lTJkTxS540+D3EQgDMlK3myhBzDKRH4ggOhN1z55SRiV+45tIImu1kdr03Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oH2YF7UYATspagE/g7z3KBwCvIcKku2rRb7dOX1IL2o=;
 b=Upenl8L6amc9aG/yRpN4lnOe4rdUMc+HeEjSMj4ZWLWQmfLpdCnNctWrKcxP3WRC3kUiBayNT+THiS+V2hq6cxmEW2GD16q3CVte2bislRidA2WoVgN4ugMTyvAFDQv1aRnpfP45Ecmjm06+iFV8lqSrJdqSGni7IOLNcjFlHZosRgs5Z63qPwTrf+X2ZASb7Qm+l6n9gJjOngdJJsg9UyyV3H3g0ltvxD2KBpRNyCjvQZ7boTNwETIpFSE3fqDBaM9MDEpuKkflqEaB4qvWOujFPUmOY1rxjF7F84EiUeVl8Rhdi2zF7Viz0eXpZItmU8T1Na0L+hog6NnpAFUk0w==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by KUXPR03MB9364.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 11:01:23 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Wed, 9 Dec 2026
 11:01:23 +0000
Message-ID: <efa05581-06e3-43f6-8a01-5dbf504967ae@amlogic.com>
Date: Wed, 9 Dec 2026 19:01:19 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 13/13] clk: meson: pll: Remove the dedicated n
 parameter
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
 <20261201-meson_refactor_n-v3-13-f85a4460fd80@amlogic.com>
 <179631186464.3767986.17231959955084064873.b4-review@b4>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <179631186464.3767986.17231959955084064873.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SE2P216CA0071.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:118::13) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|KUXPR03MB9364:EE_
X-MS-PublicTrafficType: Email
client-request-id: 72a04002-fa78-4eb0-a787-d4d3c8208a1d
request-id: 861e02a6-35f1-4c77-683d-08df55e3c342
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|366016|22082099003|18002099003|56012099006|261026121527099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|10067099003|261102123227099003|261028144727099003|261009223027099003|6133799003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: i59O2Fet0yDz8TW77Rj10OUTm3A1bM1CTWaderluJ37DKjFfhcR5ZzFOr4DqqPRd9cpPAEuqPaDWb5ylbHDcqyDQyPXHkqlZZrC0AvS6ktD6ZxOWK6ZbcfPhkQmNOImUXSm+EkagT833Sl9tHMiQ85MNTwmPvacVNTNA/n3RlYJqPzSX27n8C1syAKDARKZK6wsabL/LZmkASZ5jX+LxqQV2mLSlHScBD1sRY05zCwU9IrkKC18Wt8XQOBUvEfVW5N2OTa9U0U9GZsRYJ935WGfSVjZ7KWc2CO9O0LNPakIuWkfvbnR/IVlOE1sTKsuCEatZ4vHvqoYlNN0z0ts0Lo2fBq5ZC2tgwODxjENbzEfcfrAnouKvIAgUbb/Ya9U/dWwej+guus5pxvXvSF6sqaTpUdXVmZZAurwduzar8hdF/NWqdIfG1QjA+6mwYZ/VrgpFPCWZjZAxSHzelTMdFTIzFNQkTQkjlUG/k06wHSGQcZbDVDpDYqWdwWS3yWylDVzbyrAKXZ+ElXc+CJEFXgS/fIsc7x/NTVXdHvJMz5oqLVVECcZk2Ol/NJ6ViCTr1DBtxjru/H0UlKD5JUoTcbk0jtfSCUe1IngLDqW2XRblh+xV+F6tdpYQSPUk/h0ZtxJy3HVjAgvVn6pM/w2eBwNufqBpwGld3Gfp0skJxXY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(22082099003)(18002099003)(56012099006)(261026121527099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(10067099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?elRSQ3dDZXE2Yi9PNDlHS3dKUHozOW8vZzhvWHBkY1dzUGtoemFMODZ6d2gy?=
 =?utf-8?B?ZEp6SHd3Z2U0WEJ2TzVNb3g2djlEdHlNSUFtb0tmRDhtd2IzV21wL0RtNjN4?=
 =?utf-8?B?bkVYUWNoQTBTN3h3aDV0cWd3dEViYmVqbkZUSUtEVlg3SGh5NUNNa1pTZ3Jz?=
 =?utf-8?B?WUJwbG9KQmp2YnNjSDcrYVpBVStTRmFlUzJoeDZKWUFkai9BWnRZWjJKbEVX?=
 =?utf-8?B?RTE4TXFWVXJYdXdmcmx0eFVGQk1mSk90T1BJbWZ3dnVSMEUxempYNnJvbmJv?=
 =?utf-8?B?TDdSZUtBSEYxUUFwY0Nkb2RLVnMwbjBWUU1XdE5Hd0NxckYvdXBKU0wxSmRx?=
 =?utf-8?B?Y0tOMDVvRmtNTVkrY1hpNDRObFFTZlhWK3lYNWxtOTUzSTNBemsrNHBYTytu?=
 =?utf-8?B?UlQ4NjcyanNhcGROSVdrT2VYMyszaFFHRnBiWDNLTkhrVUpVR1NZRzdCSjl0?=
 =?utf-8?B?ZlVBVVNGU3UxSG9rdFdkR0U3RC9kWDIvSVBucUh0U0l2UEpFNnRBdUpLSnBM?=
 =?utf-8?B?NGJFSzJjKyt3Y3dkRGNrOG55bUljMm5vSW1CMTJobnpla3NOMjFVNkVxMjdm?=
 =?utf-8?B?OU5mYnpKR2t0M09UNmdRSmUvNHZEVXRlQW1VWVNjTk5HS1c2V2RmekpkUWFM?=
 =?utf-8?B?eEFtZVR6WEhJRlQ5L1IyRnJKOFdhNWNHTFJSM0VycXF1ZGF0UTkzeFdsYzBD?=
 =?utf-8?B?TUxLMGk3U0JORXpLaHA5d09aVEpRYnByVUY3dGFtRlNLY0lpOTNmV09Ja2w3?=
 =?utf-8?B?NG5tM3JRdWcxVURYVy82Q1B2UElUZTV0cStXTkRGdFJmWFpZSEt1dDNQY2hF?=
 =?utf-8?B?dzZwOFNacm1md0Zmb3NDbC9HdGNieGlOOVk4N2FpWnFUOENwVUV2cWlTeHY5?=
 =?utf-8?B?Y05NWUUwZmE1QnphN1FqUktxUWVoVENYOTBZZEhub2lhSG90YmgydXFORWM0?=
 =?utf-8?B?MjlEZ2xMTTVvK3l0THF6N0NMODI4OFhsd3IrSkRjS2ZuamUybzdiUGxCK1d4?=
 =?utf-8?B?S29mVkhrQnpGMFhNRU5JT3NNRm9XcVhOWXorYUNsWVNVTElwUUoyeVdwU3k5?=
 =?utf-8?B?VFVkMll2cXF4MW9WWG11MUJ5d3Rpa1VNaVJGdlpUcFNublFleWtPa0JGZFhL?=
 =?utf-8?B?U3pKMFJhNTlZcW0rQ1FNM25TTmY3Zk9FRGlRL2pWS3A5OXRBQ0o5NG1xV2ZE?=
 =?utf-8?B?N29YT2xYK1F5SGtHTlBTNzdweWNPbzVlNjd3UnZkNklVRWk1djNQVE55U2Rp?=
 =?utf-8?B?dlBXU2RNUzdUY2c3N0M5dTI2ZjNJdVdRM2o5ajlyckpSM3pKK3ZKMVpKaW5y?=
 =?utf-8?B?d2Z3ZTRQYTZpaS8zRFA1SEx1bFpFZXFEdTEwa2Y3WGd4VWwrUmJjMENSRE4x?=
 =?utf-8?B?bkRLb1labzdQZU0wMXM0SnFNaHkxSVRzTkJnUlRmSFp1QTVjekE0Qnl5M2Fl?=
 =?utf-8?B?NVMwOTFjS0Jsa3g4Mnd1QXA5MlFmZVRxS09zb0Vza0VHdzl0U1Nhb2N0bm1a?=
 =?utf-8?B?dW5LOXhGUHBpRWY3ZlRpaFpaRGVWTThyRXFJbHNDN2xSWkthSGpKWE5UUG5U?=
 =?utf-8?B?cUVMcm44OHFNc1RRcnZySW1NdDR1YVNsQVFGUEtneE9yOTVmaElTQ1dPcUVK?=
 =?utf-8?B?NDBqZjlzNWtSK2VhSmdUbWgrd2dqSzJjZlcwYnU5RHNDVi80bktNVlBNUVpl?=
 =?utf-8?B?U2VqUG92NXMvYWpBdTRyMHlKemwzMXgydUJ1OEVCRDNqejNZT2gwcHRnUGcy?=
 =?utf-8?B?M2paYWptb2NkNHdjU2RtUTNsYUJmNWJ6WkMyOGVxaDFpdi9kdHF2MkwyeU5C?=
 =?utf-8?B?ckNFOVAzWGpUZG1FR0dyWlBHc1hoRWxXR1VGTjBqN0tMQjEvbTZrSEJIbHNP?=
 =?utf-8?B?TmM0SUtSdE8zTXFMMUgvYVNNUmtJKytEM0dlUHB3V05BZ0I0TmIxS3hYOHVF?=
 =?utf-8?B?c3lldGFnS0hIbUJjcXN3VnBzaGJ4Uk9tVjFlN3RON0UxekUzL1hYVko5QlE1?=
 =?utf-8?B?RE5aWUs1S1c4ZmkxRVRtczk4WUFoZ2owUHFTUmFzS0o5ZjYzTGZUaDBrN01E?=
 =?utf-8?B?NjBlQ2grMXhuRFh5TkpqV2FJTTZzSGlvTy9VcGh2RW1TblMrQmdnbVpXUFAw?=
 =?utf-8?B?YitCSGVqYUU0dWhyYVBDZGNiRWprWGR1bVN6M3p6bVAyVFNoUHpFUEYyUG5P?=
 =?utf-8?B?VWNNUXRDekROUWlkNzlPYStnSVB4a3NtTkE5L0ppQnBrRnpzb1JKV2JJa3NB?=
 =?utf-8?B?UGRPejE1RzR6VXFDT3NyS0FnemxLYStqa091NEo5TTFRWlZ1Qm95SHI5SHFr?=
 =?utf-8?B?b0l6ckptOUtkeTRhNFREMlh4a0VDTjBvQjlmN24wTzNtU1RiTldkZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 861e02a6-35f1-4c77-683d-08df55e3c342
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:01:23.3259
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C8mQGVTPRRoCJ1rWNLQE0ckPe2EkdhcRA7qw+KATbnkxIyDqnrYlZvHnAQf4GR/DCY+eo61HP1YYWXCh5IxRKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR03MB9364
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_030140_537391_BC509C7F 
X-CRM114-Status: GOOD (  18.96  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/3/2026 11:31 PM, Jerome Brunet wrote:
>> The Meson PLL framework models the PLL pre-divider (N) using a dedicated
>> field in struct meson_clk_pll_data. Since the common clock framework
>> already provides a generic divider implementation, there is no need to
>> keep PLL-specific support for it.
>>
>> Remove the dedicated n parameter from the framework and simplify the PLL
>> rate calculation accordingly.
>>
>> The parent rate is now negotiated on every rate request: the middle of the
>> multiplier range is tried first, then the boundary the computed multiplier
>> overflowed, and the request is rejected if the multiplier still does not fit.
>>
>> The PLL tables are arrays of struct pll_params_table entries, which only
>> carry a multiplier now that the pre-divider is gone. Replace them with
>> 0-terminated arrays of unsigned int.
>>
>> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
>> ---


[ ... ]

>> -static int meson_clk_get_pll_range_index(unsigned long rate,
>> -                                      unsigned long parent_rate,
>> -                                      unsigned int index,
>> +/* m_hint must be non-zero */
>> +static int meson_clk_get_pll_parent_rate(struct clk_rate_request *req,
>> +                                      unsigned int m_hint,
>> +                                      unsigned long *parent_rate,
>>                                         unsigned int *m,
>> -                                      unsigned int *n,
>>                                         struct meson_clk_pll_data *pll)
>>   {
>> -     *n = index + 1;
>> +     unsigned long pr;
>>
>> -     /* Check the predivider range */
>> -     if (*n >= (MESON_PARM_APPLICABLE(&pll->n) ? 1 << pll->n.width : 2))
>> +     pr = clk_hw_round_rate(req->best_parent_hw,
>> +                            DIV_ROUND_UP_ULL(req->rate, m_hint));
>> +     if (!pr)
>>                return -EINVAL;
>>
>> -     if (*n == 1) {
>> -             /* Get the boundaries out the way */
>> -             if (rate <= pll->range->min * parent_rate) {
>> -                     *m = pll->range->min;
>> -                     return -ENODATA;
> The correct error would be EINVAL and what you are doing is incorrect
>
> CCF determine rate is a best effort operation so you don't error out
> on this. Simply compute the multiplication resquested and round it
> to the best the PLL can acheive according the tables, values, frac
> and boundary.


Ok, I will make determine_rate() best effort:

  - meson_clk_get_pll_range() clamps to the min/max multiplier and returns 0
    instead of -ENODATA, so the -ENODATA special cases in determine_rate()
    and set_rate() go away;

  - the multiplier above the maximum is no longer rejected: the range is
    clamped to the top, which also restores the behaviour Carlo reported on
    S7 GP0_DCO (a 4 GHz request rounds to 3.19 GHz again).

I keep the check for a multiplier below the minimum: the PLL cannot
generate a lower rate, and clamping up would report a rate above the one
requested. This is also the previous behaviour - a 1 GHz request on S7 
GP0_DCO
used to fail. If you would rather clamp on the low side as well, I can do
that instead.

The table based PLLs are unchanged: a rate below the lowest entry still
returns an error, as meson_clk_get_pll_settings() did before.

>
> --
> Jerome

--

Jian


