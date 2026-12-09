Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5B3606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bAUYnyJy;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=oH9fuBa6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2Zo7uEKBw2yzz6ztXHMiP1xwq7oOCv8yghd8VuPn/nY=; b=bAUYnyJyorzgktUgPTHem6IPRM
	WnZiu6WnE3nR18B/EdvsQfIKJO2S00JYtrH2zqqGALjqUt9jTvfFHbfAEKPbhaaNWixYO/iUJbg4e
	VibWTgKNMvxJphA2zzlDps4TVY7M1m/rlujUEb4VxSnHVNQMlvBFi14yt3cMWSLlYvFFOtF70uZnq
	t50XPcG26fftV3j2NCRr/Qc1Eg2OP9PGblY4qZoy278x6lz2pki9AEmJVwNzDw67YmwJNbVLMbWsk
	dRUXytVRCAhd5YLfIoNj6UTYbPR9dHmmY+sNtcjOJrwWrsbqTCcgQf1QregR3NHozL/HnEFo9DD5Z
	mzPrgupg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCEJ-0000000B6Bs-1izx;
	Wed, 09 Dec 2026 07:36:47 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCCR-0000000B5hX-1313
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:35:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e05V9Qgg+UNifs4RyotX9ahP4ehiNVfgIqZvFQPc/Ikl963bvlPUH1iVqoTtEfPcgq8qVNqRGJ/hRYAt1bhFnHRvzLk2jdxOiLbHhKBIiefOqek9q+WDUr80zhCtSyw/fjo5w4HNXkkVDMdocONhaT4AzKjuoHIHvlewkGhfb0IAe6eZ8c4kBbNJ4jBSsRmR3ehyOXkhWIJ0rQFrEnMpuvuasD/o81wo1KqfH/OihZTM9Y+L8G2ZK+ZCc7/c8yaQoE7RfzMKiPaVu2CgqwKm8N2LqulSM+xByfWXDglBfWBN4Gt21MYeEzlydaDAy7Bee3QYv9mXnhDn25deotb/6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2Zo7uEKBw2yzz6ztXHMiP1xwq7oOCv8yghd8VuPn/nY=;
 b=IsEMVSBCgW2sZmRtr+qUR1yMLjKTCJ2GANGRdbrK/iSP7CKpmds0eDbTP0r+i0L6RV5mvCKW2cGKBSEZZRWp3RcY9PlrUSjF1RnZuleAPo9nzZ7aZcwpC9Z8rcOkGy8Oor2Af5OvvregmMZ8RtpUqvfdSiPOyxKIRlh/jgrxWGUdXTM/jA6/lTbxFd94FLq0T8VrLJfuk6sNuVqglBscnnMghxDkV2f/Aixvj+NhCzHq/poPYPv1flXeFO0wo423187fpwHWsnuFh6QG7MHZp0LVel4gPYC+SJCBGTttBNDcPB2G1xyQNV9gw3zhnyAtaRWwLnr0tU4VgvIgXC7x7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2Zo7uEKBw2yzz6ztXHMiP1xwq7oOCv8yghd8VuPn/nY=;
 b=oH9fuBa6u78mmgA3LmEAuJFoITjsqXe4z3ohf5Sf7Bbpqc56KlK6X1jwLPqS32FRAFWPY/wKHUaXQ9oe/F567TR2/aa5xQj76pMwrAxVtOBUdSCq7aKrchPreaFjWSYFh51vmU9/NEsuSD1gLHEalUh33PCuywm9ncUgiyKp1CU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by AS8PR02MB8342.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:45 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:45 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:23 +0100
Subject: [PATCH v2 20/22] ARM: dts: samsung: exynos3250-monk: add blank
 lines where applicable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-20-7c2183eddaed@grimler.se>
