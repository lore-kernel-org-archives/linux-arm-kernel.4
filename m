Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81883606A337
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aXIvDyx7;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=VBbBP5if
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TriOyPpNg15wGGjaiEFF+YnSdMpm49haIOe5D75ytNE=; b=aXIvDyx7gH2tPp
	gVd2BHm9aFA3VXogw/Revf+Eqzm+3ut4qnTyncG8ud5kvCELirqpzULJsMAPS35M65TxQl6nYpVfh
	c5o0IC8cbia87o3L80Na2mCGJFm+1EN22jzb0sG6cJ//++hFx/b9nxEpFZZ2nGcLjtASQWCLO11se
	4ZCkSj6VqSsIyadxgstjUlX458igqmtaYs+t9Fn/z3IdqevpjGIbLCltEmlCxRctorvVhH/L0mbQT
	umf8Kra/JTiKhRQrRO6ujW8NBc4Y1gD9C0bDrfQbM/TWqqrsHsxFQFRsOOn6ISIYvEhJ2ofszM8Xd
	SZagjJn4G36m/t43uDsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIlx-00000006RMZ-1ehk;
	Sun, 20 Dec 2026 15:24:29 +0000
Received: from mail-244116.protonmail.ch ([109.224.244.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIlt-00000006RLA-3sbL
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:24:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797780262; x=1798039462;
	bh=TriOyPpNg15wGGjaiEFF+YnSdMpm49haIOe5D75ytNE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VBbBP5ifZwy/KLKFenst5QsUdl4114EXSHC6u3C7fUZVZnrvIYZXqaN1vm6WteOFg
	 fz1B1z3bFuO4zyUR0GpgFNe3OUhSjb0hqQ+F6HVT90XLSxGCZ3GM1yQXDKEcbpsIXd
	 26vN5C7zGC3/eP4PJ0R6oucJTSoo1D/CowwvafI6Oil66kKL/XH2Yqan+HiWeDY/xE
	 AKVLSNMiGgRS+IP6tuKojvV4BlQ5ARrc+pJBotsOGkM1higjMJJUWLvQmlAXrhSBFM
	 3iEr6ZIfOIU6dGV+G83pb/WVev/EPgJlHRQ9khXmWo3Y35ApYaxaLMfhAMyojzv3pR
	 j0pREi42xbjiw==
Date: Sun, 20 Dec 2026 15:24:14 +0000
To: Jonathan Cameron <jic23@kernel.org>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>, David Lechner <dlechner@baylibre.com>, =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Zhiyong Tao <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 3/4] iio: adc: mt6577_auxadc: convert driver to modern APIs
Message-ID: <Biipqfs19eKDlLpQe4s04uCltEVR0mt8w7GH4qoFKiE_2dGoxUWCcOPgPgyD_JKYcphoReUy97Prla6bsQHjrHZmgw0Oy8gsOt27Z-gqDbg=@protonmail.com>
In-Reply-To: <20261220151525.30f92d68@jic23-hlaptop>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com> <20261219-6768-adc-v1-3-6f05e5eb6d37@protonmail.com> <20261220151525.30f92d68@jic23-hlaptop>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: ee7bee1ded15fb135bd093757a4c72a67f099191
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_072426_126535_03185E26 
X-CRM114-Status: GOOD (  13.20  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jonathan,

On Sunday, December 20th, 2026 at 5:15 PM, Jonathan Cameron <jic23@kernel.o=
rg> wrote:

> On Sat, 19 Dec 2026 17:04:59 +0200
> Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org> wro=
te:
>=20
> > From: Roman Vivchar <rva333@protonmail.com>
> >
> > This driver already partially uses devm_* APIs, except the mutex, which
> > is initialized with mutex_init() and never destroyed. Replace it with
> > devm_mutex_init for additional debugging features. Also replace manual
> > locking with guard() macro to get rid of goto and return error in-place=
.
> > Finally, replace &pdev->dev boilerplate with local 'dev' variable.
> >
> > Signed-off-by: Roman Vivchar <rva333@protonmail.com>
>=20
> There seem to be several different types of change in here.
> Generally for that we would break them up into individual patches with
> one per type of change.
>
> Here that would be one for the guard() usage + refactoring that enables
> and one for the local variable dev.  Fine to role the devm_mutex_init()
> into that second one to reduce churn.

This driver looks pretty small to split refactoring. If you prefer
separate patches anyway, I'll split this into (1) guard() and
(2) devm_mutex_init() + dev variable.

Best regards,
Roman

