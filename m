Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC211606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qm2Vs11E;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HpRxQX5R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IxAWqpki34N26bTkqXdvEzz/PC1cKXRUfKrHZBCjWTQ=; b=Qm2Vs11EwSuz8YPAIUYDXSt+G8
	kWydFo2KWM9eNsY6f7ZR746cjHST9UapKmIVAuZ5bi/UdfVByn2nO0PmrwSVGq3gyn8Xh5aSuw2l2
	0Ft8jyANChsNx9RwAgDatJd/T5KvBSljxpja4zFjgwkiet8/YjYrjxuNy61fWfJM51kb4aUa7YoZK
	0i1Ib0yifx+FYrCkXNch1wpjak40slJAhSmt2+Bz4yMGoIrrRcPPxotnx/VgT9IURrpPYsrff9BBx
	MOkVcPyfD187qtvMLcyCGLCMNiUGX+BqalTxnDTRB6FWiV1Hx9aSREnD9lAz8pxETmRM2ZAuAwmyK
	MdIw/RvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1hv-00000006kyn-2zV6;
	Mon, 14 Dec 2026 08:46:55 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1hr-00000006kyM-23p8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:46:53 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BF80A1A1AA0;
	Mon, 14 Dec 2026 08:46:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 74BA960223;
	Mon, 14 Dec 2026 08:46:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3EC9B11ED2B26;
	Mon, 14 Dec 2026 09:46:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797238005; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IxAWqpki34N26bTkqXdvEzz/PC1cKXRUfKrHZBCjWTQ=;
	b=HpRxQX5RXirwg3xy9cdi7JsUHoiduzphS5aJLk77DjTTpSLz8esic2A0HfRJkEWJjbQk2O
	j+7Rj2ZzESanLvwPDrlC27R0mdKt8cK/lAzX/ffZSimhBAhxIRgvoN2LNJ9Ty8CA3bC7M4
	kdUIRiVPJNwjbiFqUXhJsAS42qLRCQ9XCAar1LxFiRHfb77tqxIHKN4AgfA1uuZTgXBLG5
	9z1Kw9oE9WZpiYeR57cXisi9yerETZ1wy8F/ABFffociaJ1WeBUEnqByqHBXZ0CUvlEH08
	MDDPg3SirWEmT7STXAD816qbwPTWObMxVM9SgL0yG43v4kZ0rxvlTIUFSHGi7w==
Message-ID: <3ccf3e38ce760c678319a5fe381a6879a6c82a10.camel@bootlin.com>
Subject: Re: [PATCH v11 0/4] ACPI: Add ACPI 6.5 fixed clock support
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>, Stephen Boyd <sboyd@kernel.org>, Brian
 Masney	 <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Russell King <linux@armlinux.org.uk>, Maciej Wieczor-Retman
 <maciej.wieczor-retman@intel.com>,  Pawel Chmielewski
 <pawel.chmielewski@intel.com>, linux-acpi@vger.kernel.org,
 linux-clk@vger.kernel.org, 	linux-arm-kernel@lists.infradead.org,
 acpica-devel@lists.linux.dev, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, gregory.clement@bootlin.com,
 maxime.chevallier@bootlin.com, 	thomas.richard@bootlin.com
Date: Mon, 14 Dec 2026 09:46:37 +0100
In-Reply-To: <CAJZ5v0gEVN3=0vuub+26c-eA30XkDwjdE8moC7uxGkCBr6urjg@mail.gmail.com>
References: <20261211122620.106367-1-paul.cercueil@bootlin.com>
	 <CAJZ5v0gEVN3=0vuub+26c-eA30XkDwjdE8moC7uxGkCBr6urjg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_004651_732470_050FA7F0 
X-CRM114-Status: GOOD (  18.00  )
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

Hi Rafael,

Le vendredi 11 d=C3=A9cembre 2026 =C3=A0 20:06 +0100, Rafael J. Wysocki (In=
tel) a =C3=A9crit=C2=A0:
> On Fri, Dec 11, 2026 at 1:26=E2=80=AFPM Paul Cercueil <paul.cercueil@boot=
lin.com>
> wrote:
> >=20
> > Hi,
> >=20
> > Here's the v11 of my patchset that adds partial support for ACPI 6.5
> > clock resources.
> >=20
> > It addresses comments from the never-happy Sashiko.
>=20
> That still complains about a possible NULL pointer deref in patch 3:
>=20
> https://sashiko.dev/#/patchset/20261211122620.106367-1-paul.cercueil%40bo=
otlin.com
>=20
> Is this real?

It is "real" if you consider a world where it's possible to have a valid st=
ruct
device "dev" pointer where dev_name(dev) =3D=3D NULL. Sashiko seems to find=
 a case
where it could happen but reading the report it does sound like it's blamin=
g my
patchset for preexisting bugs elsewhere.

> > The two parts (clk and ACPI) are needed for client code to just
> > clk_get() the ACPI clocks, but there is no dependency between the two,
> > which means that they can go through different trees if you think it's
> > better this way.
>=20
> Well, I guess it's better to route them together, but then I'd like to
> get a tag on the clk part from someone.
>=20
> Anyway, I think that this has just missed the mark for 7.5 because
> I'll be sending pull requests for it next week and I want stuff to get
> some linux-next coverage before I request it to be pulled.=C2=A0 Sorry
> about that.
>=20
> So please take your time, make Sashiko happy and target 7.6.

Making Sashiko happy is a task in itself, heh.

Ok, I'll hibernate this until next -rc1 then.

Cheers,
-Paul

