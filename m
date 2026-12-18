Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C9D606A680
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 12:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hSxrD9+V;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XEDjKSrj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KN2DMbCYnYrs6ClC/K+2k/AqFN65/qiL6E9tyYPaADg=; b=hSxrD9+VDpKZmWgkDDtJJvGW32
	WqwX2SAv19VjRvZ4l+WA/3hMPyiSUdp6+TADKJwWCAQSNwC3b3ft4npJSq5lzYLzKqXoOUQ2S3LMQ
	rgfbJqV/si8woHPwlkszbjEpLSVdT+6q6jZP+RBULOQ7hM1DTklff8i+XPX9da9sHVbZmmoNfuWTI
	xl9JyN/jySAe31ZeLLdliVqX1HsNLNuufy/IH+yp7c0G8t2AeRpwe9xJs/JeWYhzCXWw7kICgz6M7
	bDHlXp1YMxe+WOzf2OZP4a/GmiYEwNoReLTJxOy/DcEAKbuQ0LXjUmwU3c0ba7JMs0955iSbeA39g
	FwozzK/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXTj-00000002Srl-2YGM;
	Fri, 18 Dec 2026 12:54:31 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXTZ-00000002SqT-2aRM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 12:54:30 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 472861A00
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 04:54:17 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B53F63F86F
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 04:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797598460; bh=hn1AQ7UlBozQ3gdo4vLHreat7Me/V84HsWjzD/xPn+4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=XEDjKSrjIzP0Y5dsjM6hmkMU7LjRitnWdG0pN27ty4s7FOeKF1ila4tnLZl6NiXEG
	 9+KVHyZG90CqglI2G4fWBmJ+IQbnrdwzURQiS0xo1R7uuFUPlqYT4Eh5A/up05HE5x
	 Tt2da6mKrJj920oc8GXRkFJrZqIHiDZtkJkG9DbQ=
Date: Fri, 18 Dec 2026 12:53:59 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Cunyuan Liu <cunyuan.liu@cixtech.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
	fugang.duan@cixtech.com, daniel.almeida@collabora.com,
	aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org,
	akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v6 0/5] Add initial Mali GPU support for CIX Sky1
