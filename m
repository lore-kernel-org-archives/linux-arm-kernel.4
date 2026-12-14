Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47EC606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 03:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lr/lafq4;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NRm7dxUc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=an7tKqLxb8YhTeAa+ZWp3fg0A5GmQay4lBJnywwEzS8=; b=lr/lafq4jAUOg6aLEj6FSVjqBp
	T1A6ZuX2vHYc/nYwSbMrphp+1ppkDqBjZUyqTmgV2AqzVcQYQclxzYgttKNvMU2LAAaKC6PVdhJX9
	H799TWiY5b5LP6I4LPgnVy406DH1BAWtBoMFzQ0++hMbnjcKj1XU+91CnAuXyQcjuK4ecI5dvc3ib
	jhfWtj9O3hGnh4feBr7rDbaF32rKLREPHg4Wr9oSJQ/YWXf+OPrQKz98JSWvoUyv1SZ8lHL7TEYsM
	dDdwb8xwM9/vEOE4RDF2GQ77GlJ+ZcLNAlUEtrh2K3zLK6PAfxTJIGnyjgOZSEGzg2tZVCCjP8ies
	mgV6oXpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwvv-000000068EV-1pgZ;
	Mon, 14 Dec 2026 03:41:03 +0000
Received: from mail-westus3azlp170100009.outbound.protection.outlook.com ([2a01:111:f403:c107::9] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwvr-000000068De-39kh
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 03:41:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MDXC7gG0qBFjs7AqdNnO860zqaGDcGTthJJubFsgALgI11KLQct2qRAKGnPGn/EWdfkOb3vwu2XKqiiRBKsbgqMMCxW7eCT44eMShuHc8Xsg5n1v8epfJMAzsbkW9pLpMfEJkAOuC3KlT7DNYGGZ8lLPMKlwtiDLk8An9WpI3coDXnD+Ts9M1Kuu6+1QvkuE8aSz3D9El4FF5o+SnZ4Qpz0/tar2xPyO7kEZG+ENxkgdrUl97qoy2r8lsL3P0oj/KsLWWZtMH7WIcV/J+O3D9GG1YaSFnAukYgnLEELG5crL4N2erOXKyaqjY3G+fSm/6uyANlAMK6Kxl/1PTwhiBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=an7tKqLxb8YhTeAa+ZWp3fg0A5GmQay4lBJnywwEzS8=;
 b=BvmvEBCi9mknQTbwCAwIawRcSGew1D7WauNVLQGcJdyQ+qxDkYtMqJhuA1im17/v9gQ322EynvWFrxj6bi7FGOU1xxG3h3UpPJ96D82PGhyU/uVwCggZgxC7LynnM7U/FSVdwjxEL7zPRaaW8PfLwzVnHiFcYFuxZHXuRnc3CojUfKrEmOZTanUt0u9fnO5j+NUP3lTLltcqhgSUXJv4BZ7Y5kK5tYyikBHCxAUUszBaeDMFWfzaa0muQlsQbujCJWQCtY9XrFbmE4ScNp4hfKbs4/C2v1s8IR5vQ0lzkCP+B0gQNEewQQbUi+hzcviVXatwHsbLNHs+5wD4NSk1VQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=an7tKqLxb8YhTeAa+ZWp3fg0A5GmQay4lBJnywwEzS8=;
 b=NRm7dxUcK4Sq6JGyJQEIaXE2xfKTg8seNsL9aTVCWD7TmkBLUY+gPGK3E2T+lVh/elOgQ3Dos+h1VWBrnevZRKQMbz4AigqP8jHsl+i8ru7WTN9zWL2f7Ms2nevGFHSvlY9uN2xrDnmalGsn7ns7u25nUoOVXh9iILAVagIFpBM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by CH2PR12MB4200.namprd12.prod.outlook.com
 (2603:10b6:610:ac::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 14 Dec
 2026 03:40:53 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 03:40:52 +0000
Message-ID: <4f96dcc7-b1d1-4234-bad3-d39ef7e3936b@amd.com>
Date: Mon, 14 Dec 2026 14:40:40 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 03/18] virt: coco: tsm: Remove the device from lookup
 before PCI teardown
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Xu Yilun <yilun.xu@linux.intel.com>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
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
 Ashish Kalra <ashish.kalra@amd.com>, Herbert Xu
 <herbert@gondor.apana.org.au>, Jonathan Cameron
 <jonathan.cameron@huawei.com>, Tom Lendacky <thomas.lendacky@amd.com>,
 kvm@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-pci@vger.kernel.org,
 linux-tegra@vger.kernel.org, patches@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-4-aneesh.kumar@kernel.org>
 <awztUJSERsGu9P9M@yilunxu-OptiPlex-7050> <yq5a7bhr50j8.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5a7bhr50j8.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0192.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:249::18) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|CH2PR12MB4200:EE_
