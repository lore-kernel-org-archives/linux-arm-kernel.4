Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA5B606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OsSRUCqb;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqcHTVqL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:CC:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fBium3TBg5B9WmDd6llxseTMazqKzJRlk4h07h4FmWo=; b=OsSRUCqbpGlkNUwXr+pt88side
	zBcG2aIZQf1/W3ijisejzjS9vRdbfAji7peOmhVDlXE7u3bxhcWZuNlvqUJS6wUmi6ngL6QGcrt7W
	vBG6h6IXrU4FpBwpQfH/oj9gVyFg0+u71VQG948A/dptpSe1caDGheniv4UThofBP4dMujlv8wK88
	AXHPi27zQi3AYWJChHcArppbRqP4S80j/Cnex4KbPjfIxKk90nKqqg5vgREMXXsvTt3o78urRC++8
	lmQKNRBZoxvuhDjSCoYVUcADIX4hU+h/2TIguWceUv0JLUaI7ejQajaqom4Lr8JKHEabbSIo/AG3U
	in8LZPnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcST-0000000AESV-3Xyb;
	Wed, 02 Dec 2026 05:00:45 +0000
Received: from mgamail.intel.com ([198.175.65.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSR-0000000AEPa-1dDx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:00:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796187644; x=1827723644;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=fBium3TBg5B9WmDd6llxseTMazqKzJRlk4h07h4FmWo=;
  b=YqcHTVqLUfqDqI7o9yEetYo+lviKbjy31+yrPB7N+gac6NrcTpEAyn/U
   izXvf1pexteRPmbSF8U10zqKHBXeWRb/QTpESHfajMncS+MxOVFPOEMd8
   btTlIGibM6ArQ+ncDkFduafeT4xtxSD7HDBDPl6ARDN8p6cnO89s0Vk55
   0XjezhwVXwc5rjPkdp015HKyqvYoSiLrhsOgHhq3YgrReKf4ilq+N0uUs
   sDzmfsYdmlRCLyxQybKbuBdVeOdyF4b47QCRePpged3gvyTV+DXfEjgRP
   VcDFcDiS5APsn+9JpTccQI5g1peoqj2P+oyQUCAXKMhq6cHQsaDegmD9C
   A==;
X-CSE-ConnectionGUID: jil6/pG0TOmaB2Bx+iPrAQ==
X-CSE-MsgGUID: F2Ya+yLxQliOxSF9MnO7Zg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4999496"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4999496"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:00:41 -0800
X-CSE-ConnectionGUID: HoJLE5NTSZq10XI02OiwGA==
X-CSE-MsgGUID: baZmvgLOT6ySlP26SHbNSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13296171"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:00:40 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:00:39 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 21:00:39 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.6) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:00:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XWn3w9MbvJtoyQkBfiQ83HZjfS6Wq/zeQ8rjx6LDMAaocYN9RBJnbfELEuwoCOz+a0zf0/xrVcB/QcqfYDiBijXxg+97luJXBOadIxMgjE27CqJqgiQULFeM2mY1OcbEOjVaAi7MMcq2ZkjO5FP9QDgsaa0b/K6Q5SlrIroaJ8SbSfwZ7vP3Vf3klW79YvB2IdHbOAf0weZc98Xias5GtM/3E6yEmFOIMxyDoyoC/eCkfjtwn24vOyJWz8FKKMXxVTN/2h813HMNhLOaDWhqmjYrmSn9pgUsZgdhq12ia5EAT0PlMq8qOJdvSVFaaaJzcqMNBNSHJzjSVck3S30MHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fBium3TBg5B9WmDd6llxseTMazqKzJRlk4h07h4FmWo=;
 b=XCtrIvMUllxUZ0I/NaNQ9ounF2hnkGg7hRkqk55S+wJv6dTe+nTODJd2PUly56weHRwiphSNc+52Mr+FriHFBPNaExrpxYp6G6Cex4d8PeKrS6qTZNFvZV9WYzZtfTdNjAMRwOJnD/IUPVVG5me4C9wvVQOa5sGDzR3F1HpLogtkPBbvZKtAFLBzolCWcfGpX1rgMcUetYWxVqQshizmrWlg474oZ6tfH90T7qPsmSabYxsEn4KigMxyDX8s/2G2ZeEOEJ/uxggqcht7+xX/zZVROqq66JbhQF2nFtWdMxrtKc5aNtAmZsAVf1C3XtbyuCrs3Nd4vKvaRxVu5p5PQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by LY0PR11MB041356.namprd11.prod.outlook.com (2603:10b6:404:215::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:00:34 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:00:34 +0000
Message-ID: <5182827e-28e9-4241-a96f-eb42175ec6d3@intel.com>
Date: Tue, 1 Dec 2026 21:00:30 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 12/19] fs/resctrl: Introduce kmode_cpus/kmode_cpus_list
 per rdtgroup
To: Babu Moger <babu.moger@amd.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<bp@alien8.de>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<x86@kernel.org>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <rppt@kernel.org>, <arnd@arndb.de>,
	<kmehltretter@gmail.com>, <dapeng1.mi@linux.intel.com>, <elver@google.com>,
	<enelsonmoore@gmail.com>, <jlayton@kernel.org>, <seanjc@google.com>,
	<ewanhai-oc@zhaoxin.com>, <binbin.wu@linux.intel.com>, <nikunj@amd.com>,
	<ashish.kalra@amd.com>, <peterz@infradead.org>, <superm1@kernel.org>,
	<thomas.lendacky@amd.com>, <prathyushi.nangia@amd.com>,
	<kim.phillips@amd.com>, <ricardo.neri-calderon@linux.intel.com>,
	<darwi@linutronix.de>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <cover.1794437052.git.babu.moger@amd.com>
 <918bff3f72298c9f0925831498237b6ee975a71d.1794437052.git.babu.moger@amd.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <918bff3f72298c9f0925831498237b6ee975a71d.1794437052.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4P222CA0005.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::10) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|LY0PR11MB041356:EE_
X-MS-Office365-Filtering-Correlation-Id: 181fa6ba-e92e-4df8-4c7f-08df503132ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|11063799006|4143699003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: Z6JOCkowDwR0O2fK4zzYcyjb19T5s/M3WV7AaeK+AzPWV9uqA6fdqzbo09bGKzS7syHSIfbtG0jGiaNuiHtt6Z9FUQ9gZUQbCRj1Q5dOLw162KXJwmpiTF9atT3rsJR67Y/FXurF4y2fiqHMmDNnC/Iv0OOajWajAnhcAhkPYibFJuM/gdDwjiGpPMBDg23t2EOKJCT+gsWMLqIexYPseaCiudK1ahl7toF9K54lDKpGrjWqUR+cYY0dkD0sikJZtDi3iK8BrYprHfgcUAoXGjVx8hkVkj47tveYldo3fFiF/i/auyGYANmrUDJFzA3xiFRb34XqJDxSAG0rJLiOTZECArSRZgamYu5Jn/tb56oKf6smmhpSPts+paPiMBqL6CnF34jUrPxDX/q+xHpbg5jRzyzzgtpkPGdJ3QcSpdOqsElrYMDm6Ak29FWtSGuYO2glLnQPz5ubxqA83khoBfeW1QiRWxyXqDvrgHXxDPsN+l7Ao/1sIj+wYjHAlzPvxP3YC4iN3u8My3hSz/c0D8+DpZE1U20WvyaRQPV2q19HP2duPCXX0nH3AdZVSr9NhnrNyA77jpM2VPhgmrFKi3TLV7upnziQIuqTt9NX2Frg6eLmjK5Sb0+LkEAKYy4c
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003)(18002099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d1crMnlyaWcvOXZ6Z0tmU3ovM3R4OWFwaEg4VkNnQkc2cE15RmRGV3NpaVZP?=
 =?utf-8?B?bVo0dGJrYmdTQU5MVmswNEpITGJJOVNzc3RlT0hpQmtraFJSOUZSSzJwb0tI?=
 =?utf-8?B?VzlaUlpHNDhRaGVabGk5K2JiNDdIRDVLVE1MQ054dWN4cGtSYzZtVmxpZGxN?=
 =?utf-8?B?RGZXUUU0N0VKSEZROWJkYUI0TmswQ1FJK21tT242NVJWKytlOHhFdnlPdWJ3?=
 =?utf-8?B?bnNGdGFaVFpjK0ZOSDFQOGZ6NHhoS2Z4ZFNMK2lYYyt1TVVJZHRpRS9GaFBS?=
 =?utf-8?B?aXFEMDJNR1ZSbFFwOEZUTFR2OWFhT3RlWFdlazdXMmJweWNGV3ZvVjlPN0lo?=
 =?utf-8?B?aGR5cFNiNzVQZVN5eC9kUXZTekZyOTNOZTdJTTRMZU9LZWM4WVh4U0pOTXc4?=
 =?utf-8?B?YWM0dlQvUUM1aCtIRjU1TldrQ1VRTjM0dmZ1U2l4Rm9sNHcxQ2czbUM1M0FJ?=
 =?utf-8?B?eVR3eU5mREJDUU1uN2FiNHRvSUJVQzExNEFCYnhhY05ZUDN2d2pHeWJPWXZn?=
 =?utf-8?B?R1RaRldYRUNucThxdEV3aVVWQWljNU04R08zSlF2TlJiMkZjOHhIb2U2Qm1s?=
 =?utf-8?B?U2JrS2dYSGZQc0dWRCtZalhWdW93dW02Y0I2TGwwNzlVZnluS2F2Q0F5OSt0?=
 =?utf-8?B?OFJrL1FTV1hhTVJMdDhEYU5YZTVMZzFnWVRZVEpVZ1NUbWFUNGFqRU1OSEh2?=
 =?utf-8?B?RHQ5MWQzUmtIZUUrNWhUZ3l6dHZFWUF5K25kbWY5Ni92aU81ZVV1QmszL0VI?=
 =?utf-8?B?TFF6VTM1RGd0dGF2L1QxR2RaNGM4RVM0VWU4R2RpY0F6VTAwZUxiMXJ3SWlK?=
 =?utf-8?B?R3dsaU5rNG5EeGJ2eTV1M2JoSXVua2h5Y1l4SSt3TVpYdDlXWldXNGJ6Z3JH?=
 =?utf-8?B?L2N6M3QrYm55S2lBdUlVbEhLZnBQNmRhSVM5Z1Jod3Z2RkVIZVBQd1ZzeTNx?=
 =?utf-8?B?WldGTGhhcUdCTWhkTDRyd2ExU3JKRHBVWC8vUDZhNmxXaE81NnMzRUoyenZ6?=
 =?utf-8?B?bHQ0a1piMHZVem9UWk00WnEwY2lzM29aR1BKSTNXbDdRQlFiUWJpdzJ5UFQv?=
 =?utf-8?B?cHY0QmJnZVJDeTI3SUdybDdQakhLbDUrNGFnRUJlWU0wZWo2cmlDZkRwSnJZ?=
 =?utf-8?B?WW9aYTc2bG9FOGhyMlloQzdaenhzZjg0RXlVS3d1RWZDQ3VTYUprMkZ5T3Nt?=
 =?utf-8?B?RWRkeUVWK3pXV0lTU1UyMjJHaWd2akRrd2lIQ2dXTzlxbTBrTTIwbUFaN21s?=
 =?utf-8?B?UVNNSE1KZDNpQ2hqYWljSVYrUlh0Y0NoQk1rMVlTUmhPaDh4Zy9VMXpQanZQ?=
 =?utf-8?B?TUdqSFY3QnJmd1JlS2xCalp3RVJKOWpNNnJTVVJwZi9PY0FpbGJjQkY2ZVpP?=
 =?utf-8?B?cXBYZDQ2MHVQczZVajhLMzVqVWJ4bjFUYW5MYmJDQS8xczJoYUl0RkNUZEpz?=
 =?utf-8?B?d0xtQ0k0STNzWkhaOFRBNHBQMklXMThSZlZqVUlLUllnMWN5WU4vTHdwVG1M?=
 =?utf-8?B?YU1iYytYQ2xLRnFIb3RFbjRuWUpYTGUxcGtNZVlNUVdPYklxbnVJcmxrMURa?=
 =?utf-8?B?WDNSOFYzeE5FbGIrNWFsUUc0RHIxQXVkRGRWbGxlTmhBdUwxTFBqZnJQNGVn?=
 =?utf-8?B?VXZ4ODgySTdwS0ZUL0JweXp0dUJLMmNQdlpua3p4RzRrbEZtaEYrZnJIR0wy?=
 =?utf-8?B?Uk1GbWZRd25FaG5kODcyYkc2Yi95b0hFRmhCeXRBM3ZhWnR3L2R4VmkzVWFJ?=
 =?utf-8?B?eTZESUt1NGdkanFubTM2WlR0QzNvTDBCZmNTbklpTWFXMEtWUVNzWE9nVnhF?=
 =?utf-8?B?ZzRhOFB4dWRvQnZ3b0h3UXFNTGdwOVk1SUdCVHRrblpJWk5lclRFdUF4Q0F2?=
 =?utf-8?B?N1VVajFEL3JKbHM5enpVcEk3MEVGOEZ5VURvRlpVNlZEaHpFTThtQk1OTFpT?=
 =?utf-8?B?UWFXR3pTa2lFbUQraTNKK2Y0VDRZUTl4K0phbTlGWDY4TVgwU213eWJHcFZE?=
 =?utf-8?B?cGl3dlpPSVZGZ09ydFFoY2lGcndBeG1xV25yVTVsZ2VKaHJTOUJOL0lDNTlK?=
 =?utf-8?B?SkVWekdaVFFhVCthQk1uaE5TaFcrbjlKN0dWWktwa0JCNndnYU4xaTRpVVJY?=
 =?utf-8?B?U0xqWkkwZ0NNcFkwUWNzd21La3VtVzIydzBQVUhRN0FaNkROWXJpWGVYa2c1?=
 =?utf-8?B?dnRzWVNFaEVLWitac0doNHlGRkpJcWl1RmVjWW1mZDFHVHRFdko1b3c1dXhC?=
 =?utf-8?B?d25SNDFycFZXY3R4djlTR0Rha2hwOGlPakcremtaR1NOQVR2bmd5dDBZVVBj?=
 =?utf-8?B?UVVUd3UvWVZFdzVFWXBMR3NhZ2QzYUtJZWFIMGh5RHZBdFp5cUluejNZY1dq?=
 =?utf-8?Q?LQPu/nXAqTLlVaec=3D?=
X-Exchange-RoutingPolicyChecked: IIqSvrYmh7hybr3Sa75LJRNXt071dwurc0M7ye9Y2MX4zEoCQQd2OxWQI6cdWksuBUnpWhaJ3WQDZYHaDD0AePzU77JVC0wORoAZiEFTLtlTj+H6EzClw7s+xrOIjCnXbfvQu850PORmRGrSx/W2eAKa4TMfXJfn4N40BjwATi33byqih8r3LXrY5UO1hIa0v1l4Gg9jrxWEwMVqh07CrrG6p4RRkOijCt60WRs44OOd6/EYyJvUQYMcO9YnBTrYNAbzn8VbJr6xpkOoaFUpUDGLeW52HgMcN2pZYj1fkjI0b69lxzH7BaJRPRcfv1jX4eewCSpuVtXjkBJzsOIv5w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 181fa6ba-e92e-4df8-4c7f-08df503132ab
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:00:34.5951
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z+kwBCTA9ZmRGNz3jrkJbAlhlkV483IhtSsax/5T1PB7RINu1bStgFsrgfCByjJKsgDi02sbYFWFzmXsMSmsHH6rVGILoTrCu1HgeGrv6JQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB041356
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210043_555941_A7465226 
X-CRM114-Status: GOOD (  28.18  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Babu,

On 11/11/26 2:44 PM, Babu Moger wrote:
> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode allows CPUs to use different
> CLOSID and/or RMID associations when transitioning from user mode to kernel

(same comments as before)

> mode. When active, it is enabled or disabled on a per-CPU basis through a
> backing resource group.
> 
> Add kmode_cpus and kmode_cpus_list to display the CPUs in a resource group
> backing the active kernel mode.

This does not sound right. Without this feature each resource group could
have CPUs assigned via the cpus/cpus_list files. "the CPUs in a
resource group" reads as though it refers to these CPUs?

> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---

...

> ---
>  fs/resctrl/internal.h |  3 +++
>  fs/resctrl/rdtgroup.c | 43 +++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 46 insertions(+)
> 
> diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
> index 909511e985a1..a473b408dd9d 100644
> --- a/fs/resctrl/internal.h
> +++ b/fs/resctrl/internal.h
> @@ -216,6 +216,8 @@ struct mongroup {
>   * @mon:			mongroup related data
>   * @mode:			mode of resource group
>   * @mba_mbps_event:		input monitoring event id when mba_sc is enabled
> + * @kmode_cpu_mask:		list CPUs in the group when backing the active
> + *				RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode

This sounds a bit awkward. There is already a rdtgroup::cpu_mask and above
as it is worded creates confusion between these two masks. Although, as noted in
patch #6 this member can just move to struct resctrl_kmode_cfg.

>   * @plr:			pseudo-locked region
>   */
>  struct rdtgroup {
> @@ -229,6 +231,7 @@ struct rdtgroup {
>  	struct mongroup			mon;
>  	enum rdtgrp_mode		mode;
>  	enum resctrl_event_id		mba_mbps_event;
> +	struct cpumask			kmode_cpu_mask;
>  	struct pseudo_lock_region	*plr;
>  };
>  
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index 9235f094245c..16f68f4317ef 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -390,6 +390,32 @@ static int rdtgroup_cpus_show(struct kernfs_open_file *of,
>  	return ret;
>  }
>  
> +/*
> + * Display CPU mask of the kernel mode backing the resource group.

This does not sound right. How about:
	Display the CPUs on which the RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode
	is enabled.

> + * Supports both "kmode_cpus" (bitmap format) and "kmode_cpus_list"
> + * (range list format); the output format is selected accordingly.
> + *
> + * Returns -ENOENT on error.

Please be consistent with existing code. For example,
	Return: 0 on success, or -ENOENT if the group was removed or does not
	back the active RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode.

> + */
> +static int rdtgroup_kmode_cpus_show(struct kernfs_open_file *of,
> +				    struct seq_file *s, void *v)
> +{
> +	struct rdtgroup *rdtgrp;
> +	int ret = 0;
> +
> +	rdtgrp = rdtgroup_kn_lock_live(of->kn);
> +
> +	/* Verify the group is the active kernel mode backing group */

This comment does not address the request to document the synchronization
issue mentioned in
	https://lore.kernel.org/lkml/0096fb82-4104-429a-bd69-7f733624c664@intel.com/


	/*
	 * Hiding the file does not wait for a reader blocked on
	 * rdtgroup_mutex. By the time the mutex is acquired, the kernel
	 * mode may have been deactivated or moved to a different group.
	 */

This also does not address the consistency issue raised during v6 discussion:
	https://lore.kernel.org/lkml/f7a56c83-b732-4959-9f31-6273d25963d1@intel.com/
you fixed rdtgroup_kmode_global_deactivate() in this version but the same issue appears
in multiple places in this series (rdtgroup_has_kmode_global(), rdtgroup_rename()),
including below where resctrl_kmode_cfg::rdtgrp is used as synonym for
"RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled".

Since this check is needed multiple places, perhaps a helper is needed? How about
something like;

	static bool rdtgroup_backs_kmode_global(struct rdtgroup *rdtgrp)
	{
		return resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU &&
			resctrl_kmode.rdtgrp == rdtgrp;
	}

> +	if (!rdtgrp || rdtgrp != resctrl_kmode.rdtgrp)

rdtgroup_kn_lock_live() returns NULL on failure and before it does so it
prints an error to last_cmd_status. There is no error that accompanies the
"rdtgrp != resctrl_kmode.rdtgrp" check so if that causes the file read to
fail the read will return ENOENT but last_cmd_status will return "ok".

> +		ret = -ENOENT;
> +	else
> +		seq_printf(s, is_cpu_list(of) ? "%*pbl\n" : "%*pb\n",
> +			   cpumask_pr_args(&rdtgrp->kmode_cpu_mask));
> +	rdtgroup_kn_unlock(of->kn);
> +
> +	return ret;
> +}

Reinette

