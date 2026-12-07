Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54007606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LKfdta0K;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=Xiw6bhpY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+hKa8cqDOUiUFSqTRzSb+ibS8txidMRCpnIlYiDmcwo=; b=LKfdta0KdeAkql4Ucr9YjUNySI
	Fycjt3q/PeydD+P7ZYETBk6hdixm4WGNy/7LX1FaNOqOu76+SSWUu0PpEKAkDNA5O6go6UO2bBiRz
	MJF/yLbrg1j6l4b/1nptfyxuFTbASCO7NhvubqISm+3ExHpKZhRkAeSXeAhSdacZRSSc5JtP5ZHZM
	Kng+YZ2nSVdr9l/gdbVf7CeGSIb7fyAfss2etu1Ntvrex58SWoe8P3aOj8bIjuLUkiPC9XzRZZPZ2
	JJSQNgWIba8YJyexX42XvI7LEhGGHgnizXuI1/dBHkkngk388l/q7jOTnR9yHBUE5kiu5GhquyklU
	1xkmG/ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUFV-00000004xYp-1gSi;
	Mon, 07 Dec 2026 08:39:05 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUEz-00000004wzS-3wIf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:38:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WSykV3LSvHxezk5nKVBM9UJ/WXJtHYHQ3mltKStrI0o/1ia52tCOiZNO2jRuTNb1MRBELNTknI0qtRKquQNSVqriiMHYb3h6oxhqNdRdche8LIpLNJmJn6kWGXGM+uRBmNp+dQfqHtsWt9fEifZo7iG1ydQ51rH3jzCGZJiejATdgn5l/JDJ425ZagV9qiVFJ+2Mt/Tw6ePqTNfR7ciOhqgnVt3zRxKbe6MQ7nNRPrWRpr/PnhB/KR4pA6tuOh+lND0Oo5SvNiktmWf2btk0AWbSfqrVC8P2p3qy0yD/BO9VaucWnVHsnMJ7pRe3LJNeZyIkmihUsYL3zimECJLRUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+hKa8cqDOUiUFSqTRzSb+ibS8txidMRCpnIlYiDmcwo=;
 b=oGG5u/hPeeDHgK6If3hTlPmYbIkj9E0psbRMxKA11kG2rD6Zpz9GKDjFi081JL//LKVXdr+52jEALIJQf5Pmx9lwa8bNm+dKZoROnOs+wXA3/V+8pWRax8BYe75ObL7Ro5Y2jwh/TzLkdyQsfivb3hIfEbdAjY6BQujwrFpqedeMMEE+/Gjcmbu/GmP1X87fFlIgPXWxW5fXrpJtnxk7dsUqmzRrR1HzvyjEB2LxkiJfPYyrj4OujFuQ1XLMIfPPIC9fjx5xVBxRG9SJOA6mp4clLhObTJ0ffX/cVmb42EPvcGTNd7IHE44pGYAuuRZaiOXEOq5lX6urZsl8XNJ7pA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+hKa8cqDOUiUFSqTRzSb+ibS8txidMRCpnIlYiDmcwo=;
 b=Xiw6bhpYm5g7D1thClfK5qzMoGlcPMLMwk4EFaQZCut9lVUh6VMjVlS8qGEhivqjTDGGrG7aQhSZ69+v51RqRok0GKrdsJnlvhvI4c5Qe4gyOE+8x19M+pMyGQCOQMfmM2JzZWbCMKu2Y+5tJ01Y9LhqTzW6QGFTkmw4G8R9c8A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by MRWPR02MB999602.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:38:27 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:27 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:31 +0100
