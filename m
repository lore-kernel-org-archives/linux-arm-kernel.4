Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE43606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yUTu7ykG;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=SBkwn6wq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BuE3qP4qYWUeZI4hXMHfF3yk/vBa+pvRQWFcd3uP2QM=; b=yUTu7ykGCoi4mwKcsCBl/a06jW
	X6JZlu1ueqLRVc3sw0L3CgRQMtz3aBXKLttMDUd1NY19GlPY6x4mPyDxQIAQNfsvdHc2+suJnzQiG
	Tz2KngaG0iZBsv4Nyc6nlTBqXzqAlRXCvLxH37C4iZcfgYMf4YyLuMlqOmGrk83uRsm7A1bPGPdGo
	kR5ke8jqm4vUvB2lsmW8RW85hH2ZU+OeX38FTacwanNI2888Yo33sG9diiP5BV35zMMEUqyZ3j34a
	PcS8gQZMa4Ye3nf4hUcNkPcMtMsUa+2EMZKU/aZqLr7cuoWdi1ZzZaucD8VmnBiC93g0Y4J+mVtC9
	FgT+uh4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCEH-0000000B69w-2cK9;
	Wed, 09 Dec 2026 07:36:45 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCCN-0000000B5ck-3Xzs
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:34:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nBQjUoCVcU5Ftw3ezrx3McBJi8zZNDwmA5aK0qEjkqO2tgQ11KaF5Ju1vvzte5bgxGw4cZnYhJnAAkX270tpiHtpILRpvdoKf6RnKeT8f72b1xbDQW3rQRH1dcAIYgBRKD4JL6znBhU/pG3DvOR0Sl0xdi0/8rQ4uMDXpxK15wyN7nYqKMJRWd741X/+hYk7VFWLcr32da9WDvtOicyNZpA5R8RVN9lex/pZhLzqD+RlVS+K0s8YyRqZPzv1OG2DQ6HkmxQHUQamPJDkXchIFbmvYodpebQKW6AdFx3UZxe2WJa6yH5igBeECxs3ZA9+fp3f5nFsWxBW/An+fz3Vog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BuE3qP4qYWUeZI4hXMHfF3yk/vBa+pvRQWFcd3uP2QM=;
 b=AlePiavxNz/ICUfMsV4ZQoBxf1J+djJEhpARr3trpo+eMKaCiIIBS1f5OgV3KQAqZlfCXuAKJc1bDKBKBEtSagKcBj8pjkSc9izt93ya68uE85h2QkEjDicYLfYEL+kaiw/WX4JmZbXtIH09fE+/3VUtYPz6BEJ32WpayXOyV8DgToFeE1MeWwZGCRErKRu2BEsPcaWjSYc/Ki1R6Y4BY+gdEgp39KTxVT1xSXx5Iass4pl0Ojiw+SiNwsCUOKz+R+0AhI66XRsPQLUaZmQrvwfuE0OzFoW7+fvTkEccQtDdUOi6+D1C/gVWgJMvGLReBCs91Go37JujR2vmgxCZBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BuE3qP4qYWUeZI4hXMHfF3yk/vBa+pvRQWFcd3uP2QM=;
 b=SBkwn6wqT2qb+Ac6j8eSB05E6n2mwiU3OyGHDVMsUxlnR86jkmlElTbZGa5ql5lTdTN6H9/i608dWolG0izbZZIRVD/yy4+CeWC43U92RuMDe/auaL7jHz5Orn0/QG3ZZlopAXyyorQPyQB84U6/tr8xT+PFAFpUL9Dr9xgPgYI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by PA4PR02MB6718.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:43 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:43 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:22 +0100
