Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A4F606A684
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m+5fQ0rt;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dpILhyaR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sklMBHb98fbrD8GSqJrkanztz78bLTFrzud9cqMFVl8=; b=m+5fQ0rtfJCm6cid1r0E59nmUL
	13KubLG6FVDFCQFzDFKoQ2iNkI9FkxkQakRhFCLgH9WHZVrxZ9JNvIHHt5WtIxzE8nM/UpEsgyxhN
	uJ8BXWjSS5SbykZo832YdRmN6cyEuVhQrzIGXUiKiFdNZsLyXlrW/9f59v6c0b9AoMjp+IgCflL+u
	WgGZkVbrfQQCEUcHKXJFwHF2V9ryA6pI4GCN5X9MWYwKGxfC/SIOFly3dU6dSvZqaGEzRFmPp0fuR
	5NF2WI/GqNBTJRe8FMeBRqxdSzsNzGI7E9IZm3FXcUO0OGZceenKsEsgK7Y/xyHgsa748kU+H7pwJ
	1Oo+P1BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9H-0000000HC2F-3P4d;
	Sat, 26 Dec 2026 08:29:07 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9D-0000000HC0o-3Y2A
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:29:06 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so1597276a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273742; x=1798878542; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sklMBHb98fbrD8GSqJrkanztz78bLTFrzud9cqMFVl8=;
        b=dpILhyaRdz1IOoAQAngf6oG+2xJz+A5oLtFowUnhpsmyARIPy7ZiEqE+g6+ofW4o/8
         TleeKWKLDV4Go+nfE03TiQwMqlrE2Wfq2Fxbe5KSqkXwOwdiT9F1RdNu+JuuVe/5LIMi
         tLI2I7Iv1u5/cUB4DbAEmrlEcdUbXjuMfaEMKflWM6NcZ4vPEwccCWhTVqIGqITZtIcG
         ePFQeXzAZ3xnUW4PNtZnV5D5qvde/GJICY6kCPpuaCCNWEh8hRevoBkoFiZLX3/iBKDF
         Z0M16+e76ZSiAZTPR0JsOjHmdshsApkIFk7qXc8p180siMoX9uVr5UrlDIKdT88PS70T
         RJ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273742; x=1798878542;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sklMBHb98fbrD8GSqJrkanztz78bLTFrzud9cqMFVl8=;
        b=1Ilx3u+Z7V4YhPvCBqTTbPix+RNKoMadd4g3F6BUvR2Q9u6fQe2b6imIm1INefYnYY
         MiD8/QGSrUtW1LxlQ9Mhz1NqXlf8VhwF6WxTDlZuYNbb65DLZA/qTkF03/mat+9xIkfg
         S/2pWRjT+InptDs+4uSowuzL4bT/RTP6H8al2cQzI17kIebeZCGoFU3dRSTDhtB2TJJD
         I9FJ0oeBBMps+x+KAxVFikUxVqEzFFfj1j6OGvwOd2cVJgrvxfkucAvGzjsjAKwr1axt
         waMGWkkkxlqauXMZBOeK0I4G0YTM4OsbsecH3dcJH8dNfLs1PFPr8pHk+XgtTALbHj5w
         FR2A==
X-Forwarded-Encrypted: i=1; AL+hErGw46D74wegTvhHNMDoVfcCvKRXE6RQYrYuUMr694jkXBO0WSQFQGUBCgzf0TZ8W5bQRx7IMB7yOuR8riouGv5y@lists.infradead.org
X-Gm-Message-State: AB4q+uFu8f74f6wnZAPcO7XdD5Irybt7HvbHOFJ86lROjAjSsVZH3UkE
	NQRTSSNsIdlFHJZ/rERWvyP27xm9SBguLcn2DMof+u8UvQJKv5Gl6qMZ6P4JZtCtikI=
X-Gm-Gg: AZFdTZfHRccWhYxfRJh3Teh45wvW4M3MOytMpnYsLKwFmEIMsagufE5OrLKeFm70wuC
	NuOddREAdIC7D43rzCAGLeANDrNbwHRHSbow5nVNlXGxYv9HETSELiFIftCyo+9HQP498n5fscS
	p+h19I/l6JclKtV3CyCVHsoGxVYKFNi5QAjBC0Ss2lYgpt7N5kgXgiyqqdYlwRHtjlnEAvyMuZ6
	9tgaPuU7b26VbFPwjmqNZ4jWVd1KzyEZe2Meo45P643gBfr5AtMlDBYwgx8RPEMEKqbKsPGGApW
	2fkvgA+5GU8CYDzfcfzFWB/jS27onLCcKEi71nTkJ2kg5RwjGni1kVWL8GOe2m14DzMjkTzYrVy
	6vztoVIS2Ui28R6uDNOXH9uP12ZAFLRx4gEAQeNZrbLbZgDnzIYA3aZ7FGYQWu2zy4+VSDLEafY
	Kel+CyMZNQd15ZxLI0qPAa+IsjmB0OjDSsmg+KINMvD9KWns5B1JDZmZ4U1Qio1IRUeWfAH6TFu
	J643G1ECfqlnFTU2fRvbMQ3zOSTM/71KTo+1esu5gKXmC5FrNomi6My5cZKz9b9+enIKLaPk6it
	G1RiaC2/J61Ll+fCrTFrUg/7ulZEVFgYjkWJwzxAKTsLM2H2E1RBvhcPUUWAqeqg+12Xo9H7dOq
	ufSIwFJcpF5BD0aX/Fpl5aR4+SB1UvvCq/2x+7/s=
