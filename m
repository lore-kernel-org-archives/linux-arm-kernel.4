Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862E8606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GK63t6oG;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=BJzYDeeo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gikPbR43f3RQ5ZFr5pZE66HSxPa+jO6DcJo1QFyrzKA=; b=GK63t6oG+JY70W
	y9Kys8O3EN0/p7zFyKAYSRnwRx/UGugpGogT+tVXWVbVnho9KUR4MHHsxMrHVaMQuV3nXFpktBE7l
	XvV3FxdSeH5N2csWsfyla4SJfnVjmKk1VzabPYtRwJkO7XsYRy0K3Z2lM3vQ31Vmj14kka/fy7IqZ
	Ad1aFPLLuGeOaSs6NFkmYTDS4BdLn8ra/SFVNJVINzUmAjOTv2Ep4jqmmE4r98eZgimqK3R4CNcfc
	1Q4JaFBSbiHakbV3puR+4yp9pWb1vl1Kii5ks4F0vo028aN1YMPoC/EBOAkuXPIOvO/YdH6gkKBkG
	kb7macHoJ6MriKLUAJQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJaa-0000000CRAv-0oZa;
	Wed, 09 Dec 2026 15:28:16 +0000
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJaV-0000000CR9Q-1sNU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:28:13 +0000
Received: by mail-yx1-xb129.google.com with SMTP id 956f58d0204a3-67db23d8892so1062032d50.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:28:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796830090; cv=none;
        d=google.com; s=arc-20260327;
        b=eOLGhVTkCo6XlCNOYXlcsF1EN5geut986j4lWdZwvWgRqNHZrLxmeeptWPk+PYNple
         tuQW5YSf3kaCsZtYsn+YxoJOcqfU45BshSZuTXl1r2+AacXqYyTrC1w5/wM/f4lXFSAn
         Vt411Lr4MnYQnSblmonk7aqCUjoCAr9RzewV7Ew715aYB8vaCG+1eNfNZoX7vBh3ErV9
         gDSaPX+2U1TkjE+tISVNRMtQJ9JkuIvr8fXiCtsWi6F/TiES46vsTMcG16TbNKef1d/T
         haHnspJGcr9B4OI+BgMCEeP2sfSG2eog+JRKdJwfxpvssV/J/JC0C5dtzPBC0+r1pmoC
         L5sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gikPbR43f3RQ5ZFr5pZE66HSxPa+jO6DcJo1QFyrzKA=;
        fh=POjnLGJIWA5z7t77CGKVwlNFtA0wZ1kOFTenJC8ESHA=;
        b=QniGXD9JXqL0DGrjMfVKlngS5Y4VgiCJtCpqzzV4I5RS5X7kb2rIpe/jvoJ/wx6Dui
         0NF+vbyLk6d6wd00z7h2ZaEDdWsXdNwUCqHk3S1NSMcjQG6OBzp028hZe4J1wN3be/+v
         PoV3dUTnp9idrwDFPORIId2vvnoHAVWLCSiKH4smcFf+rLV7okM1CHrmNO/lV8arQfjK
         VRudosvz1DjKzExpS6eSGE3ghXfCeCxZYKpyWE8pxdBdz4NJdf77mSZg/PMI8wMY4k+p
         WA3334fytijlf+QomW8Vx0PVRnEUzpxgOF6Kdl4rEYnNApwBJlrxnh1kFIyNNYE1eOij
         BE4g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796830090; x=1797434890; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gikPbR43f3RQ5ZFr5pZE66HSxPa+jO6DcJo1QFyrzKA=;
        b=BJzYDeeohidCMzsMly2pLyb3XZBlZGpcYBAznmXSCNsCn6alwNPMsOVkduIpsPwVQ5
         uvqhfxvhgJNAstZh8/iNuvJ2JMy/Xdl2IyjDJPugqikjF4JEQkBKR97yrhHaf1ZduIKT
         /pTzinDaSfFZpLS/vdEHkqXKbfj6X+wYdItQ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830090; x=1797434890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gikPbR43f3RQ5ZFr5pZE66HSxPa+jO6DcJo1QFyrzKA=;
        b=NGbMl4fHAtXpALFJNfyMPaJwbCL0IEM0FhgpK+wQuAXdl2lerfOvvAx6JvtfNpsQN6
         48CNpd5fIhEdWdyxXl3cQRmPBkeogW1ZO9NU0AEHhixT9QTPWtgMJHVlkkMYYZppM7c8
         xLrRpVMhP56KN9d18hRNj5Ox/5lViqVVMcdGw1ptLbHpK89iN5liKv3ieY8lZWF5uoVY
         MeYZKMcx91Jrr6GFt9eAcTadjBjiMYRqFTEdwnqbWs+OoTqVbwDaptcdvSiTl30/8mZ8
         gh6+J0r7/dk3vp0s7FjZBtojzNa9EDuhka6bG5GzwG0RYdg087ri1Gt6hMYEaDCSY+C1
         /7WQ==
