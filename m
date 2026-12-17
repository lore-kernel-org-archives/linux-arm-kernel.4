Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E16606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fyY/fxsS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sFKmAggL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sJpAs21bYDGJgptHchTG/T8gRtnoAzLOX0R2gjo7wH4=; b=fyY/fxsScTUYKP
	ThWN0qmUnxT0Su9D2NvvWeahbDIFcdQheqLikUEtwA2a9lWbzKs1kuHszdG+hL7to0c+jTuUHjJvV
	AUalzB12+TUv8f548+dGGPskWDCXqgU64VKvRl/+1ai7RbzJtKO89QtOzTFOLGmO/iy9xLssXFGCf
	lLlaGGl9tdb/Icf4y+tUHbgwSiCD/5OMVmKsvzJSWqXRx7ukaM7Lz4aDqCgvouumJSwdmtEreImyM
	rlFjDrZSC78VbctfpP8lHGG9uswmjo9Pck2x4uP5TfcKL/YG+1a4L+6TwTMwTHPLktt/8i3oCK2fF
	gzaTqKQYS+txt2mURCRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBm-0000000FNMY-3ABg;
	Thu, 17 Dec 2026 00:17:42 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBj-0000000FNK6-3R4I
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:41 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so1752935e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 16:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466657; x=1798071457; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sJpAs21bYDGJgptHchTG/T8gRtnoAzLOX0R2gjo7wH4=;
        b=sFKmAggLiipU8JbgFNeKIfFaoE+a8eHjT/v6VR5ydRcqcGe2jyMY56z8v23gYmvWfa
         OZ0p2/ctPtYieRhyAg+xyfxVabWykhieaTH/BUBTPGqMy7qyuzPmJkiJ3od/+Tb69XFx
         1MFErKkY0DS8Zd4FsVluBwlM3YoAnIFHUb2enhnRCrbuwvC4rsenAsXFtgfVj6Jqm7Wj
         jXBsW2PyqxrSF01xHL0juEj9NQxyGHEaK9d78WiS5KZctTfgyWJhyrOFP9Dzal2rH6Nu
         YPJgzZ7MAP9UXbAxP4gc7/zhEhQL5ks2Zy4tb3fxRlu3p+vI7opDgG+C4o0HZviNv9Pt
         lDUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466657; x=1798071457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sJpAs21bYDGJgptHchTG/T8gRtnoAzLOX0R2gjo7wH4=;
        b=MefbvrBDAeLtW46m+0+ckERpZRHg6xWbhV0tJNiD9HcGqc9Qb68L+r4CdAbn59oXT4
         5+OkpYTUkf0CgTSBUp5PjOF5HKjnVCyoK0vqdjjdqTDgXVpbQPqmJRq3AGx+MvaPsaeC
         /aE1cF8a7125aIg4jy06VDtbCxvwqzdKP7PtsOY8dy2/4w4JcUBFYzIC5EM4EtyPWJ4s
         ln2zpHN/IR+5IoikccbUgUJn4oA9i0h8L5qz5ohfxepbS1jAoaH52x7ELutHZZAIEx1b
         Wszz8NcQX2xnLSe+CGCIWcI5GhOScv2/SeG1WzKSxYmVVLU5Xi6HHqwsnOVx1dUrv8nd
         IwEA==
X-Forwarded-Encrypted: i=1; AL+hErE8uF5ywFudnw99qsrIFlOHWeO9JWg3lE2McJ0Qy8n4dMDeY7qGhYC8u2JSVZTgyim+dCeGR27Thc/MD0BkAt1U@lists.infradead.org
X-Gm-Message-State: AB4q+uEDXsvRqeTB9mFmEE6Ax8ZJWyncwSz8krJqSQtBzTCWBXTAmlNe
	E0XOXawdiAl3q2CW7tuMb7hhAN6k616en7usOC4nI36HSI8sz9yNssCx
X-Gm-Gg: AZFdTZdzUdfZnVZDTMDfDnDN4OOctJ15WCCH5yvT8/owbamYNCiBL1FRoW3kQ95nc/J
	n7/wacP/+d+5WnUkEUBlMbzmSp6FLNkr9LHoCGZ924+/LDxUHX6X5PA0ViK/ey51ahlp6i+b2ua
	UF3oIoPQWx5mFvfTsLrjinF5x4VHuAjOi9oO2xXCRmraN9q4oDINKk5b3prrrFEA2uPcYn6A1n8
	uS1KWEsR+VDmxN5fcVVG9+80Gg3uUbSTIq1voOZDVx09yg55QGW/Q720hzp3ZEuzbf8idoVHCSI
	INXwPsE+bZPp7WXO4fB+SLGNYDD85wGxVhZtwfVENZmrn029cE2zcqsRvjc0q9P/L5l8mPMJFNC
	10G296m3DKPeMRXl9glhL3Niv5QP3Tt9HtKZlcRZa87Vkyn9AeE6y6+Bm65NDEF6kr8StclHQ+/
	n1lakwxxwpxpBQczQecJ6jc3gOmyXiqQngvpEFnywVrwrHIPjiTOfge68uOV7MYGc70puRuXpDq
	b8Ah0/or3GATaCmYjZwYDHAVi6ZviDU9xVac0IydlAUHOaSTKliqbry1rptBDt2agyOeK+QHqF4
	8qEKVQRo9y2TFFUgYpb6CUjqCL85ZEoUD7wvsuOZGrjZqspGDspSAuASk+rL28+s9YEVPu9eWHw
	dSuVvAQYNjRqDqOplnHZwG/YBI1PpQNfdda9gsawU5GA1I2Q=
