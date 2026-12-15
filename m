Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD83606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 05:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ihFmNAUt;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RYkEgvLm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Em64/HlhwyecOsI2JwALWuDIgj7O0Q1Lvbscm6RBRYM=; b=ihFmNAUtYpz0UpUZ+P69951vSB
	ETHfkXa0USaDksQmJi7y+Xy2YJiH3fblQb9NUVb4HohYdp1TkaFVKiUHONtl//cg7G2PMlc5ovs40
	RJfpG79xfSEAl1DUHZFBzj5y8qOfd50eZgZU6dP8HL0cj59lrZTI38jA2Oh8MFy0Fov7B+ng/HrdR
	8WqOBD3mnPFAMqs5ABcX2t4raa5cV0Z/ZWDHzibMNciC6wyeKR/oCgG4VWZpDNPb0BK5VV+10fQnM
	iEKWv9axdQnTkdZruVWmp2uiAnly1l9KGZbUhHnDSG8V7A6pcpH+tO3jAZvFefC/vvGGZGL3Qa/cl
	adylCTqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKxW-00000009eeC-0Nzj;
	Tue, 15 Dec 2026 05:20:18 +0000
Received: from mail-westus3azlp170100009.outbound.protection.outlook.com ([2a01:111:f403:c107::9] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKxS-00000009edb-3ca5
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 05:20:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VJg5AwrWdKd4q4QS1apJtPmN4FqYaWp8fhTcjEGVRei9cq9tLqRihZpYzn6wzfuE40b63S3NAMHsaSwcsCPRVsmnfyKaYGMu5E3z9IDb7/iKru3RYjKAvaj92I/7/gwb31zbGW20beHg63l0NEqVT/AEsC6uU4aVU1MGxmHzvWC961duDor+S01UOV6ixnrVjwxTwUTsaGv8O2Jy3E0HBmwyQFyQVdXhKigbIOtctsrqpdwzHuJRX1BUbJbUxB2tME09aLp4Iyv07m0z+KZc7WNPC93hpAN0zUY4R9Q0O6aJkxtue+lXbNmpIQtMPx8oEeuVL0Dnm8+lUA8+I2c/Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Em64/HlhwyecOsI2JwALWuDIgj7O0Q1Lvbscm6RBRYM=;
 b=DeKna4chQPJMF5vPSZiyhAnp5SfLDEbsNVe2nrZa/TWPfS7eduBbuJSBG09635gsFvJlajSChTJUF1OArlagZIrX0OOCGN+rNcbtnV3wfgCpq1biIM3o5usK4Uvx4iukNw6HxU8idwkdjdA5kSWGDg7mHiUAHieG/9Gdhpkn553I8BCIIypJVPChsja4gtG0UMajRb4mq9ezteWyYDQUBuzFGWEc2FN/bw9g4ePDQzWI7l1TeixwoF5QUetwK2OJ2KfHGccUFkeqKnOenY2vfQmyjhv7CwdXXCUbmhxluYvXq8IBELPwengbLXZLg94829mVuCF5+Dky+y8ySuDP+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Em64/HlhwyecOsI2JwALWuDIgj7O0Q1Lvbscm6RBRYM=;
 b=RYkEgvLmz/yIJWMM+C7030+A5yod5frk7Mtgf5XlEbzGYMQoSmAIutY9qABRaBM4WiGMO35YjSX5eNxaTimMNp7GU2IumexMGWqyeOCGQ7gtpRXBJbRY64mjbfio3y5kqYG5mFZAuVb8SXksRv+AgTmFGq7+1iE7XUumPP9t2Y0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by SA6PPFB5FE90D78.namprd12.prod.outlook.com
 (2603:10b6:80f:fc04::fc7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 05:20:09 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 05:20:09 +0000
Message-ID: <47abf12a-5aab-4125-a803-91a00e48187a@amd.com>
Date: Tue, 15 Dec 2026 16:19:57 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 13/18] PCI/TSM: Add helpers to look up and reference a
 device's TSM
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
Cc: Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, Kevin Tian <kevin.tian@intel.com>,
 Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
 Nicolin Chen <nicolinc@nvidia.com>, Robin Murphy <robin.murphy@arm.com>,
 Samuel Ortiz <sameo@rivosinc.com>,
 Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
 Steven Price <steven.price@arm.com>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>,
 Thierry Reding <thierry.reding@kernel.org>,
 Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
 Xu Yilun <yilun.xu@linux.intel.com>, Ashish Kalra <ashish.kalra@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
 patches@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-14-aneesh.kumar@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261125081121.379481-14-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0025.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:202::10) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|SA6PPFB5FE90D78:EE_
