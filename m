Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714D1606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 04:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t63WfnQh;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i96xU0Vq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:CC:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ucEsgw2OfjLvll0OaInouIwdcRuB+6a5A3/7AuK+2Y8=; b=t63WfnQhU79cvaNXxaGQohrZft
	UeinweTymo9GpWjeVZtUKWQvqFoLfmhFkl6OQyFZSLlmTS48n613vZ0HYoOV5CMoxXQ+ReAyHZKLh
	1ISuwDCamG1ZH03mA3qLKtqSEH/OzFOoUGRwaHrAIA+tV4YZq6/27/hlkd+6N1zdvWmXl0nApsqiF
	XBG57Ld2GtvlAvsALiOKEY7lv838ZUyyMkYJcctaWJYzEcAC+4bMuPuCcjuUjR5/cXwGWYtzbFP5e
	KmUut9hmETM+9OvmuCGi6lJIPAPoKs0UR0vLcqVB7z1eYUtXlDHIibljLMcnNmZzbSWT1L1RGfqN2
	S+UGN5wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcJW-0000000ADGm-38cA;
	Wed, 02 Dec 2026 04:51:30 +0000
Received: from mgamail.intel.com ([192.198.163.7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcJT-0000000ADGP-3Fof
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 04:51:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796187088; x=1827723088;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ucEsgw2OfjLvll0OaInouIwdcRuB+6a5A3/7AuK+2Y8=;
  b=i96xU0VqUBmUTaNmJNYjDV7TsWzExJeqbmLp4HwNg3HpifxCA+tT/Ig/
   Ps5MlF3dHaidU+JiJ1DX25AqojfvfXhqB92z2GOXJ2+PRLYPKlclhcCop
   3AbUhHUGsyvORkfw8tepuDsgmsZnW3B08rPucRvu895d90rEwABiOzX1+
   bqEIdqy5n6FFxa0NV6+5v0awhZIvRKKx37Y3aWfUrWk5MVM0jYSL+SRqR
   iw423uWqc+BbRl0ZA9gKoOQ7Bn7JRiICVzitsn9RrYbOA9ieDFoLhA6Wb
   eFLx4Q+LAf2Bm7HHbizGzLxDBqz+t/FouV71+sSDDasM8nlbKT1IE5rW2
   g==;
X-CSE-ConnectionGUID: B+T/yjtBQRuBk9mPbTt5zA==
X-CSE-MsgGUID: 0EP92emiSwGBXMS+cfVcwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4936076"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4936076"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:51:26 -0800
X-CSE-ConnectionGUID: CvJSJRrJQ8abbwGyWbifDA==
X-CSE-MsgGUID: isUZrbI2TEuRS4cA8OXWug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13705684"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:51:26 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:51:25 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 20:51:25 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.25) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:51:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H3rHBcu29GjjXLWgd9jEvJTUbf+s4orNNFRKf/id6Zs58JPXl0cKbTbSbM4bYDOWXfu3tZ/cBTAZkD5JOb0qd/t/+qugHQ/2OSuCGq0OSf1vW9nEMuA6/zH3o8Gwew1nTd8SPuK9BavPYjQsXQTWO3FmmjNtBOi+J22p2+uIcS4gzyjJtVaIAAp/BZydv8ODoR4AMbwaxrXHRm7U5MKD4LHOrNN2rnWn414XAqviWr0/4HZQIgEAg81fwscxst+PVZTnxPhUczzdiOoh+Mz+rs0I1rQN0HnAU7hfv5i0f2Ux+fSosjdzoGhzId0fiMmPysdCDqT6dBLXQqslPiZ5sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ucEsgw2OfjLvll0OaInouIwdcRuB+6a5A3/7AuK+2Y8=;
 b=dkvL4O6euBC9+tT5W6veD73+Fx+y96hkxJ1WBTuw9mwKh7Pgs7rnkdpe0+6ifF0SPw3sDgPKlx97+x9LvyFeLdDBOITWEaYdv8HakQnybQMLkQKsDLlmSFh9xDBH40DY70eCiIoH7/NpP1eYtevdv8yimrrDGunZBOpnDK9rpigW5SCo5EfVY6K99Kkn+f4tyLABo31zwYytb+RtbTF5DByb6P6GaQtQzsKbI1+GtuH/J8AqHjW+71vT6hgSlWIasuqr/shOScxPafybORHnTenIY8KrFMFqPblqcz1gyRcjpIvvntvKkex1b8taeKKJr/qSPtxfGwlwaj7gmry8Ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by LV2PR11MB472797.namprd11.prod.outlook.com (2603:10b6:404:302::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 04:51:22 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:51:21 +0000
Message-ID: <faebd292-992d-4405-b69d-3a122667cecf@intel.com>
Date: Tue, 1 Dec 2026 20:51:17 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 06/19] fs/resctrl: Introduce data structures for kernel
 mode configuration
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
 <4c86fe8b1d5d5e405faa67d19b5f6a236843b093.1794437052.git.babu.moger@amd.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <4c86fe8b1d5d5e405faa67d19b5f6a236843b093.1794437052.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR02CA0003.namprd02.prod.outlook.com
 (2603:10b6:303:16d::30) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|LV2PR11MB472797:EE_
X-MS-Office365-Filtering-Correlation-Id: 0eb4c3d3-19ce-42d4-8560-08df502fe905
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022075727099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: T/ttJz0GU/v4TASARE6wTnO3is5t50gThZ58tP28sn89jbtOr/M5fsOUv2033MPccYUL/EnFu1kh/DubOWSnZXXqC5145hksfzXnQtT2weW+nnMJunXbi8N2/3h3PAIQGVOIgEwA+rAmIHZGRykzvyWLgaaa5B4R9eYPxlkcKeduN/pi9oksXuR+lmimavjuV5Wy8ijFt9Ori/8YlLZesz45zggOJ18kriSKaZRPADyAzN8bRO0khHXyRjoNtgAH+klFA4KMj7JM5Y7RwMTakizGOnAkY/F6Y++gRLr9bPjVXNy1oPGLXlMmUuXwoITs7Z4io122NzyjABwxSEz1shFHOcjHzmDu1+8Bpc0lOXkYi7hq2+iUS1/CogtUqw4w+JBZg8GHEaRqjVTAaHi3scVMYlXPir4xSAqaTL2NG69eV/htbWbpgvUbnLPma5Qob5jJJO2VFkPCtQO8I8yVXkYzBjxIkHuWez8ex1nsy8T4rFAyd8oBA6WBQLFM3oKJeIPgGcqhdNNX8dMTdA0ZDezwd47xHcJ/KCOAO2u6E8T2d9AgiGN2ll0OwWmblCX8wNDcM/1bcU99J8EvT2z5gjW9U5avDPcouT9sWXl7lV3X2NxKKvWm1mXNHJ96NKnL
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OGVzNkdZdWQzRUd4NWEzaGp1UDNHMFJjZWRFcGVOR1JBSk1nZmdNYmVwbmxG?=
 =?utf-8?B?LzAwbU9Dd3E1Rm0zKzdQUUdhZE1jQUlkMm9kVHljSG1Ldk8wd0UrZTNyZWls?=
 =?utf-8?B?YVdpcG5FSHYzUTJKWGRXeGM4VHMzbFplYWt4MWlXYTlTSVU4dUZrOHZLQ3M5?=
 =?utf-8?B?ZE02NkNZUzBZOXp3RzQxQmVPSE1CRk9NTUNGdGRJZE90Z1pVSDNZOVRmeG5W?=
 =?utf-8?B?bDRqOTlDckpLSExPdUNud1Z5NE1RZWswcHhUcWtyVW5xU3BrUDl3S0N2ek5q?=
 =?utf-8?B?enZiQitibWd2VkpOT29lRFpHaDZ2SEdITFQxbTFnZjlOZUY2amVsQTg4eFBE?=
 =?utf-8?B?SlkyQXFZa3RtRTVOUzk5ellrbVNPTk5UeHJlWTVUZ1BBUlhFZmJmL3M5WW5G?=
 =?utf-8?B?OVpkNzl2cG5nMEhBYVp4ajIwalhONTVmNUhaQVk5TnBvWk9DMzZvcGhrY0RF?=
 =?utf-8?B?dWdoL2dJaFRvUEY1R1Y0N0FWa2RaeUhtaVcvQTAwN0lMWUQyeittZXpuY2Q1?=
 =?utf-8?B?Qm1vdzJkeEZZWkhvWFl3VytEdmVqQkpRQlZ1dGtWcjNpK0I0dDhnTS9rU0U2?=
 =?utf-8?B?d2kwWUpXdEtZNmttTzkrM2JnQ2FmN1pXUVNDTys5SUhJSVR6M0Q2NVRnVzRW?=
 =?utf-8?B?OTlqdzNoQVRDQ3A5ZitLcHUwUkR1ZWttT3RLMFZrNDNRd29NVm1qeUhMN1h0?=
 =?utf-8?B?M20wbTgxaXI1RFFMWkIxZWlCOHpaT0F1bXNKT1ZTWWRRMTVoN0RqNXh6b0d6?=
 =?utf-8?B?Q3pycHBVSVJPWTRmOWVhMG9LczZwUEpaRWU4S01Vd0ZGcU5yUjBmaFV1NHBv?=
 =?utf-8?B?OHlOYitjNHRaK1JEWjRMYkdoYTRuY2pvQnU5N01iZlVDbVlqT1hmV3JDeStV?=
 =?utf-8?B?T0UzcGF2ZHpHajhuWEVHdnJacWRWcVF0dDVkbGp0SC96RThDUkZpVG44TTMy?=
 =?utf-8?B?YnpaZDFEcFhiVmgycHZVOGNJM3RpcGtDcHc2ODE1cWg0WEROeEpjdnkzNzZC?=
 =?utf-8?B?TEo2L2puS1FVN2JtK1NTbGFZWG1tdDNDTDdjM1dHWDlSWjREQ3NRQXd2TFpa?=
 =?utf-8?B?eHFXQUVMdnRSYW1YQUg4VXF2Y2lZeFRQaTRhM2xJbGxQNHN0RUxYMGh0M3BI?=
 =?utf-8?B?aXU0N2xGOUJISXFYSFVpZ00xQkJUd3BOTGJqcFd6M2lCMER1UWlybGNOVy85?=
 =?utf-8?B?UHhGd0tVcFBTVXU3TnR4dDJRTnhRVjY5S09aYzFlb0t2Qjg1eG5ZV0VUaGY0?=
 =?utf-8?B?OFhNNUhzRmEybTROV1ZSaWxVWlJ6dUgrSzVoRFY5VDhsck1QOXJYVEdtejlV?=
 =?utf-8?B?clcxWHVMaG00QmY5SmlPYVFJZ2hMVmVka0F6bE9XeW5vMUtmWmdwZzZlVWxL?=
 =?utf-8?B?dk9QRm5PY25FOVluWk5lY0ZaTU5nbWZDK0xYSmRiV0dTRmJVUnQ5MklBY3Bz?=
 =?utf-8?B?cHFGc2FoVndPQ0E1Z3BmWlFNQTJWTUc3ZFdLSmNBeDhEVm0wWDhQZnd1eFVM?=
 =?utf-8?B?bFE4d1lYNTRwNnMxUExPakM5QStPZktGc3I2ZlpnQ1dJbHEvSHVBL21oL1BG?=
 =?utf-8?B?VGlPY1RqSFZKS2hOZk1xcEFQUkJxY3J3Yk1xRXFsaDkzdmFBRUJZSzhTVkNP?=
 =?utf-8?B?UUxjVFJrYlRQcDVUTmJ4NzM1UVpRZTFvL1RMY2RYcGYyQlpaUWUyQmU0aEZz?=
 =?utf-8?B?LzZBd2JyMWg2ZWZpZ1p0MkFMVzdod2pRWHBQOTJrR2l1L3ZDZDgvWld4RU1L?=
 =?utf-8?B?ZjkxYmhYYzVwcWtOVDM1MkVQWUdSR3ZBaVJlRFFITkpsNCtDc3gwdTc1SlN3?=
 =?utf-8?B?akxMRHl2UVRuSSs5VFZMTlJRUU5vUkZOUUc5T3FQMlcvWDNhK3pTZGFmei9N?=
 =?utf-8?B?SGY0aFdQQU9XaXd0NTNZbCtsaGQ5Z3JvSnd0a0dhMWY4VkNEeVA0RllTVUpl?=
 =?utf-8?B?a2hqS0VYc2l3WE1ONnBoV0ErNEIzMzFvTzVHWnI4U3g5ekZodEF3eWRDMXZK?=
 =?utf-8?B?WHNEQVNMZE1nRjlCY3BQcE4waWR3TjFOVUZRbmRwVlNMRS9GMmQ1dXBLVGJv?=
 =?utf-8?B?NTlpWlpZU1VlbFZMOTlXdkxnZXE1SUQwcnZyNTJ4WDZGU09mMDVtbTFzOVF2?=
 =?utf-8?B?eEVuN0I4MTRrYkFmTkUvNzJYMWFDMlBVcWpJbzlDTzNFc3RuRmhDbSs5TlJO?=
 =?utf-8?B?TkVDSnhUUlhpR2N5Nm85V3J5K0RGT1QzUENqWThTSE56L0xoS0pJeFNNSi9j?=
 =?utf-8?B?L2xaMnI5bS8rVmxYUk93TDJZT1Y0VjZRd2ptRnlyNVVocnZlWXZFVjEwRUlm?=
 =?utf-8?B?ZVFQanNzbk43M3U1WGZUeWgzajYzdTNmd1dKVHpIUTdvM1ZrVXQwM3gxTVJD?=
 =?utf-8?Q?Gm/pUzcv7SiXmYBw=3D?=
X-Exchange-RoutingPolicyChecked: MjQdVin3dIhzmZnGtVU1yK04hnnzLYULTDvpYcf+g5oai4r3C6tte94HC5RgTlepC95xGZ1cYZaKl1kKxX90YY4bUmZccm70+FjelSn803NNkQHFgSEqlrEBaaeIIEt+sW/1GvrJw1//HZWD1YFgTm81wX09hiwGG1H5uaLugeyEetlRZrYqy4IX0TUKJnt1bOb6F4EYLn6JxDUskXG36xPZwjeLw4c8kJxxCK2OPv/pi6B9zNExiBxQPCvVSHKuhRncuXST8Lc3S8Coh1BqplJyxtNjilc2YsZ6ys0pw0MuSlj2FEP2o0b8uM0+UZfGmmdXh3pPMiNcvFt4fm1/Uw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0eb4c3d3-19ce-42d4-8560-08df502fe905
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:51:21.4785
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9a0QVL8cCaqXdyUjfz+PywnheQyPmfOUCyx6ctPysM8gOJQopBhlXfm60h8ex61cKExibjA1mxJTnBPBFl9e6CfuHkV8iQHE6B9wOPKOw+o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB472797
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_205127_898918_7B98715F 
X-CRM114-Status: GOOD (  23.16  )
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

On 11/11/26 2:43 PM, Babu Moger wrote:
> The resctrl filesystem needs to track the supported kernel modes, the
> active mode, and whether the backing group's CLOSID and RMID are assigned
> or inherited.
> 
> Introduce struct resctrl_kmode_cfg to represent supported kernel modes and
> their configuration.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---

...

> ---
>  fs/resctrl/internal.h | 27 +++++++++++++++++++++++++++
>  1 file changed, 27 insertions(+)
> 
> diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
> index e62a277dee85..38aa0c0cfb7e 100644
> --- a/fs/resctrl/internal.h
> +++ b/fs/resctrl/internal.h
> @@ -314,6 +314,33 @@ struct mbm_state {
>  	u32	prev_bw;
>  };
>  
> +/**
> + * enum kmode_state - Kernel mode association state.

Could this make clear that the state applies to one ID at a time? For example,
	"Source of a CLOSID or RMID used by kernel work"

> + * @KMODE_INHERIT:    Inherit the CLOSID or RMID from the user task.
> + * @KMODE_ASSIGN:     Use the CLOSID or RMID from the backing resource group.
> + */
> +enum kmode_state {
> +	KMODE_INHERIT,
> +	KMODE_ASSIGN
> +};
> +
> +/**
> + * struct resctrl_kmode_cfg - Kernel mode configuration
> + * @supported:	Bitmap of supported kernel modes.
> + * @active:	Currently active kernel mode.
> + * @ctrl:	CLOSID assign or inherit in %RESCTRL_GLOBAL_ENABLE_PER_CPU.
> + * @mon:	RMID assign or inherit in %RESCTRL_GLOBAL_ENABLE_PER_CPU.
> + * @rdtgrp:	Resource group backing %RESCTRL_GLOBAL_ENABLE_PER_CPU.
> + *		%NULL while the mode is not selected.

The initializer in the next patch initializes ctrl and mon to KMODE_ASSIGN
that matches the default the user sees when viewing info/kernel_mode.
Considering this, should @rdtgrp not be initialized to point to the default
resource group to make the initialization consistent so that resctrl_kmode
contains the defaults of user configurable parameters? 

Doing so will enforce the requirement that resctrl_kmode_cfg::rdtgrp
not be used as synonym for resctrl_kmode_cfg::active that we discussed
in 

https://lore.kernel.org/lkml/f7a56c83-b732-4959-9f31-6273d25963d1@intel.com/

but this series does not consistently apply. 

This should also simplify the info/kernel_mode _show() handler.

> + */
> +struct resctrl_kmode_cfg {
> +	DECLARE_BITMAP(supported, RESCTRL_NUM_KERNEL_MODES);
> +	enum resctrl_kernel_mode	active;
> +	enum kmode_state		ctrl;
> +	enum kmode_state		mon;
> +	struct rdtgroup			*rdtgrp;

Looking ahead there is one more RESCTRL_GLOBAL_ENABLE_PER_CPU data structure:
the cpumask that tracks which online CPUs has RESCTRL_GLOBAL_ENABLE_PER_CPU
enabled. Later patch adds that to every resource group (rdtgroup::kmode_cpu_mask).

A system may have many resource groups (num CLOSIDs x num RMIDs) and with
a large NR_CPUS a struct cpumask can get large. 

It seems wasteful to have a per-resource group struct cpumask when only
one resource group ever needs it. 

Could the RESCTRL_GLOBAL_ENABLE_PER_CPU mode properties all be together here
and also include the cpumask on which the mode is enabled? 

	* @cpu_mask:	CPUs on which %RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled.
	*		Contains only online CPUs. Empty while
	*		%RESCTRL_GLOBAL_ENABLE_PER_CPU is not active.

> +};
> +
>  extern struct mutex rdtgroup_mutex;
>  
>  static inline const char *rdt_kn_name(const struct kernfs_node *kn)

Reinette

