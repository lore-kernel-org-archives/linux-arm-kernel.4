Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBB0606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XHQ9ppZh;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=YXXn1eTW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LzJbFz31chs0LquBpsWIUCvrxFEESQgNPdi4StFpQp8=; b=XHQ9ppZh/ZaHMyQMgV460rtOOO
	mPNE8ZzkSmGINnKJuF4fFozJ08O2OKKx4BoiEYNBvOP3LUkXk1oMqpVqa2A82LxQaSZwyQDhZ/UDY
	gwT9TAtAUoOF92Crci2jwzjmaMnP7NrkzbUl7exLaecKVNBVFbpUpiMxHXDwQzVaNkokmDCOgbkIS
	VS6N5BrFD95MZsyqK79uH4HYvLgE6nQeq4sz1UvlpByaORJVx4KyCCmzO3HbfHqWOlD3SVaFbD+MB
	vHt76J6PcY/uHDm4dx+sD8pt/y3l3sIzu9tkEyOZdwyZ+URJBQVP1rk9NTS3O9Y/dScwVg5ehKGKd
	L+lSQdWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCEG-0000000B67d-20X9;
	Wed, 09 Dec 2026 07:36:44 +0000
Received: from mail-westeuropeazon11013009.outbound.protection.outlook.com ([52.101.72.9] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCCG-0000000B5W6-2M18
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:34:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x4u89jjmUk8oaOuGgi+PVRwfJQBUykE9YXF1zkkqQjsCFDIcX/+HREiD6inKbaEAXGMDjdcpUQ9MlvNr4MOcdLQYx8LNsfDikZBDz14wZHvhTm/7An6QtC9TsDclDDCYv52NYy0YKLNzXMELuOg8W9pWW7Ju/pJvgF5eIVEhXRbGo28eC2vyC0Fmqnlquuq9hzGm0NH6BUAQ4q44flz7bxQWxqAUs8i1E+2oDHRVyHet2vNEg2OYkL8WpE/jM07FIZGa31Em7IjQoiwpxmluNIKa6WgrYyW4VWKO99v3oTbB6jNsAVf1OOQSk7CJJjXav0stIiJ6P3lv15VKV3pKdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LzJbFz31chs0LquBpsWIUCvrxFEESQgNPdi4StFpQp8=;
 b=TuDFdcxjCE0uNcDeupYar6PvRUrZPQplBWlZ4nxcGbGoBh3pAdisJnR8/LvilWFBqbJSmv9mZLCEOUU5SGboX4aaM9pvEOFYHwl5Hx31Br7FyuGi0gMvEy+RnrF8citsJC8CeA+jFq37IMtoeGbLFKJi977wytdoypkeKdck/vaWLH+52QH+tTCTlpIfgNelpPOdqN+Z/b2YEtiHDENY5ZbAW0GQ2njveLH1S217EFtuDqE5LqHG/mXhpDvdcu7oJhbt93rphHpC+vkQO1H1J+4dsbNqN5jhV+g9InqVfKsEN3rPALt1lUDXwRMJAahZ04p9nKTDUMSGnXHbuEfF7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LzJbFz31chs0LquBpsWIUCvrxFEESQgNPdi4StFpQp8=;
 b=YXXn1eTWreWT71bugJJ4xhw7iTiuHwzjhlxuIL9PeBk0W+7Lcj1L8yWEB1lXFYCImQYwdNSy7QAki/jiPDF9YtjsMmzdTJ1LxZKKVY5rjHQl/T8Sgh6B2SMMiWnOPgilYO+zGSFnCZMb7bi1BU5b9Z3Q4hjwrhZJz9sGLKMcQhA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by AS8PR02MB10242.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 07:34:37 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:37 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:17 +0100
Subject: [PATCH v2 14/22] ARM: dts: samsung: exynos3250-artik5: fix
 multiline and comment spacing
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-14-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1138; i=henrik@grimler.se;
 h=from:subject:message-id; bh=MfzoInhWGOy5Xh27p/IPtXP3LxmiDBf3/wg7nw0I2E8=;
 b=kA0DAAoBsAduSQtxYWsByyZiAGsZBGegLJXQtLtS049l8h75bMUHWEuq7B+qbYiOe1a7YAby7
 IkBMwQAAQoAHRYhBCx/Ka6XiR9kGanizbAHbkkLcWFrBQJrGQRnAAoJELAHbkkLcWFrN6IH+QHH
 9MmkHQ12IT+qfDe+iGL1a1JOLhbhWPo5rh3EqGMoz2mitNhGWltcEVoCum3jIoVxkM9N9+LsoqX
 ReOqXUIjTJrRyFfSNE8ozoR9YZrTcj3ki30nZnsfhiexR36seM+ht4WPGL/lMTwWog5wMe6UKu0
 fRLEDMWi75JJvHZ0N+/xAwNwzdapEBiVQQpjOskGF4lQUjppczqew4l8GUfkAGYDFElBSV6BioN
 Zo+ykkTU9Pus3rmoVZQxVbid9iFk7+K1HrwGIVoCWlsGApcET5/2tcbRs+aFyI3uE2o8sUKRBJb
 uVuWrVEdudtAf9oesaLO/1zsruG7uqw+0kqM4G8=
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0092.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:9::22) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|AS8PR02MB10242:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3f86c0a1-bfb9-45d6-8fad-985daaf13783
request-id: aa59b0aa-2c79-4d8f-2b0d-08df55c6e080
X-MS-Office365-Filtering-Correlation-Id: aa59b0aa-2c79-4d8f-2b0d-08df55c6e080
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|11063799006|261021121427099003|261021123027099003|3023799007|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: dLJg0uYpXBbh2tuhJGvM37vgTxx7LF4qrP61fnrGj+V6g212AvVUS6BATdQmOsLGCJu88gH4mmONvINURzUu7NLYgjPtPVRP7ivh+0exSyuLDoUFde+S07CRQnRgD4N5DXjAITQBFZ4DZo22N8Tu+9JUnSAJjmYPaDtZRuqMIaixx0GW3w+S3lETmQOpgRQQb0MnV+FSUNKF8XzcdghcAgPUgJEm6+LBMzVQ/aiYX5avTkCU36PFsjAjOEtcZuX032Gp6kokD2lDdtkITwjxKHn/WxPw2SDaSLQ9+keWdLcwf3EqaEkPy92FxkZjJZnV3JY9uFLQl6T0O9jb6yOXDgc03c/fD3+pOePoQiMWHZmM0KUngsmDuspMoP7xw8vX/vLmoBIxITYYm+txMheJQzgotIAmrNYbJCekXoygoo73MQ22T2XTsqiLCi+EU6VuS1HmzTT4SJr0hVk3C7RYL6ZKPq32vPjcRKqh8tz3geW0OnJ8l9Z/EUZ4GckGTizkhqNhpowJgdHvXSL/cUtSnCXdjtzgeAyJYsS0xdWKqa1Mo2KyEN6cOo0dHpJAfDatiM2JQnsLAP5vkNKLd7Ozj0N2JAPALuTdnkmbYOTuiAY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(11063799006)(261021121427099003)(261021123027099003)(3023799007)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L1E1bVZpZ0J1SU43OTQzT2RjTlgvN3RzTy9QbUUwYnc5bDJOanA1SEltZTNx?=
 =?utf-8?B?a0VHa2ZJaVNJeXJncG1LNjcrQWhmKzFsYjdIZjRrWHZTTkNhemJsUHRGUlNO?=
 =?utf-8?B?MERuZEdJMWZuTy9IMHFnMEVDcEgvMmlKT0ZHakhzV2d6Z011VzlVRVNGMEJE?=
 =?utf-8?B?a2pCY0VXb1E0TEQ5eU1sdUVoYjV3cE1FOHE4MDdhQmREalUwaE81VlEyNE45?=
 =?utf-8?B?UzN6NHF2NStCQ0Q0bHVkZ2VTREtZV3FMNTh1ZnlBMEE1U2MrYitkeVdxK09h?=
 =?utf-8?B?cENkd0hXQzdyQjZYNUs4K1p4TWJUb2o1U2xob09jdTNjVEwxNWJSeTVJRVpU?=
 =?utf-8?B?VUF5aGk2MGxpVGFpZmJ1ZWluMEpiQ2huZEdTcGhvTzhsVGZvQ2NuNUFXbWJG?=
 =?utf-8?B?ZVFtZ003aElhUkZQWm1ya0FReGM5dHA2WEo2dEJtYVAvSzV0QTNsWTQ4dFg5?=
 =?utf-8?B?QlljRHlVdC9QVm4wbC9Wb3lUdi9uVjBSRkFaZXJ1dUdBMWpoUmYxbTNiMWMv?=
 =?utf-8?B?QnVUcDdZaURySmtGVFp5NWJxcGNCOEo3TzRXQWZlSnh4RVJEeUY2dmk0RlNQ?=
 =?utf-8?B?TG9GQW1QUVpBZUZGM3h3YUE5aG9pZTNXOURiT1ZMK0ZwZGF1Q1ZsT01VRVU3?=
 =?utf-8?B?b1EzUmVKeTgrT0dOZDNGWlphYXcybG1iU0xPc0gzKzhCMEhicVhkV3pCQWNk?=
 =?utf-8?B?c1VqblpyMXJRY2N6U3FGNnZ5MWRsY25CS2s4N3hvbFhLOExSYW9PbHVScEQv?=
 =?utf-8?B?YjJnaS9sYkNmNlFtaG5YTE5BRHFtNlZYS0RBaEZJbHoxU3BZd3lIMGNwQXph?=
 =?utf-8?B?OUtmUHdnZUFyQ0M3YmZ1L2NsRzlmMzJhZ0lnWE5MYU8yQTJOVGk5WHJSTyt6?=
 =?utf-8?B?N2I5NW5NS0I2elA2UXNaekIxa0NoOW1LbFlCMmFCQVprbFAzYkpCQjlzUWtJ?=
 =?utf-8?B?UDNHOFd5WnNqOFA3elJVY0QyMytqVVRSbTBVV0ZJckYvNzNwalVjemlxelY5?=
 =?utf-8?B?UzlEbTNYc0QzVGFYYVo4NUMzbVV4eVlFcGVSL3U5cXBwKzVyUVFSays3OHky?=
 =?utf-8?B?SlpxcGZ1RldNU042ZHdBYW11OEJUMTduM3AzWCtsdUZtVVdKeG9PZGc2UWZh?=
 =?utf-8?B?ZUthbS9qZTcyaDVabEI5RHNDTlRTMTVJdW5YY09YQlk2RVk2enV1ZzhIZkY3?=
 =?utf-8?B?RDh0cHZLV0V1ZVB6ZzJUcm9kaEFWNHh1cFhQaHQvRW5tKzZyMVNBTkJBYTVC?=
 =?utf-8?B?YXFSRjlQSktDcGtTdVEvTjJLUHVZQzMyd0l2RldObzNWY3Z5SGN0VjdTemVu?=
 =?utf-8?B?bXhKeFdqK0I2RlhYRWJ2R0dYcGl6OGxTTjFYZ3Y5NXRxSEJVcVIyTWtZRW9T?=
 =?utf-8?B?RUwyWjljTzFnSCtzMWhlbTR2amZFLzlqZ2xTbTlSNUc3ZFZIQ1VxZXp1ZVYw?=
 =?utf-8?B?dnNFdG0rR3Z3QXBEZjROc3lWUWs1NUVPeCtDUXI2emJGUHhqRFI0bi9GSVBE?=
 =?utf-8?B?WVpmRHJCQ2lqeGZVMVJyMGI1cDVDa1k3R21Id3UrRTVDRVlxQjJ5VW8za3FT?=
 =?utf-8?B?ZGxMT1l5YzVOYnZUZnZpZWlSS3VzZ0RaK0d2c0g2UmZmVTdVbS90cS9ZV0N4?=
 =?utf-8?B?VjZEMElQNjJYSEhSc2NaOTFEVmJSSEU3cDZiNVlaelBaRWdBZjkrd0NCeGty?=
 =?utf-8?B?OUNzNkZQandKclZLd2dTbWh6WUYrMjhxVFJjYmFmMzRabzFOOW9vdU55c1VU?=
 =?utf-8?B?LzdnekVUcDV1TDdqbHNPZy9aUWx2QlpteDB1R3VVZUVkRVNncERmZXlrSHR2?=
 =?utf-8?B?MDNEOW5qbnRrSEJNYjd0NFk5K0prTE9keUNlVEVESkJicmgxa3NTam90MG05?=
 =?utf-8?B?NXQ0amxsNjJvSWwxdDhsZWNGL05XcjZRSHo4emtOakxpcHZSaU5HdWRPTkZ2?=
 =?utf-8?B?QzdCOTB5dXJWMTBLdTU2dXlOWHZrSSt4T2MyYnN6VVZQdVY5Z0pqN1JVczZC?=
 =?utf-8?B?NDRVYjBlbS9sMzRweVJtcDBlZVM2WEI3cFQ3b21zbW5nYUE1ZXNIZFBKdFBF?=
 =?utf-8?B?N0czSE9EUndLbi9wdWdBV05NUEp0YXI3cUk3WHlrdGpGYXdLMFJJc1oxQ1J5?=
 =?utf-8?B?aU9sV0RzZG9YYm5DQVlkYlNZYkJpVGtOVENkZ0pMTWNYek1DQ2liR2xPbTBO?=
 =?utf-8?B?NzA0WkdKb0NwN1VFaGMwYWJGbHJyWHE3YkJMTzVMMEdOMmd5Sk1KbS9mbWw1?=
 =?utf-8?B?YklTN2JEVENqNUF4VC8yVWgydE9nSnc2VkdqUTAvNmhHWUwySDBqNlRBcnhE?=
 =?utf-8?B?ZWc0b2NSS0dxRkV5KzQ2bGFHQi9XTHZHMzR2S2sxbFhqWkMzcUlPQT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa59b0aa-2c79-4d8f-2b0d-08df55c6e080
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:37.0322
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Xon83RlAWBpGGLBRe2vhHsFjCtycy/jaskOjZ3JGnS0xXHvT8o7eb80EgzMEFbIzsyTfZA2eIHJv2ar7SSG+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB10242
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_233440_644093_F8E84B96 
X-CRM114-Status: UNSURE (   9.29  )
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

Align the multiline clock-output-names property to the first ", and
add a missing space in one of the comments. Both issues were found and
fixed by dtfmt: https://codeberg.org/whame/dtfmt

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
index 7b5939cc1d3f..b05ee1acab0e 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
@@ -94,7 +94,7 @@ s2mps14_osc: clocks {
 			compatible = "samsung,s2mps14-clk";
 			#clock-cells = <1>;
 			clock-output-names = "s2mps14_ap", "unused",
-				"s2mps14_bt";
+					     "s2mps14_bt";
 		};
 
 		regulators {
@@ -169,7 +169,7 @@ ldo8_reg: LDO8 {
 			};
 
 			ldo9_reg: LDO9 {
-				/* VDDQ_E86 ~ VDDQ_E105*/
+				/* VDDQ_E86 ~ VDDQ_E105 */
 				regulator-name = "VLDO9_1.2V";
 				regulator-min-microvolt = <1200000>;
 				regulator-max-microvolt = <1200000>;

-- 
2.43.0


