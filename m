Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E36B606A326
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 10:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=17B1vQXt;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TYcsfZoJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/aaaEkhOKM1kBYPyVWNIFAVzDUxHt1eha0HY/wWcypo=; b=17B1vQXteko9bN
	CnWAWokJvBHIsSMKz9F1DoY7JylaykDJdTojB6drQg75ZBFWU6O/St2hzlEm93fY14f+4d6LDRxPB
	FQbAOsuCsFCDWm5Lz4DCrs6yEEfCAO86IsJ8wCv5bjZMumOsmHqQOoT70xkfvBIhmCCnfg2LxbQS/
	5pTpr0wAKtAtYSBSWGGHT9ERSy9yAyG0mUBusPyO3A4ihamKf2hGqokhld7QCUAoljKv0YtbfcBHx
	0TS2Q2md5zGGu6ZxNYueh31t00VsFrbNAKs9AH/xM+vMkVRubVzbokHxjCnyC8EoCpMryQ47z9JCx
	9fqod1UwA/VA+V5f3QyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaW8W-00000005GPa-0Yp3;
	Mon, 07 Dec 2026 10:40:00 +0000
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaW8T-00000005GP9-0dLE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 10:39:58 +0000
Received: by mail-yx1-xb12e.google.com with SMTP id 956f58d0204a3-67da69e7c31so3133960d50.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 02:39:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796639995; cv=none;
        d=google.com; s=arc-20260327;
        b=Dr5HFnldG/btjqpgFdz5AcRvY/MDB+GYzAclkX1TkKofqP/e+Zv9xec3jT5FNSL+dV
         3PuAePMsYSBRSeTEMTlS5Mi55EwZ5icTAB37FQlw97fAtoYJ2puY3wQv0RDtREahj9FB
         ZrTILmlNrsdNaMwBIpSWIBQUtG62iCHUw7C+V7zP2Ql5e80F9+b9RugV7HZ2wrJLOkP+
         XwicC4psKnULfDTzUtrXJDM92CAomW1cvDGyRwYFLmfkq6WMK4UdPOqsUeOYI6Me767e
         IA8LqjgUJpXthe5vsEGJB8QPew8QTyFKgVQCGKpHaYCNZwPejJ1t/sfkM8cwufy1FroQ
         zWTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/aaaEkhOKM1kBYPyVWNIFAVzDUxHt1eha0HY/wWcypo=;
        fh=eM2AeLEME+6eVHc2wRWsgfprfErGv5PeF44ZtwxkAKA=;
        b=AvmxQHiBX5x7MiNkVr/CdosSSzO26a8qIRCnKsaNwTkijeHhmucWjrpJiSV+z+avfo
         IIurpmidFaxyuh/+9hdoruSD0VOKZfbJWHMD3IJmS7U1erJ2Ix1UFagr90/LFR8V4jEU
         99IaZL3g+VOo9Yaz6Oe1Kl8/X9ZpUIWQoxyeoovFo99BlOCGuTDhdgsx9Q1Wb9dGQrZ5
         d2e+x0nHgbZMIHjr5wu3riBimaRky3jWiy+SwxHHUCdFAlm0fMtKMLISuccK8DZZwUFo
         SNGRntyKELVR4E0iSm/nQr//8hKEli5yXrzrV9pbgkf6NRmC/jg5JGpH4CwfIOTrftYs
         tRNQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796639995; x=1797244795; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/aaaEkhOKM1kBYPyVWNIFAVzDUxHt1eha0HY/wWcypo=;
        b=TYcsfZoJrNcnZzRXYJsTindJvEF27OzUSfx5rNC214fg7qRFBP1xlrRt9z9tPsNES3
         SYJck7zbQpA71ORdmHPlnwnMplC1ezMi9A6jBa4vTOWLxpc4h5MKPdi0z9GPdQrhdN5m
         8pSOehUdhik6ASmRMwjCUVyZyha5YrvLL/g9I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639995; x=1797244795;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/aaaEkhOKM1kBYPyVWNIFAVzDUxHt1eha0HY/wWcypo=;
        b=isJs2O5chkOaV8LJR1V3csXLQE7S+iWt9SK22Aqm3+283ghdgUTZyg5mIJxGVDvV/a
         kvfeyZoeoAQksdEChdiMlf4/LxwLIeXb9giMeg/zyzWuu6NOU/hR7H9nyQENmuS7B/Bm
         5TP7WaKTmZo5FTZgx8L5VAA3ys71Mt249Is+xQXA+pAip+MtwBtGXXOayP5HOPdYqDan
         PX8PG/kXZT4zVVTnGryrE2UkotFVOlY/GNWhjyRbUNmtsZEJaP8QazqspMIia6TyB4b1
         w3gdwKuNdpP6nZHGn2kLfcsuns711+CkO46k8inBLgGhET1iH5wHvQr23AO6+aO43cQv
         ziXA==
