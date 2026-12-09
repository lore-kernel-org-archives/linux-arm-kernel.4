Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08377606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TwGQwEUX;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2AZOfrFl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QkghnhgvqKQ6c2/sNPj7cIvG+XrgsWiDdE8QRIPG7hc=; b=TwGQwEUX9VpISxW0F2ztWT/sws
	qzX2Hw0RSbL7gB5OYHFgpaiDlvX6mZ5v6yoYsrtW2ENOpybTwPdqasBMnyYIaUXpNThcinOvHhjsW
	tJCUR0DQdyTv9VB1OYalAGEzUqpSDKmRjbwPjgBPMXzN3OnQvbA9bgzLrDEa+R25/58PEs5Uzgjyr
	tv8UiOqRNqeZxU7UeD0rYHNUQkNFKzhBqofIMcB/B+iFfn5N6iaUolmxgWs5yFobV/aKQWyWRnPxD
	dNrvjrAlFtLxTvoevHKS/0BdBRdntNNdmCv9dYm2RMZtE0FiIz1qHwlL+zp+eUic8v2AMPdJWKVk0
	owzeX10g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDSb-0000000BIuy-1SPY;
	Wed, 09 Dec 2026 08:55:37 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDRK-0000000BIjL-2YkK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:55:34 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EF8D7C08CA3;
	Wed,  9 Dec 2026 08:54:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EFE68601DE;
	Wed,  9 Dec 2026 08:54:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A4AC211ED06B8;
	Wed, 09 Dec 2026 09:54:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796806446; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=QkghnhgvqKQ6c2/sNPj7cIvG+XrgsWiDdE8QRIPG7hc=;
	b=2AZOfrFlpPTcCvSVqePLiyFJ3VM1ixHzTZbO9qEXz4Mjhw4KCAHU8XUp2lB8AAqHrKMoSR
	UtogcLbBL9pn9I/QfxO/YRF+7dJG11jg/58SyRNIVZjvcgZNZs4hg04jI6vCtLIy/eguO/
	3PlFNvYjsKCI5atYlObxxfqd27JenuCha4cY/m1UITmSsDb3XAd58d/7GRH/xdmSLVt39r
	Jbj4H86GhCXrFw0doFg98AFjQL/jNLG17AaV7DDTf8UPns5xDIqHqcbn/LkFNEKKbxJr4B
	7AlPr0mmhu8kYDC9skIqlSiQGjgI+BLY72qy1yEHkU0PCwgUYjbeChH9pkoJSw==
Message-ID: <368be45940b59fbe2dfe97a0611c4715317300a6.camel@bootlin.com>
Subject: Re: [PATCH v6 2/2] mailbox: marvell-mhu: add Marvell MHU driver
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Petazzoni	 <thomas.petazzoni@bootlin.com>,
 Sunil Kovvuri Goutham <sgoutham@marvell.com>, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	gregory.clement@bootlin.com,
 maxime.chevallier@bootlin.com, 	thomas.richard@bootlin.com, George Cherian
 <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Date: Wed, 09 Dec 2026 09:53:58 +0100
In-Reply-To: <20261207-peach-penguin-of-triumph-0afcbf@quoll>
References: <20261203161314.150563-1-paul.cercueil@bootlin.com>
	 <20261203161314.150563-2-paul.cercueil@bootlin.com>
	 <20261207-peach-penguin-of-triumph-0afcbf@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_005419_061772_84D4581D 
X-CRM114-Status: GOOD (  21.55  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

Le lundi 07 d=C3=A9cembre 2026 =C3=A0 04:47 +0100, Krzysztof Kozlowski a =
=C3=A9crit=C2=A0:
> On Thu, Dec 03, 2026 at 05:13:14PM +0100, Paul Cercueil wrote:
> > v2:
> > =C2=A0- Add Kconfig dependency on PCI
> > =C2=A0- Order includes properly
> > =C2=A0- Remove duplicated macros
> > =C2=A0- Pass a pointer to the "mhu" variable to mrvl_mhu_setup_irq(), i=
nstead
> > =C2=A0=C2=A0 of getting it from drvdata. Then we don't even need to set=
 drvdata.
> > =C2=A0- Use devm functions unconditionally. This fixes an issue where
> > =C2=A0=C2=A0 pci_free_irq_vectors() was called while IRQs were still in=
 place.
> > =C2=A0=C2=A0 It also allows to drop mrvl_mhu_remove().
> > =C2=A0- Use pcim_iomap_region() instead of pcim_request_region() +
> > =C2=A0=C2=A0 pcim_iomap().
> > =C2=A0- Enable IRQ in .startup(), disable it in .shutdown().
> > =C2=A0- ACK the IRQ after calling mbox_chan_received_data()
> > =C2=A0- Fix register used for polling TX done
> > =C2=A0- Clean up macros
> > ---
> > =C2=A0MAINTAINERS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +
> > =C2=A0drivers/mailbox/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=
=A0 11 ++
> > =C2=A0drivers/mailbox/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=
=A0 2 +
> > =C2=A0drivers/mailbox/marvell_mhu.c | 237 +++++++++++++++++++++++++++++=
+++++
> > =C2=A04 files changed, 251 insertions(+)
> > =C2=A0create mode 100644 drivers/mailbox/marvell_mhu.c
> >=20
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 8f6f98acc8fc..06c49bef8390 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -15830,6 +15830,7 @@ M:	Sujeet Baranwal <sbaranwal@marvell.com>
> > =C2=A0M:	George Cherian <gcherian@marvell.com>
> > =C2=A0S:	Maintained
> > =C2=A0F:	Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> > +F:	drivers/mailbox/marvell_mhu.c
>=20
> You nominated other people as maintainers, so please get their Acks on
> this that they have capacity/time to maintain the driver.
>=20
> > =C2=A0
> > =C2=A0MARVELL MV643XX ETHERNET DRIVER
> > =C2=A0M:	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
> > diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
> > index ab869769e278..62744399cdb8 100644
> > --- a/drivers/mailbox/Kconfig
> > +++ b/drivers/mailbox/Kconfig
> > @@ -195,6 +195,17 @@ config MAILBOX_TEST
> > =C2=A0	=C2=A0 Test client to help with testing new Controller driver
> > =C2=A0	=C2=A0 implementations.
> > =C2=A0
> > +config MARVELL_MHU
> > +	tristate "Marvell Message Handling Unit"
> > +	depends on (ARM64 || COMPILE_TEST) && 64BIT
>=20
> ARM64 || (COMPILE_TEST && 64BIT)
>=20
> The other way is confusing... but what exactly is needed here from
> 64-bit for compile test?

readq() is only defined on 64-bit.

Cheers,
-Paul

