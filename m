Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68ECD606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EwpVRAVy;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mKnnFo7M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HafWrEPIzYNkxaZHfpzu5DmInvfVVTBQzd47yLi7+4s=; b=EwpVRAVyF8ZvKh8C6zIUJI2PSy
	gYIhTebcs0qaUZ9aDA6m2/8LBYDBjyMhHnBhLQKCwPmHN8ruJDpiaJKGtVrV+6kk1shnFx0Q7EKqh
	zpSU6uizv92HO2QEHYssr1E/cDoRcHQoWXcG30VnJZ1fA2i8McLTSAAillBdhWvAhIZUgVI2WZY4x
	KqO1jeedDJpBZRaCf6i/pvKka4bZoxmeKBHKAkI3u+G465oqxyGjfpKVToG9rSU9Rx6f6+AmqBkae
	1r1sCvIMMdP9WlDXi2wQWUgSGzXAsS1djMNBR7K34bDmbhyslzoGEl1Ngv3KSR/G7nRdZknGHZOF+
	iyg/n40Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYr0-00000002lkz-419b;
	Fri, 18 Dec 2026 14:22:39 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYqx-00000002lkC-2rQM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:22:36 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so6080375e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797603754; x=1798208554; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HafWrEPIzYNkxaZHfpzu5DmInvfVVTBQzd47yLi7+4s=;
        b=mKnnFo7M/j2TDIPFP3XfsyUPMS4WDl25EnydBnql14Pf4vfs+f448sx0sxDZM4axLg
         nNwoupaDY8bsJC0EnegZkpSLugkWBZlatchx6mXlA6vsW1fxO2QVnGY+VV1scwB4sEdu
         VeR4g8iDKdvjjneZT8Zw0LWbypDAxjWpxONSOruwM5O6z/z5eiVjG2nILFAOJw9WIs47
         RLSpAF6ItJa6JlGSj29cZaJq/N3684em1Q8HsI776XEtpHRGKC9lfVQ8DcATjiPFqgfR
         I6XpbHQIv0otKiISXW1AU9bFhEusgNQQ1citXPM+iFdes9elRQtMh/Khu8Ico1lLwDPg
         r8cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603754; x=1798208554;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HafWrEPIzYNkxaZHfpzu5DmInvfVVTBQzd47yLi7+4s=;
        b=lRS3givsqJ1bkNvmKfKZgvO0xvN+fAZ/vxoJIf7YSFKXAFiReeiG+xpOlEqpnwsphr
         ukdwuz6/NBK04jKZS73s/FDAO+sPh2XcEsddwR4UZP3YCbWscOW70296GNDgMM74ER4+
         UvPggWFesJ14sYUy6PzXrks6jc8FbabQNTAqIraJVUsNB3B0S1r1mUu0sHs8KJeJlG7s
         de1HifGx47m+/TvhKLEP7gfYknHQGN0NqDSdbaJWa2c/MEtUn9xYe+U5/f8jZ8bZ4ty5
         hLj5DAQuetdbZcTnhwLApc0TDO4kFqrnBLxqArPKMHBtkuyjGpRBA4X5Kz9+DXxRqwt5
         LfJA==
X-Forwarded-Encrypted: i=1; AL+hErE/FUuCW0nuq8X/Azh2TEK3lb0hAjUWBVsORngbU8GJcv63F0sySw0K66voFeBWcxOFmtmZSawANMqIlnXHJJkA@lists.infradead.org
X-Gm-Message-State: AB4q+uHQ9e89A1F9B3fPzpWEX1jN8gfcgba6PIZlrYyUXt5V3XVAuS8e
	dXXRPnlevO86oGkLhSAHpsBg2rW+sPlm//s58oSOhfdrlcjZBVL+BuvMNhhhCiJuUs0=
