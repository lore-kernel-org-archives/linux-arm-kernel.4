Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB84606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hf9ucufO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpH7SwGB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Date:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jo6Z3oxfOFACHvoGxiGejTtN8+cjdW1+3jPjc+6d/Yw=; b=hf9ucufObSIT7pdw7lHI8hAr+Y
	K7FB0B+EJkMHFpxbaRueqByu04CwdAdF5+B3T6Vs1nhzzgPwQWk840+7iguGpFeF20aqhfPalfwQI
	A7LCPbM7YE6jeMR8lM2wwG7l45Mv+lM5xzNya/F2UOU8Pdx8OJOA4quIlAWh/oP3kfU603xePMMqu
	sKDVXA12zBULKBmDfZPjQn9hyoEetduZAkos4O9PqhlpqEAR5ZdzI7tyfwO53ci2SgkeI75vFDjfl
	tf5N9qEUA+/nUF968H7BaDt0nYwUsJ6V/X2pGKe+/OZJ5e+Y0Qk0a8jCSHETcG5RlebHMM8lKOdXG
	EJPmIwFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBT-0000000D3Xj-1Csy;
	Wed, 09 Dec 2026 19:18:35 +0000
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBQ-0000000D3Ww-2WlX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:18:33 +0000
Received: by mail-lj1-x22a.google.com with SMTP id 38308e7fff4ca-3ace304021eso13240221fa.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843910; x=1797448710; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jo6Z3oxfOFACHvoGxiGejTtN8+cjdW1+3jPjc+6d/Yw=;
        b=lpH7SwGB2qRjYyLfaud18rJMDBEDcrk8PyVowghWte7ZR1VcVqL9fnvUSyF2UfrdNz
         I+oEdTawtXNy/t+y2LoSbklwtJAtWgZwRWoPJwbWfhtAnqYWXu8Bdqfgi2uPdMCYMOTY
         5CEtFT8+AvR8l2v4wdmApoVCIPlfAlR78s6bXWnLvr1wOijc6ZkIJWWRqcV5UUpRqPY2
         5tI72KF3JhpYzQ0DCwmAjh7mvu7PBL3HLoJLUBZFFqxK+BM1mJzgRxTypyqgGZgPqRG9
         60LeWKNk0K+PqLeKbNT5fz0ikl5ZqBvsn727BV7MG5oH3vLRwE5w3oXTdhmdadjSC1LQ
         XXOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843910; x=1797448710;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :subject:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jo6Z3oxfOFACHvoGxiGejTtN8+cjdW1+3jPjc+6d/Yw=;
        b=C3fCDaTMYflAUyeLxqus+AsbYKPqMWvivJ/oLJ5m1f05nAYF9nNz5Yn3lntVNDPd1w
         36XwiGOi+qpJ5vj2Eyx52+hpf1vc7gLSPSeDjjh+uSyvFej6Wt7jnZmZILIJCfDh2tJS
         qB9igrp6d92Rl6Mhn+NKY0Nt30bRptE5fCZDvaJ5D08p/wMJimeuHzzObiOioXG7G0nC
         5ZjTzFxeAKOzmxmcq2KSh1hJyKet41zMvgAvbMTV/wNBmkMvc6LGm/Hfs+DZL3NcGU5e
         ceeHNwcx3IHBScAtF6TUpGwbkUSQN5UfQLvjKQcQlX/r1NAe3mIwjvSdyHNC//XFJbg0
         0JEA==
X-Forwarded-Encrypted: i=1; AL+hErHYHIsyHlN0LmZwiGhrGy9xnploOqLbgDsZEhLof/e7+6ppNTT1otp/1TQILAFdYn37RO4IWcA/tFIpKozfqIXn@lists.infradead.org
X-Gm-Message-State: AB4q+uHzRijwk3ReD7pgAURFAdUZ9qd2udjcYU0YxuGVMjOchSSNPW/P
	K4qImqhmF+WTBSS+0ZxO4YOh0nUMQz7wM4pRY+sonwirQc8o1vZiXsZd
