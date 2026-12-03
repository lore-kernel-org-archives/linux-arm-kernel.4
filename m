Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAB4606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VCI/Vepm;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=isq5yDwL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CCzku+LKlIm1DVRVwoZbK04YfkQtoBtKt0A+bBwhnNI=; b=VCI/Vepmspo3Qk+b6Wid83Uk2s
	MVBprEgMGL4Q6cTu62Qb6VT4bzcelHlnRHZ5FgIyBi6RunR7c+DvDH3kH7F5w0FBk9X4IOOM9zCA0
	QrP7auvX/ZOUpBNq7N+0SQY9hEuyC9FI/ZDSl0l3vjbYdrNyMmbCtStnE+vwRRT6ftS9UhM82dnnS
	lyigHGBmsIcjALRWp1IZErL4cj3VtVOrubtM1x5QJ1SmSc9uVBX8RMJ9rGNGUy/bOYQNeL3epASnQ
	qjecvQlVlHSdZAMONWxi+hhEjZWibNbjOCs/1qjl6MjZS/wNT9MRMlIMgq4s4lOuAFdY3twWMTn93
	YwJMZ9IA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6U4-0000000EfQx-3kOt;
	Thu, 03 Dec 2026 13:04:24 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6Ty-0000000EfNm-1SB2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:04:23 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BE1454E4185E;
	Thu,  3 Dec 2026 13:04:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 79F79604ED;
	Thu,  3 Dec 2026 13:04:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 85B6411EA1850;
	Thu, 03 Dec 2026 14:04:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796303052; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CCzku+LKlIm1DVRVwoZbK04YfkQtoBtKt0A+bBwhnNI=;
	b=isq5yDwLcwg6AZQys2RzRRo5E3MLnjrEsl5gTVIKX/vw3Z6iiNt65TE3EI8sp0haz9DSHS
	ZCZ7Q9pTYbQBqwBGmgcQTswnYpRde3ORyTqdlf8UN4ZadnSn7iAG2as6B+DdYBQjp+jjSx
	iIUKN2tVbrZ0Y3s1+Nipja1sN7DW4oDE+eAix4Y/V4YKrtFp7CcaJrpKrEcNiGzAebCT+D
	MZXe01n3mFQSwb8UXS2kQPLsAzcPdb6q6JaWdMzKEBIGL8dXaNkKs890VLnMkW1Ge1dqFG
	5ybNhP8EA9lAOIsfuQf1rGgf6gPYPlZprKvduurR4D7fTSvgMxv5I4HD59pZWw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yuti Amonkar <yamonkar@cadence.com>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Andrew Davis <afd@ti.com>,
 Vinod Koul <vkoul@kernel.org>, Chintan Vankar <c-vankar@ti.com>,
 Abhash Kumar Jha <a-kumar2@ti.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Swapnil Jakhade <sjakhade@cadence.com>,
 Siddharth Vadapalli <s-vadapalli@ti.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH 3/4] dt-bindings: phy: cadence-torrent: add phy-mode constants
Date: Thu, 03 Dec 2026 14:04:01 +0100
Message-ID: <h6yGcZFeQv2g2Fo8ZVSGMQ@bootlin.com>
In-Reply-To: <20261203-chirpy-amigurumi-anteater-c5fc45@quoll>
References: <20261120-phy-cadence-torrent-ng-v1-0-da2db7125cd7@bootlin.com>
 <8vihTUc0Sjqm4gFwtZkB5w@bootlin.com>
 <20261203-chirpy-amigurumi-anteater-c5fc45@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_050418_525360_B061D910 
X-CRM114-Status: GOOD (  21.11  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, December 3, 2026 at 12:14=E2=80=AFPM, Krzysztof Kozlowski wrot=
e:
> On Tue, Nov 24, 2026 at 05:41:19PM +0100, Benjamin Robin wrote:
> > > >=20
> > > > These constants are used by the new Cadence Torrent PHY driver and
> > > > are referenced by the `cdns,phy-mode` property of the Cadence Torre=
nt
> > > > PHY binding to select the PHY mode.
> > >=20
> > > That's obvious, explain why you are duplicating phy type instead.
> >=20
> > You are right, the commit message needs improvement.
> >=20
> > Any guidance on how you would like these options represented in the
> > binding would be much appreciated as I am not entirely sure about the
> > best approach myself.
>=20
> This looks like duplicating phy-tpe. It is does not, needs reasoning why
> it does not. If it does, it needs to stop duplicating or explain why
> upstream would like to have this duplication.

This is not duplicating the phy-type (at least I am not trying to do that).
The goal is to be able to configure the speed of the PHY (or some other
HW settings).

In v2 (which has quite a lot of issues that I introduced accidentally
during the refactoring, sorry about that), the commit message that I
improved looks like this [1].
The QSGMII mode was removed, since that "speed" can be represented by
an existing phy-type.

As explain in the previous email above:

The Torrent PHY supports multiple standards: PCIe, USB, SATA, XAUI and
SGMII, ... For some of them, additional configuration options exist:

=2D USB:
  We need to know the I/O supply voltage (1.1 V or 1.2 V), since it
  affects the TX full-swing magnitude multiplier configuration for the
  USB TX/RX pad supply.

  The link can also be limited to Gen 1 speed (5 Gb/s SuperSpeed)
  instead of Gen 2 (10 Gb/s SuperSpeed+) to reduce power, which is why
  the option is named "LP" (low power).

=2D SATA:
  The PHY supports SATA Gen 1 (1.5 Gb/s), Gen 2 (3.0 Gb/s) and Gen 3
  (6.0 Gb/s). The link can also be limited to Gen 2 to reduces power.

=2D XAUI:
  The link can be configured to 1X only (3.125 Gb/s lane rate),
  dropping the 2X rate (6.25 Gb/s), again to reduce power.

=2D SGMII:
  The link can be "overclocked" to 2500BASE-X (called SGMII+ in the
  user guide) instead of 1Gbps.
=20
[1] https://lore.kernel.org/all/20261202-phy-cadence-torrent-ng-v2-4-0b4933=
87347b@bootlin.com/

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com