X-Forwarded-Encrypted: i=1; AL+hErHV1shR+bT6+sxKzZ1BD+5zGvyROMgYjCPD1lXRNw2dlH6i/F+PeTFaRO1GAxBqq0DEu0MGZw6xFWo1iQfVDlBz@lists.infradead.org
X-Gm-Message-State: AB4q+uGFraEH+6V7gj2zfz4dddyKWkoTNP11XZQHMwYkQW3os2anoUnE
	bgsEPB9W5vY6ju/dwXRsQWdrUyo8q6cQxtA1zLso5bdyzFfCsRcNNC64DI8IGiYb9VwfPdGzalI
	gQNp6S5BScJ+/BWaOYvLYL1j6cS+kosHu3f02eboSQQ==
X-Gm-Gg: AZFdTZcDm5PD9ElApjBOliO2gYDk2nh98VKo7O53z4Iet30p7bukWwdgYR+iGuJzSOZ
	tIPY+fdrMpGaZzEFobAKsjgc+nUKmTyrGzL1ZAMYmUL26Li0upgjz86jtJiD/rn9it+Ti2BsQWl
	uaVspS2oT6fXANP4CI0FRpr/xVC32EHMHCyxn7dm1MXGgXHSYWe1jh2O1GXy/yYcz9pVm0YRrUf
	SQqsDSu8xZiQrJN/EmoiHILCFsTRHDCrwODUJeUX1NC5gbnflcjlnu9kbKW+CNHNe1+mcK0k3sC
	aIMFjefIeeE+urxo/MQczvlJ22MGffnFyYbrkzGaMjIgrYT2ptPtqPqkYyBPVOaQw0yraDafsdF
	R1mfHXfRgcXBK27afsRhERbjkbuAjeBeA78ClW9mWLDbZmFAvNS+7pIcdqhKk6TDgw5kaV5k42D
	rGjs2RUDoXqcM=
X-Received: by 2002:a05:690e:439a:b0:67c:2b1:dd30 with SMTP id
 956f58d0204a3-67f7247b820mr2292027d50.62.1796639995630; Mon, 07 Dec 2026
 02:39:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-ups_mp25_clk_syscfg-v6-0-76d65d1b811d@foss.st.com>
In-Reply-To: <20261203-ups_mp25_clk_syscfg-v6-0-76d65d1b811d@foss.st.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 7 Dec 2026 11:39:44 +0100
X-Gm-Features: Aa3M54pWtCXT_eN4XMgnQ2KWdqNJJE1bO77EZT0Wds_KjGCDteXVLSVlM3GEoRw
Message-ID: <CABGWkvr87PqUAgP=XZB5tZVQT6fVhfNn0v1KZP7vPRyHxRzwuQ@mail.gmail.com>
Subject: Re: [PATCH v6 0/5] clk: stm32: Add the STM32MP2 SYSCFG LTDC pixel
 clock mux
To: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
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
X-CRM114-CacheID: sfid-20261207_023957_236542_D453DBE3 
X-CRM114-Status: GOOD (  46.33  )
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