Subject: [PATCH v2 19/22] ARM: dts: samsung: exynos3250-monk: align
 multiline properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-19-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=903; i=henrik@grimler.se;
 h=from:subject:message-id; bh=xwH6YmOXVKqOJiqwLxoOg8guly1cij24QnDxNIjaT7M=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRwH9FWO7ui4mDTATgao3QSnHM0lfYeVKu95
 pDzoEK8lUGJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEcAAKCRCwB25JC3Fh
 a9eACACoB9OgXhpzlOs/XVc5Lat0qA7AtrliZCS7fYTQuLi9OoVcfQ5QXGA0RDdJglLgdCajkLe
 rI2JiY+nFnuOQyd52R9HU6hrIkJZZqaVc4ubWHtHhCzoDVP1WAmO2PmfQt79cbmGWrdKQ9qu8tn
 JvVQCc3oGInXTFU9pb8ZwMDEIPT27EQAxHPtPO/nITldg/JUrzwPi8/J+MDUeoFbSFU+Id7c7Pt
 U4f5UZlgSSvif7qgSoZ4bzt1KjKIx9ov2Z21Y1H7Z0MGCQ74LjUVz/ybQX+IAi9rDnpcoaJu/dr
 5iw3bwhbhBAaOrZkQSooQ4YYrZ7RQmjiU39X/uaijF/0jBkv
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0020.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:a::15) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|PA4PR02MB6718:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9572c8af-57a1-49b7-837a-b0bb4537945b
request-id: aa250c2d-314c-4a2c-231b-08df55c6e463
X-MS-Office365-Filtering-Correlation-Id: aa250c2d-314c-4a2c-231b-08df55c6e463
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|56012099006|18002099003|3023799007|22082099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: N96zBtHjOWepRBYjZ7QyU2TpNC8ZpYZcBNckVlfDKCigXrSgP50KD+2meNy6+qTYLMu4t4UeoUsg65jyist2y264RxFIyiLN0UcAy5V0ckh3H4NUo2dbBmWbAX8DnH6GIUklu+GJBWBZm+ajeeLsHC4Ii74nXrKeNHh7+YilVVUYjIoC1TwtX62UEm+p+Z35vU/77cAtSvSuIOzD5ZNu2GlwM0ldG2hGhe8FhQLfz8H254pavtu2iaRMglYCPBgBTjvEB4fiVmkn349mTOJ1+8bWvtYEij7cjaiTlr2UmS2lqTKwuM3q7pNt12bBU7xBXw0xFWvrY/isU+C3PmzfSNMFcIDFlNdFAeYe8Shrj873AOstKbm5cDP8gNGhb1VDG1zRGmrECm+gSlB4ICQcfCZVs5Vq5x7/kBAGzRSB34WbLybBvQwtKLeNPxnpxqH9UxfRWWfM9bb5ScqoVK9pGCBKu1kkzAEFOVbmaTB96jqteQc5OFPMIhBugCF8PzWJzMUrbQYKo6zsCbdtUoTLYs3ydqcpHw4jAPSM7uzhDKUeFqax/hqr6+ErxNS3TBN3/c4eK6vvJYz/dIA+9VHEYE+Xeft2Byj9abtG+mWfFEF15Ri+cefTO9B/DJfYzyCJqDQhY1TwlpIH3vTfJPmKBXR9EUSzejHRlydMESDIwfc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(56012099006)(18002099003)(3023799007)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QWllYi9pUEZWci9JRnAzY21sU0VzNUpRZ29kL0lqUEpTVlQ1eDhYc1RZK1dK?=
 =?utf-8?B?RWlpNVRaY0laVVBPUE5oWEZwcVhma2tFQTI5cFFBMW5MdkNmUm1yUTdxYUJK?=
 =?utf-8?B?UEh1alhkczFxNmxBczIwUTRBbjE5SGVxT05CV0FqclVSM0Zpa2dDcEFxZ2xQ?=
 =?utf-8?B?aDBEODltMno0bHVkMGdYcFFjOEl6dkVHZGp3bDdQVzhLdnNZWHlFM0wvWjFt?=
 =?utf-8?B?OVhTa3NwemFDVnpQRDl4Nk04QVp6dmlNOFNNcllISDg2S3NrVU53b1h3dHFV?=
 =?utf-8?B?TWJYc05rM21HRjNTUkMyaGhIOFVGdGFxa3c1cUhvUWIwNlFIUWZzWW9UZUlw?=
 =?utf-8?B?NGhvTjR2Qnpjc1Z2SFdCSFAzVjFPazFueENXYm9PYWRKdGpML1FqWkdKMmdi?=
 =?utf-8?B?eTBXTmNTQXBXMElybGllOGxNOTNvUWxVbmFIZ3prQWxsV1NoK04yVTI2NHVG?=
 =?utf-8?B?cDN2L2xkNHpSUFhBYmIwQUxOKzcxM3k5MVIzQ3dGcjAzRmJsTEk2NW5YeXlX?=
 =?utf-8?B?YzdkWGpZOExSekxjL2d6QStQM0g0WmVyeDgySk1wMGdNYktLSnNWS2xUUnNZ?=
 =?utf-8?B?cHNQbFpQTHhRbW9xMVNvdE9aMHJRcDRTU1ZNZ0wrS1RvdVExSlF6Znh4VDhC?=
 =?utf-8?B?T29DUTIxcFlhcmJtN1o0T1p0bWh5QWFWNmhoZlBxdkFVWTJrelpYclk4aDRR?=
 =?utf-8?B?cjVqZlR5K2RpNFBlOENJUERIelVDby85U2JvazlERnREOWJrKzVzbGhrdHFF?=
 =?utf-8?B?cUtOTWF4b1d2YVI4Z2ZKMm1vbXdwSFk1VjJhZ1VEdlUxYmZZcU5zYjU2aHk1?=
 =?utf-8?B?eVQwL3p3S0IwVGRTSHRFaUkyUDEvOThwK1hPOG01SlFNb210eVhBeWdWSWFS?=
 =?utf-8?B?OUZ0MGVWYnRQbGxJdUozRHRVY1Qvb1g2NXZ3SGJWajdneGh2NTd2eE9hYmJZ?=
 =?utf-8?B?WDJQYk5RMjJZalZhdmtQcDN6c2xjdTVWMlRQeXkzQVAxMmsrTUhLSG52dEM2?=
 =?utf-8?B?SFVrRWtadEtLa0ZleXNzNGZXbEMxeDJJT3hFQVFrMHJHaTBDbHNlWFlSeVFQ?=
 =?utf-8?B?VHFtMWJsck1iU0huY0RDL1BMMnlIcW5oOEZpSENkZ1h3djh0UGk0OUNhbHhF?=
 =?utf-8?B?STBGMjVuM1VDYzV0SWFGaDZzemVSak9YckZOT2VnNkhNc05PQ0xrbHFJOXh3?=
 =?utf-8?B?akRzQkRMMEdOMHJLSzRxN3lEbjRLcnBYeHY0Yy9oNE1FRXdmaSs4MkhLWU5U?=
 =?utf-8?B?NzdoRm9yQm5CMFF5VHpNYjhZdjJwWll3eGpXeG0wYU9aaE5WVnhWajh6SXdn?=
 =?utf-8?B?d1B4Z3k2R1hlSVdGaVZ6QWJTZTlSQkpwKzJzN1FmVmN1TDROM1I1cC9mZ2JN?=
 =?utf-8?B?YkJKTUpwdGtVd3Q1b1d6dHdPcERoWVl0bmhUTUkxc0lFT2NHNlRjTklMRWJJ?=
 =?utf-8?B?a0hMdld6OFRTSmd1d0tFZ3Aza3h0MDEwV3ZxYXdMMG5xSW1WSVlVUWZaTTRt?=
 =?utf-8?B?eVYvM3RFUFNEOVkyWFFjcm1WS05ld1RWSk4wb1liL3RzeStBOGVlajFQOFRk?=
 =?utf-8?B?eWl1VFd4MU03dklvbWxPRVJaRUtOOFdyTW11dFpBU3Zwazg2Y2xNT0VEcVdE?=
 =?utf-8?B?eUY4RDI4Yk5ieFpHQWxEU3luQUNlSU9yVGs0NHVkMmw1NmxPOCs2TldtQmhn?=
 =?utf-8?B?VzRJZzh0MlZTUlZWZnJCeG50d3QzZ3FNK0o5RGNnakJGblRqRjdLMXNzUmdF?=
 =?utf-8?B?b01qbzN0U1ZVdTMzd2RPdGdCa3l4ZUJTUTNsbkZyUk0rclY5VlliQUhhRXYz?=
 =?utf-8?B?M0NGMUg0MFdMMTNXUXdnMkhyVDRvejVqSDlIQVp4WVNaTWR5K3VsME5CQXZz?=
 =?utf-8?B?M1VIbXBRYXBXK0ZIVEd6UUc1OTVvY2ZPVDF4M2lrNjFnYmFFWUNGMEliL2tK?=
 =?utf-8?B?ODAyLzdPeXlyR0haVTR4aG9OWDFncGVpcGZLSHE5U0NxQU1iN29ETVBLbTls?=
 =?utf-8?B?L0oxZTFEUEQwc3pPek0vS2ZHTkx0REdxd0ZPODdKNDVWaTNaaDNya0crY0pv?=
 =?utf-8?B?bzZrVDNVWkZrUENnRENkL2tGdkV6U3V2RWFRN21JYmZuRXpGMlUzSFZyL2J4?=
 =?utf-8?B?aUIwZFo0UU1zTnBxZTkxWXgwOG41YXZadlppNE5pSHVOM3EwSTA2bGtwZzZt?=
 =?utf-8?B?b0xCQ0l2RDdmWmdGU0RMRWRtMG4rY3RPSHhSMUVHL3hvQWNhK1JzYUwvQlNW?=
 =?utf-8?B?c29XUXVUNkxwcHFBRlZnZDgzekFYWE1aall2WkljQ3oxQXN4OHg2UUJRSmYy?=
 =?utf-8?B?U3NaVDJGeEJiUVAzbWwyWmVuRm9qVTdPRnJQd01SMWZ2OGp6TGxJdz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa250c2d-314c-4a2c-231b-08df55c6e463
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:43.5951
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5pCLuzz6uItAPBmmh46wZp0M+0NjsTQtP5CC6i+7AVrgr3OSLei7NQLolAI0Bw56oaQdc9WUNqxGzNMgA0OOuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR02MB6718
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_233447_916809_5AABA632 
X-CRM114-Status: UNSURE (   8.89  )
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

Multiline properties should be aligned to the first " or <. Fixes
warnings from dt-check-style in strict mode like:

  samsung/exynos3250-monk.dts:210: [continuation-alignment] continuation should align to column 46 (to < or ")

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-monk.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-monk.dts b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
index d59ed46614bd..8367e7a8e042 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-monk.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
@@ -207,7 +207,7 @@ s2mps14_osc: clocks {
 			compatible = "samsung,s2mps14-clk";
 			#clock-cells = <1>;
 			clock-output-names = "s2mps14_ap", "unused",
-				"s2mps14_bt";
+					     "s2mps14_bt";
 		};
 
 		regulators {

-- 
2.43.0


