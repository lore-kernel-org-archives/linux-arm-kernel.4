Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D7E606A685
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zyFFyqk4;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=MQ6oeqma
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5q1BMXWeG8BDltP1OkRtE7GH7WPN+b8YsFcdIqPgzws=; b=zyFFyqk4OV9cmnwiWTJ/OmCML3
	zsvN/VQi18d2jUIiAyoixOWlF/A7Ldj5gJbGoUCSV2xxPgwqZcd8bSMP/WUn2Tbe+IOAr2SGqD0K4
	+dQavu4cDHPyxyz2PDFYcot0izM6Mg3L+aNoAIQyfPOyQBn6a3rG9Sn9dTvHSuLwNOIEN7e/xtOg8
	q2vg665iasy/79ET3hV8b49UI+dJAS7WbT868OcyRDvrMlmLWIBZ5mkevlssaQXRxzeeMjzdjXwFg
	NPxpzfzbti1FllW0PkCcPOcElS5UsxjHyj+PifpDJr2vYkeWD3wXSU5mPdS1mrwF6nNgajJpWyHKD
	4Sdhkgmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUEa-00000004wbQ-1mN7;
	Mon, 07 Dec 2026 08:38:08 +0000
Received: from mail-francesouthazon11011006.outbound.protection.outlook.com ([40.107.130.6] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUEX-00000004wXP-27lq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:38:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KFgYUmd0MvjNNvYZSA2bpZCUSewVwuLBQ6XTz57wB/MUFAIAVG1Ys88dEigaZxgv4ep2u4G5VYYO95xMamnIjoE7qMXvhKbP54myMNjiS3fslNjLDQRex3iLXAOCOSEptZxuwNw+tbq9RO7oPCtaFmKwznsfCt0uB+f2G1cXb4alLTgFtDdGr/6FEECiax855ydsMG13C0mXNT6Dh/sv9xjJG6GP52JCd7eabUApSGJ4o0kX4iCnyCtdmxsiUJOZ/N2+1Tk83LBwr8ufbaEMYozPas5vDWF2O0WGCCzWE9lJHv+m9VrRZUm9T5fywZK2kogj85+lU0cTX2v8vLUabA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5q1BMXWeG8BDltP1OkRtE7GH7WPN+b8YsFcdIqPgzws=;
 b=iKsnys4m4s/qTzfK02I5Dknh22KWHC74Vurmt966iTelA9/pMlzy0dWB8+H8uOfP4rbji7EqnMxRatmEjwvZxWAXofGve5vYC1KhHLc4R+uEH5IiCDLLC5gNFt1DczCnXqRLb/RyNnSJQP6Uvd0Vmvwx9NWvAbB/p3qiSXhiGWygSGLI7TM0aeYKlJM7C877MSQl19tVzwQvbndlRu91zitgQrJhO71zbepDBxSqqGnBEefQ99DKPwqpF8rIkcvV4aPSW0nRT2GAA75MoWfNsyXUXf/MORxSluacogwfpSh96NONbgECcmsYdfkY7hlPXHFBCTbn/dofaPoZt1iBiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5q1BMXWeG8BDltP1OkRtE7GH7WPN+b8YsFcdIqPgzws=;
 b=MQ6oeqmayLDcWdm1iKsAusSWWThlBXsXzvT07JaEC/TvI9xbTgv/mK9H8+TnJthJoLtXfjw5Xd7IHTt1/lG9nTx/HpDDHTWGGU0D+UwcetLi2CJQHv5fvOCQ3SnzXBQKWeT915rRUkF2VtMif0qzaMAIKkYmDkOVevildFtChYU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by GV2PR02MB11203.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:38:01 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:37:59 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:19 +0100
Subject: [PATCH 06/22] ARM: dts: samsung: exynos3250-pinctrl: align
 multiline properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-6-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1719; i=henrik@grimler.se;
 h=from:subject:message-id; bh=8MvBXR9I5lkyU36Tzk/JO8ZiVUM8CzcMu5wwUgH6KrA=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnAi/uEW0Kp6AdCS0OsLMFqN/DUrUcjC0mbSo
 Vv/3EJHrC2JATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwIgAKCRCwB25JC3Fh
 awHXB/4+DKB+Cx8zZsQ2LjUY5PmSYm1YyPjpPbzD8LMGRgb+ifKUlZhq/p1UmTCRqobWoVnDcGs
 oYAu9srqI9o3deVqjEN1kSfIRpsfwOLSCUxnrHkAvlgKDeYDuTrCrlk3FhElToUdZVOLCSkm8kX
 7k2GClAN8xecxIf7Afwe5eB+jjFYRsy6vBQfhWtEb3CU3GlIK2a92EsF4IkgLFXD/kNk/ZYREX+
 8qHxGThwY6eoj+HNbj89UBNJ/N8C9+lJEx0cpCteASAH2ZciZ+6SpP0+ZAQnWSthShW8KUKk5Sj
 AMGTfFQt1dmZRHJVHtvVR/i/3YxoW2+/jnaV3J5G0zKQgaKs
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GVX0EPF000982EE.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::1ba) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|GV2PR02MB11203:EE_
X-MS-PublicTrafficType: Email
client-request-id: 71cbda86-3018-433d-8b46-a01728a01334
request-id: b2055824-eb56-475a-820c-08df543d65f5
X-MS-Office365-Filtering-Correlation-Id: b2055824-eb56-475a-820c-08df543d65f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: QxO5IeeQGRe6Ds69j4vtNgztWkJ+bqLZwcmS2qVDYYojd0jARXQeRuABpIV9owctdN6gyIDGJIzzSk255bt8SwNhdT3Hs2PyZETcsKhUQ4UHzmWgOGR7yzFT259hPtF8wuJuRJ4pvbBPNLncjAQBnaUFmtzt0O2a7mHU5gGHWOCEQwDl85S4DSSGsz274RU5bleCnzLGA8KrFf5gECNtd5D6L/RlO2CLo/jd/xm9eBKLr40znP5EzSTORMKuz2R/WthT+urqW1evlHGoUCg3pUAWzxEf4qQDOEBtyzZSeBK/WPofbMKKoOa6JiXP+It5yVMgNbud93BBq6Xb2IRc1GHsQB3CiGGOJeZDq4z1wBfAXZcA1o5RR/Z2fXUoILYiB+Y9zisM+gI81T6Uk/39BD+Ah1lu5xatXft1/81mSN56fsbUW2T9qobr4tuV58fdzWxThk0BcL2mNSl77QRAXpVrXGdSU3YOZIngZ4pe6c4ML7RoJ48sfQKmaPkksDI4N0zm3MaUrBUG04gvosLGat7Z70MjYn6RLNb5QVBM3nH4nQBlLYL8ldzNx3eMLr2GeJWxjZ1BLXBWbLVc6msIYPhUe5HXIIRKREIorha+iT0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QmRhWCt1MjhndVNmVGdrWi9TQmYydWNJbFZaSUp6SFBRNDRMOCsrSFhBcWJS?=
 =?utf-8?B?TXRZZ01tQVZMck1OcGlidFVVY0VkanZ5TFV1enZFNjFoVFUzYVJmZlJKSDMy?=
 =?utf-8?B?OEhNQW1JRGhDbENRSStGRmFTOHRITkZDL1JOd2NWU0QyQmNFdEpFUU9WaVVY?=
 =?utf-8?B?UkZMSEE3bHNTd2VrMy8vVFFUMlJocVdLVXVkVFhuMFllV1pKYlpYMjRPaGNY?=
 =?utf-8?B?TmliaUl0THhidTE2YnVYb2tuWGxCQWc0cjU3dktJTjlPTjVaUnhieDJiSVpa?=
 =?utf-8?B?TXdzSnEwZ3p2bDFoM1luaFk3VWVtTzhEcDd0Vm14eVdtQzROTEZSNTBZd2Rx?=
 =?utf-8?B?dmM3dUFIVkczck9rNVlnKzUrRDBCZHNodU9rK1dJSXljQUhQL0lXTzk2SDhX?=
 =?utf-8?B?VFRadlZOUzkyWkhOV3hvdFVyaktXczdVc0MyT0t2RkJHZDFsZG9VREUwRUQy?=
 =?utf-8?B?anp3bWRUNjhXa205SU5nMUMzZFkzbitWWFU3UTR6VmdSUDZRS1hqQ2dZdVBE?=
 =?utf-8?B?SnBSREJQNEt4RS9pblNnSEVIMTZOUEJpSUFicytwcXY2a01mQVRQMjlLQzk4?=
 =?utf-8?B?S0lGTUk3aTBKL1ROcnIzKzJJSzdKNHlBMTNEd1BVRVlQdHNRbjlvRFhwSnQz?=
 =?utf-8?B?dVZWZUVkMjZOb2VsdHNhT0pvTVJBVGhQRngySXpCdHJKNjIrSEpobGZ3ajZv?=
 =?utf-8?B?TzA2MTRPRWNxOWwzb0FIRG5nN2xUWHdoenlES2U1eVBYMXYwQ2xBQlVLUkx5?=
 =?utf-8?B?TUlGN0FKWEoxOWl4aWJxMlRnYjcxc2t4Mmk0YUN1TjM4NlVMeWExQUNPTnpO?=
 =?utf-8?B?Yy9NYWtiUkd5VGRyaEdaQ0RNYm4xODhjNWY4VnVDZmZpVWljajJPaVozVFVL?=
 =?utf-8?B?UGE2T1pJd2tUcU1MaklVTjcwRDEyTjJZbi9qa2VuMkJuZkdrVnYrOEpCVmpm?=
 =?utf-8?B?MzJjUGtsZGIxaEF1cjhKZytMYXRFZEV1bmdvUHBzQU9hdEVUcWU1OVVHaXpC?=
 =?utf-8?B?WU9qd3pvQUJWeHpjaDBpYUtSdk5PTXBJSjN6SzRqaHdqUllkYmhoditMNjZt?=
 =?utf-8?B?MkQ3bUhkRVNielhHalp6dUpJRWVPa2VCZ0p1T2xEaVBkYytsSXI0SmUvQmRs?=
 =?utf-8?B?KzR1T0RzRU1GU2cvTTF2Ylo3YS9SVmZkakNTWWw2VHMwd1J6VmVQUUhtbE9Q?=
 =?utf-8?B?TlBkSzd5TWM3ZTVKWDRDR002VUtPd1pMRnVUK1prdlJtQ1I2eDlZSlN2WE1s?=
 =?utf-8?B?SDU0MEVTaWNnRDRkR0xIWlRJSXhRZU1RaURRS3BGZW1oZkJhUno5V2Z3eHVM?=
 =?utf-8?B?R1dxTU45OU80ZDVMWFh3cEh4U2VGZ0FLZXh6MCtMa2ZYajJGKytuR0U1bG82?=
 =?utf-8?B?VGd6eXpoZGI4cy9MNkw1WHBRc0VGN1Z6V0JWQll2MTU0QnVDL0pHeDFDd28y?=
 =?utf-8?B?SUJSYkg1NWFLaDYzQXBRb0liNVFQWWVTWmhQWWZ0TjRhS1VVQkoveERyR0Qw?=
 =?utf-8?B?OHVYblZndXhDRkZ3d2gyemI5VFRWQnl5V3ZRYk5KK3U3THFKN3ZjT1ZqZUt4?=
 =?utf-8?B?Q0JORmlRMTJUeXQxdEFhR3pjUHhlWnZXek5BNjQ0WXE4a0JyS3RJWHNaU3Vz?=
 =?utf-8?B?cHhMUzdPdmIxb0YveEtlTEd3eWtsUTlHb3U0UHR3aXlWT00yR1YrVFIweXpJ?=
 =?utf-8?B?NDE0QkQ3VUlvYXJRWHdjTGt5eVpwRkg2SHpyTmxWU3Q1RHVhVmlRN2VtbDZQ?=
 =?utf-8?B?dER6VVB3RnFma0k3QVN1MEpiUHlNcmg3NTErcC96SDgxSHlXYlAwQnY3clVN?=
 =?utf-8?B?ZVBWTDdnTlE4aTlsVFh3cFFZRUI5TEZuNGc5MmEycU9hdFJvbnhjdTlJMERr?=
 =?utf-8?B?U1RZQUdpb0cxd3luWmxpdUdzcHBpckNTR29ablkyazl4R0Y2cnpJSlkvaWJV?=
 =?utf-8?B?MUM5K04xazQ0bFZVNHNCTTFRZUVCb1Z0bXVxd0VLWmUxOHlaZE5mNHNDTkow?=
 =?utf-8?B?bkF6MlFGTi83NTlmKytxU3BoeEJTR0xSQVRvZFdEaHVQaFVESGVpT3pBL3ZB?=
 =?utf-8?B?VmYvaEkwRVYyZjF4Y1ViSVZxQTJKSXk1ajlvdUlUNGt4Ym80bjhrWW4wbm42?=
 =?utf-8?B?K3Bmd0hoVXRVZHRlWTdDbTBiQloxdlcxQzlaSmFQdG0vUWFkS24yTmFacG5y?=
 =?utf-8?B?NjR3QlF5aFdrTGNtT2FnbjYrSmh3Y0NEcVcvUFVaQ21SMzJkaHFwVGQ3Z3M4?=
 =?utf-8?B?R1JhMFJWQjlraC9QRGwzaThhWUZWSnRxamxEYXdzSHNnOEZUQTV3MjZYdVN3?=
 =?utf-8?B?NjM5WlNleGUweEZZV1pCK1Q5dGJrNGVGR0Y2UE9qNVp6RjhXOHREUT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2055824-eb56-475a-820c-08df543d65f5
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:37:59.2352
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bumDFT2/jo+BQVOIuMhA2RVa6aER63AoGpV+Bc29EEr1huiQYHRUqBklL4HrbM5nHDLFTONgPJ5IChJNFjj0tA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR02MB11203
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_003805_562431_FB8BB275 
X-CRM114-Status: UNSURE (   7.68  )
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

