Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED584606A326
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jr8jVHNK;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=NM4DvLVS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nWTzH/hdVgXgHzAKo8AvPgowxfJ9VDUcM61nCYQ/24I=; b=jr8jVHNK68vcikVwcZ8rdDkO+V
	vYFZbYf7IkelE8T+62/uDLeSFwzmd7diU93nkpLBtqBUzfsA4sC6a0UjVLgaygbkXk/COp7Gnnd+w
	CbQS7VE7+V6Hr1NXUruVGuO6rfENbLHlz0WXMK/vKHS/nzAzM75wAh0dVRwEols9X7QhyHz9yn9jB
	+EjGd1vPOTpyWLRhgDTgWZk6yPCngCqVoi+UHPNjZqv/J4obES+PbdmsxqL5oQiUt1onkaiySM55s
	gdJKCCD/utwITFYkwhcSlMycD3wW4qmBiffAcNiJDG7N2s79qNV3pG70KQifZvq/ULzBzpJHZ9998
	2JWBWYEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUEN-00000004wRS-1kkq;
	Mon, 07 Dec 2026 08:37:55 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUEK-00000004wPz-3uBq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:37:54 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=feTNqGIERHNrQ9U3N3hzy0dCwSU5eYlFobzq2fAXXXVlYXQ9yBk4+3EbKhPWTkksorYW6QqSt3IS+YO2OwKHVJXI28K/w9pLKaq0bW5Jna4CURV800XqJFR44+9MV4T898tye92LVmnWG8fIQBnZSu1cjJ5uP1nPbNKqj3MC63+zAA128y6WcOZEMw+nzr1KRujLryvKdGKAvWiTKIu/DZOAIf7hfRtyNop64dIVGSqP9PU1x6a0xjkeu6IlYUBRWGfbyYNF8YJAp61aoaqJZnddXssTdIqI24JJLRmmm8Tw9TuEVhRQ2q0PQmAyzrSK5MXX9Vw1+KQ4vdTIBdjCpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nWTzH/hdVgXgHzAKo8AvPgowxfJ9VDUcM61nCYQ/24I=;
 b=Y5ZCq580e8zgCNmtgHM2vH6AuaJt6Q6SXXPvxpxb8PW/4uQGrj8OWRrP/e8K71hSQ+urWFwhbOD6OeC9sGTPNkF1ouQnMPHK/8WsNVC/oa531MdT6CER7DRVJgLoGJckuTH0FQOtIy9ddUlUmBS+egPA7wMnTi/Qsit0xROYdnEkiO2ORFt9koFYIF+/58wPCjsVxblAZPvNd+rh6Ua7fdonssPtU7fch9qugP8LZ/KCKbk9qALodQn3lu/dEX/NGZR+H8+zYbnrHpJXnJOXsakpCo+yPGc2ob6vZjPX9shqAGjsRk0GsKcMvvRtJuCz49nxJ1FdM8PvIHnb132yww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nWTzH/hdVgXgHzAKo8AvPgowxfJ9VDUcM61nCYQ/24I=;
 b=NM4DvLVSHq2AEQ8YaER0xKTkxCRbcWzCb8v2+2Yz6hJcgvHBDxQCBCyAxs8x4yO68/IOYD9ziPz8Y+kZHXV7+A3Y/rLM10nQjURJd6fYS0JCeCCbtJFJURmn2fLXpN/bQym/bfF6OP+KNAWTaRiADandVH/fWhsulElqeAXF8X8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by AS5PR02MB11464.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:37:46 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:37:45 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:14 +0100
Subject: [PATCH 01/22] ARM: dts: samsung: exynos3250: use
 operating-points-v2
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-1-d703c6e16ec3@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2769; i=henrik@grimler.se;
 h=from:subject:message-id; bh=kXk9Ua09UxV0+kZoNSZbMDu1FjBDJESLhDnI+EU1sNE=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnATjdgVkzudrv4amD1/LQCYpURus2r2oK3PX
 n07qEVx73GJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwEwAKCRCwB25JC3Fh
 a7UvB/9pAElQfOCyVBi/k2MkBk3IQTGidESqu1TCBblHpEaQwZeV1RGbwQGa6IDB6a7lRk6OwBI
 ssZi8rITg2ShKFctlTC4bOf7zn/bH9cHQqa/QxKqD+XikFMf8p44kKGHd5/5zzm2VPzGLuGGfRF
 KvHVw2i0R/8Zclml/8yIAidGasLyU8Sl+tDiCeFGgPa9/Bc+gMBusZrOVR0gK63OR0XYTTMGYBw
 LFsB4OEnKyyOAkTZvuD7l3rAcUrsrlPX7J6l06jt0c12n4lHCjMeaNhQ/56PnNMhkchBgd12XGt
 wCPSqcNwj403ehVBxGRd1h6g9ZI+zppMuabVtkYRZnU0RQ+q
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0069.SWEP280.PROD.OUTLOOK.COM (2603:10a6:190:8::6)
 To PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|AS5PR02MB11464:EE_
