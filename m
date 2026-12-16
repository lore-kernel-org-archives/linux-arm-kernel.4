Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF55606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oozuqbOl;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ke85c6It
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rx735uXLvmdSiqmULdlnz2jYtdZT70GMR1zmBKg80Bc=; b=oozuqbOlSOJnXnsAaYTtaDt4ci
	v0M8X5/5sG25GBjbUnvHXo0Q1k8XAcmzNBybnMTTQCVkT7u4niiesZYtHQHzXz2ZtS4rY+WxL/vGG
	ubCwDBys0QQvi6+TNRRxgDVt3VsSLBiSQ+oDRa2K6s/sxzti1khkSBBeGrg+PBms4zWP1dUHqTPPt
	uTh+Ovi0Atm/Xze1wasmPeGrsWxWAruMz0CKJuSt2ITwi0lx8DYyZNu/L+AV/Lq80lvcVHGozAQC5
	MXp96L2HuoYU3isGt1NaZ3ygQsk5ytuOMSgi6cxhc8x21fAZKB9oIP95t6Yu+hf+Q9NghegsEoq4b
	q5DF7qqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzs-0000000DWck-44HX;
	Wed, 16 Dec 2026 11:16:36 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzo-0000000DWZV-2uih
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:16:34 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1194524f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419790; x=1798024590; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rx735uXLvmdSiqmULdlnz2jYtdZT70GMR1zmBKg80Bc=;
        b=ke85c6ItLSsqXGFQcIQuFCBk2y2erTqh8o3uOIRjDZOXZlTDb5c9CHj1iOWE6y3LVS
         KHV7i0C6KmGUcRkVJw+E+hV6KBss0WrDpTVE8Bqme34Q5ORXoho6WdadQ3xoT13oMkiW
         XUubNAG2BIywK6KxM6T2CNCGgMDB5XQNIlFhrdDBZfHRdJcfEDINMEpNky/WPn3Zb1Jr
         MwBKJ7uTaEDzPa47N7PvxgZHRAibtN4kJQMca6JNe05FmYzfnV78i3T039WiUECyAMXv
         POl5ovdfzGo59oz4n5ZCCaZLf/LDYFPSgMgMOPM9Fy//XlaXvhJl+qUedJZ/ZGcETAzf
         DTQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419790; x=1798024590;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rx735uXLvmdSiqmULdlnz2jYtdZT70GMR1zmBKg80Bc=;
        b=PBvDncPtYkjCvwXHl19bOguTWFLD9XL/Kgtbiv9m/4zB8r8t82u82l3XCYl2GfPyK7
         wXp1PzE28lsUPopxk+w1ngSFFzy60KAigqi+IlU0KymqTx+JjhmhraFQyg/7dt6EnSbo
         VMw4AIfBjIdQgmhTOIXSCeuRha+adAtazNwCziMWl3Qn5LZtp0loQ/ZXs0h2GriDZtUf
         nGxsO0AocLfxwQpex2sRf8vxGQ5Ye3sM470AZQbfFK22peFEeyCmnT3SPxDQYEV6EEn3
         q7ejQETLJBg+gzT1RkaZmb0opb8f/HRHYBRgNg6B0Pu9NzqfFH2IgMvxcKUDR2FXNp0C
         SniA==
X-Forwarded-Encrypted: i=1; AL+hErG/lCBKZaVDr1SVYg3ms9NbtlCERUaTTQudc0Aap0uBbQPQnXkSlwPLOzVswvMFMX/xg+DTb0/FMwrIx+7Xd+ya@lists.infradead.org
X-Gm-Message-State: AB4q+uFe87M3Fd75KAgXJVhSd9cQEvQ0hYRwZLaWR0JUBepHBL4US9C0
	fgJ0Cm9/xjCVil8lpfDf78wVGj6f+tFlbjtaBBRc5hMemiMGqTWeGbSjrARJTJiSbD3aTsACG6J
	z4FuY5eFe8Q==
X-Gm-Gg: AZFdTZdZtEcGVjmF4C9NHvMKGPRLJdn6UwU0AGKbNm0OsvWmCBvylpDJv7qnaTQsxhL
	5tSAW6+rceiQbo9Ds0u1N0d8ceKNhshn2VQBUjaaNDpfGaaV0sb0aDZrn3FsSvMVD9fcPRBz693
	iCeJoqT7K9GfSLK0QOQcydAikRDiXJLnbDJW0bNhy3IcQokZsPBDkiFVMEGmAVhe5pAfKSwZNr/
	qrdMXY6A6tRf2PDUI0KtaU/GlOkM0oAOLntAcwYEgBB/dfcuIybrfFXNQvvYI3O7BSU2Q+C01IL
	qYfJXEWWt/ON4rNwSTpEB+xZwZW/Prk99TvqfqbwUrEGZnbtlliATKutaeH7Y7tKCw5Ug2Ey/uF
	BfEuNeqVQe1H6erhJGcL+HyRuRTkguZW4eP2MuaSmdceUe+qeMQnVEkPM5zG8kJX51eUmvAca0k
	xrasdSqLsojkkQfr+QqAgWd+H2vzM1mClqWLZ7w7oflaM/wucZvzpMIoABOmSKDnWE84zJSRMr1
	TOA2rIOS+gzWixQABl3WMKS5s3No/L8wH5z3rMpHiPju5xuaCgIG9DnF3th9pNj55mDXjL+JG2N
	9payqjLmVXx9FEPYlmtT8ot+2++f9abhYwrzL2/UZAgqysE1M8g4TgbHANIvUflZhCPU
