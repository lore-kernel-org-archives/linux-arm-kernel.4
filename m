Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67E6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eNGAReOQ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OLmy0L3z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:CC:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cZWl+EjjEievlfSLX+pv/RO8enW2L+o4gTVcGo6R/oQ=; b=eNGAReOQdELP6LL996VYrSlTuW
	MNCDfkGczcEnUtmoQ+GrZ+7jnNZyo0Qw2Uo4K5MrGHwCLnoyz6Fqjj4D/sFOHSNmrRwndA1DKKW3V
	/ioSbMRn0qKoVmb4ymubVoVVk9xk5JAXM2wIykLSi1ezBJEj7l35e1rlyPelhilauyf2j3qwgdhoT
	JBmpyMn95Gk5IMeIUYbAT6RK3G/yuHdG3mHUJFDdkp1D532kq2EA8phjCX/yo25TJ9UI7aXXYLUUM
	nwGtwuAHB6RcqCxsxTD9BkXKhUI5Th/3KLMGRidNSFx3n1xMWEXAypImrNgteaZKPlbSugTmkO1KY
	vPckChDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaz2e-00000009pZO-0LwZ;
	Tue, 08 Dec 2026 17:31:53 +0000
Received: from mgamail.intel.com ([198.175.65.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaz2Y-00000009pWj-0H3x
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:31:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796751106; x=1828287106;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=cZWl+EjjEievlfSLX+pv/RO8enW2L+o4gTVcGo6R/oQ=;
  b=OLmy0L3zD921OGG6cZxE3HtTTtu7p/0W86/InLTjToOzUA1dLg9Tnvm4
   hsByeA/yiXdO/fxkwuKIXFvfdii95BIAilaoT0hr9nKQNqelDm+jHxESm
   19G3XISUhD81gy7EBsgd/Z9Z2PFCiLRjagfsXeSe+oyp/YEZAjSTH1CVG
   i2H93FGdWVoxJQ1iJOVRLP0gybL8kteioZM3xuFlNhlxwuD6vVg1stFRI
   HEgSoON7EM2oUVxd3ztqZEwOgkZHKV8yPlgB8LJxhTzqWrIYwPvbsgd+m
   eRCfxh/ZeuSbx9g4Cc173miVkOSyJzc8J7N+ZsO8ls45lrfmaKg8I+aTw
   w==;
X-CSE-ConnectionGUID: PBeY/j9ZSoyA2CqW4tbkVw==
X-CSE-MsgGUID: +YELELOgR5Sq1e6X1kS7ZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5620021"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5620021"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:31:45 -0800
X-CSE-ConnectionGUID: bNnYB5LVRDmf2fAreK9TwQ==
X-CSE-MsgGUID: WtHdGyvnRhKY/M+AQlhFvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15530268"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:31:45 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 09:31:44 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 09:31:44 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.60) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 09:31:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ipk7uChFTlfzVnPWYKBQCdGt+QfvP2/stE566979IuiOwXN94/fHnZCtzHOa33u0hN9ddr4v4YPgwTKJmW8eroZONCAl8QcA5AdE94hCgMzWmLALoPzOV2rbHKpjARULpRbS9PfKY4StfUzq9l/5AoFsnBGF8dzdTPoSN4F7IRLlxomUm+N8EYKXWcKLDS/QVMTFOWxMP6HyayM60q4uE2y4QyCZvsVoTElcuT83DNP7P0o6dgZreRXCWeFX/DKaBLSyx9M/WjcxFzJ/KIl6kjQOwjGGmxiISzJpqRN9Id0+0T2VeBnnKf7zBQX7tWE8UvrAqJT2pHzgQzP4mmEkxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cZWl+EjjEievlfSLX+pv/RO8enW2L+o4gTVcGo6R/oQ=;
 b=bIeK966sfQA9H6m4mKweG/nTi3ix8qK69QXwgFEGglg+hOIeXWmWr1drRJdgjh9WDdLnvVZONzadlh88kvn+YoUMidcZYqfvSqRtSpmGpWSzMoFdSVaLfJdJ/gk1gq76Z/A+EL5G0kntz3nPxv0O72aCuH3BXOmka83yrA6wYJB816VISlsYnM0N9FcZ0MnSocquMToXg/yxpT9FiDkjiLEohYO3D9idwXusEdb4BE1+DNFdOkUNYOI6beXGjaufYou2ZN1ygv5kxE2jcYbreGDG+Ax9E4OzS3/M+MWhFXxf8uJ3C52pTOKLzkLLRXz9BWFacpME5VBOkccys1zz3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by MN0PR11MB6111.namprd11.prod.outlook.com (2603:10b6:208:3cd::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:31:35 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:31:34 +0000
Message-ID: <31f73110-39ba-4069-bc2f-3ab1a352b28d@intel.com>
Date: Tue, 8 Dec 2026 09:31:31 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 14/19] fs/resctrl: Deactivate kernel mode when the
 group is removed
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
 <6fd68005ba028de370e1bb68058823dab1a42867.1794437052.git.babu.moger@amd.com>
 <1066de2a-d7af-432a-8b8d-c036a973668d@intel.com>
 <8e2aff89-0223-4f7d-b05e-f5815c1c2c5e@amd.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <8e2aff89-0223-4f7d-b05e-f5815c1c2c5e@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0102.namprd04.prod.outlook.com
 (2603:10b6:303:83::17) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|MN0PR11MB6111:EE_
X-MS-Office365-Filtering-Correlation-Id: 89fa28c4-84d5-404b-38c3-08df55511b05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261028144727099003|261021121427099003|56012099006|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261102123227099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: IRGwM+KTPb9KzOpgR4k1Ib8jRfraJjwRXVm/Pcvc6Y7OAEh7ycy9baaE4p8/wDZ3/gkXNJg8q+uVz+PtHbzrJiP4hCVKZKEmlH6hJTmlpWIUr8my5mvqi08SWUwu4NdK/dj+LIugqEP+ly/4fJ+Z4X8FFnUiVBF7/46RpPf2weKCEunisajHDIF7oWTuDW9oo6ZFldXh3YCV7K59QKIL01REjkMineESQKHwbiIhVs62E80/f+vxEiXgNKffgiGCFL957PkCw6zELVZLGDR+T6aMhqmatZTClqt1x8cOzI6000+LkvL03s2O+7EFtO1wOjH5mjJp07uJ5zf8tN5GVXYTLqMgAENTt2KXcDArWwctAowjCdDM8yRbqSKkiDgvvCQYkVLrp6+HbNHm8LsWos2f+lfDV4J8azaZpKECnXSkydEdsKnKadY+Y6i+CZa+pHlvYboAMoFHF1m1ySLt5n6m1FhQHq5qe3rBkVrg4NY1+Hc92FoUUS+q1WhRymdsjdVUG7Qy3GEW2Lq9OaK8C7Y+4pzu80n8d71Yq0lbWXH+10llskrmjLRnqjZT2llkCZY22DV0hDbTJlFvdnifswdNmn0PTF46p+3NoCnmExjAeO0iDnBwRssigBdwIwOW
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261021121427099003)(56012099006)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261102123227099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RVhINitSUnZVbE1nbldqbU5SeVV0SXBRSkZpKytBRlNnZFJHaXI5UmZxRDNy?=
 =?utf-8?B?YzkyalZKVkFBaGZHZVdnb3BPZGdTUGRPZnhRczBwVWdZVEljeUhaQmxpcVFR?=
 =?utf-8?B?dlVNY0grMDAxTEg3UUlyRFlIYUtKT1VvTTlRdXJuUWVzTlcrMDZ5c2pDU1BD?=
 =?utf-8?B?SnlLY2YwcGN6MEZ6OWRCaERINWdZNUoxMDVPZDJhKzgva294MGVFRktVT3BN?=
 =?utf-8?B?Nk0rQXZKTWs0ZGJMcXZDYnBvWlpGS2w2MWR6L2R6MDFDOEFvTEpSdWQzQkNG?=
 =?utf-8?B?VUpPZDNFTVMrdTNZekhaSnhUVzdFOXRxTzM2aGNhSkFKUFhYMSsrK2grWHM0?=
 =?utf-8?B?dStSekFMTkJPU2pMVlBTNnZNYVNMS25PcGNkQWFUUkM2cWZYaFZrajJEYWNI?=
 =?utf-8?B?WlZUUjdHM1RnREFvRnoxNFFKWDA0TktOV1puQktPV2tXaTQrYzdabEFjcVZu?=
 =?utf-8?B?bGxoTzJHTWkwVmtvM1ozeWhzQTJlWFpHSi9sRTl6MDg2MGd3d2F5dEJZeTV5?=
 =?utf-8?B?bUVhOCtOZndHeWxjREpLSXBpOWVHeElJU3RiSk9SWHJlS01rZ3Q1RTZ5dGpt?=
 =?utf-8?B?empxd05PMDZyK3FTamRWNUZvWk1aaVVUaWxSRXA3RStSNzV6dUhFMm81R1Rj?=
 =?utf-8?B?UmlBMWl4ZXN4TFpKWFJxVjJYc0dzRGllSy90N2xtenNONmV2MW9EVEhYdzdj?=
 =?utf-8?B?OXF4VGlXKythODgzczdIOFNNUGpBWlFRREE1dHhaTGtkYy8vOGpKakljYXFP?=
 =?utf-8?B?WmswUFVRNHBVUEd2RGRYam5scFpXUFkzTEFGY2dBSVRkME56b0oyWkRLTFVD?=
 =?utf-8?B?eHJWNEp0TDMweEVITnJnYXNTS0dHVkkxR1NVQ1cxWDhmVFBnTTc5YVE0eDlu?=
 =?utf-8?B?ZTdObnVKajUxMHVOU0s4a1dMQ0JhcGdTc2hjQklyRUw2dGxpbEJVaFhJazA0?=
 =?utf-8?B?eld0SmxqTFN3RWNqRG5XZnhhczhtM1pOU3pZVHYxQXFrU1NGTTZORVptdzk4?=
 =?utf-8?B?YW5CdFg4ZWlaVDROTmNMRmxXQ3FTNzVEblJMUW1CZjRJK0F4K0tKcFg1bjFh?=
 =?utf-8?B?bVBObjFvWDNGeGUwWExGVEdEeXpQbXhQTGJwMUIwTFhWL0hyRUxlWDh0NjRO?=
 =?utf-8?B?cXBiMnl1bnRWSVZ6QzZFbFVPQVpRTVRWVjFsWnRCVnFsQTZ2OWNlNzJwQU13?=
 =?utf-8?B?QWd6UWVJM2lTNGowZTBtM1NuRTYrS3BpWXZyVjhraDY1RFZOY29rd3k0cUdy?=
 =?utf-8?B?NUFTaE9Ic1AyVTJXelBVamNXVVEzd2N2b2tHSHVUVEdaMDlLa0FoT3JoeWlS?=
 =?utf-8?B?bHVLTjVhaldDaTJnSjdrV2dwQ3IzT2xOUXpiZ3BvZ3liWkNtdkpEeHp3Q0tO?=
 =?utf-8?B?MnFUcS85QVVMS25haUVLek15RUFaKzR5TDZOek1oK1g0MUk5Z2FPUU45YU1y?=
 =?utf-8?B?c3A4eU1vUllueXZBYXZ3bXFBR2xKckFuc3NIQzRjZEFvT0YranJWamM5dTR4?=
 =?utf-8?B?dGZnQXYzWks3dnhRQUtWeXVxMEh5TzZERnlMU2V2U1J6UFNBU1N5K05RT2xM?=
 =?utf-8?B?S0pOLzBmL0pldmFXQUdMclM2MWhXajNZZXIyNm11aW5iRm9COVRWOGI0YWlp?=
 =?utf-8?B?T2tzQmxaY25LUHBaaGcwUlNpMlZUUWN1Q0Y1dTh3Mm1hR251QkRNM3RqNVdD?=
 =?utf-8?B?Q2J4dk5uVk5sbExKZnpON1hpaFNidWx2MHlWdDVjZk9rUkpBaHNONnJaR2JK?=
 =?utf-8?B?UzFGZDAza2pnRThVQzkyeUExbEppWGh2M05FdkVNNjdPZHl1dmNPY0tlMG1h?=
 =?utf-8?B?Mk1SMThGR0NYbjIzeWpYcDYyTUVCTVkzMS83UUw1QU1YL0M0THV3TXlDbXpv?=
 =?utf-8?B?bHdsbG1TMnEyWnFJQzBiaHk0Z05TRjBCMXlySVU3NGVyalAvc3puc244NEFi?=
 =?utf-8?B?eDdvaDFtTTVPcnNRVnhrREVFMFBoVnRHS1BqVmliRytxMm1UdHVtRnh5WGFl?=
 =?utf-8?B?Z3RMZzFjOUNoTzRjVE5FMGdFQUVuNXM0ZHdrc3V1cGlMTGxQeDZtTHZ0VUhy?=
 =?utf-8?B?VE9xSWNQSm1hRWRSSXlwTXZ0Njh4Szhpai9BVVdHUnFkZm9mTi9mYkk1eTlW?=
 =?utf-8?B?dFZYYmZRVmY1VGswcWpnbXRzYVRtWEZsQmJYSWRkUmxvcWZOMHg0SkdwQkta?=
 =?utf-8?B?ZDJRQktsU2JGTHEwWVN0UzRyaURCejFudGtmbEsvZkZuNUFjZWRBd0JOME5v?=
 =?utf-8?B?eFl5MDYvV2FIYmt0cU1HRHpuazdHRWhobUxFbzBwbHg1N01YRDF1SlhMN2Jq?=
 =?utf-8?B?eW9KanNZT09DNGR6OWsrUTYvNmVycEdkTXl4amNLRGNhcmY0K1pKQmFEL0Ur?=
 =?utf-8?Q?33m0rkzUHOEzLmYU=3D?=
X-Exchange-RoutingPolicyChecked: cBaE5EfuLM1dL81uRTYBc3RWKwE0T2qqitMZKGSW6SQJkamHqU55IRTfq5nuglgdnWQ/r8zlZ75MZk70Qt1VmwS363gDBFsy6vbayP1wmtwDGW/F7wQDKjO3xKV3UkA0dnAtIfDbWdsdq0Z6Hlb/m8vsLe5UXJVH7XVrNpyHQJ9QBUO6rjjdMh/8P6w5j5N+HWgM5fHss6HaYM2pDuwTvZlR0xi4wpYbGvg/t3Dmo2y8e2C5MLmpKdMCvN4YzwJCyHYn/lfAV7h04QbBMZ8KnShshiXO/U8si+yAF9+ZuzZbynJvs4FDji9SfAmzugDl6CWieQ9DOEO2adgjp2D/dw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 89fa28c4-84d5-404b-38c3-08df55511b05
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:31:34.6222
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AIB7Glie1i5E3haGjaFOHBjORc4U9Ar5mz97ooIvGvig+NrVR7PjDYA1q+WxJvJr5KJzmVa0cf5v9KD8EH+6+rgXX+UH6Q7ndGdtRu6PRf8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6111
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_093148_217020_9CDB362F 
X-CRM114-Status: GOOD (  22.91  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Babu,

On 12/8/26 8:30 AM, Babu Moger wrote:
> On 12/1/26 23:03, Reinette Chatre wrote:
>> On 11/11/26 2:44 PM, Babu Moger wrote:

>>> When the backing group is removed, the configured kernel mode settings are
>>> no longer valid. Deactivate the kernel mode and restore it to
>>> RESCTRL_INHERIT_USER, the default mode in which kernel work inherits the
>>> user task's CLOSID and/or RMID.
>>
>> I am not able to find the explanation you planned to add about *why* this
>> behavior is different from other typical resctrl flows that move a removed
>> resource group's assignment to the default resource group:
>>
>>     https://lore.kernel.org/lkml/71285fd5-6094-4114-a0f0-7d55c049edd9@amd.com/
>>
> 
> How about this?
> 
> "fs/resctrl: Deactivate kernel mode when the backing group is removed
> 
> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs kernel work using
> the CLOSID and/or RMID of its backing group on the CPUs where the mode
> is enabled.
> 
> The backing group can be removed, and resctrl can be unmounted. The
> mode can remain active only while it refers to a valid group. Once the
> group is removed, kernel work must use the allocation and monitoring
> settings of the user task, as it does with RESCTRL_INHERIT_USER.

Missed opportunity here to highlight the contract: 
"can remain active only while it refers to a valid group" leads straight
to "so it must be deactivated", which by definition means RESCTRL_INHERIT_USER.

instead this is a vague "must use ... settings of the user task".

> 
> When the backing group is removed or resctrl is unmounted, reset the

It can help to highlight why "unmounted" is the same case (since unmounting
tears down resource groups).

> configuration on all online CPUs to the default state. Resetting all
> online CPUs is necessary to keep the kernel mode state consistent
> across the system. Then make RESCTRL_INHERIT_USER the active mode with

"Resetting all online CPUs ..." is very vague. This can be specific to
highlight the problem being solved here, which is that CPUs on which the mode
was disabled through kmode_cpus still hold the removed group's CLOSID and RMID,
and those IDs can be reused by a new group?

> the default group as its backing group.

RESCTRL_INHERIT_USER has no backing group.

> 
> The mode is not moved to the default group because the user selected

Babu, please, imperative ... always.

> the configuration for the removed group, not for the default group."

Final paragraph just re-states the decision without actually motivating it.

> 

Example changelog, please improve:

  The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs kernel work with the
  CLOSID and/or RMID of its backing resource group, and can thus only be
  active while that group exists. The user can remove the backing group, and
  unmounting resctrl tears down all resource groups. The mode must be
  deactivated when its backing group is removed, which makes
  RESCTRL_INHERIT_USER the active kernel mode.

  Deactivate the RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode when its backing group
  is removed or resctrl is unmounted, and restore the defaults of its parameters.
  Reset the kernel mode on all online CPUs, including those on which the mode was
  disabled, so that no CPU keeps the CLOSID or RMID of the removed group.

  Do not assign the default resource group to the mode instead. A task must
  belong to a resource group and is thus moved to the default group when its
  group is removed, but kernel work does not need a resource group:
  RESCTRL_INHERIT_USER is how kernel work runs without one, and is how the
  system behaves before any kernel mode is activated. Assigning the default
  group would make kernel work use allocations and monitoring that the user
  never selected for it.

Reinette

