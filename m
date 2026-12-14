Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D836606A680
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 06:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rj5kEUII;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nJRRLW6X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y74G3Xz7DgRoADbL3gv/AoLblylVgTF2KxoYzo7Cbdw=; b=rj5kEUIIgv0Rp7oRJX+EPdIoEZ
	xnYeDTPivTdoi1lilR1fT+IEZVD2Jb300bmT64vApOb1PyIOl2CFe4R1gX3es9c/5GMRK6NFMIl2l
	1SKxOm0Fft5dewqaggiPwYVqPJ+xTJwPenoLTcoVkB7YkUMTn9Yv+SNudeZKkQ7kvuY7uS08T9V/K
	bzRBqjDm4cbjp1ry0VH5hv2EfgMqlXq8+0MSYaC8bIMBm6zazD0CqluPQaRhKzG6LLBrWxeL6y6XE
	RCnapJ/lSvIu3uKu5yvQD6SmaMpISjbjeA3d/VQPb+TLLWg1EA2beIeMRfaNt+MbA1gzmT9uIPs/D
	PADqzV3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczcC-00000006LOh-1eU7;
	Mon, 14 Dec 2026 06:32:52 +0000
Received: from mail-westus2azlp170100005.outbound.protection.outlook.com ([2a01:111:f403:c005::5] helo=CO1PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczcA-00000006LMm-0Bb5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 06:32:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SoRgZ2wMdZY+riHsvaCICQ0CfQNocJj2uRWpDG4CoRX4fhodHhU5G09jVxehVY+hFc76jL7pbAgiTxPSQCF3SM1YtrXk2V3kscMAmGEL3JZYTrcFcrIxo6oLkXK9p6PvK8Hp+nee+KAPrlWTzhPYgH2BQNkTUBZJwAZUS0ANqILqMF7QV4dK2vqXWn5MiWE9IhMOr8jY14HBI9XeM6CjjLqLIBSnCgRk6q71nYBSG4aFzi+ToRPaFAq4AIlp98gJkmG9szidom1BeQBPTW7Y6AkEctRtvRTAQl7l13H7yD/RBjNT1T1dLLnJ0ZA22dglH9NR77Yak4ZrPLtrrzy8Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y74G3Xz7DgRoADbL3gv/AoLblylVgTF2KxoYzo7Cbdw=;
 b=wcNbkw9DGU4pPUUgkEZPfEzErRrWkSAsaxdX9zI8XxuJdjdHFBHWiRWQ5x1Q4DVdGKTgFp7yFJttmR8qESTwPaFi85supmesvzwVagVDl8E8ege3VJ0ipzOiXiaYzWuK5XLjrFDrmwckBe8ZLNot5sLJExL2ROPQwNPc5pnI5pRh+MsR9KEnjYhKB5R5N6Zx6qqGpf5wpSfHJW8yZO0X15TB9+zIB91QYTxoYXKqR0xM95VNM6PggX3duouw8i6/FIS2+DA0lHcD0B0ODNaAXsyy8lsm4DAdDBqnH6hA3kxRcswRQ8EIR2CxqoQLZUk8xQEEwvpu7ufdypS7Te8fpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y74G3Xz7DgRoADbL3gv/AoLblylVgTF2KxoYzo7Cbdw=;
 b=nJRRLW6X2EfecbHBqsd28IYMprtO3+f2iGxGHztGoSdlGJ4/uex7TXVfEeXX2mzH7HyVy8rG5+htIMCYGUFSyPZi9QbpvhSbl4NowbGJPy6+JOqPQswn8QM0ZYQaKm1qA+t35TI2nTC4dtw06wZu77fth/a7azSA60B6cOu+Edw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by LV9PR12MB9757.namprd12.prod.outlook.com
 (2603:10b6:408:2ed::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 06:32:23 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 06:32:23 +0000
Message-ID: <9699f602-a246-40d0-b188-043e17e0f89f@amd.com>
Date: Mon, 14 Dec 2026 17:32:12 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 07/18] iommufd/viommu: Keep a reference to the KVM
 file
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
 patches@lists.linux.dev, Lu Baolu <baolu.lu@linux.intel.com>,
 Jason Gunthorpe <jgg@nvidia.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-8-aneesh.kumar@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261125081121.379481-8-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P300CA0046.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:1fe::8) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|LV9PR12MB9757:EE_