X-Received: by 2002:a05:6000:1a89:b0:4a6:a704:4b72 with SMTP id ffacd0b85a97d-4ec1f0b5d2dmr172312f8f.35.1797466657192;
        Wed, 16 Dec 2026 16:17:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:36 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 00/13] RK3568 NPU support for the rocket accelerator (RFC v8)
Date: Thu, 17 Dec 2026 01:17:22 +0100
Message-Id: <20261217001735.3242899-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216095343.2504526-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_161739_909228_CD9D7F78 
X-CRM114-Status: GOOD (  13.74  )
X-Spam-Score: -0.8 (/)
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

RFC v8 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v7, same base (v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v7 (series-id 20261216095343.2504526-1-midgy971@gmail.com):

- 02: CRU CLK_NPU is now assigned BEFORE SCMI_CLK_NPU (assigned-clock-rates
  are applied in order, and CLK_NPU is a writable mux, so writing it after
  the SCMI clock could reparent it away from its PVTPLL parent and clobber
  the firmware's configuration).
- 03: dropped regulator-boot-on from vdd_npu (the RK809 supports state
  readback; the rail is powered via pd_npu's domain-supply when the domain
  powers up).
- 08: the reset is now serialized against BO map/unmap with a new per-device
  reset_lock (held by rocket_reset() around rocket_core_reset() and by
  create_bo/gem_free around the pending check + iommu_map_sgtable()/
  iommu_unmap()), closing the TOCTOU between the reset.pending check and
  the IOMMU MMIO.
- 09: core->attached_vm is now protected by a per-core vm_lock across job
  run, reset, core fini and postclose (no more unsynchronized double-put);
  postclose skips cores with an in-flight job so we never detach mid-DMA;
  core_fini no longer disable_irq()s the shared line (unbalanced disable
  count), uses synchronize_irq() only, checks the PM reference and puts it
  synchronously.
- 11: the cores array is drmm-allocated now, so it stays valid while any fd
  is open (the reset-pending check and postclose loop were UAFs on unbind);
  comment wording fixed (without ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL
  and the BUG_ON is drm_gem_get_pages()'s, not the allocator's).
- 12: only -ERESTARTSYS is remapped to -EAGAIN (the syscall layer
  auto-restarts it, replaying queued jobs); -EINTR is left as the standard
  retry contract.  Comment/message corrected accordingly; two-phase
  submit (panthor-style) noted as follow-up.
- 13: dropped the unneeded forward declarations and a stray blank line;
  of_match_device() picks the highest-specificity compatible (not the first
  table entry) -- comment and commit message fixed.

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this series (branch v8), at
both the stock 200 MHz / 825 mV DT clock and a local 900 MHz / 1.0 V DT
(overclock is downstream-only, NOT part of this series):

- stock 200 MHz / 825 mV: conv2d-cal int8 maxdiff=1 (computes),
  MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2% (122.6 ms
  end-to-end incl. delegate setup vs 157.2 ms CPU; pure inference 17.2 ms);
  20x open/close of /dev/accel/accel0 after submits: 0 WARNING/BUG in dmesg.
- 900 MHz / 1.0 V : identical correctness results; pure inference 5.6 ms
  (3.1x faster than at 200 MHz), 0 WARNING/BUG, ~46 C.
- No BUS_ERROR, no job timeouts in either configuration.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).


Midgy BALON (13):
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
  arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
  arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
  arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the
    NPU MMU
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  accel: rocket: Return the error when a job of a submit fails
  iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB

 .../npu/rockchip,rk3588-rknn-core.yaml        | 15 ++-
 .../boot/dts/rockchip/rk3568-rock-3b.dts      | 16 +++-
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 ++++++++
 drivers/accel/rocket/rocket_core.c            | 43 ++++++++-
 drivers/accel/rocket/rocket_core.h            | 26 ++++++
 drivers/accel/rocket/rocket_device.c          | 22 ++---
 drivers/accel/rocket/rocket_device.h          |  5 +-
 drivers/accel/rocket/rocket_drv.c             | 51 +++++++++-
 drivers/accel/rocket/rocket_drv.h             |  6 ++
 drivers/accel/rocket/rocket_gem.c             | 64 ++++++++++++-
 drivers/accel/rocket/rocket_job.c             | 92 +++++++++++++++----
 drivers/iommu/rockchip-iommu.c                | 28 +++++-
 12 files changed, 365 insertions(+), 42 deletions(-)

-- 
2.39.5


