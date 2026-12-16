Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97552606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HkZMzaiR;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=FPVBFedk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=23AyRhRZ5OFqgUswsM7CZ+1cyqeGYqTvMCDMaRp2gCc=; b=HkZMzaiRmdps45NciCw/ux2QwH
	3dDwbdCsHBU1XG4qeKE1d1nmngK8fWUWWKxpx6x8Er5200QnmlDi1Mvrb5g3cZlACHMhuKyb0dkPI
	Avinvb3ZoKfRdZ4PC+B4/j1VDOW6WgcEfdsbnnyZrD5ERP5lZTA4eJRVszMmdmRJ4N7TGmEA3QdZo
	/9ZcX/nn5wAVClzld7IaKw2v8gLvEexY7JwAoL9jdhcOdcKDt11TI+xkxVwagcvQmQiVk21p/iA3T
	ey1Z256gnMsPz6Xch+eD1gKG6MMjduexPfGqGFpOs4d3BqaWKIzzliAKTh+jC2oIDT5CqHNbtkPk7
	oZF7sY0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoBz-0000000DjJW-1KxQ;
	Wed, 16 Dec 2026 12:33:11 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoBt-0000000DjI1-1KG8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 12:33:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797424476;
	bh=23AyRhRZ5OFqgUswsM7CZ+1cyqeGYqTvMCDMaRp2gCc=;
	h=From:To:Cc:Subject:Date:From;
	b=FPVBFedkZD7dmKsGTV7e/61rPP54R1WSlAOHhsQpYp4vV4ifzwKe/bfvwW4E8D/IO
	 UdURBK51pCWUAdRV8b2mdDQFWWfZOjXPxAcLNkKoh2DV+CXByT1qWXiqRPyc5+ls/q
	 Y5plclnOuf9Y9GQN+yfzOXc24OGEk+JEjM5Lxn4cA4WgjhuUrSLxZmvnzRK3B7cHlZ
	 80ARfS6zwppf4jbOxjx413bjXnmQyALbZJLbY7OdhU7I6fsd8N2o+rPNLhaj74+Ot3
	 4zJzgP2wnSG4F/v5VsNab5Bv41hrGYKxAE8oT9zSmejzBWdaBZehVhxImTLuH3YpNS
	 BiPsh8Idx1V9Q==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com,
	steven.price@arm.com,
	liviu.dudau@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	gary.yang@cixtech.com,
	fugang.duan@cixtech.com,
	daniel.almeida@collabora.com,
	aliceryhl@google.com,
	p.zabel@pengutronix.de,
	daniel@fooishbar.org
Cc: akash.goel@arm.com,
	karunika.choo@arm.com,
	lukas.zapolskas@arm.com,
	chris.diamand@arm.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com,
	cunyuan.liu@cixtech.com