X-Forwarded-Encrypted: i=1; AL+hErETjB2MOr8C4nCk+Q2kYYMPCoFKbE+lwbf58vrhQAipA7df7Jwl4m/jc3vrrNmx/Vx1+eDmGf5hEAmU5QGR3+n9@lists.infradead.org
X-Gm-Message-State: APuU4Z92MkCJlTbNK/gWTvyRqKZzE6vk9fCn1i8i7NHDUp0LmG9Pvlqb
	Shtsh1GohKIIYVifJeGLz+8aK4O17+E5EBKhBXdgt/10guo7alVldiW4CAVVuX6IW+Y3PPqjlAI
	VD8/hZg10+T257nDhtoidbI6/HJ8H2vWbMkAMLMy35g==
X-Gm-Gg: AZFdTZfwnvgGw8P053PAvM1nWLXq3NoOiOCuI/iMx4Bbm4iWBMYat7O6z7iIy7N3oSL
	DigBN+UV9XjsaUqGZq4UdrFg+UOLQH+maxwK9XiF/YAh66CmbUgz2/Iz6bvOBLkhea2NSy6Pqm/
	vkfJBCajaDw20OttSAtYjo9AybkoMx1hSTWPJIXtT3nbPupAQKnSZXsTp6luhgEuaW5ok+F58ii
	SbK6wjpqN+aBKgzuwn09cEyOKn+/M9tmKL3PMr2sk3XwHuRYy+f2mmGtf/j1kzW5vCqxJk4GG0n
	6H+XKAAzJgayOuQ6b+G40Uyn3MfQppr0cT+I+Udu2+ETLI2ebAwZ6Wn42NTwvGL7OSrwzdyMe7H
	NMNlwj2UAYspcGn3B8DeuwC4j7aRXq4mxwoXO0jGSrjtUyQone8o3Fm6p8PU4V7PS5JoOlCUIu0
	s4h+2kEXA8l0I=
X-Received: by 2002:a05:690e:488f:20b0:67d:c61c:f42a with SMTP id
 956f58d0204a3-6802db226a9mr941167d50.39.1796830089512; Wed, 09 Dec 2026
 07:28:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-ups_mp25_clk_syscfg-v6-0-76d65d1b811d@foss.st.com>
 <CABGWkvr87PqUAgP=XZB5tZVQT6fVhfNn0v1KZP7vPRyHxRzwuQ@mail.gmail.com> <44dae7c2-fdf2-4b88-b4ed-bdf610e4fef8@foss.st.com>
In-Reply-To: <44dae7c2-fdf2-4b88-b4ed-bdf610e4fef8@foss.st.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Wed, 9 Dec 2026 16:27:58 +0100
X-Gm-Features: Aa3M54o89x3ndLwMHrgJEKEGMostotepRJJQgEfdsOf7cQniczbTBQfneJaYI54
Message-ID: <CABGWkvoEY760OoY0BueuY_11fS3TMJa--qf0ka89Xpqrs6g3KA@mail.gmail.com>
Subject: Re: [PATCH v6 0/5] clk: stm32: Add the STM32MP2 SYSCFG LTDC pixel
 clock mux
To: Gabriel FERNANDEZ <gabriel.fernandez@foss.st.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Christophe Roullier <christophe.roullier@foss.st.com>, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Brian Masney <masneyb@kernel.org>, 
	Amelie Delaunay <amelie.delaunay@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_072811_539602_BD9CC1F5 
