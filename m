Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49AA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 03:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hcZP+dG0;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=cNfj0dg4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lOemlCVNw9H0aD2C7/Pz+5OU+RXXmW8mkbL8tzPbQ8A=; b=hcZP+dG0mG7vxAQFJ+IIeV3S8C
	ythqnSOtc0x8aN3/he4mhtG7mI7e/rdcc6cfWwIjymXYtU9SQpuPt9o1JJpXd/r6wUksgGkD+3UZm
	FAR8ynw4lQSxwsX7O9vu9uwRgb4yLszRWK9fJkBgFCgaD+6I1mAuGqTm5uKAsNyvrx3ygmrtMp0nS
	8rO3RjYA3cguT8xGfB27ncY2e25Nd+xDnqw0B+jrb8uR1pOTQfUXQQGIeP7D6OLsRylZxWnxvOVeF
	Klk0c1Q8V3uAl53WwrCaaoIX+K4fWf7xpDY01sT9iJrAJFIKh6prEY8W9mQ+vS32i09Pi8ux162OF
	c7MSO2ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalha-000000084LJ-46Eh;
	Tue, 08 Dec 2026 03:17:14 +0000
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalhX-000000084KY-38rg;
	Tue, 08 Dec 2026 03:17:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nnbjoMAbYQbYF0plfLjnLcagSjdXIUCJLLVSeBXYhr1Px6XqGCLADASx9A6chBg1Li5tFKHvVHfRmickql/w59msEUL8qbfeDdqYDyYw8cYIrhv/FF59s18b713Dr5ef246kdtbGlbXqfNRO4HTDs3fkzODY3+siocwRpRtui5r9mfBwdblcBO6MgATpr5rWpBC0ww1mT9CGBsJk63b5SqJuDlLqNVsWbdt8JEOMPBDuRHURy8N3ZQEUjAyNdDdbj+9Wn+23OtQJaNg/2bGghaTnZJzAIgFB0TsBHsY0fma/u6/CwqOD5yws+1i9zURuueVgHa4+fvzV3cJauUFl6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lOemlCVNw9H0aD2C7/Pz+5OU+RXXmW8mkbL8tzPbQ8A=;
 b=N8GK/NP5MUZoWA8YUcuzuqmFMA0V5c3/5zj24e5bXfVS7n03oMp8vb2XvTqh7ct4vIQCgRdf2LhZbAleMPuS1Jb7pKAkSBR11bsq+cO/bvgCiPO5LKIZtoJNhymioh0hpz2PIhVLOEKbZFcyO8IAb7eY+6ZJN4ogO5Ug2bMaznJTmKkOCc2yN0+/LW77uYYUoweuvB45Ek8AQT0T45MG1ir4KVnNHSmemGW6Fj0MW4X0VFZ2KRyZd9Y7jDeiRQ8zJR3Flh9ypa02ObTCCalAVJsoJdLEHFbobt4LXQyua4LdSuT/yhqIqeyOqLWH/n1Q18VvkqSYhC0lOB9SCFJRBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lOemlCVNw9H0aD2C7/Pz+5OU+RXXmW8mkbL8tzPbQ8A=;
 b=cNfj0dg4aT+HZRYbW3vzwjboamqABrQyFN8ENiowVGKnXL1dZ11HlRRujJgJRE7Es+1k2eKmCS24GVvZ+0rU6fjgU7FBGCnKqGe+/e3bNBbCtE8FZGI3gHoOe1LqKStMRvv7K6KRXUKbuU1Q8M3mrnVUi78AjnZY0LA+sWJjnDpxyL8KTfbgrovFMt9oHrADNpe0H8Pda7jcoUgE00RXy4rzZYpgJH3y97dTDdoXcOmbFf1XUvWVE54HFLCIy55dXZTQOn4DfGbuKUg4EFB/y2qTfdX4RpVGCrNiz37QWf5U83gthwnmUciRGzfjEsm4bhu4X4C2yTmIkIhBwJl9mQ==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by TYZPR03MB8243.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 03:17:03 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Tue, 8 Dec 2026
 03:17:03 +0000
