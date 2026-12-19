Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED752606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 15:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X0FkwBJT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mK0TXpQx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZR5hk61lgGa7qVdIqrcnB2HTF9nvw/CdceIqqvkGfk0=; b=X0FkwBJTugPT22pmOVuqIF81qU
	XxKLKHBljKJ28sF3hnEv08U1yrZ4c/0EKAoIEKNJWz0xtLPSKG7KQCED82uAWg7s3DKh4EhtkKB2T
	HCNKIj1wdInHRBkvfK15Iuk5t/Rotyc+KRNt0FaDVjEKnD35Ga6Azc3v+UA7nPHv+TxpkW211SnJC
	PRx/JA1DviwNB1GBCOutfYKTy9uefcUgtPk+YgNAqiFQ/ilWdPqZD9zHqxNQTTOb8ovu6Uk4SwBT+
	7lxtVe83rYIKwLHdMlQDT6ezDrpA7KYR8pG4Pn4PULyKq6zwpqYmUKWkKkuTVnfDjbJRR4iOYsoqv
	VcBNyBcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewlX-000000054AS-2RCJ;
	Sat, 19 Dec 2026 15:54:35 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewlQ-0000000548f-2zS2
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 15:54:33 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b9818deaafso1152978a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 07:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695667; x=1798300467; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZR5hk61lgGa7qVdIqrcnB2HTF9nvw/CdceIqqvkGfk0=;
        b=mK0TXpQxXesGxlep5K01BaZrOGDltiesHnnKgG9mnsZ6ph0lKYZDWdNWgv8pTyFIXp
         BBz8scqMSmtKMmWDdnTDhgrYI9v1lu4ySHW3VYM+f4CQGxZDhgwJIFN0QWYqLnb/ZLKx
         8D3BH1iJM8KDs9zv0ZLzCOMCoNOIgMktA3+cogJgVTEAE3t9xWchBvoRb3heqGyF8/Te
         5Nzqhtjm/L8thRn1rlGZrB4S071krAaUdk1bxFcUGHmjwczRX0OvjpSvXhCj3cpeiHAM
         RQMhttpMRw0oAPvxJxd7XquGLKDHk252S4AWlkrfxISFpTGgFyqSahHVk3z33X4+MHCQ
         /jAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695667; x=1798300467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZR5hk61lgGa7qVdIqrcnB2HTF9nvw/CdceIqqvkGfk0=;
        b=wG1pvkzkAWtXehp1lV7LJEfl4QANqAEs3dyOpuc9ncfnOZj20uAzJXwbVgis8x2fuR
         tfHyfZ5jW5TvigZe98notOEr6dBpducshFe2Bp9+/S2Q1J9CGQsvyWvVIdjJhssE7XyK
         2RTUYE1ffeM0eLIhYptynbKhSXUDqgfpOR1hxBu0svtlQM14eCcgcWBpzM7D3IDBmrux
         bJHmplwrpN6FpWe+59kdoW6NcF/NMMod75sqc5uENRPjR7d6+OlRe1UEIq07k3OErms2
         0bQBolxQIwCoCLYZ08OoUQ2INRjkeTC/jN5NnrxtL71+5XycLV8nH4xONGTfqza1jL1l
         as3A==
X-Forwarded-Encrypted: i=1; AL+hErESedW/UduotpwIgkDW48pm35BxIe8GFJzQqcFejdTOm2CO5zakQ+feS1FiDJN5HlrrGIlsJSMnMmwAyPlVi+fR@lists.infradead.org
X-Gm-Message-State: AB4q+uFOavi51WskXBCH9Tzj24ZZ4iKaLiHa5sI4xkTSjk1xiQ+b/nDB
	W+4NsvVS5JCsSM00Y6r+43gOhvYX9SxkurTwD4h8VNpYxRQ51svjmQb/
X-Gm-Gg: AZFdTZcF/mq3Ih939C4Ff5GBJieyCWCvnEe91iBq2Wqg5Gev1vmsjtbuCmDvnGivTt+
	yo1wE2oLzhDPhY1jvkxy8jnlhN7HFl4QVuQyTermkmF95oPhvcO3TyUFh8iqy3BA1NpT0EuepWo
	s8SgfUN1Yap1E/PywqaBWz7zmxGE9hDGH1jOLg3Z7GPsPyaxIm1fv8yj7xfLqikLwPRSDVz4xlS
	s1OS2DJShdQkAHdGSMHB4zT62nC4LSewyYZZNYBdV6Hu7TzCJLeHO5t59u+1wbtkJ+m9zx5FFj8
	2g8XMf9LId2GSwt2W5ZVouuObTuNZljxcgRxhv0ItXP/8JgcVMP8D2aGrBYNpwQDijIx6zUALew
	lFJWP4gMg+9+zZeRLTsQv6WnMqdnqeV/pn2T9fzmRsQDNlegGzJVUmqtMLwlFy+vbkOxv07JI7D
	ECD7PJcsFtUi2c0Y5wXkqlgVs3t0NvaJ/yHXrz6qexUutlmYTqtgWIv5CP3g4D+xxYu4RlivCL0
	ubMdBaPOi9NFDHDOj+CKgnJ1+ickYHlPCxNHyV6Ne2SWAT4Xol1XDjA/mzXKayOAvqgvMC5EdCz
	diZj4whWhz552u5hd23HWCDWL8HggvkjruhLBbN21mrbuFLQX3wj4CThg98=
