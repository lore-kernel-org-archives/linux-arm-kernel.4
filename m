Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B469A606A69B
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M+W2omg8;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2C1C98VC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g0hHw2YPPH6JmZxH0yeO0be2v7HVdZmiDttkkF6fydg=; b=M+W2omg8iM3CUlg2T/0BolmO2F
	u1HzISp4+YFwIt8WKZzlE6HUxBzWRTsrSrWp7PnFqeV0iSKyENNHgMz48pB3FH0P89eyCZ9d6T4LL
	Vdw/vamhdjRiJ8YoPGMmymfxehSUcwuAdrzdhJUTPpfLoFJzb5lLHUTldaBaiTW5Vn91MaTx4kiQK
	AEnhr/+66zztrlO2KdKy3EGcPH0bpgTVp3st/fq7LAKeWevw7kDRpysLPRJtc4zzDCblqc+vwr5SX
	LP9cRHZvzgfeb9D1o3Y8+Qo44Q0Rx237yuK5OG9sznI24x+dJA11rxNG9bNbRJNdJ8AWA9UEEIEbZ
	GL8zgsdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXcr-00000002VE7-0nhO;
	Fri, 18 Dec 2026 13:03:57 +0000
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXcQ-00000002V71-0YXu
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 13:03:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q8g2l3g07QQeiQNzaaP00GX/0iTDf1+1WSty2B/FoPZRxco9bXPQCiQtW5YO/XGp3fq2QccwCNfWY2aREgZgHU5kxfEEvrhNMlpXhd9RUPnyLgWoX20KHNdGWROLwH5cEuAqVefFe0wsg75T/5Xlh+2CKjIP052VarYpTrXf98Jp5hgKHb02VQc9hUmy9iBNNOYcf7zFlSMe0pEAXHfWcZMqsVc141RRo/nfO6sOKvGPSJFf8JBY+FCSZjE+CVAyLgim/mktTKef7x1btlUBthOveLnPHthtDpPbg6YmgDyfrV049XhpxeOsgragP3p3wWfuoZNE5tw4bJVOZHsvuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g0hHw2YPPH6JmZxH0yeO0be2v7HVdZmiDttkkF6fydg=;
 b=QuPlLxEB+Kc+RFJn71Nua2VIRQK72MhEkFx1lH/q7HSX/KTl4kI02gvzUPaGVF95qqzhMv2M7cMFeAi+Da+lPbCjTn41A4EXt5ZQdhi7bCkXgbQ0WN65qufeXC7cnul5LaEWGv06qat5iEGJkZ/FpWj0XGY7rKZZUc0UrJkJiIkQbGhRm4Ez245FpoSkJ/6TaMQZuFE4sXHuHzm4Q036cp3y9UhpaU0T6Pzh16k0qbJYzJ88M1y06JTOu9haA49Okw+ccB1leeXIPxSLDnkNVtQlh8+Re9njeQl5OYVmnoXT9im5ImTTh9shRIlza0kVqP7/4zEIB5OTmsUOzlfRfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g0hHw2YPPH6JmZxH0yeO0be2v7HVdZmiDttkkF6fydg=;
 b=2C1C98VCe4BpX2lyMryZYyi3Hn2sINdvyoOhrShgdQXFu4wXurN065luPwU/izbcMJpT8CiDNXAdtXXq9px6x6rl2OOCIyi3NOtCChSit8Sa2nTfTjGAIfbng3sN6sda4bsmV5RSmk1yYSqH+hcdquMG8sWBe+xAjXCAnDL4Uo8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB6798.namprd12.prod.outlook.com (2603:10b6:806:25a::22)
 by IA1PR12MB6210.namprd12.prod.outlook.com (2603:10b6:208:3e6::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 13:03:13 +0000
Received: from SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54]) by SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 13:03:13 +0000
Message-ID: <fdc1bf5f-7608-4eba-881e-de6f5da6ade9@amd.com>
Date: Fri, 18 Dec 2026 18:33:05 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 1/3] net: xilinx: axienet: Fix NULL deref on remove
 after MDIO setup failure
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Michal Simek <michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>,
 Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 Daniel Borkmann <daniel@iogearbox.net>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, git@amd.com, stable@vger.kernel.org
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
 <20261217122704.3807004-2-suraj.gupta2@amd.com>
 <fcbc80cb-7df8-4330-9cad-7bfe5482594d@lunn.ch>