X-MS-Office365-Filtering-Correlation-Id: a12e326e-a84f-4554-b929-08df59940d79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|11063799006|261021121427099003|261021123027099003|261009223027099003|261022105027099003|18002099003|22082099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6+glEnCzC5fiX/es47Wdg3wUROSNhsLobbpM+V7TkbFPYyJ13WB18qpK23DN1eHMsq6VxyadeLs3Rm828c2PZ4xrSk/irFeFmDnWYpMZhAQk3KqjLmXe+ZVqyyyPJZ0IrHtjVj896z6g035iF5z3/QFJfPov58LTYoKDiHZ9CetyBho/RTkUp3Xp7id9MeOvDNq10Xnv7Tx+A6m0wzQ/vvJ5dGbpyOY1FgxkK095titvofxWuXQZbf4o6+9sY6xkGz3fPgpydONtDzSHtCKSUBBY1jH7PeIiW6PGOmlkm5rwF/hx4Ja0jrcsWbcdMdN4oUb5QxQ/yqcZZWVHSnrnoJ2YI57WHNQfAUQ4WWW9QnqsehQ57g31kaCHzcgrsk5EvO9rQ3gP3rpgLN6kfMb631Zcb3+3s281RItCXc5AsdxvjZCYMelQeHL9KFeCxyEb2vMGXvyFxCNLDJfhTlb8BmEhXLXnVk7jKTngtnl1BwY1w1Xorsw/2fWICx9GTGaqHBYnowx2KszA2i0YXtrRrgcPgw9lNDcXJpDkDH+eM3dl7Z4fMqC8ZwP1GKCQuY8IfD3pbAzNzffcfDas8YfXlW+gHKsppqVuxHNgS5HVmqKX9I/U3aIxq5lScrgqukF+o4puX/26YnU/TM+arc6KvsY+URm/gK3J03vD7d1GvVw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(18002099003)(22082099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MGpzN3VnOTRiTmJZRk9HWjJJYVFLU3pzSEo2OHlqdml5eFdhUWpFR1R0RmJw?=
 =?utf-8?B?cjA5cnN0SVl1bVNJYzgyWWV4TnhmcUVNb0ZtZFgxeTVyQzBpSG84bTllcnhE?=
 =?utf-8?B?ZWtaTHl3WGNMdUpUSEpEc0ZLZGprZ3hKK2lBK0ZNQmVTY043aUhZWVp3NFg2?=
 =?utf-8?B?bFRqOEtOeGVtblBjNk9LNFFxcUI5M2JHTTd6THpnckVPeFdXeTYvMUFuZTJa?=
 =?utf-8?B?OFVnRldldVB6L3VMYmJtM3dpQi9LOXgrdXlRclk1U0FzRjN6Tms1UkxzYXBG?=
 =?utf-8?B?VFg4MDJmSmR3eXRuWkF0VlkyRUtnQUxvZ1Z4Y2p2RXMxK0dLZ1ZjSUxSS0ZR?=
 =?utf-8?B?SVdiUjlieXJGbjRmZmxPeElJSnY5MWtqRVlyRnQrWkRpa091MlprRlQrRUVo?=
 =?utf-8?B?ZVhkY0UxNkxHQ3o4UDgvbmpiaXFxekhyZFNVc3VOZUR2c0syeVRmT1RGZUww?=
 =?utf-8?B?SHJUS2QwaTNUOThMbzU1OGxlRCt1eU9neGl5eThqNEZIWi93TjdSVlhDT2x6?=
 =?utf-8?B?WFU1Qm9rbXVHQ0NLbEJOVi9FeXhFZDl6bW9nbklQVXMzYWtvcmJuOWZrK3o4?=
 =?utf-8?B?V1ZWZlFsMERSbTZKcC91aVZtRGx6ck4zUCtFMUdPVmlSVi9vOTJ1ZnBEWm1a?=
 =?utf-8?B?d3NRSjh1K3ZvVWY0MEFIRzNWdmxOR29ickRKUmZockJveFc4NmlhMURodmcz?=
 =?utf-8?B?UDVhdmluOEw1V3RYRUhhV05hNFpwOS9VUTg1ZzdlSURiOHcxYksyTk1uVnda?=
 =?utf-8?B?TGdCVmJsMVduQXEwYzZCeFd5cktTczhncFRTRDhadTFyTldDcWtUUDNqUFhY?=
 =?utf-8?B?Nys2OUtzZHZrSzUwajQwbFUyRDhlb09LWmdqQVY4RXR3bC9ZOHdsQWNjUmFn?=
 =?utf-8?B?blBOYzVyd2V0QlJocyt2S2t1eTBGNmVRbjgrRE9tSjNaKytTOERBWnBFMzZQ?=
 =?utf-8?B?djVxd1VFOHFQRy9wNnhLdkFkNEttYW5qMG9ZQUxKVjNDaHFWb2ZvKzJvNERE?=
 =?utf-8?B?ajRsWm9HMnhkdzc3cTAxbTZCZWZOZkgvZFhhbWlrY05VZGRWdkVNL1ZDK3pF?=
 =?utf-8?B?N3lJQXJxYUJnays0YmtxWituOU1TM0N4Mk11WWpSWFhLK3ZuL2RPaURHV3VG?=
 =?utf-8?B?MkRwY2dTZHlycWVQTmRydmtMTm5mZUdsVmhxV2FFa2NmWkJ0UTlnN0RZa1pa?=
 =?utf-8?B?SVFMVWxLeGxuR3FzYkI5eWRZRnpSZHVteU9hU2RWZTgwMWVGaUFsVE5jbURu?=
 =?utf-8?B?YndjaUsvY1ArRjVZQ2xabk5qc2d1SVF5MHl4Y1c2S0gvWlU2S1kzMkRHazkr?=
 =?utf-8?B?bm4yamhHM3lqU1p6alNjQUhpOFl5ODJvSTlaUWdtb2VhdkJXUTF3elVpdTdh?=
 =?utf-8?B?aHFJc3FLZ2V4eHBxRjhoSStzQ29HWlJiQjBnb0NES2Yxak1COVlYUWJEM2N3?=
 =?utf-8?B?Yld5YW5iU2xBZDl0b28xZlZDQWllOFRzMHZySVFVdUhjU3RYNExsLzhmRWQy?=
 =?utf-8?B?SStGMkhPZitiZWkzUldudTVXREJyNkxIUUZiNGdMYngzYmtLQ0ptQmdmYVIy?=
 =?utf-8?B?OXlSeGNoMUFnRUJ1VXJYY1g2YW82SHFCZW1XWE5IazhMc2FtZlR0YW9PWHpT?=
 =?utf-8?B?V092OFBBVGtJS3hHQmhQc1lXMTFITDdwTFV5OTBmcVRobmFhVStyelRDaTJo?=
 =?utf-8?B?bmxkbVJTa3RnanV0SFdLNlFGajdRQWg2Szl2amQvMWhhcnZXZk9Ld1FNa05W?=
 =?utf-8?B?bm9aQTViZWYyUG1nbEhCWUF4TnRrTS8vQ1c2UTZJK2lXOG9ZeGpPU1NSQVZ2?=
 =?utf-8?B?SU84cEljd3pqcklRaUlURlpOQVFvL1NrTnBnUnRhcjQvQit0KzVlMFh4OEYw?=
 =?utf-8?B?V2dGMndMV25HUWROeGpCRVJHakF1VXAvSEJINStCRUNOcWNoR1dpdGs3alNY?=
 =?utf-8?B?dkdmbUl4L2ZKeVBFRGVNUzFteXJ3YWh1bGpBc3B4TFBMRnlCZXp3OXNoMmkx?=
 =?utf-8?B?WWE3ZTBlNmtzQzlRQ1JRenYxYldicWxOaEVWV05NU3RqZkt2bUQxMS9vZS90?=
 =?utf-8?B?VVpyNWlqVzRURTVYTS9aN0l6WHNnRUlKUWxqSHUrdHNlZ3FXNVd3VUxlM3NG?=
 =?utf-8?B?bXRoZkpkNmw5U1p2Vm5RaFBwd0g0MThHcmtwaHRiRzA2NDRPbDJYazQ2RE1R?=
 =?utf-8?B?Z2hTOWRIcFBtdS8zZ2R1TWdkRVhqaDU3R1RXSWpwQ3FqaTFuU3hxc09XVVVo?=
 =?utf-8?B?SUZxT0xtNC9haVVQb1RVMG5Xakx1S1dPWkxnZ25sRWpQM3ZEN1VJaThjakRr?=
 =?utf-8?Q?/WQZK8j2BWD5m2VOAu?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a12e326e-a84f-4554-b929-08df59940d79
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 03:40:52.7123
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2oj0oFHiBiBw36qOIGiLEldIJXuRUSM1MhVX5GxGCEgtK/LVgCNBv0YC7kU2g+N1jL7JZzEa4mYmc6IoktuP2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4200
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_194059_821882_47B14115 
X-CRM114-Status: GOOD (  15.27  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2/12/26 23:28, Aneesh Kumar K.V wrote:
> Xu Yilun <yilun.xu@linux.intel.com> writes:
> 
>> On Wed, Nov 25, 2026 at 01:41:06PM +0530, Aneesh Kumar K.V (Arm) wrote:
>>> PCI connect looks up a TSM by ID under pci_tsm_rwsem. Previously,
>>> pci_tsm_unregister() released that lock after tearing down PCI state
>>> while the TSM was still in the class lookup. A racing connect could then
>>> attach a new PCI context that the teardown would never see.
>>>
>>> Remove the device from the class lookup before pci_tsm_unregister() that
>>> destroy their contexts. Drop the device reference only after PCI
>>> teardown completes.
>>>
>>> Reviewed-by: Kevin Tian <kevin.tian@intel.com>
>>> Cc: Alexey Kardashevskiy <aik@amd.com>
>>> Cc: Jason Gunthorpe <jgg@ziepe.ca>
>>> Cc: Lukas Wunner <lukas@wunner.de>
>>> Cc: linux-coco@lists.linux.dev
>>> Fixes: 3225f52cde56 ("PCI/TSM: Establish Secure Sessions and Link Encryption")
>>> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>>> ---
>>>   drivers/virt/coco/tsm-core.c | 20 +++++++++++++-------
>>>   1 file changed, 13 insertions(+), 7 deletions(-)
>>>
>>> diff --git a/drivers/virt/coco/tsm-core.c b/drivers/virt/coco/tsm-core.c
>>> index 3e45b58183e2..863e2f5bb166 100644
>>> --- a/drivers/virt/coco/tsm-core.c
>>> +++ b/drivers/virt/coco/tsm-core.c
>>> @@ -56,8 +56,8 @@ static struct tsm_dev *alloc_tsm_dev(struct device *parent)
>>>   	return no_free_ptr(tsm_dev);
>>>   }
>>>   
>>> -static struct tsm_dev *tsm_register_pci_or_reset(struct tsm_dev *tsm_dev,
>>> -						 struct pci_tsm_ops *pci_ops)
>>> +static int tsm_register_pci_or_reset(struct tsm_dev *tsm_dev,
>>> +				     struct pci_tsm_ops *pci_ops)
>>>   {
>>>   	int rc;
>>>   
>>> @@ -66,13 +66,12 @@ static struct tsm_dev *tsm_register_pci_or_reset(struct tsm_dev *tsm_dev,
>>>   	if (rc) {
>>>   		dev_err(tsm_dev->dev.parent,
>>>   			"PCI/TSM registration failure: %d\n", rc);
>>> -		device_unregister(&tsm_dev->dev);
>>> -		return ERR_PTR(rc);
>>> +		return rc;
>>>   	}
>>>   
>>>   	/* Notify TSM userspace that PCI/TSM operations are now possible */
>>>   	kobject_uevent(&tsm_dev->dev.kobj, KOBJ_CHANGE);
>>> -	return tsm_dev;
>>> +	return 0;
>>>   }
>>>   
>>>   struct tsm_dev *tsm_register(struct device *parent, struct pci_tsm_ops *pci_ops)
>>> @@ -96,14 +95,21 @@ struct tsm_dev *tsm_register(struct device *parent, struct pci_tsm_ops *pci_ops)
>>>   	if (rc)
>>>   		return ERR_PTR(rc);
>>>   
>>> -	return tsm_register_pci_or_reset(no_free_ptr(tsm_dev), pci_ops);
>>> +	rc = tsm_register_pci_or_reset(tsm_dev, pci_ops);
>>> +	if (rc) {
>>> +		device_del(dev);
>>> +		return ERR_PTR(rc);
>>> +	}
>>> +	return no_free_ptr(tsm_dev);
>>
>> These changes don't make functional difference, it is just trying to
>> use the same function calls as the tsm_unregister(). I still don't
>> think they are needed:
>>
> 
> OK, I will move the tsm_register() changes to the next patch.

I'd merge this and the next one. Thanks,


> 
> -aneesh

-- 
Alexey


