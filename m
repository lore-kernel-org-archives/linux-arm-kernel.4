Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC82606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lzeDMfDF;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=K6aCeNs0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yrR01rOJY3K8Z5bo8YSZf3JZxMC0rEQ6rnE9L8YnGds=; b=lzeDMfDFrRwuPCPON8LOsPapnu
	g0EGQIZGyMua/zrcMjy7CNxAl5wZheU0lLRoD5szXIRIgkKGK0Sh2cmPbRnrh9+wnmrXL8Oy6il89
	lnXf0KyI174pjHkyaTKWeSrN6NvOkMSSH7HfGEMwI9AThS+PHAQbEkrn+uuQzA5iTLk+YCiG/ibVP
	YDRx/CSmXiwcBsRvBpYA4z3vrTOtDT4wWUN9s5/ZYIuosK+1L3xhATgFozVhCY6Wje/SScJ6sHyCo
	/XQW0r+y9QhRCY5MGqLjQdZBUYVx1C44p1RuELSFjhOGV/4MUjNzcYS6Oc55yBWMzk8lWpMmOG7L6
	xl3rM7Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUF3-00000004x4f-1oXH;
	Mon, 07 Dec 2026 08:38:37 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUEl-00000004wll-3vCy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:38:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WaZJ5OMxXlsvvSwTxkdQUv3VtTdSHo6sAcDCsUcug1AACKBGvzTS1fJt5Jci9Lrk1lmPafha04zB/K49Pe7QVu3B+IG+3J3mXO7E6G9M7lOYe7geXrkagr9aYjJ7GeBRfMV91h508xzbR6rmLJS84/+yWhFwwkbhr5IWczGAchc28YmizTzfuBz5aBlbEx6ZhP+USmiXuTez0/psBzam3juRvhpHU0w8Cm6xcpVukNKGt7W3C9N1SGnLuOfM0VemVpTS++nuFplInf9tcLTwGkXQxqosEqL6jwNUfY6fJupmsIESLFx2ExZCw5p+OLt6jzlBkOXNC1PtkTGtfH4BfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yrR01rOJY3K8Z5bo8YSZf3JZxMC0rEQ6rnE9L8YnGds=;
 b=bF8ce/ALpH8py3vRCcrFUawDaKv7Yx17a25YkAMDUHhqm19Gn4sowRHFES7rdfDxhLyx0KH9NTwVBs2ieSmNPkG0dnuSRo+w5QMhH0zyPYmidkD9tOYquht+1XnvFxaIzfTjmXvcIjjVZmKUFeCpIkJ5k1VQWNZRagnmtiB2m0kGoE+ePjyCXEq7v7GMfagliWr6tTJaKLXkttdtOQCIxuWJ/zuo9fdNX8ubf4/JDD42lOg97aiEVSqqqzKnswTEY/PmiRN5c1cTDsgyL+JKVqG6U08Uk8dW7jcaOcnPWtgUAgqp2eQSarUS+zEokeiqpI6vZfimYTaV5h/L4TugFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yrR01rOJY3K8Z5bo8YSZf3JZxMC0rEQ6rnE9L8YnGds=;
 b=K6aCeNs0y2uQAC3FzbBAR+RWXz8b+Z7P0EwKAKgMMsA4pNYPkv7Bkl2ugZ0QfoOCr5c2pYYl68nQ/nARbJAU8wXJAq4iCzDroLulkTsFO4Y9SjcowHSMflgi5emvS+5CE45bKhlY4cu+yCDHUGrpXEKpDV0mwbjH6MyZyq+ayzY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by AMBPR02MB12041.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:38:16 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:16 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:25 +0100
