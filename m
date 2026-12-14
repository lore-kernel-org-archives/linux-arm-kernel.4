Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D96606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 03:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LE15OJLW;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=rUP2EYTC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oBBOIXSz9msJp/x8mWAsTFNjXs2m229kPjMOLEdEoZA=; b=LE15OJLWR2i42mfuKeOMAJuFS+
	xgRYKFQjUUIOTYcL9aXtX5+IV8EGuXRRMQtiheZE4TTnLIuBcORXkkSr6RJVFGkyBGy6tqs4UHTvX
	RRWKsYCWqr9LnYl5LmApBGTu09vi3tj9dPpTs+ifT44bjLqLMRSd5rr4tkoBbN9n7Rl+YmkmiEszM
	jotK7pv2tIEokbPd/FLz6xsKilvY4Ti/kaPAE4SZHwD4gEtleUNrxAosVcry5wf+R7FCLYnPvdW3y
	kGjoH9amq4DqVPOMqCjiMgg4XzY4+t1qG/5DQZ21J6xD9+Um0z41wjfqeHZaVkQtE982oTAX/By8y
	1PmDlDzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwc3-000000066su-29yN;
	Mon, 14 Dec 2026 03:20:31 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwc0-000000066sV-0KEW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 03:20:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z6BpKz/rkk0xbBb0ytBIgcjL1yNKL1u/uePMtyASpyyFUkO4YEXA2EFkyYN818ifFxjgUaE38Ti37bvoo8J3R6E1TXFjHpZoTSejHRxkYTYpBUfNs86dZUF/mOKzmHTiGpC8XRNQXKmZ0yfa/QQB1qm+EF523nzmWNa7Rcb/PiNFc4Mrl4x4RdMVPbAslNLTSs7YEGCwJm93M4hAElEScOP2U4HnLH4vT0Vo38nTtNrJREzktg9ox9dNUoC7uPNhtLmYnPJ8RTfXT8y8BSPUcI8a17AN7504tRzWjX0ITJPN9ayXCh/7gP7Uhwby0bMK7KqnmD9OdosgY2kt0DW9lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oBBOIXSz9msJp/x8mWAsTFNjXs2m229kPjMOLEdEoZA=;
 b=EXg9vzkXgQ4aYF/Y0cdX2RRwbKxc5wl3tFk8d4xyaBUW4i4pt+uCl+9VH7S8yMalMRwuvP1/caWlmMccqZNX5ExRZF3umo0tulRxa6WhW6GcZsJSLgWgC7VOqlCjUeJV78mnBG0+Xu5TkMLhvizdXLABmIZ0zdXydkbnu2e+nui5ufpjcbg1w2Z9V6zbgh7wlqY6TKV0eefZF+TnoeprxBVNVzTvIeiMIkqLBQZFIayWYgFVMWbKIApZ3hDkKpZlcFcnxoA+KBipPybbct6b77j9I2ZYgHrEV1fLk6DV17G13W2C4dt2yvYa5RD5A6PmsFuF9hA1RmVs0aFmoOh9gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oBBOIXSz9msJp/x8mWAsTFNjXs2m229kPjMOLEdEoZA=;
 b=rUP2EYTC1E09ibcGgmpRtt2A3dbcsKpMPqgaOQyj8Ol2BbimOeT3rWO947QM+MI02GJLUiVrcHK3eW0eUSoc64sgPNFjzAzjdp8/fogMWGtwRPysgNlL+2ObvIWURRQ9XF/ph7Ba5f02lv/TlOVMG3LaVUHGs4DErGetowD+CPQ=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by AM7PR08MB5462.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 03:20:21 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 03:20:21 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>
CC: Oliver Upton <oupton@kernel.org>, nd <nd@arm.com>, Sascha Bischoff
	<Sascha.Bischoff@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Joey
 Gouly <Joey.Gouly@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, Zenghui
 Yu <yuzenghui@huawei.com>, Fuad Tabba <fuad.tabba@linux.dev>, Steffen Eiden
	<seiden@linux.ibm.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "kvmarm@lists.linux.dev"
	<kvmarm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-rt-devel@lists.linux.dev"
	<linux-rt-devel@lists.linux.dev>
Subject: RE: [PATCH v3 1/3] KVM: arm64: Give the host timer interrupts a
 separate lockdep class
Thread-Topic: [PATCH v3 1/3] KVM: arm64: Give the host timer interrupts a
 separate lockdep class
Thread-Index: AQHdiulcvCoTgiFMnEqQXKb1OSbIw7dbGfoAgAC3vzA=
Date: Mon, 14 Dec 2026 03:20:21 +0000
Message-ID: <AS2PR08MB9786959E3B6B9B8D24187B4FF7502@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261213100043.741587-1-justin.he@arm.com>
	<20261213100043.741587-2-justin.he@arm.com> <878q1tnqd1.wl-maz@kernel.org>
