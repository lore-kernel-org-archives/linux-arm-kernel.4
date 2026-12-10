Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9751606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 01:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=koRm0yL4;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=ir5aCYZ0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=meKj9I7PXeCCkPP/Wh0hUQn0cj0aCIc0ACmwBd/gQHI=; b=koRm0yL4eP8ICb3LgnBySapCZ2
	yheMYq3Nt/94+EuuTBXj619gwmxOyVhPzNOfllAxudshEfXMaUWn0DI6qYwdqMgzTzC5qGU9yyKMa
	rP73eO68W2iDLnoeF5/VFoRbl8t+kPPicL2twPT/3p/uJ/eQsfFQJ3k3aXeEbEHIfgLgARQI3ITGf
	ns+gLxugUFcMF6S4xVvDx1SyvKA4dDhp5gXPdQpq07S0k/CbhwsYjbcJ1s2RZJNQWJ0ZRK80iADqC
	tlS3LfsDcm4K07Jx/70XTZBzpH+cZuK2PenjkIjHqKknV9mC72VN1InWOlespvQEQeYKwEpbgEqJ9
	roC/1jiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTIl-0000000Df7X-2asg;
	Thu, 10 Dec 2026 01:50:31 +0000
Received: from mail-eastus2azlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c110::3] helo=BN8PR05CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTIj-0000000Df70-0rNm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 01:50:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kt7vhdn1ksSh8tjq39TjYTiUIGtFyRNxWIKSnH9qwC+Ngxn5LpVAYL1XdLyUiEz1PARTxwFULaywVKUkJ8qPz71YBTqOFYVYGSLVZZgiDlHcjHZHwQQIFdSBM97volUBATdixyGbmB6nuIwZxrdZ8Ct9aSCV/i/JE7kfecrS17PmTxZG3bauFriVS06G9qg3+0i5Od9l7N/O9wDP1PF8ZfD4EjPuJgBqq+z8/q6T6X4+nnl2aBCVI5mTx7/c4nd+SCQ09EIJxiqGkLfJg+AHnqHGV2lt0yu/4UWyNQtuahm5VFMPKisLmRK6JknxLVX7K4KYbxlf3vUHcFa3YFI28g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=meKj9I7PXeCCkPP/Wh0hUQn0cj0aCIc0ACmwBd/gQHI=;
 b=lXMfb/zCc3IkkzOkrTpfGIrCjK2qdpEfk6Rr0CvqNOZZ6dh1EFWsr0xux5bggPKBXpi8b8aRHLMYM38Ywd9OQOIx+llI2E5h3xMG1VNVWzwZUOxKbh0v2bPkgjIU8Q0wAfGdeGgq3vwpUTrEObtUxiHhFPjfvf3VX5rl8fjPiNbELAX+bGf6dmIKLBIHPAIpZavTDOrma8NFqZVwmL5fT51dsTRfowcHcEK1Ag0q2b+oii0Ye/LBf0Reg72LvfJmHf2iGhomVmufJ4Ry6tjEpzyFcXSCrX0qu92F3uy4xnP2T7F2A/H1f7tSYLCNK3Mh+Ifyy9O/967P4TIUA6bRnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axiado.com; dmarc=pass action=none header.from=axiado.com;
 dkim=pass header.d=axiado.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=meKj9I7PXeCCkPP/Wh0hUQn0cj0aCIc0ACmwBd/gQHI=;
 b=ir5aCYZ08A78k59feBeS0nroiIhifQDqF9wo2FISqMiGVqYKlmCAG/9Yr9E321XxWH7Ql+XKZLRO4fLTwZS5SK2X9kDmLKCwHeW0ca4WXvYGUiQxy8sHvS+xTatmdrWc1Mz3QHh9scaxuExXxLiAzHCtIdDO7E0CqvJZrmgeB4Fzd8F6d9ri27GkrtwTMUehMQcQs+Mw5VXPJLRaK6NETzci+wBGZzrf4s0k5W6nUdJzKBl8Djt3wmzG1hj7kCqEpkxwjqqfSojXRflDC17b2MM2L11svdQZox9nIfqZWrTvicx8+29u/B542vPwGHEzW+yAMlgtcy23SV3EFACWcA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received: from BL1PPF1B62FD55C.namprd18.prod.outlook.com
 (2603:10b6:20f:fc04::d8c) by PH7PR18MB5284.namprd18.prod.outlook.com
 (2603:10b6:510:242::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 01:50:22 +0000
Received: from BL1PPF1B62FD55C.namprd18.prod.outlook.com
 ([fe80::540e:2ef8:7161:142c]) by BL1PPF1B62FD55C.namprd18.prod.outlook.com
 ([fe80::540e:2ef8:7161:142c%5]) with mapi id 15.21.0688.010; Thu, 10 Dec 2026
 01:50:22 +0000
Message-ID: <38c84236-20a2-474a-8e41-5736fc18af68@axiado.com>
Date: Thu, 10 Dec 2026 09:50:15 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] dt-bindings: i2c: cadence: Add Axiado AX3000
To: Rob Herring <robh@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org,
 linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, openbmc@lists.ozlabs.org,
 Conor Dooley <conor.dooley@microchip.com>