X-MS-Office365-Filtering-Correlation-Id: 94bdc5d3-fc0e-4960-688a-08df59ac032f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|10067099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261021135927099003|261021121427099003|261021123027099003|261022105027099003|261022113327099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: OC4so9klZ3E4641iPALcMrF+8JzqttnZONv7ayj7w8sLa3lmT/cnSPSeNpL8M/8nZrdLIfQrvFlPEm8IUOF+lqDVVkGXVz/zW17zaubPXGElrWcu1glYfWqt+QacRqvsNK+J/QrHSJdZBTWvm7JDiBb81yhOLxJINwcCmhdrq9z8w8yiLp9VH3TC/06dgZgFoqMJNG6B8ZObTavVkg0PGKJYZcqF1SHF5mhhLPMaKglKwLb3u36ytxoAtxfntLbwlg7wQ0BVb+v3irIhg4t6oVukfkGXxROi7wz5FRtEs0r0jGiQBYiDMCTX7MBMBbovMx6SYmlZbIHetWkdfrNGfcj2gHG5AqpNBQyN380b9+1HTxKthp5/0arv+XUhWERxSc082C0u5NhChBS89xgnRBbtllhSS8UNqy2fiKSrlNvu8l9U0AQgzaFLpDvELsPT52BeRzfb2AtaGXQcWdua0jMU7F7Mw5XaGCAEp2P1I1Hly+zs2EBzG81x5L+2IsmhxIYJqzXLZYXNIRZWMBYytxI/Ws7b/MOf0/1/lsd+btuRxsAKsYZ6wZEw6djM0FDO1lOHwUY81NdujdJKVpTsf3wyb3YiDUIH+m7UXHki2CmOfXNgdC5cV/SMPT5+qW7oBDA3iH3/9dLLuRjYHhloJzLTBXIbpPiSmo0rdfp5txU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022113327099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VXFOOHltV0dheWlzSG02T1Z6T1oxWEg0WnRXU0prOGpQU0IyNyszL01ibFpW?=
 =?utf-8?B?aW4rSFVwRExiL21JR2xNaW1xMXdpNEhkV3Nra21icXRCVHZwbk94ajljWC9H?=
 =?utf-8?B?VFQzTUR6SFJIY3VtQVpXYmFkb1FUK2dyT0w2V0QwR2tVV0xwS1Z5c3VsT3or?=
 =?utf-8?B?T3gwcWRKdjlKN2JyMmNaUEk4RTdqRTNwbDl1Z0pzME5BdEkxNXYwSHArQ3pq?=
 =?utf-8?B?SC92L0F5MkYrZ1RuUGRSMVF3em0rNW9WM0w2ZUtsL3ZadGV3cVZWZDNVR1Bs?=
 =?utf-8?B?UFUwQkNUdkRVd1NMblRnclErNVJkTmVDOFh2ZDMvMVlMZklReGJJcElWSlhw?=
 =?utf-8?B?TFVGMEpLTFAxazY5amdQNW81UDRkZUxnL1U0ZkRvZXJZVGxHT1g5OG1HVG9P?=
 =?utf-8?B?d0ZvVFF1L1VvTmk1Sys1N2N6UTN0OXdOV1Rib3NJTmpaUTc4WkVJUGNqL1kr?=
 =?utf-8?B?aERHRE80NktTZFltOCtDeGw3Ti9qMlp2THdzMXFJSWExM0daTG1mdWRyRmN3?=
 =?utf-8?B?SVF6QnpjMC9oaXZNWHBzSEQ3aTVFT1NYZEtCZFZiODQ5NjVZNGtRYlN2T0tx?=
 =?utf-8?B?ZGFFWEh6cjYwTFV2eEpYZjliWUhyQjZ1SmJIVUpWaWJQbFlNaUxKMXlvNDM0?=
 =?utf-8?B?S3F0QzdLOTY0UzI5RUtYYU5Wbm1aNDlYOGg0SFY1NlRVMGVWY3o5aXhlRzJC?=
 =?utf-8?B?cmtQcVpPeXkrK1AwRzZ2YVZUMk01MnlaeElJWWhUaUNEVUt1dWhQNFhpZ1JH?=
 =?utf-8?B?VkdrZlpHK29OQTRKNytZaTJLR0FDTWUyQ25lTGRQRi9BdWk5WWx6dmVjaFhG?=
 =?utf-8?B?TElaSG5ZMXJGTi9XeGgrck14cXhyTGJ3TUd0dGtTL0d5UmIvVDlFUkh6bHVp?=
 =?utf-8?B?Z092UXVuN2F4cGJMQXVoV205VUllNW1nOFBSOUlMUzF6cTJXTjNaL1JWdjlM?=
 =?utf-8?B?VkIxVmduSFIwK3NSR0JVdmRkc3JXRzNsSWc1QlNZQWpNa0Q3R2ZyS1gxOXlP?=
 =?utf-8?B?SkhCKzhvTlYzMEVYbWhhbWxTRlBWZTJxTkN0b3dCZFF5SUQ1bUxnOTQ3UWRH?=
 =?utf-8?B?SDBIdGlRbnMzQkNoK3lGT3MxQ2FpMzFhdCs3cVRGUlVuNGdoUkNwdmxndnB5?=
 =?utf-8?B?VW1UTlFLVy9oTmNrUlNKVEpMWWtkdnhRUUZRak90b1owYStsc3l4S2FtN1hT?=
 =?utf-8?B?czViUE51YVJ5T0xQdWNsemcxN2lFNlI2Ris5MW9LNFBhSnRRLzFxajcyNkRx?=
 =?utf-8?B?YmZVYTV4R2FpWGp6ditIN2ZQL3FrTEJyWElrbVdlbjFRR0lRM0JFYkhzUlJB?=
 =?utf-8?B?cGk4QUl0UWRyb28waFZ4Ym9HMnQwVnhmQVBMc1p4dVo3K2dxUmJpSHFmRG5z?=
 =?utf-8?B?QjAyZDlwbDFPMkZWWktQanAwZm16V3pVOEpIUytlaXE1bXplOFJMVDJTOUlM?=
 =?utf-8?B?dExZVkQzUFRvRlY4SWx0cHNCRnJ6ZGI1eGtoMmlJMFhMVy9EN1cva29DTmZi?=
 =?utf-8?B?cmxJbzFiNldMMzdZRzZENUdkL2ZrbG05aUNkVTRwSEU4TTl5dGRaSFp5Zi93?=
 =?utf-8?B?YnQ5KzVldW5sVmpRWHFrcThGYzdVdmtONUxmZ1hIbnM4QTJJN1JON1FJeDU4?=
 =?utf-8?B?VisycC8rT2RuR2IrT3pqOVBYOThEendiRURSamJLZDZnWVRTdzcxdG9KcDZk?=
 =?utf-8?B?Ni9Fb3VrYmcvc0pYbExMTlV2Rk5TbFBtM3pFNmVKS0QySEdPN3VIaWhLTmNy?=
 =?utf-8?B?czRRS3FBZjhQVDN3VEUzb0ZpNnl4ZEFtYTFlamkzMmhFc0ExR0tFdU42T0ZL?=
 =?utf-8?B?WTV3NHY5NjhzZ0hseEhFK3BDaDhubVJNc3BvcXdCY2Z2K3lKbFhtWHh6eENr?=
 =?utf-8?B?MXdBN0l0ZGhQeUxhVzJXSHUxbVZQL2NKZlFueHB3c3JITk4rcDQ5SGh0SE5n?=
 =?utf-8?B?Rngza2c0TnhtdUhCZWN5YXEzeUFDYTJ5clkxYUVTbE5GaS9PdkVHTDJqSVZW?=
 =?utf-8?B?MWd2a3M0WDUySnNjUVBTenZqYU5XQktXSDBCbVBxZUVCOXFmbmFJeFF2N3VX?=
 =?utf-8?B?am5lM0tBK0RDeVFpRzFsTG1SaUR3bG9reS8yS2Jkb09FRzVVQ3dMc0IvekpP?=
 =?utf-8?B?TWw2dHJmdGRuODhXb1I3V1V6TFdGWWxydjlla0wvZm0wQ1lvbUN2NDZPNlRq?=
 =?utf-8?B?MmpaWlhwTGFMQTRXdlUwSkF1SGlJcXhKZDNNY1VtQVVGU3hhLys3blQyTEtY?=
 =?utf-8?B?dlprczV1ZkhTbFdpVmlyWnVTTXJYdmZzRlRQRHJGWS9VV0dkK21KVmg5ZTRI?=
 =?utf-8?Q?309hR9lZyoXviIyezk?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 94bdc5d3-fc0e-4960-688a-08df59ac032f
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:32:23.5201
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QlOWaKbJwEd4YgvxlqslTeWC6bfvmpAEcrwtGPLKbSC33EVtNAJd/Ec99PbSjt3AOSZcp16g7ObFLMWLYZyJHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9757
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_223250_090665_2ED46189 
X-CRM114-Status: GOOD (  25.51  )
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

