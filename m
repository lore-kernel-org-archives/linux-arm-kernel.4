Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6412F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HOuYJTQQ;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B2jw3Twb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n02nToTPA8EQnJHQ6TpDG9/7vgpSC4tnECZOb4crFjM=; b=HOuYJTQQn8S5baaAlbMuNkzM+B
	/PaapEvTiTXK+d/u5DEpt/AiTErFyqh6YI4JqgrRpfbccFRSaNWxynhFDQYXYI4+CX2TkpPDUvz0U
	Iq4np1v9uxzwUb13OsyObHGuvK8gJ/tcMp9LdDuT9HIf/P9LyEzICInwhMVeRMd8dNOehTqxcUH+S
	RXRnmNSjXmu/qH1Ync7wCgoY/GrCXUEsL4K2QDeoG2K31WZ68dTrtk674XuXWxSAgJM3rV+YElvf6
	TZ6BwF4YEo1GEKMpxKsgJq61VNDOwSoC0cwty3owmxF5UXlXd+z2YUiSyLq8a6Avgk0qJ0jGST9e9
	mU9keAaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUeX-00000000g9n-0Pbi;
	Fri, 04 Dec 2026 14:52:49 +0000
Received: from mail-eastus2azlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c110::3] helo=BN8PR05CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUeU-00000000g8a-0QhY
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:52:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZRAG9oUJwOa53A5xkKKDmJVoJJUFNkdqn/V9t874OXL4n3uqv7d1vC14CPr1laG4e9ttvMApXPX4+h/Q0LV60HCv2+7knY5K+G1Td7B0a5X9XA7V8PreM3ndM9cyF3RcqqJXFzg+RMi0yHYTYx5P7g7vjhWUev29uxsoHjEEKQh9WIwkRwyH+eeWIna6OUzUO7rFuchcipdN1E3nV8R4VHFotewVo50enxos2amtp9L7x+eay7J36mCinCeTSYIxYku95xhbPzUyoJre7oQsaKSH5pnOUME5+0ZeeQGfQ6EzE8IOAik2GZmwgRhBoR1vcvtBXFT9nZKdNfCTqpNnwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n02nToTPA8EQnJHQ6TpDG9/7vgpSC4tnECZOb4crFjM=;
 b=T93YAH4wDBsikkmfngiTseJb1lJxtGpNA/zXN80hLJv6o4939k1Koyqg/yTpVq6q81+xClRNDPh+0+oCttJHAgC50Ialvh8YZ5SA/NubNsXwwHB8ok6us48wR2UUJYJjRjM6OfJ44jkTWbxX7wJD9RhCCTibMI6GZ9mt2CVbWO7VzLVrs1vs6aXZjMjQYnOtf01+1iWMzrhkVQeIuSNODxFt6Vy6r2vNbW37fHVBe7Ya8id5k1Fx0vDMFHC2Ove2Np8x22wNI+iJUJaNQmQ6lIJY2Jcp0xIwZsVw+aZXSkeo6ocivvWTIWrPtk90MoCSdXD8lfDmFF/m2QrVfOQSZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n02nToTPA8EQnJHQ6TpDG9/7vgpSC4tnECZOb4crFjM=;
 b=B2jw3Twbvof1td35pX7Cv637TyIiEOUqBJpKmSIwcPmvq9HXHWqMreKyVfJB2PaMzb+buaRbOFYbmkZ4bHYb/2oZUundJLHyKFVCbYBimZweixafA0nTHt+snOqqFhO/178kFCv4vihTSx/67AY3ApihHYA8GvgOjsI4udAZeHY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by SJ2PR12MB9192.namprd12.prod.outlook.com (2603:10b6:a03:55d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:52:36 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:52:36 +0000
Message-ID: <42d09dee-f960-4739-84f2-245aba4de7d3@amd.com>
Date: Fri, 4 Dec 2026 20:21:49 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 3/3] dmaengine: zynqmp_dma: Add per-channel reset
 support
To: Golla Nagendra <nagendra.golla@amd.com>, Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Michal Simek <michal.simek@amd.com>,
 Michael Tretter <m.tretter@pengutronix.de>,
 Harini Katakam <harini.katakam@amd.com>,
 Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, git@amd.com
