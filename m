Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB76D606A6AA
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rc3VCeaZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDjxzXyv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ua7kzoqgHJzwQ/fo69dj/u796elWEWL9a/50qUDgUes=; b=rc3VCeaZ86IWBF
	iRp9Sdzptim4A4BapsoLf3KaVL26V9jVhS+gP+S7349BsOd3ldTiFIlWnMOyX8uZHjeXTJcILbr/C
	abgGJHxFUMapruSGDjJoz8bknSbvgg1NG/sMQmSYNOdwfjHypVMOWm1cCIS5axQeP7BD5X6UxqgTc
	It/wj/9SpCANQDo9pXbHu1iUsD4aXXu3ZIPTaoG+wnxDudGEUh0bP3GMKoDB1/rinXI4PwzUSaECT
	gBc8P3iQe1rwjQLTLAZDce890g2b08283o0P6Y7xKcK1mOea5eJI69l0TGRpG6AjHdEYY5EQCRp/H
	Dyhb98dg7HIQpSTdfzTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5b-00000006sOX-0oHp;
	Sun, 20 Dec 2026 23:13:15 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5X-00000006sLd-3olN
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:13 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so781096f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 15:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808390; x=1798413190; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ua7kzoqgHJzwQ/fo69dj/u796elWEWL9a/50qUDgUes=;
        b=IDjxzXyvW5Mibw4ygCl/0+VcKGlMMYytSsWGladhNy+CRoYpVfhGoKXhMWjAbrU7YL
         fJmssky08/coHKjh6Lf0H99zIEUfPnbuPSXxMIJJyrUnCztGL5XABK0ujXIN5OwFg15G
         x+aaiPqlwLAUO3L3faVeKRkXRwMQdhv9w/Mukz52Y+WjBk/Dsu2yKuMMb561qPQ7yil9
         Nx+qizvDUup7mjrg+VgWmmSdpA7rNcBhrVo0iWPzuKYtbu1+OMBcVKBPYd7VLsFoEtk2
         XIJqRTY2YwE0i0aoQGK6onPZ7RfU8wTfPIEHKsQ93i1cI33vJ9N9dXn+aNuWlqHHuWl7
         dAqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808390; x=1798413190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ua7kzoqgHJzwQ/fo69dj/u796elWEWL9a/50qUDgUes=;
        b=FY4ZJxgavLM92NqDUIXdrCJ0xpKMscWNjnCuytgtP9hiUq5eeukON2bTv0i6+Ek3Uf
         6AgArSYGD+1/uB1gtJI8tcriDYKyiyLOxU+V2p3Nzh+acQcqPkXo3Qwfwzt/e+QHBFos
         N6VRrwvzWG2xHMKAOhSdQWcLKfYsi0HpTR38qqbk5G4XdmDvipt84tuxKmK+edQNJT3k
         yfmwd2gCs5mvyZzaB+GpU9rrqASyB3/saeOtj0BSCCyXq10mHbC3VfExwtmb17epKnI0
         Ty3R9wFJ1GIWHAfKUkSgAvcRaSVMIWQrLOrBkRJY0Ip+XOzY0JMdc99Fdqmvvmo3ZhPZ
         89aw==
X-Forwarded-Encrypted: i=1; AL+hErEgPQFMI9RUW9SDAUXIMhxX87TdthCdvdEMrw4ykgQovbZzUcgwttCIf3AzirqKRf1W4u6Fa0tjCUa+pgwMaON6@lists.infradead.org
X-Gm-Message-State: AB4q+uFHondkR75DeRp4GPSZDSujiJ06Ns6IJ2VAXjLvEuttQOQjMwEe
	tGe2fNQr/IxvC2MtbSS6gXNkUEm3amXjBvNSHpWAEAJ5mhAFeYZmvIp7