Message-ID: <ayUs546xRPkxUBbM@e142607>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_045424_868797_74546815 
X-CRM114-Status: GOOD (  29.75  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:32:40PM +0800, Cunyuan Liu wrote:
> This series adds initial support for the Mali GPU on CIX Sky1 and
> enables it on the Radxa Orion O6 board.
> 
> The series is based on drm-misc-next (commit 215a33db8347).
> 
> The GPU requires an external reset before the driver accesses the
> hardware. Add optional reset support to Panthor to perform this
> reset after enabling clocks in panthor_device_resume().
> 
> This initial version keeps the PM firmware default clock settings and
> disables devfreq via struct panthor_soc_data. It does not read firmware
> OPPs or request a performance level. The clocks remain provided by
> SCMI. On the tested board, the core clock is 1000 MHz. No devfreq
> governor or GPU cooling device is registered in this configuration.
> 
> On Sky1, devices on the MMHUB bus (such as the display controller)
> cannot access the system-level cache (SLC). Without special handling,
> GPU display output is corrupted. Following Will Deacon's feedback on v4,
> drop the io-pgtable-arm PBHA patch and instead disable system-level
> cache allocation inside Panthor for Sky1:
>   - Add sysc_never_alloc to struct panthor_soc_data and enable it
>     for cix,sky1-mali.
>   - Program all SYSC_ALLOC registers to NEVER_ALLOC before L2 power-on
>     in panthor_gpu_l2_power_on(), keeping GPU L2 caching enabled while
>     avoiding SLC allocation.
> 
> With the arm,sysc-alloc property removed from DT, the Sky1 binding
> patch matches v2 again and Conor Dooley's Acked-by is restored.
> 
> The series contains five patches:
> [1/5] drm/panthor: Add optional external reset support
> [2/5] drm/panthor: Support disabling system cache allocation
> [3/5] dt-bindings: gpu: Add CIX Sky1 Mali support
> [4/5] drm/panthor: Add CIX Sky1 compatible
> [5/5] arm64: dts: cix: Add GPU support for Sky1 Orion O6

Pushed the whole series to drm-misc-next.

Best regards,
Liviu

> 
> Tested on Radxa Orion O6:
>   - Driver probe and offscreen rendering with pixel readback
>   - SYSC_ALLOC register readback (0x22222222 across SYSC_ALLOC0..7)
>   - kmscube and glmark2 at 1080p (using local Komeda display support)
>   - Runtime suspend and resume (including post-resume SYSC_ALLOC check)
> 
> Changes in v6:
>   - Address Liviu Dudau's review comments on patch 2/5:
>     - Rename sysc_alloc_disabled to sysc_never_alloc and sync patch 4/5.
>     - Move GPU_SYSC_ALLOC_COUNT before GPU_SYSC_ALLOC(n) and drop extra
>       spacing after #define.
>     - Drop drm_err_once() and <drm/drm_print.h> from panthor_hw.h.
>   - Collect Reviewed-by tags from Liviu Dudau on patches 1, 2 and 4.
> 
> Changes in v5:
>   - Drop the io-pgtable-arm PBHA patch and PBHA PTE tagging following
>     Will Deacon's feedback on v4.
>   - Configure all SYSC_ALLOC registers to NEVER_ALLOC before L2
>     power-on when sysc_alloc_disabled is set in struct panthor_soc_data
>     (enabled for cix,sky1-mali).
>   - Apply the optional external reset on every panthor_device_resume()
>     instead of only during initial probe, so the GPU recovers cleanly
>     across system suspend/resume.
> 
> Changes in v4:
>   - Rebase onto drm-misc-next and use devfreq_disabled in
>     panthor_soc_data instead of the v3 no-OPP fallback patch.
>   - Drop the arm,sysc-alloc DT binding and SYSC_ALLOC policy register
>     support.
>   - Add PBHA support to io-pgtable-arm and bypass the SLC for imported
>     dma-bufs on Sky1 via SYSC_PBHA_OVERRIDE3 and PBHA=15.
>   - Restore the v2 Sky1 dt-bindings patch and Conor Dooley's Acked-by.
> 
> Changes in v3:
>   - Split optional reset, no-OPP operation and system-cache support into
>     separate patches, as suggested by Liviu Dudau.
>   - Move system-cache policies to DT and use separate read/write values,
>     as suggested by Liviu Dudau and Daniel Stone.
>   - Drop Conor Dooley's Acked-by because the Sky1 binding added
>     arm,sysc-alloc.
> 
> Changes in v2:
>   - Use devm_reset_control_get_optional_exclusive() unconditionally,
>     remove the redundant NULL check before reset_control_reset(), and
>     drop needs_external_reset, as suggested by Philipp Zabel.
>   - Add Conor Dooley's Acked-by to the then-unchanged binding patch.
> 
> Link to v5:
> https://lore.kernel.org/all/20261216123226.1848422-1-cunyuan.liu@cixtech.com/
> Link to v4:
> https://lore.kernel.org/all/20261208094420.1363742-1-cunyuan.liu@cixtech.com/
> Link to v3:
> https://lore.kernel.org/all/20261119123850.2994625-1-cunyuan.liu@cixtech.com/
> Link to v2:
> https://lore.kernel.org/all/20261109120902.125242-1-cunyuan.liu@cixtech.com/
> Link to v1:
> https://lore.kernel.org/all/20261106104735.1651267-1-cunyuan.liu@cixtech.com/
> 
> 
> Best regards,
> Cunyuan
> 
> Cunyuan Liu (5):
>   drm/panthor: Add optional external reset support
>   drm/panthor: Support disabling system cache allocation
>   dt-bindings: gpu: Add CIX Sky1 Mali support
>   drm/panthor: Add CIX Sky1 compatible
>   arm64: dts: cix: Add GPU support for Sky1 Orion O6
> 
>  .../bindings/gpu/arm,mali-valhall-csf.yaml    | 51 +++++++++++++++++++
>  arch/arm64/boot/dts/cix/sky1-orion-o6.dts     |  4 ++
>  arch/arm64/boot/dts/cix/sky1.dtsi             | 16 ++++++
>  drivers/gpu/drm/panthor/panthor_device.c      | 11 ++++
>  drivers/gpu/drm/panthor/panthor_device.h      | 11 ++++
>  drivers/gpu/drm/panthor/panthor_drv.c         |  6 +++
>  drivers/gpu/drm/panthor/panthor_gpu.c         | 15 ++++++
>  drivers/gpu/drm/panthor/panthor_gpu_regs.h    | 12 +++++
>  drivers/gpu/drm/panthor/panthor_hw.h          | 23 +++++++++
>  9 files changed, 149 insertions(+)
> 
> 
> base-commit: 215a33db83473a5e9826301b7648084d1568092d
> -- 
> 2.53.0
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯

