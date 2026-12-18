Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFF6606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 07:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LG4gvvlG;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=YgCUPt6j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DDWqfp2X/NWl+NqwTPbjAREflDoWVkdiRhGAFzOTcpE=; b=LG4gvvlGL1aplK
	/epLDhSzkXjNBRpW2PdcGAQ9Mxt/xAzm8F9sY6Xqhtl+lN7y7FjESYqbWjVutGku9DNE8SxlZUZPo
	4v/1AyYj4+u9IV94vyiqD4jFiaiplI+jNuag/a/svhyXxjPho9bt10su6z7FTp95r1pD4wNugAlez
	mlTalcKBVkwYaSyavyzhxXFjc2z5OZHK4h2GBSS7svZF3WRhQAV9hfoV/Hiqf83L3GY2v+p4wNkLM
	n0CHXMGXe3EB4Nm5A6/O/tdqGQdoCX3/92v0CiGWD9pwFiwUXfFOJu8ImqHVLaM0x7MSVP4LLLbny
	IXMly/AWnaSoGNtpQt/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSlf-00000001VOr-3Gr2;
	Fri, 18 Dec 2026 07:52:43 +0000
Received: from mail-4322.protonmail.ch ([185.70.43.22])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSlS-00000001VLq-1kXg
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 07:52:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797580347; x=1797839547;
	bh=DDWqfp2X/NWl+NqwTPbjAREflDoWVkdiRhGAFzOTcpE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=YgCUPt6jF2LZRinPY7mfAaygu491wHzuVRUJIEdXB+PF8mCHyd6Xkv/VzVwsXUbE3
	 LVuw/kOOB0cGHFdE2j633QUEMpDhbAk5s2grqWPnRERiQX2jwYxFEwjbmaYrq/JCdh
	 x94KyhStatKA3JRSelxUVDS6lwg56LUcWtnktV3LddoFNii2EP9ZnrW/fcvTgbixX3
	 +UZbDJKdohwoHNVhxnLyWpKTOu8SuVnEayqWA20KF+GWYhjDnkh/EzOo5LclyZKfYD
	 zHG/9rDEVLS2SHab6valprJY2YK6RY7tuTDhN9nxg3J18HatjmajNe4h1XaDaEhZ24
	 JZ0DmvPRc0KdQ==
Date: Fri, 18 Dec 2026 07:52:21 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 0/6] arm64: dts: mediatek: add MT6835 and Motorola Moto Pad 2026 (sycamore)
Message-ID: <uVxkJ1daXO59Ijfx6RkVn1sB0MmJF5gIKpwDC-XbWAtZykHkui4Y-WvagOhKJrIg11DdJM2aNlfqVYFHfabZYm4-JXYpF6ev4nngi9wBhB8=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 3b13f9ea058a164be8c07af85de5803555a2a3cf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_235233_243997_D936E6C0 
X-CRM114-Status: GOOD (  19.18  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> Hi,
>
> This series adds initial devicetree support for the MediaTek MT6835
> (Dimensity 6300, also sold as MT8755 for tablets) SoC and the Motorola
> Moto Pad (2026) (XT2575, "sycamore"), a rebranded Lenovo Idea Tab 11.
>
> The SoC dtsi is currently scoped to the blocks supported by existing
> mainline drivers:
> - 6x Cortex-A55, 2x Cortex-A76
>   Cache info is read from CCSIDR_EL1 (private per-core L2, shared L3)
>   Two cpufreq-hw performance domains.
> - PSCI core-off and cluster-off idle states.
>   Deeper states involve proprietary SPM and are not included.
> - gic-v3 with per-cluster ppi-partitions for the A55, A76 PMUs.
> - Fixed 26 MHz oscillator and derived 13 MHz clock.
> - Architected timer (firmware programs CNTFRQ_EL0 to 13 MHz), system
>   timer (broadcast timer), and MediaTek TOPRGU watchdog.
>

...

> Bootloader notes:
> Lenovo's build of MediaTek LK refuses to boot unless the DTB provides
> certain nodes it expects (SCP, VCP, empty emicen/emimpu/emiisu nodes,
> and /product_region). Because those do not describe mainline kernel
> hardware, they are kept out of this series and merged at test time with
> fdtoverlay [4], alongside a minimal placeholder dtbo overlay for LK's
> dtbo partition (details in [5]).

If you want to stop LK from polluting dtb (with, say, their downstream
properties or android cmdline parameters) you can replace it or shim
with uniLoader or U-Boot. It should provide better experience than dtbo.

> Testing:
> This tablet has no accessible UART and the minimal series has no USB or
> display, so the series was tested headless with a small initramfs that
> checks at 50 s uptime that:
> - all 8 CPUs are online;
> - systimer is the broadcast timer;
> - both clusters enter the PSCI idle states;
> - cpufreq exposes both cluster policies;
> - mtk-wdt is bound;
> - both PMUs are registered;
> - sysfs cache topology matches the DT.
> Then it reboots the (originally Android) tablet into fastboot at 70 s
> on pass, or later on failure. It was observed that the tablet rebooted
> into fastboot at 70 s confirming all checks passed (and mtk-wdt was
> correct or the watchdog set up by LK would have restarted the device at
> ~31 s).

That's an interesting way to test things. I wonder if simplefb works
for this (unless you have a command mode panel).

Best regards,
Roman