On Thu, Dec 3, 2026 at 6:12=E2=80=AFPM Gabriel Fernandez
<gabriel.fernandez@foss.st.com> wrote:
>
> On STM32MP23x and STM32MP25x, the LTDC pixel clock is selected in the
> SYSCFG DISPLAYCLKCR register among the LTDC kernel clock (RGB output),
> the LVDS PHY pixel clock (reset value) and the DSI PHY byte lane clock.
> The SYSCFG node is already described as the provider of this clock, used
> as the LTDC "ref" clock, but no driver registers it, so the RGB output
> can't be used.
>
> This series adds a clock driver for this mux. It is based on the RFC
> sent by Dario [1] and on the driver delivered in the ST downstream
> kernel.
>
> The SYSCFG node remains the clock provider ('#clock-cells =3D <0>'), and
> the inputs of the mux are described by its "clocks" property. They are
> only described on STM32MP235 and STM32MP255, which have the LVDS and the
> DSI and whose LTDC uses this clock, with new SoC specific SYSCFG
> compatibles. As the SYSCFG node is bound to the STM32MP2 SYSCFG driver,
> the clock driver is an auxiliary driver, whose device is created by the
> SYSCFG driver. The LTDC "ref" clock is left unchanged.
>
> As the SYSCFG node is a syscon, the syscon core attaches its first
> clock to the SYSCFG regmap, i.e. the LTDC kernel clock on STM32MP235 and
> STM32MP255: this clock is kept prepared, with its parents, and enabled
> around each register access. The SYSCFG registers don't need it, but
> this has no functional impact. The LTDC kernel clock is listed first as
> it is always provided by the RCC, while the LVDS may be disabled, which
> would defer all the SYSCFG users.

It has a functional impact on the Engicam MicroGEA-STM32MP257D-RMM,
which is in mainline with its LVDS display overlay. When U-Boot leaves
the display on, v6 hangs the board at every boot. The hang is silent
and comes right after the first SYSCFG accesses, 1.36 s after the
kernel starts. Each access leaves the LTDC gate off and the next one
switches it on again, while the LTDC is scanning out. I get the same
hang at the U-Boot prompt, without Linux, with raw RCC writes that
switch the gate off, on and off again. It looks related to ES0598
2.10.1, with the clock gate instead of LTDCEN.

The STM32MP257F-EV1 with the same software does not hang, so you will
probably not see it on the ST boards. I do not know why yet. I suspect
the memory. The RMM has an LPDDR4 with a 16-bit data bus (half bus
width in the DDR controller), the EV1 a DDR4 with a 32-bit one, and on
the RMM the system dies at the first heavy DDR access after the gate
was switched. It is not proven.

>
> v3 avoided this by registering the SYSCFG regmap from the SYSCFG
> driver, but the syscon users could create it before, all the more as
> fw_devlink defers the SYSCFG probe until its clocks are available. As
> doing it reliably would require an early initcall, this patch is
> dropped. Please let me know if you would prefer this approach.

Yes, because of the hang above. With the regmap registered by the
SYSCFG driver on top of v6, so without the clock, the RMM booted more
than 200 times with the display left on by U-Boot.

Thanks and regards,
Dario

