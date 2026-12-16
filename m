Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0191606A687
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3gxiwP+H;
	dkim=pass (1024-bit key) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=AOZea/jz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lMyaBeJmB6mxBs5Cp0LrRp6WC1CeDqXqt1Dhe9jgKXo=; b=3gxiwP+H5Ljdc1
	haF6SdpcB6V/Q3Jnkj4nCBmbY9UF1xY8h34pvXEuY0rMxvsQlZav2NxkOiRM8emBto/mf3Gv+ade6
	tGTwY91L22DOYiYXA/KjLRsYsYcI113G3EpqamtU1LLNciBemslsJwXLTnwOlJMCHbTeEdSQxNLLg
	v1Zp9YLsSeRP3frXZ0quDp6PxUzbTs8vBwofvjTrGBC9SuiG9TdrGcxbE5BUchvUqesWGvoC0hXSF
	1dBR0Yy6Bartp9bUVd9w3w2k5u56rWmFCf7kZCY9d9zNh2iI+YAhRtuMMOF4Q+ORh6RX5F055FRPg
	NCXluLgsUyBtpBhfhwkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm2U-0000000DLPp-050y;
	Wed, 16 Dec 2026 10:15:14 +0000
Received: from carlos102.mail.rambler.ru ([81.19.78.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm2R-0000000DLOC-0V32;
	Wed, 16 Dec 2026 10:15:13 +0000
Received: from localhost (localhost [127.0.0.1])
	(Authenticated sender: minimumlaw@rambler.ru)
	by carlos102.mail.rambler.ru (Postfix) with ESMTPA id D05A633059A0;
	Wed, 16 Dec 2026 13:15:03 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
	t=1797416104; bh=lMyaBeJmB6mxBs5Cp0LrRp6WC1CeDqXqt1Dhe9jgKXo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AOZea/jzC0ceOijiHvaXfplnSWEBckDWQiPXfU5Sk9HXwugRNU5G/otTpQY/pQh5c
	 DV7lkj5kJCX4e4Gu9YXcpSTyZVbHdZE3nO+BA3qaD8c965xBxMPpvZ9/pSxdRErbOO
	 iV+z0NYxL91ScYy1U2H/Urf4+amwisX77mr8Z7Ds=
Message-ID: <26f99fad-d71c-4389-bb1d-a46a860d8072@rambler.ru>
Date: Wed, 16 Dec 2026 13:15:02 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: rockchip: rkcif: fix yuv422 packed capture support
 for rk3588
To: Michael Riesch <michael.riesch@collabora.com>,
 Gerald Loacker <gerald.loacker@wolfvision.net>,
 Mehdi Djait <mehdi.djait@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Collabora Kernel Team <kernel@collabora.com>,
 linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@kernel.org
References: <20261215-rkcif-yuv422-v1-1-412b92463e8f@collabora.com>
Content-Language: en-US
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
In-Reply-To: <20261215-rkcif-yuv422-v1-1-412b92463e8f@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_021511_890853_CBD2A425 
X-CRM114-Status: GOOD (  18.34  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael, Gerald,

Thank you for the patch! I tested it on an RK3568-based board with an
ADV7280-M (MIPI CSI-2 YUV422 8-bit) source.

Unfortunately, this patch introduces a regression on RK3568: while frames
are still being captured, only the left half of each frame is filled by DMA
and the right half remains empty (green in YUV).

The reason is in rkcif_mipi_start_streaming():

     if (active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_RAW8)
         ctrl1 = RKCIF_XY_COORD(width * (active_out_fmt->depth / 8), 
height);
     else
         ctrl1 = RKCIF_XY_COORD(width, height);

On RK3588, setting PARSE(0x4) and WRDDR(0x2) in MIPI_CTRL0 makes hardware
treat CTRL1 width in pixels. However, on RK3568, rkcif_rk3568_mipi_ctrl0()
has no special handling for RKCIF_MIPI_TYPE_YUV422_PACKET (it falls back
to WRDDR(0x0), i.e. raw byte mode), so RK3568 MIPI_CTRL1 still expects the
line width in bytes (width * 2 for YUV422 8-bit). With .type changed from
RKCIF_MIPI_TYPE_RAW8 to RKCIF_MIPI_TYPE_YUV422_PACKET, CTRL1 gets programmed
with `width` instead of `width * 2`, truncating every line in half.

Also, on RK3568, MIPI_CTRL0 has RK3568_MIPI_CTRL0_UV_SWAP_EN (BIT(7)) which
can swap U/V bytes (e.g. UYVY <-> VYUY or YUYV <-> YVYU), though it cannot
do full Y/C byte-swapping like RK3588.

Could you please keep the byte-width calculation in CTRL1 for RK3568 (or
handle RKCIF_MIPI_TYPE_YUV422_PACKET appropriately for RK3568)? I will be
happy to test v2 on RK3568.

Best regards,
Alex A. Mihaylov

15.12.2026 17:36, Michael Riesch пишет:
> From: Gerald Loacker <gerald.loacker@wolfvision.net>
>
> All the YUV422 packed formats (YUYV/UYVY/YVYU/VYUY) are incorrectly mapped
> to RKCIF_MIPI_TYPE_RAW8, resulting in corrupted data.
>
> Introduce a YUV422 packet type and an enum that represents the order of the
> components, and fix the definition of the MIPI capture formats. The YUV
> input order is known to be UYVY as per MIPI CSI-2 standard (data type
> 0x1E). Then, implement the correct CTRL0 register content generation for
> the RK3588.
>
> Fixes: 2175323fdf82 ("media: rockchip: rkcif: add support for rk3588 vicap mipi capture")
> Cc: stable@kernel.org
> Signed-off-by: Gerald Loacker <gerald.loacker@wolfvision.net>
> [cleaned up for submission]
> Signed-off-by: Michael Riesch <michael.riesch@collabora.com>
> ---
> Tested on a custom RK3588 board with a Lontium LT6911GXD DP-to-CSI2 bridge
> as companion chip.
> ---
>   .../platform/rockchip/rkcif/rkcif-capture-mipi.c     | 20 ++++++++++++++++----
>   drivers/media/platform/rockchip/rkcif/rkcif-common.h |  9 +++++++++
>   2 files changed, 25 insertions(+), 4 deletions(-)
>
> ...
>
> ---
> base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
> base-tree: https://gitlab.freedesktop.org/linux-media/media-committers.git next
> change-id: 20261215-rkcif-yuv422-fc0ff4fd4b5a
>
> Best regards,
> --
> Michael Riesch <michael.riesch@collabora.com>