Subject: [PATCH 18/22] ARM: dts: samsung: exynos3250-artik5-eval: sort all
 properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-18-d703c6e16ec3@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1443; i=henrik@grimler.se;
 h=from:subject:message-id; bh=luXMWS7gMr2DMZVuOVpiw3ph1uGeW1fwAJm5zPrD85s=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnBGddUXQPUvtKMwx8WLo3BUvw2lM+YD4vyrU
 WaHMC3gJIWJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwRgAKCRCwB25JC3Fh
 a0CHB/9id2y15c2+JFAI0hV6XkVB2GkvaVAwsPAEhqoWOwZJNaGzPKq/71QvFDcrypx3wW3tot2
 f+i2QVhjpQKvhI8HXSYeQ1ILKhq875yyYFE7G8hNq4FPwrIxlVGQFO7sSW9Ijwlys+ZEoN6HIV6
 Rsx27wpAhgoeZkEYp4IOpPRyGLn5smZDrfbCsRvF4/MEGNrpn00ms963yOgOujhnc7ykY7Rylu9
 hsbXZA71/xBcug3JefArUsEl55/1OmnvGRCA1KKUl4QCxNLlvS0nEROmtjN/9iJ31w8IGnKTs2r
 Gb/NDLdSGkeVYGLact72QDQL94W2i7nNxTPMESniZ+Tv1jha
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GVYP280CA0006.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:fa::11) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|MRWPR02MB999602:EE_
X-MS-PublicTrafficType: Email
client-request-id: 84e0304d-0fdb-4056-894d-a99cd93e4637
request-id: f1b21feb-c1c1-4de6-b2d3-08df543d76d1
X-MS-Office365-Filtering-Correlation-Id: f1b21feb-c1c1-4de6-b2d3-08df543d76d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|7416014|23010399003|376014|1800799024|11063799006|261021135927099003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: iGKCQ7XfjzTWZHEK9utEexog74gfVTuNKzjKpOo/5G+QEmLar2eEgnxm3YfM4rzcjELqJ+hQnwuOldzYrAVmXGUWcSGIrzOqlgB9l1JPkHdgt+Sgk+bCRkpowui3gWQL2c3V1iM3KEM2AHtbfr5fWKG8l0dPjLCZU23IXt+DfmSvYZThevFks3G1qRVwDzSVPgkwpDqT3g3Es+GaVBNf+SFHQf393yyIZWdrkpcU+X/W3HeLJ5vcVUYKcaLgMGXTtw51Bl7ypuWAwY2PFFHTzilxxJYYzUpZwNyTeLFbdJurS503/bHcUVV7ry8b0tfk8Pi8582eq637y4dGJjsLTH8aLNoxJAxWkrmzhMHZKK8i8U0h/NOjlslqqhPbC6vQgs4v00/Jaj4X+Hv42U/BBMLM9YXtE4fWyhg2iZ042zNXPbPen5t4Ji9PHkHgoRAJbzIGgHm3ItX7DTvuMrLYOZWbd/ToZ2z1qbdzD4HZyzdWhsfYgpmKv6Ax3/z8YEt92Wd4xPqTry5e3uErT/YLsoTWtBF1scuk4beU8tc2Ts4S5swLzSL/PuK4R9DnUP7l5Y0FMtJFBAjYceYuccW5GiNe/7dWZOb+heER7TkPtS/YHZZCdebZMgieCUNBqZPaV7leP1mWRup8nS/DN9G+QamR1zksFqeQrEoSozsP6ec=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(376014)(1800799024)(11063799006)(261021135927099003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QXMzVmYzT1BzdTZJWUw1cDBTcHlWS2w1QUxLVE42bW9UMVFFZWtYOGQyM0Nz?=
 =?utf-8?B?VWlnOXIwTlF3ZWYxclhSWmdobThGekI5N0ZXTzlzRkRwWXZTQ3JjSmIrL0pi?=
 =?utf-8?B?ZDRDcGE5endrUnlQT1NqZEpzd0xJT2w2ek56S1M0M09zczJIOWNDSDhscVIv?=
 =?utf-8?B?anRYdTBzYXJGQkowSDFxUVRTdHFDWG1acENSYVdqWmNzYzFoT1RZTG53ZkZL?=
 =?utf-8?B?eW43b3F4cnR2Vmc1bjRYLzl0UGNGVkNvaTI2aDRPWitpOEx5bG9sNytBd3pB?=
 =?utf-8?B?OC81cjhzd2JsL1N2MEhWUWVaMWNGOHJ1K2gwd2hkUnJDMmVVSzBHbWhlZlBS?=
 =?utf-8?B?WnR5azlodGpiSy9ubEhadWxYOTN3cy85U0IwOTEwd2E5QWZJZnd0TWJKUWJL?=
 =?utf-8?B?Zll4RFo2aGRSSE1PanY5eFl5MkxiRW1TVHVtM08vdXBCRlFHS2NqNmRNTlpB?=
 =?utf-8?B?ck1uSWtLbkJQUmtjL1oxdHB1a0J6QklrWXZQSXM5RVRsWXk1M29CWmR4LzdN?=
 =?utf-8?B?c3dSbkdnOXh5TWhIdSt4RUUvTVU0NVJoV2dNS241R0RoUUo4ekFrYlZuSWdC?=
 =?utf-8?B?ZFVCVkhOd1NSZWhOeWpvb3BCYjk4SkE3TWMxT2paRzNnNFVyUEMrOCtqYUUr?=
 =?utf-8?B?enZBMlNoR0JiWmNYMVpqOE9LU2didHNlVVBWTUdEeFNKMWpWUEg4RkRZUTcy?=
 =?utf-8?B?LzcwSXEvTGw4RGhuVDY3VDFKZjFMSml1eTBZa0tVUGQ1b2YwM0tUUytkUGFr?=
 =?utf-8?B?Ymt3UGRkeDd1WndRSDhEVUhwckVmTmRBeVFxTVdiUGdGNE9aZzRoRFc2R09N?=
 =?utf-8?B?OGpEUWVrdTZyeWVYMXp2TDJVL0lWOFRUMEo5YzZIR2ZCck5OSWgrNVJaZDRZ?=
 =?utf-8?B?ZmdlYXdxNDQwKzdFZ0JVVm5zWTVITyttc0wyOEZaVTRsclpUcnNocFBUdGp6?=
 =?utf-8?B?dDg5bnRaTmlXLzZiQWdtckVyVitMblI0N1BXS2hENmRsUllCZXVsZjhnUHVM?=
 =?utf-8?B?Njkya3p4ZThIekZWSkpvZEw0d3ZrQnNUSEhGQzRVV3JMKzFKcGY0S3UzbytX?=
 =?utf-8?B?SVF3SGFYeDJaZUhwOGhQc2FtYndTcThyY2hiUUFpMTlIZjAwaHJ0TS9lMndm?=
 =?utf-8?B?VHFhUTQ2bk9pUjJMZE1JK0R2NmRFOEZSUDdEMktRVXduc3BWNDRVVVpRWnVG?=
 =?utf-8?B?Z0hnam9FQ294bGFNNXFZeVRxMVo4SmVDc0ltS2MvNjFScUpYcnZDZlNPZ01m?=
 =?utf-8?B?MVBFaWt0OWhDbklOK2NHN2tIOUNiWk05Nkhwdzh5L1l2UkZyWTNCMXRQaHlV?=
 =?utf-8?B?OW14bkhJNkJ0dU04YzlQTjliS1BnM1gyWm1md2xEMGJDNk1QZVI3dmMrSE1Q?=
 =?utf-8?B?S2xjc1JmL1ZYSDlWTGlwN3dUcm1jd0VxeUYxTHZGQjVZU1pVUDg4U3F6QXEx?=
 =?utf-8?B?ZjJ0VmFtVWpoVzNzVjNiOFJhR0t2c2RKMGFZYjVSNnQwYUNEanhtbC90NlFY?=
 =?utf-8?B?VVZwbWpVZFBLS2liM0ZoMERLZk5WTEZjdUhwcGh4MHcyQXhSbS9jVkJaYTFJ?=
 =?utf-8?B?TFl5TnJLNWFhZ2dueHQwMTdhMzd2MVd2aEV3aElUYmRibWhiVDR3bGNjYXpX?=
 =?utf-8?B?MXZieGhXYkF2QjVsYXUzWkE0Qi9yZWN6MWtRbFQwbXYwSlBUZVhOcnV4eEFT?=
 =?utf-8?B?dngzNzBGaS9hSktLNitpcG9Gb0dzQUJxdStGd3ErNHVhanpoTXhHakFHYmd4?=
 =?utf-8?B?UTBQa1puMWhxZWduT1FndVo1RXpmOSs5Y3owSlpTd2IybHdHYk15VVlSRndp?=
 =?utf-8?B?cTZwNXd1YkY5TG55dVZMTXk5MDVoV1BvQ1htaUlLYUdjM2VtQUpOM2JnNUNK?=
 =?utf-8?B?ekY3OWtXYzVzN3hpVEtSL2xRQzlxZi9mNmVJQmE4UlN6d3VraGFkSTFpZmJQ?=
 =?utf-8?B?c09VRDhFN2ltY1V6b3NTU0dKWjN2Zktzc1pTUUVmcmV0NVQ4UmZqY0xTTm5B?=
 =?utf-8?B?VFYxYWJTTHI4dXdCQXZkeWZVMmNoSzU4RlFScGpKMGxEc21qY1B0OUxETW1I?=
 =?utf-8?B?OWVWUXdrckxnNHV2QlpwenMwWFlNWEljRjU2S3R3K3V3NFBNc2c5Y3NPTktT?=
 =?utf-8?B?Y2c2bk9ZQlJoSGNNaEdSZUNBS0hwdE8xbzlqMjlJZ0E2SmxVMHU3VzllWnA3?=
 =?utf-8?B?SnR3cXduUlM3b1dEbTJqRzFlTDBYUVdpTDIxNFR4ejdnMlJuaGdoMGMxN0dl?=
 =?utf-8?B?SzBNSG9RREdua3cwMTJkdHVXMUdwWVJhUk1scCtzZzV4aWlOUkVwdndjeU5p?=
 =?utf-8?B?TjY0N29iOGErK0VRNkxPRFFXekVJT1VGbEM0bFNHaWlKSnFlbWFnUT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1b21feb-c1c1-4de6-b2d3-08df543d76d1
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:27.5360
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nHsTM1ehPGCgVXgHdfdMLbTVlJNCwL2a7XxHqPwDwSwUCJHXEhtPlzXbZzWvvXFCs5Dlg+MhUSE3+DmhmMFkKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR02MB999602
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_003835_908583_03F21C32 
X-CRM114-Status: UNSURE (   8.78  )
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

Vendor prefixed properties should be last, before the status property,
and the pinctrl-names properties should sort after pinctrl-0. Fixes
warnings from dt-check-style in strict mode like:

  samsung/exynos3250-artik5-eval.dts:35: [property-order] property 'pinctrl-names' must be placed after 'pinctrl-0'
  samsung/exynos3250-artik5-eval.dts:35: [property-order] property 'pinctrl-names' out of canonical order (should sort before 'samsung,dw-mshc-ddr-timing')

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
index 76b9f50ca4cd..44738fb60f9a 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
@@ -29,12 +29,12 @@ &mshc_2 {
 	card-detect-delay = <200>;
 	clock-frequency = <100000000>;
 	max-frequency = <100000000>;
+	pinctrl-0 = <&sd2_cmd &sd2_clk &sd2_cd &sd2_bus1 &sd2_bus4>;
+	pinctrl-names = "default";
+	bus-width = <4>;
 	samsung,dw-mshc-ciu-div = <1>;
 	samsung,dw-mshc-sdr-timing = <0 1>;
 	samsung,dw-mshc-ddr-timing = <1 2>;
-	pinctrl-names = "default";
-	pinctrl-0 = <&sd2_cmd &sd2_clk &sd2_cd &sd2_bus1 &sd2_bus4>;
-	bus-width = <4>;
 
 	status = "okay";
 };

-- 
2.43.0


