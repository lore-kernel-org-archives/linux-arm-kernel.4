Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD51D606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 18:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v+rLD6+X;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=f39n+CIM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XW4tw4u3JCuRrjAFsY/C3e2TFKQaNx4UWLm61HGxRS8=; b=v+rLD6+Xwfyy4JeMo80XevtlXQ
	MvgyyeJN9SVwNNdPngVniZ6PH8lCJUsOjoOPgGyUCA0EdW+ZMUUSk/GMluZveEZ8YpQlrh79j3xC1
	NlyxpPVdRbUOlFLOu/5cMSmmfSfbjl0wTXdzbE8Lh0oRu3Ufn/cezCLEWBAOQQS8ALOfWSkDEr0Ym
	qzGANJ2RuZnB12WX4ItpEOeywZjmwrMtjFdjqx9YSjjQtcsVKD2NC+s2gAe8POIVRHulUU7yCHd+j
	kapV8vQx0GnF1qNbPqapdWn18rSuedt1C8MutJbUTvUeIisKXURCyNqCvVR7/BzSaiTmDst5EqD5K
	z4TruRQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeyl7-00000005DAq-1rsN;
	Sat, 19 Dec 2026 18:02:17 +0000
Received: from mail-southcentralusazolkn190130000.outbound.protection.outlook.com ([2a01:111:f403:d10e::] helo=SA9PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeykv-00000005D7A-08zA
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 18:02:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sf9LqBRCJY+gGbgu5S0EBmB42oaZXurjN+d5S8T73jwlGcidwarOvmZMNJfQ20JQDxV08kNa1Q082JHZrUQuGhOZ9Xwg/yPnAa7HJ/v6xr2NkQ4FDoJXwZpAM/9zEX2LEJlyoUyA4EN4VVs2LJxIQeeAYUbAIyOqDZX86eVSQjBoGNOPCq0LitykgvQ0uRizdFO/wg9xtVP3cPQsxjoqpJ6GKtebkNG0xT9/8dLioFm7aFGesbyvBFKOMlkE2jNNS5eznJ/GcrZ5+UiBsP/USA6PibnogMQxUZ4PDNS3tG+9uvV41JfsalrsJoOFd+XeJ0AL4gXLcVJDjDd5RHHsMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XW4tw4u3JCuRrjAFsY/C3e2TFKQaNx4UWLm61HGxRS8=;
 b=yZKcxAcH0DSTqIOy2hq0+WZJwZVsmi6oAL6qhhr6tIo6ERuqi5+kth+BsZiazX07H6WGZUHtSqeokw5JRXJavlxwW0x/QNCsppSIavF1mqkpNEj7Q51c/va27LG5hmezi0inKsVE0sZ0/e3uIuYGxD4Vv1UoHrRmiZx5Zex04PxUhuCFzYnD/pTSbZWdgfYSSYnaVYq1/jnXxd6p1I3r3CIPHiasUWn5FaHAIdkDZxW/4/sgX0ROJ7e/NaRMkA5LYwYkafqxA7Dpsb840ZBnRk7ua9bnZPleTadPBfjRYrPJXlEOiXEhVv23cjDPUys5AfUgrMh1+oYuD5RLLrk4zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XW4tw4u3JCuRrjAFsY/C3e2TFKQaNx4UWLm61HGxRS8=;
 b=f39n+CIMBO8jaGeVfW3lO9fYsJ6Uw4HjpAoBbituvCDQeAEQL7JSw9vEqyfVom0CdjKBHu1kSr7eLQwB6Z+DQSYMRifwYlqJ4vhQ31Mn+JaGr6IiQ0ZUueNI36vMpphtBPSEsAjur62WPBHZZ5Q7P6YxfjE8uqugVffbpMgwsze4mFAvMI7fTNaPuLK/l0LbRJx7tIAyQ2n2cZOqG0anz1SVebOlvX2ITtIcdCn+OfkRCHpuBC3FuA3YMMWWV1MjNvS+tLI2szfAurw/zo2tn6DP4WXNYxxS3U7sSiYHZ1KTO5Am3uJUpu356HeQVVzgkr9Xn6qY9A1/h+nyniAc7g==
Received: from MN2PR02MB6863.namprd02.prod.outlook.com (2603:10b6:208:1d7::20)
 by SA3PR02MB9327.namprd02.prod.outlook.com (2603:10b6:806:31d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sat, 19 Dec
 2026 18:02:00 +0000
Received: from MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53]) by MN2PR02MB6863.namprd02.prod.outlook.com
 ([fe80::da67:fd0f:d96d:ac53%4]) with mapi id 15.21.0709.015; Sat, 19 Dec 2026
 18:01:59 +0000