X-Gm-Gg: AZFdTZeVpBt03SoyNPboT8+TTKRzP5orZEs/GJMrz7V3WPaES8XHN8YU8lOQVKCLbwt
	FLzYDWwCohw2iBnirGbxH4fa9sU5eHGty077bWAjxa91gqBhSDHLwac38dHMsqGIJC4Rh/sbWDc
	cAiQsKG3ujI+1E90A3Pph5G1tvqrrtpcYgFvCTDj8MDNQDJqICsPxd9LD0Qwdd6LRSYzr77EFqJ
	0Yt4LAZq5NyBaa0gzaWgJ6Gyo+P7uiVpivaYzQf7craIWonMw+7lDqojqwLf4JvwKPUu2AaBVGv
	mW+VxZKBQbkDSGcAPYCYSFzWs+XiGMRgMLhAVCUVp5p5yp4Sm/QMBTYZsSK82kNGPNSgD8/rL0g
	o1YfdfDs6az5oyupIWoxfSQSK5pss6Cud280mCvlqKGTmvJpgZvhZfFKN0u8307EjPXaRgkDSrh
	SaSGrrUA73Vg+BUZT41hn19y1kcsvpJiphMCng2W/Vwm9uyi0OgfpiIplO1C3F01cwDRJP3KMXz
	lpE5BKTHVpMaH8EKzhoMYLXgIz3M0Tl8PkkkJ161g0QSP/8mS3FaKzFH47Gy4tkNOvspK4lGAED
	AJwgEHwnAlJqEoaAWSHPqZxeng5JJAkIMJ/bLpFqhlI1cNnlpXXmVlo=
X-Received: by 2002:a05:6512:2521:b0:5c3:9bc4:366f with SMTP id 2adb3069b0e04-5c3b4ca9838mr998233e87.57.1796843909501;
        Wed, 09 Dec 2026 11:18:29 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b461956esm716951e87.73.2026.12.09.11.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:29 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 00/10] ARM: Add support for Cortina Systems CS75xx and
 Securifi Almond+
Message-ID: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111832_702175_87DE9D24 
X-CRM114-Status: GOOD (  16.26  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds platform support for the Cortina CS7542 and the
Securifi Almond+. The UART driver supports the regular console, earlycon
and polling output. The board keeps its existing serial alias and
console settings.

Since v9 the UART receive path uses serial core to count characters and
hardware overrun markers that the TTY buffer cannot accept. The marker
still follows the characters drained from the FIFO. Polling output now
returns when the hardware continues to report a full TX FIFO at the
timeout. A subsequent putchar checks the FIFO again.

The changes are confined to the UART driver. Host tests exercised the
actual receive and transmit functions, including parity, framing,
ignored input, a full TTY buffer and a stuck TX-full indication. The
driver compiled for ARM with warnings treated as errors in the native
kernel and the OpenWrt 6.18.66 build environment. The FIFO timeout was
simulated. Codex assisted with the review, fixes and tests.

Based on Linux v7.4-rc5. The serial patches are intended for the SoC
tree together with the platform support.

Previous revision: https://lore.kernel.org/all/20261122-b4-cs75xx-v9-0-1fc1b90bd097@gmail.com/

---
Fil Dunsky (10):
      dt-bindings: vendor-prefixes: Add Securifi
      dt-bindings: arm: Add Cortina Systems CS7542 and Securifi Almond+
      dt-bindings: arm: cpus: Add Cortina Systems CS7542 enable method
      ARM: goldengate: Add support for the CS75xx SoC family
      ARM: debug: Add Cortina Systems CS75xx UART0 support
      dt-bindings: serial: Add Cortina Systems CS7542 UART
      tty: serial: Add Cortina UART driver
      ARM: dts: cortina: Add CS7542 SoC and Securifi Almond+ board
      ARM: multi_v7_defconfig: Enable Cortina Systems CS75xx support
      MAINTAINERS: Add entry for Cortina Systems CS75xx

 Documentation/devicetree/bindings/arm/cortina.yaml |  31 ++
 Documentation/devicetree/bindings/arm/cpus.yaml    |   2 +
 .../bindings/serial/cortina,cs7542-uart.yaml       |  52 ++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 MAINTAINERS                                        |  11 +
 arch/arm/Kconfig                                   |   2 +
 arch/arm/Kconfig.debug                             |  16 +-
 arch/arm/Makefile                                  |   1 +
 arch/arm/boot/dts/Makefile                         |   1 +
 arch/arm/boot/dts/cortina/Makefile                 |   3 +
 .../dts/cortina/cs7542-securifi-almondplus.dts     |  46 ++
 arch/arm/boot/dts/cortina/cs7542.dtsi              | 127 +++++
 arch/arm/configs/multi_v7_defconfig                |   3 +
 arch/arm/include/debug/cs75xx.S                    |  37 ++
 arch/arm/mach-goldengate/Kconfig                   |  19 +
 arch/arm/mach-goldengate/Makefile                  |   2 +
 arch/arm/mach-goldengate/platsmp.c                 |  72 +++
 drivers/tty/serial/Kconfig                         |  24 +
 drivers/tty/serial/Makefile                        |   1 +
 drivers/tty/serial/cortina-uart.c                  | 611 +++++++++++++++++++++
 20 files changed, 1061 insertions(+), 2 deletions(-)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20260930-b4-cs75xx-033a2c047508

