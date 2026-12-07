Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BD3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MO+so2aX;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=elMxkR9b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gseBZVhcusIFOQxEBJ2+AbU4J17C32QH/XShEM5zblo=; b=MO+so2aXTvRgSRu9w31vo5EmZH
	l00dunVFW4dl4nAfY4L3ydKhkIxEPqL/F17V2nPxl6/eE/Mos+UidVbByIFliVcJxxhWdrLA8RGGH
	/JeohSrUz12yGOnE6EyxGtgqPAGHXCnm/8WvlM47w7HEjINd4kbiutwha4vM4iHafoAfqG3MH16C0
	EqC1rEhW3qEn6LHbIvxH3SvfhpykmU2mTCtBrES1v0FMZ7hSDr+TxIMcfRMH1HLvxz3XB/O++UbkP
	epGeEoa5gZVMuxrBJjpCwHnipd3oFd8EwUBzVZuQWgBOUzd6XQ8aJq434eNyDrLCehhFl9ffbiMck
	fMsZLn+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacZa-00000006hLZ-256k;
	Mon, 07 Dec 2026 17:32:22 +0000
Received: from mail-eastusazlp17011000f.outbound.protection.outlook.com ([2a01:111:f403:c100::f] helo=BL2PR02CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacZX-00000006hL9-3oRD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:32:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kxbBEPm1ojtXeKIob28yQ99Z582XsNbdrnxtjHIld1nO7zPiRbBJiJssT5IfDI+yK0b5G8rpyDnBZzPXC0TZ5VMchtdKUU8sHTPPvVDOcLhrHK8Ebiw/S9/V6oYjruPk8uGkiOO2usODPdgshsQh2ldMyn6q/4FZ/jWivE2NSLPFjGkcoVq7u/4W0w67mXadrgMSlVgx6sN/t//01b+N9CsUoSYjfDOYYKx2bLFiDi9KYdpAXSEbZKljjid9JXfGj800pp7y6cHQ1ASAVVgFJTjAXrgtumce2DViv4QPNAeVYfi1xQFDkzVaS5LBls/ZUauBY+Iy912QjI5XaHoIXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gseBZVhcusIFOQxEBJ2+AbU4J17C32QH/XShEM5zblo=;
 b=R/nZPkPtXbHXaGzw83UE1bX8JxypwXq9sD8tt6vjfBj6a216R4wKrSE16tzNm5QQhFKJfU3v82HrmfnZBZDuo2Zf/5QaeQMjB3fhV9IlJUT8Pjfcf9mZkCpbEev8upud/LDPaPR7moTMgYY/E8xCMZAvQEB8nPpMVWkfVyRB0UU1/4aO4PstwIYknXOBxSKZpNaWnaBf/gvp9xHIh7amD3P/foDCf0+spvd9e0Iu0rUKWHhTOyFDJgUmHIx+gJq6EhONai/5SFQ2+xOK4Ix1BuNIula+dD8GPT3AiUzlvCi9jwLI8+786GloUXByqQyEFIBHHxxn0W1am/YnXHFYhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gseBZVhcusIFOQxEBJ2+AbU4J17C32QH/XShEM5zblo=;
 b=elMxkR9bgeUf9FdU8vZtLORidaxNSl/D2LRAhjT3VSduvvbvzhIMu8eYtQmGlHtWLaUfOyTpd3sExfSC8EiV7/7p+VKMj5HfPcuJnqd4PVki0/g2fZhX+c28qjhUQcSU0MPrEAN06ra8JzAfPmKsLZSi2c/IUGvn+UYq8wJdd90=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5326.namprd12.prod.outlook.com (2603:10b6:5:39a::16)
 by IA0PR12MB7578.namprd12.prod.outlook.com (2603:10b6:208:43d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:32:05 +0000
Received: from DM4PR12MB5326.namprd12.prod.outlook.com
 ([fe80::cb64:d14d:7f37:b883]) by DM4PR12MB5326.namprd12.prod.outlook.com
 ([fe80::cb64:d14d:7f37:b883%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:32:04 +0000
Message-ID: <c88bcf99-0956-418d-8544-23f0819c93af@amd.com>
Date: Mon, 7 Dec 2026 11:31:58 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 11/19] fs/resctrl: Add support for hidden resource
 group files
To: Reinette Chatre <reinette.chatre@intel.com>, tony.luck@intel.com,
 ben.horgan@arm.com, Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de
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
 <905c67e0ea380ac150fa096c57025e39c79ba185.1794437052.git.babu.moger@amd.com>
 <d0ef8edb-7683-49e2-855a-30944f693f57@intel.com>
Content-Language: en-US
From: Babu Moger <babu.moger@amd.com>
In-Reply-To: <d0ef8edb-7683-49e2-855a-30944f693f57@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BN0PR04CA0086.namprd04.prod.outlook.com
 (2603:10b6:408:ea::31) To DM4PR12MB5326.namprd12.prod.outlook.com
 (2603:10b6:5:39a::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5326:EE_|IA0PR12MB7578:EE_
X-MS-Office365-Filtering-Correlation-Id: b18c187c-29a8-42eb-ef9d-08df54880246
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261026121527099003|261021121427099003|5023799004|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: OQCQvEm93gxsS9vAkpJEvLk89MWnfUS52hYD1K86Gu0iRr3364/0oDwFL8/PAf3J7YGpHPLZJFijfYELDxqsv3aO3qfLPtwaa95fD4hAe846WmBR0Jbaaex8wYWluMuEen14QxcNqz/uYMx30YHMGcbQyQ5rLBigu/JofNyI936PQEfYoj19YSESi5otmFbu5oSdG3bB4qbymR1aWRSZu8EpSHZPEsrQOJLXOObNnPwbcj8r7roFlgTFixkeuMj3oQnEi6SZd4iJIJS0sp9Wg0nHmw5XKxwaEaeBl3UJNPb50kv+5/D7tnWCv6mL+aGYH0NYrKuPzqIlLpBvd7j40vKbrRl1tD1IaQSghBz2K1MlL+lld/cW1dFuRYqh9G4vdv7DLgmDOK8OEsTMN/sJ5Eg/di0mAhHKSJv41juQOHimNkfGd3IzNDyFLPrOGaxzFdAcG1BqdicMjDc8p6SCwJ3CHQVxn6yfbX/dP1zDauLI9a+5imYwB4zIE5v8IRdlHRBreAKQFp+X+m6wbaA2XP+XwoZQzZhY5UTiHFqy1CE3Es5MSUSc2GkAQJJRD0g/wIIhv/nkYxitpYz7Jxr0e3s1pjXEGw0YJ8Dqq0eHsR0ijQjo+zrtreIJmrcHSM6JbidEnA0VQjD7QLh6p4SobybLk29gBrauLzmAPxqf4ro=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5326.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261026121527099003)(261021121427099003)(5023799004)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bFB5TlhkRmZldWRFdE5lWE9FdWxwZlJ5RVdDdjNwUkh6UlRWZ1cwTVBUZGdm?=
 =?utf-8?B?MzBpcDk3QVpYYm1hR0trWXQ2STlhWWhpZTA3UERFNURsMnE5VjVsaVZiUmc2?=
 =?utf-8?B?bnR0bG9sVnVUUmp3L0JaalJrQ2c5dkNMVENZMlQ3SEJRS3A1aGNpVWc3aWVU?=
 =?utf-8?B?K2F5NXR6cW5UcTFYM29LTDAxVlRRN21BQXdKTCtMc3R5K3FPR0s5ZWxyOHZv?=
 =?utf-8?B?QnRLVUtQRDZZZVpsRXkybEJIaWRDYTFlNEJmNGtCU04zZzdvSm4rbXdKUmQr?=
 =?utf-8?B?L0xhVlV6UkI4V0NvUnN6SitkVEt1NFFwSUwvNzU4aTVnMTRXRzZkUGRpdVVY?=
 =?utf-8?B?b2Q3SW9DREQrY0xLVXI5K2ZCVXk5UE8yYVl0SkVzZGR2NG9hUXZPWDlkbkpE?=
 =?utf-8?B?WEZjV3d6bWtYR2dYa0VUSUFybG1Zb3NyMmNFTTQ4N2ZFa1JHdk8rQm5nRlp3?=
 =?utf-8?B?V0F4VVdwNEZWSW9mR0NacGdQRi9IOWxjYmNsWTJ3YWRuajBXL1JJRUdiWkRJ?=
 =?utf-8?B?NWdGQUl0RUxKeVR5eG9CaGhMM1hjR0xIQ2p4Y29wV29pR1JBZE5NdC9XR04w?=
 =?utf-8?B?LzBMUTA2alQwRmVBcnVRMXhNWFhTZFFpN0FmdTRYUGhRNDZtdlRlY1VtdGl5?=
 =?utf-8?B?YWRDK3BLRE8xZW1KMFBlbDcvbklRZ2xYNXQ0bWpXOUNEc0JPeFh5dWNBdkpG?=
 =?utf-8?B?dW9LeE11b3RnZkRXTjVQSmRJY25XSWJ2Nnk3SXE4a04zdGo1OUlaNDAxaFZ6?=
 =?utf-8?B?RUpMakpNbW5yUXlaVStTVUhmQmc1d09mK1BLKzJNUlVseW9jeDNjdHBPMTB5?=
 =?utf-8?B?bWlZSklVZ0pCblFmdDZma01HMmgrajVJNnpWZDhpUERnV20vRkVJcTdKdUM0?=
 =?utf-8?B?ekVWVlpBbWxNOTRYM3BJQ1oxUTNWbVJIdXhSYnJyeTN1TXhEUkpaRlhocXU4?=
 =?utf-8?B?ZWdVSzBpYmFpdE16SjdTQmVnNDg2c0RHbHpwblY3dis4NkEwOHhJM3hzdHVr?=
 =?utf-8?B?QmQvOWErSkc5WGJEWnRNdXYreTMzUGRBRDBlUFROeHY0dEtSNVd6M0c5UGhF?=
 =?utf-8?B?c2JvSUx0LzNkZEVlVTcwOVFkVkY2N082dnEwaEhtNUtwL3BKakt3enhkRWZZ?=
 =?utf-8?B?OTkrVXFZdExialJPTUFlOFZYbU4yMk84VGhjRHdVc0g4TUtiQzEzR0Z2dVRa?=
 =?utf-8?B?c1hmbXRqbFFzUFE5SWpyNk5CQXhQTGJWdGQxODJNMzMwekVDUGJIaFNlUS9U?=
 =?utf-8?B?K09sL0dWY05GTE9EY1RGY1dGNStOSGJGSXRwdFRDODhCdHNDZ3JhQUxXL2tP?=
 =?utf-8?B?Z01HNi9LVUY4eUJDOG9acm1XZzNMaWtRUm10NTdQcHZRM2g5YmJET2lyejE3?=
 =?utf-8?B?MjdpTDUvZlkxSUs5ektvUThyL0QvYitlUG5nYzIwZEtQSnFYQTd0MjQ5anNG?=
 =?utf-8?B?cnR5UDBYSVZsWHFxbXlhSHc4djhzZC92WXdHLzVwWE05b2ZkaGkyQWhXSGZO?=
 =?utf-8?B?cThVY21paXZqY3ZpTzlOTDIvaUkvMkdrVDlrWVg3VVVPYm9HaEd4RmdCd2Ni?=
 =?utf-8?B?bHdjZS92KzR3RUp4RTdBZjdrcUVpK0dScXVrUFRjTEtGRDI2emFSbitKNmRW?=
 =?utf-8?B?V1RSK0c4em5VdDdoZm4xZFEvQ0ZHdENweElWMlRvL0tGK0p6Nk1oSmdyL3Uy?=
 =?utf-8?B?d2JGRG1RSGVWb1dQdXhkc3hxMkMwNmFsclJBOThFeEN6NklkbCt1OVJnM0xj?=
 =?utf-8?B?ODhic05iVDFqWldrZURSZC9FcldEUlNkbUE4cTVuWFlsc3gxOTZRLzdCNUR2?=
 =?utf-8?B?VnVXNmYzWGJuQ0JDSVMxMlVCUjNzVEhDQ2hDU2FLaFN3ZzZXTk1NZnlkalhq?=
 =?utf-8?B?SEdCS2N2UG5jYTM5Mk5JTGd4ZVNIK1F0R0FkRlZtSWJFZzFsMXV6TS9rY1B3?=
 =?utf-8?B?YW1oQmUwZUt0RUNVd0FSRW9PMFFGMWQwekxKY085NkdZRityR1B6c3lYcmha?=
 =?utf-8?B?Nml6emgwUkRsOHE1MitLNXl4dSt4WUNBL1JtYlFhbnVFdUFIblk0T1kvWUNj?=
 =?utf-8?B?RmdEOVduSmh6eHVBcG9qWlpHbSszY3pvc1dNOUJEdTgzd3BUZUd2TFRiR3d2?=
 =?utf-8?B?djg0YVZOK1BwNmNWaGpXRGFVN2thL0pvWFJ1WkJyVWdaNXFobGFvdStUb2FL?=
 =?utf-8?B?WUFEamo4K2xmWDkwd000bGxiOW82dzF6dm9FRTZWOXIxN1IwVEZiNHpuTUdE?=
 =?utf-8?B?ZGRkQlhYMHNDczB3N2Jqd0crSkRTcm5kZkVycWxmanJjU3hJd2hZMVZySUpW?=
 =?utf-8?Q?o76WZXLzS6aSKU7wem?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b18c187c-29a8-42eb-ef9d-08df54880246
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5326.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:32:04.2788
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YShVQHvuXIdNiRZZftZB6nv19XGGNpHX2bJfb3F9VV3ysdzmpOD428gULjKVrwzn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7578
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_093220_005380_4CC7E39D 
X-CRM114-Status: UNSURE (   8.90  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.4 (--)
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

Hi Reinette,

On 12/1/26 22:57, Reinette Chatre wrote:
> Hi Babu,
> 
> On 11/11/26 2:44 PM, Babu Moger wrote:
>> A resctrl file is visible to user space as soon as its resource group
>> directory is activated. A file can only be hidden after it has been
>> created, as is done for the info directory's BMEC event configuration
>> files.
>>
>> In the global_enable_per_cpu kernel mode, kernel work running on CPUs where
>> the mode is active uses the CLOSID and/or RMID as part of a single backing
> 
> drop "as part"?
> 

Sure.

Thanks
Babu


