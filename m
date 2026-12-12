Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77C3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 14:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HJnt7UEu;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=e0Mg7brM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A4DqiwF9QKJ/wCX3QKix30TAA+WRjtcivLqHGg4GwsU=; b=HJnt7UEuAg3fnVty91ziALdWqr
	2cyZiEcApNWt2ZUXtQEqGovpZAIWyM5+Wr5qJJfHpkXAHFPE1JAuc6MUkP2wxU8Aw+GiAV67iDz5N
	3bihKBbBiTzmo8ZODCB+noHiSY+4HdHP+Sl/Z+JnyY79GvqqKT4in98TEdcHv1WpdlFTGjJbRIMMS
	y1aTmpkJDBsRiMB+GztWOcNXp4/BSaqn4tJrcwhv+cM+Eks1zNMU/YLD+CSvb6sNsffYIhlySR02f
	+w9kz2lEAcmaYDYHk7/5q6KsxDDwMcUtK2uF14EjkT7yiNUBS9gessNK8eX0n/b/ekCrkdFL0YTO5
	QVxiG3mQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOD3-00000003BYm-0mRa;
	Sat, 12 Dec 2026 14:36:25 +0000
Received: from xs1.mindbit.ro ([80.86.107.70] helo=mail.mindbit.ro)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOCy-00000003BY6-3qgI
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 14:36:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1797086174;
	bh=OOP2ITvLWZUSYKRM2XY81FkJpuIS+v94DqpUnrOz+2A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=e0Mg7brMzgNORf/6kk9v1M2qGSkV6+wSNnq+bKyGa2U0vOMbAJkQCqGb1+e0Suv5w
	 Vq4gcKvBZMZck5tr5CAlQ/ucUW536SPzGcyx3M+Jb8jx5IUAfWZIUQ8QKt+QaDOB0+
	 khFkYCVCk/bmMRahwfDYASnfHabtavtt06dbHmrhx9fmTFTVrEoSL2L8wnYroCXH/d
	 ZvzB4GhOmQKEaJpVgV1a3ua38BjGnTvqmKMrnVxaez6BFmMi9venDbfq8FehbozMyr
	 Og7p6ZJcNxf87A+WVJN4Qvt9ktnp+6ulUqVeDJFH23s+e0g2VkrnwRhXmsGzdOBz/h
	 IQhG5r/LVQn4g==