X-Received: by 2002:a05:6402:1950:b0:6d1:206b:63b3 with SMTP id 4fb4d7f45d1cf-6d2fef25ed4mr7932464a12.14.1798273741871;
        Sat, 26 Dec 2026 00:29:01 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:01 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v9 0/9] pmdomain: samsung: add support for Google GS101
Date: Sat, 26 Dec 2026 08:28:53 +0000
Message-Id: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAMV6L2sC/2XPy2rDMBAF0F8JWtdlRq+xsup/lC70siModpCLa
 Qn+904CwQreCK7QueLexJJryYs4n26i5rUsZZ44uLeTiBc/jbkribOQIA0CYDcuyOc1dUmn6Cg
 R+F4Lfn6teSi/j6rPL86XsvzM9e/RvOL99lli95IVO+gGiAEiYPYUPr7L5Ov8PtdR3FtW2UrXS
 MlSDdrbFKQflDtI1Uhs/1QsKSggR8rZTAepn9ICyr6RmmUMmUIyXoOFgzS7lGAaaVjmlLWLKRj
 y9iDtLtWLtCz7GJxRET1JdZDUynYnsQQ1UCRnTfDmIPtGYruzZyk1Gqm0hYCvO7dt+wc2zhCNN
 wIAAA==
X-Change-ID: 20251001-gs101-pd-d4dc97d70a84
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_002904_749830_95A0007B 
X-CRM114-Status: GOOD (  21.76  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series adds support for the power domains on Google GS101.

There are a few differences compared to SoCs already supported by this
driver:
* direct MMIO register access via plain ioremap() / readl() / writel()
  does not necessarily work (on GS101, PMU register writes require Arm
  SMCCC calls). Instead, the regmap created by the PMU driver must be
  used.
* DTZPC: an SMC call needs to be made before and after power domain
  off/on, to inform the EL3 firmware of the request.
* power domains can be fed by a regulator rail and therefore regulator
  control is implemented.

Merge plan:
The SoC-level DT bindings (google,gs101-dtzpc and google,gs101-pmu)
have been split into the companion series "dt-bindings: soc: google:
add GS101 DTZPC and PMU power-domain bindings" [1] for the Samsung SoC
tree, while this series contains only the pmdomain binding and driver
changes. Both series can be merged independently in any order without
an immutable branch. Applying only this series introduces no build or
dt_binding_check warnings and leaves existing GS101 behavior unchanged.
Only the follow-up GS101 DTS update adding the DTZPC and power-domain
nodes depends on both series having landed.

[1] https://lore.kernel.org/r/20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org

Tested on Pixel 6 (oriole) with draft GS101 DTZPC and power-domain DTS:
all 21 domains probe, hsi1/hsi2 are marked always-on via EL3 -ENOENT,
16 unused domains power off cleanly, and power-off timeout rollback was
verified on eh and g2d. Runtime domain-supply switching (including
-EPROBE_DEFER on S2MPG10 ldo31m) and unbind/rebind teardown across
powered-on, powered-off, and subdomain domains were also verified on
oriole. Note that the power-on and power-off failure rollback in patch
7 also applies to failure paths on existing exynos4210-pd and
exynos5433-pd domains.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v9:
- split SoC bindings (google,gs101-dtzpc, google,gs101-pmu) into a
  separate series for the Samsung SoC tree (Krzysztof)
- rebase onto linux-next (incorporating devm_kzalloc_obj, of_node_put,
  and pm_genpd_remove probe error path fixes)
- update Ulf's email address to ulfh@kernel.org
- collect Peter's Reviewed-by from v7 on patches 1, 3, and 5
- drop Marek's Tested-by on patches 2 and 6/9 and Peter's Reviewed-by
  on patches 2, 6, 7, 8, and 9 due to substantial changes
- split parent-PMU regmap support (patch 6) from the google,gs101-pd
  match entry (patch 9) so google,gs101-pd is only exposed after
  remove, parent regmap, DTZPC SMC, and domain-supply are all in place
- patch 1: clarify samsung,dtzpc in hardware/firmware terms (Krzysztof)
  and split google,gs101-pd into its own example block
- patch 2: fix PTR_ERR(pd->regmap) typo (Krzysztof), avoid reading
  reg_config.reg_stride inside its own initializer, drop silent
  dev_err_ptr_probe() for -ENOMEM, fix unsigned timeout underflow and
  off-by-one, break early on regmap_read() errors, guard resource_size()
  against underflow and clamp max_register against 64-bit truncation,
  include <linux/ioport.h>, and document why
  regmap_read_poll_timeout{,_atomic}() and readx_poll_timeout_atomic()
  are avoided (Marek, Ulf: regmap_read() can sleep on non-fast_io
  regmaps and readx_poll_timeout_atomic() cannot inspect regmap_read()'s
  error return)
- patch 4: new patch implementing a platform driver remove callback so
  unbinding a parent (such as exynos-pmu) tears down runtime PM,
  subdomain links, OF provider, and genpd cleanly
- patch 6: select MFD_SYSCON, validate parent platform device, and check
  resource containment and u32 offset range
- patch 7: read power status before probing DTZPC SMC and before
  EXYNOS_GET_IN_PD_DOWN in exynos_pd_power_off() so powered-off domains
  are not poked or marked ALWAYS_ON, handle SMCCC_RET_NOT_SUPPORTED and
  positive SMC return values, document the 32-bit EL3 errno truncation
  and HWACG DTZPC PCLK handling, verify 32-bit room at smc_offset in
  the DTZPC resource, log unexpected probe SMC errors, split power-on
  and power-off paths around exynos_pd_set_power(), and restore
  hardware state before EL3 rollback on failure (including failure
  paths on existing exynos4210-pd and exynos5433-pd domains)
- patch 8: parse the DTZPC resource before enabling domain-supply and
  enable domain-supply before the probe SMC when the domain is already
  on at boot to balance regulator enable/disable, still drop an active
  supply vote when exynos_pd_power_off() finds hardware already off,
  keep supply enabled if power-on rollback fails to restore off, power
  off non-always-on domains before releasing their supply on remove,
  and log regulator enable/disable errors
- patch 9: wire up gs101_cfg and the google,gs101-pd match entry once
  all prerequisite infrastructure is in place
- Link to v8: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org

Changes in v8:
- correct use of ranges (patches 4 && 7) (Rob)
- add missing \n in some of the new log messages (patches 5 && 10)
- Link to v7: https://lore.kernel.org/r/20260306-gs101-pd-v7-0-03f7c7965ba5@linaro.org

Changes in v7:
- really be consistent with quoting (Krzysztof, patch 4)
- drop invalid tested-by tag (Krzysztof, patch 3 & 4)
- Link to v6: https://lore.kernel.org/r/20260305-gs101-pd-v6-0-8cb953c1a723@linaro.org

Changes in v6:
- collect tags
- patch 4: update commit message footer to clarify that while
  old/existing DT are now incomplete, they'll be updated once binding
  is accepted.
- Link to v5: https://lore.kernel.org/r/20260205-gs101-pd-v5-0-ede49cdb57a6@linaro.org

Changes in v5:
- add domain-supply to binding (patch 2)
- Link to v4: https://lore.kernel.org/r/20260128-gs101-pd-v4-0-cbe7bd5a4060@linaro.org

Changes in v4:
- drop unneeded or already merged patches
- drop patch "pmdomain: samsung: convert to regmap_read_poll_timeout()"
  as Marek reported issues on some platforms
- rebase
- DTZPC related changes
- Link to v3: https://lore.kernel.org/r/20251016-gs101-pd-v3-0-7b30797396e7@linaro.org

Changes in v3:
- use additionalProperties, not unevaluatedProperties in patch 2
- fix path in $id in patch 2 (Rob)
- drop comment around 'select' in patch 2 (Rob)
- collect tags
- Link to v2: https://lore.kernel.org/r/20251009-gs101-pd-v2-0-3f4a6db2af39@linaro.org

Changes in v2:
- Krzysztof:
  - move google,gs101-pmu binding into separate file
  - mark devm_kstrdup_const() patch as fix
  - use bool for need_early_sync_state
  - merge patches 8 and 10 from v1 series into one patch
- collect tags
- Link to v1: https://lore.kernel.org/r/20251006-gs101-pd-v1-0-f0cb0c01ea7b@linaro.org

---
André Draszik (9):
      dt-bindings: power: samsung: add google,gs101-pd
      pmdomain: samsung: convert to using regmap
      pmdomain: samsung: don't hard-code offset for registers to 0 and 4
      pmdomain: samsung: implement remove callback
      pmdomain: samsung: use dev_err() instead of pr_err()
      pmdomain: samsung: allow obtaining regmap from parent PMU
      pmdomain: samsung: implement SMC to save / restore TZ config
      pmdomain: samsung: implement domain-supply regulator
      pmdomain: samsung: add support for google,gs101-pd

 .../devicetree/bindings/power/pd-samsung.yaml      |  37 +-
 drivers/pmdomain/samsung/Kconfig                   |   2 +
 drivers/pmdomain/samsung/exynos-pm-domains.c       | 469 +++++++++++++++++++--
 3 files changed, 468 insertions(+), 40 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20251001-gs101-pd-d4dc97d70a84

Best regards,
--  
André Draszik <andre.draszik@linaro.org>


