Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A248606A339
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MsIOsFn9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=AIxVpElI;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=iBUjs4g+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=c361/oLMwHOwpanxvd5n/2YdXMM1RwzY+dEs/dExQ6w=; b=MsIOsFn9HwwhfFpzAav70b4X9Q
	YTAzDcdY5JFWfdeqFVv78nMnB8BDhhqahZ+BCACCaEkcDMuv8k9rNA5a2JQC3BBYiSGN+xBCjO93A
	WhdVI1tvWlKxCHqGrN5QKLhoh3p/Eq4yYVWMWon6cFuD/b8+Y1gAX1ya7A5UmDGpjWEw38RDDRdqx
	t936g7TCgjsza/XamlN8BJX7GmlDdSz3iP6oIzJ70z8Gby4iqnVwtCj+zBIPhp1WyytL34YbJ9oRu
	hCGIPsAk6vxCelzGT0Lf4PLjPMvL5HI+0HP28jP/8h8zNeXcjS+5ir4GsA3Mx3KiuzTDSUW9AVICM
	rk+hzR+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarlB-00000008eaU-1quG;
	Tue, 08 Dec 2026 09:45:21 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarl9-00000008eZV-2VsS
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 08 Dec 2026 09:45:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=c361/oLMwHOwpanxvd5n/2YdXMM1RwzY+dEs/dExQ6w=; b=AIxVpElIcqDwbHz5rdnOQfuTto
	uXy8ohpHiQbYtaY6Gi7b97aX5wJY0X28xmYdKAvVh4dX+Z6DtMvH41wZVzEwzm9G6RdEPiDksp/lo
	voSAKOWyPcjt45ks+2qkEv/oPIgXGCXlwX6emeuzNzZyLv+WLC65J838KETy350vg0YT2YKWwpHpE
	LNjRvNd0qNqTSMGcB61Yiu7h5gQnnRVx+H8RqBoUmwMwinXsgnQHB/lI9s0Yw52JdSX/KwXsJq9wZ
	PMsJ3oMsrocapl8EBG4maDmugvClWILL2IswN6/9I0cX9IPBP+yUuaLuor729lDle9ATeQfVlqIT8
	u3w5nojw==;
Received: from smtp.cixtech.com ([140.207.15.114])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarl5-00000008HM0-01Xz
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:45:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796723181;
	bh=c361/oLMwHOwpanxvd5n/2YdXMM1RwzY+dEs/dExQ6w=;
	h=From:To:Cc:Subject:Date:From;
	b=iBUjs4g+uRoAnmNqC5znAUDhm9xkVzMbNbxpe1EiRSKHidWaIzdOaOgZyBvaano2+
	 8tlWrJ9lXkKsA4lH9ZEImaE85ymXTRU5triJCVtJxlvrGOMHdMWWr6CYnpuBSdF8+P
	 0UoCWBfY8zFwJcdAzmstbCRX9ezsiLIDo15Edv/9mQvDyb8vVpk45IQvMqWxEwEnYm
	 rBQOirnKLZEuEsuN+ALREvalTxVkPoHaFIbIU5tw7wMMQy2Vy3/xdoovmztavw1cVQ
	 KrAjNOOUIbRP2bOkhHhSCEZUmzEJz5Hnrpisf2fUevEDWDmcYjdtQmRXXrCqA1fMoF
	 OXWoZ1Ri7JL5w==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com,
	steven.price@arm.com,
	liviu.dudau@arm.com,
	will@kernel.org,
	robin.murphy@arm.com,
	joro@8bytes.org,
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
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com,
	cunyuan.liu@cixtech.com
Subject: [PATCH v4 0/6] Add initial Mali GPU support for CIX Sky1
Date: Tue,  8 Dec 2026 17:44:14 +0800
Message-ID: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094515_503363_F53D5B4D 
X-CRM114-Status: GOOD (  13.93  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds initial support for the Mali GPU on CIX Sky1 and
enables it on the Radxa Orion O6 board.

The series is based on drm-misc-next (commit 215a33db8347).

The GPU requires an external reset before the driver first accesses
the hardware. Add optional reset support to Panthor to perform this
reset during initialization.

This initial version keeps the PM firmware default clock settings and
disables devfreq via struct panthor_soc_data. It does not read firmware
OPPs or request a performance level. The clocks remain provided by
SCMI. On the tested board, the core clock is 1000 MHz. No devfreq
governor or GPU cooling device is registered in this configuration.

On Sky1, devices on the MMHUB bus (such as the display controller)
cannot access the system-level cache (SLC). Without special handling,
GPU display output is corrupted. Following review feedback on v3, drop
the DT-based SYSC_ALLOC configuration and use Page-Based Hardware
Attributes (PBHA) instead:
  - Extend ARM_64_LPAE_S1 in io-pgtable-arm to support 4-bit PBHA in
    PTE bits [62:59].
  - When imported_bo_no_sysc is set in struct panthor_soc_data,
    configure SYSC_PBHA_OVERRIDE3 before L2 power-on so PBHA=15 uses
    the NEVER_ALLOC policy.
  - On user VMs (excluding the firmware MCU VM), set PBHA=15 only for
    imported dma-bufs (drm_gem_is_imported()), so they bypass the SLC
    while keeping GPU L2 caching. Normal GPU buffers keep PBHA=0 and
    continue to use the SLC as usual.

With the arm,sysc-alloc property removed from DT, the Sky1 binding
patch matches v2 again and Conor Dooley's Acked-by is restored.

The series contains six patches:
[1/6] iommu/io-pgtable-arm: Support PBHA bits for AArch64 stage-1 PTEs
[2/6] drm/panthor: Add optional external reset support
[3/6] drm/panthor: Support disabling system cache for imported BOs
[4/6] dt-bindings: gpu: Add CIX Sky1 Mali support
[5/6] drm/panthor: Add CIX Sky1 compatible
[6/6] arm64: dts: cix: Add GPU support for Sky1 Orion O6

Tested on Radxa Orion O6:
  - Driver probe and offscreen rendering with pixel readback
  - SYSC_PBHA_OVERRIDE3 register readback and PTE PBHA check
  - kmscube and glmark2 at 1080p (using local Komeda display support)
  - Runtime suspend and resume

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

Link to v3:
https://lore.kernel.org/all/20261119123850.2994625-1-cunyuan.liu@cixtech.com/
Link to v2:
https://lore.kernel.org/all/20261109120902.125242-1-cunyuan.liu@cixtech.com/
Link to v1:
https://lore.kernel.org/all/20261106104735.1651267-1-cunyuan.liu@cixtech.com/


Best regards,
Cunyuan

Cunyuan Liu (6):
  iommu/io-pgtable-arm: Support PBHA bits for AArch64 stage-1 PTEs
  drm/panthor: Add optional external reset support
  drm/panthor: Support disabling system cache for imported BOs
  dt-bindings: gpu: Add CIX Sky1 Mali support
  drm/panthor: Add CIX Sky1 compatible
  arm64: dts: cix: Add GPU support for Sky1 Orion O6

 .../bindings/gpu/arm,mali-valhall-csf.yaml    | 51 +++++++++++++++++++
 arch/arm64/boot/dts/cix/sky1-orion-o6.dts     |  4 ++
 arch/arm64/boot/dts/cix/sky1.dtsi             | 16 ++++++
 drivers/gpu/drm/panthor/panthor_device.c      | 13 +++++
 drivers/gpu/drm/panthor/panthor_device.h      | 11 ++++
 drivers/gpu/drm/panthor/panthor_drv.c         |  6 +++
 drivers/gpu/drm/panthor/panthor_gpu.c         | 17 +++++++
 drivers/gpu/drm/panthor/panthor_gpu_regs.h    | 14 +++++
 drivers/gpu/drm/panthor/panthor_hw.h          | 33 ++++++++++++
 drivers/gpu/drm/panthor/panthor_mmu.c         |  7 +++
 drivers/iommu/io-pgtable-arm.c                | 21 +++++++-
 include/linux/io-pgtable.h                    | 13 +++++
 12 files changed, 205 insertions(+), 1 deletion(-)


base-commit: 215a33db83473a5e9826301b7648084d1568092d
-- 
2.53.0