Align the samsung-pins properties to the first ". The properties were
fixed with the help of dtfmt: https://codeberg.org/whame/dtfmt

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi b/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi
index 07828551d4b3..3786e0b60afd 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi
@@ -162,7 +162,7 @@ i2c5_bus: i2c5-bus-pins {
 
 	i2s2_bus: i2s2-bus-pins {
 		samsung,pins = "gpc1-0", "gpc1-1", "gpc1-2", "gpc1-3",
-				"gpc1-4";
+			       "gpc1-4";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_2>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
@@ -170,7 +170,7 @@ i2s2_bus: i2s2-bus-pins {
 
 	pcm2_bus: pcm2-bus-pins {
 		samsung,pins = "gpc1-0", "gpc1-1", "gpc1-2", "gpc1-3",
-				"gpc1-4";
+			       "gpc1-4";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
@@ -499,8 +499,8 @@ sd2_bus4: sd2-bus-width4-pins {
 
 	cam_port_b_io: cam-port-b-io-pins {
 		samsung,pins = "gpm0-0", "gpm0-1", "gpm0-2", "gpm0-3",
-				"gpm0-4", "gpm0-5", "gpm0-6", "gpm0-7",
-				"gpm1-0", "gpm1-1", "gpm2-0", "gpm2-1";
+			       "gpm0-4", "gpm0-5", "gpm0-6", "gpm0-7",
+			       "gpm1-0", "gpm1-1", "gpm2-0", "gpm2-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_3>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;

-- 
2.43.0


