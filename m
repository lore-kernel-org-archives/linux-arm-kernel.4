Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74C9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 10:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KpmFONJJ;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=wJgsoRNK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F/d9df9FVFQOT0rjVaDWsawLHgZtLpki23NSE7SqDls=; b=KpmFONJJ5y98lURqgRnxhqaivQ
	TrteDVr0nGbCh8fl7fFqioQRzIjpO9fN1skXRxYyIV2+EscwH1kprQD3FKb1fvOHnp4YDHoq++0gj
	A/Szmjj2cjNkpmnKMt7x4LTfPBbhRM2U83B4MykV6hKElQAv71vzKioDJ/g4s+1U/3XwBBTfK/HIw
	de8SJ2/q0XdhHJv9d5mZBO4BzoScQzlvXlYayOUCAVuuCnEv89GXacRY8jGye+QHPDhgAdxJxh1Sa
	oQ92JiGZeK4lEeoqfuFM46cWlvZq8xM1y5o4n3KGB14py1RcV2WWOLm5OKShQ1IZGCov0yw2MKulk
	lluYqlvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfli-0000000ErAo-07SR;
	Thu, 24 Dec 2026 10:09:54 +0000
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgflg-0000000ErAN-01Ac;
	Thu, 24 Dec 2026 10:09:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nUvwxys7M5YzpCI/1v3Efu+fxs/Xvi2ARjpW1fanQ9BFdDhQ9lJJDto6ZSNwfh9o5rf22SyoaRq8kAKI4TnJgD5X87jy1qOmeAlyr2yYS3mNtfs84KkObnguQzBbukOcdoQNSx5I17Wrw8MjQeiNNd6zJgmrQW9Rm4gXByoG7BpFBkyPJf+7j1KZnp3q0N0JOicG2J9WKbhBN87hc7ob2WM7a6ouK5EdpYQdbEtqHuhbhWxCUAkxdFam2N8xN0etNY3z95JoMwuCHrr5OtCGKV2vKPaGjLxZSYPKptb90Kq2DIEmgtNMVpMM4l4SMCnkFZhycjMIg2IqwnzUvjJHHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F/d9df9FVFQOT0rjVaDWsawLHgZtLpki23NSE7SqDls=;
 b=c7yG6WPAPr+Vo8kDuLMGNSp7ncoMaudHPFik5WedL9sT6I6Hj1zgVAlv2UisX+LVbm/vYeQMVUFlHLdfwAOiNfd7GlJbCGg9VkD9RuIOcHQftXTJ27x1XFo8KOXvPSC+fjlFEj9oFO9qBc3eRFO2PTfLgNaUys+Bn6y2aDkd+6aXpm/O0gNIHHGcPSBcU7ZG4tPmF094Z6k+/hcF6AXJkqE1Rk9iowobc+UptxbGtFiqe5BmBD/+oJO9f8vENh1Knj8O36DfdtcOmQVg0JUUwOuflrAAuQR0Zpb8IYXj2d63fRmiC4yDu9X9Q5xeWHxYDLCYiEqelzH4DkmEHTMJFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F/d9df9FVFQOT0rjVaDWsawLHgZtLpki23NSE7SqDls=;
 b=wJgsoRNKy4hn/yI7wEA+WWTIzfSBoDfXtqtgFjQBxnKTXpKJoWANOlr03Os9ZrjVoYzVCk2otZbWHp+GzKqFU6VQfpzd1LAVmWHIkaHiM1ISWcoP7lnuxDiMjaSBnyj+F8BA1/8LRzv6HnPg6KUGRC/h6kSzQH1MKjsG5QKRsfoRiFcVEin3ZjCABsn8oXKcPkmTsiRM6LQqe1hya8It47+/APiEI+Gs3DPbEJu2/XHOO9bQWrPaZLJlPQvnIm+kp3KTS84LvI9BMlo/vhNWWAxLuJDKTcFXDbvux/SeQD0x8IOpD1ZyPikZg114f5I/+o11vs79Ct9q65o+z77MYA==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by PS1PPF95DC9057F.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 10:09:41 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%5]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 10:09:40 +0000