X-MS-PublicTrafficType: Email
client-request-id: a4d61954-5833-4e11-92d7-b8e0d246bd8d
request-id: 5191b432-d292-41dc-180a-08df543d5df7
X-MS-Office365-Filtering-Correlation-Id: 5191b432-d292-41dc-180a-08df543d5df7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: lSthj9JCkfMTunx59y3O8f5e5nITZQM0zf8eOSy49OJKYUzdu975J5MfyLG67/VL+c38xux7H/ZvUJpcsu228fFOfRdMZzLuC+dEvjOE0DeYUBe+hp2XQRQPwpFRWS0+N8jYJRUGgNOR8f26wOC6SZKouL/U8drGpt1bXT64fXvpbGpPf1EKqGDoQJukF9zLgYdnfoo2f7+EjLLOlLM6Hq0IDzxZeRcNgBtFSnzXf5QAwr5B2AwAF8H9cXyL3Yzf3d+yKn9Jg/0MkHAyCD8hmO/8SbZx/b7VN85GRhJUYl3HzVOqAKaKzAqPXYYD7nT4OYyxvJrkh/abwSHrKbKez/x3rPm8foAyfGWX+NJsNpCDfYIiLrGEUt7mHiYZgTFAqv7CmiKxxW5XrUnUleCkGDMh5gPlQ2huOx3s0F717gdCCRljeTJpjWfk21etSQnJAKlFfCGxcHG0SyrKAYjT+h9UhL22UHKt0Ioroty0G+/YnknDXwRVg0RJcx3g/APZBcGoBzAgplbcQdlQ6UmMr74FFsRID4+lFLVOKRXe7r39riRZZtewkQhW9HKNpSrUS0q1KouqAb2y65iPHwmmI/MW4xINfWcyroRFvDeozSCmB21+f/YMykVGW3QSrJSEA9xzJu1I9Sr1ox9I6jinLswC3XXxbfAIlQ8uek8rgS8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M2ZmbzdUZTdUVWl0dHZFM05CYS90V0hWZHJ2emRHbEg4aXNZQytiME9HMmdO?=
 =?utf-8?B?SHBPeUh6ODlRRXZkZkNhVjBhM0lKdFBLdndBOWk4clViclhORHR6SmM2SzVy?=
 =?utf-8?B?a3JBNFo1YVAvcHlJRHFNVDlnNkltVFUyaFBHaGVuendqVmNlMWViTDdsY0k5?=
 =?utf-8?B?VVFPb040OFFhTE8wRlpLL3pRdnNzcXJZTGtveUJGbENrY3B1NGN2Z2c4OVc2?=
 =?utf-8?B?T0JQU3JKeDF6RmtEK2Nrb0Q0ck1PcmxKQU5paVUwcHdyTzFaUk92Y0JjNW5i?=
 =?utf-8?B?eWk3U2RNT3ZyTS9HS05lS2ZlOHFhYy9oUjRhU0p0QkoxeEtmNmg3N3o0a1NU?=
 =?utf-8?B?d2Mrb0JqdmdBaHV6SnJCaDZ5N0VvV2lWUUZHSGYxSE44eTdSREcrSVU4S2hF?=
 =?utf-8?B?b2hkaFJJcVI5TElTc0ZtU2o3UktFaFRuRk5veFNpd1VCaExyQWNsVjNSYnFv?=
 =?utf-8?B?V0xtWDZUMmZKMytwdmsvcnZ1VjNkejBIMTQ3eHhwNlVFZ1dtUDRJVjJ5UjVJ?=
 =?utf-8?B?aFFTMjVlTG5YWEpYa20vZFZvcDI3SGM5STJrQURjbHhFUkV1M1NvZ2U5ZFpD?=
 =?utf-8?B?a3F1R3lvTEpoSFRxSzZza0lmcXZXbUlxaDJYbHY3UDZPcG5IRTJzR3h3Vll1?=
 =?utf-8?B?UEsxeWM4WGxiYlpGY1Jwc3l2MEE3THZIZ0oxMUN0NWttdlovcTJ6Z1NsNzk2?=
 =?utf-8?B?bFBJc0tFeWdZb3VSbnJtUjZ5SUdLUEQvQWJBVlZOekR3bGVUeTdoWjV0YjFI?=
 =?utf-8?B?NHlRZFVTTDI2ZDZ5VjJ4TkVnYnZIQ1pGNWoyRUF3K3JZdEJCOXVYRGtZRFcy?=
 =?utf-8?B?STdMbHdWb2N5dFJ1WGJxUFRHWnVzeGI5REhtUWpEc0tJck9JMi9VcGNyQVd6?=
 =?utf-8?B?cEI2QnJCelNyNm1LWXFobjFDZkY5Wnc3V25yZnBqRWNxZ3FaZ3VybjBxQ2V5?=
 =?utf-8?B?VlQrOXNiQTg4MDkrVHd3TlVTOE11ZFJxVUFTa0plTUNjNWNtc1lwKzd2UVhT?=
 =?utf-8?B?R3Vod09RKzcyOXVhWFhMcFRDMHY3ZXlPME81aUVpQVlESi91Qmc5a0doUVd1?=
 =?utf-8?B?b2g4L0ZwOU9aL0RBUlBQWk4xc1lNa3pUdm1oTkd6MDNueGNoVGlPU3c3aG0w?=
 =?utf-8?B?MENzbDA0T3RVaVY3d3N6amR2OURGbnFoOEt6WWpQZytzN3dUeWlGeEorVjlj?=
 =?utf-8?B?bUxZNFcyaTVBQnd2M0N3ME5Kc3RVRnFKZkF5bTdpb3FodzdFeEJHdzV4LzZp?=
 =?utf-8?B?VDAwVDEwY2VYYnhtbzd6U05NZnQ2Tkt4MDZEMUFOVzdnWERsT1NKUHFvTmdu?=
 =?utf-8?B?N1Q5RzFYM2xqZnoveHNJOEtoT04vYUFJQUJOdEpvSUliKzJxTlpYWVA1em5L?=
 =?utf-8?B?TzRHOXZFb3BwN1VlSFlYYlZpS09nRHh2SklaNDFiWHRKQmZBY2xDVVpjWWsy?=
 =?utf-8?B?b3o0WW16MjM1ZUNWUTJNRUhVUXNySmk2b0JNUWNwT2ZwN2NicEpZRmVXdWE3?=
 =?utf-8?B?dDRmMGpCbUhIVmRzUFpiVkFnODRrZnBYN1g3MzRFcjRWa1JKekhkTXFjYXgw?=
 =?utf-8?B?WWxtbGlwVHVNdHp1bDlqZnkxRkNrUVpaQmRNVzl6YlhsNVA1c1hIMndGaklW?=
 =?utf-8?B?UGVKamNMT3NFVHBKRWpQR3NiWjIzWUlubVZXMEdxMnR2elE1YUhITGpSaU5F?=
 =?utf-8?B?dU04UXZKd25yOS9JRmlOSUZjWXArUS9Kc2FSaEFsbk5iMERUSGtUZ0FQMFhM?=
 =?utf-8?B?ZjEzK2FaYU5WOG03MTN0VXBRZzVsT0draFh1enpSNmdnNS9WNk1vQzhJVFdq?=
 =?utf-8?B?MXB5WllqZkdpMFd3NjR0VXlvTUJtN0svNnBLak8zeEtId1VFaVNiTS9wZlZz?=
 =?utf-8?B?U0RSQ3FNNU9vRjIvcE8xNUt2U2JyTy9aaFJOU1MvYjk1U2YxbVZ5bTlrOHVy?=
 =?utf-8?B?WEhZa3UvWnVZRTZ2b3QraFAzRVNlanhEVEpMaDVMRGVhQ210ZjQwMDQ1S0JU?=
 =?utf-8?B?Y09ZUERXT3FKRnZpblpjS1E2MFlPZFp4MlFvZWxXNGQ4M0U0dkREZWJlam9R?=
 =?utf-8?B?djlmZ2Q1bTAyU3Jqa3RKZVM0bHZrZkt2Z3E2bHA0dzFTc0lGTGZwUmN0NEV5?=
 =?utf-8?B?U2xPcGkrTXV0ekpVa3MwdW1BNXBYUS90djFHMTVyeElTQmV5YTRYcHNNUWdU?=
 =?utf-8?B?djdiYjZsdEcyOTJnT3JtVndEVGRlSVptNEdVSFZaakFleHZRSzkxeFMxRmNS?=
 =?utf-8?B?anJJR0NYaDQ4eXIrL0tFME9rRVRKaTg2YlcxZ2lIa2F6K0ltR3Qra3VQVjlI?=
 =?utf-8?B?aVI4R1ZYS2lRcTBWV0UxZjF0eXM3NmVIeUxNaG4zZDhkcmZneFJnUT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5191b432-d292-41dc-180a-08df543d5df7
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:37:45.8931
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 70/K8Jzb9EIqoj0hjXyF/ZC3myxDGA6ujjQ5jh7eIBj7eWojA40fnSljXSlrq9UT0sfWvYvZKcDNxIyDKb0/qg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR02MB11464
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_003752_990788_615B9A07 
X-CRM114-Status: UNSURE (   8.70  )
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

