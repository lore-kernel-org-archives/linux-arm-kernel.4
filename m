Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD354606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rLAFVgdr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7CYNDW1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DwZvBMZfFjgc/uFSh5xDUQZtaiffsSM+EXpr/CJQTOY=; b=rLAFVgdrtyRrIf
	6U0jwTuEDTiqoiZ5NeZIUKY1iBTc/+N9WwGIp5L7s1aVwo/SsMpIGNjsQ/YQP9QtClJAAVmzbqIzK
	HQGiGg5zu3+tcpF4dAreZ3fRirp+jTAK0M5Kc2IROF5euQ8ldFObJJrM4my4Mt+yJ5JOwEUS/vpQf
	AyhUlJgXl7oghDSoRZ+ou/AxmLSMnyIxSXtY0nesViW2RzdWTYUD9bvP5BuEPsu6ws18H7ll+uJPT
	qn4tNlvsGwC6ecI3YYa681CIsQceBgkQnqQNMGnkZdMCZOYEfExSvP6Xit8SuXNo9NzXGdpC8PbXX
	MNEWjcGSJ47XhCBfQjog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5r4-00000001jq3-09tY;
	Fri, 11 Dec 2026 19:00:30 +0000
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5r1-00000001jpf-0N7E
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:00:28 +0000
Received: by mail-lj1-x235.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so13680751fa.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:00:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797015625; cv=none;
        d=google.com; s=arc-20260327;
        b=cVaFbQBXIj1ejsvQhMnJJ4k2upQgeP/FBNRwHg7ChNQKWGI+tYzPZgPI+QfNRE3Ltc
         6fCzpsIW8N3eR9BUQvOW30ceY0DsLbdfKgcq3GTzmjWS9phYLHjfYX3FA57tr8LqOHIu
         weGfnxjCB0GUw1bsz5cS722O17KrLhWhU+WRtA5qCNbQz7Amq+WLwu0UW/LKlMZxROEb
         Aq6mrzL8WhrrieVeYyAnI92SnF3HwHhN0M+CWBrnWOV+4M8aHIWtHn0cxwFP1x/p6PJj
         dVEErJVZ6vRFFAsT9ZzqxlqM0ltVb0V0CxG7cQHigLHRxzm/6UrAgbbHMepZnfMeoxbn
         sAYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DwZvBMZfFjgc/uFSh5xDUQZtaiffsSM+EXpr/CJQTOY=;
        fh=oydGDGF1b++OyaqJQ+ofsBJ7w9eDCucgMKybHsYnA9A=;
        b=Ax/LTLlE88kQFqf/SqfdIhYJlVQyizjbpK1c6/KG0TMgYOYbsM5q84bStV7AY65jFS
         L0GQUQvhA2icajwStvHbKOES55JMGMhnmFEwdGkDhBqn9gbli57ButBircmv21EvYUS0
         FJWG/f7sZGC9sPNsFDnFZl3OtXTpNf+ex3dVP8SPbXI6/0sCdRinuQ1qSFUdAjP32lI8
         VeT9UpEoWW+MVAJCVPCFHySMITLxKHr+fJ5zkzvQLX8qKadDEFWpbfG40k9dKPA2oEcu
         G40+Tw8zx6HWkhxmwxmYQQGt2tXMcju2B2Q8BSAQoOZX0EvQZHu9n73cMaRQLsbFiDdT
         OvEA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015625; x=1797620425; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DwZvBMZfFjgc/uFSh5xDUQZtaiffsSM+EXpr/CJQTOY=;
        b=T7CYNDW1aJ+4Va1NXVhfLEJpt0MrQtzsEjpNLPoGXpueZTob8nzcaohwGrXDyq5rFu
         fMSgDTbmNP8biNPR2cWai0d8qSeZDqrHUcwkXoOx7NcBZGtL0RFDeOyVOlFf23x9/kTk
         t8baIc7ZQVqT1jJi2FBsbQhqzMiQMoVzxuFDuKE7C8wZCz83paXrXn7D8O0IArC/kQGc
         RGLdDBZvCN64jk/1ejbThfHQG2tbgKPUVC5aIPGaqZxV0ZV+yqIquZaujaSZpPEV8WRs
         1ZslTIjkTkcL3aHOmu9CLrd+XM5ArsAbczGsL1gc/U4DbsGX8HUBEZnnxay9w2hEUmQJ
         3nuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015625; x=1797620425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DwZvBMZfFjgc/uFSh5xDUQZtaiffsSM+EXpr/CJQTOY=;
        b=LYqMRm1aHF4k8o2CGhmeFTjyL30ohy1UTUccyvJ1zNm4U3kNMSbbZOXb9BpG456wtV
         HmSq2Z+OhVd3NYVuNjhB0zaSygqpIMs4CoNcQJXm1cwYKJygqWX37p5dufoHRT9hp24l
         KfReXFReFAQ6ux6oIeyJPxq0wGqbFsoOLEA2i2P291nP+LhGYLmcX9wEh8wcSici43Mi
         +7TGVzmPa9Y6DG3FTgffYP5zhCu9Vt7V0uTULZbTM7Uyf/sKeedC/6ep7atWrxgnAmxc
         OD/sEPrSmb65PNXatsctOfZMkjplS34ACPklrtmWl+1HKzchzKMQ5W3Hlb4sSWvA+IuL
         Hrdw==
X-Forwarded-Encrypted: i=1; AL+hErGq6VnPo18nLnCbhrxH2zzBRm39fJDBr0T1/vKJWb+I8Oh1hQ8NTu0IGRWJGM8oY5nd56BodsREgB3CimXu8j9L@lists.infradead.org
X-Gm-Message-State: AB4q+uFwO0HbtT85uywK2hUTIu8T6XdySUj4ITTPO/M1YQ8OtBPPhHgz
	a6NzOa9A/48xdgVCiGcOxWBMEL7CMzBR7K89staPPlAndO3t8cM1c4hIAzJ8Pn8rugdQ+fpVU1N
	IfpWL3i08+bYCQtCwJOU/tfiMv54n67jf7LcN
