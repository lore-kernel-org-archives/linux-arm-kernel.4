Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AF3606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qSQO8U11;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnLB99oY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=f4Zsl4jj/xbtwe0kiLnIG0RSbJdHVzAo3VxQtguq0LA=; b=qSQO8U11CEV1vTl//OjUBKgIYE
	M7Icdla/Z/MYn8UunPvLl/ls/3qcojaHyCVkUJllNsiGs61hUSoUZPcRvrD3arbggBGHsfCHKh4fo
	5qXKWFv0HgOaLQ/CcEfuNypZf2Mwpil4Z4wpVrzwy4YI7Zppw9cSNE7yzGWsAXSAgbCBREWYAZJqW
	sg5E7nAJIbl7S/siTbvMdxbW6+11UBZYNWKuHEOeMh1O2imfM1zhJZGKf2JFvSAowdXCguizZK0wq
	Idq6g6Qr9kzG7qegnoljMF8V7HRbN57bmGU9BmwcMUJrfpXVFZCYRdjeo/H/X24BQEXNJ24oNXCjh
	mnKg5VOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhk-0000000DDOz-2ho2;
	Wed, 16 Dec 2026 09:53:48 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhi-0000000DDLw-1UGY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:47 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so15652025e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414824; x=1798019624; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f4Zsl4jj/xbtwe0kiLnIG0RSbJdHVzAo3VxQtguq0LA=;
        b=fnLB99oY08uJIsypMMuf9u61CWGqWGc/g1+6obiO9BS9jI4h0Jt6AV0Zs2DxmU4EqW
         dbAq86uAZiLAOJ/FdAkC874J3rR+yBkgEBhCj1nlDezMDrQqNSvpfaaPr+Ps9OlKsrKc
         kMKIDrzCjwR/3KWdkV5MXEmbV37DjQGVfVFRhU21/m/83sS9dx3iRb54w+5WvbUTqkNP
         RKYtAzvGgWmEwb8lhkHjOhiu28XYKjB94uCAXJd9QtO8bU1kDYSrdayJU0K5VEsb9bEt
         vPSdnw8kfo9VGMqASVBgFtQvUB1O2/kuFxTSlssOjmIDsRLA+rSIR8rVGJ9g3ubIbS8e
         a8SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414824; x=1798019624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f4Zsl4jj/xbtwe0kiLnIG0RSbJdHVzAo3VxQtguq0LA=;
        b=d9g81uOCRohbG/9/LF1qlG024iMPzpIe4HXqkW/+TfQRlxdATf7zwwKtX3/R7IQOyD
         CDBbidtSKPF8EmNPZU/+yIOKKMYm6wzd7OwRKew3NQ6mJaFy8pROLXan+7gg4M6Efilm
         8vX8CHABe6FRfHJbo7OaaOzjHUlKVLLrk7dSgxMa11Od6yTTmu8dZgzcPYi0pjG+gkR1
         JDgDC8ixWJvm6a9VLTFzBdEVZF+EY1OT3fRpeGmTb3s+dgbDs9/bq5R+J13wkCMDSVVf
         tSWwPpKwdHrvpoSYj3C4C9xVkVBrtXD5l0Xj6FbC16pewNSLD/W+FJNMNonndLMcbV30
         bl4g==
X-Forwarded-Encrypted: i=1; AL+hErE0rXyElLFAXFqz9v95PdA5E5wTK69GxygPtpt6UQ6ARdVFzEm6+YUzNXg5vaMEeKaF6vqvAWy+C+H5DzQ+0TFQ@lists.infradead.org
X-Gm-Message-State: AB4q+uFJlq2ctH0dgy4NfkDo+h4jumgE88aJI+z53jdwCaVbTEUmCA9i
	RsuZVea4s6uQRNyhrvVKQjrziaG6C6lzVlAu6q3AiHFiuhpELsk6KxPYoNN2iraA