References: <20261204-v7_reser_series_adma-v8-0-f160586a3b9c@amd.com>
 <20261204-v7_reser_series_adma-v8-3-f160586a3b9c@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261204-v7_reser_series_adma-v8-3-f160586a3b9c@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0065.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:267::14) To CY1PR12MB9697.namprd12.prod.outlook.com
 (2603:10b6:930:107::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|SJ2PR12MB9192:EE_
X-MS-Office365-Filtering-Correlation-Id: d7444310-5dc4-4cb9-d795-08df521625d0
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|921020|10067099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: dsZ1ZgP6OaCVt2uK9hCyhP98wWzv6zfMLvK2n4bAru9piw++IUg7pR0tQbNu3ykmtgUR3eIJBdww6CrUGdtU9tGTVcKBsngPwI+pUCg0LkBEqdgZrUMd0sAt4Q5j5Fo3dLixjDmvAS8QLrSmDNuyeA/lJHtiSzHRYlJlYHz5jBxNvYEdu0FAdjg6PxwbiD8ICVFkOE9lEbe608X6tOGPBPWDodpgKeFQAs7DJiRzpG7QbwdS3qoKrOOZF4N7EMQW8TpVe/pupZ8+ioDIo0oAwgmwPUuiNrQhP8mRIYd8Mozi7Hll/fyUgeyjEv6p264WmO2qarn4hpOkYPa2eZ+ZDY+QMHwStvXSy8w3uk9vT0Ei2WaUTtESZfhZCbYbln9R1iUNmOTYXejFm6k5Cq+QALGlzW+OxowoeEfI2Wv4I46PpMCrELJSUCOtRuW2VGJB2gOc7aqSzKh9T0060PVjYBxk6w22RZg9afYjmu0QUWgPgUFUI9fFmv4YZ3sxQ1St6drRUhF44jQhbVV5nYy/B2W+XZErg78oS+Bpa+8QNjOlKrbfh5KQhxFcxcAQFxOFEz1+Ox6BYC9VM6aSo1Y254GHs6asQGJWZqApsuemRY48E9tHvIYg3fEWepH7PfcyCGxrdp/N26l9WCxJI+uE9f6DiLSIHKSmnbitn1Wv92PD8/9WljcfLflFI6+AmtuA0egZEVur9S6NWd16WuduBg==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?REYvc09JbXkvNXdXamU2UWpwWDY1dUFKdmQxZ0krNUxyZnlBc1Y5NzRkcktO?=
 =?utf-8?B?UUZBUEh4c1NPVnZlM3NKeCs1Q1QzOGF1YjBGSEFkMWs3cXpoemZPMHVzZnhq?=
 =?utf-8?B?UG5WdUNkWDNNQkk1eUFxOGdGYlVEdEoxajlTVWtXMWsvc2htd0t5ZndnV3lt?=
 =?utf-8?B?K3Q2bWpyNEJuOWRVNERKbUdpMXdGNm1iUm9yb1loYUlUaVF2TTh6Y1RnUVht?=
 =?utf-8?B?Z3BrQ1orNGRYMFpzK0pQeEltNHpMdWZ1NkZOUTF5WHl3ZnJIcDlaaUhMNlRP?=
 =?utf-8?B?eXdFOEQ1aVFzVmw1d0ZHWTZ2RGhLQ09qVUhMYUdYOTRRN1doRzlpUW1rOFhU?=
 =?utf-8?B?ME4vQUc2SXBWYngvMURpL0FKL2FESDhTZi9oTWJDdXJmYXhETFNqWHREaXZS?=
 =?utf-8?B?bWE1Q2g2cFdHUE8yNkdVZEErTTZIQ0F5aSswT1NsNnFjSmRWaGM5aVFrK0w1?=
 =?utf-8?B?Z0dmWmwwRld5UmRHbDVxc0tQTlhlSHp4WGRYSTduU1hBdGVBN3lvc2RFYWlG?=
 =?utf-8?B?WVpVMSs2THBJOXlPNlBSMUR5R1VISTdmZU5PSmNTb0lyMzFYZXRrV0xTa0lz?=
 =?utf-8?B?S29kNkJTQ01hWVBESXpOZm1IK2loajFWYllzV1QwSGxYRmNTU0tBZ1hjanI2?=
 =?utf-8?B?NktSbzZ6TFNycEkyaEpxcnQrNVZ5MjdzR0dzS3haODBhd21WUTVqL2wwTDZx?=
 =?utf-8?B?UDY1eGx3cEhwUUFWeldYZnFlTGdXbHdzRXNENWVjaWdoczVmeHBtdGNYdTl3?=
 =?utf-8?B?THBPRXUxekxNR0ZOZUdqMVNuMWxRN3hraHkvVm9KVkxCWmMrWEg5MXBldVlY?=
 =?utf-8?B?UDlReEFZbXpFaVhSeXJMMkM0MWpoWkoraW0yVUgrbmVIeVBUWVp5cEZ3d0Uv?=
 =?utf-8?B?UEhqZm9jbEN3RnRwcUhsQXlRcC9sUHlzKzNxcVlCWUlPUDloN1lJQWZYWm1z?=
 =?utf-8?B?QXcyZlBPWCtKVE4wYXhleHBKelhneDB4QlRFUnhZL0lMa0RoRjRzQmxRcEZZ?=
 =?utf-8?B?aEZrcnBITnVueW52WDl4V3pyQy9aZWQzWnRhdk45NXFoS1RPcnJMaDI1NVA2?=
 =?utf-8?B?dHhUZHg2UklCaGdLczRFTmhzVnpQNVJQZ2twNHR2cUowcUxCMHR6V0RLYTN5?=
 =?utf-8?B?VzR0MWVxVmpBdHNJNGhqTUtORGxsOWw2MU1rVzg4Um50cklkUm5IdVREcWNK?=
 =?utf-8?B?RXBOU2NzOTZlM1pzM1dubGNYdVpzZXFwK3FqandMVk5SK0dFZGVJb0FLOUFv?=
 =?utf-8?B?WWdQWm54RUJUQzVudnI3M1JVeExkTGwwNTB2RGY3NU9tUmRFWGxFbzg4Y09C?=
 =?utf-8?B?UThXejFsTGlaNzRILzNVRi8xeUw2VGNZdFlOOE42SFE5NnJ6bm90cjVzZlA1?=
 =?utf-8?B?ZVZkNFBQZyttQmV3U1lnMnVqQzVrMTM4NEZZdXkwQmNsdytOcDM3UWlEZ083?=
 =?utf-8?B?Z1RpU2hLVmVTZHpBMnRJcHdOVVQrODd0aFN4dmVVN3FjUG5CSGFQVkVXVEJ3?=
 =?utf-8?B?MHZBMkxwTEo3WEUvSmxPUEM2NXh2VmxiUFpCbkp6QmNPTktmY2pvUUVZN3Nz?=
 =?utf-8?B?N1FQNlk0aENqcEpKaStEYlZjNXpVaHplVG5kQjVQaThRRlN5TjlhZTVHTWFp?=
 =?utf-8?B?SGNvUjVmd1ZqQTVOUlZrTDdPOElOejdqek0rQmhEVVNoUVh2WHlPZFM3Ukhy?=
 =?utf-8?B?MU9JTDNKMENmVGVLYm9sdGJ3TE9HdENIbFdNWVFHR1ZheGhZUWRJaU14cHRO?=
 =?utf-8?B?dnZkell0d1dqdEpGUFIrK0hUZWI2V2lDdzRqbldKdkNvamw1a2hZaUlGWGxh?=
 =?utf-8?B?MnpheWE1SC93czN2T29BbUs1UnRMZ3BVWUFDQmRIckU5MEdEWHJ6NUhoSTdv?=
 =?utf-8?B?SFZybzVGcy9MWklDV1F5T0ZOQURsaGpCQUNVaENSRUJicHR5MkdaUm5KVWxD?=
 =?utf-8?B?aWlSanhhTmNMWDdqanNvWkpSY3Y0R3Z4Nm1FL3V1bjE4dU8ybTl4NFp6NXo5?=
 =?utf-8?B?dWtJLzRDOWg2MHRwUHpLY0dJQnRlbUVTRVUrOVo2TkVaTkZsa1lSZWlkcmNa?=
 =?utf-8?B?S1FBL0w0Zm8yK3ZHUHFiSGV6SVdCdmxYa2tkOEZBamh0SkFVZGN5NVdGd2ZX?=
 =?utf-8?B?VHBPRG9Qbm4xaHd1eDBqbU12Y2hiazFnZDFZUzczdDdodnNEVGx5R3ZRWVF0?=
 =?utf-8?B?SFd6UDErUk8yS2t6d1QwaFhDRXRDYWF3TkpjU01Ta0l6NjNpMG9Ob2hIcFlL?=
 =?utf-8?B?QmZYOVYrczRQVkZSbFFWOVp6dW0wYVNhNFc4ajRtdnZ1S3FzQzdZN0x0VkpF?=
 =?utf-8?Q?Awti+0Ma8rWcAss3Y6?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7444310-5dc4-4cb9-d795-08df521625d0
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:52:36.3637
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xLI1jkNXVLM9LdlDYqaMHt0C0Lw8hnSw0iqznccIoE7eh6pV/5bQrYAJi2X+7AI/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9192
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_065246_167100_A00ADE62 
X-CRM114-Status: GOOD (  19.46  )
X-Spam-Score: -2.2 (--)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/2026 2:28 PM, Golla Nagendra wrote:
> Versal Gen2 and Versal Net expose a dedicated reset line per ZDMA
> channel. Trigger a reset pulse during probe using
> device_reset_optional().
> 
> The binding requires resets for Versal Gen2 and Versal Net and forbids
> them for the legacy xlnx,zynqmp-dma-1.0 compatible. Since the same probe
> path serves all three, use device_reset_optional() to reset the channel
> when a reset is described while allowing legacy devices to continue
> probing.
> 
> Remove the generic dev_err_probe() from the zynqmp_dma_probe()
> channel-probe failure path to avoid duplicate error reporting and to
> preserve the original deferred-probe reason set at the actual failure
> site in zynqmp_dma_chan_probe().
> 
> Signed-off-by: Golla Nagendra <nagendra.golla@amd.com>

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Thanks!
> ---
>   drivers/dma/xilinx/zynqmp_dma.c | 10 +++++++---
>   1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_dma.c
> index 3b7dfa53f972..044e853f7724 100644
> --- a/drivers/dma/xilinx/zynqmp_dma.c
> +++ b/drivers/dma/xilinx/zynqmp_dma.c
> @@ -19,6 +19,7 @@
>   #include <linux/clk.h>
>   #include <linux/io-64-nonatomic-lo-hi.h>
>   #include <linux/pm_runtime.h>
> +#include <linux/reset.h>
>   
>   #include "../dmaengine.h"
>   
> @@ -930,6 +931,11 @@ static int zynqmp_dma_chan_probe(struct zynqmp_dma_device *zdev,
>   	if (IS_ERR(chan->regs))
>   		return PTR_ERR(chan->regs);
>   
> +	err = device_reset_optional(&pdev->dev);
> +	if (err)
> +		return dev_err_probe(&pdev->dev, err,
> +					     "failed to reset channel\n");
> +
>   	chan->bus_width = ZYNQMP_DMA_BUS_WIDTH_64;
>   	chan->dst_burst_len = ZYNQMP_DMA_MAX_DST_BURST_LEN;
>   	chan->src_burst_len = ZYNQMP_DMA_MAX_SRC_BURST_LEN;
> @@ -1140,10 +1146,8 @@ static int zynqmp_dma_probe(struct platform_device *pdev)
>   	}
>   
>   	ret = zynqmp_dma_chan_probe(zdev, pdev);
> -	if (ret) {
> -		dev_err_probe(&pdev->dev, ret, "Probing channel failed\n");
> +	if (ret)
>   		goto free_chan_resources;
> -	}
>   
>   	p->dst_addr_widths = BIT(zdev->chan->bus_width / 8);
>   	p->src_addr_widths = BIT(zdev->chan->bus_width / 8);
> 