Content-Language: en-US
From: "Gupta, Suraj" <suraj.gupta2@amd.com>
In-Reply-To: <fcbc80cb-7df8-4330-9cad-7bfe5482594d@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0290.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21b::15) To SA1PR12MB6798.namprd12.prod.outlook.com
 (2603:10b6:806:25a::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB6798:EE_|IA1PR12MB6210:EE_
X-MS-Office365-Filtering-Correlation-Id: e7f31205-39fd-4869-d41c-08df5d07462e
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|23010399003|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: jJ0ckmxO6fkkqkkGkD7PDoijvLKkwruAV5i4UL4E4Aw8g2L5XwbNxfqNl2vDsuMRrieiaPoabI3Dsucy+bVnb5dlOQZtRGUs43bAQy/ktnlQKmQtrgIylCq4i0KvEBL5fKKWEIkm1t24VU0fdOhyEaV7eNBPRVrjFtBk6qGlufdzDtFHUjYFVMzvA4hH2qkQ7RMNjh4s+Bv5df71SQU9RMZ73ugER+7ShnhXZRvpgaLyT9YxEg81kh04O7yAeHkirVYYkXhUgfPu6NGr0AvwH4g2mP2S64dbCR7G/XjNdc42zfR3xRzxq6lfRNNR1b3y+v2oRFdIink68ZtVMwc2au4LbUe5jCDFa1FLeYm43ZSer7pIr9W0Oiy1OblS1BfIIyFWR+igQYvBx6X/ekvwRUVJHnAki8zIgjY25xxRo4MrjY7s0fm6Q1oMOM2vEP1u0Zn2b90UgMMhj3VgFYHPTX9UybQb4lYkl4FleMkTjVNFSqONxoohfPO33GuxwA/ut78c2XCzkU0gUVUtmFx+Q1vvopk3sJB7UyHssxxwSNLQZiAvqtalmx6X+bc3NfYRlGB7x9nsIg4nM6NtQ/9STzsEwiW9y4vwA5NhtWLmcQC//X8FITIBteYmNOKelCzwzQkUE232FYw7wYhA9kE43FZvqUUKmGECW0l/S+JPwrU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB6798.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M1JlWGw0dzhKelAxTU5TV2NNZlJKRGVvKzZnOVBwUFMxanVjcVNMOWFIbWdh?=
 =?utf-8?B?TGRncmJuT0oxUVVYbUxrUWZOR2ROQ0FkbVZlYWJRdnpCWitsYUZtQ3dtamNB?=
 =?utf-8?B?NTZyWCs3ZjQ4VGdNc0YyeVVxOS9MY1FTMHNKYWwvZnFIUjB2VkYrNmN1eUZu?=
 =?utf-8?B?S2RvNU0waGs0aHJmQkFZRnVNVEZjL2plNmlRQ1pxRVZBNnhsTjBiL0VhcVlu?=
 =?utf-8?B?QjY1Ynh6WHduYXNsVkw5SnNEelZUY2w3R1pvK1FtaHUwL096MW1yWVJHd3Jq?=
 =?utf-8?B?cDd5cVNqc2ZVOVdFTTNlL1dDKzRNSnVmMkgxZHpldlFkQWc2SWl5ZTJjL2p2?=
 =?utf-8?B?cnRMQU1jdGR1S0tibWY4TWVmekdRVklGaDQyRkJzNGhac1E0QWIveFlPMUVM?=
 =?utf-8?B?NGg0TnJBVmxTNFlSMWhuN0pNREt4aHN1L2lOeXJvQ3lXcjNDZG1vcTlveEhw?=
 =?utf-8?B?QjFBTUpETDBEdDVocSt0RHlXdkFFYjRpRVJ6Y3RObzA0S0h4NEdHeVR3TXNU?=
 =?utf-8?B?d3RJRW12VU1YcWpXTTQ4UlRDUEFYQVRuKzJ0WVhRQXRkTkg3WTFvSzA5c0JZ?=
 =?utf-8?B?TER1OHFkMStacHVYc2NrRndLSFFneWtNWmxwZFQra0QwSnY5cUlhblZkR3N6?=
 =?utf-8?B?RkQ0MGthVDNORUQ2dGlyc2krZG9oVm85elZxZkVLZFlYTk41QzJNLzVMQjBN?=
 =?utf-8?B?MzBvUC9RTE9HNWVFL0Vyb05BdUIwTlU0Y3krQkVuVnJvQkRreHRqajBJaWh4?=
 =?utf-8?B?SVhnd1plbStMd0RKb1NvZ2ZMMnh1WlBFMjhzN1NyejhYTDJCa3ZQa1BYZ09r?=
 =?utf-8?B?UlFVcnREUHpWamNQK0ppUXFCeTlZclBTWEFZYUsweDRxdHRUMENCejlHMEph?=
 =?utf-8?B?RWMyNHZCam5Ibk15OGY3N1hGb1FCZ2xXTk1HYzdkeDRSUVo5MTk5VUxXVDdJ?=
 =?utf-8?B?dnVyVjNJdzZkd04yQVMwUFU2aFJHSGVPSUg5V3U0aUJHY3BiL0p2bllERmtX?=
 =?utf-8?B?Vlkyc2hDbXBYakNxVHd6ZS9xcEFoejlDaDBCUHJHRzl0WVNHcmpRZ3JTVytq?=
 =?utf-8?B?MkFkaDRxbmpXRjB0NE54T0Nud2RXZGNrQWVXYm5PUTNlSXlUMVFobUpsK2U2?=
 =?utf-8?B?MVdLWERuTElHMmJ3N3lkOUk1ZzZOTlVPTHVuYmRzaUlIbTR6YlNudHJQeWsy?=
 =?utf-8?B?eHZUNWlGNWhWbDdFalV2b3VaVDlnM0VxZ1hWd0dScXpyWEZSOFFMNWFkNUM4?=
 =?utf-8?B?S1cvMjkvUFVMM1g0WkNTc2pUV3hwcm1nZTlBK0pyNXYzMG0vbWluSDZ1WEll?=
 =?utf-8?B?L2t6UlpkQitxR25XSmxPMmpQbE91Ylk4aWtlazQ3bW5pT1VtR1Ztckd1czQ5?=
 =?utf-8?B?WXlpS1FNRG1BbXptNlN0b2U4aUNSdUw3WitKMmtaN0lid0UwcElLL3owNUxs?=
 =?utf-8?B?dnhZZEdIUHRxK3FpU2EvcDB3ZnVJbUF4MG1YZytqbHZFS05HTVlzVy9ZMFg2?=
 =?utf-8?B?MnlmVDZ6aDJ2K2lBNnBRVXJpaWNwY3EwSmpyR1VTQkRhaFdhWEtxYWNwTHhx?=
 =?utf-8?B?bSs3N25Bd1BTeWNzWmxKYXZHU0hCdUswUE1haEJMbmNWaGpwYzBHNmFBMzFq?=
 =?utf-8?B?TFdWcUpRd21oaE5ndzUwcmdVMHFlYTVmNlRMTmFSZHRCTHdXSlFwWU1XQ201?=
 =?utf-8?B?ZWVWdU5SS056ZkZXeWU2TVF2dWFKVGZxVldFZzN2REVGMUFSMStBbUxhMnNa?=
 =?utf-8?B?aldzcytoaVNxLzl1azZvaTNTL0hUekMrbDRwNEFqT0FhUDNmT3lDTkgyRzRX?=
 =?utf-8?B?OXRac3huTEFsajE3L2NPU3hoYy8wL2k4R1V1T250UUV6aXFTQjgvcGNrVWpz?=
 =?utf-8?B?S1lLSUlrMnI4SUk1Y1Q3Sk1YSVFrNjB5TG9BMzZNTmp2OUVZa0N3WG9NVVBB?=
 =?utf-8?B?dDRoUVR6bUNNdnZrTEJnZzd1eXVVejM3aThDQ1RVNEp6RDBWYUlUOExHMnkz?=
 =?utf-8?B?S0tKbUkyYXplcC9VR2g3bHNJRnVyRm82Wng0dHJNSW0vTzcrWWV5cVdXWGNC?=
 =?utf-8?B?UnlsSEY5M0dBVERMR2dkeUNkWmQ0S1hZdGRJcmJZUHlsSTFZVkxRQ2J2N1l4?=
 =?utf-8?B?b2l6blNnM0t1ZlZtc0k2MSt6OFNZeWwySyt6bmtXV0dkSEQ0bmo1aGJmbTIw?=
 =?utf-8?B?a0taNmhnN1hVVHhydkdhWmRzRldvaGhmQk5vWjdVdFNSWXRoaWJDcEpEYm13?=
 =?utf-8?B?UEMvOGNnNkJOd3VYSUVYU2lMUTczOGFsMUJFUXFyWWNRWU05ZUFGWEQvWkkr?=
 =?utf-8?B?QTd1RzNJeWRKR0xNdkNvT0R3MkpXWWhXTCt1WUVRSkFXZ201WkxEdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7f31205-39fd-4869-d41c-08df5d07462e
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB6798.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:03:13.5497
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CvDdXafRQlHU74c53+dxUXZEqbZG5Uzg9y2cTBxo/b9n8xbsT2ojQEBgo14C6YX2OEc1YKGk/BShrNQ5z27s0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6210
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_050339_687107_784F9263 
X-CRM114-Status: GOOD (  12.44  )
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 1:15 AM, Andrew Lunn wrote:
> On Thu, Dec 17, 2026 at 05:57:02PM +0530, Suraj Gupta wrote:
>> axienet_probe() only warns when axienet_mdio_setup() fails and carries on
>> binding the device.
> 
> Is there a reason for this? Maybe it would be better to make errors
> here fatal to probe?
> 
>       Andrew

No, I couldn't find one. It has been a warning since the driver was 
added in commit 8a3b7a252dca, and no later change gives a reason for it.

I agree it would be better to fail probe, which would also stop
-EPROBE_DEFER from being swallowed.

But a MAC whose PHY sits on another controller's MDIO bus works today 
even when its own MDIO setup fails, and would stop probing.

As that changes probe behaviour, I'd rather send it to net-next and keep 
this fix, which is going to stable, to the oops.

Regards,
Suraj

