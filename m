Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985FC606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rsf4Ms7A;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JoalfXji
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Bj2jpyg+RBBo8qzPG3yvuQVfHtbw5G4Jqn7q8jY8FoM=; b=Rsf4Ms7A8RkNLok/pkcfdzJiTK
	9FZv79yTYm0ArNz4LTV3t4cc0quJ7G8rEMg1WtAT88P4YgoaiUMNiKy78WxM40Uep7HXcwAt45jzE
	Ohx/WSJZG/rO4Mbj/7VEfM/NvIPPTl+Px4IMfwqniPRkWZAlCKszem/QyOCKvoyHp05TD6zMNxC7N
	EdTEjoe6A9T10a/5uVheLGNJQ1GTl9kcWyf5w38IRyK4hLln4fg094qkug0oIESl2SvPU3cQ/UQ8n
	ltYwqes75n3UyOEgSmFK38jvkUZ03RMdD8HuDsGn0f4Lw8nCwba4Ee7F/SfKa2CnIfs4v5sNSdEJs
	8HR7xXdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGBP-0000000BuV9-0MBW;
	Wed, 09 Dec 2026 11:50:03 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGAc-0000000BuQw-0MK5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:49:59 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B10631A19D1;
	Wed,  9 Dec 2026 11:49:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 85976601DE;
	Wed,  9 Dec 2026 11:49:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AB20911ED0027;
	Wed, 09 Dec 2026 12:49:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796816945; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Bj2jpyg+RBBo8qzPG3yvuQVfHtbw5G4Jqn7q8jY8FoM=;
	b=JoalfXjiwqQUfsrmTYynNeNwz0JT0g1xR4QMAORLw1zMF/IqYetCu1w1Nv+Y4gjfIQs0dO
	Zg/4qFZyVNk1n+6Ah66nLLw1ipZmrgU/T6/Yl3BKDu3RdfFmOSiZJBdOXz7UIGQ2+HNwdS
	bSzaPTIxw2DoReJ94JkLeFCxFjipea3g17ZPXja8jQ9qH+PdSDf9czbv8fceQV56o7t/9L
	xbTkJ2haGCp7jwxXfXKEVCX3BF114J6j8laDo7f5xgqZsmZD7JfBzY5C9u0jmVXoUOtfpS
	uIuupfjJhjwH1JjfL4POugW0atBLuZBilOs3qj0S7Id8mMT/j4LI1Zx/hscD+g==
Message-ID: <9174f8ce8cdc222b0c6a665cffedaae7a8e56886.camel@bootlin.com>
Subject: Re: [PATCH v6 1/2] dt-bindings: mailbox: add Marvell MHU
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Petazzoni	 <thomas.petazzoni@bootlin.com>,
 Sunil Kovvuri Goutham <sgoutham@marvell.com>, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	gregory.clement@bootlin.com,
 maxime.chevallier@bootlin.com, 	thomas.richard@bootlin.com, George Cherian
 <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Date: Wed, 09 Dec 2026 12:48:58 +0100
In-Reply-To: <20261207-flawless-maize-koala-ed92b7@quoll>
References: <20261203161314.150563-1-paul.cercueil@bootlin.com>
	 <20261207-flawless-maize-koala-ed92b7@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_034933_717787_366447CC 
X-CRM114-Status: GOOD (  12.67  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

Le lundi 07 d=C3=A9cembre 2026 =C3=A0 04:48 +0100, Krzysztof Kozlowski a =
=C3=A9crit=C2=A0:
> On Thu, Dec 03, 2026 at 05:13:13PM +0100, Paul Cercueil wrote:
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
> > v6: Make OcteonTX2/CN10K fall back to OcteonTX
> >=20
>=20
> Binding looks fine in general, however Sashiko has valid comments.

Sashiko complains (among other things) that I don't have the device_type =
=3D "pci"
property. If I add it, then I also need to add a compatible string based on=
 the
PCI vendor/product ID, or the dtbs/binding check will fail.

In that case should I use the PCI ID compatible string as the base string l=
ike
this?

properties:
  compatible:
    items:
      - enum:
          - marvell,octeontx-mhu
          - marvell,octeontx2-mhu
          - marvell,cn10-mhu
      - const: pci177d,a067

Cheers,
-Paul