Subject: [PATCH 12/22] ARM: dts: samsung: exynos3250-artik5: add blank
 lines where applicable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-12-d703c6e16ec3@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1869; i=henrik@grimler.se;
 h=from:subject:message-id; bh=3ZndStexNNkILmHYg0I3oEdBOWsXK4ICaCP+r2Wh+CU=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnA0dwuTGGZlrR/hsl1m/8Xp6pegozXG9AHds
 PlG8R+AqY6JATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwNAAKCRCwB25JC3Fh
 a9AoB/0YBX5mpa2ZqUo/ZC5IE3yfOXcJvy7s1sJE+e7WSi+x0e2KsAEg8CvIdF+cZwE7RCJkfTu
 0fGVSb9c05Or4Vh/8BWeffBSSFIuyMrjLVxuQKNoxads2JVVo2E5+8QW0cxl3f05gG/y1Cyrws8
 J8vzBPev7B8ddHIuCmkxleIHx6SRlKo2uONaG9D96h5H363BLpHv6XtjBeziGlawEd4wJCz6O4o
 ZBzvMZMiA+FFvoE4qUE1pp1C5fa0T32dyp60pDUDYZphpdSDsvfjiAkG6S6TEQi3lFkTgWKV0/w
 UdT5vGIzWlH4A5NeahVx5Rc7kPQmij/tM3Mev0LbLmi98U+a
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GVX0EPF0009E30A.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::4b0) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|AMBPR02MB12041:EE_
X-MS-PublicTrafficType: Email
client-request-id: b33eb30c-b612-42e1-bcbf-169b7c3fb679
request-id: e5e0a8e6-f272-4195-cc1c-08df543d704d
X-MS-Office365-Filtering-Correlation-Id: e5e0a8e6-f272-4195-cc1c-08df543d704d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261021123027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: w+B/qaaUYlElkmvb2VynTY+yVApDmDy+MXZM2elhFSWQiBRt4CRDE+paZwh5cRxXUMezcITvZ7SKQoisLP+Kb/iS073IrWyG+Wikly130UfkfQPicjVyn86+tUm+Q4/N2u5h8rFsXoNt0ZV1ePiLEplcSWv8jyFdZxZV/BTZI0Ouo+VoJ6Dnp4/CLX0JAD1609OxGMxlrNUlPH4oLL1FSZ5sqEFevw1tCqTNFHc2eN4ZsV/eZBplZ1yef6ysG0fq/6RMu3F2fkgMmPEPiY0dpdcYd/K0RpIn23GyX1pCUpfsea/gKq8PdRczmgsaxPXeMCOBYQkIBiay3gQQUii8+hJbpS8WJwx4NeQ23Gzaxw4SWFNNpnN8JzhZPSDbtsmXjRXkRf/1WXGji0LK7bCy+n1RzWkARqrUUZgrccRVIuO+SxhmYzIgMFde3F7SZtHae9RpKbCkesJl75BbxW2mBl4/keAiExiQlvwm4EpAZlI3jlop8Z8My8AwB4J9wZBVjOrL5oPVIYpjSjLJDh5hNbm/kqV1RDIjlR+CtNUZW7K12jq2R9efPOoos5tazoGvLu0rsdqG0UwjJeUjAvKOsdKe3eWo2bn+iUZVyWOGiK3gPqfX8TCdGurzHwkT7khDepOjG2UO/KNxmSvVd8QnQ/qCkEVOKabWfu2uoEfsSUo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QnZPZE04MUpnbjVPN3BOVHozZEhjTkNJUi93TXpLUGxaYW0xOFRLTjlKWDJx?=
 =?utf-8?B?ODdsc1BLaE5wQ1VGN1gyUjlQOCtZVkFpZ2lZeFNoMnNYcEhtRklFMkIvZmo3?=
 =?utf-8?B?eFU1YXpIb1VGMVlzem80QXV1NTk1c2pJc0ViYXJjMXA0SDg2MjF4WjBPeFM3?=
 =?utf-8?B?b04yUnk2N1J3ZThPQ01QV1dva0ROckJvL0d2L2RUZ0cvVEsyc21hb2JleXRL?=
 =?utf-8?B?TDRWR3Q4RmRTNmtUZ09ud0gxOU4wRzFZL2lUMkxPYytWOWpyWjlEWjR1VlJL?=
 =?utf-8?B?NmhDdkRDUi9sVWVoSmF3MWkwR0RBMW1LSjNDNHNkcjBwNWc4MFg0M2NLVE5q?=
 =?utf-8?B?TmRZWllBMERoL3NUbkxEb0gxdiswQUVLV2FyaVpNRldEWE8yYmpDZ2ovV2Z6?=
 =?utf-8?B?bVM3OTdyeEdjY0F0UDJoNk9qR2dIbUFQY1hMNkhNZ0xwTTJXR0xZM0I1aUxj?=
 =?utf-8?B?OGFyV2dCSEZCZlhiYkxvWGo5eTl1cldnUlhDNnpiOWVBTmxEdkwzL24vN2VB?=
 =?utf-8?B?NE9hZkNheGFncUQ2dTFVOXduSGlFTmVaUnBoVWZkRVJsYnExdmd3YnpWL0tm?=
 =?utf-8?B?YUtPSkxtdzA2THloTGQzY3ZuUXkyNHl4dTk0cktDem8vdkZMalppZTFvOTFH?=
 =?utf-8?B?RndNbVJSeUNqODd0QzdiZ0FIOFRGUkZrMU9jOWZjdDd0YkRGQlJvMDdvc0xL?=
 =?utf-8?B?a2RsRi9YdHU2MEhEdXNMWkNwS05oelE0TEVNNWFtd0JWdVZFVWxVQ0FiZytG?=
 =?utf-8?B?SlhyRjNlVUdlZnpudFExRjlXM0pHbzFYYVpoaXVxWVcrMkxyNVBpcVhmRmVh?=
 =?utf-8?B?R3BPL2xZNytrQjV2RkZBUFFzUHVHTld2aGJORHJnUU9Sd2NRdFplQ0RWc243?=
 =?utf-8?B?bElGTkE1bGhrS0Zna3MvMEY3VU1JVDd4bkRxOG5GdUhjejFCV2lJaUJ3V1F2?=
 =?utf-8?B?VXg3MVJWVlNwUytGOUhCS2Zjc1FLTG5WUld3azRjSWdUTjRsUHljTkZ6NXZM?=
 =?utf-8?B?RHV2ZlFBN3o5ZUlIVXBkaXllL3JPMHlvZ1U2NUdmZWFiVitha0ROTlI4dFhh?=
 =?utf-8?B?bDdjcE9BTU8wYjdmWjAwbDBvQ05OTUZJWklkTmlwQUVObUFNN01xZGwydDY0?=
 =?utf-8?B?TmlqMm0xZXZTcytoM2JnS1ROQ3BxVXp4Ym1teTBhay9pZmNuNHkveDZISDR1?=
 =?utf-8?B?SlJQYmI1alpZV0FYTVErRXRNakZHZWJ4Y1FlSmh4WFVDQ20xVENjUkFuR1BC?=
 =?utf-8?B?MEp0NVd1dkJIYURBK3JUZ09namJIQk1seElkeHdhWDNKUXBDcGxTbDdpMk9L?=
 =?utf-8?B?V0NnVS9Fc2c0K2FxKy9Gem1JUkJRc01aa2hnS1BOVGZlV1dMaHkrazJQYmFn?=
 =?utf-8?B?ZXc5RUdnZnZ0ckhkTmtKZzlsNWh1RFdCMTFtQ3FTeThtUWxKN0wzNEdJR0hl?=
 =?utf-8?B?ZzNmSFEzR01TTjRpWVplUXU2K1p0Rk1mRko5NkNMd3pFMEFJS0dFOEwvQ3Fy?=
 =?utf-8?B?ZVZaUmxpSmFPd0xYdERkdUFOZ2txOHE1NXcwNkowL0RKckRkYTZJQlRMOTVK?=
 =?utf-8?B?ZUFScHhtSkRwaWVmZWF3b3dUVHR1cks1UXdnald5eFNTNmtJdDE0cnRJQmxF?=
 =?utf-8?B?RnRjalhldFl4NHJEbWdueW0vdndvOEladEI5ekdxZHcycEJPVEZRT0NaTVZG?=
 =?utf-8?B?aWVZdzlNNnh3ckREcmlNVEFLV2FqWnNnTmt0amxNTm9CVHRyZTM5TTVBNXYz?=
 =?utf-8?B?c1hvTHpDeU9UdXZqOTQ0VmFxR1hVeFRSOWN0QWVsL1lWRmp1b3BCUHFGTy9C?=
 =?utf-8?B?aFF5UE9US2dwcStMM2hMVVdwZlcvcHZ5bHFJTldkeDRiTWZYd3lFQWlBcmlC?=
 =?utf-8?B?aGtPMlpXTVZkNVRDNUtOb0p0NkVUWjFzcXh5eDhlQ0s4ZGc3Mys2cmZwZmpO?=
 =?utf-8?B?VTBLWVRCZXhRT2MzWEFzeVgzV1AzSUtBaDR1SHZVQ2ZQUG9kdW9rMTdReEtV?=
 =?utf-8?B?a1ViV0w1T20zLyt3dTcwR3RYR2xoTkpMejd2NzlLZ3czU2VnRFJlR3h4RTRY?=
 =?utf-8?B?dTFLVzhKMHVuSUpkN0pvRDFnRHp2Um1aNmIxV1JXbWM2enROS2FOSVhlMGN4?=
 =?utf-8?B?L1lHOXZSb2xvMUNMTWVqYzZDY2pYbmh5Zll2VGdXdlNiRGQ4Zm1veFBiTUxq?=
 =?utf-8?B?VnI2S0JXUHpHZDVrYkt5N3YwY0VTTjl3NWRTNjRTTHJjK3pjTHovWHdrblZG?=
 =?utf-8?B?WmpsckJveWpSUHdFUllOYWl5WW5UWnNyU1N5M1Y0MTZDL0ZSZTNnVFJHeENR?=
 =?utf-8?B?RU1xekpLeFlRZ21Nb1pxRHNxZGpvRXNkZXlWR25UVEU5c3ZHa3JRUT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e5e0a8e6-f272-4195-cc1c-08df543d704d
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:16.6721
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I1bkDgrBtrbvBa0xwBEiDS+Wf9Y3Drcze+e73O5+LS/zsvoUCJPoEr9ZetUfLxB9HlUkQ1DNRC35dg5PfVx9eA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR02MB12041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_003824_601725_142E100A 
X-CRM114-Status: UNSURE (   8.01  )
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

  samsung/exynos3250-artik5.dtsi:73: [required-blank-lines] "status" must be preceded by a blank line

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
index 059c0f44e164..dffa20ab8580 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
@@ -44,6 +44,7 @@ map0 {
 					cooling-device = <&cpu0 5 5>,
 							 <&cpu1 5 5>;
 				};