References: <20261208-axiado-ax3000-cadence-i2c-support-v4-0-88e9e6f020f3@axiado.com>
 <20261208-axiado-ax3000-cadence-i2c-support-v4-1-88e9e6f020f3@axiado.com>
 <20261209154913.GA2774510-robh@kernel.org>
Content-Language: en-US
From: Swark Yang <syang@axiado.com>
In-Reply-To: <20261209154913.GA2774510-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TPYP295CA0042.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::20) To BL1PPF1B62FD55C.namprd18.prod.outlook.com
 (2603:10b6:20f:fc04::d8c)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PPF1B62FD55C:EE_|PH7PR18MB5284:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a3ffc75-da5c-44fa-4b11-08df565ff39a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|56012099006|4143699003|18002099003|22082099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: d4WqzkcsTRPp3ctQQ9n7YHeq5sgFMFqNDOT/ZLay2f0HO02HNKWiU9JFMAf8vrsZg49yXSLEm717/o6yYf4NesI7Jct8UXUMnmjqT1hPBEjpcm/GBFmPNnNXKobDxWRVQKaDiKMC4qNLoYkVvbP+wHCqXv3cBL0tMgndg0Mwz1ewupmqZm01slUBmBZqR8offleVDzzEgAOB3+e3yfwcq3l2KiBWGmqsH8N+PdVUwDCfpd8xV10+y/QFgYkgELYHfUNsErPmMzqk2G30ly7X4Y2gmKmyr/80+13w4K/3xaE0WvOrSANmYci77TKx36lQhVJWS2QWL9xCFBx0l8ReIz3ruCBVGVjRriidcSem2ZeQDlMl+gJut7vqfyXqY+ztrk1RH0O0uFY/7d42y9r5KTuNYHwhlQRpnUgTdcQBVbS5BKERauA1VnyH/uTyRG3WulbY4j94TPjZ+QgHTwJXcu4vvWjSNrcGs0S6IwURbJdriz/4530VS7iBcuRZTHHK5Z1w6HCmEmYeionS738C0BvlS7XLASAPwhtoS0aUaA19e6Q+pfDIuas3EwXdy67vuqKDcks4wb9GrpqR+svg1BN7YsZUkGdQOeu9WpfC5whrrfe2b/7yQhyelfo6F0k8QfmWi9H5yVokjGeNatbe/ujYG/zLHp2CSVGBDlC3Ow4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PPF1B62FD55C.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(56012099006)(4143699003)(18002099003)(22082099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YTZWN1pGUUF4QWlOdnNHOFMrV2orb05Vd2VPdHdLTU5yNlZwMDBwTTBSYXI2?=
 =?utf-8?B?bTRzUTA1ZkFVN00xeGd0a25PclRyVCthRDhPdCtlWHhaSTlmdktGZkYrOTMx?=
 =?utf-8?B?MHQxY1M0cE9GdWphcnA2ZExhRVByZ3BQc2wxWStjcXpBQzMyYmNObUdWWHo4?=
 =?utf-8?B?Y0VrTWNCUWV0TkdvOXhyRktLVFU0OGhkVmlSa0MvbTVGRUUycHpXVzB5eWln?=
 =?utf-8?B?Y1IxOTRoOFhXdXNjRmpiZkRWc200WGhmYWJkcWt4NldaSm9tSzVsM0pNMzJ0?=
 =?utf-8?B?aEpIVnBxTDdIVnJnS2dua0J6S1dtdWV2bVB1ZVhBZHlzOHltZFJ1RUtBdVIz?=
 =?utf-8?B?L2R2OXJvaVpXLzlKSE9EYWw4dk5LUUdXVEROUFdXWFZwZFJEeTNSYmVNV3FP?=
 =?utf-8?B?STZFWUNEMnhSSmxVa2xQSzdCUm1SSzM3Nk43UHBYQitoNWNHMk8vcm9aeU9h?=
 =?utf-8?B?TEtVRmM0ejRSL1lwU0UxanFaWWtML09sYXNlZDlMbGhpR1czbFI2UHNGR0JF?=
 =?utf-8?B?SzV2Z0gzdThOTVU4MGV3dEppOXJVQzVRQ3JweFpTa3F5b1B4TVB1cWtrQnpN?=
 =?utf-8?B?QXhlQy9Pb09QbEhkYjkyMVp1SDAvQWJHeC9sdXY0dmlJeURiekcwejc5bk9Y?=
 =?utf-8?B?SXFRY2NHQ0lUTmpsdU5xT2o3YzRmcWw2NGw3YmllbWxwZHhCZmZKNjdhQjdI?=
 =?utf-8?B?dFYybUVsTmcvcXA5N3lZVEVPMS9OVEVXaW8yaVpkdzQ0V2VNZk11RWpGNFZi?=
 =?utf-8?B?bEEvd1I1SlBQc2JkSHJJTEI2K1gwZi9HdEpFWTdIclVSU1NGeWxaS1hsT3pS?=
 =?utf-8?B?bkJzWFhFU2ZJdnlndlUySjZ1WEVQUDNPRHBPckJvUmM1azJxU0ZqZVc2RmNS?=
 =?utf-8?B?L0tmcXBXL3NHY1F0UkxtK04zTVJuSk82S1BJZ1B6NEcxSmxJVmh3TnhheTNQ?=
 =?utf-8?B?bUh2dngzNWhHQnVDVUJxOUJlRnhpeHVsMGp1Z3d1WEI3ZXdBLzNsazF5TlNh?=
 =?utf-8?B?cDYvTk41VmZEUEhoZ24vQ1lkWldMOTU2anNBZ1lBUUhtYk10dkZrdkd1bVFa?=
 =?utf-8?B?QkluVkFUdVUxeUxVOHBRS1o3Y2tERnQyVjNMUml5YWtjQTJiY05oczVzOFps?=
 =?utf-8?B?djNocERGcnZ2MzAvMkRCUmVGelg5WlhtTmprWktYNm9pTk4rWHNLWnpnWk5M?=
 =?utf-8?B?NmxKVHJyM1FmZGh1SnluY0tLMlRSMmppVjhxRHFhR29PYks5TE5UZ3V4WUJi?=
 =?utf-8?B?RHpVZEZWMXhtMWFidTNCMDlOSkRSYkI5WEg5VFJEc04xWGZHblorK3BSRkdO?=
 =?utf-8?B?UC8ybnZRQ3NGR3IxZG9uYUtISG41bldMdnlERjB6NXBHczFqTUdFaWtINEx4?=
 =?utf-8?B?ZkR5d0N6d1RyNVNpdFdUSEdqR3Z2Zm9VNUlIc3N6ajc1dkk3YmFMbDU0ZzJW?=
 =?utf-8?B?K2k4aCtjRURLaXdqVERWdml6RGtFN2o5WGI4dit6UTd2ZHNCcjhudG1CWDdh?=
 =?utf-8?B?dWZOai9oYi9sWTJyUHpXRnVxbW1BRmpROWEvaVFMUWlWdk9pbmQ1SXNyanZo?=
 =?utf-8?B?OEh2YWRWUVVHYndhWENwTVFvQkQ2Z2N5bTFwekpKWDQ3WWdSMFFmbmR4VVhE?=
 =?utf-8?B?YS9nWnhGUDF6R0lQNFRsMGFpY1I3R2JpUlcyTFpYcXRYT1U1YlJqSXZ1Qm1r?=
 =?utf-8?B?UUV3VzFoUFlDcjBROEdLdjI5djBVaGs1QWV5UG1RakhkK053bkJHNlJhakNV?=
 =?utf-8?B?TUJlNzl2R0V5MVhuR1hPL0NON1lQTzlNcUl2aU8rZklpTTFxb3pWMnNYN1Vx?=
 =?utf-8?B?elpnVWtLRStPQXhxTy9XUEV2dCtRSldCNFRuWFI4YjdtRzlzNkt4c3A2Mjha?=
 =?utf-8?B?RC9EVGU1YVAyd3g5MU5wZUxLOGg4SHl6VnRuOTlIMmJpL0ZkaHRZa3ZwK0VR?=
 =?utf-8?B?VlFWcW1sWVlHZzk5ZG9pZVpEckkrNjJSZ3EvYnVsL1VKNGhtV3p3dnJVY2ty?=
 =?utf-8?B?YWdDRXE3UVhGY25xWE9GVnp2V1VXRFBWVENuS2V4QWxlUEQxakNES3M0SWl4?=
 =?utf-8?B?UmNnWWo5bXBRZCs0ZmUyQ2hjMG4wRDJhT2ljTWtpdVh6aFZkWmZhc0ZxTWhz?=
 =?utf-8?B?c1FLckpzWFpTdE9EMW0zeVBza1RJbzNSMWFaQnN2MmFVQmlpbzJqNkNkN0Uy?=
 =?utf-8?B?d3ZsWXZwdGhDK2VRaEJUMlFiNXNheUVVOWxoeEhNQzNVdzRCRGFpTXNzUy91?=
 =?utf-8?B?Q0lscXVOWHNrQmg2djkvMkJXbXhBMkptSjluS3BLNVlMdDNheUJUOHNCS1Z0?=
 =?utf-8?Q?iN9FZhlITiKj2NRk54?=
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a3ffc75-da5c-44fa-4b11-08df565ff39a
X-MS-Exchange-CrossTenant-AuthSource: BL1PPF1B62FD55C.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 01:50:22.3581
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M/IUZkesBBd3n+z1roTTYktJCTWOsGFfiJLUUYz9JrmVN/xI5A6Xsg8pARoj7DY1z1aWnEOGU2EaeLmG4NW5WA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR18MB5284
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_175029_262874_72A45B45 
X-CRM114-Status: UNSURE (   6.58  )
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

>> +          - const: axiado,ax3000-i2c
>> +          - const: cdns,i2c-r1p14
> 
> Combine this with...
> 
>>         - items:
>>             - const: axiado,ax3005-i2c
> 
> this. IOW, use an enum with both compatibles here.
> 
>>             - const: cdns,i2c-r1p14
>>
>> --
>> 2.34.1
>>
>>

Thanks, Rob. I'll combine the two entries in v5:

        - items:
            - enum:
                - axiado,ax3000-i2c
                - axiado,ax3005-i2c
            - const: cdns,i2c-r1p14

Best,
Swark

