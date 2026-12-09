Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C81606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IVxB016i;
	dkim=pass (1024-bit key, unprotected) header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=selector1 header.b=mPkjEpS1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zxa3yemQYSZ+dwmkRpKkIQeH72FKGaIQkKgGVzQzWus=; b=IVxB016iwvgGBuEr29+mBil8mU
	4vy9XcERIvJ3zcLEikJlfQfgb+xEcVjDlD+oMLakNqAokgPWqg0kgTkKVq8uLO1jok8s7oPcTIxOa
	xj5DqzoW4oy6zpzh4W8flmCr7/U+e7tqpydW4vbp2mN+xMpKQpbZyqS+XOvdwEZwHpjgJpDXnkmW1
	xHVK0RUwcrDOj57EW0mdDg8gXNSAkrqDOZXxc0z8O0IFKr5EFPTpRcxlKl0GJGIqMymIwVUrJ2ZK2
	WeUhJBqMnyD5F09rpyeMtS30YRGY5BiCdLM1j8W/EqPnUwtvymp4ZVKFgga2QbP5SqQ9kGIXr54mA
	fQSbYuvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEMf-0000000BT7G-1zLm;
	Wed, 09 Dec 2026 09:53:33 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEMb-0000000BT67-1ybF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:53:32 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YzY+CENUA+nVpQeDFh2sNqoaAw+5JEkgbsAZyu4HSD1ukv/mJeXCL1BdWXg+1zuzYL/rvPYM0bfWLy1aoiHNLCZ5pXzFltixmmCyw+zojR5+ssMK7E3p4K3tBXscrhB/JdTkXqYvWKe/XNCoGbIc5B2tkzd5/NpILSZvE26hNC7BaNJLSZf0Q6lRxVu0sFVfFilh1o9+Wse4UIrnrlNYi7GwTgr96OCKX3NfbW7fRjFTa/7JKFLbrWdzffyEThFtqVigFsLGDSfkvFAaQoXNb5RCnLbQNZb0oCdJ8/kc/k8S1yKQxrHq4J1fZC6PaDpEtPjVvWOYgMPDfDmgft/8sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zxa3yemQYSZ+dwmkRpKkIQeH72FKGaIQkKgGVzQzWus=;
 b=PdcDkif3RbD3n0qY8kjUxt85XMl1Froh4QTj6ONLB9fGkIjpwSr7+TECIfO6NJqG9z035t7yGOy2nFAPD+jn+G53F6PUvv3UKNOTT+FNtc+9ny7r0ZMl50VndfTZ3brMqL/sqemkRp7C7OjJR8jVVNQkevR5T+EqH/j95AF3AsgtgkbjKR7cVa8jrLRJzQOEjlzoHQKJdB18Z3QhBAixq66UPs97gYt/a9ywaX7E26g8an9M3Fv/LHslYQDCyVFbqB6y6OyAXOk9zqBpq1NzyGzUXcCFvVVxOJyJsC1J1TsQl4D+KrpNTKUlXUWsUbZbFUKqxDGdAolvVOXcZfOfQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mobileye.com; dmarc=pass action=none header.from=mobileye.com;
 dkim=pass header.d=mobileye.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mobileye.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zxa3yemQYSZ+dwmkRpKkIQeH72FKGaIQkKgGVzQzWus=;
 b=mPkjEpS1IPhLti3DhJpeBtvibamU4hharmeDkqui7/M6RzOOn6d2A72eViH/cffnzy3W/sQizm+AP+NzdM7+hynsc0CEuqKnMW7yt4lxTuqaghe8bCfNigPhFht/Snny/VgrtJFm+EJ+HxWK5yh8g6iuQ5oANuSltZuBl4yixwE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mobileye.com;
Received: from ZR6PR09MB889505.eurprd09.prod.outlook.com
 (2603:10a6:910:e0::22) by AM0PR09MB3683.eurprd09.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 09:53:22 +0000
