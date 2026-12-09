Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2020860A3820
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XimSUlqc;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=jsdxuXnU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jt4/6/K8iKbjs6r3Sbo1vZP/vsBL/mZB6iwwo7j1HYs=; b=XimSUlqc6DN7n8oQzt5nH1wFyT
	SxGY8ZGSpgIyCyTivo0fuEbpIiYHG+qBnfA7uuq6jLYb+iW+/lH4eHGAaVw/qNuAnaYvGui0OcG83
	XPDfLmQZr7DZZxJx2uqlxrQ43UTdWAmhRVaePMmDJdmG84QWkRUDT3MHO+rVYSZzNgQaagUjwGZEo
	liJBlzlvgQKQLqK1d4/VHIZiG7rMW1NK9NQIf8eWsoqAhEz3MEoRCEHaYYTbLX1aAnfSma7qbyRcG
	R/GRws6vwy2z9fsLZwNPxwasyKRjbAOwWr67VXYylFUR/QobVyzXEhjjWpz19WoTXO4P5QrjmzOuv
	i7GBZbjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCC5-0000000B5S3-16Bx;
	Wed, 09 Dec 2026 07:34:29 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCC2-0000000B5QE-08Pj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:34:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C2BItD4d4SY15feh9CfYKYF/V0uaWwVtYkwyqkJb5leSGX0cOcinzonCFMbW4o2X3W/4ar1ka8I8JiikzamoXHwPHMxr4LCOszNWjFcKnV7+4pLq6MPTcRZLHTGoxB3/dKzTJO4WoSpI/2uYYB++RJmGTdgg2F3tf7nVKLTpB4wfFUCppA77eJmS32N+iJV+HgkHvz2RhJvJkI/zxH6SzfnZ4mMjrkDPtwYPZ2C4n55jHE9tpMd8hFjMxiWAZRRVory7H+RNZxPItRFxEsIxLodt9qL+rrE54F9RVjmICEzcdyQCTGP0Wdu/8TVShw8CfK4iVN13dMuiXnMbWiYlUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jt4/6/K8iKbjs6r3Sbo1vZP/vsBL/mZB6iwwo7j1HYs=;
 b=e15gngcaVdI132XaLxoRJ+tXgtHu4oGp0JpeooHIIi5u/GpQCdia+GuhETwF4uDWNikDk47L+hUwNGQR3Ax5CD7UnF4kKNq8CPP4joPATFgM63hfaeJJkWaaSH0/e5dYhTEWzimkGyv4LDHdwny2Rge+fvW+zS5OF5ua3uIl2QGAXuBuEDx3kopSmc27/wTkGr8efTM370CU7e6KDYG5OP6p1XDpkpdP1OhPTQFx3HsdA4CRKl2y4JhsqvKOypJviUWTO8aMHRPs237GWkZ0/9/eeqcY0BLumrUJeK4JxWg+eO4rU9oISQMgsThM9H6cVdSnpsjgHnA7VSmIBRJfGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jt4/6/K8iKbjs6r3Sbo1vZP/vsBL/mZB6iwwo7j1HYs=;
 b=jsdxuXnUY8J8WaDkgl/abPuVuBiz1RjUXRwsL/uhMwpBV5coFH+Z96zY/YdXI8fl5xWz4teG8RriaEOKZixkhYmDXXtcmfHWU8grzc/yyACF1ZcB7mMmqknmA9WEhquaW/6ykgxIlXwQN2PtBlE9oCvFyhc1ihnWO6RtwkxPXko=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DB9PR02MB6844.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:21 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:20 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:05 +0100
