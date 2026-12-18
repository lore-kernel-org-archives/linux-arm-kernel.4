Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B6D606A684
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 19:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kY7jk6mH;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F7tJp3i6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zIBXphO8t4nG2v2TimKiWItYm3yONvgMd0v2e3B/IPM=; b=kY7jk6mH3ICZnG9vLrpOBkFigV
	3nVWJ+8FpS4MP5hC+C5uZQe8v20WaytaMKAJrRfF17dNoNzeSU90+3Sgir0G0mxqAXnyJJUq0tzav
	bUUSRvVCWCXMwsPqXzhKdS2Igg37l3jxJRQXL1xeTYeOHiqoZ7trY+tJSFVRZV76SOzRRw3oWTj8N
	uemlhStAQ3IkwvEOmFCTPQ/eAqY9PQOcYa2GBqBelcUz9siiHwEePjTyykEZad71lbhwPSIQzCbE0
	NJ6KKJJoQCYp+f5gCzuPQHEaWyJHPo/Ak8qtPyj8s2ccBDlldpaUjW4bfiB0of35KJ+RtQu2yyDeH
	vevQj7JA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedIB-00000003UOZ-0OW0;
	Fri, 18 Dec 2026 19:06:59 +0000
Received: from mail-westus3azlp170100009.outbound.protection.outlook.com ([2a01:111:f403:c107::9] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedHA-00000003TWO-15vo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 19:06:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q/Bh8BBHegQoPOYlPRYs9x9KY1F9kgydh3xnP4evwl4zoaU2iCCDEbhdELWyvlf14pZiZxB6I/h8FtrAPkyMC4HbzNOws4BF2DPDcKIXXmsFvfecXfptn5WQNZgdL29JGcC1s27ZrDF/T2ELtbAmy3YDu1UNNSnzqbWmWRKeFQN4yZk601horEKE+77LDoACbtKlQLSI3zxWGcOnr4IDY3sJkwzodUFIOcDKAYiPcBCW4QX5G98iUtWtxt6TLHl9wBs3yZ/v0hgl6s/IJe8Kywn/EMHoR1IrK8VyFQtjlBTnRR09n26zH9gmip8DjIxN8KP/5JG+f8gWJMvLkImdLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zIBXphO8t4nG2v2TimKiWItYm3yONvgMd0v2e3B/IPM=;
 b=KKARVBiYjrDN12j9vEs0j6yGMx46fndn1yom5UF0p0qlFnRSO3jg8slewo+x/xtMLZw1+Cp0PwulWK1P4gJ+E9HKady6iVPmlDWaV+0+q4CVm+dTmfRNzt8jCQY4e0312+KRHFEbb9B1Qzi9lzfDXTJseug/P8Ak6+iXjL0BWiu4KGEqHbp/vEkbeaFGHL/fjjddZUa38wa/xWSEae21AQAFNE8IVrQmeqPIh+S32tVSy1CnRimii8PzEaDGbm4GATn+9XxrfM/lFrDJIYZd6ifV5g2dXYO1iucdIlq/iormvp6b8wRU9kvtB9aoSEqSF6RrLJ99BZGcD8cwJf5qxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zIBXphO8t4nG2v2TimKiWItYm3yONvgMd0v2e3B/IPM=;
 b=F7tJp3i6l4KCvHERK4LUfedtM2mCN2hUV5DffTLDM/QHB6qo9ETmLLSRXO+PnAGkpy8vx5HnF8f9iQwFL3Z0P9AV+5REXmNLPHTpL5g4cqR2N0nTOb8s4Mt6TKtTUILxqkb3eZmrEGzw+OBZZyHCLO97uCLfwNG9u3EGQ3n9TMA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by SA3PR12MB177419.namprd12.prod.outlook.com (2603:10b6:806:53f::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 19:05:50 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 19:05:50 +0000
Message-ID: <549b8ec2-aa42-45d9-9a73-057e8c23a306@amd.com>
Date: Fri, 18 Dec 2026 13:05:46 -0600
User-Agent: Mozilla Thunderbird
From: "Moger, Babu" <bmoger@amd.com>
Subject: Re: [PATCH v8 12/20] fs/resctrl: Introduce kmode_cpus/kmode_cpus_list
 per rdtgroup
To: Babu Moger <babu.moger@amd.com>, tony.luck@intel.com,
 reinette.chatre@intel.com, ben.horgan@arm.com, bp@alien8.de
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 x86@kernel.org, Dave.Martin@arm.com, james.morse@arm.com,
 fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
 dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com,
 kmehltretter@gmail.com, arnd@arndb.de, rppt@kernel.org,
 dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com,
 luiz.capitulino@linux.dev, seanjc@google.com, binbin.wu@linux.intel.com,
 ewanhai-oc@zhaoxin.com, nikunj@amd.com,
 ricardo.neri-calderon@linux.intel.com, ashish.kalra@amd.com,
 peterz@infradead.org, thomas.lendacky@amd.com, superm1@kernel.org,
 kim.phillips@amd.com, prsampat@amd.com, prathyushi.nangia@amd.com,
 darwi@linutronix.de, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 eranian@google.com, peternewman@google.com
References: <cover.1797449633.git.babu.moger@amd.com>
 <f10029797f444f44292ffe2b7fcbd83f38f84292.1797449633.git.babu.moger@amd.com>
Content-Language: en-US
In-Reply-To: <f10029797f444f44292ffe2b7fcbd83f38f84292.1797449633.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA9PR13CA0006.namprd13.prod.outlook.com
 (2603:10b6:806:21::11) To BL1PR12MB5320.namprd12.prod.outlook.com
 (2603:10b6:208:314::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|SA3PR12MB177419:EE_
X-MS-Office365-Filtering-Correlation-Id: bcba1f27-fd62-45d2-0478-08df5d39ee41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|5023799004|11063799006|4143699003|56012099006|6133799003|3023799007|18002099003|22082099003|260925022911599003|260925021911599003|260925021311599003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8XQb5RxWDKvzgDGB2bx3djcMxn/+wl36ah5njqBxtn4gHQAQ71Sfoj1nUwyH7fCcuUJ/d4f6Z9kNV/k5PPm7F17l0dlVzG3nv0y1gH/XbcPmuS0U52ykHzHCc+ITDlNiHGmHMzKimWEB0ABrv17Fc2pcoGXWmykp9iiDysITjX5wTjDPuTe1XlxEAG3iqYi3CBMDYNHs9kwzIyeP5CHuGhZC+Gwob7DeQWI1TM8UhE1UQAebkb4gKhzFmIcP86QUuZc4DCljTejXOTHcLmaCY1Hp5J43h/eh6p9kzSdsGyy+KaUXnLEWTmUTkvUJkwvgiLpgdylvwtw9O/N5TaOZVlP/3AR6LZUBXczs9MBB7VzlBlAFdhfGna0nZhk4fiL2D+5kiRdOyqQGREFh5flnXFHF0MCi4cJV1nO0s8Qmp+h/V/B2h8/kpUAdRuZI9Sz9LS0PEy+AAS2nCHdGe/yiNL3J0Gayz/c0y/Wq1OUqd9M1bEQtzD0lLWnLftnDIC2MHhLKr5G13iPSP3KODILnKsWZwuNkEvFW+RzZwnF+EsWbjBDGZEs7+07dByUJYI3RddJ8ScHzp34ieipQkW1SKGZ+GO/0YucC7DCE0SYgpDk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(5023799004)(11063799006)(4143699003)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dyswaDdRNUZWNlpnNDdXcUxjNllLdi94MWx6OXAxUHBRSTdZYU81Z0x4ckw5?=
 =?utf-8?B?MEE0bml0V0xpSFhISEd0eXNGc25QS3NhNU1YbkhlMXR4RmliRTVJb1VtSnNH?=
 =?utf-8?B?M24wMkVRbGFiRGpETkZFMWJubXBEWVhDcTYvZkkvME9BS2Z4a0hBZFF5WUt6?=
 =?utf-8?B?YW9nQ2syMlZmZUhaNWI4cy92eGhaTmhoL0NIbGpjV094emsvZTVxQTFsbWIw?=
 =?utf-8?B?eG1zYVZhZi9pWGI0eVoyNTZ1Nm9qVUZiV0hMcW81bHRidWovVHMzbTVDNEcw?=
 =?utf-8?B?SE1aL3M5LzZVamlsMUhlcW96VFFSVDk4cFZka1dIckZ0b3BzV3AyRGRkTnpz?=
 =?utf-8?B?Rkd4b3FGTlFRRTVMa3h4VC9mREN1UFY0YjdzM2JvZUI2Kzk3WE43V1JlL1g2?=
 =?utf-8?B?VFMveE9rd1BxV0pVNUdUVXdZbkdjMm8vQnRjQkdmSzJUNkNENUpoVmpnMjJ4?=
 =?utf-8?B?eWJ4NXdwWnRSb2FCeUQ3SWxReDBvTmw5YTFoZ1o5MnN4NUdxOEVQdi85dzF0?=
 =?utf-8?B?THB0UnYxakpCSnhNSVgwY0JYQXhYWVdmcHNIWGVwYS9VTWx3eUlvYVRrNW81?=
 =?utf-8?B?MFd6aExNcm9HaHltUDRmNUhZUlQxQlYvYWZmUUhWT1dXTTErMG95Wk1DSllx?=
 =?utf-8?B?RUZjMkl0MzBhT3cyL2N5TmcvcEozUDZsVzRCNG42MzM0djRuNjFhZk12ZzFq?=
 =?utf-8?B?NmNzZGhKSTE4STd5MTJOdVhyR2dyVUdBVDJvWG1mWnhETGJxTUc0dEpmeklC?=
 =?utf-8?B?bGJsNVo0OVlBZVRHUWsxRG1BT3QyeFEvQnhtNXVzT3RNMWtDMGxXOVJzTVFG?=
 =?utf-8?B?bTFLcy9DTlRjelc2dThXd1BlUDE0RHU2NDhlUnVvS1Y5R0VJd1JQbDFHUWdS?=
 =?utf-8?B?MDUwNVJWcVVjeURHTG1YOTRvbGRuWGFNeWM1U0RUVUJ1bi9iUGU3dnY0VGRu?=
 =?utf-8?B?NE4vT1NERE9OVGUraXZnaVNqdmpaZjRHSnIrSEpyekNXalNYYTJZRVNYMDFu?=
 =?utf-8?B?amMwdUtFV1ZZR3NBdUgxeGQ0ZWRzTU1rODFEb1F0eFc0aUtrd2E4ZWdVb21w?=
 =?utf-8?B?cU5QNm9WSTVjT2RJWFNKcE9YRHBwdHlzMHlBekp4TUVYMTlsV040SXIzQ2J1?=
 =?utf-8?B?MFBDUTJ5K2pvQm13dHh0VEtvTzNWblNVQUp0MG1nRlBMUU5UclQ2YUoxSXhP?=
 =?utf-8?B?dmpkeE03MjREVHNPT2pWOEV4WGc1dGJ2YjRYTUZJRy9VRU02cy9obHh6NWRK?=
 =?utf-8?B?VENndlRGTzlQdEZRT2FjRXZ4R2FhS0d1c3E3bkpGb0dYVWxhcUY4TXAwSjJV?=
 =?utf-8?B?dFB5SHcrYkFmRmNGNkMxd0s2ZnFoSkFhaWRNWktLUWh0L0pETExlQVh5TmNQ?=
 =?utf-8?B?YWt4RkZTRDZsclZBT1RKaVdXakRSby9PcUIxZXZ5dHJtUWNSNlhud2g0SVRy?=
 =?utf-8?B?YllyWG1Gc016YXNRNzQ2SVhRaFAzNWlndDJzLzl4NGEzWUtGeUVUTi9qUmM0?=
 =?utf-8?B?UGhyNitoUHlYdlo0cS9wQlBBcll4b0U1YjVuWDlUMk45S2Z1ZGwvbUdyZkV4?=
 =?utf-8?B?a0swUERFZ1RuL3RSVXA2K3ZEZnlPM24wTGRZanlNOUlwMzAyR2xYWUpFZDJ3?=
 =?utf-8?B?eUFNcUxPemU0c29NVFJIcGNNS2FiS3h4STgvc3h0YjdHTmpQSGJOZTZ2ZndC?=
 =?utf-8?B?ZXUwcExDaDdpakpFaGJKcGNVU1Q0N2tzVlg1empHN2lPVnp1OXRPeGhxQVlk?=
 =?utf-8?B?SWUxL3VnSzhMOGNVSndON3ZYckZ3T2dzVkJUV25TTHNpOUdVVy95bkhwWTE3?=
 =?utf-8?B?RnZqSVNkV2dPbVNMUG9ud21kZ3hxUkhuKy9EUE1ZT21aaytjZmk5UHV4b2dk?=
 =?utf-8?B?dk1nUEErN3c2d2RXQ251aEtqL2kybFV4d3FKV1Irc0VsK3lpdEgzejJQZS95?=
 =?utf-8?B?d2p4aU01Rm1RSnQ2amhKSlNQejBJWHB5VXIvalFFWVY2alIyaWZieEdkL0Jh?=
 =?utf-8?B?UGZWSFhCS3VrN3FhVWRzSC9YcE8wRFhwQTZCN21NUUhMOUFtTEkrQ1BjNnlD?=
 =?utf-8?B?bXVYajlTRE5aUkRMK3FyY0w3alZZRm95WThlcjluejcwN1g4eGQvOVI0V2Fx?=
 =?utf-8?B?WnVidjhpYlJZd0FUcHIyeUk1VlY4eVJmUG1XbVFRODdubVFreXdZNW8xOVZq?=
 =?utf-8?B?Zm9zZEdmRU81N0s1WmM2dHo3T3IyZGJnUTlLZ0hFT1ZoeTczSmtNUzcyTUt1?=
 =?utf-8?B?anFJcEhZVnJUOUgyUmY3QlZzNU9LU1lOblNHTmZjNTRxcnFNUTRScVJqWFpx?=
 =?utf-8?Q?N8prqKWoN/HNMp4MqA?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bcba1f27-fd62-45d2-0478-08df5d39ee41
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:05:50.3396
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UcSN9R3z8wxQVSNismEbmN9bzPL76JNECe5cZK6IbtoQWflv9SJcwRjJ1BYOv8BD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB177419
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_110556_579960_C2598CB6 
X-CRM114-Status: GOOD (  33.82  )
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 1:33 PM, Babu Moger wrote:
> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode is enabled per CPU. When
> activated, all kernel work on the CPUs where it is enabled runs with the
> CLOSID and/or RMID of a single resource group. Activating the mode enables
> it on all online CPUs. User space needs to know on which CPUs the mode is
> enabled.
> 
> Add kmode_cpus and kmode_cpus_list to display the CPUs on which the kernel
> mode is enabled. Create the files hidden in every resource group in
> preparation for showing them only in the resource group backing the active
> kernel mode.
> 
> Only one resource group backs the mode at a time, so store the CPU mask
> with the kernel mode configuration instead of in every resource group.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---
> v8: Rewrite changelog and function comments.
>      Move the CPU mask to struct resctrl_kmode_cfg. Add
>      rdtgroup_backs_kmode_global() helper. Document the hidden file
>      synchronization. Report an error in last_cmd_status when the group does
>      not back the mode.
> 
> v7: Changelog updated with consistant terms.
>      Code comment update.
> 
> v6: Drop rdtgrp::kmode. Rewrite changelog (not a bugfix; association).
>      https://lore.kernel.org/lkml/ef8804d5-f20c-49a1-87cf-ab39437a5f0d@intel.com/
> 
> v5: Updated the changelog.
>      Removed the RDT_MODE_PSEUDO_LOCKED check and added rdtgroup->kmode check.
>      Files are created hidden.
> 
> v4: Rewrote the change to be generic.
> 
> v3: New patch to add "kmode_cpus" and "kmode_cpus_list" to support
>      kernel_modes.
> ---
>   fs/resctrl/rdtgroup.c | 70 +++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 70 insertions(+)
> 
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index cb736657e75c..01d869cb0ab8 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -391,6 +391,59 @@ static int rdtgroup_cpus_show(struct kernfs_open_file *of,
>   	return ret;
>   }
>   
> +/*
> + * Check if @rdtgrp is backing the RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode.
> + * Caller must hold rdtgroup_mutex.
> + */
> +static bool rdtgroup_backs_kmode_global(struct rdtgroup *rdtgrp)
> +{
> +	lockdep_assert_held(&rdtgroup_mutex);
> +
> +	return resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU &&
> +	       resctrl_kmode.rdtgrp == rdtgrp;
> +}
> +
> +/*
> + * Display the CPUs on which the RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode
> + * is enabled.
> + * Supports both "kmode_cpus" (bitmap format) and "kmode_cpus_list"
> + * (range list format); the output format is selected accordingly.
> + *
> + * Return: 0 on success, or -ENOENT if the group was removed or does not
> + * back the active RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode.
> + */
> +static int rdtgroup_kmode_cpus_show(struct kernfs_open_file *of,
> +				    struct seq_file *s, void *v)
> +{
> +	struct rdtgroup *rdtgrp;
> +	int ret = 0;
> +
> +	rdtgrp = rdtgroup_kn_lock_live(of->kn);
> +	if (!rdtgrp) {
> +		ret = -ENOENT;
> +		goto out_unlock;
> +	}
> +
> +	/*
> +	 * Hiding the file does not wait for a reader blocked on
> +	 * rdtgroup_mutex. By the time the mutex is acquired, the kernel
> +	 * mode may have been deactivated or moved to a different group.
> +	 */
> +	if (!rdtgroup_backs_kmode_global(rdtgrp)) {
> +		rdt_last_cmd_puts("Group is not backing the global_enable_per_cpu kernel mode\n");
> +		ret = -ENOENT;
> +		goto out_unlock;
> +	}
> +
> +	seq_printf(s, is_cpu_list(of) ? "%*pbl\n" : "%*pb\n",
> +		   cpumask_pr_args(&resctrl_kmode.cpu_mask));
> +
> +out_unlock:
> +	rdtgroup_kn_unlock(of->kn);
> +
> +	return ret;
> +}
> +
>   /*
>    * Update the PGR_ASSOC MSR on all cpus in @cpu_mask,
>    *
> @@ -2251,6 +2304,23 @@ static struct rftype res_common_files[] = {
>   		.flags		= RFTYPE_FLAGS_CPUS_LIST,
>   		.fflags		= RFTYPE_BASE,
>   	},
> +	{
> +		.name		= "kmode_cpus",
> +		.mode		= 0444,
> +		.hidden		= true,
> +		.kf_ops		= &rdtgroup_kf_single_ops,
> +		.seq_show	= rdtgroup_kmode_cpus_show,
> +		.fflags		= RFTYPE_BASE,
> +	},
> +	{
> +		.name		= "kmode_cpus_list",
> +		.mode		= 0444,
> +		.hidden		= true,
> +		.kf_ops		= &rdtgroup_kf_single_ops,
> +		.seq_show	= rdtgroup_kmode_cpus_show,
> +		.flags		= RFTYPE_FLAGS_CPUS_LIST,
> +		.fflags		= RFTYPE_BASE,
> +	},
>   	{
>   		.name		= "tasks",
>   		.mode		= 0644,

Sashiko reported:
https://sashiko.dev/#/patchset/cover.1797449633.git.babu.moger%40amd.com?part=12


commit 18bcdae1583a0f0d407f6d1de8b8a26c409cc56c
Author: Babu Moger <babu.moger@amd.com>

fs/resctrl: Introduce kmode_cpus/kmode_cpus_list per rdtgroup

This commit adds hidden kmode_cpus and kmode_cpus_list files to each
resource group to display the CPUs on which the
RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode is enabled.

> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index cb736657e75c6..01d869cb0ab8c 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c

[ ... ]

> @@ -2251,6 +2304,23 @@ static struct rftype res_common_files[] = {
>  		.flags		= RFTYPE_FLAGS_CPUS_LIST,
>  		.fflags		= RFTYPE_BASE,
>  	},
> +	{
> +		.name		= "kmode_cpus",
> +		.mode		= 0444,
> +		.hidden		= true,
> +		.kf_ops		= &rdtgroup_kf_single_ops,
> +		.seq_show	= rdtgroup_kmode_cpus_show,
> +		.fflags		= RFTYPE_BASE,
> +	},
> +	{
> +		.name		= "kmode_cpus_list",
> +		.mode		= 0444,
> +		.hidden		= true,
> +		.kf_ops		= &rdtgroup_kf_single_ops,
> +		.seq_show	= rdtgroup_kmode_cpus_show,
> +		.flags		= RFTYPE_FLAGS_CPUS_LIST,
> +		.fflags		= RFTYPE_BASE,
> +	},
>  	{
>  		.name		= "tasks",
>  		.mode		= 0644,

Should kmode_cpus and kmode_cpus_list leave .fflags unset until
resctrl_init() checks whether RESCTRL_GLOBAL_ENABLE_PER_CPU is
supported?

With .fflags = RFTYPE_BASE set statically in res_common_files[],
rdtgroup_add_files() creates hidden kernfs nodes for both files in every
resource group even on platforms without this kernel mode.

Because hidden nodes stay linked in the parent's dir.children, mkdir of
a group named kmode_cpus or kmode_cpus_list under the resctrl root fails
with -EEXIST even though the files are invisible and unsupported.  Every
group also carries two permanently unusable kernfs nodes.

Other optional files in res_common_files[] (such as thread_throttle_mode
and io_alloc) leave .fflags unset and enable it via
resctrl_file_fflags_init() in resctrl_init() only when supported.

=====================================================================

Should we enable these .fflags only when the kernel mode is supported on 
the system?

Also there are other comments about creating these files hidden can 
cause race condition.
https://sashiko.dev/#/patchset/cover.1797449633.git.babu.moger%40amd.com?part=18

Thanks
Babu

