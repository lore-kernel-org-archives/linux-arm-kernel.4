Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316AB606A691
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JP5dPLMk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVi2k/nM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7V8b/DPOiYEHbEvrNV5kPyeGOEDyjiyImyilVIEAfY4=; b=JP5dPLMkMEr/uc
	ii+L4dkaa/sY8Alm3CQG83tjSlSquov+O5RGGbxYhe7faAWSkXTtf1xdGxj897QXQJ23YVJh/81ZE
	0y3rTo2Oa1zWBZoZnB01iWXeInHCMBcFv01Lp7ONXSbYJeLKL99Ln5qi1pcJnFXNphKPndfOJOgyL
	EZbipQstgoNY3wKn7in5ky+9PGIJ1YzdjT7jaT5mmiwjqHEtx8wbteXsHMtR+nOTFdmrDJv04QUPG
	eIZgc88N5zpoNS9QdN36Ql/NylETboCUFmCqCQ52N7pqqJ92Lv66iF00pYXW4IHg5o4AQDifY567Q
	4S/lveepwDIqtszMjY+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyFI-0000000AZZB-4Bjg;
	Tue, 22 Dec 2026 11:41:33 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyFG-0000000AZYp-3697
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 11:41:32 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so6421345e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 03:41:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797939688; cv=none;
        d=google.com; s=arc-20260327;
        b=SX+RgUib04mMvZuiDZ9m0JTG87D6nnz0zwJTc9zqdAgCuHkg36UVEuRiNxXD6idP8X
         ndODTSt8wMJZ+9NPqP+3qsdqKm3Hics8Cd+LeUVy2JiXrzXC1r2py6kTiCXfuNGYkdbL
         Pcwl5duI8EsWJjYd8X9f1zJkzxHdOLH1iqDcaFWXTEdJsaHjlsWl47mpmAGqWLGXma1m
         5C66+qRsY2iNPuF3HzDu9IlQMWCdy/uHI4UFMNSZZb3FmgGiVrckvyr+wuTFkMfeNOy6
         Fd8+KEpk4bbq8lUCoJK/CLjKguDqNgIEkHHDljj60xxgYprjNqReHkbcWT+bvIV1NHqs
         y6Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7V8b/DPOiYEHbEvrNV5kPyeGOEDyjiyImyilVIEAfY4=;
        fh=TqYOdEQH2arXVPmNrkLiYUSNHZ0S9j04hJBXqcAPbtM=;
        b=Z21kXIRq7XXIu8WJ0T2oqjKBlPjcp4KQduR3vxoXKysMmTzIWqkO6dTxqEpONx8V1T
         /LYq9d5nVo6OgA2elSor9EHA5l5z5tKoK8UVTwUWh+6FzpO7hk4rGPOixbwYNdD8ledW
         TfYRbSCqbM82e/hJELtoaxCqnPotXLRFMAP9f7J2E5gdw8m9RqXKXfyWmgJEkcwxjQfI
         UTusPBaihxyfy8CnGjvLAULbSe1wTeQyDmx3JV/gvbLJsdFQxLk3p3DZ+xhcMCWYf9sg
         AcynrEIWBleJZWowKvJe4p8q9K6VaV0zanWrS4JekDxacnIusfR2qOqvcKhXKIMbUrEL
         RUFg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939688; x=1798544488; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7V8b/DPOiYEHbEvrNV5kPyeGOEDyjiyImyilVIEAfY4=;
        b=nVi2k/nMlxCVcEqQSTB1D5RyUV3cVH3r8GAovqwCQIMwAreFu8OZQ1Lbuyxc4hTgMH
         fQiGa3SrxdmzUFno0aR2bfEHakaPsI2eU+4OXhj3m4EqJm4bvvIKS1knspVDx3by7PzB
         XbnBJ/RDJheAGGv7P4iJ/7P6zrnpZwAYyMe5/RK2NhsysSIsBgwBamCS6vU6EYIehfHA
         4LPcYuygxx2Y43E4mf/qtn2DkyeI8mdxPnrlZAoFwcgCK656bErjd8ZPKAIIYrUXk2V6
         4GLZ3dVq2eiXX/ZdAK/xcBXHaoWKhkT2lX6Jmjw8PYEtr/Onur18WMFKBszJLG/ks0yq
         GE4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939688; x=1798544488;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7V8b/DPOiYEHbEvrNV5kPyeGOEDyjiyImyilVIEAfY4=;
        b=lxZZo82nLw7p+pzmRy4Ily2Egn3I0pSFgcbLJ4+zEcNOXZ7tus9c8vLX5IlFHm9KqW
         v4xQE+9GgShB1rqbe5GIHT7ZST6cPxlz5hhqqivYpAff9N5ykT9V7e7XVqHj99qyjVOD
         o3yrsfmrAzPn5db/kpE/wVa8NSMmqeb2rDMj8nmmSBZLveKejEpJkmJoeeno6zBjbSuB
         hpvKNYBxoDWpMqfEzGxv/0H5W5aBOfLT6gRIN6WvFRU3xktk3KsvpOqGv+DL8n7UOlEJ
         ddV0gkeMCxSGzsLUbSSQkovyPSrbSKwYcY/i9E1tCFLCkUWlpviUAG3SbuJio0L1EZNy
         VsZw==