X-Gm-Gg: AZFdTZcAyfnYXmFGVCJ2enkWRkSiccacUgrPHSL5T45DBrWoCJM8GQSU5B6aNXH8ssD
	x2KPqQJ/ml/cgBDHH+91AHBz3CQD2QOHqO3LW6duS2Wt9G5fGuZCEWhDmWM8Q+12UVggrvO0/AW
	BcnDB681QcoH+bxORTcXgWWW2tv8qCWgA0Avy+7MjXwPu4RKsqOqlAktFddPWBg0O90CZlPP6an
	oKJ2Mc9isFa2G1eDrNqOklxrCrnsjnsVVSS+Dg8uYv8ODceey17DowXlXj2tQ3v6NVKO83e71sw
	RRWLLhWJmewt7ZDN9fuBfkJpNevDXxj52+grhMCetSJB6lTHC3vHDYpCaZvyBsBfeV1TTH2hiya
	OG3hYNoTcKKBKO6KeI6ZCKFaCby65Ma5gWUBoHpOk3dZcopNaj+LkPvn/bK37XTE9uNosl1TPLv
	rQowZjkN9nk7l+2ZkLrkifig0IVU2X2OKt6X05wiXvpw5GsB0ifANFycKHS6hpKTQfywNIN5hR3
	G0VVVfmlG0WVG1ve7H8z9wlDDAmo1/ijg+bj36NSKTcR+XDsaDMNNTL33FGlfBehXKdoGuMXkuh
	MKDmtae2uBpFoM4auau3U/a6vuKdWjxWkBG7t+wH9eqcayeuAW2K2Pbg9qZaixDUvvKeKUQTATA
	zLtQmGlIqJrHj0eWcFTvX
X-Received: by 2002:a05:600c:470d:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bd936bde9bmr31410385e9.20.1797414824202;
        Wed, 16 Dec 2026 01:53:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:43 -0800 (PST)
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
Subject: [PATCH 00/13] RK3568 NPU support for the rocket accelerator (RFC v7)
Date: Wed, 16 Dec 2026 10:53:30 +0100
Message-Id: <20261216095343.2504526-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015346_702645_6B20DD19 
X-CRM114-Status: GOOD (  15.34  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RFC v7 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v6, same base (v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v6 (series-id 20261216081143.2332759-1-midgy971@gmail.com):

- 01: single if/then/else with "sram-supply: false" in the else branch
  instead of a second if + "not: required:".
- 03: regulator-enable-ramp-delay is an enable time in microseconds, not
  a slew rate like regulator-ramp-delay: set to 500 us (RK809 enable
  ramp) instead of copying the 6001 uV/us value, which added ~6 ms of
  synchronous latency on every PD_NPU power-on.  NPU phandle overrides
  moved into alphabetical order; trailing blank line at EOF removed.
- 08: rocket_core_reset() now runs with a runtime PM reference held, so
  autosuspend cannot gate the clocks while the reset lines are asserted,
  and rocket_ioctl_create_bo() fails with -EAGAIN while a reset is
  pending on any core, so a concurrent iommu_map_sgtable() cannot issue
  IOMMU MMIO while the AHB/AXI reset is asserted.
- 09: all detach sites go through the new rocket_core_detach_vm();
  rocket_core_fini() stops the scheduler first, then resumes the device
  (which also resumes the IOMMU through the device link), masks and
  synchronizes the IRQ and resets the core before detaching, so no DMA or
  IRQ can race the detach.  rocket_postclose() detaches the closing fd's
  VM from any core still holding it, so its page tables are not pinned
  until the next job on that core.  (The remaining sashiko notes on this
  patch -- the stall handshake now only happening on VM switch, and
  TLB zaps under IRQ-off on BO map/unmap -- are the inherent cost of
  keeping the domain attached and are left as-is.)
- 11: GFP_DMA32 requires CONFIG_ZONE_DMA32 (the page allocator BUG_ONs
  otherwise): fall back to GFP_DMA when only ZONE_DMA exists, and
  fail with -ENOMEM when the kernel has no low-memory zone at all.
- 12 (Jiaxing Hu's patch, kept as author with his Signed-off-by): map
  -EINTR/-ERESTARTSYS from drm_gem_lock_reservations() to -EAGAIN, so the
  DRM core does not restart the ioctl with unchanged parameters and
  replay the jobs already queued in the batch.
- 13: ops selection moved from a probe-time of_device_is_compatible()
  override to the match table: "rockchip,rk3576-iommu" and
  "rockchip,rk3588-iommu" are listed explicitly (plain v2 ops) ahead of
  "rockchip,rk3568-iommu" (GFP_DMA32 + 32-bit DMA mask), because the
  RK3576/RK3588 DT nodes list "rockchip,rk3568-iommu" as a fallback
  compatible and would otherwise have been downgraded too.  The RK3568
  DMA mask is 32 bits since the DTE address field is 32-bit; the PTEs
  themselves can still carry a 40-bit PA (rk_mk_pte_v2).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB), booted as extlinux l19 with this
series (branch v7) plus the Ethernet PHY LED dtb pick: conv2d-cal int8 maxdiff=1
(computes), MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2%,
122.5 ms NPU vs 156.6 ms CPU (single run incl. delegate setup; NPU clock is the
DT-assigned 200 MHz), 20x open/close of /dev/accel/accel0 after submits: 0
WARNING/BUG in dmesg, no BUS_ERROR, no job timeouts.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

*** BLURB HERE ***

