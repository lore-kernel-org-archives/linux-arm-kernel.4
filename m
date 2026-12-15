Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF93060A261A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ymUIx62k;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVa9lN1O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=08gcJ/MvSw6Twdmj11Qpg4xh5eV4a3hFbPJdfB7OBjM=; b=ymUIx62kbB1voudW1ORrtNp5Ks
	00bJCT95L1Nw4kaAexPXvmmjX6O/kKT+H/dCO/0pYNi9nvM4bsTYrvYZpwq20uccEN+jel2Nw/KVM
	XE6i6tGhYBUW5Tu50V2ctmR6kZBkF+A3jWtNWimppmey3uhhOi/HR7/Ap2fyEXuOlK/+cq2i309bu
	xfg2bEodCfoXmhfWNamcquHpMQwuL65K+qF/QheL5pMDmnGwEzbmVZxEcFG/ZM9Fwj4cfTzk1gSQ+
	B8FeDm5/BipjdPxqYx55128/wtOgFHybezbBGvnZvtYZpkY5wC1apT7WWOXmfy0dIUp4X91XZvN4+
	Fg4OKp4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0Q-0000000ACTG-2kW7;
	Tue, 15 Dec 2026 10:43:38 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0O-0000000ACPn-0Hzu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:37 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso299015f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331414; x=1797936214; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=08gcJ/MvSw6Twdmj11Qpg4xh5eV4a3hFbPJdfB7OBjM=;
        b=GVa9lN1OIWus7Gyr/PNHtMiOt+zyU28d8kXW16fke9GZPmQYNv1JRbA55DW2UyDpD0
         YEKbAweuK7HrS9eDCVhCPlDxpJpizZNuwqwBrZN3cmKivPXPrWBcGpfBE0JNtyToV98R
         4HJcAVxCHs/2lViG8vwEfBELTqeOE2J4NZMnpsFfVW/BrfQlNWYCsRHDzCedP1Cr0un0
         eZLPHhCzynYrfS1OO/5e5K5fWg2/3IGWvq3mBXlTqT0mYHEKaItEY1rqag7UoqHkQ1Ae
         inl5qpAhajZTBESeBrTcjzWHsIbE8W1Z9KG/KI1swA4JTZyscolosQ82HpBj+gF0WZ8N
         K8gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331414; x=1797936214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08gcJ/MvSw6Twdmj11Qpg4xh5eV4a3hFbPJdfB7OBjM=;
        b=rfwJ5NkD9x1vum4qj6YVJK01K1dWwC5wKFVmDsO9osISeFg2u/eqwsFRu4S+xxxhst
         vX6a7+dlRXs3KaNMHsP82uOuXhO0PdgTb8AiqJMR0mb/UAHW9GcJJ20stR6SFgh3sXJQ
         afle5a3QPavelh6NPYz4w4DOdPuPpQU1Zj73pQ4k16U6fAmY+x+tlslykg1hdhcXDfaB
         pfJhRRPMBD72QP21hjOqUhiN/YVD592Nl9FKz0K/uDFMS/V6ynuSVETp+3lREI9rJPzC
         zARTSJrljyo14lpXNL0pITm5RlbZMJM0lb1lagwMgfghHmkIaegMfiOnwO3sgRiuDkfh
         ziSg==
X-Forwarded-Encrypted: i=1; AL+hErH4hbmGSxh0/2+5cS9b4DlVLAeF+ZKPt7ZUXQzJoI/Iwssegw9mSoIH+00OYGrd0kX0ZqJCeKrA7vd9s3mHJllD@lists.infradead.org
X-Gm-Message-State: AB4q+uGBZ3MGNhlwa416+flVQ+a5bRJ4dAGv1M01CUYy7xmLUgUiTwNS
	AyFuX40tb7h1/vpsGRmSRTvtkkOlZYqZVinVm1J2MJoQp5veMMYdJaX1
X-Gm-Gg: AZFdTZfnJl3gV0cZNTDllXHe4eNl3g7dMPDOYWQ0led4jkJgtI8+h3nk70uMCAdtXuk
	YsxTtQDuDk+rQEEGKe/GZA+JRqsk6GlxWtRYh2q84LuHryy2EpBIyBPoq7qefoehh4qLZ2n8RoT
	PPNb0ANjh/O2sXN3RofH00adqkdoYvPRkMgHn6dY6xR8iY9Y7t7YF+BNOI6/wVo/KHXUgiiY0na
	wjYwh0kBKBBjXad05easkaeo97xJ0ZbL09+GSW4Q2RZRc4k1DTnOsKaXKFpYEpaIxqt4VIXTLtJ
	mLPk3Joqy1nszvXTMKT2vytw0DF1jd3ZMc8jEhfEmgAv61ECu2I9W2w/JIkjXZX7FFcAvc9Fu9e
	VvZHjjjIHSsTVDruvtBQrLp+EtrX0ba9ZUvg6sP7MEsWhZ27C5phohzmE03jLTiLoHeGwEbq1qK
	1P4wHPfOJHDJsaDbZ+NXtXJCjDuxCe83WrADWxgdGPS04T//0e5puJ5VLPiaH+F4ITSOfcN7T55
	pSEpMjzDF5KoOHd5wmzyqjhqDzqb6yiX+CLgdHIs+a93lMS4OBW6zMcXf5JAFqU5H0Wbr5WYQRA
	EBsyawgB2rWQxDb09617IHzQBYHYWtOF80R4byyl1LhjCCfQH5ptxr5c/HYcttSvNJhw8AEam8c
	=