X-Gm-Gg: AZFdTZef/evI7YiXcIgIayJ4idXnxpn1p1jxmfWvbZ1IBp4RZCcTzgqFQ1+bQfYXcaf
	sL7BvTMmcfaLzMDmIE6oXizh2aGc1oSJ/AU3vwgvGLUTmJtDk/bzIq+30kzTue9os/1P02O6sXh
	2P9i7McSm4wC1h9mIqp1bJZwF9e8HaeeR9uT028XYIg7hCc6dIolGkgjXFStsXahb6oTjhXnMWe
	yjJV00o2f54ldwrdOXjPwkfAhC/UmYSuQqMhY7IGs83JbhLcudYgufmTdSmF15+8ISbE7LyzHS1
	4ejS3laGk4JFs05PCW8ZYvLa5EhQLMHPF4sPQkhC6Ha2OqFH3MBf6q3dhzaLGDvfCXflEVEXaBi
	yFqh4mL23TiC/isEuOVQvktYOjTXHP/6ybiPeha7zVCdimnN4Mjanw7QgUhDdU9Cm9KFIvcuGkT
	kyM4Bidxzf+L9nBwnjLuinpeDP6zAtoNEnRCCR7lnYXBlVY5OEtQms3AS4ByhVFZSNMgMMHfXAn
	i5D3tTt/HQtGgs4j8D8qCles2IZ+ScKfvyjKQodyEmUJTVmTqb2MGUpVrbFRedKp513rfwtIFV+
	Xh1RbsLraOSj5dLKyp/hVmDXvibv6ILpjVBt/iiEc6FafH1qNEuSkCMO03wxL2OpVzW3FwYt+ny
	u83ormyfVNaN9xd3DRIaPt3Lm
X-Received: by 2002:a05:6000:2084:b0:4ef:bc7e:8539 with SMTP id ffacd0b85a97d-4efbc7e8a45mr3495446f8f.30.1797808389404;
        Sun, 20 Dec 2026 15:13:09 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:08 -0800 (PST)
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
Subject: [PATCH v9 00/13] RK3568 NPU support for the rocket accelerator
Date: Mon, 21 Dec 2026 00:12:55 +0100
Message-Id: <20261220231308.40951-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151311_998888_1E16E362 
X-CRM114-Status: GOOD (  17.34  )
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

v9 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v8, Jiaxing Hu's Signed-off-by concern
on 12/13, and the human review of v8 (Jonas Karlman / Chaoyi Chen on the
IOMMU compatible, Nicolas Dufresne on versioning). Same base (v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v8 (series-id 20261217001735.3242899-1-midgy971@gmail.com):

- 02: the NPU and its IOMMU nodes moved from rk356x-base.dtsi to
  rk3568.dtsi -- the other SoCs sharing that base (RK3562/RK3566/RK3566t)
  have no NPU and would otherwise inherit the (disabled) nodes.
- 04: the NPU MMU gets a new compatible, rockchip,rk3568-npu-iommu (also
  added to the rockchip,iommu binding).  Per Jonas Karlman and Chaoyi
  Chen (Rockchip), only the NPU/ISP MMUs (v1.0 revision) have the 32-bit
  DTE/PT fetch limit; the v2 MMUs behind rockchip,rk3568-iommu (VOP, VPU,
  ...) support 40-bit DTE/PT and work above 4 GiB (Fluster-verified on an
  8 GiB RK3568), so rockchip,rk3568-iommu stays as-is.
- 08: the core reset and IOMMU detach in rocket_reset() are now taken
  under the device reset_lock in this patch; create_bo checks
  reset.pending before allocating the shmem pages (fail fast with
  -EAGAIN) and again under the lock together with the map, loops over
  max_cores, and the unmap error path also holds the reset_lock; the
  device mutexes are drmm_mutex_init()'d so they live as long as the
  DRM device (open fds / GEM BOs outlive the platform devres group).
- 09: rocket_postclose() no longer uses continue inside a scoped_guard
  (it bound to the guard's own loop and fell through to a mid-DMA
  detach); the loop now holds the reset_lock, iterates over max_cores,
  and skips in-flight cores via a flag.  rocket_core_detach_vm() waits
  for any in-progress runtime resume of the core (rk_iommu_resume() ->
  rk_iommu_enable() dereferences the attached domain through the device
  link) with pm_runtime_get_sync() before detaching, so the domain
  cannot be freed under the IOMMU.  rocket_core_fini() masks and clears
  the NPU interrupts under job_lock before synchronize_irq(), checks the
  pm_runtime_resume_and_get() result, and only then puts the reference
  synchronously.
- 11: the create_bo error paths use drm_gem_object_put() instead of
  drm_gem_shmem_object_free() (the latter bypasses the refcount while the
  vma_node is already published, so a racing mmap could hold a kref on
  freed memory); the below-4-GiB constraint is only applied when RAM can
  actually exceed 4 GiB (totalram_pages()), so <=4 GiB systems without
  DMA zones no longer get an unconditional -ENOMEM; num_cores is
  published only after the core (and its locks) is initialized.
- 12: reverted to Jiaxing Hu's original patch (no -ERESTARTSYS ->
  -EAGAIN remap; that remap was dead code since drm_gem_lock_reservations()
  returns -EINTR, and it did not fix the partial-batch replay anyway).
  The commit message now correctly notes the -ERESTARTSYS replay risk;
  a two-phase submit (panthor-style) is left as a follow-up.  Authorship
  restored to Jiaxing Hu, his Signed-off-by kept.
