Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFFF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L1EV51Js;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=U534WiPN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4rK+LiEe1EFA2TAUXCM1/tnMddj+B1IdlQtegBKPvlA=; b=L1EV51Jsj63SIRzWhm7Zj2aZvk
	frohpNH0zslH3c6ZUJRNOf9zWqGTUpdS9EY8Ql+DoMO20xbwsQlg31QiL11QaazYN6fwInsNY8oXv
	g1yGAYqvaiz242OKkFrA5U7c6AbHEWL6dFHJbLq68oGA08jC1D2yvHcfgrr09EU9Qr20F8Mo/fGEl
	1HnEl8gU2/HFLhdPPap0FqLw3OkZ9jLYAvA2S5Tlgz4S/3FRYWYHYLsMFvuABGs7vL9l1qae9+SwN
	aduBzWYCc5Kpbtpxre0Cp+22CESsBAd7DW9oK/VJXQuRyjZL4YnWPpvq24v/l3AV2Spw5Z9Lpnwbl
	K8OgwCUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfIL-0000000Eo16-0eoz;
	Thu, 24 Dec 2026 09:39:33 +0000
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfII-0000000Eo0j-37id;
	Thu, 24 Dec 2026 09:39:32 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dJxN4lnhbuQiDv2dr6vxblzN73RqWNB3YC6L5iv+9ZXgJnJBHY7IZNQ4yblPg+qc5D2BVFVoI15h7rvajqolyJoZ0ry7awYYvxIFT1ULBModUsRYsPXK2A+v8OyOcF2wq6ULo4zFyI8P6QoWt+IPbH1SE8HXxRfOK04rsYZBDknATwp8ovpq5F+quoYy++KA2Apvv/XsWrYyOgQDyifMwiTvQkddt6qPnidUbihDgbH1lUureResWUkh+yaSczix/QFVtIe7WHQdGvpasflvAP0v+jiShEu9oJUEvJTzz8Rca9KdqbXC/JDB7ub6z4SyDUBpZkzZZd+hHNeOw3leBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4rK+LiEe1EFA2TAUXCM1/tnMddj+B1IdlQtegBKPvlA=;
 b=SdKMzJReyVhpBfri5TSFb/HANvJq85tftZN75wfvLL08g6HsD9UnqWScHW2aPNc6bwk2oQpCnt4X+b7cDWZXaQBPWP3+Qs89rBoE/mEcqxq84R7hIrkZBiBdhmmeCa+pE970WE1T+XXLw8ikI97YuMsyxdmfUUP0dOYnAmCDEYilEsOsjlvVimVyzP5MtPimg1jf4/z4dunb5bscIEXhPWYkQTAouDTkAbB1/kOSmBO33xY7WOxWsrszLVHAu+xvy7R9au30uDooKq/dnFkieNf+nIq47bG34Sk7Qs8LPfy0wzQ2fLpLmzBFVNPz9Z2vRYtVVWp5BAEVbhEN51DZRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4rK+LiEe1EFA2TAUXCM1/tnMddj+B1IdlQtegBKPvlA=;
 b=U534WiPNxApaQFx6HDveWvh7wKsNJHIIXAW8q6lAqBwHRyyRDJbufV1Xsb7yNwoLh54hI52ufh/Dj8RH1K784A/JJiSnOHAKiCZLNnOsqUs6WAIfgUOph4gSK0rqhh8bSBlLfpseue6LShtujfxhi0RGmzx/nZMIuVaSJfJEpFmNQ60BcS+eWOw8mUbagJY6ycHcxnXYij115R0hC5eEnS8743lI6yQLYIeTSXXniIUoK96/TJMQAaNjxId16pU6P2RMeTmN+Pxwy7XxjQILbT5YPFKOuMzqI4bOAh+tDf8tKZZBHaO9L36qh09gBjDL31LyUKKJWXveB0mWkznabQ==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by TY0PR03MB8277.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 09:39:20 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%5]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 09:39:20 +0000