+
 				map1 {
 					/* Corresponds to 200MHz */
 					cooling-device = <&cpu0 8 8>,
@@ -70,6 +71,7 @@ &cpu0 {
 
 &gpu {
 	mali-supply = <&buck3_reg>;
+
 	status = "okay";
 };
 
@@ -77,6 +79,7 @@ &i2c_0 {
 	samsung,i2c-sda-delay = <100>;
 	samsung,i2c-slave-addr = <0x10>;
 	samsung,i2c-max-bus-freq = <100000>;
+
 	status = "okay";
 
 	pmic@66 {
@@ -331,6 +334,7 @@ &mshc_0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
 	bus-width = <8>;
+
 	status = "okay";
 };
 
@@ -356,6 +360,7 @@ &mshc_1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sd1_cmd &sd1_clk &sd1_bus1 &sd1_bus4 &wlanen>;
 	bus-width = <4>;
+
 	status = "okay";
 };
 
@@ -401,12 +406,14 @@ btwake: btwake-pins {
 &rtc {
 	clocks = <&cmu CLK_RTC>, <&s2mps14_osc S2MPS11_CLK_AP>;
 	clock-names = "rtc", "rtc_src";
+
 	status = "okay";
 };
 
 &serial_0 {
 	assigned-clocks = <&cmu CLK_SCLK_UART0>;
 	assigned-clock-rates = <100000000>;
+
 	status = "okay";
 
 	bluetooth {

-- 
2.43.0