- 13: the constrained ops (GFP_DMA32 page tables + 32-bit DMA mask) now
  match the new rockchip,rk3568-npu-iommu compatible only;
  rockchip,rk3568-iommu / rk3576-iommu / rk3588-iommu stay on the plain
  v2 ops.  The ops table is static const.

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this series (branch v9):

- stock 200 MHz / 825 mV: conv2d-cal int8 maxdiff=1 (computes),
  MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2%;
  20x open/close of /dev/accel/accel0 after submits: 0 WARNING/BUG.
- local 900 MHz / 1.0 V DT (overclock is downstream-only, NOT part of
  this series): identical correctness, pure inference 5.6 ms (3.1x),
  0 WARNING/BUG, ~46 C.
- No BUS_ERROR, no job timeouts in either configuration.

Weihong Guan tested the driver patches (05-12) on an RK3588 (YourLand
CodeBook): patch 09 saves ~25 us/job of submit-to-done overhead
(0.82 -> 0.09 ms; MobileNetV1 13.5 -> 12.7 ms, SSDLite 40.8 -> 37.6 ms),
same correctness, clean open/close; Tested-by on 09.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (12):
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
  arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
  arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
  arm64: dts: rockchip: rk356x: Use the NPU-specific IOMMU compatible
    for the NPU MMU
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB

 .../bindings/iommu/rockchip,iommu.yaml        |  3 +
 .../npu/rockchip,rk3588-rknn-core.yaml        | 15 +++-
 .../boot/dts/rockchip/rk3568-rock-3b.dts      | 16 +++-
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 31 +++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 10 +++
 drivers/accel/rocket/rocket_core.c            | 68 +++++++++++++-
 drivers/accel/rocket/rocket_core.h            | 26 ++++++
 drivers/accel/rocket/rocket_device.c          | 29 +++---
 drivers/accel/rocket/rocket_device.h          |  5 +-
 drivers/accel/rocket/rocket_drv.c             | 73 +++++++++++++--
 drivers/accel/rocket/rocket_drv.h             |  6 ++
 drivers/accel/rocket/rocket_gem.c             | 88 +++++++++++++++++--
 drivers/accel/rocket/rocket_job.c             | 80 +++++++++++++----
 drivers/iommu/rockchip-iommu.c                | 34 +++++++
 14 files changed, 434 insertions(+), 50 deletions(-)

-- 
2.39.5


