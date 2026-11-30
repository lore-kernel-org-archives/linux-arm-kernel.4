Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DE4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 20:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=frQthQxt;
	dkim=pass (2048-bit key, unprotected) header.d=yacoub.de header.i=@yacoub.de header.a=rsa-sha256 header.s=selector1 header.b=BilbE5pk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7QvPCPYjmkGd0D0q7ShRvUyz0BMhb/8Uz5Y8+6+K3IU=; b=frQthQxtIALbs6
	xs5RpYrBKh3ja9GwcByrMLBMYnOUhssHbcTKhKrSzSALqd7uF70OXyTnP5/22uQriFtkXhW/0kbeQ
	uS4o5H0EjyT9qYvzeFUvV0o5XaGUMnol7S5EdqOiS15CDU2w2Yf1lDeMAjgArmU680V+i3SBd4Vqi
	hIvQ881Uh0CqjqzajlJLWVitFFpPWbGVXomCXlbWOceWwyQdDBwyCoMycFtdkyb0CiOVa7nHMbbRK
	6hZmAdbJJ1+qP065FoOUg53DJITGcTG/Yxv9KIwu2PdaWkADZ8UntY8ZYmoNAyGNWFqdSPufDl9dr
	l63dSA0hnnz1a3Qiyr0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7l4-00000005mxT-3ZND;
	Mon, 30 Nov 2026 20:13:54 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7l0-00000005mwl-0wp7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 20:13:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dvwHnFuQKzx7yeuZoKB4QghQJlgktaFZVA1qcBrfbekBefn0Jugymq4OvYSvoh+UfKEXGcPt3p0w8ma+rSy2yU4bQNcEMDHYgHNsQ8g+JCQiQ0hFu9h0xvzOibsbMo31wvTLnB1l4+YN8fEekdOzmVp9ltW63T0zekTjWxIv1+hlV0ZLsg541h7vRoIz11mYVHscLCCDl+iR7SYgmHvdlYpH8xcDy/A3JsGejbL09bl64QE3QvArCXKByri5ktyM0g+s5ROvMiykiiF2q6hUhf+ggynh2wFX6U0eVzK+JaPNigb6rAOgb0g91ZeFyhe7wh3IoLFTSnEM4KgvuwnjxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7QvPCPYjmkGd0D0q7ShRvUyz0BMhb/8Uz5Y8+6+K3IU=;
 b=k6x9X/xPrZ9QLQeNt8oGRED7PvTuaAg8AoyLqmd56OUVRiMfqq+3jBDJ6EPxXJMoOarWpINYKJKjXK8011aPXFeA6Qtf40xefwHiZiWST7L50p6rHl5nRDprSGOidJ2Kns+hzi0aEznwfLTgvYQOESYEgZgbZXgxEgwqDSKWMgYEmMu0jRwYeE0Z+hyrAkCXl8ZUBPyv4mT7BlwwmgYqp1NX/bPt/oh9iiZjvdUrAhzF7agj93rnwIhn5QkCBe1FvDaNdHdJW7yCveVsf5yH7lBJcMW1jV7VuaBL3WHlX3OE57+K9ejrRLn34hbGwJ+FWyxXaGzaAPlQ2479ex+krg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=yacoub.de; dmarc=pass action=none header.from=yacoub.de;
 dkim=pass header.d=yacoub.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yacoub.de;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7QvPCPYjmkGd0D0q7ShRvUyz0BMhb/8Uz5Y8+6+K3IU=;
 b=BilbE5pkMPqEguJeM/thm6cszjJgseqQc2+He5MrsCnqt5hwVufQTqp0hOVYBvLisfoKQvSnPwlTBEp+Day2eqdMvBxttUx8PFjf1aTTMUD31NPb5QMiiUsMaaYmUP9bWoWUowr8roPij9F2nRTtBkr0qwYamDrHTNG3L/f9Aak+I0tPUTn2DhwlXQY4gMxvSBjwXmi59nP21Vh9dtXXGvLlsxKsn0jerzlC8VFC/jGfhHIKYmzxsryiNRlYCsJtDalr4qYGCBa9Ce439Q2aq7SQOm8JIpe7L9itbm2DGaE9ZXJUz6HDsL9hGHZi2qqotgZTHhzqXO/+5jb6EOVm2w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=yacoub.de;
