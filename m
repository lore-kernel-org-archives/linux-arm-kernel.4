Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF75E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cI+nZN3e;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VpVmygGg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=50e5Z0V1MDOwFelPuD9wgXHYbgZG+8AHATGS9t3jUYs=; b=cI+nZN3eZ8h6pC
	n6EqwRFTXCBp3XcHuESZeSetATzbRdCO49PU59JHKHsCatDYsoaWvlD4/l7+Mp5ja/0Uud+IUZ3Pw
	c4aBmpg/ZUWmh1fCl7/loP7wFIGstVzOxDD/2zRGP22ysv+V5oyomCQs1B+QlvXN8iSpGwyN3+9//
	miPb3OxmwcCHmEIb6b9OocbDLMaKg+ayILsRu3BKMUUp5c7TfaaXZP3j70tPV0rhMDnYIA2AW2Rae
	uzHDhT61W3i2pjSH+AfdxfavnNqGn29Cfe/BsTHboux6Yse20Dm1jLz9Ao3hsT5iAF6FamqgMg+tz
	r/rkJNLgR1eeBYkcoReg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ35N-0000000Dz4x-0S9D;
	Thu, 03 Dec 2026 09:26:41 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ35B-0000000Dz10-3wB8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:26:39 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c50e26763a4so1455892066b.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 01:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796289988; x=1796894788; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=50e5Z0V1MDOwFelPuD9wgXHYbgZG+8AHATGS9t3jUYs=;
        b=VpVmygGg+QZzW7zDTeOWGZOQaIV926PhR07y4FuhT0EtMg9sBpjCdnn1q4+hcC1IJs
         XFZo7H43ClmsSCqCHxx7JozLT6RfnmmTVk5y2wUdbw6oHujmPDoc2V6SM5hqHy/IdCe2
         S2mdfSBnFF//Uq42JTaR3bnbMhRyhethPad85fAlMx8R/z8hda2zGP9ZqxmBRWXxL4T+
         DVejJP1Ou7GrDCGRSvf3jByaPg98/cxWhosnxuypay1MA3rdNRZNPWCs0EW8ChKEXQnq
         RQ+GIrz1SmWISthgHzvOsFl6cq5XB8iKZxs8r8zn7EKNrcGff665+b4ITwS5HRFf05AA
         DQxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289988; x=1796894788;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50e5Z0V1MDOwFelPuD9wgXHYbgZG+8AHATGS9t3jUYs=;
        b=sV/WEcp7/Vpca2bqvNTSyj8/oZwMByBCm3XXiHxPw3Kjkg6vfiuABfpdOYKHEZpLLK
         RozXmbCUNEv/bUkbPNsp8C530VjzRiqn02smxO4zD7wdiSsVZmx2uIxg+CGbRBWDgWbX
         TNB0DUcuoX8RRSsPDJXeyP33SmJP/NMr72cFuCLiwIm6rlfNhPTOSR+FjuMSK2k/12IO
         QXQIIqb/py/PoL2hoTBvEX2luVzJgPrjg73woisTBYnlkN4Oru9JjPnYtct+OvrjEJOY
         xTXm6IiNFieUHEeb75mfiKjKTCuORJrtPbuy1LYDRXo3xWq1qhQ9OhB6UWtYtGmHLbEc
         eOkA==
X-Forwarded-Encrypted: i=1; AL+hErHmZdn0viWAYKX4Q5r0E/zbKXy33Iu4CbIHmb1Ea30scFPbgQAhD84Ice//1Budh6DtzNq7npnSJZ6RXEut24gT@lists.infradead.org
X-Gm-Message-State: APuU4Z9Lv6m9b2Ij+Ly0FfOdVvNSkZajgRBLa6t0ohYtwnTCE1raVnTY
	/lbT/Lt5800gssR4RTgWGyU275mNEekhXiwYvg/IjqhjKZ+kUmPx0+rHF32BOQudQsk=
