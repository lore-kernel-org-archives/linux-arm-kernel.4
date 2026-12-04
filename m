Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AF6606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qZ8nlM5c;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XyVFiJWG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:CC:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/pyxfIdxaVp720n1CXDTFL/Zu1krYkB2yjyN4YMvw7w=; b=qZ8nlM5cozKbLJUwYE3rBb+zox
	+0Vo8+0JRzDmuEIzLg4YrIe9GL/J1QZxvCKb/v093PZOTR0CxeX4Ydjyks2GZ4gQ0Qe1/sGx8r94g
	2mMM2KYbpdJCePspscSwoVGI48GPS4ZoWFXwCAiG5PTb0BPiQTaWcN+kplxt5DV4gBRsBn5Q7JU1v
	fXMzzeeRfynolUJoYTVhfTePAxeNPdgoQXpZsdmoXJWywoHdIl7mGcLH9kt/zn7rOubv016WdGT4L
	bVjTmzMY6dgfiYO7IFpc1CIHkFWDTxmaZBFdJgXHXRF7Azw2qZFPJCLfTlcDg3Ov5QuIBQ9xFaLZD
	qeX4tVyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWEZ-00000000wdU-1ure;
	Fri, 04 Dec 2026 16:34:07 +0000
Received: from mgamail.intel.com ([192.198.163.8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWEQ-00000000wbH-2yxF
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:34:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796402039; x=1827938039;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=/pyxfIdxaVp720n1CXDTFL/Zu1krYkB2yjyN4YMvw7w=;
  b=XyVFiJWGIqcZn3vl84WqHlMIqHZJsmnBUVgNziYFKykUS3P0QSrQzj3h
   vLzR0iVHS5PJbIRTbdZrxRsnaMVIAEtC7D2iJ/CuspPgw2m8XZsPE+pMp
   2IcoqLK3zXU6bpPFBV7l96k7dYdQo4MxrsgrMs8ehfO4EPCfRzZHgaTxm
   gnbVtyjOtAwWnAqpJZRbG6vqKfubY6ovO5SlRP25dQVa2PRf8kHx7SiJW
   TdYNCCZKG71lB9vx7hPAbxeBQlBEOtCOuCEPFd1+QGsoaEPa54+5cVwoF
   pRdK5AUOxbs0H82SYGxVtSnKepxuWScBZQArXYYn5ASEQDRj/5pSVGr6e
   Q==;
X-CSE-ConnectionGUID: C7+H4JCTTC64PbaAiyc7kA==
X-CSE-MsgGUID: mynhU+PcSDWTQs7Z4WIw5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5273459"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5273459"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:33:49 -0800
X-CSE-ConnectionGUID: sB6iJLLtQjehoC7tRKkf1Q==
X-CSE-MsgGUID: sPvF42/XSRi4SmY7m47nVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15761079"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:33:48 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:33:48 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 08:33:48 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.7) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:33:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hcYfqLoLBaDVFrnBTSS0NGckVE1CLHwG2+/gHGYcUE3xbUkprFOfCyEcLbYkH6YlKyKLKImVY+p0XjhSCBOVoyAVnbcuZiWXjTuMHZDL5AbJ8AtkXEPTik1eSqHZQf+Iv/WSmaVDs5tVb9REuGEBTP4CjDz3oK2I5YUKkpbG61mt3CSBFkZCswzvTzEseWyPLMVIEVEvL5GQlr0TyBJCx9GYjc8swWW4IDn5bsiPw9txUXXxZFHq5sgCZcMAda8qmUIMQ4jV8wQPp4p/BLrDwWTrEbv6IXwKNjBp+McQxy0L2Ng95trqZ+BVSxlow/ORq2IR3bXWwRGWshHEx8H8SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/pyxfIdxaVp720n1CXDTFL/Zu1krYkB2yjyN4YMvw7w=;
 b=OQO233NXU79Yit1qZYXJa3JACC67cn+5LcSxuIcyrFT0yW8eMTxDCGJq359yXiT3R2BurUZ2SMZr8j4OqMLhIwzb5E2kogKVxu7bKXPFKD4aQrU71bc7se0JWyNv0npWCh8OepTr63KMUjmwT65Yyo4sGnqxELgQNxgZ33S9jEVz2ofKUXjSJCEJPnkZD4+ohGbMPdBYWY5p+iHIXbu7paYxTCU2S08A6a6dLNu27Ch23Cbu/FninhyAblDUdec5wEpa3FzH8K7KLuJqB4RWD8W6X+96bAxCu36IIkcswbm197069+k9PMTCb+MlNFoDcklhw7Buj1Wqaln+8+QNbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by DS6PR11MB571989.namprd11.prod.outlook.com (2603:10b6:8:49a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 16:33:45 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 16:33:45 +0000
Message-ID: <450a267c-3cf8-4cca-8292-b73546d18e3a@intel.com>
Date: Fri, 4 Dec 2026 08:33:40 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 06/19] fs/resctrl: Introduce data structures for kernel
 mode configuration
To: "Moger, Babu" <bmoger@amd.com>, Babu Moger <babu.moger@amd.com>,
	<tony.luck@intel.com>, <ben.horgan@arm.com>, <Dave.Martin@arm.com>,
	<james.morse@arm.com>, <bp@alien8.de>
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
 <4c86fe8b1d5d5e405faa67d19b5f6a236843b093.1794437052.git.babu.moger@amd.com>
 <faebd292-992d-4405-b69d-3a122667cecf@intel.com>
 <d9c96e84-2780-411b-8c7a-b6025c06df98@amd.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <d9c96e84-2780-411b-8c7a-b6025c06df98@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH7P221CA0071.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:328::24) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|DS6PR11MB571989:EE_
X-MS-Office365-Filtering-Correlation-Id: 56977a4c-91c0-425a-e504-08df52245d36
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|5023799004|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Y7HtCANbmGzmnYs/qn23rgw8gTzerPy2eTIOj/t2kRdaP83iOk19W08EbrHKEKzeTl4R4wVNMsFy3CSgS34o3FGLC5kJB81v6/phCSykzsjDAHw1AbKwxLGCQ2bCo7rZ0JCU5oyObXG9dkGtPPlON9ogVsYvVB+i+ugx05HiXitvkMFNcGqrtJt58gGBAKfKEIZt37KXyq9Sy3OgbpCEBE4Y5eRqxRRifQoe0QlikSrW4MYKlRNggcyryCclIIQ0PmpK7N4qrXd4xIyilE/NQCR5wZwPYhoEhzWdGxmKNDcqTOqq6lwL+uJTXyB9HUvpUu1TJ/OAQtlVeEuwc+Fr5bsb8eemO1M5fq174u+qoC7ss3gFD2bhSDXjosMC4sbMF/illCH0JHQEUyFfoQzqmxNil0ApPhH4MOgvf8gc0YkJyA8n5u2DrAAfJHvopbjxmq5Z4cK//uyoj2JCOFHQesIDze0v7gSEz6UdyMbat9wXrPRqQZCPgya+M4ePBqgqG+HJPV0YxRFdkVnijqLz2etU+y69u09WwKEVdtU5MP9EscJM5+AagonNNi6zjUoi/x4BSzbHblZo470QVtLtLvADAlSiuO+O+fcBCQFcyTnbTYcWOL/B04Ac131v2rhnzumz9cX7hwE8EHIrXW25ceTz9WWV4ydZidKFBNs2LKY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(5023799004)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VzJCRjRkUGlJNlo5czA3cFB5dVl5QnIyMVU4K2krZzdORlI1bWV2ZkRKTGtH?=
 =?utf-8?B?b0hmRGQ4QzdCRkRpUXJOQkJMVThqZUlyMVFTeWpWajRQOUFxdDJabkxWN3pG?=
 =?utf-8?B?UitheVdKK2NSSitQVXNDTW1lZExybHBETnhqWUZSRGhNcGxsY0RIN0Z1aFNL?=
 =?utf-8?B?dXFIVHNnSUlCblpPaGpORk9RRVpOSk1rQmpPZlowSjFhQlkzMzNZdFlTM1JS?=
 =?utf-8?B?bDZrRTByZFFTNXM1ZjNKdnBzOXpaT0ZNRkQ5WEkwcllQT1FxVEdKaDRjalNk?=
 =?utf-8?B?dkR4cGhFbkh2Wkxid3VlelpuSkJlM0pqZGwyUWhoejQwSjVDNkMzTHdPcE1q?=
 =?utf-8?B?NHdUalVtb3JvWlJqamQ1c0k0NHp4NUU5YmczbjFiSGxneWVYVDVCc0hOS25F?=
 =?utf-8?B?d2g0ajd0R2NSOTB0cTk2eEZQbUo3L1JCUU1nUVRORTkwcWlEdUIwVFF3dXZU?=
 =?utf-8?B?eXdLa3REaHJ4YXV6dllrTEthOVBnRDcxZVlKYUpRM3R1Q2RWakdMWUkxTEVT?=
 =?utf-8?B?VnhNYnJCQmwza1RlQk45VTVzcU1ib0t6WmxEcFhQNGhLbEd6OWp3OXZ1ZDFx?=
 =?utf-8?B?aDFNenBmNWkzK2dEQmZTTHVvajdVeE94SE16aWdCOGJTWFdVRHlHQUxQeWMr?=
 =?utf-8?B?OXF0UFIxRTFIaHZxcmFUNXE0NndMY2h3cVpmK1lGTWZiRnBkTkNObXVMTy9R?=
 =?utf-8?B?MVNWdDdaNXcvbVh5SGlOQ29rY1R6QU1QV0FoN3hGSjJJTFRtUmxHNHZCZDQ1?=
 =?utf-8?B?UTlWdkpJMENBWS9ZVzAxM1IrSXJ0bGxBaEwrR1ZlUnlRMGlXVkkzR1BzMm5W?=
 =?utf-8?B?UDExSldabHQ1ckU2bDZwZHRpWWhLekVidHdUYVdXcFpxeDl1ZHkyZWRYMU9W?=
 =?utf-8?B?K2pNUDlsTDQ1YUNENW1VNllOUkhPVnJLSnJsaXRlUkphNDhqTkp2THBXakUw?=
 =?utf-8?B?NTRpeXJhMFVmTXVpQWEwdXN4YjlKd0laK1lMQWhVVVhGVXhrcWg2ZFRsbXBs?=
 =?utf-8?B?Y3F3QXZCbnNSc1pQNzZCb2FtZklnT0VWWTd0VzE3ZG5yMS9KYS9XbzJ6Z3F2?=
 =?utf-8?B?Z2NOVkx3bGQxWitmTU9aSlp5KzdIeXlvb2E3aytkL09uSFlUK0VrWFdKQWpP?=
 =?utf-8?B?SisyU2JuRFYxYU5aeUUyVC9jaEloQUFmL3ZSM1BvWXNCeVdEYWs5d3pSMkpE?=
 =?utf-8?B?RVMrcURHU1NNbEpzRjBXa0VzNCtvUDEyNlk5azIwbGRUVm5BeHZWSGo0V0ZH?=
 =?utf-8?B?Z2hYYzB5UjQwaUtaTlR6bWJlVmRmbUFyWU4xTHhXM2hKMU1TQk1jWGQyTGJn?=
 =?utf-8?B?NU91ZmI2Y0JkNm1FSzdMenhKRENUY3F1eENrRk1PdjU1M2dJR28rMGhlZ0FI?=
 =?utf-8?B?MHZjeFZjTGQrOGM1NFBqMlREN0xvWElpcVJ5SEl3SHlIdXFlMHBYK3NPdk5q?=
 =?utf-8?B?STFEM291V3BvSExmTjFUUFM5bWRFUVNJaU1JU3FPWnlIUFJKMXlOUHBleit6?=
 =?utf-8?B?azNwaGp6NnhrNkhoQlJrNEMwbTEyQUxxbWJMdFdDQlplZ3E1cGtKNTBINFZ2?=
 =?utf-8?B?bVRTNkdKZ2Q2RlcyeTNTZmNhZ0JZaUJGL3VPdG9uMGY2OUsxcFBOK0Q1SWJ6?=
 =?utf-8?B?a2JyUHBrUXJrV1V4TlEwWFZsS3BERCsxZ2laOWJEWi92a2pZWWo5OVIzbnNH?=
 =?utf-8?B?OU1RcC91d3VxdGRKQmNhOTBWVG1kREFnS21CSUlvRDJxOWpQczhzai83b0Q0?=
 =?utf-8?B?NWxUMGVUajd1VnFSTnp4akFCV3ZxR1JRTkVycHM2cGNDQmJuQ3ZUdnlrOTFR?=
 =?utf-8?B?SHhQQ3RCQmIzOTFHaExlL0lidEpjSkNCMXNRdDZidXpTT0YzMlRabmtXNkZH?=
 =?utf-8?B?bi9Qd3BHV2k0VjJmdHROVTBWZ0dTZlQ5amhUQmwrUHNOQjZObHVaN2ZiUE1p?=
 =?utf-8?B?TlF1OHgrZTF6eEkreE1zdS91V25RRTVPeTF2cFY1OTFzWll5L3dBVlYxV09N?=
 =?utf-8?B?WGRCWGFMWnZFdUVBMHkycmpKeE5JQlp4amxoTVpaMkRSK2syYWZwQlVyVXRR?=
 =?utf-8?B?R3hiT0ZYbGFQZ0Z4MW8rb0Y0NS9oSEhON1plcFdNZHltMGFaZFdtSGpweXhu?=
 =?utf-8?B?Y0VaaTYyNktrR2kyZ0dZTXBzd2VTWVA5Wm51bnhBMXpPZkhaSWRNeXduN0Nj?=
 =?utf-8?B?M1o1U1FBd1ZzS0NHRG05b0RWWXNjYk1PdGZ1WjBjTTVOY0s3OG95RThBUE0v?=
 =?utf-8?B?Z29sSURTZkoyaDJjeWx0SzJZZjBadmpCRHlpRzhpVkdKZkVERkhpZnRNdTJI?=
 =?utf-8?B?Z214bmUzd0pIUW1NVWZwd0JxSDU3bHN4dkd1Ujh0THVMeTZrcTBNRVJ4blBs?=
 =?utf-8?Q?5F7nyePUCh1b/4co=3D?=
X-Exchange-RoutingPolicyChecked: fX5ibH0v9Yu1Zb4ZkhYlmGWjtGnozzZpqad67HHqY9sNlejAnCCffhGrBcJMiqjOL7Fm6bEwgGpa5TE2o5SzBaw+CRxNTkKlS+sC3L9ED8fA0/F07G3vr1RJq1yWiSyOH37Kzh818JSm12NRocRvZcZ8qIJ2q+5j6NxVCiaQbFFXrdC7BpByeG4LsjNsh9FxzVdcOJrWnvhHLuLIJ07mtdMakUedRsn/9k2uHvxhEpVjhnEX19QbVxOnWXQJu5syJ6ztbjvOgJpcWrrJBsn9IrhevFEsg7w5s9Rogk2dtwmtmgwXM+4zFq9iLqzkydTFruDDwCZv056/mVQGPsihuQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 56977a4c-91c0-425a-e504-08df52245d36
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:33:44.8918
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sNkpbQViRGCE4gyvMdkIHGIFvUzFRmQI7V+8ZLvzLLJ3uXkAef8nZMVRLxk8L7BtqacznS1yYZp0gNteD3ubWwbCJ7Z3VpJnHL29ZJQ0yW8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB571989
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_083403_448084_FC6F23DD 
X-CRM114-Status: GOOD (  27.25  )
X-Spam-Score: -4.5 (----)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Babu,

On 12/4/26 8:21 AM, Moger, Babu wrote:
> On 12/1/2026 10:51 PM, Reinette Chatre wrote:
>> On 11/11/26 2:43 PM, Babu Moger wrote:

>>> ---
>>>   fs/resctrl/internal.h | 27 +++++++++++++++++++++++++++
>>>   1 file changed, 27 insertions(+)
>>>
>>> diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
>>> index e62a277dee85..38aa0c0cfb7e 100644
>>> --- a/fs/resctrl/internal.h
>>> +++ b/fs/resctrl/internal.h
>>> @@ -314,6 +314,33 @@ struct mbm_state {
>>>       u32    prev_bw;
>>>   };
>>>   +/**
>>> + * enum kmode_state - Kernel mode association state.
>>
>> Could this make clear that the state applies to one ID at a time? For example,
>>     "Source of a CLOSID or RMID used by kernel work"
> 
> Sure.
> 
>  * enum kmode_state - Source of a CLOSID or RMID used by kernel work.
>  *                    The state applies to one ID at a time, either the
>  *                    :qCLOSID or the RMID.

The second sentence may not be necessary but up to you. Mind the typo though.

> 
>>
>>> + * @KMODE_INHERIT:    Inherit the CLOSID or RMID from the user task.
>>> + * @KMODE_ASSIGN:     Use the CLOSID or RMID from the backing resource group.
>>> + */
>>> +enum kmode_state {
>>> +    KMODE_INHERIT,
>>> +    KMODE_ASSIGN
>>> +};

...

>>> + */
>>> +struct resctrl_kmode_cfg {
>>> +    DECLARE_BITMAP(supported, RESCTRL_NUM_KERNEL_MODES);
>>> +    enum resctrl_kernel_mode    active;
>>> +    enum kmode_state        ctrl;
>>> +    enum kmode_state        mon;
>>> +    struct rdtgroup            *rdtgrp;
>>
>> Looking ahead there is one more RESCTRL_GLOBAL_ENABLE_PER_CPU data structure:
>> the cpumask that tracks which online CPUs has RESCTRL_GLOBAL_ENABLE_PER_CPU
>> enabled. Later patch adds that to every resource group (rdtgroup::kmode_cpu_mask).
>>
>> A system may have many resource groups (num CLOSIDs x num RMIDs) and with
>> a large NR_CPUS a struct cpumask can get large.
>>
>> It seems wasteful to have a per-resource group struct cpumask when only
>> one resource group ever needs it.
>>
>> Could the RESCTRL_GLOBAL_ENABLE_PER_CPU mode properties all be together here
>> and also include the cpumask on which the mode is enabled?
>>
>>     * @cpu_mask:    CPUs on which %RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled.
>>     *        Contains only online CPUs. Empty while
>>     *        %RESCTRL_GLOBAL_ENABLE_PER_CPU is not active.
>>
> 
> Yes, this can be done. However, it changes a few other aspects of the implementation as well.
> 
> With this approach, we would no longer need:
> 
> Patch 11: Add support for hidden resource group files
> Patch 17: Control visibility of global per-CPU kernel mode group files

Why? Moving the CPU mask to struct resctrl_kmode_cfg only changes how resctrl stores
the data, not how it is exposed to user space. The data continues to be unique
to the resource group associated with RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode. Only
the resource group assigned to the active RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode
should have kmode_cpus and kmode_cpus_list visible and when the user accesses
those files resctrl will show/write resctrl_kmode_cfg::cpu_mask.

> 
> The remaining challenge is finding a clean way to display the CPU mask when RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled.
> 
> What are your thoughts on handling that?
I do not expect any changes to how this data is exposed to user space.

The problem is not clear to me. Could you please elaborate?

Reinette


