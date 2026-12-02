Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED5A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=taUJ/Qk4;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JfAnBUFb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:CC:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EoWzYNRfSPuUt4JJ/wXXkdtBIEo8/gTnu4Yldrg9syE=; b=taUJ/Qk4YgLwajVQXtSkmvp27b
	+tUMn/9FQhocYjRCf6aZYiUdSZg1SLTWRaM++zKQsNrXArQQKA5/zbGg3Mm7PdO67q41NM4ch4YDb
	8WfBPuWlUvAG6s5f6/ZmJCc0PvEyETMygfar/Rm65zVyKCRZjb+8YFm/R+3kGkTDu+kY3oZHfM1P4
	28Lxn0nuxOFMZpq/aJSMBGOdqVGVmrcEeUMbGdG9f9Xdgqb+RsHGKD8TCXl2Ojd3tIffsnE6+rjLO
	OjVVnvCKd8f7fnqWspK16r1rmRZjSpoR5zZVDQbkFWaZ5ea9zJdsUyjZUeHXNl7SHyg48NvOKDVIG
	osMYiIsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcZ5-0000000AGrl-1cli;
	Wed, 02 Dec 2026 05:07:35 +0000
Received: from mgamail.intel.com ([198.175.65.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcZ3-0000000AGrF-1rLc
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:07:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796188053; x=1827724053;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=EoWzYNRfSPuUt4JJ/wXXkdtBIEo8/gTnu4Yldrg9syE=;
  b=JfAnBUFboiEKP6+nTM6R800vPRlkMICu7y6LsuqnsWDJqkDNf7HCQiMd
   fL3U1OIzSYDDa79ND+SBT/X3Fo+e3Cz31bIHWDLGozEBWmguPXSDyRbNE
   x1M7pUWvLXB01LC7Qcaq4HeZCx7wwp79hWeRyWqpoAF7uEKPP26qWG8t4
   LTWWpAH+gJ2fwf0VHTvzKEJrPApcg4vrwJYomKcA8vuZc5HvfojLxsBVn
   /MyKy3cUMNWkzmrYNU92DvJn1ti9GPu9vFRVx8w1Ckx4XvnQGxK4nL4MS
   KGE01ltMPt4bRpsAnvzgK5OX7v9kU+J4yLTEoBSCS+HKWWyTHLBAC4qef
   A==;
X-CSE-ConnectionGUID: SW/2O5AhTl61ggjvcJXQyg==
X-CSE-MsgGUID: cY0SumcbS3qND8epMZkYHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5004234"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5004234"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:07:20 -0800
X-CSE-ConnectionGUID: e6A2J3pGQ8m33P1+qvRGwg==
X-CSE-MsgGUID: n6Hwern+SW+mux2AOGd2pw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13919754"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:07:19 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:07:18 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 21:07:18 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.53) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:07:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xRFeb6UKLo2vsiMEJl1rw4pvGKYrqWxtcEj3W0CMWoClFA1uC3WnThXeGItNrzTW9YSGO0LiTNhtlKtLmnWo12nyMV8xmh72LviNeUJJ2J5wLMr08AzByZNaqSiaHSpVI8vuEz91HK0UDg6P63mdZ1jBJnes6KgkjUJ6KmcLevLZa8r9WJsKsEDHnjrtGQxklE5uI86g8xtoBDvKjU7BP2MJRBt0FjxPU+R4/uLZc141R2P9qek4btaOrKiSxUkH3wsdIPCB0m4Us1BVPT/aXkI6Hh7dbnVetXafGZDKEIFRJH17LTpqZ95uz/76XGoEtRD1VyasMAuTiFhk5SBqbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EoWzYNRfSPuUt4JJ/wXXkdtBIEo8/gTnu4Yldrg9syE=;
 b=SO+7JjDXilff7UzeqDgKrYmuU1dEQSVWunYnWH0dcUqj/Et12BP/mqY2pgYXJQgUZuIUtP5rFtNfQPehK2zoPRlgglACXDHpw0k3IntS1eKkUQK/rcPVZQPPijlcmSNHEM6w9ZbX8Nw/uGRV0gQ/m2sCr+m9m9zXGCcrhRi7RkI4l+Iyrzj+fCnp/ccN7n32DrO9OIob2PzUNjcWYm68tWcLvf/13vkUT143PwO7Tf6lyEc5EzhUdFcvsTMV32QYEGywPvGpV5KlBKNNDM2KU9hxnMQ8TQcifjVqMfTjqT8WS5LI11oR0NPBRfcZqreWMgFNquvec86X2Ef4VIzTnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by LY0PR11MB041356.namprd11.prod.outlook.com (2603:10b6:404:215::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:07:13 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:07:13 +0000
Message-ID: <319aacfa-8dd0-4c1b-8e1a-99b9af60564f@intel.com>
Date: Tue, 1 Dec 2026 21:07:09 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 16/19] fs/resctrl: Reject mode changes for groups
 backing kernel mode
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
 <582409f73650a18edc594c2c40e14b404b0d25b8.1794437052.git.babu.moger@amd.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <582409f73650a18edc594c2c40e14b404b0d25b8.1794437052.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0078.namprd03.prod.outlook.com
 (2603:10b6:303:b6::23) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|LY0PR11MB041356:EE_
X-MS-Office365-Filtering-Correlation-Id: 14439298-d8ab-4117-2fa5-08df5032203c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|11063799006|4143699003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: f5tIBfrb5i+u6Gx++x0vXg7bacwQRcbZDQrew3OTvJ4bFq1NtG/TGBwKj2uguCZuKj7F1MuumzJS6cWDqS+d2KUAtjm3pvZO9SsCDsY601ZT0+4Qk+O5hFZw3hBC17knwqMeiLcu4+5mfcc1V+XZufFOzwTgkq+wIe1Bh8Cfptp6xXCpBeXQme9lv3yJ6QFpFmG3ou9u5DKWPf+3rrEdDbRVTBwKZU559ep3ZHBHDnNhDyq7pjXnDwl/UlP71EnVpoMW3djPGyGw3j4MMkvKr5K0Kg0cMiTMliREusk93d8dC/OfYtyr/rlXcx/0FVnbOvW7yREd/fiE4sx9v9npPSgha6qggRhNwKdqwnAOn21lWYXow6auXjKdDmrZW1yOg4nMQzS21b+4pmcsKc3UclCCaqYCl6BKg19HLnSb9kaOdIIyYjOyrYzbEm7H1nWww/tmmNDudPOQt1KhQwGY4oVAp7MwMXqmslL4KJcdQEHRk8xBD5RPJjyoLjW+vjfZ9AuvcN23hlMednMT3BDuxQiDgs1EdhHJcHbAQZ0t/rJdqyQOtm1BxlK8RNHQIj8smGvLLVKHLBYqWU71KqKJ4tSy+Wt3P1l6HMgC79Mqn10CNJw3Pzix5awLkyWrRXYntuUJ+eLSFiGHd1o678qcyS8mgVrRLIziSwDJGwQUS9w=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OUpIeE9LQVZKSlpseU05V3V4QnF0RkI4N3RIM2MyR2lHVXF2cTQ0T0ZLZXJt?=
 =?utf-8?B?ZFdVSzMwZXVwb2Y4TElaRXNETXNEemxmNE9POUpTb2JhYmUwaUx1NmlieEpp?=
 =?utf-8?B?ZisvaDB3RkhpL25CZ1I2eWgxcGFmck5Ya3ZFYmR5YS9USVY4NE1scHdpK1FC?=
 =?utf-8?B?UElQb2Q3L05JRjFLNzlkNlZzNklIbWYvcFFOTDJOcFZDNUVxVkNuOEdBTFVn?=
 =?utf-8?B?ejNkZzdHZkNwUDlFdk9aeTVtK0YxdXpUVVk0NGRxdGx1d0lLdC9Ka1BtRzI0?=
 =?utf-8?B?aVJyOEZmQ3RoZ3VNWTR2Ull6YnNrY0VlS1VsM2M5UWNyN2FYYnBJMGNhSGFL?=
 =?utf-8?B?Sm55cHROUGJtQjhmRlZoOTNWdkk3NlZ3UURhTm1VbUJxcDNrNHBsZ1g3amw4?=
 =?utf-8?B?SVl6Vm9sVU5pd2V5RzhtajF4NDNwU3JBaGJUMUJVSndkRC81bFljUEsvUXEr?=
 =?utf-8?B?amZJTkYxbnFnTDRDQUFwemlHOWp1L2J5ajFrWDNmNWhsMG5UQVVlTS9Pejkr?=
 =?utf-8?B?SjM2SWVucmlGTy9Cc0RLdVowblJlbFNXVVJkeTZvVHZVYUMvSE9UdEJWeVZ1?=
 =?utf-8?B?ckt5Mjc0VFdrRmprZy9IcjZpOTVQMDUrcE5KVzUxcllwWjh1c1NMdEpLM2RR?=
 =?utf-8?B?alFGU290aGs4ZWR6OWdDb20yejJwSkNhVEV1YUwwaEJXVjNVSHMwK2F3NnU4?=
 =?utf-8?B?RGZnTTJhV3VCL0lmK3FOVFFsTDV1SWF3cUx5VnhBdjh3YkpFd3owcTY0cjRn?=
 =?utf-8?B?VmVSY3ltMGtVd3g2QXIzdXpJclJvK29CUG4xdTdLYWNQVWtuT2NXY1VQaHpz?=
 =?utf-8?B?NHE1TDVuWlZwL0cxQzlNZXNWdVp5cCszTzIzS3hndnIxU1RMNTNEOFVobXhz?=
 =?utf-8?B?ck9DN3hHOUIrYWgzRk5rN1hkUlVpUDBjMzRLZFhMMzlpVFlObEFWYVpwMll2?=
 =?utf-8?B?T0htMkJJdWFtUUxxUjBNa2tHM0xUd21PRzJodVVONkdweW1keTBBN1JDbzM4?=
 =?utf-8?B?cFo2bFlCaEh1MExiMVh4OUptTDlhSkNWQVZqQmcxS0RYN2x0SU9oLzBmZDdO?=
 =?utf-8?B?Zm1EdjZFTk1jMk5wS0RBQ0xTODhoaHlSd25Pd1RpbGxoNUhIMGpRNEVENDJn?=
 =?utf-8?B?Vld5ZzFBRkN6MnFkRWdLUFpYMk1RcENVS1BhQUNNbkpIOUd3N2NpV2pTUGRC?=
 =?utf-8?B?clhkMmZyN2xvUk1iR3N3b1NmbUtyTGs5MEhQd1Q3SkZERHpjeUQ5b2tWOTFC?=
 =?utf-8?B?emUxY2k1Rm1VTk9wUkp3TXQ5bUd4TmF2SUI2R1grMnJkMFdyeXE0d2lTLzRT?=
 =?utf-8?B?T2haYW95VE1UOHJCSUJjRU4zTUFzcHFlUW45Y0FDd0ZsUzJ0b011eHhxck1J?=
 =?utf-8?B?REIyQ1dMZW9uVHBBUHJ1UzdYQStTaWJhOE5Wa3NXTTU0bFFWUjU5ZTUzMmt1?=
 =?utf-8?B?VHNGVHJnWjRrTytPOGdNaVl1dkdBSGFmZndxTm9BcjBOdTJPWVRSNzlzWXpN?=
 =?utf-8?B?TmROTjZQNUhwelNXZndRYnJyaVdmc0x0QVhROGpDUHd0U2NoSlBrRi9MQ3NO?=
 =?utf-8?B?VW9JMTFQTTVOT1ZkcitOVUl3QTdIT1haZTZ3dGZRcUxwSGNpQ0l0T2FjeUI5?=
 =?utf-8?B?RFRqMEJHNXpUZDBVdG9JWWpBaU5iWXBQSlBwWnZBRENhR3NDZU5xcVp4YjdF?=
 =?utf-8?B?TmlwTU1NZVRuRUVMZ1dkaXBYTkdFSDZPZitUYTJ0Q2c1aEVnMTBPaFdWek05?=
 =?utf-8?B?Mit1WDJwZktDOWVuU1ZrOHlJS0ZHL3BBQksvL05BdEs4MXZQb0N4UkVhb2Qr?=
 =?utf-8?B?SUFHR3E1SStmMXBxeWFBZ0RzaFNpaFZ5N0Y2c1d6SWpHNitoT2dDaW9mKzl4?=
 =?utf-8?B?b3dtemlDUU1lSGc3dUhkSTN4ZVo4OU9Wb1BoQ1RrK0I0VHZJS1hYZC9teHE1?=
 =?utf-8?B?Qlk5UWFpelJuVnN1V3k5a3lqcHZDSUVRdmJzZk1VWjBON1ROczJHZjRpTlM4?=
 =?utf-8?B?ajhQRkdPZW4wZURzNUgxRW8xU3J2eGZ6NUU1UWpkdlBCbkZDMVdDdSswM3ZT?=
 =?utf-8?B?TTZWc2pldjBaR1JXUEo4Zm1MWWhFVGh2MTBCU1E2NFQvVTQ3cTI5aUJlQmtM?=
 =?utf-8?B?dXhNTFdtamR2TkkyNFczaHBBZ1hLdFJXNmRiTENhL3AvQU9KQkp1SS9kN2tM?=
 =?utf-8?B?OHIrczJtM0p2L0d2SldkRTUxTlRLSG1TRzB2dWt2UjZtK1BPTktiV0ZRVldU?=
 =?utf-8?B?RkdjdGEvRW1KT2QwR0FmbVJIc3hQcWNYYkJoS2tlK2x0bGpFK2Uydm1zSHRN?=
 =?utf-8?B?R3M1bzhSWkdKMGViTURWNDFid0UrOHh4VWRNZXRCaWxOSFB4YmtjSFFwYm9L?=
 =?utf-8?Q?3flewrYSzIQ2SfYs=3D?=
X-Exchange-RoutingPolicyChecked: ACOWiOKwGm7Leti4XUgPFVQAZlBkR38MuBIR982bm5pv1MlMOITkUyBcIF3tCrSp+Si0PyN9/cQeoYEW5xUzqpb7PYQ+uIdpoZOQ9/CCC9sZWVcznVLJyg53h050dxXxszLy37bcG+kcQ5iGIFaeMVIxzjbPZli9Oje8Hjnebe115plRed7xXwRhjlP266pCfy73UWZi9G/w1F3Rd+YkT9EzU8apaB8EeECip8oAR2WdHMKbodX3vrtgCiufgr7pP328zsOZzVj15RoHdnUYxY9Q3iu4nZQAVc7tqOrVD3iBTQgPREEg9wBao3VwtiVVctqVYbASbTRr7c9ZOUnffA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 14439298-d8ab-4117-2fa5-08df5032203c
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:07:13.1153
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Nlm/c3cMk1sdnNrh1XwKZ5WNdF45MqmvkVnMJkeESCCrk+LzxZ8+PPXtdX9cMWUzP8YJQOiXsAB0Fy6a0xBu7hVHOvz3YZGaik5Id7p59uw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB041356
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210733_559143_0B1C392E 
X-CRM114-Status: GOOD (  20.12  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Babu,

On 11/11/26 2:44 PM, Babu Moger wrote:
> ---
>  fs/resctrl/rdtgroup.c | 40 ++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 40 insertions(+)
> 
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index 872755532fb4..1ad169e714a4 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -1994,6 +1994,27 @@ static bool rdtgroup_mode_test_exclusive(struct rdtgroup *rdtgrp)
>  	return true;
>  }
>  
> +/* True when @rdtgrp or one of its monitor groups backs the kernel mode. */
> +static bool rdtgroup_has_kmode_global(struct rdtgroup *rdtgrp)
> +{
> +	struct rdtgroup *child;
> +
> +	if (!resctrl_kmode.rdtgrp)
> +		return false;

Another instance of resctrl_kmode_cfg::rdtgroup used as synonym of RESCTRL_GLOBAL_ENABLE_PER_CPU

> +
> +	if (resctrl_kmode.rdtgrp == rdtgrp)
> +		return true;
> +
> +	if (rdtgrp->type != RDTCTRL_GROUP)
> +		return false;
> +
> +	list_for_each_entry(child, &rdtgrp->mon.crdtgrp_list, mon.crdtgrp_list)
> +		if (child == resctrl_kmode.rdtgrp)
> +			return true;
> +
> +	return false;
> +}
> +
>  /*
>   * rdtgroup_mode_write - Modify the resource group's mode
>   */
> @@ -2034,6 +2055,12 @@ static ssize_t rdtgroup_mode_write(struct kernfs_open_file *of,
>  		goto out;
>  	}
>  
> +	if (rdtgroup_has_kmode_global(rdtgrp)) {
> +		rdt_last_cmd_puts("Cannot change mode for kernel mode backing group\n");
> +		ret = -EINVAL;
> +		goto out;
> +	}
> +
>  	if (!strcmp(buf, "shareable")) {
>  		if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP) {
>  			ret = rdtgroup_locksetup_exit(rdtgrp);
> @@ -4922,6 +4949,19 @@ static int rdtgroup_rename(struct kernfs_node *kn,
>  		goto out;
>  	}
>  
> +	/*
> +	 * Changing the parent of a group backing the active kernel mode changes
> +	 * the effective CLOSID and/or RMID configuration applied to kernel work.
> +	 * Reject such moves and require kernel mode to be reconfigured explicitly
> +	 * instead.
> +	 */
> +	if (rdtgrp == resctrl_kmode.rdtgrp &&

... and another.

> +	    rdtgrp->mon.parent != new_prdtgrp) {
> +		rdt_last_cmd_puts("Cannot move a group that backs kernel mode\n");
> +		ret = -EPERM;
> +		goto out;
> +	}
> +
>  	/*
>  	 * Allocate the cpumask for use in mongrp_reparent() to avoid the
>  	 * possibility of failing to allocate it after kernfs_rename() has

Reinette

