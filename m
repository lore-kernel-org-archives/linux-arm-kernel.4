Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD24606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IY5JQ3lf;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=U9wc89FF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Zebg9kiVoNrhoj2C+ldQKI4VUCypfm/luqI2X54hb3s=; b=IY5JQ3lfyCAhAyxtlGkbOQT0BJ
	n9HMN340DRb4C/YzShGWJhqO+5SrsP6tSC9QQjcyW8hXOWmR2mVN2VXfHbs4nkH0szK/1jLhY6n2k
	eCBBdPbejq2v7Lemx+1u10pB5muCtZsJra7xwu+7N+FXbPDPZOk438712qTUvjEyc8fSzS+SXvrrf
	nDpgCsff/g5CPOsDBIMgdEVqKClKm0UBGGrwSq7qpPx8C+x4xvzTNvJQ67TgyNUQReCsrZkAGpTIj
	I9pcqQZi878vJYSDutrZ6HT/JLBpMqX7L+WBoKZ98IwKFw2tq/z/TioYu5KfUX4AEffKXgQIsTpPw
	tMJOv6SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCEH-0000000B6AR-42Br;
	Wed, 09 Dec 2026 07:36:45 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCCO-0000000B5cH-2xRu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:34:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SHBP7Ybey+E0zIVcDdVgqm9gTKpT69HvGizYMfMU8b+3E0h6agPVNIyXnzzToEzQzaqZZVzcDy/RQgW+QF81slf6dVLg8lgD3nUNYoDOdWlgRDJxDm07Qs6q9g6ktAXVJVDP6O6VG8Vez2X+UKJch2Degsbo8lRtZOcT91aQY30oh/oOTOrIysflwuX/6KRotQ5N6Gniy0w5MAMSwHtzqLG9vBeAy8m+i9J3BBkP92op+TiG6KHslnMirsjpjIZ891cwITpeCWear0gq8bNsv2uZqRZ4ORBpOTYtyRZGh1GMR9nIb7gI02I+zQxm7VyGcwsZsM1h9oqNTMw5nc2pwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zebg9kiVoNrhoj2C+ldQKI4VUCypfm/luqI2X54hb3s=;
 b=Q3Cwt/+kR7Kh5q6xjw7sKYTk7+JfzZRdgaFYUBHWy5yZQN5xKZIjC1e3JV4N5Rp0CgUgPgQZvI9zsdckBqPmzv5j8IphDujOKiNITanl0gYBX5K7MWxdcLpRACuF3J/Sg0ZjOWL3cCxbJsQbIefmr7yICcVOg7JCXRDzlgypnKa5+gQZn0g72xrO9KC8SLllHPbvV0qeqfb3XtFSECNf2djLvVcZwiYNPjpttMHilb9APgp1A9xc2UDYcXRc9ls/t23ve6DU0t2ha0g12l2L5SDMdu+qwSEHhjw239ICXwgF2ehX4yZLk0tCrxCJ6DA35oB1o/UuN5IIjKs7hEjz1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zebg9kiVoNrhoj2C+ldQKI4VUCypfm/luqI2X54hb3s=;
 b=U9wc89FFBkdhTQwvFzfbv/tHS4ulKWmOuID8f7Z6cmSXYIvppMQfO/gwqTYLiIREjYrQODBTNkdfVPJ6xxB+2HshEBKRKkCWzVtQqn8MIYwvrp/vJhKVH94cmBA2NsaZ6TOVXWbyzwkTm12CXgfIaiSjpvOehoGcm+MYELU7zSA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by PAWPR02MB9685.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:41 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:41 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:20 +0100
