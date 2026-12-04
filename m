Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9AF606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JTHXcO2u;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=tZaYxqXT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1W+JD2HIJ6pQh3Hw/OLun3O/1KSqJTCuYRpjEBg2wSI=; b=JTHXcO2uQPmsLn
	s22tXOJzTsYCRHsNMeTyO0ZEp3MZnaFmoxBu0k5auQdwS/B+j2XDJnG+G4l1IDwRNCg55M/92Hff+
	zEpk01RQP4yD1JBXO67avG9Yjk6UUWcoZpeDyIIFiA29lJEvOgUAcLrzW6FB1pAuOr4OeEWNhynlD
	9I5/fbkc0wYvd8mxMpGusLFZpC95irSTIjAyN+50yCef/sj62gDuvQmAibHAi0vfzLkEnrbBg5Cnb
	ae6a+I1GJ/HkLxLpE/vUsQ6EgzmoVFMtsPUTlP5vhT4dHLiyotk1XA8k1uhl10CgRFwZXt5aKWh7k
	SQWikEgmODg5u1EzKdwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPTq-0000000HL59-3xQa;
	Fri, 04 Dec 2026 09:21:26 +0000
Received: from mail.andi.de1.cc ([178.238.236.174])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPTh-0000000HL0v-49c1
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 09:21:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=1W+JD2HIJ6pQh3Hw/OLun3O/1KSqJTCuYRpjEBg2wSI=; t=1796376077; x=1797585677; 
	b=tZaYxqXTtE8mlkqXsxPNw/NcpFSsvdNhBUCQRFrAH7Z9urskDmVf406AOy6fAvHgLKxrOq4Ck6P
	72t/surQZnFwuLZoHqGi2gtfGrjhsTf7OFXRBvkeqC245ajYELD8OIGayTlZ5ehM2iXaFpjZjQ+hr
	QUx7JErcviZ6My93bcIgFWpUPcUggCrmb6BhznOBygU/FrUjBd5aegRnl/8hA3yuztwq/KHhEeqH8
	X+0aa99l+NT0+pP9VeYOwx1ZrJq5rd9J3lUkF+VMg86z5aIkUB/VcSjlWm41lEXtiPu5x2xADK6w/
	UB3ldMWImwapbR/XDAbTTEJ4UmQe5c9GO6jA==;
Date: Fri, 4 Dec 2026 10:20:52 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Alexandre TORGUE <alexandre.torgue@foss.st.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Dmitry Baryshkov
 <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, Laurent Pinchart
 <Laurent.pinchart@ideasonboard.com>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, "Christoph Niedermaier"
 <cniedermaier@dh-electronics.com>, Marek Vasut <marex@nabladev.com>, Maxime
 Coquelin <mcoquelin.stm32@gmail.com>, "Tomi Valkeinen"
 <tomi.valkeinen@ideasonboard.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <devicetree@vger.kernel.org>, <kernel@dh-electronics.com>,
 <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-gpio@vger.kernel.org>
Subject: Re: [PATCH v2 2/2] ARM: dts: st: stm32mp15xx-dhsom: fix bridge
 reset polarity
Message-ID: <20261204102052.4378de32@kemnade.info>
In-Reply-To: <1633a685-9cb9-4278-8fd0-12ee7dd29226@foss.st.com>
References: <20261125-tc3-reset-v2-0-32eefcaf1460@kemnade.info>
	<20261125-tc3-reset-v2-2-32eefcaf1460@kemnade.info>
	<1633a685-9cb9-4278-8fd0-12ee7dd29226@foss.st.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_012118_044893_23347457 
X-CRM114-Status: GOOD (  23.52  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 09:15:42 +0100
Alexandre TORGUE <alexandre.torgue@foss.st.com> wrote:

> Hi Andreas
> 
> On 11/25/26 12:37, Andreas Kemnade wrote:
> > Reset is active low. It is apparently set to active high to work around
> > a driver bug but not to indicate an additional inverter in the signal
> > path. Correcly describe the hardware.
> > 
> > Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> > ---
> >   arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi b/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi
> > index 518c269a1dba1..6342a6e757c12 100644
> > --- a/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi
> > +++ b/arch/arm/boot/dts/st/stm32mp15xx-dhsom-overlay-panel-dsi-rpi7inch.dtsi
> > @@ -35,7 +35,7 @@ &dsi {
> >   	bridge@0 {
> >   		compatible = "toshiba,tc358762";
> >   		reg = <0>;
> > -		reset-gpios = <&attiny 0 GPIO_ACTIVE_HIGH>;
> > +		reset-gpios = <&attiny 0 GPIO_ACTIVE_LOW>;
> >   		vddc-supply = <&attiny>;
> >   		status = "okay";
> >   
> >   
> 
> What are the changes since v1 ? As Sashiko mentions, it looks like a fix.
> 
This patch is unchanged.

The issues Sashiko had with v1 went away by changes in Patch 1,
Patch 1 causes the gpio framework to fixup broken hw descriptions
so the bridge driver can use it correctly.

If Patch 2 is applied without patch 1, things will break. If there
is another user of the hardware description with a correctly
behaving driver, it will fix things.

So Patch 2 should rather go into v7.6 or through the same branch as
v1.

Fixes tag would be:
Fixes: 77a5fde00b9a8 ("ARM: dts: stm32: Add DT overlays for DH STM32MP13xx/STM32MP15xx DHSOM")

Arguments pro Fixes tag:
- from a point of view of a hardware description provider, it is
  an important fix

Contra Fixes:
- does not fix a practical problem using the linux kernel.

Regards,
Andreas

