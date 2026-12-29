Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB48C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 00:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=apK7ct91;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=s2Q1grxM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:From:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4o22J0Z2zdbmwXytr17dk3vMdhK5cqK0H7djrhrGZ/s=; b=apK7ct91LPKYVZWckNEp7SqmH4
	ScmyGO6Fy229L2LTP5VzvHY3JlFP8liBpyPOX8HhKKao+gDucVbg3htFNqlg9Khy8EVGhfgXVdxTb
	AHD0pL0gNbRN2qoslpamztFvE+x95fZPEFYenI7XAm2NsnQWQ+7I6oBI1vdlIXQtPYWA4SA5k4a9u
	6hBl2zxUDybU4p8xb80MEnua7Xc8itmrGmmcUCLllfUn3a1PNPXbnbcpSbLPhyrveafGhPfzpMCC1
	Ht6Jpf7j8PNcRT0ns3zURIL4jhTsdkywqjuGC1/EykurdgVZ+UEvdxGdL7WE+xU3DmNuf39/EUTk8
	dpVIsGhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLOv-00000003DRm-21X0;
	Tue, 29 Dec 2026 00:49:17 +0000
Received: from mail-canadacentralazlp170120003.outbound.protection.outlook.com ([2a01:111:f403:c103::3] helo=YT6PR01CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLOs-00000003DRM-3foW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 00:49:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hi3qnx0F48LfhjAiRUW5zu6Xnd9sgbspbEN1cm1GnAU0F9s8yJAJNCeTXTBE7VhFD4VtSK7Bf7YuTrBJpasDT7joMae9N0Hxah0q+a5ESoFLy7tYXPT4EWWM2CDUbCiVUo6cOkoZPI8FmfioRw83bN/GO7ohZQfq0l1ofVXv9QohdoKEngfenjR7HtZdapVVaePI//CwaV+/U/x3bWKQmw5JngG/SKVjKXEwz8PEJjSQ6ezPuAgqZoxlwjmHHl73jla31fnW8A7Laxkxd1771JcY+9tgaswkA2ikm2OzqKHloN2tz65Drlv7U3kPOwAh6Pw1DFnV+ovAHfu5buxFuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4o22J0Z2zdbmwXytr17dk3vMdhK5cqK0H7djrhrGZ/s=;
 b=uTJRggtZ+vSN/rc4LSFCHN5LZLLDU4re2e1GR5zGWCIpgf1SCO3/4tydTVm/qHC2TCvTDJTlBakgStZyqtLQzvnGKIsvrxkoqEEbW97fPzqKODhaaiMWI5BBs5vEx+P8vMLmO1wksrCXOKz7ek4LvL8Fl9rxWacgs7NkD824LRcA7qLDM24hjdvTzfqgjb6PNN4g0A4Eh94dFQaOWuIY2m/v4gvoPZ6nWHkOfCx9IK7q/XZndJUnDYx7MS3ltI+qGPPY/JiQT8ZPC2OmE4dTlOUQ7d+JutFHtKKmbKeecyD3nLkHvvYJEu9ME7GZotUBBKUi+DPf+5psCQgoU/iZXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4o22J0Z2zdbmwXytr17dk3vMdhK5cqK0H7djrhrGZ/s=;
 b=s2Q1grxMmegKcEn9EhPwC6gqBmEKGdUIkuv3U5E9dWbn5sOrS0c39MqiKVlrpOckvmtSFvaLBw9VVPErr06eEY/R8oIaCda/imqBFJUEAiio61ZDKr/T9F+tRdjLzzTyDtRLF8yPdoH4999H93l1QcPyV4q2XhCd4Tbz+cEgGxkaY/q71q5QYvInCxImgNa3Th21Vt+LV1ZtqvqL4uE+us0LYpAipdWgNRar6eo3UIvREnyrMjxsf2fEZrPuPhq/WWvtRc4+CyegGNQcflvp+NXwitQpw4WLUi65p1J9udIIS8cLE6Chcm+myzhA4WqyXigOYD62VJMnvply7rkg5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQBPR01MB10693.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:73::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 00:49:06 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 00:49:06 +0000
Message-ID: <cbe6dcf6-a9d5-4a4e-bc0c-bec7520a4d17@efficios.com>
Date: Mon, 28 Dec 2026 19:49:03 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/4] rcu: Order initialization before the stores after
 rcu_assign_pointer()
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: Alan Stern <stern@rowland.harvard.edu>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, rcu@vger.kernel.org,
 linux-kernel@vger.kernel.org, Andrea Parri <parri.andrea@gmail.com>,
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Boqun Feng <boqun@kernel.org>, Nicholas Piggin <npiggin@gmail.com>,
 David Howells <dhowells@redhat.com>, Jade Alglave <j.alglave@ucl.ac.uk>,
 Luc Maranget <luc.maranget@inria.fr>, lkmm@lists.linux.dev,
 Catalin Marinas <catalin.marinas@arm.com>,
 Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
 Helge Deller <deller@gmx.de>, linux-parisc@vger.kernel.org,
 linux-arch@vger.kernel.org, Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett
 <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>,
 Steven Rostedt <rostedt@goodmis.org>, Lai Jiangshan
 <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>,
 netdev@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
 Christian Brauner <brauner@kernel.org>, Akira Yokosawa <akiyks@gmail.com>,
 Daniel Lustig <dlustig@nvidia.com>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
 <33e532e7-3c75-4fc9-b5e3-b42369321419@rowland.harvard.edu>
 <adf33a26-aeef-41c5-a76c-a911df42cb4d@efficios.com>
