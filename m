Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F45E606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eINnjpI1;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=spKs4ID2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YIO7ClUoEWsu3C5Lj/NV3pJODmfxiCWl1XmNjrw5vxY=; b=eINnjpI1jgYSYluVce+aPx9qVN
	bRH3pf6xtJaZqeyj11ZtE8srCdiDk0E+izZHF9G/HHTjc3M5cFP9i/17b59vqLs9y0O2tGzO6ksZp
	FUmxZtXgFsQs16eFy1H1+d3pNxLIAVrwZmHKNQcwIWhyvTET0LJ7/CC4EK82wNeVNrnendWbXiBFy
	8Yl7f99r5Rr51lRmFAOOPObKW2ayKHVCHDi9EbpQ+8NCKyEM9bwr+0fp4vubd50x1SE5ngu6QfxDd
	1X924az7dFDodKmY/KXW9fjzJY4sBdToIEAyn7FzCYGPpcrynXnAFZD3xrWMt81drQQt4kOc3mpso
	3WvikiOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkJ2-0000000GStD-3yrd;
	Thu, 10 Dec 2026 19:59:56 +0000
Received: from mail-westusazon11012005.outbound.protection.outlook.com ([52.101.43.5] helo=SJ2PR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkIz-0000000GSsE-3lHi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 19:59:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XK18IDjsb0nbcL7+KZIp+kXeJfSpz4S+cGhPq4VcP2IIwkMkVmfEK+Vqm/V3rrV/d+RJJ2ShuDnAQjWz7ooBrOVZm8M+lLm7j0PlELYfo1/bv7XWea5rX209fbj5xsEsKQ7I8FrTzhwx6m/KC7RE9IQBvf7cfNxGjLiypyvfU/XAQLXMaaFA6uUT6YNsDtDcUS5G56UBFdGDrN2psPtZ/IKaYqdiqHaoCg07crzIfX8z06XfZABciCNrJD6FSjswb9vOHyQmhZH0MQ4ZrteCELKUjZ8Pho1xogmrno7Yo+Z3YuvePpyuGOe7DgJWnv9JtkuLsXd833tPFvHVBpA2qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YIO7ClUoEWsu3C5Lj/NV3pJODmfxiCWl1XmNjrw5vxY=;
 b=ngbRD8pxLmaT/+gLdOTIwE260B6mGKPv8126vHosK3hS+XZU/HlAzBzGvkbpmqR2UHvACepW5VZq4ybkSh99v4lo7fjPnOJ/sqb2D/fibhp201IOgJH1PFn2cyTlJ57bTfEAQeyQtgeqWzO62BnLSr/DQQzTMoqG1YJEqYwdIPaIP8OQSfUp/F+h+sou41WacmxPUb1HrMacmUHvYqVx/xl62F5ccbh8QMN7m+m8mAC8qcqT+/zf7S3G22/9bthhT1071vqPdItrCKPn6e7k9kEZSqXk/++WujdnrVyUPNWKQU8YQ5mH+kGVHwdPvLExBBrc9OBOO/Ek9XkI+nYhEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YIO7ClUoEWsu3C5Lj/NV3pJODmfxiCWl1XmNjrw5vxY=;
 b=spKs4ID2aLiRZo29HxMW8BMFEGNoXsx636xk+uZrrkFsNIjNgjMBPd8xylK0SIOZSXSoxY99th2j0VPRBuVAA2FctQOJNdGhUN2ldSVKF25ZxBIvhG6HZMoQFoQoyCtrA78KSsLwU6fs5v8nIJl5FqrtKxQvpzD51LOmrpVes/U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by PH7PR12MB8155.namprd12.prod.outlook.com (2603:10b6:510:2b2::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 19:59:39 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 19:59:37 +0000
Message-ID: <9a2187e6-d544-4246-b19a-5c00062466c4@amd.com>
Date: Thu, 10 Dec 2026 13:59:33 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 12/19] fs/resctrl: Introduce kmode_cpus/kmode_cpus_list
 per rdtgroup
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
 <918bff3f72298c9f0925831498237b6ee975a71d.1794437052.git.babu.moger@amd.com>
 <5182827e-28e9-4241-a96f-eb42175ec6d3@intel.com>
 <afc1985e-c061-4b74-868f-13325ff61e28@amd.com>
 <ec1efb17-c270-42da-b43c-b5745b97be4d@intel.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <ec1efb17-c270-42da-b43c-b5745b97be4d@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SN7PR04CA0119.namprd04.prod.outlook.com
 (2603:10b6:806:122::34) To BL1PR12MB5320.namprd12.prod.outlook.com
 (2603:10b6:208:314::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|PH7PR12MB8155:EE_
X-MS-Office365-Filtering-Correlation-Id: e751add5-3a02-4d40-2ced-08df56f81e65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261009223027099003|4143699003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: f5O4T+GX3UYUekWdiZNMXT6anjTNbKnm6y02tD6IA0scZ0WPPumNipZyiqb1yoPqB48letlmGnAcWSSIHShQ5g8RY+fctgc8SnCRyRnNH6HS2xdpD4a8pY/SdDmkbvQOawSA6H7RfR/pG2sfVS101aZtepcREt1h9F7/pZWI/HBFFmfP/Wa2kQq6nG1RVnR1+JUNhRmnCGdJZ5UqDnShrdHjnVg7f73WUuuUVIdgosOEULwBc7z+nnxw1NkTYFVtaL90lKGIPdE9ZcaOaPE3CPFqEmhrXBzDluTgpn66a9s5lBiFPwYLAFPo/4KFWG8Y7uU5Gu9fmx8+DUVoz16ZbKdzR+waqRLJh27Yo0KuLAzrXJF2V3KNiQffwsNKZujqPV2mK/zNKYJoCoGIjAlYTwko3PVzTc9aAVxQFmPjREggaDY8x0Ta09ozGRIgwHRPflNZg5WvTV/Mnt1dGOpimhJbNrTyq73Y8qJSybqngXAbxw5Rv9C7wwofM0fbnn9LftbGTXJy8aieb7IJ9KjMVIEVrVGM/byLq3xOQmlC0i1zSAlQBWbr0/OkCMwudSJaaS5UFNbK9UzAN4eN+aNolrflGSIlLiuWkBZH6C1ilKrB9qqWBvLSVTUuc6pGcLqlPEq+oNYUYOF3jLl3+DDKvGqpHl0u7jl3ztOIkNzXScY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UnkyOXQzVHlEM2lFbVQxa3pRQ0VrL245d00zY21jYWVKbGJpVm56TUJiaTdx?=
 =?utf-8?B?RGFBYWpKZVRmY2pqS3FxbjN4OEN2UXh4eHBEbkljWTNvL2ZIN0JaMXU5VEth?=
 =?utf-8?B?MEFGTG54TTVMQjNmK291alZVd3dhakplc1pqdVdNT2VqdzVHdjJub0ZtbGhZ?=
 =?utf-8?B?aHRYREtoSWM4UU1LM2NmaTVYY3VDeUFJRDdwdklXeGtjZTVNdzlsZTNnR1RP?=
 =?utf-8?B?czNxQnYzUk9EQTVhdHhwL3pES2RQd24vS1dRZ1JRYVJUbFlqbFp5anJ1OXVq?=
 =?utf-8?B?cXlsNWE2TktvaWl4TEpySFRzamVYNm10eDNCMmF4R0VLdVhTQ1ZYV3BlZ1lx?=
 =?utf-8?B?cTloMHFwU2xocXV3dE5BSFJySHpTMHlFRzhXc25BczRMdVQ3TEZsNVVKbTRW?=
 =?utf-8?B?Y0RVclYyNE1GUDdOdVFFODEvYS9GcWo4VXY2SktybHB0dnNiTzJXc2lydzF0?=
 =?utf-8?B?d0xJc0d3Wko1QWQ4aDJMUkwyUUJGY0kvT3JSSjJGQy9EVDE2eGUxKzFnSHFX?=
 =?utf-8?B?U1ZIMnpVZXJuMlVQRkQwZXZlKzVXSjNhcjROdHUvUVl2MWkzSUQ1MTd6SGNH?=
 =?utf-8?B?Ym1TY0hLeGpZM3Q3Z1FCcVd4YlZpUHYvU2gzVVRZcDZ2SEo0NkZyQ1IrNHNG?=
 =?utf-8?B?NjRja2xScVBJeW9Kc0w4c2d3a2dEdzNqZ0JQK2dzdER6SUd1d2d2eXBJZWVx?=
 =?utf-8?B?NFJuV3R5WmZYRVllcFR0VFU1QWNJbFZ1cEE1QjNUM2JQZktNSm9RZzNnSFV3?=
 =?utf-8?B?S0wxRjFrSVo5QmMrV21hZDZRWkNSd2FoaXI1ZkV3VGx2aUJObENrcFRiciti?=
 =?utf-8?B?Ulo1cFA2MElxN3ZaTGljM2lQaXczeFBIcHVHMElST1o1RElZb2RaVFB1ZkZO?=
 =?utf-8?B?ek9RSXBnVHZmV2hVQzBOVGw0cDZGQ0t3aHJCMTBhbDFOUzNjSVlucjBlM1Vs?=
 =?utf-8?B?My9tT3pqdjlhVUJVOWZhaGlNK3JUYnRCSXVDL1RrWFZiV0NKVGw3MTNLYTZw?=
 =?utf-8?B?R1NBOHJ4M0grb2U4QmRLZDl5M1dzd2VnZFBTYXRWTEttSHNtTmx3Z2tNSm5R?=
 =?utf-8?B?alFqZUNNRVJSOUFsMlhNZWpzM01hU1h3L0J4VHh1cEkzbkZmUXVGeEhpeEtX?=
 =?utf-8?B?S05TZ2xZcE1ydVJEcXdZeXZranZxb0JGTU9pTGFoQ0NGYU5RcWlMS2srakw2?=
 =?utf-8?B?VURGWCtZRDRBM0FiSzAybkE5SWMrOENLTDM4WXVNNkUyRnJWbkl5U2s3V1gz?=
 =?utf-8?B?RTlKaUwvbzhCaDdOVWRlYWVsNmJQbGhkN3hsMkxITEV6bmUya0RBbVZpQjcr?=
 =?utf-8?B?Z2FBQy9hdGpzMHkvSnRQRDlpcnFjTU5tZkNIUi9hcC9KTWJIZjAwSUFJRVhx?=
 =?utf-8?B?RnhXeVl5RVNVYTdMdFhVT1NiMXpyUWNyRnR0eFMzTC8xV0RYUUt4Tlh2cFB2?=
 =?utf-8?B?QkpxM1NCY1pyYnFRL2FFYVR3ZE1DazQybVV2dEdtdmRmTUlveVpQR09MS2lj?=
 =?utf-8?B?RkN2YmlJcFFCc3NTd3ArbS9yOUpGS0JickRVdE9JNm8yTXRUTGM2Z29sdjBP?=
 =?utf-8?B?di9udUFSUmsrTmxyN29wc2RUaSt6WDJYdVpOTk85WklTODRoYlladFUyQXAv?=
 =?utf-8?B?cGNlR1NNM0RLNlBQcytDMU1BQ2IxQWREQllHTldvN0NqMXlPM2tqZy9nMU4z?=
 =?utf-8?B?SURoRGQ0UWNpUEFrdmkrS29YTDFqaUVyRStOd3VWajFVR0ZEYW9zem51alhX?=
 =?utf-8?B?SUZ2QzlSV2oyWGpYZEhFWkdtR253MkN1aFJ0MEZHZ0s0YW8xQWVYaGQ4dmU1?=
 =?utf-8?B?aUJCdWNmQUdyMVZIS2dXM0dXa29Lb3kycTlPTU5sQWJOYXhwY0RuUEtLYmk4?=
 =?utf-8?B?NTFMN1FyRnd2WC9JSjFYNkR6NUxiSFFTTG16MU1kMCtSeFVtRVRjQ3hIaGl0?=
 =?utf-8?B?am9KSGhway9CUzlJT1p3MlpNd2oxTlpHck1tQmNDbUdrSzZhd2NOZ0tzdHBR?=
 =?utf-8?B?RmxEd3dPd05MK3NTcXN5RDJMSktEam0wUEpXOGNTYk1Lb0IzcUpMWi9nRDBq?=
 =?utf-8?B?OW02cEw2TDFseTJzdGU5dUZBUXhmOU1OUGk0WVFJQjlHbEJzenp5ZkZtMFNC?=
 =?utf-8?B?MEdSdHkwUGt5YzNRQWd4bWZmLys4d0Nha3A5dkxzZTZYcWFZaTZ1T2MyZUti?=
 =?utf-8?B?NGhCZ25lSVdMN0lzSVlvRndYRUtDeGJGRThZT3hoR0hUNlFZTm5ndFdXWkcy?=
 =?utf-8?B?MkF5N3ZrSHI5YzgrSEtvb3lxRnUyU3RuRTU0Mk8rRE5BVTBSbUJ6cnVnbHlB?=
 =?utf-8?Q?PFjscHbqDgH9LYJfHI?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e751add5-3a02-4d40-2ced-08df56f81e65
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:59:37.3766
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TGjm+BNmAbtSNSsZvy4jNq4H0h1xyHkUNckenPn5JI8GQ3goPYS/Fkuy6j0I15Lf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_115954_103976_235C937A 
X-CRM114-Status: GOOD (  22.43  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Reinette,

On 12/8/2026 11:30 AM, Reinette Chatre wrote:
> Hi Babu,
> 
> On 12/7/26 9:48 AM, Babu Moger wrote:
>> On 12/1/26 23:00, Reinette Chatre wrote:
>>> On 11/11/26 2:44 PM, Babu Moger wrote:
>>>> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode allows CPUs to use different
>>>> CLOSID and/or RMID associations when transitioning from user mode to kernel
>>>
>>> (same comments as before)
>>
>> Ack,
>>>
>>>> mode. When active, it is enabled or disabled on a per-CPU basis through a
>>>> backing resource group.
>>>>
>>>> Add kmode_cpus and kmode_cpus_list to display the CPUs in a resource group
>>>> backing the active kernel mode.
>>>
>>> This does not sound right. Without this feature each resource group could
>>> have CPUs assigned via the cpus/cpus_list files. "the CPUs in a
>>> resource group" reads as though it refers to these CPUs?
>>>
>> How about?
>>
>> "fs/resctrl: Introduce kmode_cpus/kmode_cpus_list per rdtgroup
>>
>> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode is enabled per CPU. All kernel  work on the CPUs where it is enabled runs with the CLOSID and/or RMID of a  single resource group. The mode is enabled on all online CPUs by default.
> 
> By default RESCTRL_GLOBAL_ENABLE_PER_CPU is not active.

ack.

> 
>>
>> Add kmode_cpus and kmode_cpus_list to the resource group backing the active kernel mode to display the CPUs on which the mode is enabled.
> 
> Above does not describe what this patch does.
> 
> Above describes the end result (with all patches of series) instead of what this
> patch does. Although, the new version you are preparing clearly does more and I do
> not have insight into that. What is missing is what this patch actually does: files
> are created hidden so nothing actually shows them (this comes later), and the CPU
> mask is not filled in.

Sure.

> 
>>
>> Only one resource group backs the mode at a time, so keep the CPU mask in struct resctrl_kmode_cfg instead of in every struct rdtgroup.
> 
> "keep" implies that the mask already exists somewhere.
> 
> "keep" -> "store"?

Sure.

> 
> Consider example draft (please improve):
> 
>    The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode is enabled per CPU. When
>    activated, all kernel work on the CPUs where it is enabled runs with the
>    CLOSID and/or RMID of a single resource group. Activating the mode enables
>    it on all online CPUs. User space needs to know on which CPUs the mode is
>    enabled.
> 
>    Add kmode_cpus and kmode_cpus_list to display the CPUs on which the mode
>    is enabled. Create the files hidden in every resource group in preparation
>    for showing them only in the resource group backing the active kernel
>    mode.
> 
>    Only one resource group backs the mode at a time, so store the CPU mask
>    with the kernel mode configuration instead of in every resource group
> 

Looks good.
Thank you.
Babu

