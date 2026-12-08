Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B9B606A6B8
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pn+n/AC1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lh3pO1OO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/fTbhvyPqveQp6rWxtcseKhPn4oqwzU0eKPIpySzIVM=; b=pn+n/AC1NZgI3Sq34+lhKzYCTC
	KeFWM777WlyaJGqogXJuA6OlJf4XEgSuFL7+1Wa4KULNOBQAJyuhPrA3pepW+M8QxVDGUiktHprBt
	wVxPOprY3yzeD5v9r367lxA6LNU+iGCw59wY+vylciOh/k0RnPpniGbs50iYV7xbwRDB/132PuqTu
	mNYnsFK4lVE7wNq8s7t0q5DP17QNSLb6XGzH0Be3WqsQPkU0I8vCc+qQGNXv1LPhPwzGAni8EcMJL
	OfSOiGPLUZZpcby1yWTrVjVerhHhw0aPt7VCkNj9nozp5xCmWKjrmSDZPhBSyKn3HVQBcZCiKToH6
	yIer65PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1Go-0000000ACQk-0PaB;
	Tue, 08 Dec 2026 19:54:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1Gi-0000000ACOa-2dEk;
	Tue, 08 Dec 2026 19:54:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0A0DF405FF;
	Tue,  8 Dec 2026 19:54:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A01411F00936;
	Tue,  8 Dec 2026 19:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759671;
	bh=/fTbhvyPqveQp6rWxtcseKhPn4oqwzU0eKPIpySzIVM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lh3pO1OOmJPn6NIzsncTQ1mAcjCEsdLo0MP4uf8we9oQu1CVuxZkx9uKg76flfbor
	 8s3/AbPT2XQnL08GY/jIp7cxTs6vCRSnJm4TMJHFHvUgXm5zaQOymrGBfMf6IWSOCI
	 A3cUZYH0pkPSYVupke9vSTXVWOxDcjc1PssSJGnIeOkINt5iJZMz0p6fF4C/SlEXDN
	 ZQ5jmzVbfU15kkZLAgpJjdk9JO5wHInIiQs216MhCDEG03EH9IgNUQv6pe5fqQZtl8
	 eaBqmKOp4atI01HsiYLllAKVUa7PDbgqClakMkEcoF9GcZLJsZ9X7ubxX43CbWT0tu
	 4uCMDdEw/ZF1g==
Date: Tue, 8 Dec 2026 19:54:25 +0000
From: Conor Dooley <conor@kernel.org>
To: Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>
Cc: Damon Ding <damon.ding@rock-chips.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Breathitt Gray <wbg@kernel.org>, Lee Jones <lee@kernel.org>,
	Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH v6 1/5] dt-bindings: pwm: Add a new binding for
 rockchip,rk3576-pwm
Message-ID: <20261208-sharpener-shorter-987c41b2b587@spud>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207-reenter-headwear-dfdcc44f6ab3@spud>
 <575c8c31-c2ef-495e-bf1f-eee11fbc3b19@rock-chips.com>
 <Ts7gRT1FR8WjMu8wwO-syA@sntech.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="bhM+FFOSSJmVtQt+"
Content-Disposition: inline
In-Reply-To: <Ts7gRT1FR8WjMu8wwO-syA@sntech.de>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--bhM+FFOSSJmVtQt+
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 01:28:28PM +0100, Heiko St=FCbner wrote:
> Am Dienstag, 8. Dezember 2026, 07:54:37 Mitteleurop=E4ische Normalzeit sc=
hrieb Damon Ding:
> > Hi Conor,
> >=20
> > On 12/8/2026 3:48 AM, Conor Dooley wrote:
> > > On Mon, Dec 07, 2026 at 08:30:22PM +0800, Damon Ding wrote:
> > >> From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> > >>
> > >> The Rockchip RK3576 SoC has a newer PWM controller IP revision than
> > >> previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introdu=
ces
> > >> several new features, and consequently differs in its bindings.
> > >>
> > >> Instead of expanding the ever-growing rockchip-pwm binding that alre=
ady
> > >> has an if-condition, add an entirely new binding to handle this.
> > >>
> > >> The PWMv4 hardware is a multi-function block: PWM generation, capture
> > >> and other functions share the same register range, clocks and
> > >> interrupt. Model the shared resources in the controller node and
> > >> describe the individual functions as child nodes, whose drivers live=
 in
