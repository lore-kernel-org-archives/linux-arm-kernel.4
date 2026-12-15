Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E91D606A332
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 21:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AsxBloPd;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W6Wzw35G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sm6z9EJBRCgsykuHniBTjaWcd23KtExxrZnyxK4hTlw=; b=AsxBloPdC0ae7T0oDH7ZXC2GGl
	UM2JfS5DQYU/ZWvtr03HP5sWipYqlmI2FasY5VkSRECLY5j7a5M7udUAXSm92fQ/pErCObjSmbzxG
	DmUwAqLl8KW5NA86Wizx5BJpWG0+Yf7M5UC66Pagxz0/4Ct0wklgviqNhId1+Z9anLrzh6++Y+ECA
	ZuX2Ks3dKwJc33b6dbM9TCDJDsBV4gN14P4i4uheCNJl1AamE0o1aZH9hYea0X8Nb18B2Ty9nK0pK
	qjLaRAk2xJw1fX1+rLN62z152v0DAgJogEH7/xB6LVV0nKcXmycx8RMHUy4Djc9sL9udR8XvfgbEx
	RYFql9hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xda2U-0000000Bdt7-3gsI;
	Tue, 15 Dec 2026 21:26:26 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xda2Q-0000000BdsB-1gnB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 21:26:26 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso3104761eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 13:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797369980; x=1797974780; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sm6z9EJBRCgsykuHniBTjaWcd23KtExxrZnyxK4hTlw=;
        b=W6Wzw35G1T/CGJw9oJ+QxxA2VvKmMiK1ptjNKq2AQRW9aUE+B4ql0ut7WtWjKw7THz
         G/wvNMAXGx5b0EyQo1iAhr+yhlyECQ/60ohzjZhRlnIqhbCgXoFobXCDoIXW6HnnUBUG
         00lEUBmMWozrJQRJO3Q5S8HMTcEmuatmZMafkZrurImdEyBXLdm0/0jRbTIUayWsiP7z
         rZ20XEyuo8j+cUjdfxLXbawKwGB61kHV+lFr8eVGdBn61Mvk6GEl7ssD8jR/7tbyr2Hy
         6pfmxetM/EHON0Akll8D3hl8GomB0yZf4wRw0Y+IpQG4Vd/Iy2hp38v2c7zZkV/wzhBy
         NleA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369980; x=1797974780;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sm6z9EJBRCgsykuHniBTjaWcd23KtExxrZnyxK4hTlw=;
        b=A950Iii6VLpNretH7htgTeWGlagZDq+Spzr6Fl+eGJpKeih5E0UcTXF8GfmTpKrf4X
         NPWXkKi5wXIVcnFymE114im0P5hEjRYCqZ3+jWFz5BEKiBuj/JqD1mknTzXU/w3S6pqW
         zKVhFGHV/iSV/OEtFdULcfTXAFiUjIkOo5CbX9SOhZdMlkfWtpemeN7h4kD91LrD/oJa
         Gg0REDW2FVV4aygIy+80L0aYZ3anpDBdUa6HY+yBREG2wf3ccSbfzb9FBgZ9WUuvWxNZ
         7gpSibxeri1TOWmufOv6hGCKWHLZq6wdYRdEH+3KuxmwSbYNiS/031z1OGPM7A9x+yJs
         eQ8w==
X-Forwarded-Encrypted: i=1; AL+hErHy2lKVLggYVlfk2WS6jZlDJvLN0K9ZIctGXn6B87mPwmgC+zqlvX4XZNOdaBkTFFV94FDurn1Y6GygLOZJxxOe@lists.infradead.org
X-Gm-Message-State: AB4q+uF2C4UEPy2dQEbx6W9PcG0+92tgDMPalRq9vAzmn7IBfYXf08EX
	xi+q8vct0C40ueoD7bRCJuGYkSndXZXhAsSyBZjLpWuo7rFm6Z88Ke26w5pznwzdsh8jveujWyk
	/WMU86/iAjW3HdA==
