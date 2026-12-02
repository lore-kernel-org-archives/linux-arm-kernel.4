Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182B6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 04:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KTshskXW;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XtBWQqRg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:CC:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IS4EUITtyV4r83avyYZb+RIIP/+7lWIWsJ+DpKu8a/Y=; b=KTshskXWaJFxB2gi8RgNd27mgd
	5BavCRBaoss+z34dCXTcQrg8X/eb9ksnTyPkH6zOkhjtm9cuHOdw/uMcQ3iXUPCxjpMQJ27OVov6B
	5FONuo0XWr185yN4KlARo7qM6T6QAzEEPgq+7WEuDmMvBrAcFS+NrBDZBv7JuBVheIsUd2SwuEoEl
	bZOc9OMUQ4sq29Z9GYHlnLq5McSd2Tn+Q58yrBoru16838dm9KQV4F6+XwFO0PXhrY818Ekqa8PIS
	PLIIVQPwwl3SHuG+J+fTxEPa/gbPuhwtPCiKCE8Kz251ThbpDA2Tgmeb0i4I2g23sGqx1EKsaLcr8
	WQ5uC1VA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcMK-0000000ADfl-2QWg;
	Wed, 02 Dec 2026 04:54:24 +0000
Received: from mgamail.intel.com ([192.198.163.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcMI-0000000ADfP-0yOn
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 04:54:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796187262; x=1827723262;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=IS4EUITtyV4r83avyYZb+RIIP/+7lWIWsJ+DpKu8a/Y=;
  b=XtBWQqRgUHHPAq0dWEYHNt7iqaXKLAupYbCw+a/fJBrq6PUwCdNkQZIw
   95rzfLNbmWvbfYKzfUi3Sm90/o6wac0pCvbBeqxHfSQvehebs8HmvvtYM
   q6ZqRwQxIgCWnpSvmKs8xpPLiCIYSEaPDlRQsop3ynfuEjXpZWVNpdsEr
   +qDrCUscUNpGSW9H1ORJf9wohcZb8j7FMnigQL5004FnZyvZ0hYZs4qMY
   9nxZ4h3r+eAoK/EUI3HPIoX8nr65PiLrjvrEKPg75dSB3mBEtsQ78GCkx
   hijfYdvuwNuxQQo6LX1Ja6xs6mDLHKA4cGPcpM1M1ok4CG53oUq0N4mzt
   A==;
X-CSE-ConnectionGUID: 0tDUvVJfR4eUPfnyyns5QA==
X-CSE-MsgGUID: pqsJ66olSCq3amJ9Fxz+SQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4978100"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4978100"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:54:21 -0800
X-CSE-ConnectionGUID: wRts4uutQEuvaArvJxxrTw==
X-CSE-MsgGUID: /MHJtiKzRBS6B9GQ+JHiKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13800254"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:54:21 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:54:20 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 20:54:20 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.63) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:54:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jozkxKTEZ3RSNsiODZANc4vrhsLtpzcAOqh0Se78LjXtqVr6Pdlpg6w9VZrn9XK2N4PnZsJag18i1FxhjmPuHlCLauoC1v4zXqlH+aELaJZr55zS24dWfNPUf1pay4lffjEddmOFSniJlbmPD15DIOB2qU6v6Q2Frvb3RPwL46E+kGb68sq7FO1TJqaV7SHE+/L/OUN0cxAxVeKmbJvaadsRlho0d2yGvr5tGtV40J/2a9WHrDqlntBh2g+HZvYu1KTPupL13l4dPcqFNdb8FrEIWXCqVZemN/3siabviETk3YYU4QzvZSeKEsAg7ApBaApLdK2fcMWU+AOrs9irBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IS4EUITtyV4r83avyYZb+RIIP/+7lWIWsJ+DpKu8a/Y=;
 b=ExJB3SdUnPrQNIXSF0BjcKbJaDRd4P/T13RZcxbESiPciIuT2Y7s6cTZnTmfTM2ikLkomhVAVIORbCoF+O/8FGSi/sFB8RMBKjsWSNxLP9spss7wfcqJQRZGioO16VWcNXkuln0K7idciAezimBOGH0dUG9u76Q5XWO9kd6jVkLgAGjm4YwP3r44tf0Vh5P/5QbRrWhBx3UtIrMyMIPbUGuTU4YO188HyTHgoiQWnymxirqPjG0omxXkupYgYa6eSRreGO0wjXiJe14LLfY3Ej+J6pxR2sqf5sdM7N2+KQfWlDijIdHaKXo1h6fvjqZmma84VAl7Oy9izynIIu/x6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by LV2PR11MB472797.namprd11.prod.outlook.com (2603:10b6:404:302::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 04:54:13 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:54:13 +0000
Message-ID: <29f43167-b74d-4b6c-93d3-0af22140e345@intel.com>
Date: Tue, 1 Dec 2026 20:54:09 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 09/19] fs/resctrl: Rearrange top-level files in info
 directory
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
 <fe6f1e9ce6d812c1801115266720eef07831d6e0.1794437052.git.babu.moger@amd.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <fe6f1e9ce6d812c1801115266720eef07831d6e0.1794437052.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0165.namprd04.prod.outlook.com
 (2603:10b6:303:85::20) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|LV2PR11MB472797:EE_
X-MS-Office365-Filtering-Correlation-Id: eb4ad9ba-ae6b-44d1-571c-08df50304f59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022075727099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: NWARyu4FIGV8cKMWtY44WljLNMasadDNG4iFxxaVkuSQ6l6AxGJKkXHWGS13UcLc2YoJHlQY2EoeqOPUAUntviAj7Z/QpA/iOo20P870uFXY9x5pRANU2MJfhGK3FHwqrawo6HOA8KHOeqJVyIcqTcL6BAySd+kwABiML1abP2KpoF54SWex8ybtZ2t2vuhSYnGeJIXHcNlDlU1JrDQoEHWjZ/Q1YBn5SP10EUn1Ovvxex3558FKmQK066my5JyIhN0fB8ggPNXG1Au3G9QZd1xW/KwF2SpAan2vrctRaJX9J3dbAnMc0jqpMVMBz6nTnSGkddujoPn3WVGRFIk7LS00HK/2sZesa4HHbgi0iwo3nv28TFyvFeK1TH2RooUK0ZM3jUJzgwQulgMKRC6rr1JcShTF6/Gv1kVlLabKj12nZ+1a12BXrE4zKOQK1KGQr7DSMV9n8Uas+/ltksrWnVD1IO5nLBvmn2fdW/s4jDTk6wT20fXDJL/zYhDr/8sxVfbYyrvAK+oN+9AIPpPCPogbfLnWSz+nhYM8pdH92ziMs4wJ2HUtxkvypXUm65JTyzMU2Xevj0rMsT1hE2QM7IDN536GO4Umci/H909MWSgWsbg84RVNoyc7tdEjulmgufN/FUrLkCw8h1o9q5YVllF82YvqalzBpqaMk3Sd4cI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Vkg1TmU0U3RVREtCaTB4cFZSWndBWXJVQUZDYTdCN3puMjYvQWgyZmttMUlW?=
 =?utf-8?B?cEwra2syWVhOUU5nVXBCUzhVcDNEeE5QWHVoQ2IxTGxWQnRDaE5haWtJeWpz?=
 =?utf-8?B?aHVIZ0xNV2RlaDI5SUhiOFptd2VLSXY3cWUrczlnTGNWUDFRMXB4eGJkK2Iw?=
 =?utf-8?B?V2x5Q1Y4ZklwRU1pVWxBWW91Ykw5SE43VEl6WnBvTlRiVFIxTGQ4aHZEdVZn?=
 =?utf-8?B?VThiQWJtd0pHYWdlaXRTbElSQ0s0UklPQUY5dWRINTJlcEVSTE92dkZVQkJK?=
 =?utf-8?B?TXVZckhoVDBTWC9WOStFNzFwUGNXTFZTRWVNanlTYzJsM2ZIN3J1ckpoTlB1?=
 =?utf-8?B?WDY3ZDdYTnorelZNRUZnWjhRT3hRR0hIWDBJa3MyMnlsVWNWdWV2aFhRNmVX?=
 =?utf-8?B?bllrbndvM1JaR0ZOOFJPbm8wTGdGZUZ5bC9qcWZwMFowbUpBazJYaUhON0ZQ?=
 =?utf-8?B?Y3BhTUx3dUhCdHpOalVsT21FdExuU0hRWXJPck9tWFhrSHF3aWpicFdLQ21Q?=
 =?utf-8?B?Sm9mN1J1TVdIUEFQc05vVVBwa2UwZnBLZXRkQ3NhdFEwYXlDc3FEK2lPWUtH?=
 =?utf-8?B?REVXTTNSVXdEQnZEcHo1U3lYdlRpZExFenFXQ0xYOC80SVFSSVNSRHdpVG9O?=
 =?utf-8?B?UXdLUWxXbDVrbWQ5aStxYkR3T0RucEY5YUlnYzcxR01zMnNkNjNkaXY4Njhj?=
 =?utf-8?B?TWRRY0Nob0dwSnNUd2psWjF2Vk5XU0x5UDR5enp5dDJMKzdWbDljc2xmaVZl?=
 =?utf-8?B?Y3B4TTMwWmlvYkdQQ2VvbnBvUjlhN3JmakJHUTlKRXJWSnB5QXZFV3hJcFpO?=
 =?utf-8?B?NDM4Y3NyK2VpVHNvRGI4VnZHUFNyQVBDZG9kR0lWUjJRV1pLMDJZU2ttdDZP?=
 =?utf-8?B?R2N6amhyZHV5VDhVb0ZVSSs1c1NmdkVFT1Q3SWVFZHhvZjdDRW8zeUIxRHRT?=
 =?utf-8?B?REQydnV1ZGxpRUxPZkVjbS9hSzNJYmVZKzY5N2JSMjNVZFlSb0ovZ0NtNzRu?=
 =?utf-8?B?SldlQ05MQTRCckdaTUI0d0M3ckpKUnpsWXMyRWRUUXdrWFp6TENuS2JtNEVm?=
 =?utf-8?B?T3QrOXRYR1VPOVZISnVHOG14cE5HeUk0c2t0dUJoY2pYUlhtNEhBNXUrb2Qz?=
 =?utf-8?B?WS9sOFMzYWNGSG90N0FiS3lSUGVVazAzdW9ONDV6bDJmQ0ZaMzB6MlpxTk0y?=
 =?utf-8?B?NTFHd01TV0hiTktNUWNZcysveFc0Q0JUd2hVRy9oMExYQlhkUjdnVHpPZUtN?=
 =?utf-8?B?VldITUJaSll6RVVJOVBrT0RTOUp4dHcvdXRPTVFlSnNrUEF1M3JjaXJpRE5J?=
 =?utf-8?B?aUNwUUo5L09iNEdmcnNqVWxnWVNraWdRQWRkcG5ab1YzRWp5VUhYZnFBa2xU?=
 =?utf-8?B?eDNaRE9Mb3lPZkx4NStURzBwNlRLVDZVZ0ZsQXdaSi96c1lEMmJXWXlvRUFa?=
 =?utf-8?B?eCtOS25mc1AxWEpmclZzY0l1MXhTZTJ3a3JtSFRkWTlKME1oWGJEZllHdUFY?=
 =?utf-8?B?MU9EY3VHeCtrcGhuRERuUVRNNEcrU2Q3Z2Vpd2tYTzRxeU1QVCtCSzZZM2Nk?=
 =?utf-8?B?R0hlSmc3N1ZVMUlXMVlKVlpRdWJld1RRYXhXaWRiR1lwbTlXbmsrV0ZPdkla?=
 =?utf-8?B?NWhJQ1BPV3c1SVRRcUp6YW5SWVo3bUFlMkhBMVRsci9QVFpnbW5xV1BHRVcw?=
 =?utf-8?B?eG8vbk5xRkpXekE2cDQzbHRmNGpJNTNZUFlPM1RVeGQ4Z041UG9ySW9ab2lo?=
 =?utf-8?B?WnJJMVd5c2wvRDhvc1dBMUJXTFROTnVWV3ZvL1d2VGJSS0ZHc0xaZ2FSbGVx?=
 =?utf-8?B?eWZTQk1Oc1J0a05SYzFPRzNrb1EyL0U2c2Z0OElsTTdyUXpOd05yK3o1bGRV?=
 =?utf-8?B?ZlhUMmR0b2ZmYnZMajdBNjFVckpXU1I2c2kzbXY4Z3RFQWUrVXhmOTY3VHdB?=
 =?utf-8?B?QkVwSGk5aVNNMi9ZOGs1SW5qdCtESSttT05NeHdNb0FsWTkrU2UzUVcwYXgw?=
 =?utf-8?B?cWJmZ0FvRE5oem9BaDEvVFlNRFZENGVWSTBndzFJcGZRT3dta2hkVVBacWJI?=
 =?utf-8?B?TlJqMFFrN0Z4c2swa2NFZEdXS0syc0pVdlV6bm9teStOenFRZXdQUHpWZTBz?=
 =?utf-8?B?eklQZmd6QWtZRnJPWkpNV21SOVlpMXQzU2dMRm0wdWhFOGk2cTVNVWVTblNm?=
 =?utf-8?B?QkIyb3BKRmJWWHZLckM1elRIVjdNVWRNNzU1dVFDb2ZndFFUaFlMZHpqcjJV?=
 =?utf-8?B?NEdFVFdCcTMwYmhiSmV5SEZaN0pwMTJyV09Va3JYUGlUV3pQbElMby9KNk9M?=
 =?utf-8?B?M0RBVE1hSjRSdk5HTExicSs1Z21TN3JMeWRlbnBtRVpCNU9SNFhmN2FISzM2?=
 =?utf-8?Q?WYbCgRNDFMOUaHZE=3D?=
X-Exchange-RoutingPolicyChecked: AW3boSjHuKs3nAd2op+ZBPNvqMnISnFehhxrO0mQhgoPfBQx+StfvDCATt3UzTSpCHJqie54hZb1FjYoII5+O0OFDH4+OQoKC8Y/iXjB6bhPCELF3PUDHwuBV/WhT64YqGSqtShKFx+bnHzdcQPGokFVs/79WokPyCjNZSwLE7FTHjpXQx7ggFHkuWcH93KdJoWge6trYfHkUOjt0ZzSlFU1JXh4gDGCkrDkH02qzPToccjPHZzqUMD62ModOgiydxDknQ3wB7J4C03nbdOOGt9edpgzSeAe84M7Gb7qQaXCGKn9rGO41yzgK2+nlPtxIVrqRsiOZOlbuDgOUXpoLA==
X-MS-Exchange-CrossTenant-Network-Message-Id: eb4ad9ba-ae6b-44d1-571c-08df50304f59
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:54:13.0951
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: giwLJK7RI6YW+aoZ47CqHPzBbLNexqI+FM99xiXpA4Xz1xSXNNWO7EzyDr8wC72ecY6cM+IYvs9CUULcWET9krt/0mgMyE7h08GBEf4OkdM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB472797
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_205422_294670_1B84571B 
X-CRM114-Status: GOOD (  26.11  )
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
> The "last_cmd_status" file reports the status of the last command
> executed by the resctrl subsystem. Since it is documented after all
> other files in the info directory, it is easy to overlook.

No. This just makes up this strange reason to justify a change that
is actually needed by this series. The _actual_ reason is that the
documentation contains "Finally, in the top level of the "info" directory
there is a file named "last_cmd_status"", so it's written as if that is the
last and only top-level file. Since this series introduces more top-level
info files the existing structure needs to change to support that. 

> 
> Create a dedicated section for top-level files in the info directory
> and move the "last_cmd_status" documentation there.

Needs motivation _why_ this change is needed.

Consider:
  The resctrl documentation describes the "info" directory's files
  directory by directory and closes with "Finally, in the top level of the
  "info" directory there is a file named "last_cmd_status"." The text
  assumes that "last_cmd_status" is the only file in the top level of the
  "info" directory, leaving no place to document another one.

  Add a section for the files in the top level of the "info" directory, in
  preparation for documenting additional top-level files. 

> 
> Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---
> v7:  New patch to move the last_cmd_status in new section.
> ---
>  Documentation/filesystems/resctrl.rst | 29 +++++++++++++++++----------
>  1 file changed, 18 insertions(+), 11 deletions(-)
> 
> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
> index d13a4998ee7e..2d672bbb69be 100644
> --- a/Documentation/filesystems/resctrl.rst
> +++ b/Documentation/filesystems/resctrl.rst
> @@ -529,18 +529,25 @@ with the following files:
>  The upper bound for how many "CTRL_MON" + "MON" can be created
>  is the smaller of the L3_MON and PERF_PKG_MON "num_rmids" values.
>  
> -Finally, in the top level of the "info" directory there is a file
> -named "last_cmd_status". This is reset with every "command" issued
> -via the file system (making new directories or writing to any of the
> -control files). If the command was successful, it will read as "ok".
> -If the command failed, it will provide more information that can be
> -conveyed in the error returns from file operations. E.g.

Reading this I believe the original text has a typo:
"more information that can be conveyed" -> "more information than can be conveyed"

This patch just copies it as-is but this seems like a good time to fix this.
If you agree, could you please add the fix as well as a mention in the
changelog ("Fix the description to say that the file provides more
information "than" can be conveyed in the error returns.")

Reinette