Message-ID: <20344ad5-0b06-4cb7-bb82-240ec14d04b2@amlogic.com>
Date: Tue, 8 Dec 2026 11:17:01 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 06/13] clk: meson: c3: Model the PLL
 pre-divider as a divider clock
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-6-f85a4460fd80@amlogic.com>
 <179631186463.3767986.6102748928711133805.b4-review@b4>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <179631186463.3767986.6102748928711133805.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SG2P153CA0034.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::21)
 To KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|TYZPR03MB8243:EE_
X-MS-PublicTrafficType: Email
client-request-id: fddc292a-974f-4ffd-ab04-11c37a088a9b
request-id: b469d95a-ff82-4c2e-047d-08df54d9baf0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261021123027099003|261028144727099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: fUrTS3wsURvExyBh1Nt7veSVLEcem6Es86vyI1B+scy4EqAOIcadYvRg63xFGyqn/JBwWiiW87uvmfo00meDHP1/fNZhwzjrE1Wus3O/AIf1zRdO3OSRsWuOTsVOT6HuVS5RCpDFkdYh+8usNJXY6nBNvzK5gBUAOlLd/Dt/9tHm0G6vq+KjAD+zdoZ0p9cejOPhFY8nFVjUg+bt7CUGW8zIm90q49+3DjUvVI2RmDaKt5hsxBPkXDzlpwvJK+rDgrbGNQHssjQO68kqLKzXbYZQgjbhfRtsRhmBkKWCFlTSK1OtPO0AWGL5E6HlUjJDMiut9HhnDSEMhsPd/AIkOR+6D1aIyNai69G3AwB4isj6USLA5wqYsAuR0K24qYQpIgMaGVYvYn97eXiOsPLVZ6h98H2Vt6YmLcYJWoU/1ohoZZR2a8B4NI8It7PfXZcKnYs3SJkEeBKgjn/0P8u1XM7Gv9511rSweJ1xnMYXpkS1TsPAht+i4OmxNVzp4btzO0gnn12iXIXU50S3ybbtz5ZPfiz8+FuEgRI7SK2sI8G2INmdeTy3NCQpLVg9Ny4ghJvYbtmnpLWgOtVMI5QwSQ+WGuQ0n/HwhPGVTCypAFE3jJJtZw2U4tfuWH1v/D3Y3Y52RFCz+LBXa2Qm0dxuqyOZslOkkovddmFsm6Lsmig=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TVlsU1ptby9KNS9kakVTdlBMazRlRkluY0FLZWFlYi9DT280UjUvVkxrMGYz?=
 =?utf-8?B?VFFZd2FVei9RS0RVMDM5U2M1NDJFemc0OXlUZ0UwSVExMFRvR295WkJiVndY?=
 =?utf-8?B?V0czekEwMW9kOTBPd3hkSHBacFd2SnJmSUZRTHdTU1g5MnJrQUdoaWR2U2Yy?=
 =?utf-8?B?NlVlVDYzam9mNmIveDN4eWhmTjlOZ25FZ1hZbmpVSVFibGJ1eVUvd3lhMWRQ?=
 =?utf-8?B?aHNqVzFXd2RiYUZZVngrMElTeG5VNFpLOUx2UGdwRUlKMnFVL0Vob082cWVm?=
 =?utf-8?B?bjlkMXByV3dPY3piWU9IY1l0NDNVbjgrdzM0anl6K1hyaGxrbmszQU5NMWND?=
 =?utf-8?B?YjlnQnJsRVBDcnFXU0x3TGZ6b2VnNUZ6MVB4SkVURzB6SVhnWnJUYVIrN01a?=
 =?utf-8?B?YTBGN21KSWVwWVB6WjducnpFTXprdm5MREVaditHclVLaWUyU2oxK3ZIL0Zn?=
 =?utf-8?B?Nm9JR0o4SmlZREVMb0trbXh1amwvT1k2bHk3QXo5WWFxZG1YMDJ0NjZUdDlQ?=
 =?utf-8?B?ZWJMVUI2c1JPY1REYmtBdFdCRDdWTnRCUG5yRWNvazUxSGlOUE5uSXJCOFNu?=
 =?utf-8?B?WjB6NEs3UW5kN0pXNXVCYXVpYTB4L3plS3lCYjQzQ1Z5NTh1MWFoaDBBWEpM?=
 =?utf-8?B?bEFQT1VNNUEvK2xRK0N5ckxEOEpmdGoydHVLS0tXUVZ5TUNPcHNFeFRJTzBS?=
 =?utf-8?B?a21vRStQdllLNWg1SG9FTVBwTEhZRFV1OC8vM2xlVkNqWGNKWmNqZGhZYlEw?=
 =?utf-8?B?OW54L3ZBUFV5b0IycUlhODRBV1dCQTROcWFHZmlBWW9mN2ZpZTJXMzM4WGh6?=
 =?utf-8?B?VVpqQzcxWTFGOHo3eHh2b1EwclZ2VzdwRkZEUVFyNGdCbTJSbkdGY0dxVWdU?=
 =?utf-8?B?Z25URm1HR0s2bGlPRS9YdElpWjRIdXJsRTl2ZDZQWWlvMzhwa1ZGMER5dFZp?=
 =?utf-8?B?WHZjdnd1REM3ak9Pb29TNG9CNUZKZ0UwSW9Lc0R2K29Kak0zRk5ZZkdFdG4y?=
 =?utf-8?B?cXBsTTlJTUxCSXd2UnhOK0R4OWhZazdOakdKcHFpaUJoSytoSzlmZSt5ZHl0?=
 =?utf-8?B?ZnR0NGpKU1llUzl0TDlLVVpUTDQzdElyOUdxeE40dTN0TnY5TjJtdXE1Vnh6?=
 =?utf-8?B?UDdKVWJBTzcxcXU4WlExd3o1SmF1QkZsdlZWWHZqUHRYRzc5M0RrVzdNWUlT?=
 =?utf-8?B?NzBjR1dqMUJ6T1o1ZHk1V3IrV0kvOU9LMEp1QjZIeDNCbkZROXJ1MENqdWV3?=
 =?utf-8?B?Q0I0Vk9mM1o0bVRub2xHekxXL2FIa09wMUdPdVU4Q2taRFZSMGczZ09tNmlQ?=
 =?utf-8?B?YURoenpmc0F2TGh2dnRsTHg3UCtFdG9VWkRwWDhGQzF2ZGFhZFdWVUdRamRs?=
 =?utf-8?B?OHFOWms3S1hLdnVjR2lxVTMxTDhZSGR4TGZhQzNqR1dtOStDWEp6MGdrdjl5?=
 =?utf-8?B?SGNaSGhmdmYrcVBOc1R5bHErMm9UeXpjZ0NmRDc4dkVldUVoLy9JRTlsaVhF?=
 =?utf-8?B?OTYrVG5sY2VvWHIrRjlXdGZxdHd2KytSQzBCVU1sekM5RlJ5NElIVmdOUzJt?=
 =?utf-8?B?VTdwemdSeHkzSTg4YWkwR3JJMElLcVZBVERiMU5taGNMTUxVemVBWllGaEVJ?=
 =?utf-8?B?ZzdvZVJBTkhVemlkcEZ4dTFTT0E0UStmVVAwK2UwaDRtSFUwYzdOa3FKWVRu?=
 =?utf-8?B?REgxRzg0NXBQSlp3ZDV2TXZqaTArdVlES2J2S2YrWis2cUhlRFBFVkw3WU9w?=
 =?utf-8?B?UXQxYjg0UHY4c2lrL1NPL011SFlnTFIxU3Yzb2laS3ZyTDA2cFlJcmZEdHdm?=
 =?utf-8?B?YjVmZEZrWW1oQzZ4eHFxZnpFMnZ6bXhxamFsbnkzczRvQUtYNGZkTGRreFpY?=
 =?utf-8?B?TGx5d0JFK2pjM1g2Um5iYjMyRTBlTzV1a1RhUUpTSm5iUmhaZ05NSVBsdStB?=
 =?utf-8?B?M3dPVGJ6dWFkeGJYNkhyN0FvRjVMMzlnSXMxZ2xKaHpwT0V5dTZ0aXI1eTR0?=
 =?utf-8?B?MktuZHpPR1N3bldhTE5GcFZwaUNFM04vK0FjL1dWbnJGZng0V3JDL2FmeW9j?=
 =?utf-8?B?UnJFSnJDcVRBRXJjODNadVVuTmlqcnVWN1lHaXJVbml3YmJNdDlVbHQ1TE1t?=
 =?utf-8?B?Zk9tMmRsL0xueGFGYXphZEtkbVY1dEEzZ1M1T2x2Y3Vsc0hlbytDNkdvdWsv?=
 =?utf-8?B?OTJoWXgxY3dvVEpmUFJ5UzVMeEJXM200UVlUZUJPM0Fmd3h1bWpTRkpFRzRD?=
 =?utf-8?B?Z3p0d3QzUWVBQ2tHN090MjQ5MmhVSE5xTkhRNE9VMlRkMlFMeWYrMmFTZWpT?=
 =?utf-8?B?RUhFNjFBTmNUZDFoOXJ5ZHB2WTFuM0w4RTNHQTJJUUxWeXlQUWdzdz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b469d95a-ff82-4c2e-047d-08df54d9baf0
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:17:03.2582
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rhs9a0zh+39ySB2Za2bl82CWM+ESO9IrQP4FfaJXPq1SYY0gjKOeKXo130ajERI9++HxsL74Cd54ISesehOzUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR03MB8243
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_191711_838867_C6EE5359 
X-CRM114-Status: GOOD (  13.14  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/3/2026 11:31 PM, Jerome Brunet wrote:
>> The pre-divider is currently described by a dedicated n parameter,
>> although it is a plain divider between the input clock and the DCO.
>>
>> Model it as a regular divider clock and make it the parent of the DCO.
>>
>> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
>> ---
>>   drivers/clk/meson/c3-pll.c | 97 ++++++++++++++++++++++++++++++++++++----------
>>   1 file changed, 76 insertions(+), 21 deletions(-)
>>
>> diff --git a/drivers/clk/meson/c3-pll.c b/drivers/clk/meson/c3-pll.c
>> index dd047d17488c..984f43f1c76c 100644
>> --- a/drivers/clk/meson/c3-pll.c
>> +++ b/drivers/clk/meson/c3-pll.c
>> @@ -230,6 +230,34 @@ static struct clk_regmap c3_fclk_div7 = {
>>        },
>>   };
>>
>> +/* Force the pre-divider at 1 to minimize PLL jitter */
>> +static const struct clk_div_table c3_pll_prediv_div_table[] = {
>> +     { .val = 1, .div = 1 },
>> +     { /* sentinel */ }
>> +};
>> +
>> +static struct clk_regmap c3_gp0_prediv = {
>> +     .data = &(struct clk_regmap_div_data) {
>> +             .offset = ANACTRL_GP0PLL_CTRL0,
>> +             .shift  = 10,
>> +             .width  = 5,
>> +             .table  = c3_pll_prediv_div_table,
>> +             /*
>> +              * CLK_DIVIDER_INVALID_ZERO to report 0 Hz during registration.
>> +              * The same applies below.
>> +              */
> Paraphrasing the flag doc. useless


Ok, I will drop the comments for 'CLK_DIVIDER_INVALID_ZERO'.

And the same applies to the other SoCs.

>
> Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
>
> --
> Jerome

--

Jian