X-Received: by 2002:a05:6000:4b12:b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4e9257de7cdmr2932792f8f.41.1797331413432;
        Tue, 15 Dec 2026 02:43:33 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:32 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 00/15] RK3568 NPU support for the rocket accelerator (RFC v5)
Date: Tue, 15 Dec 2026 11:43:17 +0100
Message-Id: <20261215104332.1959585-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024336_162636_21824EBC 
X-CRM114-Status: GOOD (  12.53  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

RFC v5: RK3568 support for the mainline rocket accel driver, on top of
v7.4-rc4. Tested on a Radxa ROCK 3B (RK3568, 8 GiB) with Mesa Teflon
(gahingwoo's rk356x-teflon branch): conv2d-cal int8 matches CPU with
maxdiff=1 (stable across runs) and MobileNetV1 int8 classifies cat.bmp
with top1 match, maxdiff=1, exact=99.2%.

Patches 1-5 are the generic teardown fixes (also posted separately as
Arun Iyengar's accel/rocket v4 series). 6-8 add the DT nodes, 9-10 are
Jiaxing Hu's two fixes (command-stream scale=1, no probe-time 1 GHz
clock kick) with his Co-developed-by. 11-12 fix the NPU MMU compatible
and power the NPU power domain on ROCK 3B. 13-14 are the 8 GiB fixes
found while testing on the 8 GiB ROCK 3B: the RK3568 NPU AXI master and
MMU page walker are 32-bit, so both GEM pages and IOMMU page tables
must stay below 4 GiB. Patch 15 is Jiaxing Hu's submit error
propagation (from Armbian build PR #11860), kept with him as author;
his rate-change quiesce patch from the same PR targets rocket_devfreq,
which does not exist in the v7.4-rc4 base, so it is not included.

Known issue: a WARN_ON in rk_iommu_domain_free fires from
rocket_postclose when the last file closes with the domain still
attached (harmless, output unaffected).

Tooling disclosure (per Documentation/process/generated-content.rst):
portions of this series authored by the submitter (notably the code and
changelogs of patches 1-8 and 11-14) were drafted with AI assistance
(Mistral Vibe), then reviewed, modified and verified by the author
on a ROCK 3B board as described above; patches 9, 10 and 15
are Jiaxing Hu's own work. All Signed-off-by tags are the human
authors'. Testing: conv2d-cal int8 maxdiff=1 (3/3 runs) and
MobileNetV1 int8 top1 match on the board; series builds clean on
v7.4-rc4 (aarch64).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (14):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching
  accel: rocket: Keep the IOMMU domain attached across jobs
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add
  arm64: dts: rockchip: rk356x: Add the NPU and
  arm64: dts: rockchip: rk3568-rock-3b: Enable the
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Do not kick the RK3568 NPU clock to 1 GHz at probe
  arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the
    NPU MMU
  arm64: dts: rockchip: rk3568-rock-3b: power the NPU power domain
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Use a 32-bit DMA mask for RK3568 v2 IOMMUs

 .../npu/rockchip,rk3588-rknn-core.yaml        | 27 +++++++++-
 .../boot/dts/rockchip/rk3568-rock-3b.dts      | 24 ++++++++-
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 38 +++++++++++++
 drivers/accel/rocket/rocket_core.c            | 20 ++++++-
 drivers/accel/rocket/rocket_core.h            | 20 +++++++
 drivers/accel/rocket/rocket_device.c          | 16 ++----
 drivers/accel/rocket/rocket_device.h          |  3 +-
 drivers/accel/rocket/rocket_drv.c             | 28 +++++++++-
 drivers/accel/rocket/rocket_gem.c             | 17 ++++++
 drivers/accel/rocket/rocket_job.c             | 53 +++++++++++++++----
 drivers/iommu/rockchip-iommu.c                | 25 +++++++++
 11 files changed, 242 insertions(+), 29 deletions(-)

-- 
2.39.5