Received: from MRWPR04MB12069.eurprd04.prod.outlook.com (2603:10a6:501:99::13)
 by ZR6PR04MB579899.eurprd04.prod.outlook.com (2603:10a6:910:e1::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 20:13:43 +0000
Received: from MRWPR04MB12069.eurprd04.prod.outlook.com
 ([fe80::37b9:4b72:7864:5809]) by MRWPR04MB12069.eurprd04.prod.outlook.com
 ([fe80::37b9:4b72:7864:5809%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 20:13:43 +0000
From: Ramin Moussavi <ramin.moussavi@yacoub.de>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Puranjay Mohan <puranjay@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Richard Cochran <richardcochran@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Schichan <nschichan@freebox.fr>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v3] bpf, arm32: build constants inline instead of using a literal pool
Date: Mon, 30 Nov 2026 21:13:37 +0100
Message-ID: <20261130201337.3299286-1-ramin.moussavi@yacoub.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DN850V177P5S.2F41971NJXQTD@gmail.com>
References: <DN850V177P5S.2F41971NJXQTD@gmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0041.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::11) To MRWPR04MB12069.eurprd04.prod.outlook.com
 (2603:10a6:501:99::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MRWPR04MB12069:EE_|ZR6PR04MB579899:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d206d7e-c4e6-45d1-2661-08df4f1e6ebd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|6133799003|22082099003|18002099003|11063799006|10067099003|56012099006|261026121527099003|261022075727099003|261022113327099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: fDu/SVZk9GBNWMsR79xxGiRI2rNXJuBlqzvWuR5OLSyLlIgpavA+Cf54qbh3sYOkZCa9NXak7MzqPDjBqd8934JJuc61G0vrDasU1XxLN/qK4Xzkn5H3cYQk4lN9U8jRv1To/KWjbsDZHVTpnH/rG7i+PE1ZTHY6VM9nk6ofQRNdENNEm8EGk2SRpTwz8c4NRHf6b6vVfqbKMoFpgM3Ziq1ingUm35UN7RiZLTHIr89naTZvK37tjv7CXngBfS9f+W6OGJQgNyFBteUFMWdtUl+h98zgl+JE92ki4a4x9Eif2j2RPbksncauMrgdWoBPsgnfsu/RLS8X9z2X8CbS7Bugkfw3Ob7LNmDS6V7PViuQFJLYiPey3PHhcsuIjOZPVG2EUU3AG/CvvQpAPrl3//rfWms1U7vnDiLyhuDcgYCt72ehshQ+NfDAwet1yUiC1x0Yzn4eunVX+faL1+Qw3IeShoyqg8tsI7hJFgOaN2oLijM7MhLOcBHasbB/kTaXf2TZi0iLnWxH4wANpMocg5sr9+fSQHmlJtdhV2agNvATkwuTJOc5ZBRR59xEuA31ohSmzpp4q5U3Fyt+LolHgEkSPTUNp+TNZA3CJUIrIADX3dL1V6lHdk6GiHeeger7JiAwNiXEqdUBHDoUMc8uKgLovKimk2KU0m2QchxPfcI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MRWPR04MB12069.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(6133799003)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261022113327099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sh6egGliJD7l1daLG5rCoou7h+7ssSdQPS5sYFWJC6V1z6KhO3LxlK79x396?=
 =?us-ascii?Q?yTJm2as8GrW2RVVE3hKBHL0kOIVNTzRc1bzYBpI4Z4HCvbpFzr0qp2ochM6d?=
 =?us-ascii?Q?0Ikg5ZPbSkjPOWh0QSrH5jV6+bRoxEkmR8pzjGcWLSppOmnPqFkIBb+bBPxI?=
 =?us-ascii?Q?peN/NfbSeJyyKlroNzxqLp4//++KgPlmfQlg5ieqhnJQkZyrz2ZdQR3oeCDm?=
 =?us-ascii?Q?ZI4mw22Tb2g864yTnpyqskL9uc/Rc0Zro/L63+ov4uZbl54+bXK7dWWkO0mM?=
 =?us-ascii?Q?3NCKJCJabp3rO1Pskx0RY/bR4vdKRnIL8EjZkP9teSy1jbEAlyWXZlyOyj/E?=
 =?us-ascii?Q?NKCIMQ3kh1ElQUP1XJNQ4e0er/E5gLNExxqLAn/rU3kFVw6AAvkgn930J6oo?=
 =?us-ascii?Q?Mgke5y96sDWYMoBvu7LSRK+GEZk3HKyz3HAic4HBsByyD4rt5cKC0q9JUK43?=
 =?us-ascii?Q?hTVS8nScB5nBBwexSIMG8QAdcEM813LWMowCI50UlfWQE/l2rAi7K0CgvzuC?=
 =?us-ascii?Q?fTjrls7NfsjO+ctA1I3J7LIMyi3n8s+xU4dXc0LMIH3v9Ydk77ic80cNDFU5?=
 =?us-ascii?Q?wqzGF7AZBJp/fV6ATsgP7aB2tAYbvihRMypuYXoQY46ShylgrzljKek/2M5v?=
 =?us-ascii?Q?Qz+hSsKBnBVOZ0BbK2LuOfySXa5/YIUhhffd9MHVH66FhYIiR0AIuAaxZO4A?=
 =?us-ascii?Q?wfarrhJyzNiv2aG5L2vVG9zX12PdZC5sF4duqo2SLUpbM/hOsCDA1yd+69Ol?=
 =?us-ascii?Q?JbytG1GJj+rWidrmT7hnPfNt+U/ybFGx3b7GA0UjbLAIOoCJPfyvrP2ZBp5Y?=
 =?us-ascii?Q?RIqfZLZN9zBxFWYEevxoahynH6cv8JtE9TYpKAtGR1kQzhY6ErPbmpLCFCBg?=
 =?us-ascii?Q?+0me0Kv0kF35S3EUx/JaDoybwMrm++84Ej2m4GFeRGNRFbTay0No8s9JFIaY?=
 =?us-ascii?Q?lRJmFDSupkwWTKDqGY9FrSjjqWFIFAAjzwhkZV3Vds3CNoVvmJQXxgfY2bhM?=
 =?us-ascii?Q?N3aHTq5N0Zk5UuuIFn17k37IEmRJZg3mrjjp4k2d8yEfpoUXKHQHQ8vvvdH4?=
 =?us-ascii?Q?hHS9UF9VK1Ecc5WZIzCHwytLidhLik/+cbmQoXMEqPH4+sPMdZ5o2gAG5fYB?=
 =?us-ascii?Q?ZkqnDzN+IzrIW6sqpIH44B7t8IxQh6H4/5JIH+3IXWIUWL8vk65Ukeym9OwG?=
 =?us-ascii?Q?QUpbBZID2MeINvXmgtJFj47lf1eSFEHmSMVxljQPqGEIosg9DoD5qI5rjiHj?=
 =?us-ascii?Q?K/9ABZYPbVV9pm+p1rO0qDUENQslUFO5/shUTyLmFiLqChn6ChB4O8c+V9W0?=
 =?us-ascii?Q?fj8V3K4v+e6NbMm481lvPGpoQcX80+BjfUUR+/dBXhtbKmpjhsSXKCvbW47n?=
 =?us-ascii?Q?EJLExY1h20Fpu5biODHRpnBjrG9OQv/V3D2X1ZK/IAIu6VjzbKuVCfBmPGfz?=
 =?us-ascii?Q?8iWyrJsuek6ZTZeQvdGgRS81G8beyLYH7ozmKRT1I0yTsDnB/MyN7NWzSNSA?=
 =?us-ascii?Q?s6GgvSfTjM07LoFLPNPcZfz9dxSKN/1IvMs6LHAc1twESW6Sug8tpCgvcVNc?=
 =?us-ascii?Q?GHQR9nlzh2wrzr3gIwuB19FTw9rbs5mVlaBZVp3sT3YyYZaLjrhW++0bDCvz?=
 =?us-ascii?Q?KArBZVM7ACH16cn0uBRP+llMT+51R8uHxQ9E628b0igCUeOmvJbsyUj6MfMO?=
 =?us-ascii?Q?augafrLbMJQxnBJnXC+9RockFqLiWYAz/qsS6NEl2/BwsF4C5VtI53mY3DhU?=
 =?us-ascii?Q?nR/MrZ5zU3RUCvGx3aboSJ9lOBWXkdk=3D?=
X-OriginatorOrg: yacoub.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d206d7e-c4e6-45d1-2661-08df4f1e6ebd
X-MS-Exchange-CrossTenant-AuthSource: MRWPR04MB12069.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:13:43.7283
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2e96c4fa-c0f0-4eed-b0b5-8f85f5e8376c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BDZYR0IdjrlcnOpvHvs/1fLE2ihWwwEwR4KUXRaFrYP3T88SgvgpXuKTXy4xQhq+dpEltaTF4gwH2e6FnnrAPVuMViXtkL3haGENA5D95Kw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR04MB579899
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_121351_805369_E98A7C88 
X-CRM114-Status: GOOD (  10.51  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for applying it.

> but let me ask why do you care about arm32?

Because it is still very much alive in industrial equipment.

It is also not limited to v5 and v6 silicon.  __LINUX_ARM_ARCH__ is 6 on
any kernel built for v6 and v7 together, which imx_v6_v7_defconfig and
omap2plus_defconfig both do, so current i.MX6 hardware takes this path
as well.

> You didn't test it on real HW. Only on qemu.

Neither this patch nor the follow-up series started in qemu - both came
out of product kernels running on real hardware.  What I verified under
qemu is the version rewritten for bpf-next, because that is where I can
run the whole test_bpf suite across several configurations and compare
the emitted code.

Ramin

