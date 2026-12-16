Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC4B606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zaa9xbNz;
	dkim=pass (1024-bit key, unprotected) header.d=tesla.com header.i=@tesla.com header.a=rsa-sha256 header.s=selector1 header.b=ImrWDlLq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I3K0YdzpG6GwGtP0g5IfGnARRDK6CCVYA2OpJ/EHXK0=; b=Zaa9xbNzzBaLHu0pt7u1y2wdCK
	Toj34Ra3sfYV8ctfSf45BJbQN8Hn84lU2U/us1rh0+g6hEU5Y9vLv+AZQQoXORHdBNlb0y2bIb2gV
	u9W2fLw7jXjw0bPpgFCanDChzx0wh6aiMoQ/MCEzSzi8S+aVPM/K8yrvRZImtlfDWr1oaBp6uD6iG
	b2k7FTaZZ1+xsjSlqwjWPl36T33GymAoGlZDmMACF3Ep5h8O5BXaicuLHogCZoK2nQBY1AmZRb273
	kvK5hXVPCG0y6DYWCxwGUETf6d3eK/eNkR+zNQFYwKmAObvLgM+y03hEuGeyUHi/6dLbD/KoEOeyE
	XxVk8OjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkxS-0000000D4t5-2WIC;
	Wed, 16 Dec 2026 09:05:58 +0000