X-Gm-Gg: AZFdTZeN5O7CEdOAKd1yHmMZ3THA4+7yja+Fc7c82CHT1zruZWONhgQZyJ0ckrbTFcC
	2WWJW5hwA4XIXi+bJWGO7uPAo2jcVGJedUM9CXiVWstAK2IBQ0niolApC9VJ+45KPiaB7kYUBcI
	C7DOsfcJFJ5v0OmpzEr1+AGGgX1vlVmEEUz0j3xv5yp5bmNUcnK3/gTMeeGG2coGzUYK+fQck0r
	oQE96dyMmy5pVGnBsWeas93jMvzndh7BCS1MpzRXqv9sEnHSTtOIAeYE7zvNfNaRR6UfKwWWACT
	lmzFHL1UJ5Q/AuFn7YgJbFnHPpSwyy4ZyRmm3LPQ7XJdKj+B0KWo+CjEWN/j07WyPI1VOzJf6zu
	NZUah68kCLTr7ZqzqxT95k7QfD5TqVqUTySLV9/axWUVIS0XgAdgsCxVJaWhBfNgz/J2olvKmzG
	dZDlLcMHEogAeD8UCZNDVcPON0oaQEkASKl2QqI0LDCriqEmd1AGYOYo70ACqXTOYIHVn1yFMl4
	iA9Vr3Eu7LeZ3nKrFcGhNGDXoQy84WQEGLtUpFfNy0ZBUoY4+UA259davzTOFBRFUZf3tYsps6I
	g6aWLNu2t80+4YDHVfWi7gKRryXY31UVdBpNNNJuwL9oskE9
X-Received: by 2002:a17:907:7f91:b0:c50:c04d:cbb4 with SMTP id a640c23a62f3a-c513ac9f641mr3675407066b.43.1796289987841;
        Thu, 03 Dec 2026 01:26:27 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68788sm1447984366b.29.2026.12.03.01.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:26:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v9 0/2] Add Amlogic S4 audio clock controller support.
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jiebing Chen <jiebing.chen@amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, jian.xu@amlogic.com, shuai.li@amlogic.com, 
 zhe.wang@amlogic.com, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
References: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
Date: Thu, 03 Dec 2026 10:26:26 +0100
Message-Id: <179628998637.3767986.5122953518460303253.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5608; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=9UStglag9yUrT2BXwndw0tuf3fJlIZh5IMiGjH0gsXQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCpof0819rd7npHFnXG6MyZ/HJo01s5rUWyaJMb9oZD
 m948+9iRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACZSwMfI8Dl4UaqfplnRk/Xp
 RWIGKXMOrTPkryxKnxXGcEwj69kibkaGXk/Pvhdb/6RFZmeG/VPxNed/PvmL82cntc+cpgU3Liz
 kAQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_012636_038788_1153F9BB 