X-MS-Office365-Filtering-Correlation-Id: db926650-d2e5-4d65-7b59-08df5a6b1621
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|18002099003|22082099003|10067099003|261026121527099003|261009223027099003|261102130727099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261022075727099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: JIfsi1XHNUtfrTEN61InXV1yT1Bw6Eg7q9+QnfMWnNR8Yx/Qryyw4czp49KkEO+TX359pvY2knIlB13ZfUMtM2TWr+svu19L1JMNh/hEF8X7lbV9Bf7LGL4pL27OSwpTGomx8rzhXO1qVocBebijBgL5yFhiEYEty4Zm3Ioold9PMeZe4BAjFGcxDIM5pdSXU7icSfWUAGb1B9S1CXz9EWCzqXQyg9P1sfy3T+deR+7lDw2c53IaT4SqRJv0WWm/H6WzWJC8eYAoNtIVUSmpLX2Oqf6ial83a7S8X2FaSc5TL6Lfr8oB9T8UEYMwIE9Ez16F2G54GFa/mtbiI7QqZ0PFhIjxesMaDHFw+C2TMjzoQUrY2FYc/4Berr9OFbB0G0dWkhUe+1MvFY+dYYbQAdfjNipx+eq14dQy47aCdrHDIWz26omSOSTwfq1sDZ9krOpUQv1yNukSKBRHOYydz/rgf8qxQaCWBfPOj6DJqoFEuPXdHFGJ71dD2rkHxHfHPjicI0Xsr9oFdq1o07bZrGonB4xb1IveBswAk10fXwFjDLkWUU81ThamVvAgg8rA5MsN/pZvJIt09fGX9Pg/jpp6RJ6CAKTdlIBKd2D80XNxwT/P7Op/PUEDU/XZIt6XWc/YxymvbxQn5k5JODu96QX2YieQt4zZoN0KF8Se3FE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(18002099003)(22082099003)(10067099003)(261026121527099003)(261009223027099003)(261102130727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261022075727099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K0JGbE9ub3EzZStpUHZGSDdXdDV1anpoYTJYaVBKVDNPR1J2bnV0SSt6Z1h1?=
 =?utf-8?B?Ui9kVkc3U3J4dktrWHdMb1c5aU5jY3RqVVNQOGRubkdPTGZtSWRreWxnQTdv?=
 =?utf-8?B?TXcyT2UvYmliY3JqQ0l0UEY2cVFqcTB6MnIrU0dkeldSeUtLTE81MlZ3Z0Uz?=
 =?utf-8?B?aCtOeUxJdDhaVE1TYkdER1lRSU1jYmFTUWpCbEhiWnpkQ0tOTDJ0K0Jla3Jz?=
 =?utf-8?B?QjBjMFFOR281dWUzKzhTTllNamRWU3NMa2RCK0RXcGNCNTJVMWpLa1N1cXR2?=
 =?utf-8?B?NG1WS0JtTmdNb3ZGV2hYc1k2Sk02TlhxQWFreDU5SFYrTWpkWWRXZXNabWhx?=
 =?utf-8?B?cDA2MFQ0S2svMGhGS2F2Y3JER3NNaXU0ZlYvakpIWkMwOUM5LzFLTW9xY2Nv?=
 =?utf-8?B?d2txdC9WMmo1a2tqTWg0dDl6M3N6MkN3bFU3TUNUd2tHZTZKMXhPOHQyK2Q2?=
 =?utf-8?B?d3QxS0pFVEo3ZkVZMnZOSHQ4bFJuQzVMU1dHeG5ZK09KdVRIaHB6dTVXajVr?=
 =?utf-8?B?VnVxYWN4bUtHbVJyc3VIbU8ycmdLanE4OTVxUFltYzI5ZkYzVGpPckhLWDNq?=
 =?utf-8?B?REdKdnNrbDRmWnkzNVh0ZlBrZjdLZGpGMDVsMTNmb09nRXZhMUpjeGs4SHlI?=
 =?utf-8?B?SXVxTGVVbEo4UkE5VXpvZ216c0pnMHYrSFBnWUk1MlJMOG95WFFtUUVGQytV?=
 =?utf-8?B?MEJvVld3MEdyUFJESGx0c2ErOHpnU1d5aWRzUzRLd3o2ckk4cHc3RjBBNGFy?=
 =?utf-8?B?a0xSS3Q4NCtJZ3cyalE4RTI2MEYyK3VsVXdwS3MxYUw3bVNRWGtFMEo2Z3VH?=
 =?utf-8?B?V1Y5Qmpvcys4bGs2R0VxVWY1VkxicVE2NkVSTm9FWE1pbzNhaEhWY2Z2M1Rm?=
 =?utf-8?B?RURsTE1EZkZ1dVg3Z2ZGZStsdy9BcnB5SGtxVHA3UDFSelRQdjJucUx4OHRp?=
 =?utf-8?B?U0t1akN4R1ZUb0RVNTkwanNoMHZrOXViNzZrdEZneW5Fc2Y3YzV2dkNpSmpz?=
 =?utf-8?B?Qlo5REx6SmVrRUk1NnBUbmIwQW1ETUpoamNiMElGSEpNMW5jNHl4bjdPNno2?=
 =?utf-8?B?NGo3Z29BN0lQUTZoV29CRk5iR0l1QUY4Qjlza2EwVjlJdWgxUUxMdVVPN0M1?=
 =?utf-8?B?S2xRWkxPRXBnNUovZnpuRHhFV0lvV1ZzWmZxTjg3YSs0M3NxQVp0Si9sNkh6?=
 =?utf-8?B?YXdMZnJ3ZVVEMUtlRVhFYVZKQ3BudG5LZUNvZ3FHNVlRSTRoS2pWTVMwWDh4?=
 =?utf-8?B?RXFFcFc0ajNuWHdoczBaYXZ4aVFjRnF4UElFZlBzT2ZhYnJFS3hHYVJJVEZE?=
 =?utf-8?B?K2lWa0l2dTU5Y0hyWG1DOGc5akZjMnVBK2dWSGpmMjdVcGFvcGZENlZMSTJR?=
 =?utf-8?B?aGVQSFNPYzB1cXRacHp3R1NJaDZWV2xkeG9ZODJqYk5iWjVIaDlHaEt2MEVD?=
 =?utf-8?B?cFZMcWdhVTRTYWtGUmFaRXY2UnQxNTdSSnEyampZU3ZJRHRIT3hTZDVzaDVy?=
 =?utf-8?B?cEdLYUVPSmVUVGtpWWFVM2ltaWEyTDN2cTU3VE8wM3MxZlVEQnJPbHBOWnlw?=
 =?utf-8?B?ajUvUXRWK2pnZjN1UkxyMkpmb0RSS1FKbys2ZzJHK0pHd00xd2tvcVBFR0o5?=
 =?utf-8?B?aXM1TFNQSkQwalVhTy9vZTRsNjJNVW0vTUYxWndBNnVtRjJ5THV2WVBUemI5?=
 =?utf-8?B?WG1sMVdwU3BSYWVnS2N2R1dXcmZkdEhabGsyOHNMMTYxWXluZkdjaFZvcFcx?=
 =?utf-8?B?bVFYanpJWjF5cUdZVk1oVUZ5NUdBdlVjbHd0cmJWUkNtVHpSVDB3cnlWN1dT?=
 =?utf-8?B?L1pPQlNYSVRyb2JXNG9vZU1OVXMzaVdjZTZqR3dISXg3YWtTSlZXblZKc0xD?=
 =?utf-8?B?SmdiYVl2YzgrZXlMVHRUejhVbERhemlqZWpPQmZ6OG1PQit3Z0ZJWmxTbmYv?=
 =?utf-8?B?UklSNGxiRHpRdjFlSHpqdFNkT1BtNHIwSGJ5aHZVcXYrR1RMUUp0ZnY3QzhN?=
 =?utf-8?B?N1dXRTg4NnlIUjRtSm51d0dhMUt1NGNMMnY0a3YyNjBlVmd6WmZza1V4elFP?=
 =?utf-8?B?eVZ5VUVzTWRrMEZoMTRsZy80bUhFaThnZjJucHpNOUw0ZGFCb042OXh2VTMx?=
 =?utf-8?B?QSt1dTlGMFZDckR3MjViM1lRZGRpdVB0QXRKT3dXZG1XZXBnempkckxmaWlQ?=
 =?utf-8?B?R3hkbWdrYStLU2pXWXlTYVkvNWMwWjVjUjd6STRjTzJ0OHdpSjFwZGY4UmxW?=
 =?utf-8?B?bjB6bk9Zb3pONk51dG56Wkh6eWdyV3pHeFdzY3dVMEo0US9RVWVpd0xESU9j?=
 =?utf-8?B?dTZ5VCtGK3JRaXVGTUg4azJJQ01ldXZYU2RCSkRDWTh6c3MydzV3Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db926650-d2e5-4d65-7b59-08df5a6b1621
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 05:20:09.0801
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YjwqUf0Y7EhTzV45QGYx/6gffEu6Jp6ZTJKZu6Um8l7kVkgEHuFnZC91CNPOoxUV/oJgLmK3vVovjroPf/5YQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PPFB5FE90D78
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_212015_002195_694BB98D 
X-CRM114-Status: GOOD (  30.51  )
X-Spam-Score: -3.7 (---)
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25/11/26 19:11, Aneesh Kumar K.V (Arm) wrote:
> Add tsm_get_device() to find and reference the TSM attached to a device,
> using pci_tsm_get_device() for PCI devices. Resolve the PCI association
> under pci_tsm_rwsem and acquire TSM device and backend module
> references. Return NULL when no TSM is attached and an error if the
> module cannot be pinned.
> 
> Add tsm_put_device() to release the device reference before the module
> reference, since the final device put may call into the backend module.
> 
> Set the AMD SEV TSM operations owner to THIS_MODULE so lookup pins the
> module implementing its callbacks.
> 
> Following patch lets IOMMUFD use vIOMMU operations implemented by the
> selected device's TSM. vIOMMU allocation must look up that TSM to find
> its operations. The vIOMMU keeps the TSM device and module references
> until it is destroyed, so the TSM allocation cannot be freed and its
> callback code cannot be unloaded while the vIOMMU can still call it.
Out of curiosity - is a real bug seen on ARM or general improvement?

At the moment in my tree as long as IOMMUFD holds KVM - tsm_unregister() won't be called (unless QEMU does KVM-device-add after IOMMUFD-bind-to-VFIO) so in practice this new referencing does not help anything.

> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>   drivers/crypto/ccp/sev-dev-tsm.c |  1 +
>   drivers/pci/tsm.c                | 19 +++++++++++++++++++
>   drivers/virt/coco/tsm-core.c     | 32 ++++++++++++++++++++++++++++++++
>   include/linux/pci-tsm.h          | 10 ++++++++++
>   include/linux/tsm.h              | 19 +++++++++++++++++++
>   5 files changed, 81 insertions(+)
> 
> diff --git a/drivers/crypto/ccp/sev-dev-tsm.c b/drivers/crypto/ccp/sev-dev-tsm.c
> index 46f2539d2d5a..45f2995c3e4d 100644
> --- a/drivers/crypto/ccp/sev-dev-tsm.c
> +++ b/drivers/crypto/ccp/sev-dev-tsm.c
> @@ -340,6 +340,7 @@ static void dsm_disconnect(struct pci_dev *pdev)
>   }
>   
>   static struct pci_tsm_ops sev_tsm_ops = {
> +	.owner = THIS_MODULE,
>   	.probe = dsm_probe,
>   	.remove = dsm_remove,
>   	.connect = dsm_connect,
> diff --git a/drivers/pci/tsm.c b/drivers/pci/tsm.c
> index ddff81554372..88e88fc9aec6 100644
> --- a/drivers/pci/tsm.c
> +++ b/drivers/pci/tsm.c
> @@ -9,6 +9,7 @@
>   #define dev_fmt(fmt) "PCI/TSM: " fmt
>   
>   #include <linux/bitfield.h>
> +#include <linux/module.h>
>   #include <linux/pci.h>
>   #include <linux/pci-doe.h>
>   #include <linux/pci-tsm.h>
> @@ -35,6 +36,24 @@ static const struct pci_tsm_ops *to_pci_tsm_ops(struct pci_tsm *tsm)
>   	return tsm->tsm_dev->pci_ops;
>   }
>   
> +struct tsm_dev *pci_tsm_get_device(struct pci_dev *pdev)
> +{
> +	const struct pci_tsm_ops *ops;
> +	struct tsm_dev *tsm_dev;
> +
> +	guard(rwsem_read)(&pci_tsm_rwsem);
> +	if (!pdev->tsm)
> +		return NULL;
> +
> +	tsm_dev = pdev->tsm->tsm_dev;
> +	ops = tsm_dev->pci_ops;
> +	if (!try_module_get(ops->owner))
> +		return ERR_PTR(-ENODEV);
> +	get_device(&tsm_dev->dev);

18/18 ditches most of it, looks like some of this patch can be just dropped, pretty much? Thanks,


> +	return tsm_dev;
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_get_device);
> +
>   static inline bool is_dsm(struct pci_dev *pdev)
>   {
>   	return pdev->tsm && pdev->tsm->dsm_dev == pdev;
> diff --git a/drivers/virt/coco/tsm-core.c b/drivers/virt/coco/tsm-core.c
> index bf09bb4546de..4f735c628ec3 100644
> --- a/drivers/virt/coco/tsm-core.c
> +++ b/drivers/virt/coco/tsm-core.c
> @@ -16,6 +16,38 @@ static const struct class tsm_class = {
>   };
>   static DEFINE_IDA(tsm_ida);
>   
> +/**
> + * tsm_get_device() - Pin the TSM attached to a device
> + * @dev: device whose TSM is to be pinned
> + *
> + * A successful lookup takes a TSM device reference and pins the backend
> + * module. Release both with tsm_put_device(). The TSM must remain registered
> + * while the module is pinned.
> + * Return: NULL if no TSM is attached, an error if the module
> + * cannot be pinned, or the TSM device associated with the pinned backend.
> + */
> +struct tsm_dev *tsm_get_device(struct device *dev)
> +{
> +	if (!dev_is_pci(dev))
> +		return NULL;
> +
> +	return pci_tsm_get_device(to_pci_dev(dev));
> +}
> +EXPORT_SYMBOL_GPL(tsm_get_device);
> +
> +void tsm_put_device(struct tsm_dev *tsm_dev)
> +{
> +	struct module *owner;
> +
> +	if (!tsm_dev)
> +		return;
> +
> +	owner = tsm_dev->pci_ops->owner;
> +	put_device(&tsm_dev->dev);
> +	module_put(owner);
> +}
> +EXPORT_SYMBOL_GPL(tsm_put_device);
> +
>   static int match_id(struct device *dev, const void *data)
>   {
>   	struct tsm_dev *tsm_dev = container_of(dev, struct tsm_dev, dev);
> diff --git a/include/linux/pci-tsm.h b/include/linux/pci-tsm.h
> index e6fe099f2cc9..6e31faa2c36c 100644
> --- a/include/linux/pci-tsm.h
> +++ b/include/linux/pci-tsm.h
> @@ -4,6 +4,7 @@
>   #include <linux/mutex.h>
>   #include <linux/pci.h>
>   
> +struct module;
>   struct pci_tsm;
>   struct tsm_dev;
>   
> @@ -15,12 +16,15 @@ struct tsm_dev;
>    * @devsec_ops: Lock, unlock, and interrogate the security state of the
>    *		function via the platform TSM (typically virtual function
>    *		operations).
> + * @owner: Module implementing the PCI TSM operations
>    *
>    * This operations are mutually exclusive either a tsm_dev instance
>    * manages physical link properties or it manages function security
>    * states like TDISP lock/unlock.
>    */
>   struct pci_tsm_ops {
> +	struct module *owner;
> +
>   	/*
>   	 * struct pci_tsm_link_ops - Manage physical link and the TSM/DSM session
>   	 * @probe: establish context with the TSM (allocate / wrap 'struct
> @@ -143,6 +147,7 @@ int pci_tsm_doe_transfer(struct pci_dev *pdev, u8 type, const void *req,
>   			 size_t req_sz, void *resp, size_t resp_sz);
>   int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev);
>   void pci_tsm_context_put(struct pci_dev *pdev);
> +struct tsm_dev *pci_tsm_get_device(struct pci_dev *pdev);
>   #else
>   static inline int pci_tsm_register(struct tsm_dev *tsm_dev)
>   {
> @@ -152,6 +157,11 @@ static inline void pci_tsm_unregister(struct tsm_dev *tsm_dev)
>   {
>   }
>   
> +static inline struct tsm_dev *pci_tsm_get_device(struct pci_dev *pdev)
> +{
> +	return NULL;
> +}
> +
>   static inline int
>   pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
>   {
> diff --git a/include/linux/tsm.h b/include/linux/tsm.h
> index 19dedf971f14..dc03b2e38eaf 100644
> --- a/include/linux/tsm.h
> +++ b/include/linux/tsm.h
> @@ -124,4 +124,23 @@ int tsm_report_unregister(const struct tsm_report_ops *ops);
>   struct tsm_dev *tsm_register(struct device *parent, struct pci_tsm_ops *ops);
>   void tsm_unregister(struct tsm_dev *tsm_dev);
>   struct tsm_dev *find_tsm_dev(int id);
> +
> +#ifdef CONFIG_TSM
> +struct tsm_dev *tsm_get_device(struct device *dev);
> +void tsm_put_device(struct tsm_dev *tsm_dev);
> +#else
> +static inline struct tsm_dev *tsm_get_device(struct device *dev)
> +{
> +	return NULL;
> +}
> +
> +static inline void tsm_put_device(struct tsm_dev *tsm_dev)
> +{
> +}
> +#endif
> +
> +DEFINE_FREE(tsm_put_device, struct tsm_dev *,
> +	if (!IS_ERR_OR_NULL(_T))
> +		tsm_put_device(_T))
> +
>   #endif /* __TSM_H */

-- 
Alexey