X-Gm-Gg: AZFdTZf6vmPOt9qGp660fWfv082Mtu5sB6YCRq4hl52WS9DH0PmeKD2QW3rLUAshemx
	eBrn+2MGg5CXhA1HbakhFncFjwiQdfWl5OlsBybHaFRZqwQ9xbBlNDepyPgzI2Qjp15lzfWWxdZ
	M/m8jJUI+utyT1oufRhfQq32SUx0/l50gpkv2UPlQYyIlAvX6CjLY9RpstDiy/IPsNeD2G6sP9f
	xAwywBcK9GdXdiiNd2z+2aM8PczXQdY44YH1QDn86GAQJPW7z4ywfS7jU3U7R+NuYONAeC15Mq/
	QpounFHCrNv71Q9vP82TApjxFncVsKpORSq/ivXlTzxEgggwmnjjnklyBhNj1x4dnV6wxs5PUf5
	CXRHy6zLj7CC9c596gDIawDT5HtlRbQGo3Rz2qkN+yty0ea/PmDY0EsIrSLtEWTky5rCqeb58ym
	cP892imfFMTFN5R7303ClePMXBiiwA5Q6SO8riJq6VTf2uFy7T5Eoc8xOjKDoYc4vOZPdmAOIVU
	zYPd4SXfSKiX5qh/oMcKK/IBYWx5wGjMx04xYP16xv/f/gHv95dzb62B+T5IZpLIFB715V8BT7Y
	4G12uYahqSf4Uh4Mbh+5JT9CXt4bNYf0kj/XsOJY/OJlJIjTPkaiWyyIL8rNIP5MzRTCjXaRq2V
	iC5/Vwz5I2dDFUhrR3+PL/qikCSit/w==