Received: from ZR6PR09MB889505.eurprd09.prod.outlook.com
 ([fe80::9006:1164:b51f:23a2]) by ZR6PR09MB889505.eurprd09.prod.outlook.com
 ([fe80::9006:1164:b51f:23a2%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 09:53:22 +0000
Message-ID: <8e523f8c-584a-4f15-979c-29d9234d4668@mobileye.com>
Date: Wed, 9 Dec 2026 11:53:19 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] dt-bindings: perf: Add Arteris FlexNoC interconnect
To: Rob Herring <robh@kernel.org>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, =?UTF-8?Q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-mips@vger.kernel.org
References: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
 <20261130-flexnoc-pmu-v1-2-76c1ecf6f188@mobileye.com>
 <20261208151536.GA89448-robh@kernel.org>
Content-Language: en-US
From: Vladimir Kondratiev <Vladimir.Kondratiev@mobileye.com>
In-Reply-To: <20261208151536.GA89448-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0510.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:3da::13) To ZR6PR09MB889505.eurprd09.prod.outlook.com
 (2603:10a6:910:e0::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: ZR6PR09MB889505:EE_|AM0PR09MB3683:EE_
X-MS-PublicTrafficType: Email
client-request-id: f1e77769-ea09-4cd1-adc1-2a83fae34093
request-id: 896afa55-b470-4686-4450-08df55da42ca
X-MS-Office365-Filtering-Correlation-Id: 896afa55-b470-4686-4450-08df55da42ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|261022075727099003|261026121527099003|10067099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: evVfG1++lZubsPg2CBo8CwJI1VAVQrQAKW5BBHh+fQtWnJPq/2QxqoVkBvAhw0bYrEukMgSV+2J4wcuaJTFP5RQckph6I1x9Ug0a4ETx0fSzz8Zg9THDnCLOHSqz5jgntpM1bsQVuzRfsK4nNpNlhiwlJSHSzCIUzoMB4z4fiFA+bGz9o6ukMVqoUOUzEyaYMMU6Yhhu8h796PVH89Mk6DOMP7KgYPUIhGuVrVwWcRlQx949tUzClrRNv5xKo4VJepnwOrPWA0ofOU3/zYMPPluIOl5c261llFirShAcdwczQB9WUbVc1oRHpf9z25ddpJi5eN7GexjkWqe6lR9OFqk6x43GDa+zrlCUAANlt1ki+6g5+1JSFqJJ2eA/jjtEsr1wl/1V18MO8A2Xysh1iynhaN/gBitr5yy9+Vm2yOL67AdokjmU88EuyDB/cvq0NuaiR2a5FQD+eh+F5BPnfZOTvRRgPdUzGYJtLOAI9plF6QaNYKtUWHnWKsE0IKk6luVmFPPUToIqJ7FVqaUaodeMevR68FEdIBShvQFJRj2CjDqXcSbvOUU3553Fp73IgaZudo/waqyYXviKb61Il8ngLOoFrj+rAETAXKwf5sr091Pp5d6EyOIAEIiwIlc+4WcQj1VhsxtfnttoXu3k3+3LgE9lc+Mxbcw/krsPS/Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(10067099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aUNjcEJLTk5PVDdBdU1hSVQwSGw4OWE2T3p2bC8xeEM1TTREeStGWEgwcURL?=
 =?utf-8?B?KzQ0SkZpSTZtVTZRK2FQL1lCaVNtemNzNjZlZ29tN1dGSmlqQWs0dmhmZUQ2?=
 =?utf-8?B?VkVlMkY1MjBneXdTbVl6eTlMOGU0TjYvdWF3MXhZN3AwS1M5UnZQSjRhbzVV?=
 =?utf-8?B?aXpldFIwSUxHbFEvcjc4UFBJUjdidDd5MWJzMGZLRXBLWTlsK3R0VlRUVmdw?=
 =?utf-8?B?U2JCNWZ6Q0ZML1EwVldwMXRjblZ2L3dBTVpBa013Qno3SThteHc3WHRTV1Aw?=
 =?utf-8?B?WTRlcEFxR0VPOFVCKzVzOGltSkRZdDEvcWk3L2pQaGR5UmUrK0ltRDdKZVdK?=
 =?utf-8?B?THRPYWhZSnplVDdyeHpsdFNrVmZWazJ3ZWorcHdVUFJvMUhDa1o2R2tSTGpI?=
 =?utf-8?B?UFhqdThFVlN3QVJxVXJZd25xWnlBK29tcjdxd3NuUGdqT3JWajUxSlBFVHhW?=
 =?utf-8?B?UFN0MGRWd2dsSG9YM2dMOVR5VGxQeWZEd0tOY3laNCtOT0dHclE3VG82Yndl?=
 =?utf-8?B?bVRCOHZEaDdHOUE0dkwxcE50K011bmhaSnVzWWVXNkUvUVM2aUFFU2VYblJ0?=
 =?utf-8?B?WXYwSmlTRXllbzdaZlB1ZTQwdW44Rm5NWVExczdDbjJQbHAzSmdibzRCZDFG?=
 =?utf-8?B?dXM5WUhTdWJ3MUpxSXMvU3ZDMGZDRUJxdkQ2Skx2Y2VlVCsrVTdHV1o3T0ZX?=
 =?utf-8?B?SXppY0FMMnBBNzJ5eDgwdStCQjBYNHhMdUREbzJwbXhQVVJMOVJaM3dQR3VB?=
 =?utf-8?B?MU14aHk1Ulhqc3JNbkdqeUI3TlcybFVIanhIVUs2TnUxMlY3Mjd1aE5US2ww?=
 =?utf-8?B?OFhmSXhvNGdmRXh6NjdWcWl2ZTkyUnRldEVyZUdTcFhJNGowVFZEL1hkcEph?=
 =?utf-8?B?Umd4T20zRUZXY3JlY1lNMm5BT2ZET1NEYitaNWtkdEpQakdrMHRVcGxvMWIr?=
 =?utf-8?B?WFBKblFzcEdDWGhaWnlpR2dwU2kyamNsZGUvQlNKOFpjVVVtRkZyY3IwdmNN?=
 =?utf-8?B?RS9Qd0xJNHdPcXRGcjlTTEZBYml1eWNlZXBXckZkRVExR1Flb0RLZXFIQUI5?=
 =?utf-8?B?RVE0b0JLS0JIVkhTblFRdUYzS2VuTEJSQzRjSXBLQ3ZsdlFRelg3YTBVNzFF?=
 =?utf-8?B?ZE5sWFZrYnR3VXV2NmhNZE5hdTZ3SE5scTNvaXR1aFpEYitWZHZwRTNaUUtR?=
 =?utf-8?B?MVZ5eWJJREZvSlF1MnlCWndCK0MzVUMrRGpQSXFVK3Rrd29vbmhOMnRzVS9J?=
 =?utf-8?B?LzZkeS95NkRFV1VRbEs2V0xjRGI4Y2JNWXB3M2pJTEJYVFJPZzltNWhDMlUv?=
 =?utf-8?B?NC9Kb0JEVVZuZzhmYTVZdjZoY2FtSEloQ2RUUjFONUxNZndXVTZmMTlGS2s3?=
 =?utf-8?B?MEJ5Z2pYUTg4Z0Iwb2lUejhWWkZkZStFditMZ0h6UnFrQ2lxbmw4Mk8yMWpq?=
 =?utf-8?B?UVFxOTd0UkMrbndhUmVhSUpYaHBWUG5RRUpmM1o5cTJvR1ErdFJxaHc4MXdK?=
 =?utf-8?B?SW9tcXpPbEhjMTF6cHllbEFmR3U2ZkEzbThhY1F2Z1VrdWFVK2grWE1BVXp6?=
 =?utf-8?B?QXppL3lwcE1XeHVrL2NLVWFwazJZTkVzazVNaHEyNXpZWkpQMi9sMURuQTVD?=
 =?utf-8?B?c1prV3lrZW5yMXBzR01mZ1ZhOEYrS2FoRXFtbDJaQTRjZUhFeHV1T0daVEZw?=
 =?utf-8?B?Q1NFNWZ5RjZZR2pTY2o4S01WYkU2UnhXeFB1c3FrSnhDMWhMYXIzeW1aQkpE?=
 =?utf-8?B?MG5hdlRKY2JVUW9BVFB0Y0tYYUsvOThFRVBUd2dJcnM3b3YrU1dETXlwR28r?=
 =?utf-8?B?bzFhMTRpNEdsWTFlKzNrVkwyNThPWnZJSG5SVFZPazFjdXZGTjVKZFlkTjVw?=
 =?utf-8?B?YUxVYWl2UWZnSGdvK01wZjI2ZXV4UG1Fd3pWM0tVVWRmT0FPS052UUk4dStj?=
 =?utf-8?B?TGJjZ2tianpvcEszM0pOSkx4OU5PNHIyUngvMndHVzZqTGM2d01qVWlXLy9i?=
 =?utf-8?B?bVh2d0x5ZUs0bGZ3aHlLbHVNc3dBVWdiL2k4Sm1oMm9STG1vdktZZG9SSFBn?=
 =?utf-8?B?MWJnMlJmSDFNR3J2ZmNBKzJUdTRWUEloanFCSnpxOVhYRXF4dHFNRGh4dzNv?=
 =?utf-8?B?NTF1aEhhcnBLUGRvQlk2eXhmSThvUlk2SnhkK0pqT0FIVG14S1BZTlNZZFRP?=
 =?utf-8?B?UHRKczJLTldQRzlLZDgxUmRaMExhdE5JQ0RGYWUwdTl5UDJ5M1FyZlVRdHNH?=
 =?utf-8?B?SkFGVVBCQ2h4c01vbTduSVQydHdyQ3h2TTA0cUhzQlVrL0tSa2JVQjhKZVFq?=
 =?utf-8?B?OEhOZGxsd3Z4VlBhcXVWa1FnOW5zTTJ0cFVNVnp1aW1hZzRuMm5yUT09?=
X-OriginatorOrg: mobileye.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 896afa55-b470-4686-4450-08df55da42ca
X-MS-Exchange-CrossTenant-AuthSource: ZR6PR09MB889505.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:53:22.3000
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f85ba13-6953-46a6-9c5b-7599fd80e9aa
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0cC8xQfKVDeEYRmtXhnHlYHaN8f88efRXjl/Dq/btzLZiLNR9e9eHl5vEzF4mbBmnaPs+HqKGbln7BdFo4qy2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR09MB3683
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_015329_673246_D4CAE32F 
X-CRM114-Status: UNSURE (   5.87  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 17:15, Rob Herring wrote:
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - items:
>> +          - enum:
>> +              - mobileye,eyeq6h-flexnoc
>> +          - const: arteris,flexnoc
>> +      - const: arteris,flexnoc
> Drop the single compatible.
Done, scheduled for the next version

Thanks, Vladimir

