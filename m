Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AF0606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AbtfUVDL;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gugAFCFd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RBkFm6MboXNCTF3dM6OcEGI8pm3R5EsmvGfOc0qXE58=; b=AbtfUVDLOd+nulT0U6SHKhw0aT
	JvHjnpWjXGprQzzbxvBgxyfD05L3Xga9AyD7fpsaBNNV3M6zn3rfxZT7JAm+FxR/yQQIwfvfVbZS1
	ghhGoC9pRE0GaVYXzRDQL/vdQ0aT1PcUC5aS2q0URmYksQaFQ/KAyX34CPxZH0ePjofYAq2o3QwDJ
	VkLwMIRjxDnLiyph00tNI8Gh9JPqa18wRohBRmZUSgK8O+dkJ3L77VRatV0gsJRSMxIVdKnqNvfn1
	oev1md8JlJbUHroo8n+eWlNjtN7F91TaeCVARps/qOcXmszXzJD2m+LFyeYjmD+DxGnzR8pZ1Hfb/
	LF5unndg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdasf-0000000BhFX-32of;
	Tue, 15 Dec 2026 22:20:21 +0000
Received: from mail-eastus2azlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c110::3] helo=BN8PR05CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdasd-0000000BhFB-0XvH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:20:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oTSx2zkLdI/T2/CU4LeTPuQrgUphuHFs/pUAayfXPFL7N01rj4ro2XU/0LMDadRi+/7IIm+5l3omJm+CnCG2o62LFj2rtfGXgkjNKFffuyRmsVwcfsE+UzyE31puMYl+K78bVV8Mk1d5I3FHbaC1ue8IFesnJtl8GaZ5S0Tu2B8oOdQ0GaiHwch50jSAlQSh+LbQSFdRpG3T3RTOXiN28tHJqLRfLOJVKF+7aFxj0prE41DpxwOP6elCVA8ZgV89cM2X31UwOwk8oFNqtrGHPF3s262ArsaflLqhPyk90ItXTnNMcXffeIUab2mKxvAfDa+Xnx4kv6vSjoT1V2UkcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RBkFm6MboXNCTF3dM6OcEGI8pm3R5EsmvGfOc0qXE58=;
 b=aSxHzSSL7i0yCwylH1xr8QOrB814rFx6cf2dOO1BFszykthDbuIEzGNQTJA+8IPILAL4S+lkuJclg+9u/m7o+umoya8Jf6PNrMk03Um0EIW689pda2IG7DbF+byAumW1fkpsaZOOXu6aJ5pHEsdiarZxJNu9egtOpEEb5btkFUJD/XegisIpttp9VSQn3fERTzPw4ONNC0zmswq5oe9iGgc5Opd3XAaTuNwfij49vQRTrNz7C5NiS1KnS4KRvb0AqXfBnpVp0yH8WLg4UCQ1jgDN/xj7WzHdiATkpTwjviqCatdqBdgeruQmrU0zkJ2j5DnWo53Ux+WvPMMyGbDpGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RBkFm6MboXNCTF3dM6OcEGI8pm3R5EsmvGfOc0qXE58=;
 b=gugAFCFdomVJBXilCnf3LtljPnZhhDt6BossuwqOncG1rG/XIk7eN+HavPGdC8kLlW6NeT6sIkXFuIqJtQd8Upd9XE3YzPoNhQezxjOA5r1Y8dAESeTMJ3ztJ9F4U0zBO68TKKVwjGQzTEBGMSDWptgWVNG526OcARryK+5F+qs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by SA9PR12MB407125.namprd12.prod.outlook.com (2603:10b6:806:a6::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 22:20:11 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 22:20:11 +0000
Message-ID: <dc392f68-a402-472b-a1f2-9f701b016072@amd.com>
Date: Tue, 15 Dec 2026 16:20:07 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [External] [PATCH v7 00/19] x86,fs/resctrl: Add kernel-mode
 (e.g., PLZA) support to the resctrl subsystem
To: yunhui cui <cuiyunhui@bytedance.com>, Babu Moger <babu.moger@amd.com>
Cc: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com,
 Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, x86@kernel.org,
 fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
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
 <CAEEQ3wn8n6R8CTxp4Z0ZWL+PZtgThCE4wbEbx6+M4vDqV3+6fg@mail.gmail.com>
 <e7a33d55-a988-4e80-8986-db790e3e2376@amd.com>
 <CAEEQ3wmfHq6txCtD20Y3PQFe4x2RV3vpyxqM-wNv7GioPi_Yjw@mail.gmail.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <CAEEQ3wmfHq6txCtD20Y3PQFe4x2RV3vpyxqM-wNv7GioPi_Yjw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SA5PEPF00000486.namprd11.prod.outlook.com
 (2603:10b6:80f:fc04::426) To BL1PR12MB5320.namprd12.prod.outlook.com
 (2603:10b6:208:314::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|SA9PR12MB407125:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f1a5c9e-8cbf-4257-e45b-08df5af9952a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261022113327099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261102124527099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: d0LnOVSuQ0z1UDMhOMLwBl75il6fofAXbunjC19RRAL75Much+LeJhauwuCf5g2wZs7Wg0bsIRScj8bBdlakTYkHUiTwZ0lBmmoLulNH2an/ivlGem9mxOBPd2tmZTlKoqQfq65nXH/1FhqO3rOMa9bW5Wye5bjQGJnk/ajwiAVVjV+TU75hC30rFWxRDToM9Au7EdksovuVR9Ljde3AGqokuY8yF/Pz3Eu3rDb4xL9WllTcXAyPusaKZ7CMJayLzATSPY1Gl+IFH5AdvkC3wP3t4qx6hqQi+n3aKieN+HmF4Zwgug6KYjr1VqdeS3Z/qbYMFiuUhnVmnC8GueKu4hjf2bc1z/fwBAbtMAo7jUsrGSHKjw3RAt8WQi9wWaWlM8p3avc0ZWIxv35T765vATuox22aLGAxmlzUGTWRXm8SQSt9TEtdqeSEjLj22WcIFksKsPPzH6w6waj5Vg8DVDaB7sQMPlAXHiBK6zctayD58YDfi8eLxWzKxDKVMAIf7KG9T017gvYv6fd5GH0BPb15ZlLedt+WoY/cuoImQsDmPrS0xU0DwL7empupF4Jol4/UY0xb6R9F8/C/6Y63qwbx7gXj25NzxKuuqMauNXub+jCctHRTi1sO/nppzEAc
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261022113327099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261102124527099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V2p0d2c0aFlBUGx1OHJ0bEJpWWw1UURVRDE4RldzT01ZUHN4ZGhDcGZmVDEv?=
 =?utf-8?B?dW4yRXVIODgzR2tiTThMelBac2xyLzZrOHhpZjJwbnUyVlVjQ29ZMTRhS1lJ?=
 =?utf-8?B?ZTMvQy9INGxMSkwrRi9ReTZ2eFRTZHRWaWxVTEtEVk9QSG00RHF4RFJMMmMr?=
 =?utf-8?B?WE00RGxMV2NPVjdsS0R1Vzl3QWhya0pRYzNlWUoxelVXbWxXZ3E0OElhb21i?=
 =?utf-8?B?WUp4NG5ya2pxN2QrMXZRdXZZWURhOXhsaHlIemZWV1VYYVdUSWRlNDRpbTM1?=
 =?utf-8?B?ZzVzek9VWmUwQkIvVVpMbCtwYlZ2aUF4eU1pNStHa09VUlFpVHRyd2JzcnY2?=
 =?utf-8?B?bjFmOTcxZVpDbjVjUXpGSk85Z3FJSDYwaktMc01jbnBBNzZBcUlsWi9sY29R?=
 =?utf-8?B?dkROU3ZMaWxEcXIwLytabVZwR0JjNmhiTlNMR0Ixc2RPbHNtTDRYeGp4UlJD?=
 =?utf-8?B?TEU4NzcyRnBHYTFNWGlGMGwzOW02ck1VMGE4YUlpVHljRzFBanNnb0tqZUJi?=
 =?utf-8?B?STZXVWt2U25NMTk1bS9rSEpaWFk2UVFlTFdOTXFmcnRLNE5YVFRPWlJEQWRh?=
 =?utf-8?B?TnFVcFFCU0hBcUNkSjhtVk5FemF5di9WRFBLcDZGMjZpR0xIRzI5RGJobzZq?=
 =?utf-8?B?Q0tRamx1T0xuWW9PNnc4dGg2eEVTRTFCMjlMbjZBTm5GN05SMUUwSkFuQjRo?=
 =?utf-8?B?WU1vUVJKN2JhYnhUZEx5bFo0L0FhYzZ1TXlrbmNhWEdJbUpkWkJzZmtZUzJt?=
 =?utf-8?B?Sk9LVTJ4dmoxbytCMlN5emVJWExScjNheitrM0xGQy9XOTRsellYM3dHZlVa?=
 =?utf-8?B?eDdJakNmK2RBM1RwV0ZkeG5uUFpaV3VOTm0yZHBxUDMyV1l4NStqT0xUMEo2?=
 =?utf-8?B?Zzk0bnR4Qk9KYVBROHJNMTEvbDRSZXF4NWRRMURlYnFMOWx2aDNTM0k3TlhP?=
 =?utf-8?B?TFAybzBsUi81ZEZNZnEyOVdhZ1ZCRW43UmZvRDVQejBUUmtkbFJLMDZTU2Rh?=
 =?utf-8?B?SUxyS0FpbFl2dklZQVI4bHg3enFLT2IrbFRTdXZ2cGFXclBRMVl5ZVlJcVBH?=
 =?utf-8?B?cWNUNVFMRE1oRTd6d3hjS2NGZ2ExY1hOak9RdmJ3bzJZNGVNdEFqWDlRWG5u?=
 =?utf-8?B?TitacFpST3RWd0RXK1RxUXc2cDlybTk5WE1BSGR4blptOWI3UXpTZU55S0ZU?=
 =?utf-8?B?Mjdqbzc5SUFPaXZUcWdjd1FERlZGYlBFVVFieHhGNE0xZ1RFY29sRlVZNVk0?=
 =?utf-8?B?Q2pLdzdLUWFDYkY3aVVxTHhGbW92clllV2NPL2dENnNrS1ZVaHBxVk96NTkw?=
 =?utf-8?B?R2IwL3hVSlkrUHBOUjI2UHJQUm5LcW1VcUNibkVjR3FxelYwdmZvUWFtUVo0?=
 =?utf-8?B?RHZrRGE2cTI5MjdUT2ZrWHYyZC9SdXZkRGdPYXdVSkVWZW91d1JXanN1Y25E?=
 =?utf-8?B?TzIwTm9EdUplcWdJYmM5ZUJEbWR2UWlwazdxYWFZOGlKaVlVWkxTaGJrMnlQ?=
 =?utf-8?B?TXM2Mys4V0xqS0p4RmVTQ2diK3Mvakd0b3E4QkllNkdEMkIzQ3dUZGs2aXNw?=
 =?utf-8?B?dDRXYVpkdGY0SHprcG5ta2dhdGhmUzJRUkcwVUMra3ZlWTNBSk42bVVBWHVC?=
 =?utf-8?B?MDFpdTNXR1VrMmNDZUxMMno0UzIxTlU2ZnVUNEJPSU1HcGhDOVprNVNjWnBT?=
 =?utf-8?B?eCtENkw5RjhIQ3BEcXpncU44YmpzRUtRM1AxYm5QMk9MVEE5UmZOZ3hIRTJ4?=
 =?utf-8?B?dURMQVNjV05wMkYyL3JyVC9FRFRHNDVSaTBld0FFaGJSK29jQTkvOTczU2xF?=
 =?utf-8?B?d2lWWnF6dDJ6YXlEQ2NpS0p1M3FUN1hvKzNiZXVhTkR6V1pKeTRMbU05bW1M?=
 =?utf-8?B?alRvRnc4dGJJSGczSk1pVVJIUFIxWUxXbXZLMll0eDBnNVVaRnpPM3ppZnRC?=
 =?utf-8?B?RG1RazRhQlpRSlZlTTAwaUpPd3d6TW1QdUJlcGx6azhUSm8yUnV1UEJrbGQr?=
 =?utf-8?B?SXJUak5ZR1RFS3BkdlVzWEhEUHBDcDBpQVRleEpiYkw4NkVkaHNUdXJZQ01R?=
 =?utf-8?B?a3hWSkhmTCtPZkNRM0UycWxnbHJta0JiMVp3Zm56eXVoZGpHaVZmSTBnRWxv?=
 =?utf-8?B?bHVKcGtYK1I4V3BzTnpXN1g4WDdzRzZtMGlhc3l2U3R4RlhQQXR4a3Q4SDVn?=
 =?utf-8?B?ZDdadkdxbkR4cDVhcHY5cHF1RE9YL3lhSGVDWndMNlZxN0lhcGpmV1hpZ0hq?=
 =?utf-8?B?dGVKRkNWSEpvMy90clJ1cVQ2em82aW9JT09nRFVDeFpGMXZqQTh3SHJqeHlw?=
 =?utf-8?Q?ST1H5n8sD9n/nutmlN?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f1a5c9e-8cbf-4257-e45b-08df5af9952a
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 22:20:11.0457
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m+LguhRlAf67TFo6jNRhLORN9Yphzbjvcvt3Jlk9+iIlhUOewtGQ/n0qDFHqZO+g
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA9PR12MB407125
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_142019_197236_9E82B5D1 
X-CRM114-Status: GOOD (  19.51  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yunhui,

On 12/15/2026 5:02 AM, yunhui cui wrote:
> Hi Babu,
> 
> On Sat, Dec 12, 2026 at 1:18 AM Babu Moger <babu.moger@amd.com> wrote:
>>
>> Hi Yunhui,
>>
>>
>> On 11/26/26 06:33, yunhui cui wrote:
>>> Hi Babu,
>>>
>>> On Thu, Nov 12, 2026 at 6:56 AM Babu Moger <babu.moger@amd.com> wrote:
>>>>
>>>>
>>>> Hi All,
>>>>
>>>> This series adds support for AMD's Privilege-Level Zero Association (PLZA),
>>>> which allows the CPU to use a different CLOSID and/or RMID association
>>>> while executing in kernel mode than it does in user mode.
>>>>
>>>> The implementation is integrated through a generic kernel mode ("kmode")
>>>> framework in fs/resctrl, enabling future architectures to support similar
>>>> functionality without requiring changes to the core resctrl code. The
>>>> intent is to provide a common infrastructure that architecture-specific
>>>> implementations can hook into, minimizing future resctrl core
>>>> modifications.
>>>>
>>>> The features are documented in:
>>>>
>>>>      AMD64 Zen6 Platform Quality of Service (PQOS) Extensions,
>>>>      Publication # 69193 Revision 1.00, Issue Date March 2026
>>>>
>>>> available at https://bugzilla.kernel.org/show_bug.cgi?id=206537
>>>>
>>>> The patches are based on top of commit (tip/master):
>>>>
>>>>     c6279551a44c Merge branch into tip/master: 'x86/sev'
>>>>
>>>> Any feedback is appreciated.
>>>>
>>>> Background
>>>> ==========
>>>>
>>>> When memory bandwidth associated with a CLOSID is aggressively throttled,
>>>> and a task with that CLOSID moves into kernel mode, the kernel operations
>>>> are also aggressively throttled. This can stall forward progress and
>>>> eventually degrade overall system performance.
>>>>
>>>> Privilege-Level Zero Association (PLZA) allows the user to specify a CLOSID
>>>> and/or RMID for execution at Privilege Level Zero. When PLZA is enabled on
>>>> a CPU, kernel work at PL0 uses the CLOSID and/or RMID from MSR
>>>> PQR_PLZA_ASSOC; otherwise, the CPU uses the CLOSID and RMID from PQR_ASSOC.
>>>
>>> Could you please share any available performance data on the benefits
>>> of enabling PLZA on your platform?
>>
>>
>> This feature helps prevent priority inversions in certain cases.
>>
>> Here is the text from PATCH 1.
>> "When memory bandwidth associated with a CLOSID is aggressively
>> throttled, and a task with that CLOSID moves into kernel mode, the
>> kernel operations are also aggressively throttled. This can stall
>> forward progress and eventually degrade overall system performance."
>>
>> Sorry, I don't have any performance data for this feature.
> 
> In the RFC thread you mentioned "We have seen this happening in certain
> workloads" -- a throttled thread holding a global kernel lock, stalling
> a high-priority thread -- and earlier cover letters mentioned a
> customer-identified issue with QoS bandwidth control.
> 
> Could you describe what that workload or scenario was, and what was
> observed after enabling PLZA? Even a qualitative before/after (workload
> type, symptom, whether the stall disappeared) is fine.

Here is the generic scenario:

While ago, a customer reported significant increase in softirq CPU 
utilization was observed on AMD  systems when memory bandwidth limits 
were applied using PQoS. A network-intensive online workload was running 
alongside a bandwidth-limited offline workload. Softirq utilization 
increased from approximately 10% to 30%.

We identified this as a priority inversion issue, where the 
bandwidth-limited offline workload negatively impacted the performance 
of the higher-priority online workload. The issue was resolved by 
applying the same maximum memory bandwidth limit to both workloads.

Thanks
Babu

