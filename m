Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C146A606A699
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 08:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H+hd+LRh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kpcGQYX6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sLQPdo0iq6FSHAmXfBl4VsMLwxnjqBI0BZBbWtuIu28=; b=H+hd+LRhVQWHFWGLlogS5uuJuD
	yZdca2k5JlewFuktIGIBiCPmIU+0Q9k651kr7xxzqjl/Ugpj6kzgoHRtdAMeMUJouo25jQABpe3Tl
	Zv56Rg4+K3Up+yZWFHWxliq8wVI1OBUSyf+nrDa+9dhTQY5ent55gNSjrccRWeQ/5KQJMNrw5ZUOT
	fHpjIScPgN5hDC1IaOSPrdh8FnopZnIeX8U7hUCrNclg6obZ4GdXNoq/kz2KpigbcfgkpEud1wiVA
	q+7pHHe7v3WMl0AM/akn54tntIHQ9mdFpeLk3kh+n5XUXbinLf14MoY8W0SLYQnHhqQIJ9RJenODB
	+orZZMiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfjt-0000000Aexo-2MO0;
	Wed, 02 Dec 2026 08:30:57 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfjq-0000000Aewn-2oce
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 08:30:56 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso6464071a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 00:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200254; x=1796805054; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sLQPdo0iq6FSHAmXfBl4VsMLwxnjqBI0BZBbWtuIu28=;
        b=kpcGQYX6WdFjsxNbABs/kj2utpJ+QaJ4F8ILrBoNAlb5/WHxTMtR7z1/zujM5SIDNg
         lie7WZbhi7KnrP/9/KmHP9aH/F15XZSEK119U5Xl5cNUo5DRJtxTIbAwEvpcv8m5gokG
         6MHpWVJecXxsFtxf/z8eMg06wxFoJnvrBI5qzkQSZCxCOwlHsTONZBSGi8wDF2L0dsWW
         DKXokGuW0QQwRh/p1q23L4r8YwssxdYf4pyzDDYaVoNqrmDZcO+KZ0qRRCYc5RsAbLTS
         vFy7/20EX8m/i7uDUD1In4w7lEDkuehIxc+wUQVFlbln/y900rXBxTNhee4EXbw2EWZF
         76sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200254; x=1796805054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sLQPdo0iq6FSHAmXfBl4VsMLwxnjqBI0BZBbWtuIu28=;
        b=dU5P8tx8Sr235WcwgjqERdAPjBsCjVuuvjv5f23ZV4ol8W/I31ZPa6yLOchv0lyLKd
         7sXgN6GbZuzSUgTFHfq+xRrwkZFICu7qdoiF1g4Ap50vYmASXUfabFrWg2u0LJNK1DaT
         woum/h0pjhZknraZ9RSOnHYB5Ehx7q+dTqzD0rpO7AWKkvZpZXpECiJN9B+vU9VGdtTw
         0u7Brcq9FwIA+FL/hc0ByqAWfe0JtBkbVZtNG3H2gFMGRhFa396CiNBUdrUeC5KYSji6
         W+ExIORG4W+zTEMgGinn0ntc43dKUgarPM76sV/EyCncsCqgpivrS/VrotS7F5VsuyOS
         7Bnw==
X-Forwarded-Encrypted: i=1; AL+hErHTeEhR9ydJi+LL+9inboM3ACnHuI6XY9XjSv/6nl0H1fgscDlG5tK+EtIx7hCybPJBYhxz4/xUBY2w/3xCJ1yc@lists.infradead.org
X-Gm-Message-State: APuU4Z/wCuai9JheghIsYeE4mEER0ivHIbpAe2DeqN9cr5RSWy4WEecC
	L/kgxzOKKm5NnmDrlvcuenaHE70yPjPa1T9Fp/ThB5e7Blgxq80dQVctLXdQUpObgD6PJg==