X-CRM114-Status: GOOD (  60.79  )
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

Hi Gabriel,

On Wed, Dec 9, 2026 at 1:30=E2=80=AFPM Gabriel FERNANDEZ
<gabriel.fernandez@foss.st.com> wrote:
>
> Hi Dario,
>
> On 12/7/26 11:39, Dario Binacchi wrote:
> > Hi Gabriel,
> >
> > On Thu, Dec 3, 2026 at 6:12=E2=80=AFPM Gabriel Fernandez
> > <gabriel.fernandez@foss.st.com> wrote:
> >> On STM32MP23x and STM32MP25x, the LTDC pixel clock is selected in the
> >> SYSCFG DISPLAYCLKCR register among the LTDC kernel clock (RGB output),
> >> the LVDS PHY pixel clock (reset value) and the DSI PHY byte lane clock=
.
> >> The SYSCFG node is already described as the provider of this clock, us=
ed
> >> as the LTDC "ref" clock, but no driver registers it, so the RGB output
> >> can't be used.
> >>
> >> This series adds a clock driver for this mux. It is based on the RFC
> >> sent by Dario [1] and on the driver delivered in the ST downstream
> >> kernel.
> >>
> >> The SYSCFG node remains the clock provider ('#clock-cells =3D <0>'), a=
nd
> >> the inputs of the mux are described by its "clocks" property. They are
> >> only described on STM32MP235 and STM32MP255, which have the LVDS and t=
he
> >> DSI and whose LTDC uses this clock, with new SoC specific SYSCFG
> >> compatibles. As the SYSCFG node is bound to the STM32MP2 SYSCFG driver=
,
> >> the clock driver is an auxiliary driver, whose device is created by th=
e
> >> SYSCFG driver. The LTDC "ref" clock is left unchanged.
> >>
> >> As the SYSCFG node is a syscon, the syscon core attaches its first
> >> clock to the SYSCFG regmap, i.e. the LTDC kernel clock on STM32MP235 a=
nd
> >> STM32MP255: this clock is kept prepared, with its parents, and enabled
> >> around each register access. The SYSCFG registers don't need it, but
> >> this has no functional impact. The LTDC kernel clock is listed first a=
s
> >> it is always provided by the RCC, while the LVDS may be disabled, whic=
h
> >> would defer all the SYSCFG users.
> > It has a functional impact on the Engicam MicroGEA-STM32MP257D-RMM,
> > which is in mainline with its LVDS display overlay. When U-Boot leaves
> > the display on, v6 hangs the board at every boot. The hang is silent
> > and comes right after the first SYSCFG accesses, 1.36 s after the
> > kernel starts. Each access leaves the LTDC gate off and the next one
> > switches it on again, while the LTDC is scanning out.I get the same
> > hang at the U-Boot prompt, without Linux, with raw RCC writes that
> > switch the gate off, on and off again. It looks related to ES0598
> > 2.10.1, with the clock gate instead of LTDCEN.
> Thanks a lot for testing the series on both the RMM and the EV1, and
> for the detailed analysis.
>
> There is one thing I don't understand, though. When U-Boot leaves the
> display on, I suppose it enables the simple-framebuffer node, which
> lists CK_BUS_LTDC and CK_KER_LTDC on the RMM. simpledrm enables these
> clocks at probe, and as both share GATE_LTDC, whose users are counted
> in clk-stm32-core.c, the clk_enable()/clk_disable() done by the regmap
> around each SYSCFG access should not switch the gate off anymore once
> simpledrm has probed.
>
> So I would expect the gate to be switched off only by the SYSCFG
> accesses done before simpledrm takes its clocks. Is it what happens on
> your board, e.g. simpledrm being deferred by its lcd-supply, or built
> as a module? Or is the gate switched off even after simpledrm has
> probed?

It is the former. simpledrm is built in and is not deferred, it just
probes after the SYSCFG clock driver. The only SYSCFG accesses of the
whole boot are the three done when the mux is registered, and nobody
holds GATE_LTDC yet at that time. From an instrumented kernel, on a
boot that survived:

  1.366973 s  SYSCFG access 0
  1.366996 s  SYSCFG access 1
  1.367091 s  SYSCFG access 2
  1.394266 s  [drm] Initialized simpledrm 1.0.0 for ffc00000.framebuffer

