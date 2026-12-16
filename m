Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2421E606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a+Y1Q9CQ;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=OMR6Y3VV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wtRyFuAXUISHZ/djkCbkdGqLIFJUBzQ2AJ1VqhVWr/U=; b=a+Y1Q9CQKMjgcnmOOKy8TLdQug
	wCqkp4482kDykuAFGINElw8oCkKEg5j0zY3iVYbCKr13mUwhTIGkEuSgxCJkyd+nYw8Qh0ot4d5SS
	+PfVCUNG8WSAu2rEd6aV8L3FB/B06DZSnS1b510aARr2JKi7a+krpExPZhhEO0e8suKLzQTlR6nLN
	+l6RggHj9NO7+UMe0c6eAsdF0iYnGNIoPJ84WxSBRdEXCR9pWuNv4ccPHwsCSz9IQX5NXony1roT4
	UlW761BUHbajvwSpJmUzfxB6NFP5zxz4wXa+MbpOsCJ5+kMbrfcRGc8ekYoxNM5TGh/VkwD44L5CP
	zezqEf1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnNX-0000000DbFB-2Wcz;
	Wed, 16 Dec 2026 11:41:03 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnNV-0000000DbEV-3NBv;
	Wed, 16 Dec 2026 11:41:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=wtRyFuAXUISHZ/djkCbkdGqLIFJUBzQ2AJ1VqhVWr/U=; b=OMR6Y3VVE+3wuFycbrRJeDweXt
	Wmyo9Kpvums9kY2TQIFUSgm+6N5TAZHTI/VnNnJD/wFxLf7mriX+l8rsRzimHe8nWBciVmfXi/3NT
	yfA8PUBT1s21EbtDwclF6/IGQArhIoHEnGNVYr4BkddZPG7AX6SnpY5H4Kqls2dK3Kl3wZobDa9iA
	ZDPTMXXXRl61myu4XwAoFfbbwiIV9fMIYNY3/ke6bTLNeVEGN+GiN/TLcjKLQMatwA8ENakbGxWDr
	JRvPv2/EY7KMIXgm8GxoMJrJ7K8wA34fBbT4iYqjFxdOkzmYueTOgn1TeuJdx+XfzmKN595RhengX
	dR+x7bnQ==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Midgy BALON <midgy971@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Joerg Roedel <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: Re: [PATCH 00/13] RK3568 NPU support for the rocket accelerator (RFC v7)
Date: Wed, 16 Dec 2026 12:40:43 +0100
Message-ID: <agl_FpiYQ3OMdbkjMNVSjA@sntech.de>
In-Reply-To: <20261216095343.2504526-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_034101_860286_321C5AE1 
X-CRM114-Status: GOOD (  24.74  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Am Mittwoch, 16. Dezember 2026, 10:53:30 Mitteleurop=C3=A4ische Normalzeit =
schrieb Midgy BALON:
> RFC v7 of the RK3568 NPU support for the mainline rocket accelerator,
> addressing the sashiko review of v6, same base (v7.4-rc4).
>=20
> Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) =
so
> each maintainer can pick theirs; happy to split into separate series if
> preferred.
>
> Changes since v6 (series-id 20261216081143.2332759-1-midgy971@gmail.com):

this v7 has broken threading though. v6 had that still working.

Please also try to have the vX in the individual patch subject, i.e.

	"[PATCH v6 02/13] foo bar"

this helps identifying things even in the case threading has broken.


Heiko

> - 01: single if/then/else with "sram-supply: false" in the else branch
>   instead of a second if + "not: required:".
> - 03: regulator-enable-ramp-delay is an enable time in microseconds, not
>   a slew rate like regulator-ramp-delay: set to 500 us (RK809 enable
>   ramp) instead of copying the 6001 uV/us value, which added ~6 ms of
>   synchronous latency on every PD_NPU power-on.  NPU phandle overrides
>   moved into alphabetical order; trailing blank line at EOF removed.
> - 08: rocket_core_reset() now runs with a runtime PM reference held, so
>   autosuspend cannot gate the clocks while the reset lines are asserted,
>   and rocket_ioctl_create_bo() fails with -EAGAIN while a reset is
>   pending on any core, so a concurrent iommu_map_sgtable() cannot issue
>   IOMMU MMIO while the AHB/AXI reset is asserted.
> - 09: all detach sites go through the new rocket_core_detach_vm();
>   rocket_core_fini() stops the scheduler first, then resumes the device
>   (which also resumes the IOMMU through the device link), masks and
>   synchronizes the IRQ and resets the core before detaching, so no DMA or
>   IRQ can race the detach.  rocket_postclose() detaches the closing fd's
>   VM from any core still holding it, so its page tables are not pinned
>   until the next job on that core.  (The remaining sashiko notes on this
>   patch -- the stall handshake now only happening on VM switch, and
>   TLB zaps under IRQ-off on BO map/unmap -- are the inherent cost of
>   keeping the domain attached and are left as-is.)
> - 11: GFP_DMA32 requires CONFIG_ZONE_DMA32 (the page allocator BUG_ONs
>   otherwise): fall back to GFP_DMA when only ZONE_DMA exists, and
>   fail with -ENOMEM when the kernel has no low-memory zone at all.
> - 12 (Jiaxing Hu's patch, kept as author with his Signed-off-by): map
>   -EINTR/-ERESTARTSYS from drm_gem_lock_reservations() to -EAGAIN, so the
>   DRM core does not restart the ioctl with unchanged parameters and
>   replay the jobs already queued in the batch.
> - 13: ops selection moved from a probe-time of_device_is_compatible()
>   override to the match table: "rockchip,rk3576-iommu" and
>   "rockchip,rk3588-iommu" are listed explicitly (plain v2 ops) ahead of
>   "rockchip,rk3568-iommu" (GFP_DMA32 + 32-bit DMA mask), because the
>   RK3576/RK3588 DT nodes list "rockchip,rk3568-iommu" as a fallback
>   compatible and would otherwise have been downgraded too.  The RK3568
>   DMA mask is 32 bits since the DTE address field is 32-bit; the PTEs
>   themselves can still carry a 40-bit PA (rk_mk_pte_v2).
>=20
> Verified on a Radxa ROCK 3B (RK3568, 8 GiB), booted as extlinux l19 with =
this
> series (branch v7) plus the Ethernet PHY LED dtb pick: conv2d-cal int8 ma=
xdiff=3D1
> (computes), MobileNetV1 int8 top1 match (class 550), maxdiff=3D1, exact=
=3D99.2%,
> 122.5 ms NPU vs 156.6 ms CPU (single run incl. delegate setup; NPU clock =
is the
> DT-assigned 200 MHz), 20x open/close of /dev/accel/accel0 after submits: 0
> WARNING/BUG in dmesg, no BUS_ERROR, no job timeouts.
>=20
> Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
> reviewed, modified and verified by the author on a ROCK 3B board; the
> submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
> changes are Jiaxing Hu's own work (Armbian build PR #11860).
>=20
> *** BLURB HERE ***
>=20