Subject: [PATCH v2 02/22] ARM: dts: samsung: exynos3250: fix alignment of
 multiline properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-2-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1006; i=henrik@grimler.se;
 h=from:subject:message-id; bh=xzZm/Y1wAqeJhT+RyP4Ra+e543QrU6arsPGI7AaJxoU=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRRdqV47tlYx1LgF4vadye0EM3np+DB7Vipw
 QcxwJVOl0GJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEUQAKCRCwB25JC3Fh
 a/m7B/9g12MnNaazRjaIjZbMN7LW3jVuXAhm9Vl9sRnAZY0DDpWSoLc336owVpdouSkjCCkTvDk
 gkUxEA8ZUL+vy1fReuPBLwmVv4+iQ/o6ww1mMVmm/b3tEdREqYVGaKinqlq2wSDMWHZ1J0C0BDK
 cRbQ2+13FEO16rjADm55M6V3tNJNSs1FA8MI8+ZJGfOGxUG76GWeH0XUEtFNKRTJceMsletQqi8
 3UkcFLc+uzysUJZryI5ZB6hjhcH9AzQVpbKOHhIoXU4kKpKzvpXlakC046INaLoOxZrl+pAeO39
 ltUZKUO0s19t29sS6tZuxVLzF8bIepDeQLdWyozaYmyB4hqq
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0053.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:b::32) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DB9PR02MB6844:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9b3fa5d1-e934-4a35-b874-db11d6c07400
request-id: 082f073b-ad99-4363-ea2b-08df55c6d6ca
X-MS-Office365-Filtering-Correlation-Id: 082f073b-ad99-4363-ea2b-08df55c6d6ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|10067099003|261102123227099003|56012099006|261021123027099003|261021121427099003|261009223027099003|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: CXfUB6/NJipUDoqiuT1tNVAmr7jDuSAQF2ibT5FmP1IdBviGUhp933OTrBA0o7Z5t0iqW3DBiWoovebijwk7gEhNmv/eo9cbf2HoapClne36R7INffcyQLQoA6nSpLlEN5p7lTItKgCdYAvC5l9WiyAEb3wyBsdqGUEsJoxeIcgaeTOeZI8GfSD67AWJjhAX+r0g/gs8gNLkgok2Cgl5p4P1HXxavFpt6wSwV2LaSXmPjOf2tnXp4nKW+UDWjjE5+Jg629sn4Qo1Yul9gkZkH8+Pb8yXk8pHjGtkB6zuKfQfjzgAgyJeQ6lXOSEENy4ybQM5lQi2gNkzo6ZSz2E7z7MvFwq++LCnVekuJ1yNfP1l21Zp1+o2iNQmPSrKeCsTTU3fAVxQF4YyWDfpfDZP/GCQbeCTb310B5IVqGx+ynA9j9vSmQBFOo7fE01b0ujF074vmynPKhydlW9psc64+LM3lYhMNbomfjIZf3QdHRoavyFU6mZ6SHxX8en/OJUWWZ0prHwqHNVozN+gIj7+7s8BygHJA+84JLN/ML+/V7YDmhvj0dhkmBlyrBAGR36xUzxv8Ts4PsLPWMDl6yjzcEpnhItjkXVwnTrVRP1OV6dtMcU89y9Q5uWgO0YOd7UrcukwR7Kl7UVAa1B5nHFQyEt8gZfZLGGXOFxFa2GSVJ8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bSt2eHpEYU1BMzNSRUpOaFNEbmd2b3I3Mk5GdE8wUHcwcGhiMGtRbnFTN0Vx?=
 =?utf-8?B?UWUzcTRBb2pSUWVubkhFSllpbTNTWWN0YTNDYkhZRzAxWHRWOTRLOGo4SUpT?=
 =?utf-8?B?ODhtNTNlTXpnOVExSXlsZWRkMHRKR3gva2h6MDVvR1NJS1hLWFV2MGpLWTZo?=
 =?utf-8?B?TldtVDJLMjYzQ2JqOXd1ZU1IdUdUb1BnZEljMmY2a0lCVk5RT21WeVgvellD?=
 =?utf-8?B?RzRSUDVyb2loam5lSlVjSUE4TkpkVVZrQ0EvUDZhUk9CTVpzU3pYMXEvVDdL?=
 =?utf-8?B?WW1qb3RobURKK0hVdUE4UXpPbzNUc1lKeGhRY3k1RnpueUFmU2RoeWRzOW5L?=
 =?utf-8?B?U0VFb292ZTMwblFjWFExbjljT2VOdzF2M1ArRVVBVW1MUmhiWnVXUG1LY2tD?=
 =?utf-8?B?MVA5Qk5mR3piQmVQYXdxd1IyZllMYmpaSTR0eEpEa0twWkJ3Y3VaY3JZVkVk?=
 =?utf-8?B?Mk9qTFVYMEprbllsdkJaaWhkOEFNaTR2TnZJUTZHTGRjTHU0L2J6ckIxdlZy?=
 =?utf-8?B?TXcydTF3TjA5bHRRVVVkZWlmVlM4SWdDUytheHRpWXNKTTN2M04yQnVmV1F6?=
 =?utf-8?B?MDdjK2xXMWh0b1h1L0dYRzgwNWVNRGgxYitDR3hwQTJPRmh3YnB5eXhFbDdW?=
 =?utf-8?B?MGR5RE15RG5mL2JBT1FwcSt6VWNuU2NuTXhyMzhJMysrOVJOaGdDOElmRVNE?=
 =?utf-8?B?VVBPQVFJa1NXTlJITVY2bXc2c3U4L2NjcFFQN256VGVYUmpJRHJ4L0oxM0ps?=
 =?utf-8?B?d2JSaVVUTTlMRVo5L3JIMVRzYlRLK2N0dzcvU25lRkxPVTBUekFHLzJXMjBW?=
 =?utf-8?B?M1dQVWJOVVMrM091Tm56TWN1RVlDR0pYcWkveGNwNUhoeGtlNW5zK05rZ1VP?=
 =?utf-8?B?bFJQeFRuZXJlN1BEWHgwL2Q3Y0t1N2paLzAzdGZkRjF3MlcrL3p1VnFDK21J?=
 =?utf-8?B?bEZtTkV2RXkxUE16M2tidTgyZzNmQW1DUDJXeTRxckxxYlpFQW5QbVZlaUpX?=
 =?utf-8?B?N0grWGNLSGJDb21saTBNZERXYjlLalRHVm82WkswU1dyYmExaWZCT0dLK0Yz?=
 =?utf-8?B?eWd4N3MxRURTN0pVZ2xLeGRLWE1INmh6NXhhS2pTeVI3QlN6UFg1Y0VBemVY?=
 =?utf-8?B?cnZxbEZuZXNvZmplVFAzbHZRWUsxWVRBL2dYaURGZGQvWjBQR3NyVHlwbmJ2?=
 =?utf-8?B?MjFUZngyZGYvbDgxeHh3QWh0aXFzcUd3aEN5ZGtSSDdGWDJzY3NyTmN2Vk9W?=
 =?utf-8?B?KzBTbFNWd1FjQ0g1b1FFSTJGRWFDcDBreHRNWWEzWjUwRWhSM2VMenBoZ3Nh?=
 =?utf-8?B?aElua1UvaUk3Wld0dGtNenh0U2lvSGV5R2h6NFljelV0ZEV2SFlqcE9CNm5x?=
 =?utf-8?B?K1QxaHhXSDdVemxJV1VOWmlyZHJCV01zOHQ5ZXlBNWZ3OG96L2dGY1hxUWdj?=
 =?utf-8?B?eDRlSFlOSCsvc044SlNJdFhwektLQnBxWlBlbkNpUHdWWWFjbklMa0dTSzJY?=
 =?utf-8?B?bkJSSEdVNDFXcWhtUWI3OXc2SHRFaG1HRmxXUGVhZmZJMnVDalJPc2k0L0lE?=
 =?utf-8?B?c0hGbWhEUWFSMGxMR2RyeGtPc09ZUGg4KzVOZlFjNXNPeG53dGNJTWNBQ2xu?=
 =?utf-8?B?OEVnL0NuQm14a2xPcUpzNUsycis0NVNIU3k0YWtyNFNGOGFRd1hnZkswRWhn?=
 =?utf-8?B?VTN4STJSRXRZblFmRnM2clU3R01jamNxQVpIWjhTdjNOZXlpYXhUNXYvbmtL?=
 =?utf-8?B?NllQR2JzUU1ONm9JVDUzVGdybExnUjdCc1RENUlEQVhUM3B6M0pWeFRtYjJx?=
 =?utf-8?B?dU83ZlVsbnJ3OWFrbjczaVV4akVsb0FZdk9KS21tWnhWMkJaN3NTNjBMU2ps?=
 =?utf-8?B?emVyUTE0S1NxZXVYTmYyYmJaRHM5cXdCSHFsS0Y4Ui85SUZnT2t3Z25NRWE1?=
 =?utf-8?B?U251WVhodHpZWDdFc1dwUDhNMjV3YVRUUCtCUm53RzVMQ3FvZ08rQTZlWDYx?=
 =?utf-8?B?TkExWlZPWGd0UXJHa09DUm5KK3hJdHNFejNiRE43dzlKWW1SS2diZUFseUxQ?=
 =?utf-8?B?M1RKbnU5Z0VCb3pwdnZQeERNZm9jd0hEaEIxREQ1aXRoekU2aFM2SmpIbEYz?=
 =?utf-8?B?V3BkcEt5VjlDdi9PbGR6MFlhZ2xTQ1JEREc5bTVIYldTdUZUdkJtNSthS3g4?=
 =?utf-8?B?a0pyRUJDdEpNNXR0RTNQTGFDWlMyTElBSU91cU9KSWE3ZW8wM1kvMkpEaVRS?=
 =?utf-8?B?L0tqYWVjdzFTWFd2c1pEcGc3ZFF6cjV4TTd4bVhOQ2hRTFdHb00xNE9zREUz?=
 =?utf-8?B?NVpIOWJTZGUzOW5rODYyV21sT2pvZFFHcWRuL1AwS0s1cG9JOExSQT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 082f073b-ad99-4363-ea2b-08df55c6d6ca
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:20.8833
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cI+dapsfB+4SuoR/WVnKzkh2frdA7Qb3NrCImjloTHU/m7FoIEMsW3Q2E09kdzsg3zuqKCQQu8HSHdAiTpBbLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR02MB6844
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_233426_079161_9C8091DA 
X-CRM114-Status: UNSURE (   9.00  )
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

Properties that span multiple lines should be aligned with " or
<. Update the nodes where applicable.

Fixes dt-check-style from continuation-lines warnings like:

  samsung/exynos3250.dtsi:472: [continuation-alignment] continuation should align to column 39 (to the value under <)

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250.dtsi b/arch/arm/boot/dts/samsung/exynos3250.dtsi
index 93ed532133a8..86a229c2d14e 100644
--- a/arch/arm/boot/dts/samsung/exynos3250.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250.dtsi
@@ -470,7 +470,7 @@ gic: interrupt-controller@10481000 {
 			      <0x10484000 0x2000>,
 			      <0x10486000 0x2000>;
 			interrupts = <GIC_PPI 9
-					(GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
+				      (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
 		};
 
 		timer@10050000 {

-- 
2.43.0