In the boots that hang the last message is printed at 1.366 s and the
simpledrm one never comes. After simpledrm has probed the gate is not
switched anymore, as you say.

>
> >
> > The STM32MP257F-EV1 with the same software does not hang, so you will
> > probably not see it on the ST boards. I do not know why yet. I suspect
> > the memory. The RMM has an LPDDR4 with a 16-bit data bus (half bus
> > width in the DDR controller), the EV1 a DDR4 with a 32-bit one, and on
> > the RMM the system dies at the first heavy DDR access after the gate
> > was switched. It is not proven.
> >
> >> v3 avoided this by registering the SYSCFG regmap from the SYSCFG
> >> driver, but the syscon users could create it before, all the more as
> >> fw_devlink defers the SYSCFG probe until its clocks are available. As
> >> doing it reliably would require an early initcall, this patch is
> >> dropped. Please let me know if you would prefer this approach.
> > Yes, because of the hang above. With the regmap registered by the
> > SYSCFG driver on top of v6, so without the clock, the RMM booted more
> > than 200 times with the display left on by U-Boot.
> Thanks, that's a useful result anyway: the SYSCFG registers don't need
> this clock, and attaching it to the regmap is fragile. So if Brian
> agrees, I will bring back the approach of v3 [1] in the next version:
> the STM32MP2 SYSCFG driver registers a regmap without clock, so that
> the syscon core doesn't attach the LTDC kernel clock to it.
>
> Unlike v3, the regmap would be registered from a postcore_initcall
> rather than from the probe, so that it is in place before any syscon
> user can look it up, the SYSCFG probe being deferred by fw_devlink
> until its clocks are available. The driver then needs to be built-in.

I will test it on the RMM with the display left on by U-Boot.

Thanks and regards,
Dario