>
> Changes compared to the RFC [1]:
> - parents described by clocks/clock-names instead of global names
> - auxiliary device created on STM32MP23x too
> - SoC devicetrees updated, Engicam board patches dropped
>
> [1] https://lore.kernel.org/all/20261028135915.2665857-1-dario.binacchi@a=
marulasolutions.com/
>
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> ---
> Changes in v6:
> - soc: st: stm32mp2-syscfg: return dev_err_probe() when
>   devm_of_platform_populate() fails (Amelie)
> - soc: st: stm32mp2-syscfg, arm64: dts: st: add Amelie's Reviewed-by
>   on patches 3 to 5
> - Link to v5: https://lore.kernel.org/r/20261201-ups_mp25_clk_syscfg-v5-0=
-aaf559bf6c15@foss.st.com
>
> Changes in v5:
> - soc: st: stm32mp2-syscfg: create the clock auxiliary device only if
>   the SYSCFG node has a "clocks" property, i.e. on STM32MP235 and
>   STM32MP255. Otherwise the mux would be registered without any parent on
>   the other SoCs, and with the existing devicetrees which don't describe
>   its inputs
> - dt-bindings: arm: stm32: add Krzysztof's Reviewed-by
> - Link to v4: https://lore.kernel.org/r/20261124-ups_mp25_clk_syscfg-v4-0=
-894d95dffec4@foss.st.com
>
> Changes in v4:
> - Describe the mux inputs only on STM32MP235 and STM32MP255, whose LTDC
>   uses the SYSCFG clock, and make them fixed for each compatible instead
>   of a variable minItems list (Krzysztof): add the "st,stm32mp235-syscfg"
>   and "st,stm32mp255-syscfg" compatibles, the family ones being shared
>   with the SoCs which don't have this mux
> - dt-bindings: arm: stm32: drop Krzysztof's Reviewed-by from v3, as the
>   binding changed substantially (minItems removed, SoC-specific
>   compatibles added); it needs a new review
> - Drop "soc: st: stm32mp2-syscfg: register the syscon regmap": the
>   syscon users could create the SYSCFG regmap before the SYSCFG driver
>   probes, and the regmap was leaked or left registered on errors
>   (Sashiko). The syscon core thus attaches the LTDC kernel clock to the
>   SYSCFG regmap, see above
> - soc: st: stm32mp2-syscfg: add my missing Signed-off-by to the patch
>   from Dario (Sashiko)
> - Link to v3: https://lore.kernel.org/r/20261118-ups_mp25_clk_syscfg-v3-0=
-935de791a4ce@foss.st.com
>
> Changes in v3:
> - Drop the clock-controller sub-node, its binding and the dt-bindings
>   header: describe the mux inputs in the SYSCFG node, which remains the
>   clock provider with '#clock-cells =3D <0>' (Krzysztof, Conor)
> - Keep '#clock-cells' in the SoC devicetrees and the SYSCFG node as LTDC
>   "ref" clock, not to break the existing users (Krzysztof)
> - Make the clock driver an auxiliary driver, whose device is created by
>   the STM32MP2 SYSCFG driver (RFC patch 3/4 from Dario)
> - New patch: create the SYSCFG regmap in the STM32MP2 SYSCFG driver, so
>   that the syscon core doesn't attach the LTDC kernel clock to it
> - clk driver: depend on SOC_STM32MP2 || COMPILE_TEST, check the
>   regmap_read() return value, drop the redundant CLK_SET_RATE_NO_REPARENT
>   flag, fix the copyright year and the order of the local variables
>   (Brian). The of_get_parent() change doesn't apply anymore, the driver
>   using the SYSCFG node directly
> - clk driver: drop <linux/mod_devicetable.h> (Uwe)
> - Link to v2: https://lore.kernel.org/r/20261110-ups_mp25_clk_syscfg-v2-0=
-624559bb8ec7@foss.st.com
>
> Changes in v2:
> - Deprecate the '#clock-cells' property of the SYSCFG node and remove it
>   from the SoC devicetrees, the clock-controller sub-node being the only
>   provider of the LTDC pixel clock (Sashiko)
> - Explain why the mux needs a sub-node: its inputs can't be described by
>   the "clocks" property of the SYSCFG node, which is a syscon (Sashiko)
> - Link to v1: https://lore.kernel.org/r/20261110-ups_mp25_clk_syscfg-v1-0=
-667829cd290a@foss.st.com
>
> ---
> Dario Binacchi (1):
>       soc: st: stm32mp2-syscfg: register the clock device
>
> Gabriel Fernandez (4):
>       dt-bindings: arm: stm32: Add clock inputs to STM32MP2 SYSCFG
>       clk: stm32: Add STM32MP25 SYSCFG clock driver
>       arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp23
>       arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp25
>
>  .../bindings/arm/stm32/st,stm32-syscon.yaml        |  40 ++++++-
>  arch/arm64/boot/dts/st/stm32mp235.dtsi             |   6 +
>  arch/arm64/boot/dts/st/stm32mp255.dtsi             |   8 +-
>  drivers/clk/stm32/Kconfig                          |  13 +++
>  drivers/clk/stm32/Makefile                         |   1 +
>  drivers/clk/stm32/clk-stm32mp25-syscfg.c           | 127 +++++++++++++++=
++++++
>  drivers/soc/st/Kconfig                             |   1 +
>  drivers/soc/st/stm32mp2-syscfg.c                   |  20 +++-
>  8 files changed, 213 insertions(+), 3 deletions(-)
> ---
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
> change-id: 20261103-ups_mp25_clk_syscfg-6a4224156431
>
> Best regards,
> --
> Gabriel Fernandez <gabriel.fernandez@foss.st.com>
>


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