On 25/11/26 19:11, Aneesh Kumar K.V (Arm) wrote:
> From: Nicolin Chen <nicolinc@nvidia.com>
> 
> The TSM vDevice operations need access to the KVM associated with the
> device's vIOMMU. Save the device's KVM file in the iommufd_viommu when the
> vIOMMU is allocated, and take a file reference so it remains valid for the
> lifetime of the vIOMMU.

The previous patch added iommufd_device::kvm_file which does not reference the kvm_file.

This patch adds another kvm_file - iommufd_viommu::kvm_file - which is initialized from the above's unreferenced iommufd_device::kvm_file.

But the new kvm_file requires referencing, why exactly? iommufd_viommu can detach from or outlive iommufd_device?
Asking because so far every user of vdev->viommu->kvm_file could use vdev->idev->kvm_file.

It seems like iommufd_device::kvm_file is just a way to pass kvm from the userspace and iommufd_viommu::kvm_file is what we need, if that is so (or not) - some explanation would be great here. Thanks,


> Release the reference when the vIOMMU is destroyed.
> 
> Reject vdevice allocation when the device's KVM association differs from
> the vIOMMU's, including when only one has a KVM association. Allow
> allocation when both associations are NULL.
> 
> Based on an original patch by
> Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>
> 
> Reviewed-by: Kevin Tian <kevin.tian@intel.com>
> Reviewed-by: Jacob Pan <jacob.pan@linux.microsoft.com>
> [nicolinc: hold kvm's users_count]
> Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
> [aneesh.kumar: Switch to use kvm_file]
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Kevin Tian <kevin.tian@intel.com>
> Cc: Joerg Roedel <joro@8bytes.org>
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: iommu@lists.linux.dev
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
> Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>   drivers/iommu/iommufd/viommu.c | 10 ++++++++++
>   include/linux/iommufd.h        |  1 +
>   2 files changed, 11 insertions(+)
> 
> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
> index f7951057a1e5..0dbd382eeb98 100644
> --- a/drivers/iommu/iommufd/viommu.c
> +++ b/drivers/iommu/iommufd/viommu.c
> @@ -1,6 +1,7 @@
>   // SPDX-License-Identifier: GPL-2.0-only
>   /* Copyright (c) 2024, NVIDIA CORPORATION & AFFILIATES
>    */
> +#include <linux/file.h>
>   #include "iommufd_private.h"
>   
>   void iommufd_viommu_destroy(struct iommufd_object *obj)
> @@ -11,6 +12,8 @@ void iommufd_viommu_destroy(struct iommufd_object *obj)
>   	if (viommu->ops && viommu->ops->destroy)
>   		viommu->ops->destroy(viommu);
>   	refcount_dec(&viommu->hwpt->common.obj.users);
> +	if (viommu->kvm_file)
> +		fput(viommu->kvm_file);
>   	xa_destroy(&viommu->vdevs);
>   }
>   
> @@ -82,6 +85,8 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	}
>   
>   	xa_init(&viommu->vdevs);
> +	if (idev->kvm_file)
> +		viommu->kvm_file = get_file(idev->kvm_file);
>   	viommu->type = cmd->type;
>   	viommu->ictx = ucmd->ictx;
>   	viommu->hwpt = hwpt_paging;
> @@ -171,6 +176,11 @@ int iommufd_vdevice_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   		goto out_put_viommu;
>   	}
>   
> +	if (idev->kvm_file != viommu->kvm_file) {
> +		rc = -EINVAL;
> +		goto out_put_idev;
> +	}
> +
>   	iommu_dev = iommufd_device_get_iommu_dev(idev);
>   	if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
>   		rc = -EINVAL;
> diff --git a/include/linux/iommufd.h b/include/linux/iommufd.h
> index b03ce0187454..c15d80f611b9 100644
> --- a/include/linux/iommufd.h
> +++ b/include/linux/iommufd.h
> @@ -103,6 +103,7 @@ struct iommufd_viommu {
>   	struct iommufd_ctx *ictx;
>   	struct iommu_device *iommu_dev;
>   	struct iommufd_hwpt_paging *hwpt;
> +	struct file *kvm_file;
>   
>   	const struct iommufd_viommu_ops *ops;
>   

-- 
Alexey


