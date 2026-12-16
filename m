Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CB4606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2p3kK5ri;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y/vtDfzJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bC3pKDHR3K8aIIS0Lsps8WzGAe8JrAkKnHYxD3HcS4Y=; b=2p3kK5riyPWuuJX8+mBTp/5x80
	0QasTNwkDKP3qSPoZ3EV008Xzb+CmBhosbpG/IvZPXVcfKjgqGfHQTHErdBELMlR2V575Vnkf80qZ
	bkjMkPQ+A+4rqowj2vw6srM3ijv2V/ICNLFVbPabgtcmedQBYqyy4QWpDDFPBYfsdsaebuMQHx5Ja
	Wi2g92FgTVxUidO+jqnXPPXAqQ8qOldBT1GWeaO0xizTTJAD9vow5s5hz0QiHC8xkLdxJuBruL5zf
	e1v71rkJsFk79E6E6UDDiZf959zc/zI7fPbaOIp0DBIuXaN8buvqGsP0xPOjS1c5+VnaUX+Xwaw9W
	T5UmDXEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnf7-0000000Dce8-25zb;
	Wed, 16 Dec 2026 11:59:13 +0000
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnf4-0000000Dcdi-3A61
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:59:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qMcylkmR8BvQbMYrBHCbXBdU82C1jJlYzyKY+aurCzxahU7dtfKDktFpbJom0FV5FB3JqV3feDh0+ixZyVlu890MRb2XMps3kSawJFJMSQrrV9sRJI1PzSOC484dyE62fwtyzoT/Dz/nh63LBRVuDeQG/d1wXGjgi2f5Tw4bPmH67au8i1wLMXh/qQmXoA859ONPoMJjBVAcc5X+Hql4KTqxDiUh65r2s1hOEie7R9kczh3HEStzEdOO/PQXJZhzQJPQJcTiLVXAEXGUMFdXWiDfztLorZRDyDLLBb2A7LLTI0T2IOGpQAHSXdvy8srfwvYslYuSGUvSt1Tpf86WUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bC3pKDHR3K8aIIS0Lsps8WzGAe8JrAkKnHYxD3HcS4Y=;
 b=QYx+NVjHqppx1OVbw7aDQ9jyzWsci1SK8Yh/tm01qeFU0gbaCGmKKZfYvYNo1pTw61gZOs2dBiK290+8eyMwhBQq85h5eZUhHRKzUMJnSp4wqQp+CSlrtHLopvX4KJoGA0VZhv3ovjYzcLuLxzSVW3TF04OO9ONGQKmY6ZblpKl+avHh75Gc5+li4GWd0Sa+qNDML1qT2FBbCydaEjjx8cFrq6uLmF0di412o7KaBFZi2gD+5BHTYesrtY1PFVgC6ja8v3hR/LTHnUx3zP7cbV7/YTeyIzJgw7R9ydjsIiPTl9mBnr9WU7pd/QO/h+AFjwoT84tsGPgG2uEZys1RjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bC3pKDHR3K8aIIS0Lsps8WzGAe8JrAkKnHYxD3HcS4Y=;
 b=y/vtDfzJ/WNz+BPVjWf21BWbP6DaQagU9FMXWQU4qb5AFHIfANcK0UzL/FXZE6inBwHFci/6IeavPxUBV9dDfKxgOkEc1fiyi04dUX3Gtorr5tSQYm3nK0GJYo96r4bY1Yr7pTSEpaCLdNRNKt984M7EcDE5D5t+DfDJ/d0GV7w=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by DS5PPFBB8C78349.namprd12.prod.outlook.com (2603:10b6:f:fc00::660) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 16 Dec
 2026 11:59:03 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 11:59:03 +0000
Message-ID: <e6e60ad8-9995-407a-ad92-60dec1fa43ac@amd.com>
Date: Wed, 16 Dec 2026 12:58:56 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/2] i2c: cadence: Add support for Axiado AX3000 and
 AX3005
To: Swark Yang <syang@axiado.com>, Andi Shyti <andi.shyti@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 openbmc@lists.ozlabs.org, Conor Dooley <conor.dooley@microchip.com>
References: <20261216-axiado-ax3000-cadence-i2c-support-v5-0-1bee67d20069@axiado.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
In-Reply-To: <20261216-axiado-ax3000-cadence-i2c-support-v5-0-1bee67d20069@axiado.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BYAPR03CA0032.namprd03.prod.outlook.com
 (2603:10b6:a02:a8::14) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|DS5PPFBB8C78349:EE_
