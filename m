Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7D8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RW3dTuo6;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=kp/2yA8M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	References:Subject:Cc:To:From:Message-Id:Date:Content-Type:
	Content-Transfer-Encoding:Reply-To:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5m+YfsAI6auuqX1qIL3+SeqAavmXLVXPL+qKc2M3Y5g=; b=RW3dTuo6ZI5Ui1qshlCbcmwrM2
	fhi+5BTIYX5Yfm/VAGmdhytzEQWJjfK4Ab87KYY/jlAhskjPLIstgmpNl7iRI98e+5pL3/xodzuAA
	+zIAMdNbO7J4VyD3Aksrb1hZSIX1d2m8rAB4wfPZVJNLtfPruJXW8MlneionoVjuU+SDi2Ml2sWUx
	q3uu4GnLBIHj40KnlWy4qlFhwLmhSWD7wFI5UoOK9frt/fGZUnbP2IHpJuTJaw9hHoYrZPKX7EOnL
	xLlc88A8aaAL6W9bWRrUBk2ydzcDkVDdEcluwY3l+sSLdUE+AEBq3FkW2oMurdtBeCSOIKrmDpPEj
	YiNbvc3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgC7-0000000FmMh-4803;
	Thu, 10 Dec 2026 15:36:31 +0000
Received: from mail-ukwestazon11022073.outbound.protection.outlook.com ([52.101.101.73] helo=CWXP265CU010.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgC5-0000000FmM3-0IaE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:36:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f9ALaeRpcDuCdGEl4I6jOM15n+27JKF9BrPz4EsLCmJE0cmi+2n3wBIw/Wapc9v8ooZgQQAKhUF5+1TjJIBqdcvOdjtDZU/LKSHWUeNvvPJBsCMC6NY3SwaEbWuIMdp0TbSdmF7YAj0fIUJ5+Bgyr5/WQHS/4DtlzqSmjV6QpTISVtJMRTQgsnA9vorMj6z/QSrLlGxu77WCKEWJH+igaCTSyGLfaRAzS3eNPJ8Zpw9cQybarMu9RESgZ1Wd+rPPE0xCZK6K3OieNQSyz6eQAt/+x0ENJTDOcsxmGoN79JbHMXboaru/FAmyvLXmcC0alBPiGVTCObcafoTfWwVkZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5m+YfsAI6auuqX1qIL3+SeqAavmXLVXPL+qKc2M3Y5g=;
 b=R6VHcYIP0apwcbOw0Wv/9MD1M/A7nrdISCEPuimqwsgqbEuSxlVPSdB+o3zn6nn7UqAqr0THTENOLa69XUwUgNVEUf1vWY+zSFkwEYsIx50MPc4efup/Vl5WJIF6MNX28I6r8zMugkFG0kAR1dK2wQJJvJaaqjVf8IkrHT0r/HsxP271jnrVsCX28j+BCXtL60oSPQUmex7M6lNzgxhGPysmQxkBrOdxGPSC9sArHOgZV0SRcZYVq24EkqHYAnVZyipGE7f19Pf1/Bh0EO5ORXkdtsyFF6GQJRP2T9aA4Itod+FP96wk9WGeUHgIrBcwn1mN5YY4x8LS4tkmDNhMkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5m+YfsAI6auuqX1qIL3+SeqAavmXLVXPL+qKc2M3Y5g=;
 b=kp/2yA8MnaN62KpqcQ3Br0Z39x+RuThvVPM2lALS0+xGhTBLl+3foCsAS0rayZREexp/HReTaqv4QZ1ybLevI5Big9l2DiuLNlz+TNo5sI1Hqqiz8+vx0KX2ax10OXeicljPoW0qOGnEhfd8CAu/mKA4pgexdAkmRfl4kcHbYm0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB9230.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:276::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 15:36:23 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 15:36:23 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:36:22 +0000
Message-Id: <DNH5WPV90Z37.2PSEPB4TYKH2A@garyguo.net>
From: "Gary Guo" <gary@garyguo.net>
To: "Arnd Bergmann" <arnd@arndb.de>, "FUJITA Tomonori" <tomo@flapping.org>,
 "Miguel Ojeda" <ojeda@kernel.org>
Cc: "Andreas Hindborg" <a.hindborg@kernel.org>, <acourbot@nvidia.com>,
 "Alice Ryhl" <aliceryhl@google.com>, "Ard Biesheuvel" <ardb@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Boqun Feng"
 <boqun@kernel.org>, "Christian Schrefl" <chrisi.schrefl@gmail.com>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Gary Guo" <gary@garyguo.net>, "Rudraksha
 Gupta" <guptarud@gmail.com>, <linux-arm-kernel@lists.infradead.org>,
 "Russell King" <linux@armlinux.org.uk>, "Benno Lossin" <lossin@kernel.org>,
 "Tamir Duberstein" <tamird@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 <rust-for-linux@vger.kernel.org>, "FUJITA Tomonori"
 <fujita.tomonori@gmail.com>
Subject: Re: [PATCH v1] rust: core_builtins: Implement __aeabi_uldivmod()
 for arm
X-Mailer: aerc 0.22.0
References: <20261210115726.68522-1-tomo@flapping.org>
 <d43072cb-f9ef-4960-a351-cee7fabcdbf3@app.fastmail.com>
In-Reply-To: <d43072cb-f9ef-4960-a351-cee7fabcdbf3@app.fastmail.com>
X-ClientProxiedBy: LO4P265CA0176.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:312::16) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB9230:EE_
X-MS-Office365-Filtering-Correlation-Id: aec18cf7-958d-4f0a-81a7-08df56d358c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|10070799003|366016|23010399003|376014|7416014|1800799024|4143699003|261009223027099003|6133799003|22082099003|18002099003|261021121427099003|261028144727099003|56012099006|261102123227099003|261021135927099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: /JUonDdmWuo0EDdiErt+5JBN+RSKeTkm/iwkmSlFfnPitUEWGz61sJhbptNDMBBHjZ1OlV9XcVOGsvx1SdFtu9C/SYhDhTRmo1t3lLEmtDRftapxe/B0mUI2awdcB0kGBJIDuRN8AxTKppwsu01Ms42eploWRCrlXJXDvLBnceJhng3AgWLknX2UTOPAIDO4rkGV3O4y8JqXgJjYd4AHOcMKtiRRrPbMb3c8MWGefSJknUrOyq4C+Uf/2Q/J8jjrqpyW7Sm7PmnkWwuKwqXpCFZ67ubIJRpvy5OJgA9z+qt3H5S2sJtFGUMKtqYAd3VRw1SzsZWCnl+EHel0HfAoGnWhB0/qMCGi0rOxHBpislCw3VbyQWJXqNeAIXiriUIIOx99sRsJW7/tko9NTd1V9PDc8zOwTm7Qko1xpAL2YK85M3qqgCfFc8HDkgAS3NwaVzTqgE3vhIM0YRzSaOpd8X8Gsccyb1j3N1Vw7L9pg/Qw1CzCiBPiQAEiglpoiuwz8j8SHzLljLERMl8hV6iK//3v/pFcufN4YH4aBecUNWB0SEVjmr8QT4MrWfGqtwM7u99Z0H72OOAe8iUxWLYHet2HERp+gQv7vXwa5Z/hBV6ykfqiANAfsdcxK0xKyv7uiAGun05ZynyEP7AN13EAMCLjWSklRnIMhGfe5w2h5ts=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(376014)(7416014)(1800799024)(4143699003)(261009223027099003)(6133799003)(22082099003)(18002099003)(261021121427099003)(261028144727099003)(56012099006)(261102123227099003)(261021135927099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M3U1VFZDRmdWbVd3ajFjbE9IZHM5Wmp0aDd3TkUwSUFGUlRORGY0YjkySnV3?=
 =?utf-8?B?SEdocXFuaTkxVTFMQ0dJNVZhZEZFUEVwQWJOajRMMS9oemVaUXRSNXBXeXVa?=
 =?utf-8?B?N3UxTVQzUjZUVDgxeHdIc2xaUmJxUGpYcFZzQ2hJdGVJeFkxMDBsbEx0cjNG?=
 =?utf-8?B?M0pFanNjN3lVcWRpcnVNNHNva0o4cWxveW5LbnkrYzFLYVZuTnN4TmNzWXYy?=
 =?utf-8?B?OWRZdUJ0MHhXOStqYVluUmF0c1A1YWhMVkRjcytDMmJoYlZYZnRkYW5Cd3Nw?=
 =?utf-8?B?b1FOVlovWmxac0kxSmRaa25sM252Q0xkZVV1QU9rT2tMeExLSDB1YXpkSlNC?=
 =?utf-8?B?dVIwYk1YZ0wyUjQ0VGpjc2hMR0FZMDRndHJwK3Jad3BGQ0g3UlBHOXJGWmVV?=
 =?utf-8?B?N2ZlczJBTTlLcnJON3BwWWYyck5CakQxcm9UWDFUYS9QdTEwQVlzZjRFSEZP?=
 =?utf-8?B?UERWQXNCcVorVEUvajZCMll1VWNTWVRDcmxjb0Z6MVNQYzZGWmRzdm14bmdO?=
 =?utf-8?B?dDcvZXRySDgrck16ditJUkRMT3pQU2ZTT25GdkdWNk1NM1EzdHEzQ2xjNy9G?=
 =?utf-8?B?S3EwNHBsQWo5U3lMdkJlMjE5WXVJRnk2WmZ3emxFQlRyOGR3N2xCQkZNNUwy?=
 =?utf-8?B?MXdMaGtNMGEwbTd6MkwxOWF1T1BpeElYQmR1V014VUltcjFqN3VuRkdQdzZG?=
 =?utf-8?B?U3hhZGN5dmhzQW1GZVRVemNnQnpnRWY0aTZEc2xGTGVSWFFMcWtoRmlRYzdH?=
 =?utf-8?B?ZDBWUHRFYmJrZCtKaUJ5ZVdXRUdyd0tEN3pMaVZtaUxOYzdQZWRzSUdYZFBq?=
 =?utf-8?B?NS9FWmgveHJKcmRwY3NwMVpXcHI4VUwyY3RXUmt5OFBDMW4vZnJncVNKVUNE?=
 =?utf-8?B?SnVRdVpqYndiR2wvZDJNSTRGMjZZalo2R2RSNThOMStYQzFXUWJYQjBJWXNt?=
 =?utf-8?B?Tmc0eG14MmVRK1NIbjdLalBGMWZJdjJLRGk2clB3WWVFM2xLL3BNc2lMUkRR?=
 =?utf-8?B?SURTMnFJTGpqT29BbXN3QWVOUUhHMDI0RDhGS1JXb1AzWkNuTFVBV20rcUg5?=
 =?utf-8?B?RTkvTzZ5TUdBalNFdG43QkhQbkFRZUZFaHlkQVhTT25weklNWFVkRHRBUG5h?=
 =?utf-8?B?Z0JWWUFSc21RZWpNYWV1RmpLbFdSNFlZUzZYdWZ1amhuYURrM0E2Q2R2dGhG?=
 =?utf-8?B?MHNuU3VCbnFPRURaR1RlTkFkQWNvaFNYZUNHN3EzdkF3TmErVHo1bkptMXE0?=
 =?utf-8?B?aXN1S29vdHF1TWY3R0NOenJBd1gvUHYxZDNBcjZuQzR6b2N4MmpqZzJDNmJ1?=
 =?utf-8?B?YVA0VjRja2tKb0NuV0RDM205ZDh4S0h0N0cwOVhTYXdNOTNtWFA4OU9ZY1N6?=
 =?utf-8?B?bzFWdkx1MUxzMzZqZnM2S3ZkaVc0VEpVaW91YUdSSnFSZ0srNFU1T0hWT0Nn?=
 =?utf-8?B?TjhtL2pLRC90TEl3cXJWS2xrSW5COXA5dlNDYmpTaGJxUlJzT2o3ZS9jbFBO?=
 =?utf-8?B?RlpNTlBCV3o2RmpYZDJxZStobTh3MmxRQmxueVB2OTdrL2NvT1ZTZ2o1UnNx?=
 =?utf-8?B?NVB1d2xBb0xURmVoRHhhVytCQXJSUzl3bTlYaHlHUzlNQitqWmhON29aWG1x?=
 =?utf-8?B?RGZUbFg1ZllrUElQeE9KT25pUjhLV2ZPcHYzdldyOTh5M3lEM0hjdjFRNUx3?=
 =?utf-8?B?WDJFcDBuT2s2ak9CaHRLSG5DQk5ZL2FvcHRGVEltTzV3c0ZpRmdmUE5hbVVz?=
 =?utf-8?B?YVg4ZVpEKzd5U1VYS3IvRURJanhKNjRWeXNMOGgyby9TN2RMN1d1a0IzTERL?=
 =?utf-8?B?MDY2Q2lkNy9TRlNpNTU5eHZ2cEplSEplN3lZTDlWeGJIMkVYTXFpajllbHYw?=
 =?utf-8?B?azBYVHpDczZ6SXlBZWR2T1A2RFM5NzNtK2ZuK3k4aERvWDkya3dRVFd0SGFW?=
 =?utf-8?B?MDhvcWFiUWFmM0JjdVdrMnNtWUxwZmZtU280Q3lRNzB2T1hHaGJBMjhhRXM5?=
 =?utf-8?B?elg4Z2RXRTNMZUJzNU5qdnJlYXdvYWVoQ3REWkoxU3grc2U5QzMxL3J6ZUFX?=
 =?utf-8?B?MjZOSGs5SWJhVzVkc3JzaldSU3JOTDh0QzJ3ZXRWdnhXUE9EUTB3Y1FhZjdx?=
 =?utf-8?B?UkxqRi9YcWZEc3NkWitzZVpjWkc3WnJJTzNpS2N5YVVURjNDb245VXZTWlAr?=
 =?utf-8?B?d2Vwa05QNHYxZC9NWDNDWVkweW9IOFFXNk9IUXlkYjh5cXY2N2FVUlFGN2tI?=
 =?utf-8?B?Uzl1M1BXOUZ5NUdqeE9DT1dueEppbzN2TGxLV3Uzamk2R1ZnVkVzWVIrZnpX?=
 =?utf-8?B?QVMyMzdRcDNQalJUVlFnbTBwWFBERFViQ253ajVBZEk5cXhhbVFPZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: aec18cf7-958d-4f0a-81a7-08df56d358c0
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:36:23.8413
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SuVgIF9ZN707kYgR1+FDvLipkXuhIdfjWgQuGl73JeknaKJ+lRDAU2YiayJ8gyrYiYjn85icAEEh1k4Bd4zAgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB9230
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_073629_866958_83058FCC 
X-CRM114-Status: GOOD (  19.93  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 12:25 PM GMT, Arnd Bergmann wrote:
> On Thu, Dec 10, 2026, at 12:57, FUJITA Tomonori wrote:
>> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>>
>> On 32-bit ARM, core calls __aeabi_uldivmod() for u64 division, for
>> example to format integers. The kernel does not provide it, so the
>> calls from core are redirected to __rust__aeabi_uldivmod(), a stub that
>> panics. As a result, printing a u64 value of 1000 or more, such as
>> pr_info!("{}", 1000u64), crashes the kernel:
>>
>>   rust_kernel: panicked at rust/core_builtins.rs:92:1:
>>   __aeabi_uldivmod called: `u64` division/modulo should not be used
>>   ------------[ cut here ]------------
>>   kernel BUG at rust/helpers/bug.c:7!
>>   Internal error: Oops - BUG: 0 [#1] SMP ARM
>>
>> Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
>> from core are redirected, so u64 division in kernel code still fails to
>> link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
>> and the remainder in {r2, r3}. A normal Rust function cannot return
>> values this way, so the function is written in assembly.
>
> Makes sense, the panic does seem like a bad idea.
>
> What about the other functions that are listed the same way
> for f32/f64/i128/u128 types, won't those still have the same
> problem? While we generally discourage using those in the
> kernel, there are some instances in C code, and they may be passed
> into printk().

I think we can defer these when user appears.

>
>> Add a KUnit test that formats u64 values on ARM.
>>
>> PPC32 has the same problem with __udivdi3() when the kernel is built
>> with CONFIG_CC_OPTIMIZE_FOR_SIZE. It is not fixed here.
>
> I would expect the problem to be the same for any 32-bit target
> and any optimization level, not just arm32 and ppc32.

rv32 too, although it could be fixed with ppc32 together.

Best,
Gary