References: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
In-Reply-To: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2820; i=henrik@grimler.se;
 h=from:subject:message-id; bh=+HxabB+kL6lopAFGSpzMYjDJFPTAQutder0D7H9rBnY=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRy7PkZNvhrMEu+fPIrglHoMTCfb25LMzXYx
 wxaKCy2p2SJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEcgAKCRCwB25JC3Fh
 a3f0CADKSf80/Zc4Mfe8OmGrT4gb789uR5Fn0YPdD1HjCQV66rAYJqDyDYGdG7X33OHVQ2fKtge
 dt0O21cSmNZG/uxqvzir3uWq0CvKHpauyG+/wizCABKKvbKCYn67CscCePxrlsyHac+ydsvTlmQ
 fNo4QqLn6HzCTy2WLuBaFO9F33VX3ARCk0O03My+bmPWad91RyYP9V/R5iGEchL76PG3DpiwoMA
 zhmNLQG44DKf1Sw9Q1/KhxDciPnXOkPr3/JgLBVdS5KE1ocX8Xr8mAYmSqu672UkUw17gLLmDjx
 cComg8dEKmN0thglb2ZQ9caMc4d3AwyZ+Vi5Z4dGEAdH1TKr
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0082.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:8::11) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|AS8PR02MB8342:EE_
X-MS-PublicTrafficType: Email
client-request-id: ea8ab976-320c-49b3-8ba8-5bcf6b59a2e8
request-id: 03a6698c-b294-4ec8-d44a-08df55c6e526
X-MS-Office365-Filtering-Correlation-Id: 03a6698c-b294-4ec8-d44a-08df55c6e526
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|22082099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|261102123227099003|18002099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: /9kktMBTxC4xA1CHONJOo8OVhmZrz4Rx4AVgUb9Coog6xJ6Csfa5atZeWYYwjdg0+86CVy4sc/tD22sL59DJVHk+cIEgtXg9mnfDKcBVombxBr2bIZzKq9sMj8itkVvWBJ1PDQBjG6CbqE+hxM9VBNEOP9na+xP07oCW8BTtOFuCY1Xb2REFocPjall0DvPlkjJhDwGIP8aPwS1K+e6PMrjvX8+LCrrNqQDulqKAJ8b3BTUKdfSgOzkeNLxEy/gLiflUZd8q+AiOMMzhHb53+3gpM9XlW5y7fNPpB7eJy7fkW4AfKZ9Mgdk6hTDkouM3Ey41foC0Grv6HFi/m4yYQpn0fgnX+D5mX+0NlYlgPyi/cESQsWInWFict2nCAhWLukc+Ebb9ZhIrwe2Gl99XbqeRV0wo/kO9VeQYDaxYh7szCKRlxlYCtIUnf+6e9EvPjoiGMzHZyRoNESoWlw3OTcNwYtSRKqrBR+o1picRlBxEDMFea1hZWCjHyQbxum1WUi+ph5JTm/DkglX08UvEUgVL1PjObUJLJ33DORxEwp5gVFgkitUpuSi37sAQTbqfjIW9KyLdUz7e/65xU8ygSVSqZtHLgR7VxGCoCQPXAnycKA9DnM6j6CqDT5H0+m99m7rzJS0Kde6Eb8OD/SxwHD9uZpPpgDR3xRrEb202fjQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(261102123227099003)(18002099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y3BtRTJOTGF6dHVMTXVTMnBwZWtuQVYyL1ZlQ2t6T3ZHL2txRWNKRkt4NDZt?=
 =?utf-8?B?VDZPdlBUd2R6bGhQamxFZE9GdjFXcDVZV3ZzYXU3Skdxc0hyYzlMaXp1bEZj?=
 =?utf-8?B?R2IxKzQ3UnBJT1B4c3BoeHl2MTladE1zdVNoTHhrNko2Q1V6K3dCclpnTlc1?=
 =?utf-8?B?L29ZUW1RY0N1R3F6ckhxQTg3YVQ0UDJjcW14c05Dam54Tm0zeGZXanJGRU84?=
 =?utf-8?B?bHl6M0NkSmY5cU0vZGh6bzlVamlvOUpDTWJBb2xWWTd6NVg0aHFLMmJsRUVz?=
 =?utf-8?B?eFhWWEtZZTFiNm9Ub0orT211WFE2ZmNrWlBmMmtKeTFKSTl2SlZRdEtHbkVr?=
 =?utf-8?B?VkY1aDlCZ0MzNnFoNzY5UU1rTzQxWTlCUHhRZjlwNk5wdTZXV3ZzU2F5Zlg1?=
 =?utf-8?B?UzVIQmhNQTdHdGFnS2hSSEdPYVJNWkZDOHduZmwvZ2ZyL1JoeFBYVmI2ZXJT?=
 =?utf-8?B?aXZ0Si9oMjMvWlNGaG52YUhnOUQxc3BzSnV1WUV0OUxGQWJpMThKd2pFc0No?=
 =?utf-8?B?M0FFZUh0cHMvRHdWaWZLdUliWVJlczNBd1JuQWowaFRCL3I2c1NGM0JOaFh0?=
 =?utf-8?B?aGkvakZGWUdRZHVFMjJNS05qMXZDVnlnY0IwSGc1Q1E4eUtwL0VyUVBLeGEw?=
 =?utf-8?B?VUdLWFgzcGZpa1ordTRiTFlyMEJMYys0dlJNQkpDNXRKWmNtQ2J4R3AyWnlQ?=
 =?utf-8?B?MW1JMDRuaE1IbjRsTEhFQzBLd0NTeFZjdld5eTZZdzVrUExlMERncFVoSENn?=
 =?utf-8?B?clNOWHRoRlVackt4ZUdabHRyMFVqaTRubGhWNUFaQUxNeVZQd0VGRnppVHd1?=
 =?utf-8?B?dkdLak95d3pVZUlSRThVYWxIWWNvVlpLaGlBdlF6VU8rWWxzUGh1NDRETnZx?=
 =?utf-8?B?OWtnVkVtN2xiUmNyeWRTTkFCSWtIalJKUHlSNGUrQXJIeWRVbEo1akxYbWhr?=
 =?utf-8?B?eUQxTG5SWi9rM1VLcGpwaHZRZ3NOMDNBajFmKzRwSXhvWGNCeWZQYnRESmxi?=
 =?utf-8?B?aExuTnp3L3IxT2lranhHQTJ6L0RHWFM1dzJyaUlhRkI0dUJvMklLVnVqcUQ5?=
 =?utf-8?B?aE5HZy91WUZBSUNiN29qMUV4TFBDV2YraC9VUnhHVDZtcmVsdVNYS0JFTkVU?=
 =?utf-8?B?RGJFR1cxNzYyNlMxMEljeDczSmxIWldHeFNKeHVrSmRqM0x5ZThmQTRtb1R2?=
 =?utf-8?B?alpGTnVXSnZLNGZvZU8xbG42bUdDVWhLRW9manZGRncwZWY5TldCS1dvTWNl?=
 =?utf-8?B?V3FwQUJDa29MYzVLQlUvazlmZERLUzJWOHNQMFBDY0YxY3BWQWdRUmM3VnNP?=
 =?utf-8?B?STZyb0dnSFFuZHFOZWp0SXhBMHFmNy9Yd0JMakZNZ1NkM3E3VHJROFk4MGx1?=
 =?utf-8?B?VWNXakt3cXZPeUZIZmNrc3krdzNoTTlURWc5NjF2YnQ2cHNxTGh0N0U4REhR?=
 =?utf-8?B?WmpuVWtiZSt3WnNuR3UwUDN2Z051T1Q1WDdnZk85eTcrWHdVMHVEd2lxeTBG?=
 =?utf-8?B?NVQ3dTVDMXlqeCtQeWt5a25DUld0TGttYVplelduSVg2Sk45ZjBCNDNtYUk3?=
 =?utf-8?B?d095alZzRnlyenFDQks5MGp1VTNhNnA5dVhUZ2pRcjNMMEpCUXBLQWxDczBm?=
 =?utf-8?B?SWttbDc3emkxTjFDRDEvREZ3b0xOMmJMVFZ1MTlieHZ1Rlk1TVFGbmp6U1pr?=
 =?utf-8?B?SThhRWdIM1Q3SmRQNDJSa1lMcHp1TnF4bXByL0hZamxuaXhtcEpDVzJVbUt3?=
 =?utf-8?B?Ym14dGdxZDB3NitpYkdOR2I0ajQ5NTRFRlBUQU4xTDNkUlZBYTQwcHhkNHJF?=
 =?utf-8?B?UGZsdnZaSWZzakRublFhbjBDdThuWDBOcjZ4ZWpGUXhxU3pTSy9iZURUTWwv?=
 =?utf-8?B?VFg4czFRNzI4enlmbm13Q3J5ajlPUVNIS2NpMnRMMHRYM0lESkdIUnBvdldt?=
 =?utf-8?B?S0xWUkZDVldTSTJNa1FFUEdWWGI1c251ZDBZdTRpUHNKa3hrRHVMbFlBMUxl?=
 =?utf-8?B?TkltTHdPTHlkUXJwQzQxZ2MwUW1CZXZtQnkrOXg5NStwdTB3a0x3OUpoY3Zz?=
 =?utf-8?B?YUlxM3FZajlRaXJCRURmMUllT09qeHpmQXU2REUrazRpV1FUUmdzcnEyTmVS?=
 =?utf-8?B?Yll3L2hDUGNVcndwNmwxMmZFNjBINW0wVG5rWHZOMDh6RjU5b3R6MHVybW9Z?=
 =?utf-8?B?NUFqd3JlbEZ0aFQzQm42UjNpT2lsNFRHZFg0MGtTREVQcmN3VFlBWDg3bFl4?=
 =?utf-8?B?ektzMTNmTHJCaU5VV0ZLUWM2bkpQTCs1bUd1QkN3WDk5bzVyVVpKUTlTb3ZF?=
 =?utf-8?B?dnkxcTMxZ3BRVGxuQkp4MXRWUkhCVWoveWM0NFdjZEc1czJySzF3dz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03a6698c-b294-4ec8-d44a-08df55c6e526
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:44.8730
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y6rU6ga+XmxIUrc1E5+rK8ZWpOXk3ZP1U5b/vXBkMoK6LEd6CXm699tLf3pmyAtWl4++nSzOxHtDWU0KwiLP0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB8342
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_233451_307384_C15864B0 
X-CRM114-Status: UNSURE (   8.99  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Children in nodes should be separated by a blank lines, and the status
property should be sorted last, and follow a blank line. Add the
missing blank lines. Fixes dt-check-style warnings like:

  samsung/exynos3250-monk.dts:178: [required-blank-lines] "status" must be preceded by a blank line

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-monk.dts | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-monk.dts b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
index 8367e7a8e042..f4bd6b251d0b 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-monk.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
@@ -76,6 +76,7 @@ extcon {
 
 			regulators {
 				compatible = "maxim,max77836-regulator";
+
 				safeout_reg: SAFEOUT {
 					regulator-name = "SAFEOUT";
 				};
@@ -126,6 +127,7 @@ map0 {
 					cooling-device = <&cpu0 5 5>,
 							 <&cpu1 5 5>;
 				};
+
 				map1 {
 					/* Correspond to 200MHz at freq_table */
 					cooling-device = <&cpu0 8 8>,
@@ -138,10 +140,11 @@ map1 {
 
 &adc {
 	vdd-supply = <&ldo3_reg>;
-	status = "okay";
 	assigned-clocks = <&cmu CLK_SCLK_TSADC>;
 	assigned-clock-rates = <6000000>;
 
+	status = "okay";
+
 	thermistor-ap {
 		compatible = "murata,ncp15wb473";
 		pullup-uv = <1800000>;
@@ -162,6 +165,7 @@ thermistor-battery {
 &bus_dmc {
 	devfreq-events = <&ppmu_dmc0_3>, <&ppmu_dmc1_3>;
 	vdd-supply = <&buck1_reg>;
+
 	status = "okay";
 };
 
@@ -175,11 +179,13 @@ &cpu0 {
 
 &exynos_usbphy {
 	vbus-supply = <&safeout_reg>;
+
 	status = "okay";
 };
 
 &gpu {
 	mali-supply = <&buck3_reg>;
+
 	status = "okay";
 };
 
@@ -187,6 +193,7 @@ &hsotg {
 	vusb_d-supply = <&ldo15_reg>;
 	vusb_a-supply = <&ldo12_reg>;
 	dr_mode = "peripheral";
+
 	status = "okay";
 };
 
@@ -194,6 +201,7 @@ &i2c_0 {
 	samsung,i2c-sda-delay = <100>;
 	samsung,i2c-slave-addr = <0x10>;
 	samsung,i2c-max-bus-freq = <100000>;
+
 	status = "okay";
 
 	pmic@66 {
@@ -415,6 +423,7 @@ &i2c_1 {
 	samsung,i2c-sda-delay = <100>;
 	samsung,i2c-slave-addr = <0x10>;
 	samsung,i2c-max-bus-freq = <400000>;
+
 	status = "okay";
 
 	fuelgauge@36 {
@@ -447,12 +456,14 @@ &mshc_0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
 	bus-width = <8>;
+
 	status = "okay";
 };
 
 &serial_0 {
 	assigned-clocks = <&cmu CLK_SCLK_UART0>;
 	assigned-clock-rates = <100000000>;
+
 	status = "okay";
 };
 
@@ -462,12 +473,14 @@ &serial_1 {
 
 &tmu {
 	vtmu-supply = <&ldo7_reg>;
+
 	status = "okay";
 };
 
 &rtc {
 	clocks = <&cmu CLK_RTC>, <&s2mps14_osc S2MPS11_CLK_AP>;
 	clock-names = "rtc", "rtc_src";
+
 	status = "okay";
 };
 

-- 
2.43.0