X-MS-Office365-Filtering-Correlation-Id: 68e248c5-23ff-48e6-797f-08df5b6bfa5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|261021123027099003|261022105027099003|261009223027099003|261021121427099003|261009221227099003|6133799003|3023799007|22082099003|56012099006|261102123227099003|18002099003|261028144727099003|261026121527099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: CJ4aVRNtB+coEbBeBZ9L9ev/LVRxcickkyS2NZGYJDT+YSvQNwwVLnZO9vMjXsxnEOz7Mi6yZf6n1bpcSak1Db634cRj2UBlVKi3IBTvZTPCAuYCkz2SxUk5lAC7F8wKuqovAfgUZinP1omKA9bIoTW9m8aHb68tyZ9f1nuRKn6QioLr1aiv4qFUhxqlIuvQK/UWSTaWpczerreiJpYJWsPMOp8K1CLAjZy6Ba9S5rx7j0bQOasdl24WeeEqjq00mxTUd49ueOMGD9VcuVPGkpTkIX0V7Qz1Kf3//2Ec3VCNlcRZXYdwHiQIe5Uh7XoaKmZQCVyC34Vh1wWT+vjBa5MFia/JNCYAHOSe7yXNzoPFh6mfZivU2dor7WFAG6PbTukz0VzoVrb5Xbzh5MYm0xIPWLlVZVLAHXDR0+9B+W5qe54mBNW1thro/BXn9iDpcNgjP1VX44c65H/sYvZLzdyH2QjvV2WycXf02B/ItHrpzg673t3pftyMS0VB7E1ngjjFuwixYvjCls7tLKYx9Ey8eQEp3+8K52uP5233I7nLDHtdjmDXYG2W/nKYspmDep+4fOtF5hrFMM3hcrD3zFKOCvHFO92PAkPiXwc6avs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(261021123027099003)(261022105027099003)(261009223027099003)(261021121427099003)(261009221227099003)(6133799003)(3023799007)(22082099003)(56012099006)(261102123227099003)(18002099003)(261028144727099003)(261026121527099003)(10067099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eHgvNUhoaXJxQXRhaGFxcDQ5TjBuRVlRQU1sMmlMeFJrcytEYWJOK1Jnd0Ev?=
 =?utf-8?B?YWF6cDRNeU0xSlBkRnlaU2hSS0FZTjFnYTZmMVpMRzFqL1VUTnA0UVFYbko5?=
 =?utf-8?B?M2lneDNRL1ZWaktINElnaDdQV2s0MXlJS0IxNEUxaUdqQmtiM1BaUzZxcFp2?=
 =?utf-8?B?SG9ZSmJOcVVtdEJselg1Y2hQM2RjWE9Hc1NOdVo1OXZPc2NYTnRiclhablRN?=
 =?utf-8?B?SXZXV1hXbVRRY3RTcEV3SDM5UjdURlVCcXhJZGo4STVaUHpJWGlNd2ZGcGZS?=
 =?utf-8?B?V1VMb1pLTWdZWWpQQTlpanQvbTJoSVNzL1lkZkN0SGJIUHVmUjgxcU90VkVq?=
 =?utf-8?B?UWRDZGMvR0Z5UHVsNXRPZ3BrRmRjelprN0Y5aDZQczJZQUprM0JLWVFtaHUx?=
 =?utf-8?B?ZTNKbnpZV2VzcVdhZWkvVnlmUkpabzRtd3BnV0lqeWRFV2RJdkFsZllidzN1?=
 =?utf-8?B?UGRTZm5BL2dvNEdCbjdoOW9FUUJTWVZTekxvWlJNa3VQMkhvYzlGNlRjem9P?=
 =?utf-8?B?dGJZVGMwRGlIRWQ0Q0FlcW1oSTRBMy8yeld0ekllZlpUZ0hKcUJpaVEwV0VT?=
 =?utf-8?B?MHZzUmNWNEZNcHVGdzJTQjM2QWNkYzdPdUVrcmtWRDVsVGVyZWYzVmVvQ0s3?=
 =?utf-8?B?dUxBaGduNnM5WVNSdmxzb0tkU0szMzJ5eFVPTE8rNklwL3Y1R1h2eHpubzBO?=
 =?utf-8?B?M1g5bUt0eGFOMWIrenB5UjNzbEJmMDltdlJCSUR0aDY3dmlYQm1YMC9LT0JZ?=
 =?utf-8?B?UlNtbDdSeTBMZ1ZWR0U4SWRTZzRHYkxPcUpFUGhqQVNpNVBhRUFvYnhDaExF?=
 =?utf-8?B?VXB4RGFQL1NnWlV2SkQ0cmw2VnN3cjNvQkYzOTVMMDRkb1Rtd29xaFRFdWJn?=
 =?utf-8?B?MGNSemlRMTZCZmZub29uSnREbjFxaEVBMk1mbTVkWFI1QUtIRlBDTGo2MmFD?=
 =?utf-8?B?R1JUUjk1QlkreENGQ2pJMjFvUzJlSVR4YU5rbEcvMGphYWZFWktKVlpnaHFK?=
 =?utf-8?B?aEFGNnBTaUpVbExJRlZqaWt4UTFpWFpNc1dWZTF5ZS9OVU9vVVNYNUJuVzlx?=
 =?utf-8?B?b05OWnNsOElNeWR2Uk96K0p0UGRUTERCeWt3ZUpvcDRLQTBwZTM4SndiT1pC?=
 =?utf-8?B?dC9nYnRHZ09sSkEyQTBrbDBnbkRZUVZ6aE9qWkhnQXpJV0dnWHBwZVZaZHQ1?=
 =?utf-8?B?ejM1ZzJid05JMy90THdTY0ZsaDJMbXpvODNRRWpTMVp1M3diQTVOOWdkcEpI?=
 =?utf-8?B?QlJZb0dtMjJwVzBZZm92QTlGOTYzcUliY2ZNNGswMGdKMDdnRjdMdUVjeXlM?=
 =?utf-8?B?Tllxa0Z6QWNXenRVU0gwUmo5cXdWUENGcmpSTFhjdDVINis2YzBHRVQ5VWF4?=
 =?utf-8?B?YzJzVWpKMzIrNjIrZG82Q3AvY3VZMlV6RVpocHFlbkpnMWJrVWxUS0N1TDRS?=
 =?utf-8?B?d1RSb0tDT2twancxalZ1a2pqemMxZElrYVA5UmE0TWs1Vm1KU2VCdmJleHc4?=
 =?utf-8?B?b1lJS3Q3RG56YncwUmtQNlRXWlBTQjZYUmNsdENDVTFwVHFpdkk5Snk1b2xK?=
 =?utf-8?B?blRMM2t1bEhWMVRjaXg4T1o3RXgwRDBiUCtqd2tVa2NVdzFPWUdZSEhHVFpF?=
 =?utf-8?B?VmVGSGYySUV6ZXk0aHNkK2U1SjFqeUQ5TFFuQW1MU3hkSGpkTEd6Q0pXditv?=
 =?utf-8?B?QTRUUFFvWEVUdHd0RmgyZFNEMnZEYUNTYWxCZnc1L2tVRWRvZjg3WTRsWVhK?=
 =?utf-8?B?R3NhdTFTL2NKaEJxbjBrdVRDV0pXVzRjcUVjazluMHN6UWM1cUVuMlNDcmxv?=
 =?utf-8?B?aGNzV0taNk9QRXd5OU1rUlFsYXpnTkJkeFBNRHYrZHFCSTZ5K3NMdUY2RkF0?=
 =?utf-8?B?MGhQc0MvanVEeDFDL3N2M1dhZWk4cnd6NzdGRjYxanFCTVFSVXFWa2IzbDFN?=
 =?utf-8?B?K2wycTBNU3FzTTFMY1RkRndGd2tJNDNNVmdSYk5BQURJdFJWZE9DazdMOSt5?=
 =?utf-8?B?aEdxK3FMeVpRQTJZRjdmdmZpdVh1ZnZROExiYmYzWFVnZS9pbmNMdkxsOXhP?=
 =?utf-8?B?WFl4UFk5dmNBcWtCbUhEWXFEdTdvdEJSR0U4ZlI4QUl0UUFZckt6dlJDa2F3?=
 =?utf-8?B?Z3J3YlRPZENndCs4SjI0QUUyU0IwdVgrbXpqMDkvTlE3SGpOQlh3R1VTaWtr?=
 =?utf-8?B?YTRuOU53VjRHVXd5Z3J1ek15Q3ZhKzhnbDhiZmxyN284UGJOb3N5MVZXelBF?=
 =?utf-8?B?aTZuVUJkUDc3MStrN21hc2xzVHp6RThwNHdOOFphL0RSQ2xxdFVMSTFFQk8z?=
 =?utf-8?Q?0aJI74vp8dEwZhdSR/?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 68e248c5-23ff-48e6-797f-08df5b6bfa5c
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:59:03.0638
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KNKCs2peXuANF0RS0bZu3S5UkocwAmYXV3/7nDcE7IqnpdEYs7340igjEKpOBDf2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPFBB8C78349
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_035910_818577_6ACCB3BB 
X-CRM114-Status: GOOD (  20.37  )
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 10:05, Swark Yang wrote:
> This series enables SMBus Quick Write on the Cadence I2C controllers
> in the Axiado AX3000 and AX3005 SoCs.
> 
> Both SoCs use the Cadence I2C IP (r1p14). The i2c-cadence driver masks
> SMBus Quick out of I2C_FUNC_SMBUS_EMUL; these controllers handle Quick
> write, so enable it through driver match data for the Axiado compatible
> strings. This lets tools such as i2cdetect scan the bus with quick
> write commands. The adapter also gets I2C_AQ_NO_ZERO_LEN_READ, so the
> core rejects the zero-length read used to emulate a Quick read.
> 
> Patch 1 adds the "axiado,ax3000-i2c" compatible with "cdns,i2c-r1p14"
> as its fallback. The "axiado,ax3005-i2c" binding is already upstream
> (commit edf133cdeeb3).
> Patch 2 enables SMBus Quick Write for both compatibles.
> 
> These patches are expected to go via the I2C subsystem tree.
> 
> Signed-off-by: Swark Yang <syang@axiado.com>
> ---
> Changes in v5:
> - Patch 1: combined "axiado,ax3000-i2c" and "axiado,ax3005-i2c" into a
>    single enum, as suggested by Rob.
> - Patch 1: kept Conor's Acked-by; the binding accepts the same
>    compatibles as v4, only restructured as Rob suggested.
> - Link to v4: https://lore.kernel.org/r/20261208-axiado-ax3000-cadence-i2c-support-v4-0-88e9e6f020f3@axiado.com
> 
> Changes in v4:
> - Rebased on i2c/i2c-next; resolved the binding conflict with commit
>    edf133cdeeb3, which added "axiado,ax3005-i2c".
> - Patch 2: also match "axiado,ax3005-i2c" with the same quirk data, and
>    reword the commit message as suggested by Michal (no "this patch").
> - Dropped Michal's Acked-by from patch 2 because v4 also enables SMBus
>    Quick Write on AX3005.
> - Patch 1: kept Conor's Acked-by; the change is the same, only the
>    context changed after the rebase.
> - Link to v3: https://lore.kernel.org/r/20260630-axiado-ax3000-cadence-i2c-support-v3-0-4e217cfe5904@axiado.com
> 
> Changes in v3:
> - Addressed Sashiko AI bot report: Populated adapter quirks with I2C_AQ_NO_ZERO_LEN_READ to safely reject 0-length reads and prevent potential bus hangs.
> - Note on AI review: The bot also reported a pre-existing UAF vulnerability triggered by 0-length reads. Since this v3 patch prevents the core from passing 0-length reads to the driver, this specific trigger path is mitigated for AX3000. Atomic transfer issues are left out of scope for this hardware enablement series.
> - Renamed the quirk macro to CDNS_I2C_ENABLE_SMBUS_QUICK for consistency.
> - Link to v2: https://lore.kernel.org/r/20260611-axiado-ax3000-cadence-i2c-support-v2-0-cfdad0534afa@axiado.com
> 
> Changes in v2:
> - Collected Conor Dooley's Acked-by for Patch 1.
> - No functional code changes (sent primarily as a RESEND to update status).
> - Link to v1: https://lore.kernel.org/r/20260504-axiado-ax3000-cadence-i2c-support-v1-0-97ed2fdc0b7b@axiado.com
> 
> ---
> Swark Yang (2):
>        dt-bindings: i2c: cadence: Add Axiado AX3000
>        i2c: cadence: Add support for Axiado AX3000 and AX3005
> 
>   .../devicetree/bindings/i2c/cdns,i2c-r1p10.yaml    |  4 +++-
>   drivers/i2c/busses/i2c-cadence.c                   | 24 ++++++++++++++++++++++
>   2 files changed, 27 insertions(+), 1 deletion(-)
> ---
Acked-by: Michal Simek <michal.simek@amd.com>

Thanks,
Michal