X-Forwarded-Encrypted: i=1; AL+hErFBVXSTnK8XpdsPzN32gv48aaD+H2he5G//0F5cvNymmoc1qWqHqAuWwKepYI7230IfmRx0YaYwKW7glHDlqAgO@lists.infradead.org
X-Gm-Message-State: AB4q+uGF6w7G/1pEe3MqB/Jj7thwIRtgQHsYDV8BXP4ubhMCO4V4bRjQ
	VHc4tyoUlG1WN0OCxBnqELUrDX7go1qtmhLsdhih7tP3yTlqzi3c6dJ7SBlhZBqJZjIdqzISX7u
	XxF1328RapHny6Q7w4no7LXB/lSNbK68=
X-Gm-Gg: AZFdTZfOaW/ga/hiTUzDKpk+M9cAxNIVh+dcFXp8Omqd1C8LKNgU38gNm6aunura2fI
	gtXcFhRBfkyzMncq01xXEo5ahq7nyAnq51HR00YXNyoRTNumYxGf/8x+8muyy9XHYssAe1kMH1I
	ND26Yaq14pHk2VIc72NhdLk22BQWJ5v8XWQ3T9WKUDL4zyBmqna0X3JdxCVyyf3W9qU3+I3EIFH
	74gPP0Oc5ypTiYiPUTuqbrtJD3ZeBmkSBDOPyoi3Q8Xgiz6e/LWgNoBqBhgyb8Jbo6ycvhhK6Xb
	0hWqMFT8hx4FOfAIEB8ZVhefX8DNC5unPxWCww7EnDEVqG5FmCmVYoAVXnC1ri7/krfRI50Ka6U
	YeJ+mDChNyajkJ8h8ZvCz0iwp59G2gX4APgW3cb08KgRnQfWNXCdmvjmr38DMOG2wspjeUH4RLJ
	lYBgXZSzJzGVe8VFZna6/xZSlxHshnetcb2RmyOHJ32JeKdUeH169mOP2N9T6m/8RwpI6Vr2JIT
	nmYyMY+4Q==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id
 5b1f17b1804b1-4bdcf8bb3e6mr36954145e9.31.1797939687788; Tue, 22 Dec 2026
 03:41:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260909193640.8069-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260909193640.8069-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Tue, 22 Dec 2026 11:41:00 +0000