> > >> their respective subsystems. Only one function may be enabled per
> > >> channel at a time, so the function is selected statically by enabling
> > >> the matching child node.
> > >>
> > >> The controller can use the "pwm", "osc" or "rc" clock as its working
> > >> clock. And the interrupt is used to signal events of the individual
> > >> functions, such as the end of a capture.
> > >>
> > >> Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> > >> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
> > >>
> > >> ---
> > >>
> > >> Changes in v6:
> > >> - Model the PWMv4 block as a multi-function controller node with
> > >>    function child nodes instead of a single PWM controller node.
> > >> - Add child bindings for the PWM generation and capture functions.
> > >> - Rename the MAINTAINERS section from "ROCKCHIP MFPWM" to
> > >>    "ROCKCHIP PWM".
> > >> - Describe the clocks as controller working clocks, and select the
> > >>    source statically via "rockchip,clk-src".
> > >> - Drop the Reviewed-by tags, as the binding was substantially rework=
ed.
> > >> ---
> > >>   .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 140 ++++++++++++++=
++++
> > >>   MAINTAINERS                                   |  13 ++
> > >>   2 files changed, 153 insertions(+)
> > >>   create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,=
rk3576-pwm.yaml
> > >>
> > >> diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-p=
wm.yaml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> > >> new file mode 100644
> > >> index 000000000000..b9ab894c9485
> > >> --- /dev/null
> > >> +++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> > >> @@ -0,0 +1,140 @@
> > >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > >> +%YAML 1.2
> > >> +---
> > >> +$id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml#
> > >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > >> +
> > >> +title: Rockchip PWMv4 controller
> > >> +
> > >> +maintainers:
> > >> +  - Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
> > >> +  - Damon Ding <damon.ding@rock-chips.com>
> > >> +
> > >> +description: |
> > >> +  The Rockchip PWMv4 controller is a multi-function hardware block =
found on
> > >> +  several Rockchip SoCs, such as the RK3576. It supports generating=
 PWM
> > >> +  signals, capturing PWM signals and several other functions that s=
hare the
> > >> +  same register range, clocks and interrupt.
> > >=20
> > >> +  The node describes the shared resources of a single channel. The =
individual
> > >> +  functions are described by child nodes, whose drivers live in the=
ir
> > >> +  respective subsystems. Only one function may be enabled per chann=
el at a
> > >=20
> > > Driver subsystems have nothing to do with a binding.
> > >=20
> >=20
> > Got it. The binding should describe the hardware instead.
> >=20
> > Will drop the driver-related comments in v7.
> >=20
> > >> +  time, as they share the mode bits in the control register; the fu=
nction is
> > >> +  selected statically by enabling the matching child node.
> > >> +
> > >> +  The controller can use the "pwm", "osc" or "rc" clock as its work=
ing clock.
> > >> +  And the interrupt is used to signal events of the individual func=
tions, such
> > >> +  as the end of a capture.
> > >> +
> > >> +properties:
> > >> +  compatible:
> > >> +    const: rockchip,rk3576-pwm
> > >> +
> > >> +  reg:
> > >> +    maxItems: 1
> > >> +
> > >> +  clocks:
> > >> +    items:
> > >> +      - description: Working clock of the controller, from a config=
urable PLL.
> > >> +      - description: APB bus clock used for register accesses.
> > >> +      - description: 24 MHz crystal oscillator clock, fixed alterna=
tive source.
> > >> +      - description: 400 kHz RC oscillator clock, fixed alternative=
 source.
> > >> +
> > >> +  clock-names:
> > >> +    items:
> > >> +      - const: pwm
> > >> +      - const: pclk
> > >> +      - const: osc
> > >> +      - const: rc
> > >> +
> > >> +  rockchip,clk-src:
> > >> +    description: |
> > >> +      Select the clock source of the PWM controller. The "pwm" cloc=
k comes
> > >> +      from the CRU, "osc" is the 24 MHz oscillator, and "rc" is the=
 internal
> > >> +      RC oscillator.
> > >> +    $ref: /schemas/types.yaml#/definitions/string
> > >> +    enum: [pwm, osc, rc]
> > >> +    default: pwm
> > >=20
> > > Why is this a fixed property of the hardware?
> > >=20
> > > Should this not be a runtime decision, selecting that which best matc=
hes
> > > the current request?
> > >=20
> >=20
> > The clock source is fixed at board design time rather than chosen at
> > runtime. The CRU clock provides the highest precision, while OSC and RC
> > keep the PWM running in deeper suspend states. The required sleep level
> > of the PWM consumer is therefore decided when the board is designed. For
> > example, a breathing LED may use RC to stay active in deep suspend,
> > while a regulator may use OSC to work in shallow suspend.
> >=20
> > I also considered keeping the CRU clock at runtime and switching to
> > OSC/RC on suspend, but PWM is commonly used for regulators and LEDs, and
> > switching the clock source would break the continuous PWM output. That
> > makes a runtime switch undesirable.
>=20
> Hmm, the firefly-rk3576-pc is the only schematics I have for a rk3576,
> so this might be inaccurate. But I'm wondering where the board-level
> design choice for the clock source should be visible.
>=20
> I do understand that a pwm driving a regulator should not change it's
> clock-rate/-parent while running, but where does that affect you while
> the pwm _is_ running?
>=20
> As far as I know both the regulator and pwm frameworks go to great
> lengths to not touch running settings when creating regulator instances?
>=20
> So the only thing touching the clock-rate is rockchip_pwm_v4_write_wf()
> the pwm write waveform callback, and this should be called just when new
> pwm settings are written anyway?
>=20
> Am I missing something?

I assume the case where linux is the one turning on the regulator on and
then wants it to stay on during suspend, so needs to pick !pwm or
similar?

--bhM+FFOSSJmVtQt+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhgcQAKCRB4tDGHoIJi
0sXyAP0X5kRnE1DGEmYAiEN0bA1g6v3xqG6fJYWnF6UfyhAHsgD/Znq1lk6el10w
NVkLmN80b0UIkAlsISR7v3h31zDTdAU=
=pyLP
-----END PGP SIGNATURE-----

--bhM+FFOSSJmVtQt+--