Content-Language: en-US
In-Reply-To: <adf33a26-aeef-41c5-a76c-a911df42cb4d@efficios.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0098.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:83::17) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQBPR01MB10693:EE_
X-MS-Office365-Filtering-Correlation-Id: 91c9a96b-1af4-4b99-b2e3-08df65458a9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|23010399003|366016|7416014|376014|1800799024|4143699003|56012099006|6133799003|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Q93snAuahdQGM4O8m8BHK9v1P+ZDQVgQIhBqzqtl6y/wNA854MRJZwJlHF0cv7Hz1t1NDA+cqAlGmaB2ltasuum+eEu9V1HIN/euyQVOqYDYq4lKxli2h/pKGe/dvIpDCklBMlxkkRxxkOmY7q6Iw/8G5kArnoVI9uPoX726r6uPOR4F7rG13Vz3HDGRHHBvErinwEtSPeTu/zBHVrXnMJ1J7Zqa5Y7kdahC8KilQ9g17hfJBwkrYfynBCqqBjH57WPyShRu5Ytm2tqdZDjN8jY46Unc9ot/irAxWXCzKuXdWBcMPBaovTdTyRVyoHjGJoMKutDD2KZDB5eze2ic82RIKdAbz4HpZLZm68jDD0f3VrXwPXIzbm2XiFw7+8ZBFYyPvsyDhJM+1f03Lpp55Fh6sDv0ef6vFdHMWAauaM49Y3RUhwUJfoUH+zvV7AHzxmGJFSudcT8UHGKEfFT2xsok5NBfGxiO7eqbzk+/qRCwUf8+xLAE9Q84NTaR9uO5ojiToFPUWyOGW+gZj5XK0bP2UCfaTLZ2XE/1OqOQXSrBR3HiC8oesQosx47f+6XM1a2wlhh8hvm4ijAdhXFAMEAfsCfkBBGjPTDnWGK+ihY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(7416014)(376014)(1800799024)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cEkrSHFtdXY4ejdBblBNWXU4cFFSeHRtVzduK0tuSEx4clE5L0Frdzl0bTVT?=
 =?utf-8?B?bUFtbThVR2RKZlAzanlJZ2V2VENxTU5qd2VFdnp1bjZYMnF2MXJCZ3ZFUU9W?=
 =?utf-8?B?QXI4Yys4RGlmUENtSkpaLzlWOThDNUN4SkEvc3JaU0xzTk5Oc0hqSjl5VFJt?=
 =?utf-8?B?ZEg5Z3ZkTGhHSk5ZVkREa0lWKzlsaWswRHFwS2l2cDZxMDVvckFZMENXdkRU?=
 =?utf-8?B?QkNhNFZ3UHJjL1AzRThoZGFBd0hRTWtEMWhSNUc5QlpyV1FQY3FMaERNTE1I?=
 =?utf-8?B?OUZMMUVDQXRaSEJMNEl2VnZWOGRFTVdzMisrVVFtMVZKNno0Z2lmZHdiMkFt?=
 =?utf-8?B?OEpVT3dZdjQ4NVhPalc0ZGVCN2dtb3NqbU5YdURsV2NqSkxMQmdKaUpEWUxD?=
 =?utf-8?B?Yyt6bUJDd0NkY0psL2EzdFZUblR0cEYzclhaOUFCaklFY1F4aU10dW8xV29t?=
 =?utf-8?B?K0Z3Uy9xR2I5SjZUOFY2Ky9mSUt6aUF4Z1BpT21BWlh3UVJ2RHU2UnlJQTJC?=
 =?utf-8?B?bzdINEVjWjhlbC9abWJZNXhSYmxqK1VRNjcwa2VQNWZpdEEvS29lS29SYjky?=
 =?utf-8?B?VFFtMitGb09JUTFYS1hyditrcVAvRlZhQ0FVWnhVaWkyb0ttZjlxS2Y2OTVk?=
 =?utf-8?B?NnJVWnNSV0JtNEJZZU9LVUo5bnZCbGJJZm5KR3l3UWRPRTFkQ3FDcmlyWUZy?=
 =?utf-8?B?dUlxR0VWVDE0akdkY005MHFnZ09MVEhZMElwR1JPenBJV2RXUmR1cHc2NGVK?=
 =?utf-8?B?eHJPZnZOaklhMU5sNnpFZlNyR2wwNXY3WHg5d0l0RCtnVy92eGlqVmxvTUYv?=
 =?utf-8?B?cEZZcEx4Rmg4V3dDR1VOREoyaTdRYVluaUh2dkhhL0xadW14MHdOWVA1VXB1?=
 =?utf-8?B?d0Z5R0dXVVRaSmF5VFdNcjBoQTVwWFhUYVpLVUJqMkZrNnkwakhLNW9IVVdP?=
 =?utf-8?B?bnIwZ0F4YU1IbGlkQnBSMjNBaUk0dlBDQ1RKZWZNbGFVUjFZcUdOWmVidUF2?=
 =?utf-8?B?ekFpVmVQVEhGUUg2dVY0Qm1HOTlBY3R6eEtXd1pBWmZCZ1JhSnVaSTRpVlk5?=
 =?utf-8?B?d2JBeWMzZmJxUjZmSGtXN2lSOHYveWxGdFNqQXVTRlFaYVdVa0IxZTkvMVI4?=
 =?utf-8?B?ZXh0c280VVBhWDF5RkNZSWlDSnlDUkxDZitVdmxrOVozSkZIRitlalZqcGk1?=
 =?utf-8?B?WWNrc3lpN0ZwWCtwUkZlZmFJV3BNRDY4bjRjQ2ZTN3I1alREWm03N0NkVU9P?=
 =?utf-8?B?cEdKaWVRY3RrdHkzaGRuOU9RaDZQUzNTZXpkaE1SZksyVWZDR0lpY0J1UjhE?=
 =?utf-8?B?WGUzRVo4UGh6T0RWNlA1dDhGeXdSVnVTbWw2bGlzZ1lRR0ZjWlFPRU1FRzh0?=
 =?utf-8?B?dTFrUFZmcXNObTdweXdYNENUbXNPN0MzWm42M0ZCRUJsVDNESUVMR09ibTNF?=
 =?utf-8?B?TDZTYVAxUkdHYVZxQnpac0F6VWlwREVrdGRZcmIxQTBPOVNRcHFOWUxweWM3?=
 =?utf-8?B?YVJ0NmlaTC9BWkJuWmxaTEZtU3hFYWgxTk1iYTRQdUUwWjQxUW5qZVJzdGZM?=
 =?utf-8?B?MDlLUmt6MGtRNVNBZjBONGZjNm1udVlIOEk3NkN5YWd3Ni9JLzNQNXJrK1NL?=
 =?utf-8?B?L1RISGFzUE5QWVJleWswdXVzR2lPTlorU0pQdEVhVHFTLzg1SmdtYkwvTG95?=
 =?utf-8?B?VW5CN1hBNndleWlxT0xmdm50U3NqSk1JdmRHM2Y5WVVzU0I1RWtHRHJONzhU?=
 =?utf-8?B?dUZjMnhCMWdBbkNBT1czYTB1ZDFCa2lEdk5GeVJjdTZrQlNVa0lKaUhYVzJw?=
 =?utf-8?B?MGRPOWN3ZXdhcDhyd0hhdS94d1hXV01WVWVkc2YzY0FCcjNiV2JRa2FHK3dU?=
 =?utf-8?B?N0pnZENhY2xDejhCMWxaOVlhaWFRMUU4aVRXUktTTlNRWnF0RHY2SndzTjdr?=
 =?utf-8?B?NGtzVk5KUVdHcWhBL3JTZ1J5Q2tuM0VxcTFQTWNKanNyd24vUnpCQzdod093?=
 =?utf-8?B?cWxWV0lPSkEwcHk3ZUxZYVI5VlU1SHVoS201SHBoSk9hT0dZTlR0c1Z3VGNp?=
 =?utf-8?B?NTI3TnlLdmFaRWtRWE9QYjg2ZzdCR1piclNQd0psUi82UGlidDMwaFhRWU02?=
 =?utf-8?B?MkEwNnNYWnhTQloyOFhTVTZBOE9VOG9lRnpVTXBQN2FLeGRsNzZsVkF3d3hX?=
 =?utf-8?B?QzNEaEhuWWFtdTVJaEt6dDFLK3g3aVBCMjR2cjdFdDlrMFZnYTBlWFBORXMr?=
 =?utf-8?B?NXExdnJjbGNWVXMzTjgrcVBiOUFadmg0OFZ4aUxVNlpMRDdvemo3UU1tci9k?=
 =?utf-8?B?YzVlMFdqcDRBYkpLTEE5c05jbm16KzFVVG10WVNLQkpaMit5bVBScit1Rjc3?=
 =?utf-8?Q?BPdom9Fdtuj6sSP0=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91c9a96b-1af4-4b99-b2e3-08df65458a9f
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 00:49:06.3535
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uGmiWFMoC60IEikPefapUP9gBY7PIwY+YIT7yb5S4ImAU8aHsP2KTbGbtBX3FqHCNXnzUKslelKaKsnUJHiNHHOd/6RUEGMDa26Ry/FKLCM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQBPR01MB10693
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_164914_926540_090CB1C7 
X-CRM114-Status: GOOD (  20.94  )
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-28 10:42, Mathieu Desnoyers wrote:
[...]
> What should go to the stable kernels? I see two ways:
> 
> A. Do it in three steps:
>    1. Merge the RFC in master, and backport it to stable. The barrier in
>       rcu_assign_pointer() fixes the initialization problem.
>    2. Merge the alternative in master only. It fixes the order of the
>       removals. It also fixes the initialization problem without the
>       barrier.
>    3. As a last step, remove the barrier from rcu_assign_pointer() in
>       master. It is not needed any more after step 2.
> B. Merge the alternative in master and backport it to stable, without the
>    RFC. arm64 and parisc then do not get one more barrier in each
>    rcu_assign_pointer().
> 
> I prefer A. The RFC is small. Its barrier also covers the places that I may
> have missed, if they first publish the object with rcu_assign_pointer().
> With B, there are more patches to backport, in several subsystems, and a
> place that I may have missed would stay broken. A does not fix the order of
> two removals in stable, but this is less urgent. The reader only sees a
> stale entry, which is still valid memory. This problem was always there.

One change to my previous mail regarding option A. For the stable kernels,
I would now use a plain smp_wmb() in rcu_assign_pointer(). It replaces the
new smp_wmb__before_release().

The fix is then much smaller: 20 added lines of code in 3 files, in place
of 67 in 9 files. The architectures do not change. In the memory model,
only the definition of rcu_assign_pointer() and the documentation change.

But it costs more at run time. Architectures such as arm, powerpc and riscv
also get one more barrier for each rcu_assign_pointer(). They do not have
the initialization problem. I think that this cost is acceptable for
stable, but I'm all ears for input on this front. In master, the last
step of option A removes the barrier.

I am preparing a v2 of the RFC with this change.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com