X-Gm-Features: Aa3M54rOv1o3nMEpg0c5ej34iWX3NXR01o10BbVZEYlMkqKREm8x6oPBaxHCDvA
Message-ID: <CA+V-a8vCrag88r37Oqj73CUAE+TpS4NMJREVYkv_a-9bZBEVuw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] soc: renesas: Add address extension support for RZ/V2H
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_034130_824982_921D27ED 
X-CRM114-Status: GOOD (  31.49  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Geert,

On Wed, Sep 9, 2026 at 8:37=E2=80=AFPM Prabhakar <prabhakar.csengg@gmail.co=
m> wrote:
>
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Hi all,
>
> This series adds support for the SYS_AOF (Address Offset Function)
> address extension mechanism on RZ/V2H, and enables it for the SDHI
> internal DMAC so SD/eMMC DMA buffers are no longer confined to the
> low 4 GiB of physical memory.
>
> Background
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> RZ/V2H contains bus masters (SDHI, USB, GBETH, VCD, DSI, LCDC, ISP,
> DMAC, ...) that can only generate a 32-bit address on their own
> bus. The SYS controller's SYS_AOFn registers let bits [31:30] of the
> address such a master issues select one of four independently
> configurable 6-bit fields; the selected field supplies the
> corresponding upper bits ([34:30] or [35:30]) actually driven onto
> the AXI interconnect, with bits [29:0] passed straight through. This
> splits each master's native 4 GiB space into four relocatable 1 GiB
> windows, letting it reach a 35-bit (DDR0/DDR1) or 36-bit (+PCIe0/
> PCIe1) physical address space. See RZ/V2H Group Hardware User's
> Manual, Figure 1.7-2 and Sections 1.7.3.2 and 4.3.3.2.88-90,
> reproduced here in text form:
>
>                      +--------------------+
>                      |       Master       |
>                      |  32-bit address    |
>                      |      [31:0]        |
>                      +----------+---------+
>                                 |
>               +-----------------+-------------------+
>               | bits [31:30]                        | bits [29:0]
>               | select field                        | passed through
>               v                                     |
>     +---------------------------------+             |
>     |         SYS_AOFn register       |             |
>     |  +------+------+------+------+  |             |
>     |  | Reg3 | Reg2 | Reg1 | Reg0 |  |             |
>     |  |  11  |  10  |  01  |  00  |  |             |
>     |  +--+---+--+---+--+---+--+---+  |             |
>     +-----|------|------|------|------+             |
>           +------+------+------+ supplies           |
>                      |    [35:30] or [34:30]        |
>                      v                              v
>               +-------------------------------------+
>               |          AXI interconnect           |
>               |        35- or 36-bit address        |
>               +--------------------+----------------+
>                                    |
>                                    v
>      +-----------------------------------------------------+
>      |               Physical address space                |
>      |  F_FFFF_FFFFh +-----------------------------------+ |
>      |               |          PCIe1 - 23 GiB           | |
>      |  A_4000_0000h +-----------------------------------+ |
>      |               |          PCIe0 - 24 GiB           | |
>      |  4_4000_0000h +-----------------------------------+ |
>      |               |           DDR1 - 8 GiB            | |
>      |  2_4000_0000h +-----------------------------------+ |
>      |               |           DDR0 - 8 GiB            | |
>      |  0_4000_0000h +-----------------------------------+ |
>      |               |  SRAM, peripheral, xSPI - 1 GiB   | |
>      |  0_0000_0000h +-----------------------------------+ |
>      +-----------------------------------------------------+
>
>      Four 1 GiB windows, each independently redirectable to
>      any 1 GiB-aligned target above; 35-bit-limited masters
>      must keep bit [5] of every field clear (1.7.3.2.1).
>
> In case the image isnt formatted correctly please refer the link
> https://raw.githubusercontent.com/prabhakarlad/img/refs/heads/main/Screen=
shot%202026-08-12%20162004.png
>
> Without this, SDHI (and other masters in the same category) are
> limited to buffers in the low 4 GiB.
>
> Approach
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> Rather than hardcoding SYS_AOFn programming per board, this series
> derives it from the devicetree dma-ranges property already used to
> describe DMA address translation:
>
>  - Patch 1 adds generic AOF parsing/programming infrastructure to
>    the rz-sysc driver. Each SoC lists its AOF-capable masters as
>    (MMIO base, SYS_AOFn index, address width) tuples; at probe time,
>    the driver walks "simple-bus" wrapper nodes carrying a dma-ranges
>    property, matches the wrapped device against that table by MMIO
>    base, and programs the corresponding SYS_AOFn fields directly
>    from the dma-ranges translation. Devices with status =3D "disabled"
>    are skipped. Malformed or out-of-range entries (misaligned,
>    exceeding the master's own 4 GiB space, or requiring bit [5] on a
>    35-bit-limited master) are rejected.
>
>  - Patch 2 moves the SDHI nodes in r9a09g057.dtsi into per-instance
>    simple-bus wrapper nodes with a default, no-op (DDR0-targeting)
>    dma-ranges -- no functional change for boards that don't further
>    override it.
>
>  - Patch 3 demonstrates a non-default window on the RZ/V2H EVK:
>    SDHI1's dma-ranges is pointed at an 8-12 GiB DDR1 window, backed
>    by a restricted-dma-pool reserved-memory region so buffers handed
>    to SDHI1 are guaranteed to physically land inside the range the
>    programmed SYS_AOF17 fields can actually reach.
>
> Boards that do not override an SDHI instance's dma-ranges see no
> functional change: the default wrapper mapping added in patch 3 is
> an identity remap onto DDR0's native address.
>
> Trade-offs
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> - Attaching a restricted-dma-pool to a device makes every DMA transfer
> for that device bounce unconditionally (is_swiotlb_force_bounce()),
> regardless of whether the buffer's physical address would otherwise
> have been directly usable.
> - Each master will require a restricted-dma-pool.
>
> Testing
> =3D=3D=3D=3D=3D=3D=3D
>
> Tested on the RZ/V2H EVK (r9a09g057h44-rzv2h-evk) with SDHI1 remapped
> to an 8-12 GiB DDR1 window, running repeated large-file dd read/write
> and mmc_test against an SD card, with no functional errors observed.
> While running mmc_test a loss of ~4% was seen for read/write tests as
> the mmc_test module allocated the memory using GFP_DMA flag.
>
> This series does not yet cover the remaining AOF-capable masters
> (USB, GBETH, VCD/DSI/LCDC/ISP, DMAC channels).
>
> Request for feedback
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> The ~4% loss above comes from restricted-dma-pool's unconditional
> bounce policy (is_swiotlb_force_bounce()): every SDHI transfer is
> copied through the pool, even when the source buffer's physical
> address would already have been usable without any copy at all.
> This is a direct consequence of using restricted-dma-pool as the
> correctness mechanism for a device whose real addressing constraint
> doesn't map onto the flat dma_mask/dma-ranges model the generic DMA
> layer otherwise assumes.
>
> Before optimizing this further, I'd like inputs on whether
> restricted-dma-pool is the right tool here. Suggestions and pointers
> to prior art for similar SoC address-extension/aperture hardware would
> be very welcome.
>
Gentle ping.

Cheers,
Prabhakar