X-Received: from dyp21.prod.google.com ([2002:a05:693c:65d5:b0:378:1191:3e95])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:3249:b0:385:774:fb23 with SMTP id 5a478bee46e88-38a545dce11mr771624eec.6.1797369979366;
 Tue, 15 Dec 2026 13:26:19 -0800 (PST)
Date: Tue, 15 Dec 2026 21:16:37 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Message-ID: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
Subject: [PATCH 0/2] spi: aspeed: Speed up SPI read timing calibration
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
	Mark Brown <broonie@kernel.org>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_132622_442933_49450FAA 
X-CRM114-Status: UNSURE (   9.54  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series reduces the synchronous SPI NOR read-timing
calibration overhead in spi-aspeed-smc.c during Aspeed BMC boot:

1. Patch 1 reverses the HCLK divider sweep in aspeed_spi_do_calibration()
   from slowest-to-fastest (HCLK/5..HCLK/hdiv_max) to fastest-to-slowest
   (HCLK/hdiv_max..HCLK/5) with an immediate break upon the first
   calibrated divider. This eliminates 1-3 redundant divider sweeps on
   boards running >= 50 MHz SPI and also prevents a failing faster divider
   on AST2400/AST2500 from clobbering the timing register of an earlier
   passing slower divider.

2. Patch 2 cuts the AST2600/AST2700 2D (hcycle, delay_ns) calibration
   sweep from up to 10 x 16 KiB AHB MMIO reads at all 102 grid points
   (up to 15.94 MiB per divider) to a 1 x 16 KiB scan per grid point
   followed by the full 10 x 16 KiB verification on the chosen midpoint
   (~1.75 MiB per divider, ~89% reduction per divider and 94.5%-97.3%
   combined with Patch 1). If the chosen midpoint fails the 10-pass check,
   its entry (calib_res[hcycle][delay_ns + 1]) is cleared and the next
   best window is tried; if no 10-pass midpoint succeeds,
   TIMING_REG_AST2600(chip) is restored to its pre-calibration value.

Testing & disclosure (per Documentation/process/generated-content.rst
and Documentation/process/coding-assistants.rst):
- Base commit: 9e74372f2d5d (torvalds/linux post-v7.4-rc7).
- Cross-compiled cleanly (W=1 KCFLAGS="-Werror") for both ARM64
  (aarch64-openbmc-linux-gcc 13.2.0) and ARM32
  (arm-openbmc-linux-gnueabi-gcc 13.2.0) under both CONFIG_PM=y and
  CONFIG_PM=n, verified with Patch 1/2 alone and Patches 1/2 + 2/2
  stacked; scripts/checkpatch.pl --strict reports 0 errors, 0 warnings,
  and 0 checks.
- Verified calibration invariants (112 x 16 KiB = 1.75 MiB pass count,
  unstable midpoint retry/fallback preserving valid 5-point windows and
  rejecting sub-margin 4-point windows, register restore on total failure,
  and 25 MHz 0-sweep bypass) via standalone host ASan/UBSan tests, and
  boot-tested backports in QEMU on emulated AST2600 (25 MHz flash) and
  AST2700 (50 MHz flash, exercising HCLK/4 2D sweep + 10-pass midpoint
  verification) targets with clean SPI NOR probe and rootfs mount.
- Not tested on physical 50-100 MHz AST2600/AST2700 silicon (no physical
  BMC test bench is attached to the build host); physical hardware dmesg
  calibration timing logs and timing-register comparisons are not
  attached, and Tested-by reports on 50-100 MHz hardware would be
  appreciated.
- Problem analysis, initial patch drafting, and changelog drafting were
  assisted by an AI coding tool; all code, calibration invariants, build
  checks, and commit messages were reviewed and verified by the
  submitter.

Mo Elbadry (2):
  spi: aspeed: Iterate HCLK dividers from fastest to slowest during
    calibration
  spi: aspeed: Avoid 10x repeated reads per grid point during AST2600 2D
    sweep

 drivers/spi/spi-aspeed-smc.c | 65 +++++++++++++++++++++++-------------
 1 file changed, 41 insertions(+), 24 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