X-Received: by 2002:a05:600c:1d08:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bdadddfd54mr1141385e9.9.1797603753513;
        Fri, 18 Dec 2026 06:22:33 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1? ([2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm20244994f8f.33.2026.12.18.06.22.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:22:33 -0800 (PST)
Message-ID: <af956b31-e133-42ea-ac54-f62d259d96c0@linaro.org>
Date: Fri, 18 Dec 2026 15:22:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 00/20] (no cover subject)
To: ao.xu@amlogic.com, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_062235_782882_7C79A429 
X-CRM114-Status: GOOD (  26.22  )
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/18/26 14:47, Ao Xu via B4 Relay wrote:
> This series refactors the Amlogic Meson DRM driver to introduce a
> block-based VPU pipeline framework.
> 
> The existing driver handles VPU hardware configuration across several
> large source files, including meson_plane.c, meson_overlay.c,
> meson_viu.c and meson_vpp.c. Hardware-specific operations and SoC
> variations are spread across these files, making the driver increasingly
> difficult to maintain and extend to newer SoCs.
> 
> The goal of this series is to separate hardware block implementations
> from pipeline management and SoC-specific hardware descriptions,
> while preserving the existing DRM atomic interfaces.
> 
> Design overview
> 
> The new framework introduces four main components:
> 
> 1. RDMA
>     The RDMA implementation is refactored to provide a more generic and
>     maintainable register update mechanism.
> 
>     RDMA provides the register update mechanism used by the VPU pipeline
>     to synchronize hardware configuration changes with vblank.
> 
> 2. VPU blocks
> 
>     Each hardware block is represented by a common descriptor and
>     operation interface.
> 
>     Individual blocks implement their own initialization, atomic
>     checking, configuration, enable and disable operations.
> 
>     The initial implementation covers OSD MIF, OSD AFBC, OSD scaler,
>     OSD blend, Video MIF, Video AFBC, Video scaler and VPP
>     preblend/postblend.
> 
> 3. VPU pipeline
> 
>     A pipeline describes how hardware blocks are organized and
>     coordinated for a display pipeline.
> 
>     The framework manages block initialization, pipeline state,
>     atomic checking and hardware updates.
> 
>     Block configuration is performed according to the pipeline
>     topology, keeping the hardware programming sequence independent
>     of the DRM plane and CRTC implementations.
> 
> 4. SoC-specific descriptions
> 
>     Hardware capabilities, register offsets and pipeline topology
>     are described through SoC-specific data structures.
> 
>     This separates SoC variations from common block implementations
>     and provides a foundation for supporting additional Meson SoCs.
> 
> DRM integration
> 
> The final patches integrate the framework into the existing DRM driver.
> 
> Plane atomic operations populate the pipeline state with framebuffer,
> source/destination geometry and blending information.
> 
> The CRTC manages the pipeline state through its atomic state lifecycle
> and triggers pipeline atomic checking and hardware updates during
> atomic commits.
> 
> The legacy plane and overlay hardware programming paths are replaced
> by the corresponding VPU block implementations.
> 
> This refactoring aims to improve code organization, reduce
> SoC-specific conditionals in common hardware paths and make future
> hardware extensions easier to maintain.
> 
> Comments and suggestions are welcome.

I need to more closer review, but due to the end of the year vacation,
I won't be able to do a complete review until early January.

But I have some initial comments:
- I just merged an OSD2 plane feature on drm-misc-next, so always base your work on drm-misc-next
- I don't see the current RDMA code removed, so I'm puzzled here
- The "old" DT should still work, so in this case you may need to still
workaround and add a irq-less version for currently shipped DTs.
- You didn't indicate if you actually tested this implementation on GXBB, GXL, GXM, G12A, G12B and SM1 SoCs
and you found some regressions, or lacking features.

Neil

> 
> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
> ---
> Ao Xu (20):
>        dt-bindings: display: meson-vpu: allow RDMA interrupt
>        drm/meson: Add RDMA channel management
>        drm/meson: Add RDMA register buffer management
>        drm/meson: Add RDMA channel hardware configuration
>        arm64: dts: amlogic: add RDMA interrupt to VPU nodes
>        drm/meson: introduce VPU block definitions
>        drm/meson: introduce VPU pipeline definitions
>        drm/meson: add common VPU block definitions
>        drm/meson: introduce VPU pipeline framework
>        drm/meson: add OSD MIF block
>        drm/meson: add OSD AFBC block
>        drm/meson: add OSD scaler block
>        drm/meson: add OSD blend block
>        drm/meson: add video MIF block
>        drm/meson: add video AFBC block
>        drm/meson: add video scaler block
>        drm/meson: add VPP blend blocks
>        drm/meson: describe SoC-specific VPU pipelines
>        drm/meson: integrate VPU pipeline with planes
>        drm/meson: integrate VPU pipeline with CRTC
> 
>   .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
>   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
>   arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
>   drivers/gpu/drm/meson/Makefile                     |  10 +-
>   drivers/gpu/drm/meson/blocks/meson_block_common.h  | 240 +++++++
>   drivers/gpu/drm/meson/blocks/meson_osd_afbc.c      | 426 ++++++++++++
>   drivers/gpu/drm/meson/blocks/meson_osd_blend.c     |  87 +++
>   drivers/gpu/drm/meson/blocks/meson_osd_mif.c       | 265 ++++++++
>   drivers/gpu/drm/meson/blocks/meson_osd_scaler.c    | 254 +++++++
>   drivers/gpu/drm/meson/blocks/meson_video_afbc.c    | 177 +++++
>   drivers/gpu/drm/meson/blocks/meson_video_mif.c     | 233 +++++++
>   drivers/gpu/drm/meson/blocks/meson_video_scaler.c  | 324 +++++++++
>   drivers/gpu/drm/meson/blocks/meson_vpp_blend.c     | 143 ++++
>   drivers/gpu/drm/meson/meson_block.h                | 135 ++++
>   drivers/gpu/drm/meson/meson_crtc.c                 | 736 ++++----------------
>   drivers/gpu/drm/meson/meson_crtc.h                 |  12 +
>   drivers/gpu/drm/meson/meson_drv.c                  |  98 +--
>   drivers/gpu/drm/meson/meson_drv.h                  | 104 +--
>   drivers/gpu/drm/meson/meson_overlay.c              | 738 ++-------------------
>   drivers/gpu/drm/meson/meson_pipeline.c             | 315 +++++++++
>   drivers/gpu/drm/meson/meson_pipeline.h             | 113 ++++
>   drivers/gpu/drm/meson/meson_plane.c                | 458 +++----------
>   drivers/gpu/drm/meson/meson_rdma.c                 | 601 +++++++++++++++++
>   drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
>   drivers/gpu/drm/meson/meson_viu.c                  |  97 ---
>   drivers/gpu/drm/meson/meson_vpu_data.c             | 202 ++++++
>   26 files changed, 3906 insertions(+), 1915 deletions(-)
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261218-meson-vpu-pipeline-38ded32cc133
> 
> Best regards,
> --
> Ao Xu <ao.xu@amlogic.com>