X-Received: by 2002:a17:90b:2243:b0:3b9:bdb4:8164 with SMTP id 98e67ed59e1d1-3b9bdb48325mr1151157a91.64.1797695667514;
        Sat, 19 Dec 2026 07:54:27 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:26 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/7] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V3 support
Date: Sat, 19 Dec 2026 23:53:58 +0800
Message-ID: <20261219155405.37268-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_075428_784361_5938BB7D 
X-CRM114-Status: GOOD (  16.95  )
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
PE2204 (E2000Q) ARMv8 SoC and the Phytium Pi V3 single-board computer:

  1. Add the 'phytium' vendor prefix binding (Acked-by Krzysztof Kozlowski).
  2. Document the Phytium FTC310 and FTC664 CPU compatibles (Acked-by Krzysztof).
  3. Document the Phytium PE2204 SoC and Phytium Pi V3 board bindings.
  4. Add the ARCH_PHYTIUM arm64 platform Kconfig option (Reviewed-by Krzysztof).
  5. Add minimal bootable PE2204 SoC dtsi and Phytium Pi V3 board dts
     (CPUs, PSCI, GICv3/ITS, architected timer, bootloader-populated
     memory node, dma-coherent soc bus, and PL011 UART console).
  6. Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig (Reviewed-by Krzysztof).
  7. Add the ARM/PHYTIUM ARCHITECTURE MAINTAINERS entry (Reviewed-by Krzysztof).

Boot-tested on Phytium Pi V3 (4 GiB, open-source TF-A + U-Boot) on v7.4-rc7.

Changes in v5:
  - Link to v4: https://lore.kernel.org/r/20261210152731.95070-1-idleassetsd@gmail.com
  - Rebase onto v7.4-rc7.
  - Split out the FTC310/FTC664 PMU binding, arm_pmuv3 driver, and DTS
    PMU nodes into a separate series for the arm-perf tree.
  - Switch the target board from Phytium Pi V2.1 to Phytium Pi V3 in
    patches 3 and 5. V3 is the more widely available hardware revision
    and drops the V2 legacy non-standard USB 2.0 host setup, making it a
    cleaner initial target for mainline bringup.
  - Drop Krzysztof's Reviewed-by on patch 3 due to the board compatible
    change (v2 -> v3).
  - Patch 5 (pe2204-phytiumpi-v3.dts):
    - While developing an open-source TF-A and U-Boot boot stack for the
      Phytium Pi, I found that the stock vendor bootloader leaves the DT
      /memory node untouched and requires hardcoded memory sizes and
      firmware carveouts in the DTB, whereas a standard U-Boot boot flow
      populates /memory dynamically via FDT fixup. Leave /memory size at
      zero (reg = <0x0 0x80000000 0x0 0x0>) for bootloader population and
      drop the two vendor-specific reserved-memory nodes.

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

Harry Bit (7):
  dt-bindings: vendor-prefixes: add phytium
  dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
  dt-bindings: arm: add Phytium PE2204 platforms
  arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
  arm64: dts: phytium: add PE2204 SoC and Phytium Pi V3 board dts
  arm64: defconfig: enable ARCH_PHYTIUM
  MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry

 .../devicetree/bindings/arm/cpus.yaml         |   2 +
 .../devicetree/bindings/arm/phytium.yaml      |  24 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   8 +
 arch/arm64/Kconfig.platforms                  |   8 +
 arch/arm64/boot/dts/Makefile                  |   1 +
 arch/arm64/boot/dts/phytium/Makefile          |   2 +
 .../boot/dts/phytium/pe2204-phytiumpi-v3.dts  |  33 +++
 arch/arm64/boot/dts/phytium/pe2204.dtsi       | 226 ++++++++++++++++++
 arch/arm64/configs/defconfig                  |   1 +
 10 files changed, 307 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml
 create mode 100644 arch/arm64/boot/dts/phytium/Makefile
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.47.3

