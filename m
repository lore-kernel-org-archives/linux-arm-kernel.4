Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8833C606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 20:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DBONoyvR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKTIz4+C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=; b=DBONoyvR1QFifSpiJWpEJWQCex
	lCp5M9gljbRFfiUK30h1uKd0gn+GILBNu6WF7FadxMVgSVwSYn5REF9/BDYrnaM57xuVL/Pdx8HiO
	RGSlRzrJNqxHbR9+7S1axVd3drh/AwHLH55AxBkuhBegleadi0RrZXwYFAxEPlBmQcVoUTQaqkukI
	r/PVgAYwQdQS7TGjMuUkCtY1s5NcatCaaXlL+FLju/B301hRG4ZLhuAOpArD/fpMRxAY21CBTdff+
	Bk5Uh9yIZIDw1Lyrde96TDuH5i8l+g6e6XiY8qD/hPE/jNy2mDXliCEDRQgUL5O3G3sXIlSg7KsDk
	YDKVRjZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf16d-00000005JWQ-0eYw;
	Sat, 19 Dec 2026 20:32:39 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf16Z-00000005JVS-35mH
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 20:32:37 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so26496505e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 12:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712353; x=1798317153; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
        b=oKTIz4+CkjoYmPc2qz+rENHAU3jPYYcCt743RzNt0wzXNlNHUzioIG7OtMfKCdOLM+
         G4MKXVM9Cl9paaLzmTi0vRk0KeO3+2/JndDdcrOLZSh4KLTubQ3YBqUbhMRNjqVXVjNQ
         kr0ILj0pcPrL2YJARsUjcUZ197QxsAb8GQuYHFKSNZhCf23Nkl4eCqL6PIGWMO1qZYeV
         HRtY0upTg8UbH2jAXXCVqDQTR7jn/pgNstqFYrJUuAJ0nuhqayhsVfOgrXNuslo6/ua0
         bg+0Z2ZN15M3OwSgZppu3zO6gy4UvAXo8kUEDcbZ75/GZurMUdk6590SGt/2QNo/MesL
         GYpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712353; x=1798317153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
        b=CgcxiXFOMTMGf6GnacvePAOZvkDWQgXY41SCnOVi/3X2EH19R32rDEsPK19SZZzQCa
         uH0QZStHSk6J/0PYdbC3G/dzgyQWWzi9VbdL49rFp44NQ6f/sjw/H5ijfAEjJ8RHZTF5
         isTtsNltvxtxlnwnnWmve3Hy3vwoC26P0wsHDHuHlaD21BlHeQ1H+cLSLl21QNF4Qiqd
         DxEtg/ddQcKD7xaevit0W+Yjw7hMykwEITVke6Npi3SH3Q5ae55rVDXZewtvcAw09aqC
         RUZ4/LL31JZKDW3EvdG3jIVpmGxowHHehdbrTRxbqiIFQPDirW5Y5jEXXkGM/KF6m9hQ
         x8yg==
X-Forwarded-Encrypted: i=1; AL+hErHFBrxHgrVGxsPAt0JGcTkMZvnWUHA5aMObvDiWCV4fGl12PTQK6QnoNobcjhCwg7fBd1tvTXQOaG+xkSF6bqOY@lists.infradead.org
X-Gm-Message-State: AB4q+uHkfPYdKcdiwcOkOLFkhLaX7r4VDKoO/lkAm0b+gFLG6HKl48PY
	BGivygixoUL9jhTnQv/t1bskpVHfFcCyq9Ap4wekzRWJN2CJl8G9Y7EE
