Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED7C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 11:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CJQCnUdo;
	dkim=pass (1024-bit key) header.d=xff.cz header.i=@xff.cz header.a=rsa-sha256 header.s=mail header.b=Okffb2zK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JimwLdCQzo6PIt50aVNLi1ueKfp8FqUZ8kcWLLkiM2I=; b=CJQCnUdonIJzVBVD4uDIlxBHh/
	ZQoPse3wbYfDu/ihw/Hch1MKlBZV+Sza+mU/PI+GQ3844gdQB+/+me7Hr9uLWP2hJmCMZ0mwHryYi
	BXwcD1nQ3ir5uYoJh1MeVA61BUED8GK9OIAEN+P0G0UeinTsMpVO+szupqITfw/GfoZYuiC4/j3kJ
	ZpOcVzj2h6nd5ZBbHifAAcit172QCUBIoY94KVIl+H0fKvmGYBw8qyoSFbY28I9xyXWQ7iqqwn+q9
	Sc0g6f/a4bJ4DrYGxsbn+gT0ef3hbP2GzPAYHIFsqIyJQlRigd+RhPI2mPFYkZmbiR6RLUnHyevDK
	tCk18RTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoLx-00000002NYa-2vfa;
	Sat, 05 Dec 2026 11:54:57 +0000
Received: from vps.xff.cz ([195.181.215.36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoLu-00000002NY1-1nfV
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 11:54:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=xff.cz; s=mail;
	t=1796471688; bh=4oJRESra5KLy5cp0kaZAK/6QuF3odg6CRvDneYWQrJU=;
	h=Date:From:To:Cc:Subject:X-My-GPG-KeyId:References:From;
	b=Okffb2zKMYoCJrllJvkWPrRcfkS2dvHzdOt6qBbfNbtsumKt2T4Hawz7Gy381zlqq
	 ulJhaomHCn1naQu8wnKo02QF65DQnWOOpQlE/5TCXlL0vDV7B0edyHUx7c8vVLcpPs
	 9+kXI+Hx7uNgwqDCLQYzVFASzEJTRgyc2xw3Ynos=
Date: Sat, 5 Dec 2026 12:54:48 +0100
From: =?utf-8?Q?Ond=C5=99ej?= Jirman <megi@xff.cz>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>, 
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Cristian Filipescu <filipescu.cristian@gmail.com>, 
	=?utf-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>, Jagan Teki <jagan@edgeble.ai>
Subject: Re: [PATCH 7/9] arm64: dts: allwinner: h6: orangepi: Drop unused
 usb0_id_det-gpios
Message-ID: <dilqs5wma2ep6p6nplqupy7y67gkvw2m33dkjgwmdhlhhoaexk@j7qnzumexm3d>
Mail-Followup-To: =?utf-8?Q?Ond=C5=99ej?= Jirman <megi@xff.cz>, 
	Andre Przywara <andre.przywara@arm.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, =?utf-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>, 
	Jagan Teki <jagan@edgeble.ai>
X-My-GPG-KeyId: EBFBDDE11FB918D44D1F56C1F9F0A873BE9777ED
 <https://xff.cz/key.txt>
References: <20261204171319.745792-1-wens@kernel.org>
 <20261204171319.745792-8-wens@kernel.org>
 <20261205120946.6c6c953e@ryzen.lan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205120946.6c6c953e@ryzen.lan>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_035454_994076_543B79A5 
X-CRM114-Status: GOOD (  27.66  )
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 12:09:46PM +0100, Andre Przywara wrote:
> On Sat,  5 Dec 2026 01:12:57 +0800
> Chen-Yu Tsai <wens@kernel.org> wrote:
> 
> > All Orange Pi H6 boards force usb2otg to host-only mode because USB0
> > VBUS is hardwired to 5 V. In host mode, phy-sun4i-usb never reads
> > usb0_id_det-gpios, and because H6 Port C has no interrupt support,
> > specifying PC6 or PC15 only forces unnecessary periodic polling (in
> > addition to conflicting with eMMC on PC6 for boards with eMMC).
> > 
> > Drop usb0_id_det-gpios from sun50i-h6-orangepi.dtsi and remove the
> > board-specific override and deletion from Orange Pi 3 and 3 LTS.
> 
> Shame that the 5V supply line is hardwired to the micro-B(!) port,
> but that's from the era of micro-USB power supplies. And we indeed
> declare the port as host-only already, so ID-det GPIO is pointless.

You can use/power Orange Pi 3 from microUSB port and use it in
otg/peripheral mode. ID-det is not pointless. It's how I do recovery without
network. ;)

I have adbd running on the OTG USB port, and this would break it. I patch
dr_mode via fdtput during install. Having to patch usb0_id_det-gpios back in
would be way more annoying, since it's not just a string.

Anyway, just saying that there's nothing inherently unsupported about
having otg enabled instead on orange pi 3. Just don't connect anything
else to the board.

It'd make more sense to just enable dr_mode = "otg" instead. Maybe with
a comment. In any case, connecting power supply while having board powered
from microUSB is risky regardless of dr_mode value.

Thanks,
	o.

> > Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> > 3 LTS DTB is identical, and One Plus, Lite 2, and Orange Pi 3 only drop
> > usb0_id_det-gpios from usb2phy.
> > 
> > This patch and commit message were drafted by Antigravity (AI coding
> > assistant) based on the board schematics and user direction.
> > 
> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
> 
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> 
> Thanks,
> Andre
> 
> > ---
> >  .../boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts      | 4 ----
> >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts   | 4 ----
> >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi    | 9 ++++++---
> >  3 files changed, 6 insertions(+), 11 deletions(-)
> > 
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > index 0d1a899a7446..a571fb1adf89 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > @@ -109,10 +109,6 @@ &mmc2 {
> >  	status = "okay";
> >  };
> >  
> > -&usb2phy {
> > -	/delete-property/ usb0_id_det-gpios;
> > -};
> > -
> >  &usb3phy {
> >  	status = "okay";
> >  };
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > index 1b2181ce603d..27bba0455093 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > @@ -106,10 +106,6 @@ bluetooth {
> >  	};
> >  };
> >  
> > -&usb2phy {
> > -	usb0_id_det-gpios = <&pio 2 15 GPIO_ACTIVE_HIGH>; /* PC15 */
> > -};
> > -
> >  &usb3phy {
> >  	status = "okay";
> >  };
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > index f77a6c496a75..7e97d72a7bfa 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > @@ -286,8 +286,7 @@ &uart0 {
> >  
> >  &usb2otg {
> >  	/*
> > -	 * OrangePi Lite 2 and One Plus, where this DT is used, don't
> > -	 * have a controllable VBUS even though they do have an ID pin.
> > +	 * OrangePi H6 boards don't have a controllable VBUS on USB0.
> >  	 * Using it as anything but a USB host is unsafe.
> >  	 */
> >  	dr_mode = "host";
> > @@ -295,7 +294,11 @@ &usb2otg {
> >  };
> >  
> >  &usb2phy {
> > -	usb0_id_det-gpios = <&pio 2 6 GPIO_ACTIVE_HIGH>; /* PC6 */
> > +	/*
> > +	 * USB0 ID detect (PC6 on One Plus and Lite 2, PC15 on Orange Pi 3;
> > +	 * absent on 3 LTS) is not assigned because usb2otg is forced to
> > +	 * host-only mode and Port C has no IRQ support (causing polling).
> > +	 */
> >  	usb0_vbus-supply = <&reg_vcc5v>;
> >  	usb3_vbus-supply = <&reg_vcc5v>;
> >  	status = "okay";
> 

