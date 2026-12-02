Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D1E606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 17:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rb9LS1ET;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p2evOENi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date
	:References:In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4ItIwe+sxo3FXy/eM+ArQzEzFXvqWzug0i291khKcvQ=; b=rb9LS1ETroxIvS
	G3U7OKitQYKz5KFkL2c5KDXZsNhgWG5n7cSfjBSYm/F575udTV/oT3Yuyki4ceOe3AIFpsSM5Pdj7
	rLBfXoEu8H7mrKf15l019W1AOccen5P184mNqsg9MEKdvXn70VPQt+sOZI3it6D41mqbYWzLaBfTt
	atKCnh+squ84JSBxJGLNlt/KJ0k0cZ+zR+2tgZYIuTOKkfjGoVod3TPACxV1e8dE3Ig/WOByvCRIA
	fiz4WHUO+jBf2bULoWcsyqrzYtv5X6j+Vix8sz1YZNRLip0Eola7eNR1Ab5z12cQNfPWZ/fN4OdH4
	u26+FUk3sxnxA5fLx8tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoBM-0000000CNJ5-2nws;
	Wed, 02 Dec 2026 17:31:52 +0000
Received: from mail-westus2azlp170100005.outbound.protection.outlook.com ([2a01:111:f403:c005::5] helo=CO1PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoBK-0000000CNHn-0wzZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 17:31:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A9iXzddKw2noag5Iwdg/tiCQxA+GLPS/tv/9LmsrXvHkYwUlS0U2EdrrX1HuCtFiDaiAOYSUZg4PVuvhal3iTw8sjbi2WARE5Wzw0Z4d705E9AV903d5AJyxo7mdng2NtyoR6xe0H24duzGJXmidmooxaL3+nFR4SUmVNdQPovL2IVnb5YkdJaDZlXRq6VTHPBmtgSz32oiRhMWAlRPjpm/nfFPgbSSBSAoY/IdIFy0R9VeSz9uVddU1DGRwiFFNMyR/vItmkDJ5TqNNS3JbMlVBCdL67CEAb/T6vyuRWwX2HvZO9HYamWSvfMAK61/0ntNK7qRPEvecePG2BbM6aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4ItIwe+sxo3FXy/eM+ArQzEzFXvqWzug0i291khKcvQ=;
 b=JbLCPAj8ducCYp0sPZD39w8Sb1UnZe3MisfSIb2YkYfu9QBR23mdqEiPcN4EJoedV/eJoLe3E1ld7Un9E4jrU9s/sgm6/B9/2c61eEUIcrxrjRTezAMcPN6TVOS2r5YJWL7edyxKeWgsvXbXwdjkZVS17Rfh8P60eMeNDyX1LJj9eHAJDttU6kgZzqc44hbZocFw6kCfnPatJ4ZqhJ6nhxUOA15JU1aC+w0rvyDBouSyaebdpm3OInMmVAb1eGDA6XiogqcVJLUvQczcjJkZD1+nC5VtfXuRK+NTzKScAuji2GP/Usc4l9kaB9o2eI0C9dsEkfxiSqcWJ1GjfrYLVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4ItIwe+sxo3FXy/eM+ArQzEzFXvqWzug0i291khKcvQ=;
 b=p2evOENiYwgrTv083lr2gHBXEF+g2qsdNPqzqdN/g8gH8lkUREs7M81QFquINDosf2NREO88dzQINigdtPdp2sMBLxMr/vB8O28cDYPuagmJ0OvzjcqmU0PbsGCXFb79E+oRAOB/T3e1p+KYGL2zkyrsohC28LCxFh0NYRjPki9GIauyqd0U6qoN1dwB4Yxj8pA3VQCUapoKPWoOlZN0uessf1mSZvMolwiWpF6Uph9Z989flCjzLWxnku4dLQTsj0WYhXW/tr/TI1pycKCUggdiD3i/c9TYnnntHSorDuES2ACIa5YQkDjE9bb5xW6mMkD9akOxibS5icUeilVQqg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV1PR12MB392019.namprd12.prod.outlook.com
 (2603:10b6:408:514::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:31:44 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:31:44 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v13 04/12] iommu/arm-smmu-v3: Pack the MSI vectors of
 the used sources
From: Jason Gunthorpe <jgg@nvidia.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: will@kernel.org, jgg@nvidia.com, robin.murphy@arm.com, joro@8bytes.org, 
 praan@google.com, kevin.tian@intel.com, smostafa@google.com, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, jamien@nvidia.com, kas@kernel.org, 
 Cristian Prundeanu <cpru@amazon.com>, Breno Leitao <leitao@kernel.org>, 
 xueshuai@linux.alibaba.com, john.garry@arm.com
In-Reply-To: <40570c344d7fce94c4e80316503a9162bb31cb62.1794942324.git.nicolinc@nvidia.com>
References: <cover.1794942324.git.nicolinc@nvidia.com>
 <40570c344d7fce94c4e80316503a9162bb31cb62.1794942324.git.nicolinc@nvidia.com>
Date: Wed, 02 Dec 2026 13:31:41 -0400
Message-Id: <179623270143.978469.3196908160835401737.b4-review@b4>
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT4PR01CA0459.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d6::18) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|LV1PR12MB392019:EE_
X-MS-Office365-Filtering-Correlation-Id: 0975fb5a-4718-481a-dcb6-08df509a225c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021135927099003|261021121427099003|261022075727099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 97Pk0weOCAWXtXf1rElFkYvuLOOXEWq3lMMnXvpMxF/gMDAp9/QDNSPy6KRYVQcJvo3ZTVegcEzfU4aiouAnEKrdKBSpd5V3I+1J6yK0BrJEX4G+Myt1x3h8hgbgemTSyehDvK2AuYgTO8VaIGoCEungX3uIV7bi1D5YVTT6mFG4bVkZN3x14wBtI7KUuNHvztmxZZJYfFJJPHz3KoQSNNBMvhs7Hcava0Z/dA5zYmXoyeuBIBOE0Mt5vZdYs66bl3rQu+jVrcwHlGvW90tDTrkmEWr+wgIpTH3pqTUfpJcWJbgPGXRosQbgPtRt8J6wZNfxOK3EblmmWYI40jjPbMtYlDjqvOv5s35CDqzoCY8k9sWjqOd0YXIMJAUPvhCG5x19ftDWWZqWpcSXsGZPqHYo0ZhNsv3JG1DjpuEKExuwC3vIVk2COiiHqyn9Kd/cCHN8wyPsEjGG2orfNTskabcB4QHVSlBnSY4WPC/eFmv1CMmzV0BbcHqHUkmGlJeyDEucFh674L+uMyQDfJHVNjJASthp2mfOWifmadGOH8awnXeR3ah4S0GpbgzNPjmMnqbi9FP3zsCPFLzmua2dbfw0ZTNicMCuXVvnk1RJfRa7XyHZGxNzSfrrzIU12rkhURf2EXuu3eX7qnbVJB1FzfPrpy5qQF3CxOoktHbG8J8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021135927099003)(261021121427099003)(261022075727099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?KytrZnUwTmFYU3MxUWw2MThpRTVqaU56Q0ZkUlNlVlZIdTRQNG1hQW55RFZ0?=
 =?utf-8?B?YWtaTmh0T0VWcmhTa3hiSVVFdkV2aGRBRnNQNnVlY1VXbUxEejcyT1VwSVpa?=
 =?utf-8?B?YnlsR291d2J4dHNRV3hORm1kQyttNnAvcXp3VC9JVmRraFhSVVpMWkFjbitH?=
 =?utf-8?B?QWxUc1BHTHpLcFRyVktESERCUVdKR0U2YVlCTmNGVWZnYVRGOVIxTnlMOE1a?=
 =?utf-8?B?K0V2bDR2cy9lNFZhM0ZwMWtYTmRqRzZENDZQTktjMjloVTgxc2RzYlM4MGN2?=
 =?utf-8?B?VTBCSDN2eTkyOHRyZkttYjFPZFJkT0J0ZytnU29NWkhOWWlTTDdtVTNFWXMw?=
 =?utf-8?B?TndEb0xxMzUzUE9zSktlMnRhajdNZDZYUUIvN1VsUWwrKzJLZlZ5OCtKOVhy?=
 =?utf-8?B?RFp6K0pyK0ZzaCt5elRUQXF1SFE4SkJSdHYwSUxVM3h6M2xTcmk2RjhtY3pJ?=
 =?utf-8?B?UmZBeXQ5eWtqNDQzaCtiUUxjQUMvNEUweDFBWnJaUE96bUEyaUJQWm5rcVRH?=
 =?utf-8?B?b0pXalpjVVVnY0Q2VFdNT05NdWl6NEsxcFVqQm12RXB2RlJUNkJONURDNHc1?=
 =?utf-8?B?SFRkMnpwQjFaVFB0MWhldkp2eGRiak4wOE4vbU1GTjUwVllSRmNjN256blRF?=
 =?utf-8?B?SDB1ZmRnV3laWHVqYVVyYkxMQTJ5R3RqMUVQUExsNERLN0J5dVVjVkVHT0li?=
 =?utf-8?B?ZEpyeVU5T0RPNUorNkpsV0MvM0xFaHlqZktxdUZKVUFoUEY4WnJhRG1wM1RE?=
 =?utf-8?B?TForMW8wa2QzOS9ncWFlSnFDUkhOSFFKVXF5OVJlTnFQQzJuNHdDbXBBd1Ft?=
 =?utf-8?B?ckhqQ3FablJReVZYL3FOQ0l0dllOdzR6ZnJsVG84TS9XSnpMR1c2NjduNVlS?=
 =?utf-8?B?ekZvYnM5Q0VzZ2pyRU1ueVRpL0JlZzNzYUhsY3h2RTNCM1dWd0lINkhyRjhS?=
 =?utf-8?B?K0NuODlsUCtiZkZpMDI4bWlXYmZsakNMWmVxWnZ5OXBNYU1nTUlURmo3bVVX?=
 =?utf-8?B?M0Q4RlQwRmJNakNTem9qYS9JbGhQSWxRdDI1dVduRmRSODlRbUJYQ2k0dnFi?=
 =?utf-8?B?QzdkT0lWM25GeWNyWFl0N0tteW04M0lCVGJCTTVKUFVoT0NUcjNpOTVBTGpK?=
 =?utf-8?B?ZjRKNmFIWTN1dzVkMHFiZk1qVGYrOTlGSGJoMmFnZTBmZzZ3alJJbG82VWIr?=
 =?utf-8?B?U3V6amZyL2srM204ZWZ4WklNWnM0clJuV3BnakgzK3V2RXFQNUUrUXhnV2xQ?=
 =?utf-8?B?a3VTalhRUTcrKzZJcDEwZ2RJZGJmWFREN1lQMEcxK2twV3hHQThhN0w5TlJ0?=
 =?utf-8?B?MEgrVlV2T1ptSjhhTWplRmp6dGc4NFcxcFU0TmE2NDhwN0M2L0Z2cXZxNVlE?=
 =?utf-8?B?S0VNdGc5djcwTTJpRW1tSy80NFhvZkFrYWtnM0crUUV6cDJ1RFpwbGtVdDgz?=
 =?utf-8?B?YlpRMnhSUi9sMlBDYWtLcnkxbWdPSkFXeXc4UnVlN0VPT1dpR3g2eUtGWWtP?=
 =?utf-8?B?VDNwVXZZMjExNlQ1c0hqK2R4YjhKVnJkTmhlOEZUN0FPK011Q01ITmk2WFZ5?=
 =?utf-8?B?ZTlCKzIvck9Tc2tPSnhkQ2h1UVZiUHUzMGFPaHVWT1R4cXBGYkRmQWcrTmQ2?=
 =?utf-8?B?UkpjVWQ3QnhzV1YxcDVKUjA1bG04UXNGbzFhRnhhSm1WYmpGUm9RYnR1OHR1?=
 =?utf-8?B?MEJ5T0lBRFpmY3NwcVBScDJiL0p5d2EwaFZnclYyaGtoL0VyNWgxSENTTlFL?=
 =?utf-8?B?Q1FhYkN3dTJPNVBtTkRKMWNucG9MRkJ6OGQ0N0lBV3U2eGJMa1ZRajNkLzZn?=
 =?utf-8?B?TFk1cTlnOFNOZmg3S0Zsb2RFN3JDcHpRalZCYUNjbU9QY0Z2MTRVRkZNT2tY?=
 =?utf-8?B?bHFsZk9XYzl1Zk9DOEN1MFFDRUN6cEczVWlwdUt6YlRnVjVRaHZhM3BXK05X?=
 =?utf-8?B?Qks3bHhyVVl0bVYyTHVrNTg4Ymc1MEpWWjg2Y3NhT084VytMaWluTm5PTUt3?=
 =?utf-8?B?OHRLQjlzK0owaEJOWFVKUDF5cDIrQzJJdi9scmpmNFpGYWtKSEgzamkzem50?=
 =?utf-8?B?R1cwaE5FZHJvQW1BQWQ2Y2s4N1B2WDVlMUdkcFRyM1lEOHlHSFNrM1lQdk9l?=
 =?utf-8?B?bHJ6cmtHd3dkOGtjRTZxK05pZ0xaYlFXT3VOY0dmNEI5THQyeXhZMzdNdVFV?=
 =?utf-8?B?dHA0S3JXOXo2cHNQa29oRUxJdktKcHp0MTU4TWU3U0x6VnlyRXBadU5VTXk4?=
 =?utf-8?B?ZStKRHJveWFOREhmZFA1OWVKZzUwYnNCcmxJbm4wSlMvTndxZU82VUxaT1cw?=
 =?utf-8?Q?CAhOu0h4v7NFCOtzx9?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0975fb5a-4718-481a-dcb6-08df509a225c
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:31:44.2930
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AHkuBjJ9//qXxhuO0wXDJuc8nqmtFKHt91zU77UTJcpp38C7ZAGPaKYYeWO0ndH0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB392019
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_093150_296289_7485B4ED 
X-CRM114-Status: UNSURE (   8.18  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 11:21:21 -0800, Nicolin Chen <nicolinc@nvidia.com> wrote:
> arm_smmu_setup_msis() skips the PRIQ vector by decreasing nvec, which only
> works since PRIQ_MSI_INDEX is the last index. A subsequent change will make
> the EVTQ optional for kdump, whose index is 0, so that trick won't work.
> 
> Pack the vectors of the used sources instead, and record the source of each
> vector in a new msi_map, for arm_smmu_write_msi_msg() to find the register
> set, regardless of the sources in use.
> 
> [...]

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

-- 
Jason

