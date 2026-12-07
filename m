Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B9B606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gFToLItd;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kSkLBShl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VO9k07TgCDip/lLQfjIa5L+RN+wjD9SWjrHIin5R6RE=; b=gFToLItdVYTq1G/EZbzTXocZ+o
	qAB6zoGiUb9bw+tsJ5jiNAvZSHAy5lxqJFG2oR7BrRSR4jdhXnFTmtkSJaL4JEygGJNDo0nFsc7us
	uR9+tUQbOL1mUKadS6s1K7SasLqziHdP4GH2kS5wA6+IUt4XlK7WnNG60J4GC1gUBkPKOwys78WYD
	RShgmtW3U+AaRm2nFgtNJbUGo8op2S7H6RXIW/2c7Hf8JRDldWG/xoLreWpQKRWUJrBGaJmI7v5Uz
	pKDOalfwv8SizBqurEAjPjyKkpYHTrfcNLTljQIEAYCDnUhlOzy9/Z/bfC4IoJYwdvIqfoP4so2rC
	ABR4M2OQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaerJ-000000078PH-108f;
	Mon, 07 Dec 2026 19:58:49 +0000
Received: from mail-southcentralusazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c10d::3] helo=SN4PR0501CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaerH-000000078Ng-16Bw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:58:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zRXhbtU56++mmXAxwq6DG4Rv5wc9YGw7LFO6LbuhcbLGLdKvZCMg6Dm/qXVKpTj79bRyejILOE4JhrEpfWD0kxsMcJtN8iWd+ZGxkuKzsacevHELl/cfE27SbKDwAQ1d/Ex41zFT0pvJccS8bcj++3PUp/Zg84AqnX0kWWZvEqXKxo8wI1gDKjXYJYYOUx6nE8RHNJ/I5kLv852Tk70dKBsnmca2HvRswPLK1BbOfM1xzQmdNYPNen6SPAEJh7qNx1xWg2rZ4XLOkMGTotRmPdSKn7nSKmBdh0DVXNH9vbI+Twx96lhI7Q3xs8Jxf8OcDipdwQ/PVzRZiFpOi2XveA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VO9k07TgCDip/lLQfjIa5L+RN+wjD9SWjrHIin5R6RE=;
 b=jDTzaCCooN16GFecXW4IeFiGrjy+Ma094/UM+iblwgk9zgTr09rXCR51AHRxjduNAzS19WCzBv9xS9E1t6ppeNJTweaMphcN0nrtdBKJAynKHX8TqpdLTajWx77o4cQxJUwEah2W5jCWBk6qTlYfni3eeQrWhgIqlMvswzGX254O6YclzmRo/VsqUfq7jg/h7HmQNvEkk6vZQXekFo/mc/RkMoZMtjefREBQRghy58BAEiJ1P/HrwaF4u81D3NNhELeKODD7JBdIET+5sLHhmkOV/THg0eYxGbXjjhyaXJQT390qRAuuqMtCu8fDHeNMK5kiB5L8uYOLt5ukl1DzgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VO9k07TgCDip/lLQfjIa5L+RN+wjD9SWjrHIin5R6RE=;
 b=kSkLBShlFzh4JOs7dxShx6ksqYURovZs1aZ3+/ZmIaW+uQKDwrnuld8vDs10HtB1roHxCMoG1abAt963/PK04FWyzDPwlrNrr46n4wB71eMJrSNFPSe/D0WhkkpFe+55nclxpQrAS4k0xNk4fqPv8du8LODFaYLsqNVPymy0i/MNXzBO37fSo/1BX1lvzks4fak0o/7t2sv62wLAaOzm27LNSy6oMR5ffwDPdH7qvNLPjRhAZHD/JH2DwxSgIyOhGp6uUP4jRMMb2mKKXGXHOGW1Yjc3ZALYZCdbqVv0E2+zsrsN9WcAiaT5Nj2W8LN83n3FlwfLls7zUgfhBRA5aw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by DS0PR12MB7533.namprd12.prod.outlook.com (2603:10b6:8:132::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:58:37 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:58:37 +0000
Message-ID: <f4591c49-fc81-444f-bfb0-0a0fb157a60b@nvidia.com>
Date: Mon, 7 Dec 2026 11:58:35 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm_mpam: resctrl: reset a CPU's default PARTID/PMG when
 it comes online
To: Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Will Deacon <will@kernel.org>,
 Dave Martin <Dave.Martin@arm.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Kevin Huang <kevinhuan@nvidia.com>,
 Shaopeng Tan <tan.shaopeng@fujitsu.com>, Richard Cheng <icheng@nvidia.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261207155635.28851-1-fenghuay@nvidia.com>
 <fb92024c-ec80-45ec-b6dc-742cfa1abd64@arm.com>
Content-Language: en-US
From: Fenghua Yu <fenghuay@nvidia.com>
In-Reply-To: <fb92024c-ec80-45ec-b6dc-742cfa1abd64@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0381.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::26) To DS4PR12MB033229.namprd12.prod.outlook.com
 (2603:10b6:8:50c::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|DS0PR12MB7533:EE_
X-MS-Office365-Filtering-Correlation-Id: 1482f2e3-4847-4a25-e3ca-08df549c7b35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261102123227099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: m4lhgEQu1OW8lMalXnl0LT9O0kL6ekswrE/oB1qYvpfBb3kjZ/nsmg1ctXSeaWBTDud4GUz7vLqux/8BSyeXKPMHyZ5PZh3xewYEqIxIqy4AbVHW3X31ddM8uEbdGc6fqGbPAXDKGIULsoK3Ojj4yYQ3kVP/0T+HeDvqCCxbXn1+tpj9juheP0AZn8HqKUtCg2a51hiwCE54fRKfmkNsJsI2ZZ74pnIY56FsoSo5dw6Oap6lSW5k0ASm8AwVmB3sB2xAvZYQZQKGciK20E133aVqmolvYwsUD/Q0XEl8FYrbyDxSxhflEOOA3113wo69UK6zKNH/H9fP+o6k96y9ODQwQtNI5pdxHzjH9JZU2SphxQs3ynkIZwwSPt+/WFj3JsG4dSvgnoMDj/Z4w4LXjQ8/q+tpDp33f7Sf1YJ94UlnFiaV5/P2U4H/WF+H9Sdd6i/QAPKxVp5yVlIDrzFAu+HwW8wj/hfq8yegfU10GHGrOYRg/F/h8LpqF+w69LtB/JqVl59ewHHbC91kt+mGnHdk9TjsF7XKKOLP9S0RL5VIqmhSShY5XMbQ7NGyPLpClJk6j/Y1NzJcrqCBqcfpQG7HxOi7btfWfAaRqvhcTAuOQ8JLx8vENefaBFsHCVrmHgctQ7oNIxNsVuKpHKl9TVcAaAr/BwpVcxqvs5+Weo8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2ZtcHlLdXYrc3hVWm1XSXA4aVNLOVJRaXB2R0tCU05TZDZuZmdFSVVSczZK?=
 =?utf-8?B?b0tnQkJCdDJuL0FxMklsWmZET2FTb2xqT2IwVjgzWWVZTHpEYU56cXlEOHlh?=
 =?utf-8?B?QVFLaURXUFY3bjRXR3EzblRaaWZONTBLcWF4K1l1enFiVlpIK3N6WjUvQUUz?=
 =?utf-8?B?eDlYRzYrQlVVNjFsbDhqMXAvYU0zRHRqR0xOTUlONXZTUGJlaXEvS0xFaWJr?=
 =?utf-8?B?NDQ0Z1hsSmNDeVNxaERTNCsxbFArRENLeUpTeVVMdnU1L0hZOTQ2aVlzQ3BD?=
 =?utf-8?B?d1VzM1VIVDRGcnZvUy9laExUN29sK0FHdlRwTHZQY1BVMmlKaDQwQTV3UktW?=
 =?utf-8?B?eUtHL01ZN2RRMmFNRnBINlRMY0FCOWJueHBQTXRkditteGdpQjRIaHpRWXRq?=
 =?utf-8?B?SzdPaUN2RXpBdmRXU0s5b1ZxR1loL3lLdTBIclpFY1UxV1JacEFOTTIrM0Vp?=
 =?utf-8?B?SCs0c0VUMjI5bUFUajlxN012UjVkYmt4eExJRlRkd3hhMVRrd2x0SC9xWnA4?=
 =?utf-8?B?WEZBYURaUk5pWXZQeklRRFdrK2R1eDQxRmsvTytFR3J0N2UvSXhod1czWWs5?=
 =?utf-8?B?VnhSRVREZ3ZZV29aeEk0Wkc3c0paK2lJZ3F1Uy9zcTRnNWVmbC9lOVdKckkx?=
 =?utf-8?B?aTc3OEoxSTRrZm04QVlha2RFRmxsS3ZTam9YK1Y4bHBCQ2NxRTZ2VG5WemtP?=
 =?utf-8?B?N0VwN0U4M2h3emI5b0JTalJ5YjRxa001dHZoWjFha0pxWkdrNFNENU1lcWZC?=
 =?utf-8?B?TGdUaVp2NG5SVnNWRmI2clJpdGVZbldGVDhtRWoycHBlMC93S1N6QTZMRnRi?=
 =?utf-8?B?Mk1WQlVtZDdJY1d6TnhldXViOTVyS1p0dElwZ1lYcERSTU1oZmpkNXZ2TGd3?=
 =?utf-8?B?T3ZqblZjVGs2OVVwckpSbzNLS1hybTlkaS9CUXJZbGUyMWl5aEdkVGlackM1?=
 =?utf-8?B?aW5QdEZZdGJFU2V6TFkrZW1GY1VwRGVNelZLOTBjK3Ard1hFSHZHamkwdEJS?=
 =?utf-8?B?M2hpYW5KK2oyME1FcHJSQnRqYzBJSFR3Qit2REhnNXptUFB1dkRmWFNUSWxi?=
 =?utf-8?B?NU1nSWtmRERGUzdUdkVjdFZ6c0NOQ0c1SjVPclQ0ZVBlSS9neTRQNHU0SEFE?=
 =?utf-8?B?TUprUElaZUtqd2NQZ3hkUHZZVE5LeGxxRWY0bWtWaWNQdXVrVU1na3FIWVNO?=
 =?utf-8?B?VmIvL1hBNy9YOFh2T2dJR3IvV2lJQ2pVcDFFV0V3eEhBN0ppOTJhRmdTWXhz?=
 =?utf-8?B?VHZNWHZkaE5HMzV4Z1Z6aGtQK20wMFpFOWhvZ0VCNXpwU3FPUkFoMFg1cDJ6?=
 =?utf-8?B?VWlDT0Nvemp4ay80MEt4d3B4YmRqZk4zUmk4dmxGUXNRWWU1dDU1L2Q1a2U2?=
 =?utf-8?B?RWprWEdnRk1XNldzN0FKcUgxM1JyeXBEYW1tRzVXZzhqdnpsbkxJWklHV0lL?=
 =?utf-8?B?OWVicFlxWG5jR1VLWUNyNi95aTBNUW5KajdPSEd0Z0Nsd2dYLzRuSG1MT2NF?=
 =?utf-8?B?Rm0vODNwR2FHN0llL3VQNHdicXJ5WlZYZFg1OGNPaXFsOERVTUpROHN2YVdj?=
 =?utf-8?B?QVdtdmNtKzBKNHN4SnlLeC9jSVZ3bS9QaUlqR05nN29mTERyWHRtbkx0S3N5?=
 =?utf-8?B?NmpZVityOU5JdXdnVWU4czc2emxyYVhaMUw4WUpGTzUvV1dkMEVWTWRBRTdr?=
 =?utf-8?B?eVl5VmtlaEd4TzRSNXRIRTJaa0tjd3JWcW5KYktObW5xRUprQUFjNTVrSVV6?=
 =?utf-8?B?ZllmOTZ3RDRWMGxzSXQ4cnpKeThEMGVvMDhEQkVOQUtxajBvWTVnNStGRFRz?=
 =?utf-8?B?bXpUc1MrY3o4WTR5ZDlmdlVNZHlMMkNkYzRjRjFVWkZtWkYrTG9WQUtMOC9V?=
 =?utf-8?B?aHdIdXFZdjZnQnk3SWt2QVFDbHpDbHUzdWxoWUZsRE5lZEhhMVIrWStMeldY?=
 =?utf-8?B?U3RKSlZIajZEdDBHWGlIMlRwaWxlczM5WTM0QjRCSmsxWlo1S2VaK2JMRFp4?=
 =?utf-8?B?U29QRDFsL0JzUXpYdmNZVGlzQkE4UmFpRUVLOWJGQ2NscGhqMjVCTVFJdDFY?=
 =?utf-8?B?alRBNlhzRXF5c0MrRUx3ei9hN2xRaWlSQXI5TEtZd2NINUhrNjBJdUFldDRj?=
 =?utf-8?B?bkJEK3pFb1l2WktpN0MyeTYxdjROT3pPQkE3ZGtSeTg0SFJBalRiQ1BTelBX?=
 =?utf-8?B?REhDV0d1aXlIZ2RUajh2VEl1WFROQTgyNGZUeHZoTjdHZVEvNXR6MGZvU1Ew?=
 =?utf-8?B?WXVMRjlKYlcxR2l3L3FvNVlGOUZOOFRQOTg4ZmxDQmVLc0lNbXQwd2Q1WmNq?=
 =?utf-8?B?MmJGQkdybCtzd3dJUDEyVmlUQWl5c0FQNE5LQjhYMURoRnJ6NG1KQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1482f2e3-4847-4a25-e3ca-08df549c7b35
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:58:36.9911
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: itYcm2pcn8CWpvasKlOB7hjVnfTQn9F5s1PfAIREF4P7L9NVqdw59ZPApd1yeAJ6QQQU3sYzgov5Qq0TGrXb7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7533
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_115847_321294_84973D35 
X-CRM114-Status: GOOD (  20.15  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Ben,

On 12/7/26 09:06, Ben Horgan wrote:
> Hi Fenghua,
> 
> On 07/12/2026 15:56, Fenghua Yu wrote:
>> The per-CPU default PARTID/PMG survives CPU offline, and
>> mpam_thread_switch() installs it for a default-group task. resctrl puts
>> an onlined CPU in the default group, but mpam_resctrl_online_cpu() never
>> resets the per-CPU value, so a CPU offlined from a group with a bandwidth
>> limit comes back in the default group still applying the old group's
>> PARTID. A default-group task on it stays throttled until the CPU is
>> explicitly reassigned.
> 
> Oops
> 
>>
>> Reset the CPU to the default group's closid/rmid from the arch online
>> hook before resctrl_online_cpu(), as x86 does with clear_closid_rmid()
>> in resctrl_arch_online_cpu().
>>
>> Signed-off-by: Fenghua Yu <fenghuay@nvidia.com>
>> ---
>>   drivers/resctrl/mpam_resctrl.c | 10 ++++++++++
>>   1 file changed, 10 insertions(+)
>>
>> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
>> index 5468367776e2..63d3846b4e3a 100644
>> --- a/drivers/resctrl/mpam_resctrl.c
>> +++ b/drivers/resctrl/mpam_resctrl.c
>> @@ -1803,6 +1803,16 @@ int mpam_resctrl_online_cpu(unsigned int cpu)
>>   		}
>>   	}
>>   
>> +	/*
>> +	 * The per-CPU default PARTID/PMG outlives CPU offline and is what
>> +	 * mpam_thread_switch() installs for a default-group task. resctrl
>> +	 * puts an onlined CPU in the default group, so give the CPU the
>> +	 * default group's values too. Otherwise it keeps the policy of the
>> +	 * group it was in when it went offline.
>> +	 */
>> +	resctrl_arch_set_cpu_default_closid_rmid(cpu, RESCTRL_RESERVED_CLOSID,
>> +						 RESCTRL_RESERVED_RMID);
> 
> Why did you choose to fix this in the architecture code? To me it seems that, whilst this is an MPAM
> specific bug, the policy of a CPU coming back online in the default group is a cross-architectural
> concern that should be managed from resctrl. How about calling
> resctrl_arch_set_cpu_default_closid_rmid() from resctrl_online_cpu() and dropping the arch specific
> handling in x86?
> 
My previous patch is like what you are suggesting. Only concern was this 
way will change both x86 and generic resctrl. The current patch is much 
smaller.

I will change to the previous patch based on your suggestion.

Another thing is: do we need to add Fixes tag and back port this patch 
to stable? If yes, is this the fixed commit in 7.1?
9d2e1a99fae58ce992f147bdf83b5d9089f70b27    arm_mpam: resctrl: Add 
plumbing against arm64 task and cpu hooks

Thanks.

-Fenghua