In-Reply-To: <878q1tnqd1.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS2PR08MB9786:EE_|AM7PR08MB5462:EE_
x-ms-publictraffictype: Email
client-request-id: ff17b1a3-3f6e-43c1-8c8c-4f63a827f0dc
request-id: 690bb830-a3a3-4127-08b0-08df59912f79
x-ms-office365-filtering-correlation-id: 690bb830-a3a3-4127-08b0-08df59912f79
nodisclaimer: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|6133799003|11063799006|4143699003;
x-microsoft-antispam-message-info: FZj7sY8OJdt13wOpWUa7hx6uX1lR7mbDV0qy8G4YO6LePRHNIzMQpYdbFNgen51QggGAaW31libVOfM6kroWV0iDRNacWJeeQcQUi3s9RyPaKORFcsJNfK5d+INuJcNkPElTCfj4Duo2neFOmXsgEBFRIf2gm/E4cmw65hb6iq3v3zKds0n3/SIl2s5esIS7PZqz0BzJm4z2rs+/nu4JeKVndpbqK1EZVPscLiw14sFZzRERkHPVrMVVcyqcKouH37Sw/97cv27W8dgZ7A7BsK+4S256fRliuMM3m7XvSnEqnYdb6M6rwhe8qyJWg5Tsr/puowS6MAY/Lr+VTFf5feVlKlAhKqBRYUAmGgdlqqtyVhROEVioxd8Dr6TwYZ4c5xabr+1QlENGnVVyQw/lMEIByipOvIxo8i/RM1tybRLxHfsracf1rVDu5t6i3uqOOLCYWlzR1fVaOsJf90M+dsoy5oW9d4ALG0aRTs8AnVED2hpZVLQJhH0VqcSiHwBKAgIgHP1gkUT+nm23liZU+IV9J/BhTdyINkQ404ypdiMvGt93GgNPtmBQuNz/Mzf5AQQ4Xe/pAEgIj4nIWdqcqfnow8TqiEDZIPIaV/WNxD4CRm4tfWSV5+mtLSr5YEZJNpr5IeVZ1j5FcaWEVFopo6xoJUTcokddWfRiOUH/GIiaj/vszogQp+bTsBMbUlXCvvyD/DXWF57iH8NWTv9GuBpIQx5jFlwsZUqec5Df6KM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(6133799003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?nXWaPBU3SGWrKFdP8H8Jrqj9kHl8Z7EryQGA4FI2DBxF1aVabbswZK/g/d?=
 =?iso-8859-1?Q?BmSarsMHUspGOPkzdq7uW9foUKhj/yOPii474zZDAR5804OBBuizKj4PZY?=
 =?iso-8859-1?Q?4qCPXpUpB8DhUR2Pa2ZlTEVEGb09QuF2vHODhKPheWUe9zoRnLrYYXBsn0?=
 =?iso-8859-1?Q?mVvYOyOB5DIlFKyCRFJ/LeSD5ZY3BWaUa2E4pJSXX1QBiLoKFcdroxYlyR?=
 =?iso-8859-1?Q?Dj5dlgRUJ33TiuXO8KZzw7XC+dZ362RzukgB9lht2CoQzWvRGhlhBpFy1q?=
 =?iso-8859-1?Q?L0RxbWThBoChNgCn1MS5GgLXdAC1LQUdeB7qj9T35l1q+4+EtQ1WZ18CzJ?=
 =?iso-8859-1?Q?YwkGGpHkZFyduGhPUnlh/Vf7Gz7+MFZpoRG1v9cmY9eehbi8cFgHMJ7saD?=
 =?iso-8859-1?Q?hsvMc6ZLmyWZPiDS1+QTyOtFLx006NK2YQsh01CK5RKEaDzwukBmCYBCcZ?=
 =?iso-8859-1?Q?aMBTY8Prnu54A5HQrvAFeihNgqU/x1PioVI/rUKYS1LxtdQZdDVrXjZaNK?=
 =?iso-8859-1?Q?0bl3617wNJHTwFkzcBjioRVWXj3u3KoUumSg1RwoprqYDja9nosuS308M/?=
 =?iso-8859-1?Q?Xtme0DnwRlWhv20cS85hEtZaq3kHIZA+EylXcMmEo9FQk0gyKsNhvpPkJ4?=
 =?iso-8859-1?Q?Acijin2Qwsb97bZxkGq9wuuudHaNnwZRvnXbHpiwqpJ9c9ed6fum4/kuh3?=
 =?iso-8859-1?Q?6lrLCjDofSQgcMBVBd5r8YJBBxjp+L4W8m1vciv8k3+Xo8DQVE7oZwhFs4?=
 =?iso-8859-1?Q?hGrshAUrHooPvPsiLw1mqoRydTEw+D9lp7QLa0IWS3jw+UJbTrA4nPm5ei?=
 =?iso-8859-1?Q?hwtaWKPTavxyPLW6kcEBm4lJAXtqP9/F9cBZNULpbICiHPtQV3YoyrKw42?=
 =?iso-8859-1?Q?1VvcwskTD3vKJ+/7aMGpRsmUi7UZmDkBZI06LVO+MiJkLoIwY152EazKU0?=
 =?iso-8859-1?Q?Jcexf2ZpV5Xswb7IYOtvcDf5INhX2//PzFeaje+HL11HF8PuBPyGEWc0uh?=
 =?iso-8859-1?Q?CMa5F0tZHQH7SBgTyHpcYugnaZv9pxOZXZ8wc7QFOftCwbmSyBI7y0Upha?=
 =?iso-8859-1?Q?k+o3qqrRJHKnCz1CHKxfz9oondB0hZm1DKP0/R8LrnlVsZlEFZ8psEE1ho?=
 =?iso-8859-1?Q?zd4xBUKIO1WLSGrn54JXelG/8M6ZzTkD/m62QpuDTvvEeglaTDGhm0FxMA?=
 =?iso-8859-1?Q?O80eR4h87wq4xo6I14QgOyCM1eA1WO4E+IEGrobLB5xENLph98d42tJiB7?=
 =?iso-8859-1?Q?jkNlCw53p/ewaD0i9T11vM+BzrHxqhXMYwUSYqvG6BxZCjRuUD3btDX/GQ?=
 =?iso-8859-1?Q?P3j+s7vdc6qrBsAXzcge0/r90tLKXmGhZI1gMgfNgHpTyLz5r3hznFz3S/?=
 =?iso-8859-1?Q?vXUQrIfJ3F/bxcxj+yBgbUbEtVQV4Ou0oTzzoQcS8FAA12I9zofXWp2FyX?=
 =?iso-8859-1?Q?K6mQJu9LPUR6jbsyw5ChCCYeKx/9bwEcLSalt6TkrcWn6Max8Shno2Ku/Y?=
 =?iso-8859-1?Q?1j3xF9anOULdhK1RR3WT2fJDum1r3XKU2C692pqRcHu10cPdDgAaiztTNq?=
 =?iso-8859-1?Q?ee8a/910ZXI1rhMnt82/cxZFl1vOVos/QgoeeiAvcgTt8KwKlRtoN7H62i?=
 =?iso-8859-1?Q?NZV0SQn/EXF/w44ifbmJ58O+Ty6QDCDrHz2qyYBcJtuGTBc5izKXZMXg0u?=
 =?iso-8859-1?Q?AsAb30kBbZ/vBgGOavK/pMwYTUM5S3VHymR1Bpl+WSITJlNkYpG0/vhGgE?=
 =?iso-8859-1?Q?J0LRuRdIHMUaNoEjdia1sLXo+m/6j8IQPI8svXHIWulWgQeWFTOJHcOICY?=
 =?iso-8859-1?Q?c0t4LQ6kAgSPpPtYE7PqibSJducrYxmTliSCEjUfrjgT7/pGphzG?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR08MB9786.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 690bb830-a3a3-4127-08b0-08df59912f79
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 03:20:21.1431
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: n7k3xs5NHeq9PyVr6DtWA0eHlyxMTyffCMEPWY0zpgAISAL9JcNgzVUwkrfMZymJ/jCHw+v6o8P2bbiV7/oD0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR08MB5462
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_192028_227720_23E8667D 
X-CRM114-Status: GOOD (  13.57  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marc,

> -----Original Message-----
> From: Marc Zyngier <maz@kernel.org>
[...]
> > For a GICv5 guest, kvm_timer_vcpu_put() takes the host timer IRQ's
> > descriptor lock under the runqueue lock. The descriptor shares a lockde=
p
> > class with device IRQs. An affinity change on a bnxt IRQ can queue
>=20
> What is a "bnxt IRQ"?
>=20

I used the Broadcom bnxt driver as an example because it registers
an IRQ affinity notifier. In my reproducer, I registered a notifier
on a UART IRQ.

> > notifier work under its descriptor lock, closing this cycle in lockdep:
> >
> >   rq->__lock -> desc->lock -> pool->lock -> p->pi_lock -> rq->__lock
> >
> > The timer PPIs have fixed affinity and no IRQ thread to wake. Give them
> > their own lockdep class in kvm_irq_init().
>=20
> Honestly, this commit message makes no sense. What is the relationship
> between taking the PPI desc_lock to clear the active state and some
> random device IRQ changing affinity?=20

On sched-out, KVM takes the timer PPI's desc->lock while holding
rq->__lock. When the UART IRQ changes affinity, the IRQ core queues
notifier work while holding the UART IRQ's desc->lock. Queuing the
work can wake a worker and take p->pi_lock.

The two descriptor locks share the same class (irq_desc_lock_class).
So lockdep combines the two paths and sees a cycle through
p->pi_lock back to rq->__lock. The timer PPI has fixed affinity,
so it can't trigger that notifier.

> Why is it something that needs to
> change in the KVM subsystem? Why aren't other GIC implementations
> affected?
>=20

Only the GICv5 path clears the host timer PPIs' active state in
kvm_timer_vcpu_put(). At that point the scheduler still holds
rq->__lock. On earlier GICs, KVM updates the active state on
sched-in, after finish_lock_switch() drops rq->__lock.

KVM already knows which PPIs it uses for the timers. Giving them
a separate lock class in kvm_irq_init() leaves all other per-CPU
IRQs alone.

I'll explain this in the commit message.


___=A0
Best Regards,
Jia He (Justin)