Received: from mail-westusazlp170120002.outbound.protection.outlook.com ([2a01:111:f403:c001::2] helo=SJ2PR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkxH-0000000D4jY-0nBP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:05:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eXS6x9ihe0TnhmWe8q3rG9vkb5QVsMF+Ee3JyUND2RyD74JuFG+DI4fhiHyDas9vZGiRWOM8UDmFdPQ4C0myQrn4YcOHq7zIAneHEMyp6JJrnUREE8942vffZnb+0ARnoPdRMZIDlp8EUDFDdvW0g1zof61D7xWIVbAVvXkRNdk6gXIooPl1nOUwic+tMH7fCQHtdY2q299HZj+M/NvKeOH8eR+z6F3LzYJxukAZBqvBSScKMkNiSlTcC5/VmGfcVov/aOnaUx1ahlHG3jBO3MfokFSV06BVoacygCgkz2ixNCmUvP0bFvdngKTaq3f5hv3hGstiFBS8zL8QDCOxug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I3K0YdzpG6GwGtP0g5IfGnARRDK6CCVYA2OpJ/EHXK0=;
 b=MuJM118rcyN94hpEg0DBxiY1sCp90uvl4RrkckaCTbu4+0uExOZseUSSsnWFcFNruJDmrKPA5HtI+ja0B6Aws74yHIuknXa8pMwgf5Mj6haPqOyPT7q30QkTeUFxtwuqoh2sfOZJ+lgErZasEfx8Cli1vDdtItFmXq1iTShgilYAZZ3NK7y3VPelHHetDLrbz13OyTTKPBrG2fFVvg2lhr2/Sh+B9vnDql8084dES7ZwBJM3IR/UCQJw+jU2gfAiTd9OCAvT8ZQssXupklQ9vfTwKso6BdF4JuK67J4Oxe1Bu2QRr1YNdorvCekdeR53H12q+FZWwwk5jn4VeQxwgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=tesla.com; dmarc=pass action=none header.from=tesla.com;
 dkim=pass header.d=tesla.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tesla.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I3K0YdzpG6GwGtP0g5IfGnARRDK6CCVYA2OpJ/EHXK0=;
 b=ImrWDlLq6uCmvASLqXsrMpIItmiWHgPTpm0BlJ8SN40omXGRSckdzDm87VO8arXswBnrL5KWJtEYK49gjucTgVcrqeUBNOJQw8Jyr3HqjqUUFw1RyWr4j/tSp2HssxrmWqqc7rJaSlxonXunr0iLg6kINyh/wLw1+jLBIoZSOSU=
Received: from BN7PPF175DB1016.namprd16.prod.outlook.com
 (2603:10b6:40f:fc02::706) by CO6PR16MB4019.namprd16.prod.outlook.com
 (2603:10b6:303:a1::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 09:05:42 +0000
Received: from BN7PPF175DB1016.namprd16.prod.outlook.com
 ([fe80::2cdd:b03b:e52f:13ce]) by BN7PPF175DB1016.namprd16.prod.outlook.com
 ([fe80::2cdd:b03b:e52f:13ce%8]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 09:05:42 +0000
From: Charlie Jenkins <charjenkins@tesla.com>
To: Catalin Marinas <catalin.marinas@arm.com>
CC: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Qiao
 Zhou <qiaozhou@asrmicro.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] arm64: traps: release die_lock before oops_exit()
Thread-Topic: [PATCH] arm64: traps: release die_lock before oops_exit()
Thread-Index: AQHdjEaQHhomak6+IEmZBYEqzIfiLLdeTqWAgAESDYA=
Date: Wed, 16 Dec 2026 09:05:42 +0000
Message-ID: <ayJUZQRCmVFr2zho@LUSHFWLN903JX.teslamotors.com>
References: <20261214-die_locks-v1-1-c73dc4f83c0c@tesla.com>
 <ayFugStZolegSapD@arm.com>
In-Reply-To: <ayFugStZolegSapD@arm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=tesla.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN7PPF175DB1016:EE_|CO6PR16MB4019:EE_
x-ms-office365-filtering-correlation-id: bae54545-d80f-4dab-8d95-08df5b53c329
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261022105027099003|261021121427099003|261021123027099003|261021135927099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|6133799003|5023799004|56012099006|11063799006|4143699003|3023799007;
x-microsoft-antispam-message-info: wWcFhpiui6bioiwh7J/1Y2DW8AQ7I2mV8fEUR4TiRu2XWBO5s5SRHokEF2hY+Mw5BdT7Wx/FmzxMLobZnWOiZEdeJhYRKyL0/qR5XQ5BZwJYsNpLB9LN4ShBXPUKxvvLSmUsi4BJaHaYydNqAjwHSb3NQ1aUXiwgLP+xRwhSbB2ehWB/Fb3uX3WzL79ThIl0N6aLRYF5rzdaELIa+ETBEjXjUvHG3t9RmP0tLjsFVm8RYASMQ3v4x40Mgw6VaN+koibeDbSyH1i2jqUhTHSK423Nee2GjLHLYFjnqE1GDyvCb+K5UbcpHYUBEz8SDBwyP/0nudakLheJKzcRf6k7r0vp/KsQCdmte/kVBw97i0+LDimdJJdeNxcjHADPO+tABj4PGUU/Bgk9LhSOrtxnbFPFHwUQZj7j6iMEUWkBUIj9xj46NLbjgcO5OkkbBrdIU83GOfw2R+1+EkqHGfdJ0RQZz6f0Iivyimeb34ZywdSHgWEFCfsRFeuWubsMpngAZ2uI02SwzlJeFmRhcayVp1WBlxXrIhWQSlRVby/3lq2g/qjKvT3ndrOn+kaNG28I6Uc1vgzQRo/LH1TQEqJHt1Jfirfxe7ctfslpBS71e5GWm4403u42J30TU+sp8b+Oc26sLR2Hv4FMpUCtR1/JZRnWlqelA7EV1VdCRGQqTJSjR/3FzPuZE876zc5+jXqStMarUUFQAAN5oWx5KzRum6F1bY0VXFDNDNzQUPqUaP8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN7PPF175DB1016.namprd16.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261021135927099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(5023799004)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?E1JaM14CFsvsnfnwf1Nz5TwDrFvyjnEwaNmN3f5YgsALHmbiKC6D/JRJVpvR?=
 =?us-ascii?Q?HG3wu+jKW1ktLSK1qbnYiQMYKDFrCsZoZxyosWsEoFNtWffUqqE72nPN915G?=
 =?us-ascii?Q?VGVWJ5boAT4pbDShknvBYNf13WfEd7KzFNbh61BWuJJrwnUce45VfyIoObLd?=
 =?us-ascii?Q?+V1WvcAddby+OcAyytEJErstl+Ekh8QMorWzHQf5o8rW7X1c6uF8rbFqgnIF?=
 =?us-ascii?Q?JM0aUTMpj3+R4vJM+nlD2CSXNfxVuDm0W2mVd86mVQXIYawTGCo7ib7k6MXZ?=
 =?us-ascii?Q?e6w+mRk6WL5FIw2hvWUROON45no9QIjfnGUqnffCmjazqlD2tbkrknBugJL4?=
 =?us-ascii?Q?+7lpB9MeprigOkJXLyEcrxK0qvM/HXPYhuxlJK/eTipfy6qMQiQwFFYj7eRk?=
 =?us-ascii?Q?97RYzlQTc/Ru6eBBxSb20cDJvSBz3YUCxcEiwuXkevRtpO+Pf3sQGQQLtgrj?=
 =?us-ascii?Q?tg3JfyEhENnGV5R9uLnI+cAFBK3Xz4m2Fx0BvVKKcpWgAus10eCLXrI0l3rv?=
 =?us-ascii?Q?5mVEk+yaM58h4kqhn5dsH5C8NgAy+HPwHPgCCtLqqxlZ3j8nJRlihYXxNwyr?=
 =?us-ascii?Q?AnXWKswdj9dypVpYKSxIBO3zoRyjYkBJ0DhrjrL2kk8eN5nFnEWwovU89gfB?=
 =?us-ascii?Q?BXoroadv+rFJwy16gD4F6hkpgMKZnlQEDvNUILwTlwS0SWcaEYXHJBSg5WjR?=
 =?us-ascii?Q?8LRe32MS3YIJ1Arv61uAnfBvndHeA8BMDZ52ete6jfdyNrkg1/bKEJpL59dy?=
 =?us-ascii?Q?zDXn3/nY6zHA9QlwjocYkv+3A8LU4AqCQsgYt4/sQXUMxybgx+OXssE5JR7j?=
 =?us-ascii?Q?vgjjorSb8oIJCRR31Xk4EV2BfwS1W1Y/o+sBYM/6js8YUBb3WTWXBZ41sqUI?=
 =?us-ascii?Q?8oiw4dHRjj+sPEmlfQBGXu8icTePqz2wk46JOkJb1d2YTMwdiZGDptPBtSAS?=
 =?us-ascii?Q?Lhi9QBIngGAQdAz4fvvAko4WjDVLzqQ06d2MjYcEPj9nwycm0gQfjZQnAb6z?=
 =?us-ascii?Q?PKFjLhNk3a1X71q3IwzkhsYYYL+B3PhsDmv9Wk/67Prb922d/OM6RFac1a1y?=
 =?us-ascii?Q?NrWEFyM+R6j8FXkh3a08x1aTFv3L24mFRH1vBWE/C1UWqiAHFscj+ZURhJWW?=
 =?us-ascii?Q?5U/UFcyoAhdk4RvVIDX7FxD3FCYG2wijKHSwoLuFQatQJmHS2r+2csCdYcvc?=
 =?us-ascii?Q?sYC4MgLAtloLRP8q69kwcj5g6mzAxJClTivmXoFvKh6ZSjzDg6jmcRrTO1p+?=
 =?us-ascii?Q?9g29aylcrOB8aJOtjIuZRA0A71N8Wzf2HvpUIgn38euuymBF4wxIrS7kSW2y?=
 =?us-ascii?Q?bCprd5Ml9sDXlePameYWEdRdfAj/8+kCyzTrl08c0StEIQ7GgRtjG9iV8m0h?=
 =?us-ascii?Q?ZEtWlWM79Y2XvJ276gknQil3KwSpvm+lNCbqSn9QT/rQilbOs8MJSz2/SlHh?=
 =?us-ascii?Q?HVFJiO/4FGr0abmoVa1DBNypjD/NtAM7h3/RNjYfjF+fG85AdjwNKhY803Du?=
 =?us-ascii?Q?occlKSPU2PxFv5Splt7TKEOM4O/4DMsnHOs/zkX/ug9uZxfP74sIgXbtmZ5j?=
 =?us-ascii?Q?aM9CZUe3td1uwbdS4Rau/Obv/6/AhI/u9k9Kvzq9wFEz1rHd1WxXH969kMlY?=
 =?us-ascii?Q?WxHA/rWsnEJx0E7jRZRREfjumrtlB2bMrLBCzPvTcK8BaGvCyIGWRYYUuoI9?=
 =?us-ascii?Q?luxTHYpgS93N+dNMaXa/pzgVPw1qGkYPAGbOZ1T8nflRVI7h?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <EEFE49AA0B01134BA57E3FC15642B13E@namprd16.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: tesla.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN7PPF175DB1016.namprd16.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bae54545-d80f-4dab-8d95-08df5b53c329
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 09:05:42.4410
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 9026c5f4-86d0-4b9f-bd39-b7d4d0fb4674
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FoQQFalVfUUzJGVwZwVgWDjtQOW6BdLUn6Dga0p9ilhGUlGSZ/p3vfTjrUMEAEvpxewerfKcqusKvx7V11+xoA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR16MB4019
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_010547_503547_2959E1F8 
X-CRM114-Status: GOOD (  27.91  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 04:44:49PM +0000, Catalin Marinas wrote:
> On Mon, Dec 14, 2026 at 07:44:09PM -0800, Charlie Jenkins via B4 Relay wr=
ote:
> > From: Charlie Jenkins <charjenkins@tesla.com>
> >=20
> > die_lock serializes oops reporting so that concurrent oopses on
> > different CPUs do not interleave their __die() output. Commit
> > 6f44a0bacb79 ("arm64: traps: disable irq in die()") extended the locked=
,
> > IRQs-off region to cover the panic() calls, which also moved oops_exit(=
)
> > under die_lock.
> >=20
> > oops_exit() runs the kmsg dumpers. If one of them takes a synchronous
> > exception, die() is re-entered on the same CPU and deadlocks on the
> > die_lock it already holds, with IRQs disabled. The original oops is
> > never dumped in this case.
> >=20
> > Nothing in oops_exit() needs die_lock.
> >=20
> > Drop die_lock after add_taint() and before oops_exit(), but keep IRQs
> > disabled until the end of die() so that panic() is still called with
> > IRQs off.
> >=20
> > Fixes: 6f44a0bacb79 ("arm64: traps: disable irq in die()")
> > Signed-off-by: Charlie Jenkins <charjenkins@tesla.com>
> > ---
> >  arch/arm64/kernel/traps.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> >=20
> > diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
> > index d6391ab20db38..409c99331e9c0 100644
> > --- a/arch/arm64/kernel/traps.c
> > +++ b/arch/arm64/kernel/traps.c
> > @@ -221,6 +221,7 @@ void die(const char *str, struct pt_regs *regs, lon=
g err)
> > =20
> >  	bust_spinlocks(0);
> >  	add_taint(TAINT_DIE, LOCKDEP_NOW_UNRELIABLE);
> > +	raw_spin_unlock(&die_lock);
> >  	oops_exit();
> > =20
> >  	if (in_interrupt())
> > @@ -228,7 +229,7 @@ void die(const char *str, struct pt_regs *regs, lon=
g err)
> >  	if (panic_on_oops)
> >  		panic("%s: Fatal exception", str);
> > =20
> > -	raw_spin_unlock_irqrestore(&die_lock, flags);
> > +	local_irq_restore(flags);
>=20
> It looks correct and matches what x86 does (releasing die_lock before
> oops_exit()), so:
>=20
> Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
>=20
> However, I think there is pstore_dump() that can deadlock down the line
> with such recursion. Other dumpers like mtdoops_do_dump() have some
> recursion check. Which dumper did you use to test this?

Yeah, pstore_dump() can deadlock and this change does not fix that. I did
actually hit this with pstore_dump() faulting during deflate, but because o=
f
the die_lock spinning, the oops from that fault was never printed.

To test this change in isolation, I used this little toy dumper that oopses=
:

// SPDX-License-Identifier: GPL-2.0
#include <linux/module.h>
#include <linux/kmsg_dump.h>

static void fault_dump(struct kmsg_dumper *dumper,
                       struct kmsg_dump_detail *detail)
{
        pr_emerg("fault_dumper: faulting inside kmsg dumper\n");
        *(volatile int *)NULL =3D 0;
}

static struct kmsg_dumper fault_dumper =3D {
        .dump =3D fault_dump,
        .max_reason =3D KMSG_DUMP_OOPS,
};

static int __init fault_dumper_init(void)
{
        return kmsg_dump_register(&fault_dumper);
}

static void __exit fault_dumper_exit(void)
{
        kmsg_dump_unregister(&fault_dumper);
}

module_init(fault_dumper_init);
module_exit(fault_dumper_exit);
MODULE_LICENSE("GPL");

- Charlie

>=20
> --=20
> Catalin=

