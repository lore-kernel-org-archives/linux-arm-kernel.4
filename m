Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D44B606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 23:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=InZP3xqO;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LGXfh1Le
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Bhr7mz8nJ+fvSTI32k3c7HxRZ4YH9JmMLD6ytGpMbXo=; b=InZP3xqOsplrSOv2AGLGSvpK6Z
	150YJ4S7JhsHJUFnXKcz2/bGgSu/4MCV9GOmVyM+Qlu6elfO7axKu9feGsCFHmhmcpkPuXtoQ+smV
	LGBrrz9vowPLfWwmwxOTcGhgrqUDBQWIBaP2spFjSMxb5aJDk0T9dt17MjvTqTLXZoxEJlYxKnPvx
	dScAnfmV/OcRWTD/If96zPiYbgSgEd+TR6FbTsQMQwG1EY1Eau6EQmni5pSpVRSOuT69YzsDKyP9Q
	l61V1E7kpC6ik1YcDyQ/AfwLMva7uDDReNTiYChJBpBeOQHJGQBsw5qAy+nEbdhYxfWvqYlcwVhXr
	E25+iQ5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9r3-00000002AkI-2Re5;
	Fri, 11 Dec 2026 23:16:45 +0000
Received: from mail-eastusazon11011021.outbound.protection.outlook.com ([52.101.52.21] helo=BL2PR02CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9r0-00000002AjY-1Mjj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 23:16:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a3gmaF57R91xLxPEPbnWSpRV2Vis++LUVlGug6L5rMbFafQc8VGLiVnciU06+iz/4mJzogpRpGoJlIXgsGatlMZIzelCIyJtl1+EQKZUUg6ciM0Aov2B1L1IWrfWRogbxfd2SXH2qG0wEVuuK74nrU4zUHZF9ja0TmsxFUHvFzdUF+uy18THGMdhU2gxHbBKjW64Oa+eZiJNQDW26KQGRJAPG2p0kZ6X8jTWkLLZaNBUHrVIc8B4atloJmWrEAgcsWnaL8Y8bcxrTRtSSkJo09hHntjsFg6dd5vpkNVOvz59BhhmvTgpHiTgwgldxIOSVHORnWAhYY9V++WhmpIjww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bhr7mz8nJ+fvSTI32k3c7HxRZ4YH9JmMLD6ytGpMbXo=;
 b=XvVyxweE0JZJOc9ddqWAAagKiLnndPBgI5yYE8c6I56NH19jaJXc/EqsrtTxfH0U/PMVoLEAHe4CvrrzdotxnZjkcffBldVcFhoatBbuXEWT081eJlWMt3epywB1jSIAJVSMAVN5Hr267CDZ9yPR9XwntF40VuwpEddmI4HQJRzkYtPaPZL/XIhDLFJ4nC6U/6iw91UF4s3bVO2NeGHSdvYPxr5vU5dMWKpSCjS8YzAMEP8IDiKrqfAPUNFBajl1Q6ThipVA+yu4uwp91+7me2TCUkWav1jdO9rQYH+h8xCs5owLp0mPC1GCPiSA7MoBeCz5snBuOMCtDqrwNWfr8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bhr7mz8nJ+fvSTI32k3c7HxRZ4YH9JmMLD6ytGpMbXo=;
 b=LGXfh1LeuBkmiTaY6zUkgCVTj1Jw4Ve0Us8yI6MFeadXQl0wKdRM6d1jhrd7SnsIe5tkiPiDm75Kmm/D/6e5RtHZjhI+ujfGi39GJiMkdYRAmw8aiZ70GZ7qwtfAD3h1vaO9DpckcOgpqgrcFtyuA8PuhMcYZQKGuMyKax24RdE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by CYYPR12MB8855.namprd12.prod.outlook.com (2603:10b6:930:bb::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 23:16:33 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 23:16:31 +0000
Message-ID: <af2fcad9-218d-4e34-bf1e-2ea7bb0d5808@amd.com>
Date: Fri, 11 Dec 2026 17:16:27 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 15/19] fs/resctrl: Extend info/kernel_mode to configure
 the kernel mode
To: Reinette Chatre <reinette.chatre@intel.com>,
 Babu Moger <babu.moger@amd.com>, tony.luck@intel.com, ben.horgan@arm.com,
 Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 x86@kernel.org, fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
 dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com,
 rppt@kernel.org, arnd@arndb.de, kmehltretter@gmail.com,
 dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com,
 jlayton@kernel.org, seanjc@google.com, ewanhai-oc@zhaoxin.com,
 binbin.wu@linux.intel.com, nikunj@amd.com, ashish.kalra@amd.com,
 peterz@infradead.org, superm1@kernel.org, thomas.lendacky@amd.com,
 prathyushi.nangia@amd.com, kim.phillips@amd.com,
 ricardo.neri-calderon@linux.intel.com, darwi@linutronix.de,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <cover.1794437052.git.babu.moger@amd.com>
 <f2ad1989facce953f3ffe1b8687ae4fcf8629a26.1794437052.git.babu.moger@amd.com>
 <9bf5ee61-b2f4-4557-883d-dfff7fa534e2@intel.com>
 <5ec8e2cd-874c-4af8-bd13-d9a6514c515b@amd.com>
 <ce00e87d-26cb-4ad0-b745-29d8b3542637@intel.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <ce00e87d-26cb-4ad0-b745-29d8b3542637@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DS7PR03CA0064.namprd03.prod.outlook.com
 (2603:10b6:5:3bb::9) To BL1PR12MB5320.namprd12.prod.outlook.com
 (2603:10b6:208:314::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|CYYPR12MB8855:EE_
X-MS-Office365-Filtering-Correlation-Id: b21f56e3-e9d2-4460-455a-08df57dcca1d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|56012099006|5023799004|6133799003|4143699003|3023799007|22082099003|261022105027099003|261028144727099003|260925021311599003|10067099003|260925021911599003|260925022911599003|261022075727099003|261026140227099003|261026121527099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|18002099003;
X-Microsoft-Antispam-Message-Info: hvoDUuekuqgaZXrkulKGz6TyDVDkwOK010tq1E6+EAw6B04ZHPQ6bOWQdWTIQrUqaT1fvbSZ+04nTeNh+jwV0Ne9y0o5GPTpr8DXGfRhDNTOFpf0uz3t8Six2JAb7WcGDUxWP0RrDHhw4EL4JFJbo5QZ1YUR4NEccv5S5Q5MAMbOPf7XXloMUDTJL1VkhhBX9Th59nHSL5gdfQYojDLQ4OjDzKSrZj4VQEcc+ylOhoqJ75yil7RlYzVdlkdZAdqqjcsiOEcBEag7Cv0tLKZnNWU+5ONFX/Wiq/pGCnbHPluDhbcFf7IoypuCJB6uYf9omfehEXGA5sYH40m8Uw6pmBNibKvtVAtPFgVxVOg1sovNqsZtDxCcBfiX1w04g1iILOGpf8Y5vNTXEa3G/dSKBcKeFDKRiSmrswXcQMfwgU4tjwRDr8l5u++BgnVeWbSaUjv7LCX4r/9KuKhGnfD7MYqCDYh7CUyrNh7BM/5kLiKyGEJNhHLreSLsDb8xHdTX4UNe2mS6tgGDmF7VBPl3px1Qox5r1v+QXRZw89BTolNBQJkFr2vWwR5Yr8wSAT9d+ztB+4F+WBU4DSd7y93aLQsV0RrcGLIJEcGC3Oz55CGRIMayhnzF01gxRX2iQcuF2bwzS7XJcTRUamdWwxEyhptKz6BJNMChu2ugF9P8iaM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(56012099006)(5023799004)(6133799003)(4143699003)(3023799007)(22082099003)(261022105027099003)(261028144727099003)(260925021311599003)(10067099003)(260925021911599003)(260925022911599003)(261022075727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WmJhdHpGZTM2NzQ0OUtRbXk1QVVucWVtYWpib2R1M0xJZkFZcVBxbnp4bmJ6?=
 =?utf-8?B?ZFVhZG1Qd1hIbGlmb01UaVpLdSttU0NsdDVJcEpOQUkxNy9QOHFUSHc3azN6?=
 =?utf-8?B?Z2p1Y3V1NXArL0JRWmtrODJtckRNODlCSTE4bVFJbjd3YzA4czN4TWtucFlQ?=
 =?utf-8?B?V1dRNy9sU1liWFJRZ2poRUZZR1dhRk1WMUQvQXBxOXZRVlVkZXNHTlc0T3Z2?=
 =?utf-8?B?Q1p0ZkNnN0RsL203KzdadThwdHZZRFJ4YWNVNlhDSU9vQTBJekgyVjJuTmF4?=
 =?utf-8?B?QUNqRmRUY0VSSFhUbGNrc2t3akFuRmpMMXJaV1pRbTlzSHRRclpqS3dsajlJ?=
 =?utf-8?B?R1VpUzFMUGt2UngvY1ZZK0dHQlpjYnBBdVdGcFVJU3d3V3JOakhQNUl5Yndr?=
 =?utf-8?B?UHo2TGMrNjJETXRYRDE1ek5qTHAzVUhDazVVOFd5Mjl1Tlc0U2JhQ0dtODdn?=
 =?utf-8?B?OUNGM2lJZjFTMDlBWkgvTkxXTjZqMjd3RDlKRlB3U2NtajlHelorbC9aUFVq?=
 =?utf-8?B?aEpqRUFMcitHZHY3b0VLYnhQeGNQUGRjM2xpZ1ErcVVKL0ljeXQ4c2gyUFho?=
 =?utf-8?B?S2t3RHdYWi82UVl6RXZlZ1pYb3pNcTlCUkdVL2I5ZW92N1owSlVkbVdLMmpj?=
 =?utf-8?B?U3lXbVdPVmUvUnZDMkx0SElla055WElUSE5FSHFCR1VINHhIMERic0UzUkFV?=
 =?utf-8?B?NlZnR3ZaVEtPbHJCLzR2YWZ6cU1uNVhnY0EzOWpEM2h5azJkZk1yTDNOVjlt?=
 =?utf-8?B?RU9SVFRNVk84TlpUckNxck1INzdJaGU2K251b0tUd21tZEhEY2Y0MkhVdHZH?=
 =?utf-8?B?bGZJZzF2L1l4blp1bGc4VnhqREhhelhXcHQ2VWMybUU0cVAyT1pvODJ3Y2JZ?=
 =?utf-8?B?SWxyV1RMcG5zbWdLZUg4WHVISlhMdHU4cjdhUUVadWNIcHpZL0thY1kwTTlP?=
 =?utf-8?B?Zk5jV0xGS3M2NUpQaU1EMkwwcFZtQzdZY2xreVdOeDdTc05hNnp2U1NobGpk?=
 =?utf-8?B?Q3o1ZHpIMXZNeFRxZ2dYc0Q0aFc0VDY4VC9nK1pxcG5rZG9sQXpKSjloSmJw?=
 =?utf-8?B?SDBFR1FhU2dpaVhVNmt0TWx5Yzl3QytSV1FhK210SDVwbDNkQml3djR6ajY4?=
 =?utf-8?B?WmJyNTdEODBCQ2Z3aWEyd0lwT3hiTFRLakdDUVpPTDM3aXJXdm9ndkNIdXJT?=
 =?utf-8?B?anhxWHpqdnpoUWgvOEladlV2Vm02czQxUkxvdTFOd3M1MlplN1NEaW1wRmFN?=
 =?utf-8?B?bW1wL3JVMHJsS2FhQlZoZlBIemplSXU2S2R5b2R6c1ZZcGVYRVk1MFltVngz?=
 =?utf-8?B?OC9NZXdIVHY2UjZQd2pLSWorZytvSmsxU2VaK3JGQTVOZkZuNTBHZnBQdWdI?=
 =?utf-8?B?OHJmNk84WGgrOU9ER3Y5cGlJc1dUOVlJNjBoVER3ejJvK2Fnbk90UFZCNWxs?=
 =?utf-8?B?WXFqTGVQeHo4dHVSbTZJMXNCVEoxYzBIdG1pRGZtSyt5Y2lXcy9CdzMrd0Nv?=
 =?utf-8?B?bDZSaXpvcVNSSTRZVWVYWXJELzRoSFZ5THBCL3YrVHlmSVRVbDROQytocE1C?=
 =?utf-8?B?M3J5WUh5MG4zK3ZuUDV1OU1YQVpzTUJ0c0VkaE8ycmRVemVMME5Fdjg4SU84?=
 =?utf-8?B?bGZnNGhxSm56QTM2UXhIdlNWMnhaTXBvQzk4b3ZyWklwMnVYRXd5WW03S2pk?=
 =?utf-8?B?RVhheWtnTDJzUmhuMmJyK3BtMDQyZXNLV2FGRkYxSGRpbGVibnNDRDBsRENY?=
 =?utf-8?B?cEt3WUEwVS9kTjNXSmV6SUx5Nks0TW5hNWpvaFZxYVdQa0VIOVRVSWZ2N2FQ?=
 =?utf-8?B?dzdxR3JzTksxSU1yM0NkbkFRVFVOTUowWCtFTS9vQTBMZ3MzMGc4UnZsUWNt?=
 =?utf-8?B?aUs4TXE1YnE4d3pRb0k3RGFiRisyQmtHSzhsZnF3VVFZK2dpR0VHaXlSRVdU?=
 =?utf-8?B?SUY3THhFdCtNM1pWWS9WYk1SY3BFdjlsUUpYSk9WVGFGbG1RaWtnWjZqa2JQ?=
 =?utf-8?B?L0RGSHFPUUk4a042SmI1OGJPUlBpUEZCYy9idE1qbUdEL0VHcytkT3owaENI?=
 =?utf-8?B?dWV2RStDZUJ6L0VTREV6aGQzNlZvUlVVTDJINXhqNWlaY3pZVThBS2FoQVpy?=
 =?utf-8?B?eHhGVnExZEFXa3M0OURYaDVWakg2VGZCZnFkWjB0a25OMjFkU2hZM1lvTlVJ?=
 =?utf-8?B?aG03NkJFYm52bjhzMk1LdWFJWTFUU3ZralI0bytPQnljMlJTVkQ1NjBwVkVK?=
 =?utf-8?B?aHpaWW51RkFNWENtV0tXc1FOMTkyQnRqenFRUy9IVk1qVXEvampSRFZCSkI3?=
 =?utf-8?Q?azZ6B8Ncz/HllXQA/i?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b21f56e3-e9d2-4460-455a-08df57dcca1d
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 23:16:30.8162
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qMMjgqipRK2+/ZE7B9ZdxgZSzpacJqmgmYTrtcY8ZiuZFu1BxcpssnUL43kUsDLF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8855
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_151642_468979_ED8F6901 
X-CRM114-Status: GOOD (  39.70  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Reinette,

On 12/11/2026 4:30 PM, Reinette Chatre wrote:
> Hi Babu,
> 
> On 12/8/26 5:59 PM, Moger, Babu wrote:
>> On 12/1/2026 11:06 PM, Reinette Chatre wrote:
>>> On 11/11/26 2:44 PM, Babu Moger wrote:
>>>> Kernel mode support allows the CPU's CLOSID and/or RMID associations to
>>>> change during the transition from user mode to kernel mode. The resctrl
>>>
>>> The first sentence is a repetative copy&paste.
>>
>> will change it.
>>
>>>
>>>> file info/kernel_mode lists the current kernel mode configuration.
>>>>
>>>> Extend info/kernel_mode with write support so user space can configure the
>>>> active kernel mode. Validate kernel mode configuration before activation.
>>>> Restrict backing groups to shareable mode so the kernel can use the group's
>>>> CLOSID and/or RMID, which are shared with the group's tasks.
>>>
>>> The "mode" of a resource group is only applicable to control groups. Is the
>>> restriction still required if user provides "ctrl=inherit"?
>>
>> I would say. Yes. It makes code code simple.
> 
> How so? The reason why the mode is taken into account is to ensure that the kernel
> can use the group's CLOSID. This should not apply if the CLOSID is not being used
> by the kernel, no?
> The cost is to consider whether ctrl is inherit vs assign when checking the mode
> instead of a single blind check. This does not sound like a big complication to me.
> There may be some special checks to handle pseudo-locksetup/pseudo-locked
> groups, but I find these to clarify instead of complicate.

Sure. Will add that check. Seems manageable.

> 
> What am I missing?
> 
> 
>>
>>>
>>>>
>>>> Document the interface in Documentation/filesystems/resctrl.rst.
>>>>
>>>> Signed-off-by: Babu Moger <babu.moger@amd.com>
>>>> ---
>>>
>>>> ---
>>>>    Documentation/filesystems/resctrl.rst |  40 ++++
>>>>    fs/resctrl/rdtgroup.c                 | 274 +++++++++++++++++++++++++-
>>>>    2 files changed, 313 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
>>>> index e57361dd342e..1a1877222624 100644
>>>> --- a/Documentation/filesystems/resctrl.rst
>>>> +++ b/Documentation/filesystems/resctrl.rst
>>>> @@ -608,6 +608,46 @@ The top level of the "info" directory contains the following file(s):
>>>>            [inherit_user]
>>>>            global_enable_per_cpu:ctrl=assign;mon=assign;group=//
>>>>    +    Writes use the same line format as reads, without square brackets and
>>>> +    with a trailing newline. Errors are reported in "info/last_cmd_status".
>>>> +
>>>> +    "inherit_user":
>>>> +        Written without parameters.
>>>> +
>>>> +    "global_enable_per_cpu":
>>>> +        "ctrl=", "mon=", and "group=" are optional.
>>>> +
>>>> +        An omitted "ctrl=", "mon=" and "group=" keeps the default values.
>>>
>>> If "global_enable_per_cpu" is active with something that is not a typical default, for
>>> example, "ctrl=inherit" and user writes "global_enable_per_cpu" without any parameters,
>>> what is the new configuration?
>>
>> Currently, any unspecified parameter is reset to its default value (ctrl=assign, mon=assign, group=//).
>>
>> Alternatively, if kernel mode is already active, the existing configuration could be used as the baseline. Only parameters explicitly provided and different from the current settings would trigger a configuration update.
>>
>> On the first activation of global_enable_per_cpu, the default configuration would still be used (ctrl=assign, mon=assign, group=//).
>>
>> What do you think?
> 
> If global_enable_per_cpu is already active and user "re-actives" it with only some of the
> parameter values changed then I find it more intuitive to keep the parameter values of
> currently active global_enable_per_cpu that were not specified rather than to switch them
> to the defaults.

Ack.

> 
> Doing so helps to support the rule "a parameter that isn't given keeps the value shown in
> info/kernel_mode". This ends up always using values that are visible to the user.
> This is how users currently interact with, for example, the schemata file - domains that
> are not specified are left unchanged.
> Switching to defaults will end up using values that user cannot predict. This does not
> sound like a good interface.

Agreed. We will keep the current parameters as the baseline and change 
only those explicitly provided by the user.

> 
> This should simplify the implementation, especially now that rdtgrp is never NULL, since
> the write path uses the stored configuration.
> 
> Documentation may need some updates to support this. For example, to highlight that
> success of a write depends on current state.

Sounds good.

> 
> 
>   
>>>> +        goto out_unlock;
>>>> +    }
>>>> +
>>>> +    if (mode == RESCTRL_INHERIT_USER) {
>>>> +        /* "inherit_user" does not support parameters */
>>>> +        if (params && strim(params)[0] != '\0') {
>>>> +            rdt_last_cmd_puts("Unsupported parameter\n");
>>>> +            ret = -EINVAL;
>>>> +            goto out_unlock;
>>>> +        }
>>>> +        if (resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU)
>>>> +            rdtgroup_kmode_global_deactivate(resctrl_kmode.rdtgrp);
>>>> +        goto out_unlock;
>>>> +    }
>>>> +
>>>> +    /* Initialize the default values */
>>>> +    ctrl = resctrl_arch_alloc_capable() ? KMODE_ASSIGN : KMODE_INHERIT;
>>>> +    mon = resctrl_arch_mon_capable() ? KMODE_ASSIGN : KMODE_INHERIT;
>>>
>>> This does not look right. Why should ctrl and mon have a default when it is
>>> not relevant at all? This looks to be done to appease some parser quirks. Could
>>> this be simplified by, for example, ctrl be set to NULL if system is not
>>> capable of allocation, mon be set to NULL if system is not capable of monitoring?
>>>
>>
>> Yes, it can be done.
>>
>> I was thinking it might be cleaner to add another state to enum kmode_state:
>>
>> enum kmode_state {
>>          KMODE_NONE,
>>          KMODE_INHERIT,
>>          KMODE_ASSIGN
>>   };
>>
>> We can initialize ctrl and mon to KMODE_NONE when allocation or monitoring is not supported. This makes the unsupported state explicit and avoids additional checks elsewhere.
> 
> 
> I think doing something like this will end up costing more than it saves since
> state can no longer be initialized statically and every state assignment now needs
> to take system capability into account. This ends up having to consistently use
> two mechanisms - this "NONE" state and the system capability to track the same thing.
> 
> As an enum value it also looks to track something other than the original intent.
> Original intent is "where does kernel work get this ID from?" ... but "NONE" means
> "does this exist?"
> 
> Just use the capability check where it matters: show() continues to check capability
> as it does in this version, write() passes NULL for unsupported parameter, and
> the resctrl_arch_configure_kmode_global() wrapper shown below gates the flags
> based on capability. This sounds significantly simpler to me.

Ok. That is fine with me.

Thanks
Babu

