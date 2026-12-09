Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14225606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PpdijY2X;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1ubqNml1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e9RDEW+ZOEzG2p6n3af8kVU+pDu2J4dmymGLSUG2+Kg=; b=PpdijY2XIuSqLmU4qY4NR1JfQW
	zqWKN8M/3FFUG2Rf782VuVOMr5LAldUxgwPrAqB/E/7IpbTAM56TbXziotNhTd6UhG9CG2UTHjEAt
	IDvIZMFrSDARuyxKg/F3j2CTy8+Fp5TfP37m6aAHOGu7iv4Y+Gk1/2bW142LhHvaNUJm2jm628whB
	GUt/vQQhxFOxq4nZVQN/LKc5TiekfbO7kr5L4NGSGt49PB75AibnOizPaHmCMiE31CBjCtuxQeMwt
	sVFTjwgDonBVZ4EcfkH+8Cnl7TgNyLnlOfh5pQLccmWjuU8u+BAp5+jzzEUr7WsF+Hep/N4vpTwrk
	e5p7Ecnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEXo-0000000BUQs-3jkB;
	Wed, 09 Dec 2026 10:05:04 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEXj-0000000BUNp-3VWA;
	Wed, 09 Dec 2026 10:05:03 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0C4974E41921;
	Wed,  9 Dec 2026 10:04:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CEB53601DE;
	Wed,  9 Dec 2026 10:04:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5263311ED091F;
	Wed, 09 Dec 2026 11:04:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796810695; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=e9RDEW+ZOEzG2p6n3af8kVU+pDu2J4dmymGLSUG2+Kg=;
	b=1ubqNml17J0Ee7srz3TXnRcA0NYEnKN/gWTRcKJO7wDDPCLfJmBV4zuvEHOVU7iy9Df0pI
	xu0G4PGUS0vr9pGP3C710ijBoX82PT6Ti8k1Q7FRFWstI1BZQsU/RlyF09iwCP1GNA64Eq
	SJODRz7/q43zTTLdve2F93YXjxVvucRejNH1T/gD27OGr7OF2iiWlfY1cGlZaJyIH9yFjy
	ujUnU3Y75nCzu/eDxKR/CZeYrgCmQQWPrKwEqKvnUzyd4XGMtGJo1T47s6XZ54LcTNqBXv
	/e0fF3ioQmlIRxbEfnJP+6KINF4bGIyLDuvxL/4yAe9qnhB+hKuhkdONZBqeJg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Siddharth Vadapalli <s-vadapalli@ti.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, Andrew Davis <afd@ti.com>
Cc: thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>,
 Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 08/22] phy: cadence-torrent: replace regmap with readw/writew
Date: Wed, 09 Dec 2026 11:04:44 +0100
Message-ID: <TJ9YXe4GQTmYiJkPA9bYMw@bootlin.com>
In-Reply-To: <919e5c25-2075-4f42-8796-18eb0807dfa2@ti.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-8-0b493387347b@bootlin.com>
 <919e5c25-2075-4f42-8796-18eb0807dfa2@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_020501_543941_7679352C 
X-CRM114-Status: GOOD (  27.48  )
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

On Tuesday, December 8, 2026 at 7:11=E2=80=AFPM, Andrew Davis wrote:
> On 12/2/26 9:08 AM, Benjamin Robin wrote:
> > Drop the regmap and regmap_field abstractions in favour of direct
> > memory-mapped access to the PHY registers. The 16-bit CDB register
> > blocks and the 32-bit DisplayPort PHY registers are all placed at fixed
> > offsets (initialized from compatible configuration), so the regmap laye=
r,
> > its configuration tables and the custom read/write callbacks only add
> > unnecessary indirection.
> >=20
>=20
> While I welcome a good philosophical debate on the line between
> "useful abstraction" and "unnecessary indirection", regmap is well
> established to be in the former.
>=20
> You may save a few lines by re-implementing all the same helpers
> and doing raw read/writes directly, but you lose standardization.
> Regmap can handle the fixed offsets you mention just the same.

Hello,
I agree that regmap provides a standard interface; however, it is really
not convenient to use in this case, for the following reasons:
 - regmap_read() returns an unsigned int by value, whereas in our case
   we want a u16. So we cannot use directly the regmap api to assign the
   read value to an u16, a wrapper is necessary.
 - We need to allocate the regmap structures, which adds unnecessary
   allocations (roughly 632 bytes by regmap) and complexity behind the
   scene.

So, to solve the first "issue", we would still need a utility
function that wraps the regmap read, as was already the case in the
original driver.

The old driver already has the following wrappers: cdns_torrent_phy_write,
cdns_torrent_phy_read, cdns_torrent_dp_write, and cdns_torrent_dp_read.

=46or example, the cdns_torrent_phy_read() function when called execute:

cdns_torrent_phy_read()
 \-- regmap_read()
     \-- _regmap_read() with lock taken
         \-- ...
             \-- cdns_regmap_read()
                 \-- readw()

This was simplified to:

cdns_torrent_phy_read()
 \-- readw()

Note: In our case we don't need to take a lock for each access since
there is already a lock taken at device and phy level.

Because of the various indirection with regmap, it was harder for my point
of view to read and understand what was the driver doing.

Overall, from my point of view, the usage of regmap does not simplify the
driver. A simple readw() or readl() is far simpler and easier to understand.
And as you said it also save a few lines of code.
=20
> > Introduce two helpers to describe the register map:
> >=20
> > - struct tp_reg_base, describing a register block (its __iomem base,
> >    the register-offset shift and the block offset), used for whole
> >    register accesses;
> > - struct tp_reg_field, describing a single register bit-field (its
> >    address and mask), used for the read-modify-write field accesses.
> >=20
> > Add the matching low-level helpers tp_reg_read()/tp_reg_write(),
> > tp_reg_set_bits()/tp_reg_clear_bits(), tp_reg_field_read()/
> > tp_reg_field_write() and tp_reg_dptx_read()/tp_reg_dptx_write(), which
> > use readl()/writel() for the 32-bit DisplayPort registers. Regmap-based
> > polling (regmap_field_read_poll_timeout) is replaced by
> > readl_poll_timeout().
> >=20
> > Each access is traced with dev_dbg to aid validation of the driver.
> >=20
> > Set up the blocks and fields in tp_reg_bases_init() and
> > tp_reg_fields_init(), replacing the previous devm_regmap_* and
> > regmap_field_alloc() calls. The refclk clock structures are now embedded
> > in struct tp_data, removing the need to allocate regmap structures.
> >=20
> > No functional change intended.
> >=20
> > Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> > ---
>=20


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com




