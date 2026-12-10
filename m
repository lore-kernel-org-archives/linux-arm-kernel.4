Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98928606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IPcM/ahk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twa3mMPo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jP+mJ+gTt9bEq4D4MDQ2o13Vede8gKI/SFQfOpT4jgA=; b=IPcM/ahk0FeQgFaK+0LxgG03mt
	a/KanEYJQGTpAQRWxU89R3aiYjvBO1FWlU4MZUjc7Kvq+ujHPMbvFxd8cSwBPbpny9sD1GBzJ/2y9
	3KiHdRxgTNxZAkaIFnZ1/Nv77RBXq+y12+01lH7RZfgJhtaoRPcMQfoqZCEgKP6v2uibBFYM6AK4t
	9FpabeXXnmwzJkNunIZKAFHRppRs1PZjMJ3FE5z70tHVUV+tQ0v9NQCPRD8S6TEJkl5um9SaRQCqv
	UyEWwZVMzjDrtwnIXURZ/HR16opi+mIaYArM1OeLi4/CaUSijVCZ9PDP8Hx2cYxLasnO5jalF8pq5
	8ilJ40qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg3d-0000000Fizw-25UH;
	Thu, 10 Dec 2026 15:27:45 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg3a-0000000FizK-3ExU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:27:44 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f03920c477so17359955ad.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916461; x=1797521261; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jP+mJ+gTt9bEq4D4MDQ2o13Vede8gKI/SFQfOpT4jgA=;
        b=twa3mMPogxq/F+YIKz/Ir5KVQaSiJ+h+52XV48LemjcvPC8kjKiCeJY7rQo7rIXv5w
         OriM/INzeuSGStAHIc8jViTixL4QMT6ZMCkOFtrpoJ+3Mk5XO3ev4iPc9u5BR8w4AT96
         qpNJNZ2aq31jZykfKrG4YRR3rAVu1iEo6BE0+tjLT5sCOBgQSvOI+3iiMXIPw9LVy1QG
         Ks2zsU7KaMpEAJ0DuJwtuUxFAHMN6jOLgw8nlNcFxcTcpzwJXgckJRF6NCu3eNTxgcBT
         //WBlZeSqkJqwON1lR1fKTa9oi9c2380cQ1h98hRA5OdYr/HxwIVRCcpnYj9O92VGwln
         R+IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916461; x=1797521261;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jP+mJ+gTt9bEq4D4MDQ2o13Vede8gKI/SFQfOpT4jgA=;
        b=Faqq2L4v6bxUj+IJUapd27XO9vNKdaLoJ95N/8Q47qpSfamz0PMgJ2Eg01+9JS+6YA
         pYAozZfEjkb2JNjftQvH5vRL5Dvg4Kekhg8H1oN2Be5ps4uOHs5ZmZVvDurBSVLT1j7T
         n0mya3ThnfauOMMLTl7QSArF5uGPDIGJRq6DdzxdZ5lnZHUr6M/xMyVvloD98K0ci20S
         UhZxi7uZRiP++nxYDmWvmkQ4wzF2YgHtB/Y5hcdxbeLTMnDFNIpGdPzFuKmTfdJq5ES3
         eWzcqHOhxLLBI1txzSikF9KZxzNZ+7P9QGEmISFfQ7kUT6ltaz9GQU7INERk+eN+2ZZf
         cdww==
X-Forwarded-Encrypted: i=1; AL+hErG8pgZZtXYEknQSfaa6mop/PuerP5gckgbI7+GRS1TYioXJIDdTVRYYE4vz5FSpVh43Rbu5ff7CZCmUXvC1mJnR@lists.infradead.org
X-Gm-Message-State: AB4q+uHYCTvd7GJ4RxHV0R3CZGkCcxJxJw3UVBOgW0X67Y/rI8hQ83BU
	E+6kDMNRpRqF1tPbf84lc5BhF+zqnA0T/g4o/MQF8uGZhO/m157G0ip3
X-Gm-Gg: AZFdTZfrWv+VCTvdx4vbRZk7J8ghySUh67HpCSelz5sb9CSRwRSirmpcr5vl/fbCydh
	uC3KJOdVjlR0CUShBOBAol59T2nnrxyKwOKR6ycVcfqQrzWumrbGG5jd3GnfxnEvXiuB4n7dPD9
	dMiPougIGqXeiwGdTKUhDnJGMh+dRdm+l33waD1PFDTYtYnh3uvcykukOt1hSkFuoXTRxwR/u5e
	dvMh4oUYKHb7FJjykJAF/Zyi+HifVgOvK1LkGHWmKVWqhmG2NjgIoDEgFDMxS0UwqaOYY2i86LJ
	ppqT2Ts79ZFjluJMrDh1ZL+aOuH8Q85rW5EwRlFucXT+Q29N5V295Z2ZJDuUKQzMpJUGcHpn+CQ
	r9OpEXhST3kWSiB0HER1kG7BUZbf6Lb3n8PVKzlPaBcJu+GxpiLFnTgAN1C2ogXtsSo+lUuKo3i
	Fg8tsxMdcf90gDpOdZXcAUPP2Z42a9KOlBHxKcux/5gT8vuWmK119s8K1LiJB9yYL4hXr5Dn17k
	eWgcWM0cNNK1xNe3oBt0UO1HyxontcIrx5nvNxCsGbpWsBg19JyQdA+6l23aWNZE+n56vAlo/Dp
	I5RiPoj+ION0mJLUb2nl4fE=
