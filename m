Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4DD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 14:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L0nwjGrm;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vrsld4xS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3ybILdKxm0QMWVmkdeXHohjywUGjIO9WT/gIDWk6KsU=; b=L0nwjGrmbC2nouvrO7QjdZMWgv
	LVjwbX9wMf6vXR9opCWiEK4PtT0R2/KaR8R9tyLtK0HFFfdCQf0O6MojbSXNNwdS1acAkqV9K6uz8
	ix4HHUvRGQI6IE4rRMspmGEWrWT5BK53zPDwFQ6e3Z34OOTEoINwOZAUU/BDuy1YgHAvSe92/G4Qg
	1j/MFI6V02L2ZS9swz0tGijLaubXR8gPhpEpHpO56WDccccX+5eTodxHThEFpm70S9I50Y/bNqJDY
	pVWUkpFpOgmQNvr7Tg/nslSTA5CdW9Ue3U2DLJWkQ4gfrR42xzbWYBeOM9caLv95K0pAceHkhNGI3
	tsJkQLPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlih-0000000Boly-12AK;
	Wed, 02 Dec 2026 14:54:07 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlid-0000000Bokv-46tl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 14:54:05 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9EEDCC01332;
	Wed,  2 Dec 2026 14:54:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6F4CA6075F;
	Wed,  2 Dec 2026 14:54:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B871011EA19BC;
	Wed, 02 Dec 2026 15:53:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796223239; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3ybILdKxm0QMWVmkdeXHohjywUGjIO9WT/gIDWk6KsU=;
	b=vrsld4xSwcq9jP+XBIde0uIXqQWHQaIyKVBE0VAsQLeC2byuBbdDTmk6GsIbIiN43sKZEF
	rEfdBQ5ow+21I8ycYXl+nqdfIUgT+g9oHA0Jk354clhp7p+Ibzwo8fUvaV13rzUVsLrvHU
	DkrOzRu3K0Inf294KZCxjEYWgjJF2PQt5MH5+S/A9410XneCr1xifQGfmoH/moTVyjy+Ja
	Lsgsu7jMlW8iw7oz/gyhpiWg8HpbZeHGH1G9HGQZAfORJgA6Rc3bBKjEgNWmaTPpFRjXBf
	crfayVvBt1Y1SPfkDyHQdlRDV/iiw3gFPZoPTLNlRZD29paDeVtgmvf+U//B5Q==
Message-ID: <c5179c8d6d56b43ba802067c376658596ffb98f9.camel@bootlin.com>
Subject: Re: [PATCH v5 1/2] dt-bindings: mailbox: add Marvell MHU
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Petazzoni	 <thomas.petazzoni@bootlin.com>,
 Sunil Kovvuri Goutham <sgoutham@marvell.com>, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, George Cherian	
 <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Date: Wed, 02 Dec 2026 15:53:53 +0100
In-Reply-To: <20261202-greedy-ubiquitous-muskrat-0d42f9@quoll>
References: <20261201112804.92793-1-paul.cercueil@bootlin.com>
	 <20261202-greedy-ubiquitous-muskrat-0d42f9@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_065404_168888_5E22586A 
X-CRM114-Status: GOOD (  23.37  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

Le mercredi 02 d=C3=A9cembre 2026 =C3=A0 15:35 +0100, Krzysztof Kozlowski a=
 =C3=A9crit=C2=A0:
> On Tue, Dec 01, 2026 at 12:28:03PM +0100, Paul Cercueil wrote:
> > From: George Cherian <gcherian@marvell.com>
> >=20
> > Marvell Message Handling Unit is a mailbox controller present in
> > Marvell OcteonTx and OcteonTX2 SoC family.
> >=20
> > Signed-off-by: George Cherian <gcherian@marvell.com>
> > Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
> > Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
> > Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> > ---
> >=20
> > v5: Add a marvell,mhu base string, since the MHU units in the
> > =C2=A0=C2=A0=C2=A0 OcteonTX/TX2/CN10K are basically the same thing, or =
maybe even the
> > =C2=A0=C2=A0=C2=A0 exact same thing.
> >=20
> > v3-v4: No change
> >=20
> > v2:
> > =C2=A0- Fix binding path in MAINTAINERS file
> > =C2=A0- Move MAINTAINERS entry so that it's in alphabetical order
> > =C2=A0- Fix formatting of DT example
> > ---
> > =C2=A0.../bindings/mailbox/marvell,mhu.yaml=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 | 63 +++++++++++++++++++
> > =C2=A0MAINTAINERS=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 |=C2=A0 6 ++
> > =C2=A02 files changed, 69 insertions(+)
> > =C2=A0create mode 100644
> > Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> >=20
> > diff --git a/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> > b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> > new file mode 100644
> > index 000000000000..43f1d5fa5b4c
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> > @@ -0,0 +1,63 @@
> > +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/mailbox/marvell,mhu.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: Marvell Message Handling Unit
> > +
> > +maintainers:
> > +=C2=A0 - Sujeet Baranwal <sbaranwal@marvell.com>
> > +=C2=A0 - George Cherian <gcherian@marvell.com>
> > +
> > +description:
> > +=C2=A0 The Control-Processors Cluster (CPC) provides Arm-platform spec=
ification
> > +=C2=A0 entities for managing the system. One of the CPC processors is =
the System
> > +=C2=A0 Control Processor (SCP). The SCP is responsible, among others, =
for
> > booting
> > +=C2=A0 the chip, clock and power initialization, controlling power con=
sumption
> > +=C2=A0 through DVFS, monitoring temperature sensors and controlling AV=
S. The
> > SCP,
> > +=C2=A0 as each XCP, contains mailboxes for software-to-software commun=
ications.
> > +=C2=A0 Mailbox writes cause an interrupt to the local XCP core or to t=
he AP.
> > +=C2=A0 This driver exposes AP-SCP Message Handling Unit to the system,=
 providing
> > +=C2=A0 the mailbox communication mechanism to the system, with the int=
ention
> > +=C2=A0 of plugging into the SCMI framework. It is designed to work wit=
h Marvell
> > +=C2=A0 OcteonTX and OcteonTX2-based platforms.
> > +=C2=A0 The mailbox has no other usage than SCMI communication. In case=
 of
> > +=C2=A0 configurations running without SCMI support it should be disabl=
ed.
> > +
> > +properties:
> > +=C2=A0 compatible:
> > +=C2=A0=C2=A0=C2=A0 items:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - enum:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - marvell,octeo=
ntx-mhu
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - marvell,octeo=
ntx2-mhu
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - marvell,cn10-=
mhu
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: marvell,mhu
>=20
> No, compatibility between marvell,octeontx2-mhu and
> marvell,octeontx-mhu, and most likely marvell,cn10-mhu.

Well I'm not sure what you mean then.

I only have the CN10K doc so I can't guarantee that the IPs are exactly the
same, hence why I used three different compatible strings with the same bas=
e
string.

Cheers,
-Paul

