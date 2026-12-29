Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF759606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ewgdcX/x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTfEOYGp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HeerUYFgHcjT+FXxA27JvG1jY99vgSOYrqxOc0lA7KA=; b=ewgdcX/xoK3QXtPZ6o4rjURVuC
	VQ2sXfhThKJWMR7/TEu7j05AVEyYR3BQfhY3dMd77Kh161EcN+spc9poG3HQ2y6c+D45TGJGVCU4b
	0kjk8vMl3ZVqCaefxFUE1eWJkJs09MGqKmbWtl6c6cR/7XhPisy/mro5KyGpZAKzQX1kdEvBRC92T
	qAlj3dr4BX7vanGOOIou847nSgGGr5UX6ueEXJ3uR4Z5FRMqRGKFKMxJ3FKlIVTpywj1i3VXkqsxj
	/ayZdf0BVxEShiHU6ZFcXd2eji6OJ5VS5+rER7m7o8bJUKrx4hg/Vyv08J+2SN4cQOgnLnEvct/QL
	B4s9UXmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjI-00000004X9q-3ki1;
	Tue, 29 Dec 2026 20:23:32 +0000
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjG-00000004X8e-0HdJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:23:31 +0000
Received: by mail-qt1-x830.google.com with SMTP id d75a77b69052e-5603e0fe3bcso75130691cf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575808; x=1799180608; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HeerUYFgHcjT+FXxA27JvG1jY99vgSOYrqxOc0lA7KA=;
        b=WTfEOYGpcYvIxJjRx6KdTdFibLBvk9E+nxPGDmEOqH2N1MbI/67Kxgp3POtISpjb61
         oC4x61J60GYmhuO7Y7skQKTHu62KsxRwF0AhW2p+RUKkoyHlDNTHt7pfjQHy3t+rKRxC
         A+1LdpA6bwD8En/gQAAO8211duuDWE2iO9wz/uvCyh4MtnIPLXGHgq3xd/3IaFwdqPag
         6V8NNHSwp4CKlFglSL9yYO6QvLi+bGN4Id/AXsu7z/PZIv+Oa04/hFwknusF/IdWNPWI
         cOfzZ/FxaedA7pYCKk7wwlyQihQtYmLMYlqywSVwaPEfcYs+G/zmCTrstZXVm/SE26FX
         o68Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575808; x=1799180608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HeerUYFgHcjT+FXxA27JvG1jY99vgSOYrqxOc0lA7KA=;
        b=C5fMM2yZlqk6IVcRS1G/rIp04z6Zd+xssbkSx5IvTsY02wD5J/lfHsxRuL6lLca/0f
         J3YddiUfB9TGgoZ8EKqNxRc02VziOubZ/CH6WKy4uEbJY0+RqnESEDv1ZBmT6HND5xW8
         t0QSX78xXLWOGeKfrw/F+VVUZcwwXWw3Wb5sMD3jLVfOzymg3Sm1DfVj0l8kuQ2yVDBq
         ANNgRaElK3xcDPC8kKesGJMnYz7ahebtnlhCEpi1GIIPVRGYjaSOQB+5foWmGKPmcq3a
         BQ44Df2VnrNoI6WEgth7DAni+FxampP4C10Wsobn1XBct9iYTJUVyZfnpYuEnvxOqzJt
         0T1w==
X-Forwarded-Encrypted: i=1; AL+hErGATgH3mzJ0DSYmRbLu0S+hEMnbXmUi4QOb7k0/VXYcd5MqEzVKvsSAAN8Nw6IUmj/k3aHTTSsasbf29+F+O871@lists.infradead.org
X-Gm-Message-State: AB4q+uGFjW6oBcBINXRx20EyDZNQ1g5ffbIEIrL4kfPgI3C0alGGTjtq
	nn0VUue+/hjsIHC9kCeEzd9AadzkMYZeE0l2NbX9BLvC+b7pB1R4S7/F
X-Gm-Gg: AZFdTZeC3I075InmwfySvNKOe1pszuPmzf18IKS+z/ARVCZFA7QKU6+KUjUwkgVz0el
	w4KrLU2Vjhz/RrnreqssT8KC+Gh90rPwmRrv9/k0P+0Ce4gBPqA8JzcqJ3NT5Dn6DyCpOyc1cUD
	ZEUwcMVERdRcBuBIpA59lwdEanfrAucN3+MABJ8lSinzUSxzWQ0qSzStQgZ2wWlCCSXzAYX14OX
	PmOsobctdSG/YcgQSQ/gIXpHM/+QM07aBBVuTr5josR5QRhiiejiDOXphu/pBTPI5OrkzDdkQmq
	HiHxKZMZvcC+PC/xLGlBuG8HPycOM7scOxRE/t3o81S2+kLgAvjjIMnIyj/eYFSJpsIwg8BYPDD
	o8QFu+/F69vrJdJeLdRguAcChzcqz3YgrXcWN3FvzUIPo+g9hqqUPRPGvzhwALJMy2fuk7Mjdsk
	NeLC/1yc3dO3a26tcHx+DbKSuvIzpEKnrmEFlvHbvkZUOpV/BR0ZnzBVQGWXvM7/c/PHY+VQkWz
	bjl0cPAoXR4k55KmHZZW9lrE9Px9PCy6cyHyK9xrquAwvXe2sDgbdeA54AELuHNC/zCHwcvCOw3
	kmsKgRqcx32p83+JMj96s9MeJD9YCUS892DFYSXvUUHflS7THe9/aNqCFMw8M6yHRJykYkTEARV
	1A+agYFBot33Cmpa7ftE1GYyuiiEroBo1zn2KVbVFl5xksjDNnxhCTjMsaMJn