Subject: [PATCH v2 17/22] ARM: dts: samsung: exynos3250-artik5-eval: add
 blank line before status
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-17-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1345; i=henrik@grimler.se;
 h=from:subject:message-id; bh=SF60d53jeI/NhctT8atnbYXE5iuYArD3aaogbl57uCs=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRt0K01l9NOP0OPbtT3BwOkwzvpLqP8Pdnmr
 /8A8t2FBhmJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEbQAKCRCwB25JC3Fh
 ayWHB/sGI4XErT46nL3VtHiaeU2aMn88hzLl2zzaKalbkDqjiLlJs5GcuP5RJkkkl/dFqyadO/n
 91GgryvLEw0/K3haRSXgNqka3R5e/hv2X5LzNTkwC3QiAj7crC/GNTdixVdG+fCzvXViosHh55A
 92aKc1OuwZeTcg4gpnvpyZt30gxic7Pe0JGn0jo/0fObdJXHAXxPJab3r5DrfoBHpvEwNEAgC/J
 WW9Gph2Iv1zrC6M/+UTOLenHlFmB1g8v2dHmWYSQCH2Bk4W0hKCyyskPyvZjHFB1PTsbECSMDRg
 Jp7ZJ4f5bEQdw+cK4oUL2fMTKiOlLlE8eK12yxXoDBxbX7pT
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0040.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:b::11) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|PAWPR02MB9685:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2126a581-66b1-4cff-a12c-c9c2c1a122f3
request-id: ee224ff1-c7e8-4bbe-2ef7-08df55c6e2d7
X-MS-Office365-Filtering-Correlation-Id: ee224ff1-c7e8-4bbe-2ef7-08df55c6e2d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|56012099006|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: fVBNzUsHzk7vk+9HZjR2ZL9Fbqlp2Rmw7NKKdDj0ow3Lp6aC4TIxHaovFpvBdtDCvEKBx2FTfCqNizSsNDQ3AjhtzChgtlqk8/TOVFU9N384iD5Pq5vT0+wyoFQyZhCGcxKo0IJlzSXL384MoPLcQW17jOuvj2au6LjY1dzfp9SNgjgHuvcXjGEluQSYVEL59iEJPJtdoY4hor4VmM/6AJ0b8XLNRBmT0gGPzrwnGNlKPRwCdVwYkOM84+kWbucvNjn+WuVmLq0GZX892VsP/iRS2tH7EVqIbZ8OMd/EWxsH0pd2Yd/VNbkQYjUne6fewHiw6Nop0NPPM4yjn1Oa7ob5Z5VT3t3pGLT7Rl7PGuLcQEPVCgO5Dlth+JVHvtDLBkJoJgoqUIVdhUcx/pi/4y5LEeenSV47k/Aj+pB2qjWZcaXjcPM1KLygKxYWdNIbeVzlfH2l+TfQcLQSRkJV82XHOGRwzk5V8f8MWJsWTp9JuXKnrBn09o5xYsOoMyJYTzLt7Il4I1C2Xloj0SvDUXIxKTzAZGAyz+u4spE7ZrUW1eo6HEa//sQeNeWLS4Bnb7hP8zxJvYD2BzOY+DNZy7ibgMD36mTl4GbtFLKnR10b7NIpRLJGqAx/AFNYE2dwS48ZymmcqIN5VjxzE6NVopPgeTP/8BOij2waEM21eI8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(56012099006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFNVZDVFek5jeW5NZlhSWlg3amc5ZnRCVkRRTnlJYWFVOGZDRlJWTjE1Wm1K?=
 =?utf-8?B?MU5BNGZQQlNISmVoditRVmp6UHRMeHhJZ0VLTlAxWk9aYldPMkVLeUx6bi9O?=
 =?utf-8?B?RWdlMUJUeDBoYTZVYU1HamdRY1Z1UklJeE9SYjFPbTZKQUprVGxMdzU3OElk?=
 =?utf-8?B?UFgyalc5dy94RllBVGhvVGZPKzdOdUhzRkRxY24vWHVBTlRMQTI3bWZ6WGM0?=
 =?utf-8?B?SkczYTEyL3k3V2NSYk5ZYU91Yy9pN1JMeVZXdU9iSXdTenpKdW55TDF0QTh4?=
 =?utf-8?B?bmlLNVg0clhpcWRzaFJGckNyS0xPN01BVUNEa0d3QnZHdjNVY1ZQYXlDU1Ux?=
 =?utf-8?B?eUdoczQvYzhIR1lWRmNiNkllSWFWS0ZpZzE3UFVHSk1ic0NJTzR4aEpJWUVx?=
 =?utf-8?B?RTZzZWI1a21WZ1RhSUptaTg4SlJTaWI2R3E5eG12QkFZenJKcitnSzMwemc4?=
 =?utf-8?B?ZVRHTEFEU1dUYkY4YzBVUWdQSXhGY1RMWnRkU243UGcxNFdZWUp0RHBlQkMr?=
 =?utf-8?B?Q0p0K29TeHNDOStnSUFlbFpCeHRrUmRzYVB4TGt6SlpaWDhnT20rWHZqVE5D?=
 =?utf-8?B?SjZ5a3hDMmtkYklPRW85bHFJRXNtczY5V2tYSmR3QkdPblhzMkE4dXNEVVE0?=
 =?utf-8?B?ZWVVNnlER1l1M3prbnFoQUorVTk0UE9nUGFQQVoxTVJoTlJORzRGSEIvWktx?=
 =?utf-8?B?dnJnd0NPNVJsdzVuSmFjam9ORDBIZzFvaTZRckpKZS9BRnpQeEc3RE9pQkt3?=
 =?utf-8?B?RTVPVEY2ekNLc2hwWDVTZzdaL3A4bG4rQWZaQk1ESVZSRFhxVWRYOW5Za3RU?=
 =?utf-8?B?elZWNGFVNGx0U3lDRXY2T1hGaHUvOENjaEpJK0E5QmxPNmdyVnpYUWs2d0pl?=
 =?utf-8?B?M1R0SnBkcXR0V2t0NmhtM0hUYzUzMEExVzBWVTM5VElRLy9BZkFYclhlRlh4?=
 =?utf-8?B?aklWbjJwb1FwUmpxRmFwdjMyQmd6aDVxTnJZR0QvNVhNd3I5SlVQZXJxVzFE?=
 =?utf-8?B?a3ZtSFFmSFRwa2lnVjZLUW41eVVBWlNGWDVvMkRzVmFTQWI3YVJvQjFsamlC?=
 =?utf-8?B?ejVzUFNWOTdoYkkrNHg1eUtXVGdWMkZVMmdVb29zYnJGb0ZKTjk1dC9seU81?=
 =?utf-8?B?eXdjbU9zK3Y1SGxabkJkalBGSW10UkpVUUxQV2lKeVZjVStsZCs1ckNLb2Qw?=
 =?utf-8?B?VWNoSTNiWWNCR2J1Y0pGV1FYdVgzZGc1R09uL1VSKzc3MTNISExhVkFra0lT?=
 =?utf-8?B?c3JPZlRWeUdyTHlCQWJpZ1VPTFhUeDFERVA3Ym9YMmZna2Q2bEozZ3YrZzlu?=
 =?utf-8?B?d2tvNTZ4TzlUWWxDZXVTTDI1cnllQTNabU9raUIrUERiZ0ZtdFBhT1dRUEY4?=
 =?utf-8?B?K1pNTDRkaWIwVG16SVdyVWdVT1JFdjRhQks4VGZ4R01GM0t4VWFGNlVETlA3?=
 =?utf-8?B?YmpXN25qWWJISStnTjZWWUs2OGlTVUE2MnlRS2s5dGQ2ZEozcUNsdzA2Wmt6?=
 =?utf-8?B?ZzhuWTVMSTUyaFNJWFE4MG83RDllVTVKbitHNkgrcEIrbXM0ZWI0Rk5VRzg3?=
 =?utf-8?B?ZklOS0R5NnE1eG8xU3didUJZTHEyTTVsVXhYdnplSWdEMkxtTFplNnFQdCtq?=
 =?utf-8?B?Mm9CY2wwWm5lWmx4UlRQME82TEJzTThHRjJobHM1SVFuam5uTXphblNzRk1H?=
 =?utf-8?B?QXVlbTM3bVFCcTJtWTJOaFJTTUNDNUZRcFJNY1NsR1Z2M0pFTUZLRmh2ZEti?=
 =?utf-8?B?QU5ncVZLY2lnOSthdkk5dXdkU0RMOXNVQ0tYY2dENVZQSGlBWkl4SnRYdU5G?=
 =?utf-8?B?dmFGZnpPQ1RXRmxqb25EeXNWclk5dloxMFJLQzRaV25lZllHUVV6R0xtRWFj?=
 =?utf-8?B?ZXhBeGlKUHo4Z00vYXBlUTNZSVhiNzlkeHhzc2EvR1lVSnAwdkxqSnUzUEtN?=
 =?utf-8?B?R3Y2cENPeXQycFhORWxjclFRdzB0M0hSSXpOYzluZjFabUVVZFpsbVpUOG5N?=
 =?utf-8?B?Wms5czlPRStCSktvaHcrUGI1ZHVZYWpCcVRuV1ZiZGwvYnBTSjhndlBVQVhI?=
 =?utf-8?B?QlRDQmFPOEVzOVAvbVZodm8yVHljK3A2dzJvUWUzVDNHbGt0OWc0aXV6RDh0?=
 =?utf-8?B?dnJXdERQTVFlbnRyMUtjYzJkUUhVZ0RoK2tzNjBwcGRKYmpKYVRCWjRqOEJJ?=
 =?utf-8?B?Z1JkMzhuQlUwd05kcEZGU2NqdFA4RHRxbnVabkhaMk5qbWR0Q3FHUnNBeEdJ?=
 =?utf-8?B?R1dXMkJBS0cwMldNenNJREdiODQydS8wMmlFMXl3NFpWQXB4YkowSXJ6clQx?=
 =?utf-8?B?TXJDNWpUNzc0VHEyUjhVRmVMZnRiYmJ3N1BvWTdTcGJEclpLVitEZz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee224ff1-c7e8-4bbe-2ef7-08df55c6e2d7
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:40.9723
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3Xxhph7XeRbgSGdg98wK+wPrR6lYuRyWfcknH5Cd1Hbdb9QTKS0it/+wRGb18jIJlg1Zz2j+FDhEy8RFTKagRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR02MB9685
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_233448_942631_7545435E 
X-CRM114-Status: GOOD (  10.09  )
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

