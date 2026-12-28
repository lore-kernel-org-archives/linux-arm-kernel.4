Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0AE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 19:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HqTKqMDR;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=o+EofN07
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AyK2WyFaaiQpPpamxZLGPKml+fjDJJO+pGISBAFNLCo=; b=HqTKqMDRp7C+HT
	7yTikIjMySWbDQo/GncoPUo+g28zsisFWx+ddG2KOdv38ANR3BXIJDvAFFoVh2EzfBA4iDcKCEIP9
	hMsO5+//Zm0oX343w0/vGKCr1RI0NgDwYm+evmfU5bGqvnSV1hwwx6NcgHPPkM9pYy6Q8e1E0fjP7
	9yJd17mvyb20mHh5nbFbnOuZAV2VCM7Qcln2GkcgVH2j+jpGMciT3u6nZrNJxrmO2AUiPV1yXa5W0
	ig66hXuoy9WDl2cPhQNjg0CQVLiuAlavp1EBl65TL0y21bIiKRQ4U4cf1uGtQFs8Ia8YzsqqtVCip
	wTiTh9vG80/NVnJj54OA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGXi-00000002muZ-0O4m;
	Mon, 28 Dec 2026 19:38:02 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGXf-00000002mu7-14FC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 19:38:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=AyK2WyFaaiQpPpamxZLGPKml+fjDJJO+pGISBAFNLCo=; t=1798486679; x=1799696279; 
	b=o+EofN07wr15xZ0sHQwliRlti/GW6CjDW5PvLAdpUakXdI3BUarU175XGCWhLSzGjfGKYxyTpvm
	qzqtKTUQ8WtgYsILLpMsCsi7reWepbhHbFRlICMG9QP3wpncRx2J2v0ItNvefKjO3uHk2t5SQPoak
	lB6I0TQIYrfIH4z2tkK1bXNOdiNPgNU5KazTJaRDj6vyrxm5TzBWDCtCayEihv8GR8lctcOfzwUt6
	38sYApoKHsQh74poJeYRvGDc0v8Ywa0gX2NWwNKeS9U7dcTJGXdmdlabWB3JDHBnp4uGb/Xz3L9zb
	Nu1XPbiXxoCQ4+rbyS7nZZJJv6aNUJ7B0c/w==;
Date: Mon, 28 Dec 2026 20:36:29 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Luka Panio <lukapanio@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, Jingoo
 Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, Griffin
 Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Helge
 Deller <deller@gmx.de>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
 <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>,
 junjie.cao@linux.dev, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261228203629.32880cc8@kemnade.info>
In-Reply-To: <20261228173355.56119-1-lukapanio@gmail.com>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
	<20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info>
	<179681574315.43862.5332645907446183833@kernel.org>
	<20261216153239.4107a2ef@kemnade.info>
	<20261228173355.56119-1-lukapanio@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_113759_310136_CF0A7A20 
X-CRM114-Status: GOOD (  19.75  )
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 18:33:55 +0100
Luka Panio <lukapanio@gmail.com> wrote:

> On Wed, 16 Dec 2026 15:32:39 +0100, Andreas Kemnade wrote:
> > hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
> > end mess up with the parallel submission of two drivers for the same chip?
> >
> > In general before doing anything else, do your review comments indicate that
> > you are fine with having two separate drivers for AW99703/6? Looking at the
> > diffstat for adding AW99703 support to the AW99706 deos not look like much
> > similarity.  
> 
> Some context for Lee, since the two series were never linked on this
> thread: I posted a separate AW99703 driver in October [1], and Daniel

And you are replying on a separate AW99703 driver, I wrote in parallel.

I have put /* backlight aw99703 at 0x36 */
in the dts hoping that that will help me get notified if someone submits
a driver. But no tool picks up that.

> asked for it to be folded into aw99706 instead [2]. The result is v2 of
> "backlight: aw99706: Add Awinic AW99703 support" [3], which Andreas
> tested on the Kobo Clara 2e and gave his Tested-by for. Both series add
> the same compatible and the same awinic,aw99703.yaml.
> 
> Andreas is right that the register maps indeed have little in common, which is
> why most of the AW99703 part is per-chip data. What the two chips share
> is the rest: probe, HWEN and supply handling, DT parsing, the brightness
> write and the enable logic, and the fixes that go with them (the chip ID
> read before HWEN, the initial state fix Andreas sent).
> 
One bit to enable, two brightness registers (with a different bit count on both
chips), one gpio to enable, probably a lot of chips share that.

> Lee, Daniel: please tell which way  you want it, and Andreas and I will settle on one series.
> 
Yes, in the end it is you doing big part of the maintenance work there... 

Regards,
Andreas