Subject: [PATCH v5 0/5] Add initial Mali GPU support for CIX Sky1
Date: Wed, 16 Dec 2026 20:32:21 +0800
Message-ID: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_043306_954167_AAE92445 
X-CRM114-Status: GOOD (  13.01  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds initial support for the Mali GPU on CIX Sky1 and
enables it on the Radxa Orion O6 board.

The series is based on drm-misc-next (commit 215a33db8347).

The GPU requires an external reset before the driver accesses the
hardware. Add optional reset support to Panthor to perform this
reset after enabling clocks in panthor_device_resume().

This initial version keeps the PM firmware default clock settings and
disables devfreq via struct panthor_soc_data. It does not read firmware
OPPs or request a performance level. The clocks remain provided by
SCMI. On the tested board, the core clock is 1000 MHz. No devfreq
governor or GPU cooling device is registered in this configuration.

On Sky1, devices on the MMHUB bus (such as the display controller)
cannot access the system-level cache (SLC). Without special handling,
GPU display output is corrupted. Following Will Deacon's feedback on v4,
drop the io-pgtable-arm PBHA patch and instead disable system-level
cache allocation inside Panthor for Sky1:
  - Add sysc_alloc_disabled to struct panthor_soc_data and enable it
    for cix,sky1-mali.
  - Program all SYSC_ALLOC registers to NEVER_ALLOC before L2 power-on
    in panthor_gpu_l2_power_on(), keeping GPU L2 caching enabled while
    avoiding SLC allocation.

With the arm,sysc-alloc property removed from DT, the Sky1 binding
patch matches v2 again and Conor Dooley's Acked-by is restored.

The series contains five patches:
[1/5] drm/panthor: Add optional external reset support
[2/5] drm/panthor: Support disabling system cache allocation
[3/5] dt-bindings: gpu: Add CIX Sky1 Mali support
[4/5] drm/panthor: Add CIX Sky1 compatible
[5/5] arm64: dts: cix: Add GPU support for Sky1 Orion O6

Tested on Radxa Orion O6:
  - Driver probe and offscreen rendering with pixel readback
  - SYSC_ALLOC register readback (0x22222222 across SYSC_ALLOC0..7)
  - kmscube and glmark2 at 1080p (using local Komeda display support)
  - Runtime suspend and resume (including post-resume SYSC_ALLOC check)

Changes in v5:
  - Drop the io-pgtable-arm PBHA patch and PBHA PTE tagging following
    Will Deacon's feedback on v4.
  - Configure all SYSC_ALLOC registers to NEVER_ALLOC before L2
    power-on when sysc_alloc_disabled is set in struct panthor_soc_data
    (enabled for cix,sky1-mali).
  - Apply the optional external reset on every panthor_device_resume()
    instead of only during initial probe, so the GPU recovers cleanly
    across system suspend/resume.

Changes in v4:
  - Rebase onto drm-misc-next and use devfreq_disabled in
    panthor_soc_data instead of the v3 no-OPP fallback patch.
  - Drop the arm,sysc-alloc DT binding and SYSC_ALLOC policy register
    support.
  - Add PBHA support to io-pgtable-arm and bypass the SLC for imported
    dma-bufs on Sky1 via SYSC_PBHA_OVERRIDE3 and PBHA=15.
  - Restore the v2 Sky1 dt-bindings patch and Conor Dooley's Acked-by.

Changes in v3:
  - Split optional reset, no-OPP operation and system-cache support into
    separate patches, as suggested by Liviu Dudau.
  - Move system-cache policies to DT and use separate read/write values,
    as suggested by Liviu Dudau and Daniel Stone.
  - Drop Conor Dooley's Acked-by because the Sky1 binding added
    arm,sysc-alloc.

Changes in v2:
  - Use devm_reset_control_get_optional_exclusive() unconditionally,
    remove the redundant NULL check before reset_control_reset(), and
    drop needs_external_reset, as suggested by Philipp Zabel.
  - Add Conor Dooley's Acked-by to the then-unchanged binding patch.

Link to v4:
https://lore.kernel.org/all/20261208094420.1363742-1-cunyuan.liu@cixtech.com/
Link to v3:
https://lore.kernel.org/all/20261119123850.2994625-1-cunyuan.liu@cixtech.com/
Link to v2:
https://lore.kernel.org/all/20261109120902.125242-1-cunyuan.liu@cixtech.com/
Link to v1:
https://lore.kernel.org/all/20261106104735.1651267-1-cunyuan.liu@cixtech.com/


Best regards,
Cunyuan

Cunyuan Liu (5):
  drm/panthor: Add optional external reset support
  drm/panthor: Support disabling system cache allocation
  dt-bindings: gpu: Add CIX Sky1 Mali support
  drm/panthor: Add CIX Sky1 compatible
  arm64: dts: cix: Add GPU support for Sky1 Orion O6

 .../bindings/gpu/arm,mali-valhall-csf.yaml    | 51 +++++++++++++++++++
 arch/arm64/boot/dts/cix/sky1-orion-o6.dts     |  4 ++
 arch/arm64/boot/dts/cix/sky1.dtsi             | 16 ++++++
 drivers/gpu/drm/panthor/panthor_device.c      | 11 ++++
 drivers/gpu/drm/panthor/panthor_device.h      | 11 ++++
 drivers/gpu/drm/panthor/panthor_drv.c         |  6 +++
 drivers/gpu/drm/panthor/panthor_gpu.c         | 15 ++++++
 drivers/gpu/drm/panthor/panthor_gpu_regs.h    | 12 +++++
 drivers/gpu/drm/panthor/panthor_hw.h          | 31 +++++++++++
 9 files changed, 157 insertions(+)


base-commit: 215a33db83473a5e9826301b7648084d1568092d
-- 
2.53.0