X-CRM114-Status: GOOD (  26.40  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 11:14 +0800, Jiebing Chen wrote:
> S4 uses the existing AXG audio clock driver and reuses the SM1 and
> G12A clock hardware. Pad clock and data selection is done by pinmux,
> so those pad clocks are not registered. The controller has an internal
> reset line, like G12A and SM1, and an audio power domain that must be
> enabled before use. The new compatible is amlogic,s4-audio-clkc;
> power-domains is required for S4 and forbidden for the other
> compatibles. 
> 
> Signed-off-by: jiebing chen <jiebing.chen@amlogic.com>
> ---
> Changes in v9:
> - Separate out the clk-related patches for independent submission. .
> - Link to v8: https://patch.msgid.link/20261110-audio_drvier-v8-0-1489241e4c83@amlogic.com
> 
> Changes in v8: 
> - The S4 clock-enable macros now have an _S4 suffix, and S4 uses its own source mux at the correct bit instead of the SM1 one.
> - Align the new CTRL0_BCLK_ENABLE_SHIFT and CTRL0_MCLK_ENABLE_SHIFT macros with the existing style: two spaces after #define, 
>   and the values lined up with the other CTRL0_* macros.
> - Rename the DAPM supplies from I2S BCLK Gate and I2S MCLK Gate to I2S BCLK EN and I2S MCLK EN.
> - Connect both clock supplies directly to OUT EN. They are no longer chained, so the audio path does not pass through them. 
>   OUT EN enables BCLK and MCLK when it is powered on. The audio path remains IN -> SRC -> OUT EN -> OUT Capture.
> - 5 V regulator. Drop regulator-boot-on and regulator-always-on from vcc5v_reg. It stays the amplifier VCC-supply and is enabled only when the amplifier is in use.
> - Unused codec. Remove the dmics node. Nothing referenced it.
> - Amplifier name. Change sound-name-prefix from 10U2 to Analog_PA, and update the audio-routing entries to Analog_PA INL, 
>   Analog_PA INR, Analog_PA OUTL, and Analog_PA OUTR.
> - 64 kHz clocks. Keep CLKID_HIFI_PLL at 1179648000 for the 48 kHz family and CLKID_MPLL0 at 270950400 for the 44.1 kHz family. Add CLKID_MPLL1 at 393216000 for the 64 kHz family.
> - Coaxial SPDIF output. Add spdif_out_h_pins in meson-s4.dtsi. GPIOH_4 is muxed as spdif_out_h / spdif_out, with a 3 mA drive and the bias disabled. 
>   &spdifout_a uses that pinctrl so the coaxial output can be enabled.
> - Disabled by default. Mark the audio controllers, the audio clock controller, and the audio arbiter as status = "disabled" in meson-s4.dtsi. AQ222 enables only the instances it uses.
> - Codec supply. Move AVDD-supply = <&vddio_ao1v8> out of the SoC dtsi and onto the board-level &acodec node.
> - Add the missing blank lines after the new power-domains property and after the new allOf conditional block.
> - Link to v7: https://patch.msgid.link/20261021-audio_drvier-v7-0-2b9aeae9cb8a@amlogic.com
> 
> Changes in v7:
> - Use the supply widget to manage the tocodec clock enable signal.
> - Remove redundant MPLL frequencies.
> - Fixed dt_binding warning
> - Link to v6: https://lore.kernel.org/r/20260126-audio_drvier-v6-0-99e350855bc2@amlogic.com
> 
> Changes in v6:
> - Fix the problem of string for Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
> - Remove clock pad register, and it will be submitted as an independent patch.
> - Redescribe sound/soc/meson/g12a-toacodec.c
> - Link to v5: https://lore.kernel.org/r/20250710-audio_drvier-v5-0-d4155f1e7464@amlogic.com
> 
> Changes in v5:
> - Fix warning Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yam when make dt_binding_check
> - The audio reg is mounted below the APB bus in dts file.
> - Deal with pad clock in a distinct controller.
> - Fix warning for sound/soc/meson/g12a-toacodec.c
> - Link to v4: https://lore.kernel.org/r/20250319-audio_drvier-v4-0-686867fad719@amlogic.com
> 
> Changes in v4:
> - fix dtb check warning 
> - add maxItems of power domain for dt-bindings
> - fixed audio clock pads regmap base and reg offset 
> - use dapm widget to control tocodec bclk and mclk enable
> - Link to v3: https://lore.kernel.org/r/20250228-audio_drvier-v3-0-dbfd30507e4c@amlogic.com
> 
> Changes in v3:
> - remove g12a tocodec switch event
> - Modify the incorrect title for dt-bindings
> - Link to v2: https://lore.kernel.org/r/20250214-audio_drvier-v2-0-37881fa37c9e@amlogic.com
> 
> Changes in v2:
> - remove tdm pad control and change tocodec base on g12a
> - change hifipll rate to support 24bit
> - add s4 audio clock
> - Link to v1: https://lore.kernel.org/r/20250113-audio_drvier-v1-0-8c14770f38a0@amlogic.com
> 
> To: Neil Armstrong <neil.armstrong@linaro.org>
> To: Jerome Brunet <jbrunet@baylibre.com>
> To: Michael Turquette <mturquette@baylibre.com>
> To: Stephen Boyd <sboyd@kernel.org>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Liam Girdwood <lgirdwood@gmail.com>
> To: Mark Brown <broonie@kernel.org>
> To: Jaroslav Kysela <perex@perex.cz>
> To: Takashi Iwai <tiwai@suse.com>
> To: Kevin Hilman <khilman@baylibre.com>
> To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Cc: linux-amlogic@lists.infradead.org
> Cc: linux-clk@vger.kernel.org
> Cc: devicetree@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-sound@vger.kernel.org
> Cc: linux-arm-kernel@lists.infradead.org
> 
> ---
> Jiebing Chen (2):
>       clk: meson: axg_audio: add S4 support
>       dt-bindings: clock: meson: Add audio power domain for S4 soc

Please check Documentation/devicetree/bindings/submitting-patches.rst,
bindings comes first. I've re-ordered while applying.

-- 
Jerome


