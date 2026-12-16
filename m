Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175E2606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GaCXVl3L;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPAH+wSR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=; b=GaCXVl3LJH93b9
	zepakSNMfAnSK8okGkjnGz3kCHPsNGuyf9QlCWXsC2Z6LY12VsHn8J3lZ7iiyk0r2Zup4Cf0IwVT0
	x0rJ8f+yip6TEfYjZMbOcpg3y0WlVAjkvI8sAsK9O9XdEMs7DWBRjgdZYhNv1v4/cx7flWD+rDldi
	4v0jgZpecD4RFBJgSqk1aScPHSO2whAgCltoivBz8VsXANW8ZAk1zeMerXN9v+sSLbKPNd4PBfA91
	qRe6AL7W/Cuz/QoQlVXVK1zjEUh6rkTYSHdrYrICJlAwPEh0FUBC6zcburMt4HJdwy4028mszYAoO
	sdUiKIP3jyETgdpkEi4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7B-0000000Ctzp-3dKD;
	Wed, 16 Dec 2026 08:11:57 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk71-0000000Ctog-0gT1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:49 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a358881793so984785f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408705; x=1798013505; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
        b=fPAH+wSRqZEQwXv0+SaRg6zvoaN8fExasiHybhgLk7ykpNlWvn/pNbzTzXMEREpFqr
         jkYZA7SB8UaAJ8nXNwH0pCcK8A4JVzHyuM7LAPLC2bGjxTvlaRjEapNT2ckwko3mussd
         aRhHr7lMbmumZ9q70F3ItgqHsPzYMWJCRI5OEnFDRyh1FBpSK+d6lTmx4p+G2DqaLHKQ
         ttHADBOa6h9qMMuqOByMPtHZMK+IPeXJpry/WymTDQMNdX7aykTYMbqTodJWOhuKOrEw
         AmbOWWxtQuEHpWD0vLCHhvY2UNhBuAbeRgAmzl53zISRKG+gXEuLdVEINJKGSwt5LIRp
         XCAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408705; x=1798013505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
        b=J0baOjlP89nXGYcqfLQOu9Wc9H7vYI86DHzEZDh2SZmm3DWyTGCFBonQoLX2YohKXW
         r3W8cuyctd16t4yj6J+FuSOkFHqoGTnIVenCJUucQVfcoTlm4bWTVg/xOtLYEj+XOXRO
         wp80E6/ehVfatp52Nn4PyNG3loDmhEhadsXak3lzs4XrmN/7x+yH9yih2dS6odAjOS3n
         0SMBscjYMWyuug2wL87s6Y9F3aYFF/5slq3jQs8CBtc5ttiLn38dwVKtMaUgdAPjIGFe
         Ix70jxz/FwXPMNtyrrPl4+u+TyUD+txjomU845BneX9q3b35gRZS58dWQmkdzxyiY7JB
         dz5g==
X-Forwarded-Encrypted: i=1; AL+hErHd8VBKlWu3gsQUIepVTVFC0saFOcHUl1LbCsmaHD2l8XZFxUhZzBmpNWNdrnC5UPMu9HJHvFvTttOpqCXcB4wN@lists.infradead.org
X-Gm-Message-State: AB4q+uHiJpVXOhmQS0C7+q52m+nXeOQBBRvSi5m8h9hEPQnFYIU1vBpU
	HQWC6yOKEqWyFFatx46PFmVZp0LKaZAi2PvMT5230UKWIbVs32+eJM9h
X-Gm-Gg: AZFdTZeiF1eucwelELNGxZeUyg1xZ9BtvNGKcVLRd42iS6TaOCu3JFHxHZ2aLn4/u/7
	V8WqCAVATDFPIxir0udHDK73X/2TAxnyG7cL79v8W7nbsn66KF6+8YWz35+zryTltEfL6CF8NKO
	01pRL9PvWIKPao/gpR8oRkCIl7steXw/Iy977zFNsPkftI8z6+adZ4CH7owiuqTZmcauhi0Gibx
	j2/DyOGv3cBnb48EcG5kOEm+TBFn2s78I8A3i6FEvyfvRgJS03KHm05X0MFVN3IF/5e1hvdrcwM
	Uh/BWvNt2P532lbLYkvb1joB4HZak+bn6oo0jfRAkMq3uqp2Xbi4izLzIgYABivlWEKKPGy7WEL
	9fWYGRN5bfFvhd4bUTvxA0WNulsDMJeRz9ls1FnPeu3DfTIXY+QDQ+SE5jpXiu9pIXodzjUSbra
	M8kOZaNq9SolHEaoPstPrUBBngCUBy13aokDy03GNAgU1IIgJuC5p8lCf855wHbBxeTtzt1XG6O
	u2ISqJy4X6nUea0pXybuqToBw8sZPoDj1u5bXQN1K1rc7Y8d4IF195itZ21ngo+uwz8ko4envlb
	FB6pLqTWMOASCDGToZ9QRWl3OSxZDSORwW6IlB0mKQNWsoJnK3ApwFOeOpy/GDbhNcxU+PP5e9c
	lx9dr47xajdb/q9/FcmFB
X-Received: by 2002:a05:6000:1788:b0:498:7be6:8d69 with SMTP id ffacd0b85a97d-4ea596e8c28mr3600814f8f.6.1797408705513;
        Wed, 16 Dec 2026 00:11:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:45 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 00/13] RK3568 NPU support for the rocket accelerator (RFC v6)