X-Received: by 2002:a17:903:1a2f:b0:2ef:e500:3aa0 with SMTP id d9443c01a7336-2f42c2711e9mr69233955ad.0.1796916461105;
        Thu, 10 Dec 2026 07:27:41 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:40 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v4 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Thu, 10 Dec 2026 23:27:22 +0800
Message-ID: <20261210152731.95070-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072742_816862_C0825ED7 
X-CRM114-Status: GOOD (  13.44  )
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

This series introduces initial minimal bootable support for the Phytium
PE2204 (E2000Q) ARMv8 SoC and the Phytium Pi V2.1 single-board computer,
following the SoC subsystem upstreaming guidelines
(Documentation/process/maintainer-soc.rst):

  1. Add the 'phytium' vendor prefix binding (Acked-by Krzysztof Kozlowski).
  2. Document the Phytium FTC310 and FTC664 CPU compatibles (Acked-by Krzysztof).
  3. Document the Phytium FTC310 and FTC664 PMU compatibles (Acked-by Krzysztof).
  4. Document the Phytium PE2204 SoC and Phytium Pi V2.1 board bindings
     (Reviewed-by Krzysztof).
  5. Add the ARCH_PHYTIUM arm64 platform Kconfig option (Reviewed-by Krzysztof).
  6. Add FTC310 and FTC664 PMUv3 support to drivers/perf/arm_pmuv3.
  7. Add minimal bootable PE2204 SoC dtsi and Phytium Pi V2.1 board dts
     (CPUs, PSCI, one PMU per CPU type with GICv3 PPI partitions,
     GICv3/ITS, architected timer, memory, firmware reserved-memory,
     dma-coherent soc bus, and PL011 UART console).
  8. Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig (Reviewed-by Krzysztof).
  9. Add the ARM/PHYTIUM ARCHITECTURE MAINTAINERS entry (Reviewed-by Krzysztof).

The series is intended to be merged through the SoC tree once the arm-perf
maintainers review and ack patches 3 and 6.

Boot-tested on Phytium Pi V2.1 (4 GiB, U-Boot 2022.01 / PBF E2000-v1.08 /
OP-TEE 4.0) on v7.4-rc6.

Changes in v4:
  - Link to v3: https://lore.kernel.org/lkml/20261204005905.29740-1-idleassetsd@gmail.com/
  - Rebase onto v7.4-rc6.
  - Pick up Acked-by from Krzysztof Kozlowski on patches 2 and 3, and
    Reviewed-by on patches 4, 5, 8, and 9.
  - Patch 7 (pe2204.dtsi):
    - Drop the three GICC/GICH/GICV reg entries (0x30840000-0x3086ffff)
      inherited from the vendor tree; the E2000 programming manual and
      hardware tests confirm this range is reserved (causing KVM to
      register vgic-v2 against it).
    - Add dma-coherent to the soc node (PE2204 has a cache-coherent SoC
      interconnect).
    - Drop Krzysztof's Reviewed-by due to these DTS changes.

Changes in v3:
  - Link to v2: https://lore.kernel.org/lkml/20261202083046.13304-1-idleassetsd@gmail.com/
  - Pick up Acked-by from Krzysztof Kozlowski on patch 1.
  - Split pmu.yaml out of the cpus.yaml patch into a separate patch.
  - Expand the series to a full minimal bootable SoC submission per
    Krzysztof's review (platform bindings, ARCH_PHYTIUM, minimal
    PE2204/Phytium Pi V2.1 DTS with GICv3 PPI partitions, arm64
    defconfig, and MAINTAINERS).

Harry Bit (9):
  dt-bindings: vendor-prefixes: add phytium
  dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
  dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
  dt-bindings: arm: add Phytium PE2204 platforms
  arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
  perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
  arm64: dts: phytium: add PE2204 SoC and Phytium Pi V2.1 board dts
  arm64: defconfig: enable ARCH_PHYTIUM
  MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry

 .../devicetree/bindings/arm/cpus.yaml         |   2 +
 .../devicetree/bindings/arm/phytium.yaml      |  24 ++
 .../devicetree/bindings/arm/pmu.yaml          |   2 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   8 +
 arch/arm64/Kconfig.platforms                  |   8 +
 arch/arm64/boot/dts/Makefile                  |   1 +
 arch/arm64/boot/dts/phytium/Makefile          |   2 +
 .../boot/dts/phytium/pe2204-phytiumpi-v2.dts  |  51 ++++
 arch/arm64/boot/dts/phytium/pe2204.dtsi       | 236 ++++++++++++++++++
 arch/arm64/configs/defconfig                  |   1 +
 drivers/perf/arm_pmuv3.c                      |   5 +
 12 files changed, 342 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml
 create mode 100644 arch/arm64/boot/dts/phytium/Makefile
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.47.3


