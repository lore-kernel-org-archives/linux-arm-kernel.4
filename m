Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18202606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 17:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ri7rV5Lv;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VDLfBImP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TWD+4oqd6g9l2e7kariINVZ18M772L/tAmOyEyzSfWA=; b=ri7rV5LvKj+/p/AGK75SZ8bJD8
	pDAqq2n3XUk2GAwPE6eM2tMmNasGGuyd04WHQDxB+msIX3jOYhQaQbrPl6MTzUlzIWN9ZwEf8ceG4
	Ofd2GUlLNs68RAo4sq3J9MJnPov6/b4UMfS7H+j/Qqr2MLb6suwI0ost2pLidtgVLiv8NiGt1pUS5
	0bVgljpOqK0axQ76+KRM4I4xxV2wBMVc24SpMNw62LBmkwTycGKf3LN2MwQn4NDyJreaVD7cc19dM
	prRoqUO6Z451jwZqh3TZP1kDiUwtXJRRRmQhBtQFfXdiE3QhFYKDpN/7j91UOWGrL1mfKGlAMp/lK
	1aQiDsvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsRO-0000000EYTr-2wRp;
	Wed, 16 Dec 2026 17:05:22 +0000
Received: from mail-westus2azlp170120002.outbound.protection.outlook.com ([2a01:111:f403:c007::2] helo=MW6PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsRM-0000000EYS7-0Epr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 17:05:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rp5ZnJWGqDRGHnca3YH0K3xNhSZPlLBlbdWz7Q3YhOl2laINRBdX7tqOfrEGw/BQxd57PMMu9QEe14h46NBm51c3ypY/C/FbHJgS22NdHvyT8oLx+iRqY6poc5PZynhbeXomsCj0T/W1cth9Lve0Z1eFcy+XFg0zr7NCqTw4RFT4IHwVHL/hFBhRA3Dx6xM2v+LnymlbjAkPcYElDoc6j6ANpDVKY7YrNaJc2jrP2ukDVq7nmUrNkXC209Q4aXXSiSTd7NEVPlzjxpXx48HqlAaPmXEj2t1DHB2QNgJGwDVmJchNkvEy0c6+jNJR1xdGQKF7iorvLkgQtj7TrF15Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TWD+4oqd6g9l2e7kariINVZ18M772L/tAmOyEyzSfWA=;
 b=w4GDk1FcCQtaDbv+AAeZJJhQuf2zwdGymS2DlZjftqRv5ZvfW6aVLGdLn/MAkHGcDJuOJKJ3tQ248nmV3ebTLoZyzHwSvztFBQbVxqMp97DZlKM+jCLKzgbslr9bKKaCZgKmRHwAxTk335okm1WdDa/KrSlkML0jGHfQLTl0SxCEKmNOn0Cvt6BCsUvAVRe0QFn/2zIEH1TLW48JebjKJnKU/6zS04EulNYt0vSuchyYtWG8BvnBrNja17vhU7xH7AIiyV5qNOdj3pvFd5Z2ds/MaJyQcS5VNsItdJTZOh+HLANUsohLfEoqTXkLGqU6STdkSvg7XaUiKgXm7HnfzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TWD+4oqd6g9l2e7kariINVZ18M772L/tAmOyEyzSfWA=;
 b=VDLfBImPzKZctxOQUhwTfupzi+aAYH2bBAhq1tSUOFklInFPfREQNb6KJjoGAEJJQM9MQ0d4b+5MX1WPlpmAE5edyEdVmS2Foq8FzZP+aEM44sTuKYTV54aVBK3tqI61mZwgWjQj5VEbVmnN4rPTcEpTaU+3qf3tHElZRJWDiho=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA0PR12MB8695.namprd12.prod.outlook.com (2603:10b6:208:485::8)
 by MW6PR12MB8999.namprd12.prod.outlook.com (2603:10b6:303:247::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 17:05:09 +0000
Received: from IA0PR12MB8695.namprd12.prod.outlook.com
 ([fe80::5ac3:10c4:b749:65e4]) by IA0PR12MB8695.namprd12.prod.outlook.com
 ([fe80::5ac3:10c4:b749:65e4%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 17:05:09 +0000
Message-ID: <284a6f95-c407-4cd8-a3f7-d9273d3fa8c7@amd.com>
Date: Wed, 16 Dec 2026 09:05:05 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] remoteproc: amd_mbv_bram: Add RPMsg support
To: Mathieu Poirier <mathieu.poirier@linaro.org>,
 Ben Levinsky <ben.levinsky@amd.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, michal.simek@amd.com, tanmay.shah@amd.com,
 linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261203175731.661503-1-ben.levinsky@amd.com>
 <20261203175731.661503-5-ben.levinsky@amd.com> <ayK_iFlVOtlyLf4P@p14s>
Content-Language: en-US
From: Ben Levinsky <blevinsk@amd.com>
In-Reply-To: <ayK_iFlVOtlyLf4P@p14s>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0218.namprd04.prod.outlook.com
 (2603:10b6:303:87::13) To IA0PR12MB8695.namprd12.prod.outlook.com
 (2603:10b6:208:485::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8695:EE_|MW6PR12MB8999:EE_
X-MS-Office365-Filtering-Correlation-Id: 318f823d-bd88-4c6d-b6a4-08df5b96bd5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|4143699003|11063799006|261021135927099003|261022105027099003|261021123027099003|18002099003|22082099003|56012099006|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: rrGtSTRC6t5MkGMo++4hHAq3v3ak0Lmea2R6eMEtlN+Fq5CgXDXPl+yo0amEFdw6NgUXk92XbLCAwn18BnFCyJrROLVW3tBO6V+S9pcrFC/VGIveZHrXaPh+5aVzqC0dtEOEwwrts3/X76UbIOJw1xvSBev53M34bgi4WCeuhRQp2O831n80/y4Y7bnHCbq8CrY/5uC6mwAns0F9HN1RNy3yaabdoqEaBM7nYVHXWUkgbhLqUOObeFv4UTVYWWd5BGw3ysCsowvo0IhIIBb1PouHOXI5UbmzV7O4YQMCRgDq1bepQl2NzPXDBJn2qHbBcTc71fvKMMQ5qZuZ0mgsL8mE85Jl5++taaSNnZZRGu7eYDUCKlDAgheHYOe7u4Ukck+ciaQOkWYgStONxVNnfHjpkpK3d1gw/t6H1FLs1LtN9VqQNFCswYC/8fm7SYOhfNBrLmy2wKLerIPNuOhxaC9V2BxfHQJnRXK3iKtPqEDEoMyOXuPrL0vD6serKY5ILoeg/rfEf+toeCGG6eDn0do5cTQUgTGS7O9R5NBOGD3WkBRybnAfe1CUI4+A9oKoFFr0tt/8r8G4i6Xujbi0Nsy4kOtX0eLAkVvmtfoVjmh/NhYW7LrxCkSQdDZwgy6ooWyfMnmUjr0ucRkvoGh7djPxLpfDCQ1C433P1EQTYLI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8695.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(4143699003)(11063799006)(261021135927099003)(261022105027099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SFFTdjFTZnpDMVF4RXU0TmRRcnVNOVBNeVJxZ1AxNDdVa1hQVmwxZlhkbFg1?=
 =?utf-8?B?WG5hT1JBaS9QWEJRNlg5UTRYM2loNkJhSXlJdGZtRTBHTmlER0NxQmQrTmZU?=
 =?utf-8?B?SEE1VXEyK1Bob2ticnFpb3FjMDFLL3JhcklVTTcyZmdGdGtyOHpJKysyRDQw?=
 =?utf-8?B?b0VadnlzZTlqaUVucmFsbEViRWc3TFhIc0JZV25JSFJlUDVYdlhWVDhhNGMx?=
 =?utf-8?B?RGtHRnNJQmplUnBNNWNKWGVGTTZPYVpXVW5WSkxZRUhVWkVFd21LbnpYTEdT?=
 =?utf-8?B?aWpnM21FVmJWUWlBSGE3dmNLRXU3cU1nWGFFbjRGUG1QcmVma3NDZjkwSzN6?=
 =?utf-8?B?R0pyRjhqM0UrRURVYVh6ZGU2K1czVWNSdUEyTnllellNQzNneGxjSnY1eVRj?=
 =?utf-8?B?ZHd2NEpublpoaTJrYWVwRDluR1Izc1F5RW5nUWVyVERrdHBpYUxONHRHejBK?=
 =?utf-8?B?bGY3ZW1oazBucjdIQzRycFlFQWtNdlBpbVR3UzRvRTdML2JETkpWcVlQanhC?=
 =?utf-8?B?TElydHR3YStmb05SY1lHQmR1VWdFeEM2VitsQ0JMZStsYnVUZ2Z1NHZJUjhp?=
 =?utf-8?B?eEdCdjNNYzgyL2FSQkluOWI4aWtoZmpJaWI5NHREVjczenFkQUY5MTBMQStx?=
 =?utf-8?B?Um5jaHY1NjhJMWhQWXZaekZiS2w3NDVRc09waThvSk52bHpUcXBXNzFPUks5?=
 =?utf-8?B?VndYTmZKQzVTTmtNTXlZTVRVTk9GdGdSbmdKUGl4THlHaXhYclJ4VDRuYTdG?=
 =?utf-8?B?WXJsc0ZDblR6MEJvNXVYWlRFaStidEhkUUYwM3Nib1J1L2dvLzZGUi9jOHB0?=
 =?utf-8?B?K0ZzVm9ROEMvZE8rdUVZdUNqWi9hS05tV3lSYjQvS0NDRjAzdm1RMWl0NjJV?=
 =?utf-8?B?cG54U2VHWklnYkdwMkQzd2JCK01GQS9EalZLRUtzNTF0UjNxUVc0dkhicDlk?=
 =?utf-8?B?L1hvYlZLbmYvTGlyNXg3dUU0MFRoakxLVGlBWkdOTlFJRGdjSkJOaHd0QW1m?=
 =?utf-8?B?b2FJTkNOeGpHd1lkS0QzY21FazV2YmlxRCsycVYwdkN4TDdHbkVqc204QlBj?=
 =?utf-8?B?TnZBOG9YMEN5RUtSWVZNazJEaVFEb1orYW00Ky80NXlucTZBOUQwVkU5VGpR?=
 =?utf-8?B?clFSM215NUhsNkYyZC9JL05SUTdTR2poMmlOalp3YkZSTUhEZTB1dkY0M3Va?=
 =?utf-8?B?dkNsemxDczRHdW0rUGJTZ2ZuWjA5YlFBWFZUdnJScSs0RGNGY0l0elVhcE15?=
 =?utf-8?B?bHNVUGt6Q0JhZ1ZhK1RCTytPdkNLR3FqOU1ubVdPWk1uckZid21aVnZUbGhk?=
 =?utf-8?B?b3VaTHVscUozekh2em9hNFJ0czdyN3QzbmFrUURXazcxa0xtekoxeEdGeHJJ?=
 =?utf-8?B?a3FqZDcrTjBUd3BocG5kT0d2M0w1S3hIczVJaktSS1JpREhWcTVRNHJxYjNw?=
 =?utf-8?B?RWxHS3JoRUJubjVJcVRJL0FJSlBLb0ZvL0JLN0NQRlAxcWFRR29ndHpvVTdH?=
 =?utf-8?B?VXRrakVtejYwaUJnRXp5T3NUQ2o1c0dOdy9MckFqSHEwL1F5blVua1l3ZCtC?=
 =?utf-8?B?dVZUeXMzYkJyL2N6c0ZmZnRoNmdWUGRTcjA1MTF4UTJpaUFRdVJVR1hTYld2?=
 =?utf-8?B?aEYzVlBJTmhObVB4SklERmJqc1ZUdGsrb0lnYy9TTXhHKzl5Tkk5T1phSnVF?=
 =?utf-8?B?V3ZITS9zQUNvVjQ4S2hKdkw1akZCMS81OGpITmxJdnNDYmpxN3pRaU5QaFJR?=
 =?utf-8?B?ZmRwYWV6VHVCYVY3T0dqbzVWSFhYTDFRYTJ4b2hsYWJWTUVTRFJ3QlFOY2xP?=
 =?utf-8?B?YWRCZ0tCemlRcDhDSUpaS0s1QWs0U0RDQU0vUm9sQ21vK3FSOVVJVkRKSTRM?=
 =?utf-8?B?MUNrS1Z5MUMrQjNWQkxBWUgya2ZyLzkwV2Z3LzN1SHhMSkl5L2FtVnZqT2dL?=
 =?utf-8?B?anNacFhGTHVFbHo2MkJSaGRlWUxYN3AyWSs0UEwzZ1hMK2xkZ1pMa0NMb0Yw?=
 =?utf-8?B?anpvcDFZemE1WTdHRnZjOTJDTWZ6Q0YrNDZQMERrcjcwRVc1cGpaOGl4T2JW?=
 =?utf-8?B?cHp3YkJkbCtjRFNCdkJMck5ZL2dFNUhQdHNCYUtzWlpUT1FQVGY2U3NYenU5?=
 =?utf-8?B?OVdpcEd5MkNxOHM1QXVheUR5OGFVLy9SVnE0NDIvdVgxRGlTN3h1Y3ZNU3ZU?=
 =?utf-8?B?amNXdUh3VWFXbG9PUk9KKzkxd1oxbWx0Ti9ZUCtzdU1lT3BMT0ZMUFVwWjV2?=
 =?utf-8?B?bi9KWHhoaWxlY012ZWU5djh3QTdpZlBhVXJJek5QNktSbW4waUlMWnpQM2s1?=
 =?utf-8?B?ZWRuSE05NWRCeGpMSzFGL1dtM0F0YUNpZW9DL2t4Z01CNTBCZzYvZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 318f823d-bd88-4c6d-b6a4-08df5b96bd5e
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8695.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 17:05:09.3079
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M1DloOUC5sbK1AXNmvGEproL0Lp3ghJ8GBifmk0kZiJ1FSHneHgc6JDG9RvzZThaUuxsbVIbl4YqZNZtNCVUNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8999
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_090520_142459_8DB4C919 
X-CRM114-Status: GOOD (  17.17  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mathieu,

Thanks for your review

On 12/16/26 8:42 AM, Mathieu Poirier wrote:
> On Thu, Dec 03, 2026 at 09:57:31AM -0800, Ben Levinsky wrote:
...
>> +	  RPMsg communication additionally needs the mailbox controller
>> +	  referenced by the mboxes property, such as AMD_PL_MAILBOX, and
>> +	  RPMSG_VIRTIO.
>> +
> 
> Please remove.  

I'll drop the added Kconfig help paragraph in v5.

> 
...
>>  
>> @@ -31,13 +36,266 @@
>>   * @dev: device pointer
>>   * @reset: GPIO descriptor for reset control (active-low)
>>   * @clk: processor clock
>> + * @rproc: remote processor instance
>> + * @tx_client: mailbox client used for virtqueue kicks
>> + * @rx_client: mailbox client used for remote notifications
>> + * @tx_chan: transmit mailbox channel
>> + * @rx_chan: receive mailbox channel
>> + * @notify_msgs: persistent mailbox payload storage indexed by notify ID
>> + * @pending_notify_ids: notifications awaiting process-context dispatch
>> + * @rx_work: work item that dispatches received virtqueue notifications
>>   */
>>  struct amd_bram_rproc {
>>  	struct device *dev;
>>  	struct gpio_desc *reset;
>>  	struct clk *clk;
>> +	struct rproc *rproc;
>> +	struct mbox_client tx_client;
>> +	struct mbox_client rx_client;
> 
> Any specific reason to use two mbox_client rather than a single one for both
> tx_chan and rx_chan?  I don't see one.
> 
> I will continue reviewing your work tomorrow.
> 
> Thanks,
> Mathieu

  I used separate clients to attach the receive callback only to the RX
  channel. The controller delivers receive notifications through the RX
  channel, so one client is sufficient. I'll use a single mbox_client
  and keep the two channel handles.

  Thanks,
  Ben

> 
>> +	struct mbox_chan *tx_chan;
>> +	struct mbox_chan *rx_chan;
>> +	struct zynqmp_ipi_message *notify_msgs[256];
>> +	DECLARE_BITMAP(pending_notify_ids, 256);
>> +	struct work_struct rx_work;
>>  };
>>  
>> +static void amd_bram_rproc_rx_work(struct work_struct *work)
>> +{
>> +	struct amd_bram_rproc *priv =
>> +		container_of(work, struct amd_bram_rproc, rx_work);
>> +	unsigned long notifyid;
>> +
>> +	for_each_set_bit(notifyid, priv->pending_notify_ids,
>> +			 ARRAY_SIZE(priv->notify_msgs)) {
>> +		clear_bit(notifyid, priv->pending_notify_ids);
>> +		if (rproc_vq_interrupt(priv->rproc, notifyid) == IRQ_NONE)
>> +			dev_dbg(priv->dev, "no virtqueue for notifyid %lu\n",
>> +				notifyid);
>> +	}
>> +}
>> +

 