Message-ID: <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com>
Date: Thu, 24 Dec 2026 17:39:14 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
Content-Language: en-US
To: Mayank Raut <msingh2127@gmail.com>, Conor Dooley <conor@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com>
 <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TPYP295CA0032.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::13) To TYZPR03MB6896.apcprd03.prod.outlook.com
 (2603:1096:400:289::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|TY0PR03MB8277:EE_
X-MS-PublicTrafficType: Email
client-request-id: c7ab847b-14c2-4c8d-9e46-34ddb37f3218
request-id: 5d69f05d-70f8-43f5-e4bb-08df61a1c921
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|366016|7416014|1800799024|376014|4143699003|56012099006|11063799006|6133799003|18002099003|22082099003|261021121427099003|261102123227099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: UoMv2RYN0snZjuiu0mPm3VkDYWXrYYWYTead5Voj8XMgNqt+FEYQqDGDofIHj2bRzQyzbeTmTIFutrR6bEG/YvY3WHh5BOW97CMxhKhzMyRKSkSZLn33iS2z6idu0UQs9dQHU2w15lNXCfzfMMwke90ykAz72QH2DGl33S7m1rUko+cEQWoWqFEoJyH13C4/Aht0voKSoILydL0ZZWcMFvLj8IJjnsavmUpACdED62c0NmFXC6SOorQmX7ayibsT9kDC9eO2o2FjVTJfi45bPtXz8tzIOoxFPqtEKEqEx3TZgPufIojnfyfiQqAN9pvvaS5HWmtH8B7fgLGpz3payrpeV6m4zwJdD4eSuxPLvs5bAtzVilmXeXE5XKEo51w6nu93v6EBo8wxL/oqJAV96b/0+J4jff5tkr3az4VtD3NcK2N607klb9lu8a1mN1Ca7dZ5M4KZbfbBTT8R3+DrjIt7Yr8bzZQa1qbYHBTHemXoT8+HkPKDw8sVL9f1s7CgZaPfLSqai4ZIklrIlZS0DJPpAMvobVHPMFbOEV+DCPBXxOeP02rMb4Wer5Q8GcorrwztIyUohzhDO3JPFaPBeD4J2zIMkkgLbZQEFSUN9apSIkRikbeUAEU74W2uJxosoMrlniiJb1uGCI2prEPMqyTqU5Rt88LBb3EVuliiSiM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(7416014)(1800799024)(376014)(4143699003)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bHZLL2w0bEcyS1g3ZG12QlJrRmg5YTZodDFJN3htc1VsMnR2M3B1WTNlKzVG?=
 =?utf-8?B?SlBCZld4M3BYL1Z1T0lsc2ZFOXRjUjliQTJMdzdmQkJ5QUlCQ2hkU29YaGk0?=
 =?utf-8?B?T1MxR091NEdIb0xaeVR3VTNGNUpIOXM2cGt5TWhGNHp2Q3g5bFVuVW5qelpD?=
 =?utf-8?B?YStQZmhaUHZwVkhLSXVlRy9RVk04UEdvTVZhVmZULzdQdzQrclJpS25vb2pv?=
 =?utf-8?B?L214MmV2T2FEMGd2RkN6T1U4TTFVVXZPaWY5a05qd29YRGErVXE4VVZNZVVH?=
 =?utf-8?B?c0lOMnhuY2RoTTdPYURXcDBaQjFsN0tRNmVGQVBzc0tWZEhSVmkwVDlxdWJX?=
 =?utf-8?B?V3FaUithTGYyRFgxRmlOMEZpZm5lbVQxUjRNa2xrM1ArazZ3VXRLZE9SK0li?=
 =?utf-8?B?ZnEzRGVMcG1iKzFFNklyK2dMcnVHMXNReGxtZ3NRa3FUcDltUnVIeVNJanBw?=
 =?utf-8?B?Rkx0aUgrTlNkdkRjY1llQy9oOFRsVUtjL3h4TFNLcnkyMjRxdWNXRmJRMk5p?=
 =?utf-8?B?SWpJUXpvaC9sK0NxcHF3RzgrWXRJbDhWeW9OVGE4eWJJUTF2V3BYRm1hbnU5?=
 =?utf-8?B?VHJRaHpBdkMzc3RtRHZINjJ5bmhQL3c3b3B0K0c4bGlNeUN1eFFSdithcUt6?=
 =?utf-8?B?ZUQvRUE4a3BzcEJ3MkE2UytoZFA1cGVCY09GbVhVVDNaMVBOQ245L3oyL0Fl?=
 =?utf-8?B?SjhvWUhSZ1QvWHJOcWw5SExNYytFcCsyV2lsYk8xVmlwTC9DaWJMWStFdzBF?=
 =?utf-8?B?MWNJaDZhMUhWSFRobnFqeEcrQlFBYThSeWJSbUhHQUtLdEJOdlZtemQyWXVr?=
 =?utf-8?B?ZWpXd0hCUk5JTHg4ZThNVFhZVjhkV0hOTGViUUNYU1RSL2Y1ZE9udlVuaVBL?=
 =?utf-8?B?N1pnUFAyNHNMY1pGbGFtRUhlN2xSODRNZ3pZVXpYSWl3bkZHWVlOVUFxUlhq?=
 =?utf-8?B?YTFaaCtlR2hha0NVMTFhWGdYSWtpa0lOUjdNb2UvL0lWMnZUWkxIMVdPSWlm?=
 =?utf-8?B?TUxrOUtKMkxVNDZhNDZSMW5Hc2QrTDZIeFZGeE1GNDNKU05EV0Fvb2kxUWlo?=
 =?utf-8?B?YnpRSzRxcVhYM3BVcWR3dFFPZThyMUl6bGVDamszdVFZdE1FNUVDQjVQUWN2?=
 =?utf-8?B?T3dJZzJESzI3WTdsbDUvR2grdk9Pb1NYZTYyaW9yUE9nUXhxZ05tTDZONytu?=
 =?utf-8?B?dXYzMVJ1MW5GV1kyMjg1Q3ZRTUFuUzBQNWJlMGY0Rk43aDhST2tCYUZjMFd2?=
 =?utf-8?B?OU9QZ1lncjZtZ3ZzZ01uK2p0MmFvUFBuNkVrQUJYSmx5ZXBKM2pESmFEQVAx?=
 =?utf-8?B?NDRvakhhVllUQnlYbVN4V0t6aFFyQWlIQ0ZPZXI4L1lLSmNMUzhGRWQ1SExQ?=
 =?utf-8?B?d2M0VzlQV2JiM0pFYmR1Q3hKbGt4MmRuVlZ0TWp5aGpKVEd2bWlzZVc4Zk4y?=
 =?utf-8?B?c2IzN2tZK0RnMmdQbG1JbGN4bTJCeGNxbFRHaWJTYmxEbzNHMk9rd1h3VTlh?=
 =?utf-8?B?TVhha3RSd3lVaUt5dHVBclAvSXhPV0ZsV29MUFJzUFVYd2FkQ2ZhTjBSR1Zz?=
 =?utf-8?B?WHJKdTdsd1djOW5oandVTE1GZHNseEZvTStaU1lGZHF6cFhkbXRBeDdqTVlY?=
 =?utf-8?B?ckEra3VlMHdwb2R6MEYvVDBFYTRzdGhFa0tGczNIL1d3c1U1TWhRZnRqS0NQ?=
 =?utf-8?B?Uk50NnoyckdjY2szbjNnb3pDb3ZqNGxkV29rM0ZOT0Nmd2hyWFNHdms1djdt?=
 =?utf-8?B?VXBVOFBxMDkvd21MT3R5SDhqOGhlREVxanZTVDdSVTI0cFk4N3p1cERBbWlM?=
 =?utf-8?B?NnAwM2xvUVMxUGpkM01Ba051OE9kOW5EZFp5MVFpblYyL2FXd1NNR2lSRGEv?=
 =?utf-8?B?eGN2U3hXYzEvUEVFSVVGMjlyeUNlVXNudzJDaEFvMGgrZU1lNmZpWmJHV21O?=
 =?utf-8?B?UlpWL0VCUUhVaStTR25odkxhckk2MlVRbFpBeFh4aUtZUVgrb09sUi9pYVVJ?=
 =?utf-8?B?bHJ4UEJhNzh6cDgwL0w5NUI3Z2Zuc1NqQ0JMbHFRTlRtcTVOVkZaV2k2eEFW?=
 =?utf-8?B?ckVvWEFDT0hsY2ExckhsaVkvcUZSSU56VVFJK2JzMWdrUXFhZ3dhaXl6Nzdl?=
 =?utf-8?B?eXBmZWRPUlcwdytXU09aY29BcnloRnFWMERkYUViVGFWMHExNkRPUFliL2Y5?=
 =?utf-8?B?M1ljNjIyeVpsWHpJcTVpUDg0VFdKRGhpWTN3cmxLR1hYanVsbGpETFdCbmdL?=
 =?utf-8?B?bElsbzZsNzB4MUptRnJsVTY3emdOR3NnRnVSVk1uQmtWTUlnOUVHbU5WaHZO?=
 =?utf-8?B?RUtzcnFrVTc4cHQwZ3Z2cVRiTSs1dHBqQWIvMjVHM2dVS1p2akFNZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d69f05d-70f8-43f5-e4bb-08df61a1c921
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 09:39:20.3309
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v3ADeumlSjPZMnrundaL/TX1BJG123YhaY35ESxU1TfaY41xsL0OQW0i1+4LvTNeMVMHXEGncxR7aK2Lq1j34IFQImud+VGPu3GYoRW7vqY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR03MB8277
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_013930_800267_1F5F49AD 
X-CRM114-Status: UNSURE (   9.74  )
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
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mayank,
    SC2 can reuse the existing pinctrl driver for the new architecture, 
pinctrl-amlogic-a4.c. You only need to provide the corresponding 
bindings and DTS changes to support it. There is no need to add a new 
driver. You can try it out locally.

On 2026/12/24 17:28, Mayank Raut wrote:
> On Wed, Dec 23, 2026 at 11:10:07PM +0000, Conor Dooley wrote:
>> On Tue, Dec 22, 2026 at 09:08:20AM +0000, Mayank Raut via B4 Relay wrote:
>>> +#define GPIO_TEST_N 86
>> Is this an actual pin?
> Yes. TEST_N is a real pad on SC2. It is the last pin of the peripherals
> pin controller and a one-pin bank of its own (pin 86), with its own mux
> field (bits 3:0 of PERIPHS_PIN_MUX_F) and its own GPIO, pull and
> drive-strength registers. Patch 2/2 registers it as the TEST_N bank, so
> it can be used as a normal GPIO. The A4, A5 and S7 bindings describe
> the same pad as a one-pin bank too.
> 
> Mayank