operating-points (v1) is deprecated, switch to v2 instead. This fixes
continuation-lines warnings from dt-check-style at the same time,
i.e. warnings like:

  samsung/exynos3250.dtsi:222: [continuation-alignment] continuation should align to column 45 (to the value under <)

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250.dtsi | 80 +++++++++++++++++++++----------
 1 file changed, 56 insertions(+), 24 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250.dtsi b/arch/arm/boot/dts/samsung/exynos3250.dtsi
index b6c3826a9424..cc7acb679736 100644
--- a/arch/arm/boot/dts/samsung/exynos3250.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250.dtsi
@@ -218,18 +218,7 @@ cpu0: cpu@0 {
 			clock-names = "cpu";
 			#cooling-cells = <2>;
 
-			operating-points = <
-				1000000 1150000
-				900000  1112500
-				800000  1075000
-				700000  1037500
-				600000  1000000
-				500000  962500
-				400000  925000
-				300000  887500
-				200000  850000
-				100000  850000
-			>;
+			operating-points-v2 = <&cpu_opp_table>;
 		};
 
 		cpu1: cpu@1 {
@@ -241,18 +230,7 @@ cpu1: cpu@1 {
 			clock-names = "cpu";
 			#cooling-cells = <2>;
 
-			operating-points = <
-				1000000 1150000
-				900000  1112500
-				800000  1075000
-				700000  1037500
-				600000  1000000
-				500000  962500
-				400000  925000
-				300000  887500
-				200000  850000
-				100000  850000
-			>;
+			operating-points-v2 = <&cpu_opp_table>;
 		};
 	};
 