>
> Brian, would that be fine with you?
>
> [1]
> https://lore.kernel.org/all/20261118-ups_mp25_clk_syscfg-v3-2-935de791a4c=
e@foss.st.com/
>
> Best regards,
>
> Gabriel
>
>
> > Thanks and regards,
> > Dario
> >
> >> Changes compared to the RFC [1]:
> >> - parents described by clocks/clock-names instead of global names
> >> - auxiliary device created on STM32MP23x too
> >> - SoC devicetrees updated, Engicam board patches dropped
> >>
> >> [1] https://lore.kernel.org/all/20261028135915.2665857-1-dario.binacch=
i@amarulasolutions.com/
> >>
> >> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> >> ---
> >> Changes in v6:
> >> - soc: st: stm32mp2-syscfg: return dev_err_probe() when
> >>    devm_of_platform_populate() fails (Amelie)
> >> - soc: st: stm32mp2-syscfg, arm64: dts: st: add Amelie's Reviewed-by
> >>    on patches 3 to 5
> >> - Link to v5: https://lore.kernel.org/r/20261201-ups_mp25_clk_syscfg-v=
5-0-aaf559bf6c15@foss.st.com
> >>
> >> Changes in v5:
> >> - soc: st: stm32mp2-syscfg: create the clock auxiliary device only if
> >>    the SYSCFG node has a "clocks" property, i.e. on STM32MP235 and
> >>    STM32MP255. Otherwise the mux would be registered without any paren=
t on
> >>    the other SoCs, and with the existing devicetrees which don't descr=
ibe
> >>    its inputs
> >> - dt-bindings: arm: stm32: add Krzysztof's Reviewed-by
> >> - Link to v4: https://lore.kernel.org/r/20261124-ups_mp25_clk_syscfg-v=
4-0-894d95dffec4@foss.st.com
> >>
> >> Changes in v4:
> >> - Describe the mux inputs only on STM32MP235 and STM32MP255, whose LTD=
C
> >>    uses the SYSCFG clock, and make them fixed for each compatible inst=
ead
> >>    of a variable minItems list (Krzysztof): add the "st,stm32mp235-sys=
cfg"
> >>    and "st,stm32mp255-syscfg" compatibles, the family ones being share=
d
> >>    with the SoCs which don't have this mux
> >> - dt-bindings: arm: stm32: drop Krzysztof's Reviewed-by from v3, as th=
e
> >>    binding changed substantially (minItems removed, SoC-specific
> >>    compatibles added); it needs a new review
> >> - Drop "soc: st: stm32mp2-syscfg: register the syscon regmap": the
> >>    syscon users could create the SYSCFG regmap before the SYSCFG drive=
r
> >>    probes, and the regmap was leaked or left registered on errors
> >>    (Sashiko). The syscon core thus attaches the LTDC kernel clock to t=
he
> >>    SYSCFG regmap, see above
> >> - soc: st: stm32mp2-syscfg: add my missing Signed-off-by to the patch
> >>    from Dario (Sashiko)
> >> - Link to v3: https://lore.kernel.org/r/20261118-ups_mp25_clk_syscfg-v=
3-0-935de791a4ce@foss.st.com
> >>
> >> Changes in v3:
> >> - Drop the clock-controller sub-node, its binding and the dt-bindings
> >>    header: describe the mux inputs in the SYSCFG node, which remains t=
he
> >>    clock provider with '#clock-cells =3D <0>' (Krzysztof, Conor)
> >> - Keep '#clock-cells' in the SoC devicetrees and the SYSCFG node as LT=
DC
> >>    "ref" clock, not to break the existing users (Krzysztof)
> >> - Make the clock driver an auxiliary driver, whose device is created b=
y
> >>    the STM32MP2 SYSCFG driver (RFC patch 3/4 from Dario)
> >> - New patch: create the SYSCFG regmap in the STM32MP2 SYSCFG driver, s=
o
> >>    that the syscon core doesn't attach the LTDC kernel clock to it
> >> - clk driver: depend on SOC_STM32MP2 || COMPILE_TEST, check the
> >>    regmap_read() return value, drop the redundant CLK_SET_RATE_NO_REPA=
RENT
> >>    flag, fix the copyright year and the order of the local variables
> >>    (Brian). The of_get_parent() change doesn't apply anymore, the driv=
er
> >>    using the SYSCFG node directly
> >> - clk driver: drop <linux/mod_devicetable.h> (Uwe)
> >> - Link to v2: https://lore.kernel.org/r/20261110-ups_mp25_clk_syscfg-v=
2-0-624559bb8ec7@foss.st.com
> >>
> >> Changes in v2:
> >> - Deprecate the '#clock-cells' property of the SYSCFG node and remove =
it
> >>    from the SoC devicetrees, the clock-controller sub-node being the o=
nly
> >>    provider of the LTDC pixel clock (Sashiko)
> >> - Explain why the mux needs a sub-node: its inputs can't be described =
by
> >>    the "clocks" property of the SYSCFG node, which is a syscon (Sashik=
o)
> >> - Link to v1: https://lore.kernel.org/r/20261110-ups_mp25_clk_syscfg-v=
1-0-667829cd290a@foss.st.com
> >>
> >> ---
> >> Dario Binacchi (1):
> >>        soc: st: stm32mp2-syscfg: register the clock device
> >>
> >> Gabriel Fernandez (4):
> >>        dt-bindings: arm: stm32: Add clock inputs to STM32MP2 SYSCFG
> >>        clk: stm32: Add STM32MP25 SYSCFG clock driver
> >>        arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp23
> >>        arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp25
> >>
> >>   .../bindings/arm/stm32/st,stm32-syscon.yaml        |  40 ++++++-
> >>   arch/arm64/boot/dts/st/stm32mp235.dtsi             |   6 +
> >>   arch/arm64/boot/dts/st/stm32mp255.dtsi             |   8 +-
> >>   drivers/clk/stm32/Kconfig                          |  13 +++
> >>   drivers/clk/stm32/Makefile                         |   1 +
> >>   drivers/clk/stm32/clk-stm32mp25-syscfg.c           | 127 +++++++++++=
++++++++++
> >>   drivers/soc/st/Kconfig                             |   1 +
> >>   drivers/soc/st/stm32mp2-syscfg.c                   |  20 +++-
> >>   8 files changed, 213 insertions(+), 3 deletions(-)
> >> ---
> >> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
> >> change-id: 20261103-ups_mp25_clk_syscfg-6a4224156431
> >>
> >> Best regards,
> >> --
> >> Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> >>
> >



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com