The status property should be last and follow an empty line. Move and
and blank lines where applicable, to fix warnings from dt-check-style
in strict mode like:

  samsung/exynos3250-artik5-eval.dts:38: [required-blank-lines] "status" must be preceded by a blank line

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
index 38a3ffd3d78a..76b9f50ca4cd 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
@@ -35,6 +35,7 @@ &mshc_2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sd2_cmd &sd2_clk &sd2_cd &sd2_bus1 &sd2_bus4>;
 	bus-width = <4>;
+
 	status = "okay";
 };
 
@@ -43,7 +44,6 @@ &serial_2 {
 };
 
 &spi_0 {
-	status = "okay";
 	cs-gpios = <&gpx3 4 GPIO_ACTIVE_LOW>, <0>;
 
 	assigned-clocks = <&cmu CLK_MOUT_SPI0>, <&cmu CLK_DIV_SPI0>,
@@ -53,6 +53,8 @@ &spi_0 {
 				 <&cmu CLK_DIV_SPI0>,     /* for: CLK_DIV_SPI0_PRE */
 				 <&cmu CLK_DIV_SPI0_PRE>; /* for: CLK_SCLK_SPI0 */
 
+	status = "okay";
+
 	ethernet@0 {
 		compatible = "asix,ax88796c";
 		reg = <0x0>;

-- 
2.43.0


