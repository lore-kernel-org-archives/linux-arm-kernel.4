Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7154606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F5unWb+z;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AiabYMpM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:CC:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IKm29sTphn8q6dLnMejKA5pmJz3IvXE92LsQHuA8cPs=; b=F5unWb+zgxblScWycSOx6G3F+V
	tFsM93GPwbx7yjxsc55Iz7uQqhOyHHHZIqm7n1LbcWpVIp7AydcmnYgQy/AN5Vfnh4e2Rbb5ePxyq
	MkYsEerWBtriWq25wcY6x6D2jq28uSeZd2tkxrPsK/f+CB//YkhbPED/yiD4LBu7py8EgCcAuAbuJ
	BDFutG8+VVuqhL4LgF/IbW8B0FF3Ab8g+tAHI0HSYpvwflc5DeHurMRAGR+OvuOA0NEZPZHMAdAXl
	PgiYyGJkZwNrym9QXS93yxT4Xl9yb9SgyHbU1F5AoCp7SdX8lIBMuvhR5mdTnuhucgEi8QDBp/hvc
	7oL1FkHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2pK-0000000AQaj-1zd6;
	Tue, 08 Dec 2026 21:34:22 +0000
Received: from mgamail.intel.com ([198.175.65.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2pC-0000000AQa0-401H
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 21:34:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796765655; x=1828301655;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=IKm29sTphn8q6dLnMejKA5pmJz3IvXE92LsQHuA8cPs=;
  b=AiabYMpM0yQu+VjGkfz/oAzbY21tmLeghP/yCe5PYMsbxqvWOhUYG/rX
   76nwam940fd5jH7A/qy204U1EaKEwKOAXC6/OJ6SRfMXLavidPn+2d7dZ
   vyqGZjl0fGlr7PB4619XvfTPQ2S0cMwIELULJlqxnXNHyULi6x+rT+5lf
   sSFpoQXDyAtux7YJh/6Rk5jGMXOcMzpoe4GAIs9S5XvP1vsAseczMhI/G
   zvy7GoXvrEhbfgOeByO+fPVS0TTkOmSUi9Ojk9jDTaqkfnOjwUkHzXZ0k
   IiohDNe7fx6+TWKKGlCLgOzZwmtGtoTRv1HPZ2VMdJu47efiIN1PGI6ow
   A==;
X-CSE-ConnectionGUID: miMHOI0AS/mVmv/WlABwLg==
X-CSE-MsgGUID: WdZ+WotQRsG5+DvSA6Bb3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5743213"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5743213"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:34:14 -0800
X-CSE-ConnectionGUID: ZN0LTSkRRRuTdrxYSQ1Buw==
X-CSE-MsgGUID: fIywiXL6Q7KaqhZzH4vYAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15209157"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:34:14 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 13:34:13 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 13:34:13 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.53) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 13:34:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yzmz9l6xoyh+mRxsKuHVpcNO/xUVcBHLD3mcIXRB9erKfOB8tMjCGVtx8tRk4nv1yiMg13j/zEYekzAoagEZekjqSRSs2Cmwo0bOiYdjmBxRa5kKTWDEOU9cyMDKVdLWF7mxmg9x0BaWnY34rLqNsc4554JerzKCoYvcyFMuO8BcIlWxDVUA1HAkMoF+qMZO0bFGDOszNmyqMDnDKf2YtNS3sqX8HoDZTPzSflwCkx+Sa748ZRoyWs2MtNEA9/0MV+VRHHRUqWRnql6t0zZa9T/Ce/E0ioBoixbpew8XPVk1cbjTtCoGdJT+RuCfurpO/Zt7uv6GJ2cPitH66EyNMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IKm29sTphn8q6dLnMejKA5pmJz3IvXE92LsQHuA8cPs=;
 b=zV3TXywVwu5Tv0/2imI1+nMQBwtSmIHFzFCCiXJg3MGzisrcpCfsJ9rW+7Z+Lyc6HBsXWcvYAXnT7Foea6wOxLvvXTHcXvmV94l67Kk5oPpTJLCBLVZ4zkWX9Jokmhgo4vv1zEZkMoOS0sBiEJ8+qoZjQQPS34s1JrmXI2Nfs+jAdMj0SU6vcCCHkxPCZlRSfnzbac7uD6fEWe8oFiC72WBy94jSBVdL0pZKBSc3VtlB2WyW40bRYwyf6SKKx9+ZWu6Njb/iQr/s7ZB8IDr1UAqEliHXiin3OtORmJD58LqCJWJYui/9uIOQIj+sOIQN5wO4s6c3N6RE4RfvhcDmGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by SA1PR11MB8596.namprd11.prod.outlook.com (2603:10b6:806:3b5::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 21:34:10 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 21:34:10 +0000
Message-ID: <f9cb20db-41a2-400d-bd41-15a05eadc1e2@intel.com>
Date: Tue, 8 Dec 2026 13:34:08 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
To: Ben Horgan <ben.horgan@arm.com>, Ping Li <leeonion.muyu@gmail.com>,
	<james.morse@arm.com>
CC: <sashal@kernel.org>, <andre.przywara@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<fenghuay@nvidia.com>
References: <20261022062335.758832-1-leeonion.muyu@gmail.com>
 <2f70c83c-b009-4c55-a021-c0a31ef02057@arm.com>
 <d9f19728-ead1-4fb0-bfab-4c775c2c5409@intel.com>
 <1e8be796-6648-4e57-aab3-79f8bb680ad3@arm.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <1e8be796-6648-4e57-aab3-79f8bb680ad3@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0071.namprd03.prod.outlook.com
 (2603:10b6:303:b6::16) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|SA1PR11MB8596:EE_
X-MS-Office365-Filtering-Correlation-Id: 0177d440-39af-4e56-fd34-08df5572fef1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|4143699003|11063799006|22082099003|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: Sgly/yCIyqxSUjPjcuA/KyrYA5lHwJLITkPYnTbCB26xxWjt5vHmhQYViYz2Lqzq+6iOV6pUHebn3LGfXc7m3Q/jFAYBCYNF4LFP5/pdagR46kTDyEHppvlDr45UVGDu9YgrF2i9gsmZomr87LrTIMh5oB5geAmUjyJPgWz2vZ4IoeIQ+cVSMKvdmKfvCouwwlDBGzFkoGh3kfLYc87zeAyh0krplqVt782IW/c5JRr+KWx1ZCjc2KQXnk2k7l4idkdH2U2Aa4cUYvma1d6XEJ+MZgFVAc33g6pWtHpDUadOB2FaYtI8khP2BMAlF4Lfob35tVKSW7gWX9R0sTtpyurrGoiD2ezzFOCXjbqE/JJthM5BdfD+Z9dU94NRwDFRax/dzpZATXELjAulrgajDy93O3X9BJOf/cuJXn4gEL0nffkUHHZ5DRzvHljtAH1TI6G1Wj9u8PS5oelGYhPwIfj5aqRZuGGBCwAiNl737+dIcqXKxtzRGaMCef9vPT8T56YHrDgBWGa4jlVl7gxwTAW3K0nC1eKNBUEJuaMZmLd0hBFGhifTsRQMdlgQyNDSVsg7/cmW6xmpkHcbSNrLybFwWQGElgtQPAexQpb5+4F2AltvtYC9UEl0L0uxG8+EHgbWYT9iKjkwpIs/xs3ejYHk+juT/inVsr7PMSshYBM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(4143699003)(11063799006)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N3hIWnhNQzVqb2wyeVdhVW02dU9OYTA0NUtCV3c0eXlENTYxcGFRb05JU3hD?=
 =?utf-8?B?dFNsWnVjRnR0akRraWROUnNwQ09kUkVVTy93ZWN5VkVXSmQ0VzFPUzBPakVN?=
 =?utf-8?B?dE5HQlRUR2FMeU4wTjBzcm9kYVlpZXY0QkU1c1FoNXRCdGR4VTFpajR6SXpk?=
 =?utf-8?B?SUZteU1uOVpRcFpYcTFiRUJPd2h6a0UrMEVQaVBreGVPcmEySjlLa0NRSlI1?=
 =?utf-8?B?V3NKRTJFKzQyTGNWc2pTUDNIZldrWkxNTFJmM3JZRkJOc3p4OHRSRUU2RmFr?=
 =?utf-8?B?UGJjTzZJVWNMczduOVRUMTJ3SDlYT1F0L2UzNlE0aEhIUkhCVmNhZFc4ZWJy?=
 =?utf-8?B?ZGFMQjY0SitOTURkdmRmZ3lkRFZxWmxrZGV2OE9EdXZhTFpISFpnRkgyMGpY?=
 =?utf-8?B?ZUN5SUdTbFlxVzYwMUVucVd0RW9DQStpc1dTRURGM0dpbXduVFRWWDZTOTI1?=
 =?utf-8?B?ekg4Z2xPSWcwcWl4S041aTBtb1Z0L2drYUZuclVKMVNqa2tsN3dPZTNXU0lr?=
 =?utf-8?B?T1Uzcy9VUFdxbjRlazFmTFZFdEFKOWM3elNSN3NsQnlTSVFBSndIcXBEc3lY?=
 =?utf-8?B?bEhIOElqTGdtcEl2MXlPa0s1NXNCbkR5UkFwODZMb0w4RTlTTzRQbVExM2o0?=
 =?utf-8?B?dFF2K1l1cGxwNitqVm5MMElkMkc5V0VYNlB5N0dkK2x0Z2JBbjNSUVFocXI4?=
 =?utf-8?B?eXltQ1NMdnR5NlJOR0NsVWEweEVJSmtrQzdJQ2F4anZwVmlhNEN4bTB6NHVF?=
 =?utf-8?B?VUFEVGxURzYwMFlrTGJRQmR2eXVlRVNpUjZxNFhYVEhwNUwraUx2enJCc3Jl?=
 =?utf-8?B?bU9Fb1RMbHZNaFpyS29LdXNHRGlhaEluODhmNFFrMzk4UXJHSUk1VkdNT3Uv?=
 =?utf-8?B?d2dyNjVzZzJUZFdweEpVYVRGQ00wZHBQQXFncFFqZUNCWWptNTVDQ0dCMytX?=
 =?utf-8?B?UklrcXJOWWJOWTVYV0dMZFRTcU1sL3pOZUt3WG1nZW11V2lNRXJlU2k2dmdx?=
 =?utf-8?B?TE53WVpyZVIwSXI2V0d0aCtVWDV2UkRhcFBnaU9ISTJDVmZ4KzRSTVNQMk1H?=
 =?utf-8?B?R2I5cUd0V3FYVXpyRnVXZTJjMkRtV2RSZ2E4eE8vdXJTNFdaZVhjSjEzeDQx?=
 =?utf-8?B?UjlJaFZYVVlEQVBpZUV4Y3NlckxRVW5uK25Ja2NkMUhHK0tDYWJzVHk2VTRN?=
 =?utf-8?B?U1gvNXkvUnc4SE9QaGRYbnh2dnNQTWdVaWNwdVJzdStOZHJ5TmRWWVJUU1dT?=
 =?utf-8?B?UmxQOWxGMXMvNnEzVGVVR2sycEpDR2txTkJZbUVWcjhENWhQVHArQlZWQ1Ji?=
 =?utf-8?B?MWF6SG5PQjJ1V1E4Wjd3Ym5lOEphOGYrWittOU1HaytuL0wxYW5PNUdrY1RO?=
 =?utf-8?B?VVo4djQwb1MxeXNBblA2dUk4ZEMxditsOUxXN0pFNTJlejBUcC9ibkQrRWRn?=
 =?utf-8?B?Mk9RUTdVcE9YZUxpRUJDQVpURUVlb3pyb0xBcHh6UXRPQkk4U3BDMmo4ZDhk?=
 =?utf-8?B?RXdQaENRN1RJSytFU3lScS91NVQ0VE9VTE5hUWZZY05wMUpoVHZlWUliTnNS?=
 =?utf-8?B?bUhnQmFkaUpOY1lUV1JoK3NzQlFvaUx3L1E1T2Y0YjVpT21IUWpqTnlSNlJJ?=
 =?utf-8?B?Y1F3YVVzYkhqbXpzWmVJNU9EKzZCSVhFbGdOSkJRVWFLOEpjQTRhREJIQVRx?=
 =?utf-8?B?WUIvSVFaOGRYdUhiL1UvMnRRaFNRaFgrSnhOMi92MjBZczVhYXJpVERFZ1lW?=
 =?utf-8?B?cHV2RitRaHc4aVlib0toSnRnd01sOS9RNlFPOWxkRnREYVJleXhodCtqbmdn?=
 =?utf-8?B?b1cxNXQwTnBoL0VkUk4zd1loZ1VKbEhQVmFZeWprbklmSFVITzF2U01NWVFS?=
 =?utf-8?B?K2I0dytaUjRJZVhxa1pIK1lzNFJxY1Irbml5bm5RNFhiTWYrMllxeFhwYm8y?=
 =?utf-8?B?MG9DMFdQRzRHVVNkSVdleVRSbVpSVmFxbDVRZU0vanBqRkEwVC9CZGRyWGg5?=
 =?utf-8?B?QzkwMzZvb2Z4cU80ditoVld2VmlyL1VRbDhLaE5xTDk2RjNEbnR1TExwVFk1?=
 =?utf-8?B?ZzZhcjJVWmNOaE5aS2xTL09WZDhWMENRVWVhTnBjaUx4Ylpaay9FWFI2VXl6?=
 =?utf-8?B?N1c3WkhzL01VRVRSMFF2ZEF1dlhuS0cyL0NpMmV1eDdrR09NUDVTSTZUVVFw?=
 =?utf-8?B?SmJibFM0ZW9hK1kvWXo0K3drQkljekEzamdSc2V0dk13OVI1QkhaL1lTTWtL?=
 =?utf-8?B?MWM5MWx3YVRPU1RualFqcEcwbm5jNndxMmNRVXhiV3dEdGRmajRhejA5cGZi?=
 =?utf-8?B?a05ZUFoyckxlTW5QdSswTzJMa0t6NEI0Q1MvblBjOTYxeU9zRkZnZkVMZXFG?=
 =?utf-8?Q?QZ/elvz/kTyXSF2c=3D?=
X-Exchange-RoutingPolicyChecked: DJJSy4t5U7QB5X/KpPmsmB5oQG7HbMigYff7DoWvCKvqAvcSgjgpsR/rfC4q5lCHyxiIa5iy7+KnGZjkHzvjBBxTj/epFTzEzo5TWoWw5qS68Tydq61PJ8QuCEUu8e1unxOWD17h8zj5rNEzrTSVk0NIqiFb1xcId2HIW7ks81jg6HGUT+0J2cQPYtkk13edOWD3DhbQVe6RSObABnz3iUVUr/TVihe3H9O8FkaqpmPA+ZQ5Pqj+ZS3UnixR6qKsXpjucaUFayGeRJeYLPrwbVF5OU4hH9b/XF6e2a04uuOxLSYic8oyPrCgAmaCGC4I9kBrUQ4CV/oD+Cex4C+8hA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0177d440-39af-4e56-fd34-08df5572fef1
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:34:10.3264
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IJAB8IHitbkzNn2WKjvwKyVne1VDDzuENOjJa3URYpxThePb4Uf3ao2fEFFL0aqu+DdbMdLaUkXlKwOYlR3dh4ddChrFyvMZs1z4Gk7PJWI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8596
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_133415_098342_095B41B2 
X-CRM114-Status: GOOD (  32.98  )
X-Spam-Score: -5.2 (-----)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

On 12/8/26 11:17 AM, Ben Horgan wrote:
> Hi Reinette,
> 
> Thanks for taking a look. Apologies for adding the extra resctrl context so late.

No problem. 

> 
> On 08/12/2026 17:45, Reinette Chatre wrote:
>> On 12/8/26 8:52 AM, Ben Horgan wrote:
>>> On 22/10/2026 07:23, Ping Li wrote:
>>>> The mon_sel_lock guard class reports -EBUSY when the lock cannot be
>>>> taken, but every other failure path of mpam_mon_sel_lock() returns
>>>> -EIO.
>>>>
>>>> Encode the error with ERR_PTR(-EIO) in the guard class, so that
>>>> ACQUIRE_ERR() reports -EIO as well.
>>>>
>>>> Suggested-by: Ben Horgan <ben.horgan@arm.com>
>>>> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
>>>
>>> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1] I've reworded
>>> the commit message to include a possible user visible effect where resctrl treats unknown errors as
>>> success on monitor read.
>>
>> EBUSY sounds like a temporary failure. rdtgroup_mondata_show() translates EIO as
>> "Error" that indicates a permanent failure while it translates EINVAL to "Unavailable"
>> that indicates something that can recover. 
> 
> The mon_sel_lock can only fail to be taken if the MPAM-Fb interface is being used and the call is in a non-preemptible
> context. This should never happen in the existing code but the error is returned to be defensive against the callers
> being changed or a new interface to MPAM being added. There was previously some consideration of using a perf interface
> which would likely fail the check.
> 
> Given this do you still think a error other than -EIO should be returned for mon_sel_lock failure? If this is thought of
> as being called from an invalid context then -EINVAL makes sense but if its thought of as broken code maybe -EIO is ok.

If I read it right this patch modifies the mon_sel_lock guard (ACQUIRE(mon_sel_lock, ...))
but I do not see how it reaches rdtgroup_mondata_show(). From what I can tell the
monitor reading code (mpam_msmon_read() -> _msmon_read() -> __ris_msmon_read())
calls mpam_mon_sel_lock() directly and __ris_msmon_read() sets m->err = -EIO if 
mpam_mon_sel_lock() fails.

This patch looks like an MPAM internal consistency change where the error code is not
externally visible. Without the resctrl justification this looks fine to me. Considering
this, a Fixes tag may not be needed.

Even so, while trying to understand this I looked closer at the monitor read
implementation and it does look as though mpam_msmon_read() may return -EBUSY 
to resctrl_arch_rmid_read() when the counter is NRDY(?) after the nrdy_usec wait
and retry. This scenario will indeed result in resctrl treating it as success, but
this is not the scenario addressed by this patch.

> 
> What do you think? If you want to go with -EIO but if you want to go with another error code or think this needs more
> discussion then I'll ask Will to drop this patch for the moment.
> 
> 
> If EBUSY indeed implies a recoverable, as in
>> "try again", scenario, then EINVAL may be a better match? Alternatively, rdtgroup_mondata_show()
>> could handle EBUSY just like it handles EINVAL today, by translating it to "Unavailable".
> 
> Is there a reason that resctrl treats unknown error codes on monitor reads the same way as success? Would you consider
> letting unknown error codes just return 'Error'?
> 
I am not aware of a specific reason, I suspect the handling is just focused on what
x86 was known to support at the time this was implemented.

Returning "Error" for an unknown error code sounds fair. That should not make the architecture's
choice of error code matter less though. The text displayed to user space is the only indication
of error encountered by the architecture while the syscall returns the resctrl filesystem error.
The architecture should thus ideally continue to pick an error code that maps to documented 
meaning that fits best, more can surely be added.

btw ... could IS_ERR_OR_NULL() help to simplify this change?

Reinette