Date: Wed, 16 Dec 2026 09:11:30 +0100
Message-Id: <20261216081143.2332759-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001147_220275_63C5D5ED 
X-CRM114-Status: GOOD (  13.16  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

RFC v6 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v5 and Chaoyi Chen's comments, rebased
onto v7.4-rc7 (no changes in the touched files since v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v5 (series-id 20261215104332.1959585-1-midgy971@gmail.com):

- All split subject lines rejoined; checkpatch --strict clean.
- 08 (was 04): reset-before-detach comment shortened; carries
  Reviewed-by: Chaoyi Chen.
- 09 (was 05): the attached IOMMU domain is tracked via a refcounted
  struct rocket_vm * (attached_vm) instead of a raw iommu_domain *,
  with the kref taken after a successful iommu_attach_group() and
  dropped right after every iommu_detach_group() (domain switch, timeout
  reset, core fini), clearing the pointer at the same time including the
  error path.  This fixes a use-after-free when a client closes its DRM
  fd while its domain is still attached to a core (sashiko Critical),
  and the WARN_ON in rk_iommu_domain_free() from rocket_postclose.
- 11 (was 13): GEM create_bo reads dma_bits from the soc_data cached in
  struct rocket_device (refcounted with the DRM device) instead of the
  devm-allocated cores array, fixing a UAF on unbind while an fd is open.
- 10 (was 09): regcmd_count sanity check is scale-aware (PC_DATA_AMOUNT
  holds ceil(n/scale)-1; on RK3568 the limit is 16 bits, not 17).
- 07 (was 03, folding was-10): the probe-time 1 GHz clock kick is gone
  entirely; the compute clock rate is left to DT assigned-clocks and
  later devfreq, and the NPU works correctly at the assigned 200 MHz.
- 01-04: dt-bindings first, then dts; rockchip,pmu dropped (per Jonas
  Karlman); pd_npu in its own VD_NPU group with PCLK_NPU_PRE; CLK_NPU
  assigned 200 MHz; vdd_npu boot-on/min-825 mV disclosed +
  regulator-enable-ramp-delay; sram-supply and duplicate &power override
  removed (RK3568 has no NPU SRAM rail).
- 13 (was 14): per Simon Xue (via Chaoyi Chen), the RK3568 v2 IOMMU
  walkers are 32-bit for table fetches but PTEs can still carry a 40-bit
  PA, so only the page-table allocation is constrained: GFP_DMA32 with
  the 40-bit DMA mask kept.  Matched on the IOMMU node's own
  "rockchip,rk3568-iommu" compatible (covers RK3566 too).
- 07/10/12 carry Co-developed-by + Signed-off-by of Jiaxing Hu for the
  patches folded from his Armbian work (confirmed by him); 12 keeps
  him as author.
- 06 (was 02): probe bounds check uses rdev->max_cores; soc_data cached
  once in probe.

Verified on a Radxa ROCK 3B (RK3568, 8 GiB): conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match class 550, maxdiff=1, exact=99.2%, ~129 ms NPU
vs ~156 ms CPU, 0 BUS_ERROR/timeouts, and no WARN_ON on fd close.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
      accel: rocket: Return the error when a job of a submit fails

Midgy BALON (12):
      the remaining 12 patches (see shortlog below)

 .../bindings/npu/rockchip,rk3588-rknn-core.yaml    | 21 ++++++-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    | 18 +++++-
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      | 39 ++++++++++++
 drivers/accel/rocket/rocket_core.c                 | 16 ++++-
 drivers/accel/rocket/rocket_core.h                 | 22 +++++++
 drivers/accel/rocket/rocket_device.c               | 17 ++---
 drivers/accel/rocket/rocket_device.h               |  4 +-
 drivers/accel/rocket/rocket_drv.c                  | 28 ++++++++-
 drivers/accel/rocket/rocket_drv.h                  |  6 ++
 drivers/accel/rocket/rocket_gem.c                  | 23 +++++++
 drivers/accel/rocket/rocket_job.c                  | 72 +++++++++++++++++-----
 drivers/iommu/rockchip-iommu.c                     | 26 ++++++++
 12 files changed, 258 insertions(+), 34 deletions(-)
Midgy BALON (ceab4147f):
      iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Jiaxing Hu (dbb7275a7):
      accel: rocket: Return the error when a job of a submit fails
Midgy BALON (ed19f4456):
      accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Midgy BALON (ff68c16cc):
      accel: rocket: Count the RK3568 command stream in single entries
Midgy BALON (c1ed03bd8):
      accel: rocket: Keep the IOMMU domain attached across jobs
Midgy BALON (3287c91aa):
      accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Midgy BALON (097f1717d):
      accel: rocket: Add RK3568 SoC support
Midgy BALON (daacac5f6):
      accel: rocket: Derive DMA width and core count from match data
Midgy BALON (635fd3ada):
      accel: rocket: Introduce per-SoC rocket_soc_data
Midgy BALON (56a11a27f):
      arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Midgy BALON (90c7c7285):
      arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Midgy BALON (4b1d74b49):
      arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Midgy BALON (30ffe6f2d):
      dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568