Received: from [172.16.1.1] (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id ABFC21C01BD;
	Sat, 12 Dec 2026 16:36:12 +0200 (EET)
Message-ID: <f0dc94628c39b3c0f7169672973bdc2abb6ae510.camel@rendec.net>
Subject: Re: [PATCH RFC] arm64: dts: imx8mp-evk: Fix pcie0 initialization on
 newer kernels
From: Radu Rendec <radu@rendec.net>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha
 Hauer <s.hauer@pengutronix.de>,  Pengutronix Kernel Team	
 <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Date: Sat, 12 Dec 2026 09:36:09 -0500
In-Reply-To: <axw15OH1F69w2pRb@SMW015318>
References: <20261211-imx8mp-evk-pcie-gpio-v1-1-f603e8a2d6c6@rendec.net>
	 <axwLkS5ZadCC4ElF@SMW015318>
	 <e5f8f1994ed233e7b9a8566f3032739dd74c0760.camel@rendec.net>
	 <axw15OH1F69w2pRb@SMW015318>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_063621_258845_31576D99 
X-CRM114-Status: GOOD (  44.52  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-12-11 at 11:41 -0600, Frank Li wrote:
> On Fri, Dec 11, 2026 at 11:06:17AM -0500, Radu Rendec wrote:
> > On Fri, 2026-12-11 at 08:41 -0600, Frank Li wrote:
> > > On Fri, Dec 11, 2026 at 08:08:11AM -0500, Radu Rendec wrote:
> > > > Commit 396fbe9a028d ("arm64: dts: imx8mp: Add Root Port node and PE=
RST
> > > > property") added a root port node, including the "reset-gpios" node=
,
> > > > which is now present in both the pcie0 node and its nested root por=
t
> > > > node.
> > > >=20
> > > > With more recent changes to the GPIO core, the pcie0 initialization
> > > > fails. Because the same GPIO pin is referenced by two different nod=
es,
> > > > the GPIO core assumes GPIOD_FLAG_SHARED and takes a different path,
> > > > which fails with -517. The error is propagated through the return p=
ath
> > > > of the whole initialization stack, making the pcie0 initialization =
fail
> > > > too. For the record, this is the (failing) call stack:
> > > > =C2=A0 gpiod_find_and_request
> > > > =C2=A0 devm_fwnode_gpiod_get_index
> > > > =C2=A0 devm_fwnode_gpiod_get
> > > > =C2=A0 pci_host_common_parse_perst
> > > > =C2=A0 pci_host_common_parse_port
> > > > =C2=A0 pci_host_common_parse_ports
> > > > =C2=A0 imx_pcie_host_init
> > > > =C2=A0 dw_pcie_host_init
> > > > =C2=A0 imx_pcie_probe
> > > >=20
> > > > Remove the legacy "reset-gpios" node immediately under the pcie0 no=
de.
> > > > This breaks compatibility with older kernels.
> > >=20
> > > I think we have to go through this way.
> >=20
> > Thanks, Frank! Sashiko's reply [1] suggests that if the GPIO proxy
> > driver (controlled by CONFIG_GPIO_SHARED_PROXY) is available at the
> > time when the PCIe controller probing occurs, the device tree as it is
> > today (with the duplicated pin reference) should work.
>=20
> Yes, we already use it for some phy's reset pin

I tested, and with the shared proxy driver enabled/present, the PCIe
initialization works as expected. So, nothing needs to change in the
device tree. Sorry for the noise!

FWIW, gpiod_find_and_request() (which I mentioned in the patch) calls
gpio_shared_add_proxy_lookup(), which is defined as a stub that just
returns 0 when CONFIG_GPIO_SHARED_PROXY is disabled. From there, things
go sideways because the gpiod_find() call below it fails.

The other important thing to note (for those like me who are unfamiliar
with gpiolib internals): the proxy devices are created automatically
for all shared pins; and "reset-gpio" and "reset-gpios" have special
handling in gpiolib-shared.

> > I don't know anything about how GPIO proxy is supposed to work, and I
> > haven't had a chance to look at the code yet (will do tonight and
> > follow up here). But if that's true, making the GPIO proxy driver a
> > prerequisite for this board on newer kernels may be less horrible than
> > breaking backwards compatibility.
> >=20
> > By the way, can someone please educate me as to why Sashiko replies
> > only to a subset of the email addresses in the original message?
>=20
> It's depend on a yaml file at sashakio, difference subsystem have
> difference reply policy. Some subsystem maintainer only reply to author
> and maintainers.

I see. Thanks for explaining it!

Best regards,
Radu

> > [1] https://lore.kernel.org/all/sashiko-outbox-263497@kernel.org/
> >=20
> > > Frank
> > >=20
> > > >=20
> > > > Signed-off-by: Radu Rendec <radu@rendec.net>
> > > > ---
> > > > I'm sending this as a RFC because I'm not convinced it's the right =
way
> > > > to fix the issue. Clearly the "reset-gpio" was kept in its original
> > > > place to preserve compatibility with older kernels, which is now br=
oken
> > > > by the fix. But I don't have a better idea.
> > > >=20
> > > > One thing that comes to mind is that perhaps the GPIO core should n=
ot
> > > > set GPIOD_FLAG_SHARED if the same pin is referenced by two nodes wh=
ere
> > > > one is a descendant of the other. But that sounds more like a hack =
and
> > > > it can easily create confusion and/or problems when that scenario i=
s
> > > > intentional and the GPIO pin really is used by both nodes.
> > > > ---
> > > > =C2=A0arch/arm64/boot/dts/freescale/imx8mp-evk.dts | 2 --
> > > > =C2=A01 file changed, 2 deletions(-)
> > > >=20
> > > > diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts b/arch/ar=
m64/boot/dts/freescale/imx8mp-evk.dts
> > > > index 7bdd641292fb61d11acd488837c387c7d97a7b7e..8986a0e2d727089b498=
9e4985e187d7a2406f5fa 100644
> > > > --- a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> > > > +++ b/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> > > > @@ -819,8 +819,6 @@ &pcie_phy {
> > > > =C2=A0&pcie0 {
> > > > =C2=A0	pinctrl-names =3D "default";
> > > > =C2=A0	pinctrl-0 =3D <&pinctrl_pcie0>;
> > > > -	/* This property is deprecated, use reset-gpios from the Root Por=
t node. */
> > > > -	reset-gpio =3D <&gpio2 7 GPIO_ACTIVE_LOW>;
> > > > =C2=A0	/* This property is deprecated, use power supply from the Ro=
ot Port node. */
> > > > =C2=A0	vpcie-supply =3D <&reg_pcie0>;
> > > > =C2=A0	vpcie3v3aux-supply =3D <&reg_pcie0>;
> > > >=20
> > > > ---
> > > > base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
> > > > change-id: 20261211-imx8mp-evk-pcie-gpio-67ebb1f92d9f
> > > >=20
> > > > Best regards,
> > > > --
> > > > Radu Rendec <radu@rendec.net>
> > > >=20
> > > >=20