Message-ID: <2263aff6-6cac-4bfd-968e-fd695f9c3f16@amlogic.com>
Date: Thu, 24 Dec 2026 18:09:34 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
Content-Language: en-US
To: Mayank Raut <msingh2127@gmail.com>
Cc: Conor Dooley <conor@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com>
 <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
 <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com>
 <CAEsGsFm5Ptp-f2s3D4m2G75yqF8=W7s96ia4x4m0S5dxjM+ByQ@mail.gmail.com>
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <CAEsGsFm5Ptp-f2s3D4m2G75yqF8=W7s96ia4x4m0S5dxjM+ByQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI1PR02CA0030.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::8) To TYZPR03MB6896.apcprd03.prod.outlook.com
 (2603:1096:400:289::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|PS1PPF95DC9057F:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7bd47640-8fae-47d8-87ef-676dc187592f
request-id: 5e50f179-df07-4f08-f0b7-08df61a605c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|1800799024|376014|7416014|366016|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: o13/uzOygZ0VImvnRYo7KclYfj2lr4E7e/i/L0BWw5uKn9sSilwt3k1uKL6uM2/RAhQiilRSC+aiYVKujIy1SxMOBpRfFBYutfsb30mG8Q+pC8/lYjAvDWad68u3s78oVTZTF9J8IYe8NPN9S/2WQ9uVHoJ3BZONGX5TG63Psd/rnt6jscCQiSKtm44w+19poJlelbvO9qAovG6TmhdvFnDJuQWWNFIscFYmHMbAYV6hyrspyrxydveEI6X1e/rykEcFvtXPxh6SOnIdpDkAcSf6PXGet70h0rC9wp92uJLe1z5DHXMRQYUhlIE9oJ5Pbv0rXuoNeGKa+swkI4Rk3MhRtvJmw50MTGbjeo2L9d4N57h3HoJ3N6W/7Ml0/+VlGnM3Knei3LXihEy0DI2kJSzVhkH7XHNxahtwFDLMaxq7dqE+5FGsDFylQdWqqVj0S0wQh1CFWTF6R8XHkFCT3L+KKNji0h6vXnnB9K43YP2g1KrA7xedk6Gk1DtcDPxG1KHzIpJUX6qFF+/G27Yr+XpXFKlsPFxyc4ynxBSCstriOdopBl9uoXZ2QNpHozMhBbLuI50qcOhmpJ/+vIA6/Nq4JNgl/ZDumfRKzp7nc+gRNqzW2A5vNS80bkbfthsd3zHK3CIUx7ks/r/QyULuJAH95I8O6tNHI+glAyElBRA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(376014)(7416014)(366016)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YUVwK1ZENGQxVWs4SkVXeDRLWTNZdHZPdVJ3bWUyMFQyaUlnMVRPNy9EV1Fn?=
 =?utf-8?B?MmdMY2dBU2VMYnVQek10c2JnS2YxUHpLMzZwUHNZby8zRHRaZmdQNFdFOWxF?=
 =?utf-8?B?WktLRVdhd05wQ0JEY2hpYVd0aGV4UzBPZkhFcGYwWDlLM1dBbTRzenpuWGhr?=
 =?utf-8?B?cWZHSHNIRVhqaTh1UXJNTW14L2VQYmZnNUxNRFBZc2Z6VEJEM2k1bE5UTkps?=
 =?utf-8?B?KzM4WWRaWFBUcHlCV1cwTXlyTFF1NUNHb2JuU1JnSXduSGMyZGU4U2dIdjJa?=
 =?utf-8?B?OUUyUGl5c2VsWEhyUm1lTEs4Ujh1dnlGVTdmTFQvUkc3REZMUDg2NnlpNmRy?=
 =?utf-8?B?NGxoRlE0NUxXd3htbWQzUjJWd3hPenhjTVRYTWZnKzYxTGJHcmQrK25PT3Iv?=
 =?utf-8?B?OXVaWGQyNWdqVm0vOEFpWmJlYWJhMHhKM09tcm1XT3didXVsT3ByakNubUtj?=
 =?utf-8?B?aG9UejBXUUVQZTNYOC9PeHZpd2dDd0EwOHlaaERJaEpLRjZMcGczelhWck4y?=
 =?utf-8?B?alQ4eWFNNXVJYlBTazJPRnRocEhyTnJ0MzNTMDg3cEdWMUsrL0JpQ01YTk9m?=
 =?utf-8?B?SHVZWWdKSHJBdnJDNG1uTmhqaXdaOVhFa1lQZzRQeUg0TzlzR2p3L2NIYUYr?=
 =?utf-8?B?SkRuRWtZUDYwcVJydjNjTndBZytieDJ2Sjg4dG1OeG9MYVo4RVdaTGdRaStq?=
 =?utf-8?B?MkhUK21SWkpyUVduY1Q2MWZWaEY5Nng3VjZHYTV4cVhpcVhRRzl2dlVnSmxq?=
 =?utf-8?B?bnRPVmZOalVrZkdXQzZ2YnVpZ2pqajJ2OU4rL0tteTE0cWlqSTN6QWxRdjBn?=
 =?utf-8?B?M2N1RnA3U0g5bm1kUjhuTWk4ekMyRDZoaG5yclR3OWJuNGQzWDBYMzNQRmoy?=
 =?utf-8?B?bG5XUlduSU94QUtyTU1STEdudC9kZWJDZXhaRC82aDA0UUlVUzA3MHF1enZj?=
 =?utf-8?B?UUdlam9XQVFQNlJ4bEh6eVEreitBQ0xGenVXQlprckdhQUhBNEtCZzByY2VE?=
 =?utf-8?B?cTlxV3Rlajg1Y3d0U2RkRFZ1QUJnWlhnSjgzbFdGUWlPTnJLQnUwZzdwaXA3?=
 =?utf-8?B?UHdrS1ZQb2lMYU1iWjlVZ0lBN0FhZnlMWmE2S1VxeTNlNjluVU41TXhqYTBO?=
 =?utf-8?B?emFwNjBKM1V1VVkya1VPRk1KS0IvNEVWa2l5czJuVHRTM0o1RU9qSGNSWnNS?=
 =?utf-8?B?UDhNYWxib2hpbzd5a0VTNjNyTHhiYWlWRllQNmsrTnRWY2hWTjk3S0hQdjBE?=
 =?utf-8?B?WDczYUoydlFZeDQ3MkJDN0pwM01QUk1SdGMwNEs1cnJlWHBtbmFvY3VSUlBH?=
 =?utf-8?B?aG1kckxuQUlLMnZWRVIwZjRrODg4eXMrOStwdVJQYkRNbnNtRU1SREhDRVJp?=
 =?utf-8?B?YVM5ZTBzVVNWV2FPblkxOStjQm9JUWh2cWNqWEEvcWlPQ1RGZ0NXV3Fyb080?=
 =?utf-8?B?b25sZjlmLzRFNlBmdzZ6QVFwWEZhN01tTk9mbEtSL0c5V2RkSkxSQ0l0V3VY?=
 =?utf-8?B?N0hYbWlUY01mb1hkZmVJbGVTZzNycG1CWm9HR0tRUCtJMXhvSFhDVWxQajZJ?=
 =?utf-8?B?VFJBd2E3TlhmWFk4YTlrZ0xnVVE2MHcxOHlxM25sMzNiTXFVUWdVNFVxSFhO?=
 =?utf-8?B?dlJRSlFsb3BjeGZ0SHRkN2d1cmxiZy92S1AxcDBOL1RGajV6cUdmSnRaRFFU?=
 =?utf-8?B?RVQvZ0JDYmwwV0hwd0s0MzVraEc0RkZJRnlkSWFaR2FhbVJaSWFObGxiekYz?=
 =?utf-8?B?Z1JQV203c01aY2pnWFBoUGFiR2x0VzhrWDFXUEU2aWtXVmhiTHBSbVZJQlhG?=
 =?utf-8?B?OFphYTd3MzR4UlExV1lyam1pTlMvOUJXeGx5SHdDbnZKd1JWeW9YSWpHb2pv?=
 =?utf-8?B?SnFDZXJCbDVBQlpKZGdCN3ZES2JBRklOMGxxLzlCdFR0SkVPek1iTTVESWJH?=
 =?utf-8?B?d0tVLzhCYTFJallMQUVrc3BneXFXRUdwMlBFWUZTblREMy9YaUpVWlM4L1VW?=
 =?utf-8?B?NG9hVHV5a3dKT2RBT0hnbTZ5Z0FBM3d2b2dBVUxwVHpTR3JyWUltcWRyNFZN?=
 =?utf-8?B?djM1WWVpWVZCcHd1RHBROU9uTDhmMFY0cTVWL2Q1d0lxSGZvY2V3MUNvQUMw?=
 =?utf-8?B?T09aRU0randDdVdxVFA2TURSS2wwRkQ5Y0Zvb1Q4YkxRbk9CcENOcXFMNWxh?=
 =?utf-8?B?M204bmZIaDV4MExOYUxXNnhwRGlOd0NRMGlmdGlZMlMrTHpXWE9BL3FpanRr?=
 =?utf-8?B?NGkvNEhxMk1WanVBT2lnQ2wwSnhiaFBHNmU4cDl5ZGxWTmZNcWVRdkEvSHQ4?=
 =?utf-8?B?SUZHTE9xd0FjZHU3RFZSNklISm10eUF1VWZaOE5HRS84R05iYStwQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e50f179-df07-4f08-f0b7-08df61a605c7
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 10:09:40.2262
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /euL47QuPncrHbSGalb3Bp7KxqmmsIQtILivfVNi3A9Pc+l3qrGoo4q6O0Z2VJHRlgipyP5ofyQFfNs3vH3IQ7Mu+ksZbx28QjtP2hxaCZc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PS1PPF95DC9057F
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_020952_059584_1919BB1A 
X-CRM114-Status: GOOD (  14.51  )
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
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mayank,

On 2026/12/24 17:44, Mayank Raut wrote:
> On Thu, Dec 24, 2026, Xianwei Zhao wrote:
>> SC2 can reuse the existing pinctrl driver for the new architecture,
>> pinctrl-amlogic-a4.c. You only need to provide the corresponding
>> bindings and DTS changes to support it. There is no need to add a new
>> driver. You can try it out locally.
> Hi Xianwei,
> 
> Thanks, that is much better. The per-bank GPIO registers on SC2 are laid
> out the same way as on S7, so I'll move SC2 to pinctrl-amlogic-a4.c,
> test it on the board and drop the new driver in v3.
> 
> One question before I do: SC2 bank A only has GPIOA_14 and GPIOA_15.
> They use bits 14 and 15 of the bank A GPIO registers and bits 31:24 of
> PIN_MUX_E, but the driver maps the first pin of a bank to bit 0. Would
> you rather have bank A described as 16 pins in the DTS, or a small
> driver change so that a bank can start at a pin other than 0?
> 
The mux register sharing is also present in other chip implementations, 
so you can use them as a reference. However, GPIO A starts from pin 14, 
and this case has not been explicitly handled in the current code. I'll 
give it some further thought.
> Mayank