@@ -302,6 +280,60 @@ opp-200000000 {
 		};
 	};
 
+	cpu_opp_table: opp-table-1 {
+		compatible = "operating-points-v2";
+
+		opp-100000000 {
+			opp-hz = /bits/ 64 <100000000>;
+			opp-microvolt = <850000>;
+		};
+
+		opp-200000000 {
+			opp-hz = /bits/ 64 <200000000>;
+			opp-microvolt = <850000>;
+		};
+
+		opp-300000000 {
+			opp-hz = /bits/ 64 <300000000>;
+			opp-microvolt = <887500>;
+		};
+
+		opp-400000000 {
+			opp-hz = /bits/ 64 <400000000>;
+			opp-microvolt = <925000>;
+		};
+
+		opp-500000000 {
+			opp-hz = /bits/ 64 <500000000>;
+			opp-microvolt = <962500>;
+		};
+
+		opp-600000000 {
+			opp-hz = /bits/ 64 <600000000>;
+			opp-microvolt = <1000000>;
+		};
+
+		opp-700000000 {
+			opp-hz = /bits/ 64 <700000000>;
+			opp-microvolt = <1037500>;
+		};
+
+		opp-800000000 {
+			opp-hz = /bits/ 64 <800000000>;
+			opp-microvolt = <1075000>;
+		};
+
+		opp-900000000 {
+			opp-hz = /bits/ 64 <900000000>;
+			opp-microvolt = <1112500>;
+		};
+
+		opp-1000000000 {
+			opp-hz = /bits/ 64 <1000000000>;
+			opp-microvolt = <1150000>;
+		};
+	};
+
 	pmu {
 		compatible = "arm,cortex-a7-pmu";
 		interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>,

-- 
2.43.0