X-Gm-Gg: AZFdTZdtTDt2oancAz4Nm9UWw5qphXySNZKLzqFFeujWEbCJhg9Pl1A2Y7UD/ZNTGrA
	3y/Ri1OyVvW4ndckdAeNlVCmLHh4vvXamilqHOppOeM1rHjAGEHzLlM1Roki8HdkoRJruARI1NX
	r82YTZg8rP0t8NNhfKjYxzWjhKVIFlYPqVtUZ9PEa2PlxRBFniNXIsGA8OJeuc27gmqwCVHY4nz
	3wOMHewg3HDcavNCd+G/d6Qn8i7jvGa3k2VHp0avALz3Uf80FdoKsTjtRH0Jp0tvxgZTqEgNY9g
	rgEuIPrm8wTljn96tpvSOtWrkVE0cuPnwnWoWTo6dzXoy6RmQiaiykQaAVflNwJ2q5QWMevaUMJ
	lEo5DtUltrar1EiAhh4ELqvItiXZE6ZxJOu2KuuHAgaITK673/2rxlkj9CZSvN5j4JzkOnNPP8t
	VgvVchOHe1yDNM2OF+rGEpSWWsuHJ1P3g7MWaEO0g4r91W4aK4FzuzhDrNibTVJa+qBEKfuJ9sk
	TEGXzrcbtThDTMuShu2m8VgXBpKHNEJ0X9NtePLx0B3ZZpqpop3nV6clfG28Eo2ZpEEaSXFQn/L
	29VMkUSjJuME3qtu03xodzHjik2/n+/e7xbTPA==
X-Received: by 2002:a17:90b:4ec4:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b41c8fe148mr34965482a91.20.1796200253607;
        Wed, 02 Dec 2026 00:30:53 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.30.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:30:53 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v2 0/3] Add Phytium vendor prefix and FTC310/FTC664 CPU/PMU support
Date: Wed,  2 Dec 2026 16:30:43 +0800
Message-ID: <20261202083046.13304-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_003054_715308_5470786A 
X-CRM114-Status: GOOD (  10.13  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the Device Tree vendor prefix for Phytium Technology
Co., Ltd., documents the FTC310 (MIDR 0x700f3034) and FTC664 (MIDR
0x701f6643) ARMv8 CPU and PMU compatible strings used in Phytium PE220x
SoCs, and enables ARM PMUv3 driver matching for both cores.

Patch 1 adds the "phytium" vendor prefix.
Patch 2 documents the phytium,ftc310 and phytium,ftc664 CPU and PMU
compatible strings.
Patch 3 registers the FTC310 and FTC664 PMUv3 entries in arm_pmuv3.

Tested on Phytium Pi V2.1 (PE2204, 2x FTC664 + 2x FTC310), where both
armv8_phytium_ftc310 and armv8_phytium_ftc664 PMUs probe and count
standard PMUv3 events with perf stat.

This series is the first step in upstreaming Phytium PE2204 (E2000Q)
SoC and Phytium Pi board support. Follow-up series will introduce:
1. Core platform support (ARCH_PHYTIUM, cputype/errata, reset, pinctrl,
   mailbox, GPIO, and base PE2204 / Phytium Pi Device Trees).
2. Peripheral drivers per subsystem (I2C/SPI/QSPI, DW-MSHC MMC, Cadence
   GEM Ethernet, USB, CAN-FD, audio, and display).

Changes in v2:
- Add this cover letter.
- Fix DCO attribution: use submitter From/Signed-off-by only and credit
  the vendor reference in commit descriptions.
- Link to v1: https://lore.kernel.org/r/20261128035504.760778-1-idleassetsd@gmail.com

Harry Bit (3):
  dt-bindings: vendor-prefixes: add phytium
  dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
  perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support

 Documentation/devicetree/bindings/arm/cpus.yaml        | 2 ++
 Documentation/devicetree/bindings/arm/pmu.yaml         | 2 ++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 drivers/perf/arm_pmuv3.c                               | 5 +++++
 4 files changed, 11 insertions(+)
-- 
2.54.0