X-Gm-Gg: AZFdTZfMYtDoU8Oy3bFDi3TQnu/mG5Df/ebo47VSOuUnUrixQIe1Uk50tSTcHIea2Wm
	WfqZK95udcWf2Feoos9uoFTo96Z+3s0ypC56th4LBG/pqIvwOdch4jQm4UijC+mBlaIpKZyxpzR
	3isG51HSHPrvZJSS+4k++AsrIl1mpc0lJP5CttsnJwVQ6AF9W3eTceeZd0L1hdCUf/xjxhYpT+t
	YWsNMoiwkxzYi+ha3XZ7iRaCIyCcalEVRv+w4y0c6jWPVrikESR7duasRwwSopBE5+TVzlqEGAG
	25OjHzgnmUfaAv6Vsxdf00F091LWDxgfBeaiLOSKaQxy+I3iR8/7QE/1cueUSStEzHMCk+Kkzkj
	tDXqv+l9VoYw2WnuKczWVutzg5DlbLQXyg/w28uu7fVzTYbGmyYN72fddoTauIxnyp++Tc1ZjNF
	mLuE9iVNVyDeY74TX6GD1OSIQX2lhbxC86ceVzcc25cZivnradqBLgnMjXvkaeUtJZxcHPOhYki
	qNfkcWzoQGAj5lVJwsYhfZz20uLdniG6HeyN+/SKXRI86+X6WISNiHJdOxgB27S6BsRDTyXok8H
	OZWT62M6y22vhRNSHdGvcw+78K6RLrwYge+q9pwex1NmUP6w168FW7NIa56eMRdXn3wTLQs3DRh
	xLSh0t42KVOYs7JglfgqHMbRlf9iussNyOadR6SP62T4=
X-Received: by 2002:a05:600c:a085:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bdb256837fmr46497355e9.22.1797712353074;
        Sat, 19 Dec 2026 12:32:33 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:32 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Subject: [PATCH 0/6] Add Allwinner A100/A133 audio codec support
Date: Sat, 19 Dec 2026 21:32:03 +0100
Message-ID: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_123235_822691_4C290B48 
X-CRM114-Status: GOOD (  17.08  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the audio codec embedded in the Allwinner A100
and A133 SoCs and enables it on the Baijie HelperBoard A133.

The codec contains its own playback and capture FIFOs, so the driver
registers a single component with two DAIs, the FIFO interface and the
analog codec, which a simple-audio-card links together. It supports
playback at 8 kHz to 192 kHz and capture at 8 kHz to 48 kHz, the headphone
output, the line output, both microphone inputs, runtime PM and the DAC/ADC
high-pass filters. Jack detection and the DRC block are not supported yet.

The line output can be wired single-ended or as a differential pair. In
single-ended mode the line out volume and mute controls only act on
LINEOUTLP, while LINEOUTLN keeps carrying the unattenuated, inverted
signal, which matters for boards using both pins. The HelperBoard A133 sums
both pins at its speaker amplifier input, so its speaker volume has to be
set with the DAC volume.

Patches 1 and 3 are for the ASoC tree. Patch 2 is for the sunxi clk tree
and is independent of the other patches. Patches 4-6 are for the sunxi tree
and depend on the binding in patch 1.

Tested on the Baijie HelperBoard A133: playback through the headphones and
the speaker, and capture from both onboard and headset microphones.

Alexander Sverdlin (6):
  ASoC: dt-bindings: Add Allwinner A100 audio codec
  clk: sunxi-ng: a100: Allow audio codec clocks to set parent rate
  ASoC: sunxi: Add Allwinner A100 audio codec driver
  arm64: dts: allwinner: a100: Add audio codec node
  arm64: dts: allwinner: a133: helperboard: Enable audio
  arm64: defconfig: Enable Allwinner A100 audio codec as module

 .../sound/allwinner,sun50i-a100-codec.yaml    | 125 +++
 .../arm64/boot/dts/allwinner/sun50i-a100.dtsi |  29 +
 .../sun50i-a133-helperboard-core.dtsi         |   5 +
 .../dts/allwinner/sun50i-a133-helperboard.dts |  31 +
 arch/arm64/configs/defconfig                  |   1 +
 drivers/clk/sunxi-ng/ccu-sun50i-a100.c        |   4 +-
 sound/soc/sunxi/Kconfig                       |  12 +
 sound/soc/sunxi/Makefile                      |   1 +
 sound/soc/sunxi/sun50i-a100-codec.c           | 816 ++++++++++++++++++
 9 files changed, 1022 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
 create mode 100644 sound/soc/sunxi/sun50i-a100-codec.c


base-commit: 649e54c0362dfeaec1a2cd8d41331ffc93a471d4
-- 
2.56.1