X-Received: by 2002:a05:6000:26cb:b0:4e9:e8e3:13eb with SMTP id ffacd0b85a97d-4ea7fe1ad5emr3386334f8f.47.1797419789776;
        Wed, 16 Dec 2026 03:16:29 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:29 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Subject: [PATCH v6 0/7] ASoC: meson: gx: add base support for I2S audio
 input
Date: Wed, 16 Dec 2026 12:16:18 +0100
Message-Id: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAJzImsC/23PQWrDMBAF0KsEreuiGcmSnFXvUbqQxuNGpbWLl
 YiE4LtHTupgipcf/vvDXEXiMXIS+91VjJxjikNfgnnZCTr4/pOr2JYsUKKRTkHlT23sq4Z8CLq
 WRI0Wpfs7chfP9533j0dOp/DFdJzx3DjEdBzGy/1Qhrn32GwA/zYzVLKyXeCOG3QW4C34y3cMI
 7/S8CPm2YxraBeIBSrXsg4ELSu9AdUK4vOiKtBbIxUgSWtoA+onBCmX97MuELU1RhsAF+oNWK8
 guAXWBergiEB5CIj/4DRNN6tuwsiTAQAA
X-Change-ID: 20260831-audin-9cabb450cc94
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8016; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=4bQkRP/Ebcfdw7LcxPGVPhut8J4bMjJ5yOjeWv0w6Yo=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxez+XBmsyqIWW7J3LnDQcTQtrUkPNjPb+sLo3NfwQ
 3LJWes6SlkYxLgYZMUUWVim3/tdUKr20DjhZAHMHFYmkCEMXJwCMJHOWIb/UTsfX3H3FXj46lKh
 7Mtp1r4aptmTLuuFFjgsDE/3tls1j+F/vUftmbeedns4/a+7ubNPbPe+zFn+T7/Ywao879uNhQr
 cAA==
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031632_786733_5C60C9FB 
X-CRM114-Status: GOOD (  26.22  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series is the 2nd part of the initial RFC [1] proposed to add audio
input support to the Meson GX SoCs. After the AIU reshaping series [2] that
has recently been merged, this one adds the audio input path itself.

Apart from some glue commits, the core commit is the 4th one which adds
the AUDIN driver. Following an offline discussion with Amlogic engineers
it turned out that AUDIN includes several IPs, the most important of which
are the I2S/SPDIF data formatters and input FIFOs, and PCM IN/OUT.
Codewise AUDIN behaves almost the same as AIU: it gets the
entire register range, it handles peripheral clock and reset, it
instantiates the I2S data formatter as widget and FIFOs as DAIs.

Resulting capture topology is:
  pads --> AIU I2S Encoder -> AUDIN I2S Formatter -> AUDIN FIFO -> RAM

This series only adds I2S input support, in 16-bit mode only. SPDIF, PCM
and 24-bit modes will be done in follow-up series.

This series includes all the changes related to this work (dt-bindings,
drivers and device-tree) in order to give the full picture in one single
place.

Unfortunately, since no Meson GXBB/GXL board available in the tree features
an I2S capture capable codec, this work cannot be directly tested out of
the box. To test it an external codec must be connected to the SoC.
When working on this series, a custom hat board with an NXP SGTL5000 codec
has been plugged on top of an Odroid-C2 (GXBB). The last commit of this
series fully details all the device-tree changes which are required to
finalize the support for this scenario.
With this hardware configuration it has been possible to successfully
validate the implementation with:
- alsa tools (arecord)
- pcm-tests

[1]: https://lore.kernel.org/linux-sound/20260411-audin-rfc-v2-0-4c8a6ec5fcab@baylibre.com/
[2]: https://lore.kernel.org/linux-sound/20260610-reshape-aiu-as-axg-v2-0-cac3663a8b51@baylibre.com/

Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
Changes in v6:
- Rebased on top of v7.4-rc6, which includes the following gx-formatter and
  aiu-fifo fixes that this series now depends on:
  https://lore.kernel.org/linux-sound/20261111-gx-formatter-use-spinlock-v2-0-763241aeca52@baylibre.com/
  https://lore.kernel.org/linux-sound/20261113-aiu-fifo-fix-sleep-on-spinlock-v2-1-f72015c933bf@baylibre.com/
- Use regmap_update_bits() instead of snd_soc_component_update_bits() in
  the FIFO DAI 'trigger' callback. This aligns AUDIN with the fixes
  done in AIU. [Sashiko]
- Extended the AUDIN register range from 0x148 to 0x400. As confirmed
  offline by Amlogic, AUDIN spans the whole 1KB range and it hosts more
  IPs than the I2S/SPDIF supported by this series.
- Added 'include/dt-bindings/sound/meson-audin.h' defining the indexes of
  the AUDIN DAIs selectable through the sound-dai cell.
- Krzysztof's 'Reviewed-by' tag on the dt-binding commit and Jerome's
  'Reviewed-by' tag on the device-tree commit have been kept since the
  changes above don't modify the structure of the binding/node, they only
  extend the register range and add the DAI index macros. Please let me
  know if you'd prefer to re-review them.
- Martin's proposal of a generic 'amlogic,audin' fallback was dropped.
  As agreed offline 'amlogic,gxbb-audin' is kept as the only fallback
  compatible and he will use that also in Meson8/8b once AUDIN support
  will be extended also there.
- Link to v5: https://patch.msgid.link/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com

Changes in v5:
- Take the PCM stream lock in the FIFO polling timer callback and skip
  re-arming it if a trigger already did so, fixing a race on quick
  PAUSE_PUSH -> PAUSE_RELEASE transitions. [Sashiko]
- Cancel the FIFO polling timer in the DAI 'shutdown' callback, so the
  timer is guaranteed to be stopped before the DAI data is freed on
  driver unbind. [Sashiko]
- Fixed commit message for commit 'ASoC: meson: aiu: add I2S Capture DAI'
  as requested by Jerome. Since the code is unchanged I kept the
  'Reviewed-by' tag.
- Link to v4: https://patch.msgid.link/20261001-audin-v4-0-2476646118b5@baylibre.com

Changes in v4:
- Dropped the family compatible 'amlogic,gx-audin'. 'amlogic,gxbb-audin'
  and 'amlogic,gxl-audin' are now the compatibles for GXBB and GXL SoCs,
  respectively, with the former also used as fallback for the latter.
  [Krzysztof]
- Link to v3: https://patch.msgid.link/20260922-audin-v3-0-a760312c076c@baylibre.com

Changes in v3:
- Fixed i2s clock divider disabling in 'aiu-encoder-i2s' 'hw_free'.
  [Sashiko]
- Specified const value of "#sound-dai-cells" property in dt-binding.
  [Sashiko]
- Advance 'last_pos' by whole periods in the FIFO polling timer to avoid
  drifting period notifications. [Sashiko]
- Link to v2: https://patch.msgid.link/20260917-audin-v2-0-38de4bc1de34@baylibre.com

Changes in v2:
- Dropped FIFO child nodes from AUDIN in device-tree. Now AUDIN is the
  only sound component and FIFOs are its DAIs. This is the same design
  used in AIU. [Krzysztof]
- Renamed driver compatible, using 'amlogic,gx-audin' as fallback and
  'amlogic,gx[bb|l]-audin' as SoC specific. Fixed also other reported
  comments on the binding. [Krzysztof]
- Adjusted headers inclusion in 'audin.c' and spacing in the empty entry
  of 'meson_gx_audin_of_match'. [Uwe]
- Replaced 'snd_soc_component_read' with 'regmap_read' in 'audin_fifo_pos'
  in order to prevent sleeping in atomic context. Also changed the hrtimer
  from hard-irq to a soft-irq one. [Sashiko]
- Added 'sync_stop' callback in 'audin_component' to ensure the hrtimer is
  fully stopped before attempting to restart the stream in a
  "start->stop->prepare->start" scenario.
- Link to v1: https://patch.msgid.link/20260912-audin-v1-0-7fbefe928711@baylibre.com

To: Jerome Brunet <jbrunet@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Valerio Setti <vsetti@baylibre.com>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-sound@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org

---
Valerio Setti (7):
      ASoC: dt-bindings: add amlogic,gxbb-audin
      ASoC: meson: build gx-formatter as a separate module
      ASoC: meson: aiu-encoder-i2s: ensure clk divider gets disabled in hw_free
      ASoC: meson: add AUDIN driver
      ASoC: meson: aiu: add I2S Capture DAI
      ASoC: meson: gx-card: add support for audin FIFO
      arm64: dts: amlogic: gx: add AUDIN node

 .../bindings/sound/amlogic,gxbb-audin.yaml         |  69 ++++
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   9 +
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi        |   5 +
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi         |   6 +
 include/dt-bindings/sound/meson-audin.h            |  11 +
 sound/soc/meson/Kconfig                            |  14 +
 sound/soc/meson/Makefile                           |   7 +-
 sound/soc/meson/aiu-encoder-i2s.c                  |  12 +-
 sound/soc/meson/aiu.c                              |   7 +
 sound/soc/meson/audin-fifo.c                       | 405 +++++++++++++++++++++
 sound/soc/meson/audin-formatter-i2s.c              | 174 +++++++++
 sound/soc/meson/audin.c                            | 189 ++++++++++
 sound/soc/meson/audin.h                            |  30 ++
 sound/soc/meson/gx-card.c                          |  16 +-
 14 files changed, 939 insertions(+), 15 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20260831-audin-9cabb450cc94

Best regards,
--  
Valerio Setti <vsetti@baylibre.com>