X-Gm-Gg: AZFdTZdr2/h3vF2641Oas+cAAJGoSVn2lzhsS21pcCIehNK+F5Mw5cEx6E9d/xw8Dou
	kvmOHHDv4/M373yQpNkK1GR3O9vqG1A1Os9xmRlU1DVbfzr2hYyhyMe4chz966Pk9klaYrH+tmt
	9gmLRZ5YXOSAdK+/uv+02fD82JZ3bav3ZpDTfgdfCPPA8Ig62rwJlyaYWjL5BQXJe4QVXTuOgip
	tmKXqsxiYmebyJyug3UUob5yhOHGuMelPTtywrPC/B39nVEYf9Its/0nIIX8uG3Hes2pGqZ9d1V
	+zlxEkZVQHsjMOXMk21Egt6qkt8jWruLaEm1eLStWTKf+dkqOlC4crHkUZTjMr5jDvFN7rdGoby
	towxgIvNL1cLO+tJWRnIPyIjJr5rVU4SDMQqgz7C4phtHuEVDDSbW+aCP48YSVRC8riGxbg==
X-Received: by 2002:a05:651c:2110:b0:3b0:4733:85cd with SMTP id
 38308e7fff4ca-3b2abf2eff6mr7856641fa.12.1797015624534; Fri, 11 Dec 2026
 11:00:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211155536.916824-1-festevam@gmail.com> <axw0mJn6rK93onna@SMW015318>
In-Reply-To: <axw0mJn6rK93onna@SMW015318>
From: Fabio Estevam <festevam@gmail.com>
Date: Fri, 11 Dec 2026 16:00:02 -0300
X-Gm-Features: Aa3M54r45rFHdLzIlGEwsObNZxwqwp17ilLMz_OKz5s9_dOYXbQQTLoz3goEiXc
Message-ID: <CAOMZO5Cfsbj5YvSMNoaGxV0LnXJpan+iOPrzwn2vQeWVX2xSog@mail.gmail.com>
Subject: Re: [PATCH 1/2] ARM: dts: imx6qdl: Describe Boundary Devices PHY addresses
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank.Li@nxp.com, gary.bisson@boundarydevices.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_110027_177620_E5DE748A 
X-CRM114-Status: GOOD (  15.12  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

On Fri, Dec 11, 2026 at 2:36=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wro=
te:

> > -     phy-handle =3D <&ethphy>;
>
> Needn't phy-handle now? If true, use sperate patch remove phy-handle

Yes, FEC can attach to the PHY it discovers on the MDIO bus when
phy-handle is omitted. Russell did the same for SolidRun, where the
PHY can respond at either address 0 or 4.

commit 2cc0bfc9c12784188482a8f3d751d44af45b0d97
Author: Russell King <rmk+kernel@armlinux.org.uk>
Date:   Thu Jan 14 10:53:06 2021 +0000

    ARM: dts: imx6qdl-sr-som: fix some cubox-i platforms

    The PHY address bit 2 is configured by the LED pin. Attaching a LED
    to this pin is not sufficient to guarantee this configuration pin is
    correctly read. This leads to some platforms having their PHY at
    address 0 and others at address 4.

    If there is no phy-handle specified, the FEC driver will scan the PHY
    bus for a PHY and use that. Consequently, adding the DT configuration
    of the PHY and the phy properties to the FEC driver broke some boards.

    Fix this by removing the phy-handle property, and listing two PHY
    entries for both possible PHY addresses, so that the DT configuration
    for the PHY can be found by the PHY driver.

    Fixes: 86b08bd5b994 ("ARM: dts: imx6-sr-som: add ethernet PHY
configuration")
    Reported-by: Christoph Mattheis <christoph.mattheis@arcor.de>
    Signed-off-by: Russell King <rmk+kernel@armlinux.org.uk>
    Signed-off-by: Shawn Guo <shawnguo@kernel.org>

diff --git a/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
b/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
index b06577808ff4..7e4e5fd0143a 100644
--- a/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
+++ b/arch/arm/boot/dts/imx6qdl-sr-som.dtsi
@@ -53,7 +53,6 @@ vcc_3v3: regulator-vcc-3v3 {
 &fec {
        pinctrl-names =3D "default";
        pinctrl-0 =3D <&pinctrl_microsom_enet_ar8035>;
-       phy-handle =3D <&phy>;
        phy-mode =3D "rgmii-id";
        phy-reset-duration =3D <2>;
        phy-reset-gpios =3D <&gpio4 15 GPIO_ACTIVE_LOW>;
@@ -63,10 +62,19 @@ mdio {
                #address-cells =3D <1>;
                #size-cells =3D <0>;

-               phy: ethernet-phy@0 {
+               /*
+                * The PHY can appear at either address 0 or 4 due to the
+                * configuration (LED) pin not being pulled sufficiently.
+                */
+               ethernet-phy@0 {
                        reg =3D <0>;
                        qca,clk-out-frequency =3D <125000000>;
                };
+
+               ethernet-phy@4 {
+                       reg =3D <4>;
+                       qca,clk-out-frequency =3D <125000000>;
+               };
        };
 };

I think removing phy-handle should stay in the same DTS patch that
lists addresses 4=E2=80=937. A phy-handle selects one specific node, so
pointing it at any of the four candidates would break Ethernet on
boards strapped to a different address. Keeping the changes together
preserves PHY discovery as we replace the addressless node.