X-Received: by 2002:a05:622a:38d:b0:560:3c6c:ee4f with SMTP id d75a77b69052e-5608f458d62mr390974771cf.17.1798575808343;
        Tue, 29 Dec 2026 12:23:28 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:27 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 00/12] Initial Google Tensor G3 and G4 support and Pixel 9 boards
Date: Tue, 29 Dec 2026 15:19:43 -0500
Message-ID: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122330_204599_8F4994A6 
X-CRM114-Status: GOOD (  15.41  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the TOP, APM and MISC clocks, the PMU and the watchdogs of
Google Tensor G3 (GS301) and G4 (GS401), and the device tree for GS401 and
the five Pixel 9 boards. The GPIO banks and the keys also need the pin
controller series [1]. I will send its v2 next.

Patch 6 needs the clock fix [2], or CMU_TOP warns at boot. The clock driver
and the device tree both need the header in patch 2, so please share it in
an immutable branch if they go through separate trees.

The CPU map in patch 11 follows the three frequency groups. Can anyone
confirm the real cluster boundaries?

Testing: booted on a Pixel 9 Pro XL with v2 of [1], with [2] and with a few
patches for the serial port and storage. The reboot modes and both watchdogs
probe. I did not test the expiry of each watchdog.

Based on for-next of the Samsung SoC tree.

[1] https://lore.kernel.org/all/20261226165841.95848-1-trijalsaha2012@gmail.com/
[2] https://lore.kernel.org/all/20261229185652.1949184-1-luka.gejak@linux.dev/

Trijal Saha (12):
  dt-bindings: soc: samsung: exynos-pmu: Add gs301 and gs401
  dt-bindings: clock: Add Google gs301 and gs401 clock controllers
  dt-bindings: soc: samsung: exynos-sysreg: Add gs301 and gs401
  dt-bindings: watchdog: samsung-wdt: Add gs301 and gs401
  dt-bindings: arm: google: Add the Pixel 9 family
  clk: samsung: gs301: Add CMU_TOP support
  clk: samsung: gs301: Add CMU_APM support
  clk: samsung: gs301: Add CMU_MISC support
  soc: samsung: exynos-pmu: Add support for gs301 and gs401
  watchdog: s3c2410_wdt: Add support for gs301 and gs401
  arm64: dts: exynos: google: Add initial gs401 SoC support
  arm64: dts: exynos: google: Add initial Pixel 9 family board support

 .../devicetree/bindings/arm/google.yaml       |   22 +-
 .../bindings/clock/google,gs301-clock.yaml    |  140 +
 .../bindings/soc/samsung/exynos-pmu.yaml      |   11 +
 .../soc/samsung/samsung,exynos-sysreg.yaml    |   11 +
 .../bindings/watchdog/samsung-wdt.yaml        |   12 +-
 MAINTAINERS                                   |    3 +
 arch/arm64/boot/dts/exynos/google/Makefile    |    7 +-
 .../boot/dts/exynos/google/gs401-caiman.dts   |   50 +
 .../boot/dts/exynos/google/gs401-comet.dts    |   50 +
 .../boot/dts/exynos/google/gs401-komodo.dts   |   50 +
 .../boot/dts/exynos/google/gs401-pinctrl.dtsi |  230 ++
 .../boot/dts/exynos/google/gs401-pinctrl.h    |   18 +
 .../dts/exynos/google/gs401-pixel-common.dtsi |  126 +
 .../boot/dts/exynos/google/gs401-tegu.dts     |   30 +
 .../boot/dts/exynos/google/gs401-tokay.dts    |   40 +
 arch/arm64/boot/dts/exynos/google/gs401.dtsi  |  544 ++++
 drivers/clk/samsung/Makefile                  |    1 +
 drivers/clk/samsung/clk-exynos-arm64.h        |    2 +
 drivers/clk/samsung/clk-gs301.c               | 2794 +++++++++++++++++
 drivers/soc/samsung/exynos-pmu.c              |   15 +-
 drivers/soc/samsung/exynos-pmu.h              |    3 +
 drivers/soc/samsung/gs101-pmu.c               |    5 +
 drivers/watchdog/s3c2410_wdt.c                |   37 +-
 include/dt-bindings/clock/google,gs301.h      |  479 +++
 24 files changed, 4668 insertions(+), 12 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/clock/google,gs301-clock.yaml
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-comet.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pinctrl.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pinctrl.h
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401.dtsi
 create mode 100644 drivers/clk/samsung/clk-gs301.c
 create mode 100644 include/dt-bindings/clock/google,gs301.h


base-commit: ed03062e554d48f505aa231c41989e1329510a98
-- 
2.98.0