From: Michael Kelley <mhklinux@outlook.com>
To: Kameron Carr <kameroncarr@linux.microsoft.com>, Haiyang Zhang
	<haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui
	<decui@microsoft.com>, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon
	<will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Mukesh R
	<mrathor@linux.microsoft.com>
CC: "linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2 0/2] arm64: hyperv: Handle hypercall timeouts in CCA
 Realms
Thread-Topic: [PATCH v2 0/2] arm64: hyperv: Handle hypercall timeouts in CCA
 Realms
Thread-Index: AQHdjCJpQ2YBHYGP2UeSjr/GVdwl7bdkrc8g
Date: Sat, 19 Dec 2026 18:01:59 +0000
Message-ID: <MN2PR02MB686311BE04940531214E8230D45B2@MN2PR02MB6863.namprd02.prod.outlook.com>
References: <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
In-Reply-To: <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN2PR02MB6863:EE_|SA3PR02MB9327:EE_
x-ms-office365-filtering-correlation-id: e5551585-4e6f-4ea1-c2e9-08df5dfa2daf
x-microsoft-antispam: BCL:0;ARA:14566002|51005399006|15080799012|8060799015|19110799012|13091999003|8062599012|31061999003|25010399006|24021099003|37011999003|1602099012|40105399003|10035399007|440099028|3412199025|102099032|4302099013;
x-microsoft-antispam-message-info: =?us-ascii?Q?f7w122a15cqdCWHxfem/ydcnneeUtl+fpyXN8bGqFXBrbWGepRbHEi04eue6?=
 =?us-ascii?Q?LBzDx16uBHXK/btJm/QdgDeIvjgR3kBrpw0/zGyh+Que8R5tkP3GojUjvTes?=
 =?us-ascii?Q?/Wev59IzwR1MbXAuvVcRc3/ODbQRebZwdZDUQxjWXLBiCwGDhCDL/rxw7GvV?=
 =?us-ascii?Q?ua6yqguTM9Na85/l7dDA0r/UQut9InSum2FJFJaJSlVv5OAH7KOE0qnLeE+g?=
 =?us-ascii?Q?UXTvGe9elkfgB8m2UwH9x1Hh0ArtkfD4+bW03ApYu2qYrn/g1GYEVsYCNbWL?=
 =?us-ascii?Q?s3YlthH2otkPV0vmjAU1Op0G6Hn0HCTmHHo+qcXTyXDtHx1CDXUNeSN9rN74?=
 =?us-ascii?Q?8GYrmNyB7va5lzykqEAFpQ5avNmo/RUi3Q6SgaPn/vW4RNyBh8wB1zUX0vTT?=
 =?us-ascii?Q?sQRIdhTW1dWINOlzzgkSThDpdEVo5vg5oAzkrBpr41cs2BIbIqYwBkQMcIap?=
 =?us-ascii?Q?LZ6p7i+zVnn7WTQLIM3y4l/9iNWToGL8Mo6C1xMJsVlcu7gCiV4yuMbtFFm6?=
 =?us-ascii?Q?8CI/+l4C2xczoD5FxSu7KdqdRb1PRuot/NsGfTFdxLPxXhyhflOB0q1tBuI1?=
 =?us-ascii?Q?xBJVSWTypEHPrxZLOqWvVIOb3/vcZdjuNTM6rA8Ntq92yD9qHOKxBRKj8tjr?=
 =?us-ascii?Q?8BvP9qnVcYDOqn+RjjV2TDrY2JIFgrEWnih5uL70lXRf1TcCFbZR/Dj4sgLO?=
 =?us-ascii?Q?o/tlglUeWVIfHZSM/Ep86cGZ4m38qiUrLxWiNthShOJkWBt7ZUTmvAuRZ5Wc?=
 =?us-ascii?Q?/JP/ssWJ5TNH2Ayz5P51m5c2pWGcUa9UzzAGV+8VwigiqSt9VjvABR5JGD4o?=
 =?us-ascii?Q?vZbzOEgTdw5KXe9O05FIn1XTO1Jv9oqSouXhFRNtUzcjLI7K4tw0tm2GJALr?=
 =?us-ascii?Q?aHnHL9eA9oQ869lyAWV/aZfZP5yjMO1Aar2Z6/ICDNLwg34enXPiQ9WWO4pj?=
 =?us-ascii?Q?IUTbwQ6u84bmxinEAduD/7fPOd9id40yOj7dlobT2wM6imgNBHC5wdFDkWfo?=
 =?us-ascii?Q?6jhZPr0ZmK7CtokwceCqlf94ZtsxevkhnivClWb9j+q9nJw=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?zWGL1QjxHkLvDIoGzZEvLOoJ4ycKgNRuZ0CO8I70w2NPEWeCeZEKwOpIlJN9?=
 =?us-ascii?Q?wQMN/5/XT2nuKtmg+KDYZ/9nMTHpI9sBzMtrXOnHrjC9yO6O+k7YWyt3eilX?=
 =?us-ascii?Q?euFnZ4CIXXfeAMDI7yURuQeaTqEuOyLZznj7u5k8eB9IiJSmR9GOw/eDnO2/?=
 =?us-ascii?Q?NkmL8rTMZtuEOBZ7+oPrDsaEOEbMoW56UlOzh8sWj01Jo062Zq50UMQhtGSz?=
 =?us-ascii?Q?N/wLEaH5bpF4w0ay7JLF6oHLMDh3tnfr2oWoZm7l1Q09LFplBhpwLSGxBOfk?=
 =?us-ascii?Q?EfrZGJK5jtPXnzTs8RwsKPR6EX44mt1MWYdRY45gcHWp1eV4rLn6UtzSjxk6?=
 =?us-ascii?Q?NiLDVdmS7Yj2vnt4mDuH1w1yDsYcCzA608z3PwFEbQPgiVeNv3qyFWOl9jIk?=
 =?us-ascii?Q?reibIJvo/TiwjjI2Vi1h5M0o43FCks/LdH65qqOKePJkbYEQ7kq1LufqdnQb?=
 =?us-ascii?Q?HhRi678I+H5Yz8j+XlOtjLLoYAY+mSUxGX1/wrgiwX7iSbui8PkkE4KNDFdd?=
 =?us-ascii?Q?YdLPduY4nzlySriZkurBjsoDj3UH0bdW68W0Q02u66ekDfZCvPksTkTolj1q?=
 =?us-ascii?Q?w4TjfL/meHgOWvNN6HMNT3VC4E0BpR70Ix6Yyo9JgmqtrQZuZZ/qDe5EcVLo?=
 =?us-ascii?Q?PUHV02LI3kNq4bsD7QLIudQKmVT8zLP8ZbsFt7u/dLdrlZBOLQwXjb3HY0eL?=
 =?us-ascii?Q?Ownb9nhpo7sD8kcbf8wmnqtsY6dGNE5doin7WeoQE1umNfhR3bP4rL0GOonl?=
 =?us-ascii?Q?p2SU7Ue5T/ULSOZ2fQm8etkih38rHD2WvOFpDuPJog6yFJ7GsVQAcsxoKoIg?=
 =?us-ascii?Q?v69HZxJmjZUzC4Sg2pOI773GPyJVo7iF6StK2eLrAUv9JL7UDlh9AW2Gateb?=
 =?us-ascii?Q?l/Bn7u8a+w/FUbRwtX/YEhxLBX5wwXU//82dBov9Ez5tElvv7J5bdeFUUTKX?=
 =?us-ascii?Q?2Wu8YF1Z4oB9oqNG/BMyyHoQlf/52fyZQI3/2arY3vWcRZZpT+UOoTuiNrod?=
 =?us-ascii?Q?Z1Dy2yizF4hin2quehW25/EGzeJ5BHrbWM/Of6Nal9PCwJlb4xL7KnGS7A8f?=
 =?us-ascii?Q?1JsdZs0xs0XTdzOqaXnAC67WNYmkHPeVSjSKiUauw7MBbvUn5tnSIFfWZAha?=
 =?us-ascii?Q?6ForY3Kap9VC4/NIVWse/J7KpWY0UNVX06oeBpahOFLWW3DpKZXZ9NuPyNsS?=
 =?us-ascii?Q?v2ovCOoZrS+3QjTIT6LAiWnZkc59dsqt7gDigsQGnNE+JHFekZ045bwZhMTa?=
 =?us-ascii?Q?OWNU/YdzC+rEiVaQ7l0ptZzqBzPsqedR5jQ/LmGNbrgCnAJZcUjVjtLw8pHr?=
 =?us-ascii?Q?W8T1kbLiaHf9SvulvuRM69y4E3RHj2MSuFmcveVQTI943q0w4dluRw1rjRBw?=
 =?us-ascii?Q?4L1Vgpo=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR02MB6863.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: e5551585-4e6f-4ea1-c2e9-08df5dfa2daf
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 18:01:59.9087
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR02MB9327
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_100205_093583_EFE753B4 
X-CRM114-Status: GOOD (  16.11  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kameron Carr <kameroncarr@linux.microsoft.com> Sent: Monday, December=
 14, 2026 3:25 PM
>=20
> On a CoCo VM, Hyper-V cannot transparently restart a long-running
> hypercall, so it returns HV_STATUS_TIMEOUT and the guest must reissue
> the hypercall.=20

The converse here, of course, is that for normal VMs, HV_STATUS_TIMEOUT
is never returned because of Hypercall Continuation (as described in the
TLFS). For normal arm64 VMs, hypercalls are done with the HVC instruction.
Has anyone confirmed with the Hyper-V team that Hypercall Continuation
works for arm64 with HVC-invoked hypercalls? That TLFS section isn't
tagged with "x86/x64" like some other sections, so it seems like it could
and should work, but I just wondered.

Michael

> Mukesh's series [1] handled this for SEV-SNP and TDX
> guests without a paravisor. This series handles the same scenario for
> Arm CCA Realms, building off Mukesh's series.
>=20
> Patch 1 consolidates every Realm hypercall through a single helper, and
> patch 2 implements the timeout handling.
>=20
> This patch was tested by booting a Realm on Cobalt 200. However, I did
> not do anything to force a hypercall timeout.
>=20
> [1] https://lore.kernel.org/linux-hyperv/20261204025836.3855312-1-
> mrathor@linux.microsoft.com/
>=20
> ---
> Changes in v2:
> - Add Signed-off-by
> - Link to v1: https://patch.msgid.link/20261214-hv-rsi-hypercall-timeout-=
v1-0-
> 28251500a552@linux.microsoft.com
>=20
> ---
> Kameron Carr (2):
>       arm64: hyperv: Use a single helper for all hypercalls in CCA Realms
>       arm64: hyperv: Handle hypercall timeouts in CCA Realms
>=20
>  arch/arm64/hyperv/hv_core.c | 61 ++++++++++++++++++++++++++++++++++-----=
--
> ----
>  1 file changed, 46 insertions(+), 15 deletions(-)
> ---
> base-commit: 2218f28a6552ef8f3a155f3f07b75d2a1e31f06d
> change-id: 20261210-hv-rsi-hypercall-timeout-1efc8fa54972
> prerequisite-message-id: <20261204025836.3855312-1-
> mrathor@linux.microsoft.com>
> prerequisite-patch-id: 8cfcb23f4e7560bea0e98b6ee6b32c4e62a46cea
> prerequisite-patch-id: 3acbf47bb139104070b89d0db3e33124cf5252f2
> prerequisite-patch-id: 0f8bcedc2907a48c928e5dca78b2100eb9c96694
>=20


