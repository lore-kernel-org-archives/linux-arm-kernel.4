Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26F1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NZUENBKj;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XIsqecN2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:Subject
	:Date:Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xnSQb4mATPjiVdBQk8w2cNoV+kZQYl3oIiweKZe1BmI=; b=NZUENBKjueHQYdYd93RP1RdvVF
	w7HW1kOOPqPpCrBDuHgxYpSPzBrS6KcV0bX/PmbY7PWMTSqyMi6DF29j4fs1J8zZm9pZIYH5R+UBY
	567IG00dMLUouwR9X83dQo6NaF46dsclKBAssG2u1JZOwJrHIS0dZnRPaPi/3D7vLVwlpZiQtrPWM
	O5g+j7+lC4IlcfZAXKAHSs8wRSAmokf0nz1jaKqZbKmuFWJHpWKkj5e+IRScpMCzPIOuE1948ORn5
	aI35tvQX2MZk4TNG7L10015TDdQd5OluXvp1Uug79cvd2FH407L/YwD6U8tJ0vbyX4aE00b+otSKj
	Fzy/B2OQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbTU-00000007oxm-08PA;
	Mon, 21 Dec 2026 11:22:40 +0000
Received: from mgamail.intel.com ([192.198.163.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbTR-00000007oxN-0bGy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:22:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797852158; x=1829388158;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=xnSQb4mATPjiVdBQk8w2cNoV+kZQYl3oIiweKZe1BmI=;
  b=XIsqecN2LOjvZzGByE1nZnmwwa02pxMbp8r2shfQJ1RfyZDWWZFDFxri
   Uq+zEYn/7g+xhOZG0lgAubJN3x7WZMDdsTIHNFx6pcJ1LMB9POZXMYAmW
   QEhKv5OvV6REt+keHXaJGZbtNbFCrxn8KgZc6QXW/5LGHCXRTDTbZTm+e
   ndysRA8DhdCnZOr8h0VbwJmBB1mx16afZpqySZp1L6II9VKGRpZWZgX6z
   kODaOoqreNJIFyNxyRICk24fI+p8w0/+vB+rZhxsGcVNS/hCJEl+rx+b0
   mNO4ZoD5UxTYJEbKB1MkC78DsI5GJ4dPCzX/7EOu/3JDxx2MeHjcLMZ3l
   g==;
X-CSE-ConnectionGUID: vmym3X8+SFyqkFXd83KC3w==
X-CSE-MsgGUID: XdPegkqlQuWCXjK2ToGXLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6945311"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6945311"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 03:22:35 -0800
X-CSE-ConnectionGUID: 8fOKlO14SvGN16wcxo28Ow==
X-CSE-MsgGUID: cMq6jNCvRCacRN/8XTNUVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18965231"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 03:22:34 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 03:22:33 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 03:22:33 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.66) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 03:22:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e8oap2/N1+6KM7xzvxItWzRg7JZ4FTQ1yDQJ8DtfmBC8u8Yq/MquO7EwPO552lAUDNwx+mdkBk7pHTM9F/zHm24R92Drc3NACjEkUC1Df+tbwR50zXSicgThuUbzYIlU4KfLSzUUVbqQRdqo1vOQ8hYmGpBYuF9KbViBQtBoZzDhgszRBREslrMF5pMEqSKgBVsqv7ok+9k+AvJjTqnwuczPXpnmYAGw3Frw0GTPr5uVC7UsROyyHtYPST2PBQSF6BYyafzIFjl2JJrhVhzrT/fpqdA1WY8LxPabu9xTuFKXmIrpKWXqFOpU+s5UiJBTzN0CjrR5VIza/k6IE8yL/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xnSQb4mATPjiVdBQk8w2cNoV+kZQYl3oIiweKZe1BmI=;
 b=BCTLqcXPUurnvG/Uq0sCwLNVkOFN+ef+YtO+JLzK87B7GSit1xpTADxf9+A7ExA/9m8ibe8fEYckrMrBiQUoyQYIWp1irYK0/SHJozSLtX27D3RLSHI1gdNBv4WqsSt9E8ryIpHB6dukSni33r//cxDvzu2xvCyGNF42p6JgYp5u9klkarTEpRP7byBQFNBURAJCCAwtv2a0fErObH/+8Wa3MBB0iL7OvIBKvNI80rgpTqkxWmyJxQbjaMiwwRwU8l9aobh++9euSTbORinMzQmUPDOAApsuzZleeq5PDe76hQPDL2XAUWWtiOw1ko9BZQdyXAVWPVgJNLIHZGgnhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by MW4PR11MB6888.namprd11.prod.outlook.com (2603:10b6:303:22d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:30 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 11:22:29 +0000
Message-ID: <81ea35db-db4e-4ae7-9550-506b5357e046@intel.com>
Date: Mon, 21 Dec 2026 13:22:25 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: sdhci-of-ma35d1: check pins_default before
 pinctrl_select_state()
To: Junlin Li <junlin_0118@163.com>, Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>, Ulf Hansson <ulfh@kernel.org>,
	<linux-mmc@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
References: <20261208143408.2157112-1-junlin_0118@163.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261208143408.2157112-1-junlin_0118@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0208.eurprd04.prod.outlook.com
 (2603:10a6:10:28d::33) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|MW4PR11MB6888:EE_
X-MS-Office365-Filtering-Correlation-Id: 6751ece3-87d0-4600-2ff5-08df5f54b311
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|11063799006|56012099006|10067099003|22082099003|18002099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: HlQiXw8+lh7kV4QIqUMKPWOmnHVHdaANOPZBj+7U2YnJzEEo9Ea3o1uHBOzcN4P4eXnm8NrphTA9FZ3yBerECK10uSoCD5VKV8L8htPEF45TCNW4hsmHsClpfG3w6V5B2uJcX9dq1/ty2TTcDYm8d6EeHXHMCxMECw4fFNQMpYx5tSY4AK02M3ZtjErBNJNxarMwCbZLXNTaMItEejcW/hGymtm++zoytAp8CgK1Ffy9AAEWeytC7N6hgIF/+reFarzSpwCGnr4dhUZsdDYLEkUeh/rmrODnsQFK+UAFAglQRvjyyFeS0XrO6l00CRAWbTvpnTfi0lftp6mdO9OJ9zKTbQQKASxSS4OglpoVbYtEh0Lensdf+E+itpf2PUfxNjedD0FMXH7aLf0ouWWxodWtV+2YgZyzuF1SXHyIw9odBI0x8SWG+TM/Kl8DCwvBe7ULy299Kr6K5kiFrKhbF1gpRMNBFiRjkmVWC325XGDze197JRtu8nzsHhbrtINfEfV/09f516uRlk+tG815YeOnYPXjqykwiOOSgGV/sdaQ3iRnNMjvxM2A5U8ZvmZemfh5AJzymPRy//9pvjf2QRjva0Hr19Ik6Th+sOkws5jklxaqNPA04OJDw/RwAIRrbE+IOmqtoQfbPOgePhkpO1NRzA3JMDdJ8tuVSmunzI4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(10067099003)(22082099003)(18002099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?STN4Tmx3SnVGaHlwWmtHQkhZeU1ZM3R2cm9rOEN3Z2p2UkNjMkljOHJEc0hs?=
 =?utf-8?B?Q3dMOWtPd1h2VFdJYWVmNEs1LzVidG9KOXhBZVl2MHRJWnpPVmg5T3hFM0lE?=
 =?utf-8?B?N0xOZkhyaXE0V0tmd2ExY3EvWVlTdFhVWHJXM0RKdXlUdmVoY1lLd0lrdmtK?=
 =?utf-8?B?RTBWc0pMNlVqc1g3OGROa3FobDQwc3p1UzA3aUhONkxiQkdSRmZMMjRkK0lH?=
 =?utf-8?B?WXVHcnBhSkJRNDZBZVlhSGdwbFJXYXhXQ2I3K1hXdHZPZWpaSVF3ejhPeGFJ?=
 =?utf-8?B?eVQwSDRxUVE4c1pPempXZERFNmJONGR2QjlxeUpmWWtmYzl6Y0pJckVOQzFp?=
 =?utf-8?B?VDJmUVRJMUxudnlZU2diN1BhcWpSbXA3Q0hvSUhvMEtKVG5TTzNaTnBMTnBw?=
 =?utf-8?B?ZkhLb0gwd21sMVoxMlF1b3U5aFcxQ0ltam9FZldmMG9SUlFvSUhVdnlSQVp4?=
 =?utf-8?B?SG9PdmFNVm43MVJ1WUtDWnFLQitJN2J0SDVlYWpwb2Qwd0lmVnZGQTE0NU16?=
 =?utf-8?B?TzZnYXhqZjdVYnNMOHh5dWNtcmw2UXByZTRudC8yb0xYRVJmTnQwRlNlaGow?=
 =?utf-8?B?VVBTanJINlJ4cUdXbTlhSEJmNjNBZSsvUVBOYUZSN0pCc2tsV2x2RVVYTENh?=
 =?utf-8?B?NGJvem16MXQwOGFQcUNUSHRtUVByWFdodlF0dWdHckp5UWE4S2o3blhYMUg2?=
 =?utf-8?B?dGt4UzZzYkNTb05IbmVoNGlmWEN1Q3cwcU5mb0tqYWQzM0VrMzZBMkxnRnc4?=
 =?utf-8?B?dE16YXQxYXBtb2RoZThwQzNmNWN6OEJMenZTcGFtWkk1cHUzd2R5V0cvRGpu?=
 =?utf-8?B?WURvS1AxVmtxTHVrM2M5WFVqM1hJOWJFRWx1MzNtc25DYzdZb1NybHZBZW81?=
 =?utf-8?B?NUl6ZERtOWVKV3I4WVMyOFVVUzB6cC9iUU5sd3VkQlRhaDhHWEhVYW9MZGJw?=
 =?utf-8?B?Nk4rMkxYOTFPVzI4OWJCQlVpdUlxV1NOQ2tuakhZMkZLL2xsN09wNDlTZ1VN?=
 =?utf-8?B?dDlpbTZIUVpoMUJSZGZTZVJQK0NXRnUxZWk2QjJKQVpld29odHQzNjdMSUlJ?=
 =?utf-8?B?N2xIK3RIMGg0SjJJcmZDdUcwN0hwMFBidk90MFJFMDYyRjBQQmluTlNVQlNO?=
 =?utf-8?B?T2lWZWpaR0dJSTJGMU5NRHZBQ1BONUpnLzNzVGIxYzQ3RCt5WEFqa01PbjJS?=
 =?utf-8?B?NDNiRlVIUW9qam1kbGN4aVV5Tyt6Y2g2aHJIL2tBdmFMTmlodzh1TndQTlZ6?=
 =?utf-8?B?Nk9SeS9FNTVHVnhLRTdBYkFQREFEKzZzNFJqYUdOQ0hqVEVsd296aVFmUmZu?=
 =?utf-8?B?a3Y5REU0N2RMUUhpNFlRMlR3M1FkdENYOUV1b0ZpTWl0RFhOS3poYmJvdGx6?=
 =?utf-8?B?OHpGWjB1bW9Ld0tBTnN1K3hCOFhIaEc2cjZaT1JGOHVLczB4TXVhTC9IRzdv?=
 =?utf-8?B?RlFrdDRweDVpdGdzd3ZEdGZkVGdRa3RYUEhQeXR0UmgwL0h0NjYrYTh0RkpX?=
 =?utf-8?B?WjZWNXIwR0ZDbE1pYlJGUmtYWkxnblpvbkd0Mjk1MWJKRTdNSVJtcEFQajVD?=
 =?utf-8?B?ck4zWmFaMkRYQnVPVjBJNmNkNWp6aFhnaDlGS3VSQ04yMzNDK0N1ZlBBUjlX?=
 =?utf-8?B?RnBsQVo2RTZtc3NMWnJtYU40T0VlR0plcFpJUmJKM2hvVCtFMWxWdXpQam9u?=
 =?utf-8?B?bzJUanNtTW9XT1VlYS9YNXliZ3h6MisrV0FCcmxkUldSVkFjcWN1ZUVOcktk?=
 =?utf-8?B?NjZZaVR0ZlVhTktlTWY2NTcvbnZ5WldXRGpmbFNQbVRxakU2VWpmd0NhaEFP?=
 =?utf-8?B?dDY5b0JjeW9xVlI1WTBwdnE5SXo1Y0VGQk5ERkpZV25WbXJqQzRJZHhPeXFJ?=
 =?utf-8?B?NS8zQU9NMGZPOGxuS3R3YVlYYWpUdDVxTW9QemlnZkpYSTIySU44aHhkeW1i?=
 =?utf-8?B?UVQvZE9ZQzVHeTJyZGFBTWU1dDlGRjRYWXEydXFsY3ZHNjFKeXI4UkdGZjF6?=
 =?utf-8?B?ZDd4LzJGYy8zcnFTS2t0Z2x5cnZnS1NTd0UzTUY3MHQyR2dtaGRvR04rN05O?=
 =?utf-8?B?VUY3cXFRVksxQ0IwdFZhNklLRDRYc2Job2pSU1p1b0VZcnZJS1F0M05zVzZB?=
 =?utf-8?B?bjhETXI1REh6WlB0NFRqdXhvNDlFQ0FOeUtmRDFSVkhCZC9JUUErNXZKQWU2?=
 =?utf-8?B?OFdFSUE3SnhCdEg1RkY5Y2lGUW5Gdkg4VzUraGVrNG5kZ1JPOUQ2YVlZNC9p?=
 =?utf-8?B?N0srbXVBUXFFdTRnWnNKTjloRHNqMUsyaE91NXRoUUF6dlZaK01wQXRKMG92?=
 =?utf-8?B?ZnRnTXUvcHJNNGM0aTZlV2hyK3JaREh6bHZSN1hUd3FkWW9JUDRxZkhVL0Rh?=
 =?utf-8?Q?uaOtQe/3TBRKGnYY=3D?=
X-Exchange-RoutingPolicyChecked: c3xXN2KThD4hghr/XPtu/Bey7bYnxwq+RNXKK9ifpbCno6C5sC3f41AwF/6UY8fETVQWmp4VaWRxoHDFa7mHNfFyfWcFW+UODcSX7gVMKKj+WwKgLjNqL9ZEQSc7JtOENJAPRz0yMG5eGV1BulZPoa/hfcDlxyxjHvbpltMTm6i74bn9MUkUWuld864kELEMaXZu3A2Bn2gG9BafP/9DI0IhzUg+q4TqsBbU/V24LsTNw6v9b4W/o4TXN3wErwCta0crbUtKlQ1pjTymGkERz+7+PMvvEFniuOepoCSbNL0tC/f3tFhw0EbWaaeAeyI6RVy2lOYXWIg+zNq8bWkosg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6751ece3-87d0-4600-2ff5-08df5f54b311
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:29.8342
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S+nWWanexwlIqJjx/oWHoYwYtaQFTxNpYSMQ8C90mMzLgFxxLdcj8c00W+tJmPydBGvYSTyBnxCqracVvZ8PyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6888
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_032237_239762_DC04F1FA 
X-CRM114-Status: GOOD (  19.63  )
X-Spam-Score: -5.3 (-----)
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 16:34, Junlin Li wrote:
> In ma35_probe(), pinctrl_lookup_state() returns an ERR_PTR() if the
> "default" pinctrl state is missing, which is then passed unchecked to
> pinctrl_select_state(), causing an invalid pointer dereference inside
> pinctrl_commit_state(). ma35_start_signal_voltage_switch() already
> guards both pins_default and pins_uhs with !IS_ERR().
> 
> Check !IS_ERR(priv->pins_default) before calling pinctrl_select_state()
> in ma35_probe().
> 
> LLM assistance was used for code review.
> Compile-tested on x86_64; runtime testing was not performed due to lack
> of the required hardware.
> 
> Fixes: addc9ecb9ddb ("mmc: sdhci-of-ma35d1: Add Nuvoton MA35D1 SDHCI driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>

AFAICT hitting this requires a device tree that does not conform
to the binding.  There is no reason to believe such a thing exists.
However, the driver checks priv->pins_default in other places, so
the patch makes that consistent.  Without a real-world failure,
the stable tag does not seem merited.  Otherwise:

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/sdhci-of-ma35d1.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-ma35d1.c b/drivers/mmc/host/sdhci-of-ma35d1.c
> index 2a826de97..1c4507918 100644
> --- a/drivers/mmc/host/sdhci-of-ma35d1.c
> +++ b/drivers/mmc/host/sdhci-of-ma35d1.c
> @@ -229,7 +229,8 @@ static int ma35_probe(struct platform_device *pdev)
>  	if (!IS_ERR(priv->pinctrl)) {
>  		priv->pins_default = pinctrl_lookup_state(priv->pinctrl, "default");
>  		priv->pins_uhs = pinctrl_lookup_state(priv->pinctrl, "state_uhs");
> -		pinctrl_select_state(priv->pinctrl, priv->pins_default);
> +		if (!IS_ERR(priv->pins_default))
> +			pinctrl_select_state(priv->pinctrl, priv->pins_default);
>  	}
>  
>  	if (!(host->quirks2 & SDHCI_QUIRK2_NO_1_8_V)) {
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa


