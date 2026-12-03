Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA5B606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RExjORYe;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GAKwaXOt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K7S+h4FnnCCA+O6dhFxA7ssjqo5kc3GFoMsw60odNjc=; b=RExjORYell8LFIdn1M/9VR20+c
	/VhGQqahblAPr+cXCvqsV93AECnB+nQY7c0sjVUmlvlVXVgBYcA4jb0KTez9zT0gl+5fXm2PSRCsf
	RFv3uYmpa74xSiLzI1NXUpfwyRujjqRiIoWWe6Vk4ISdKjb/5WAOYsCmbf2jGuX7yLRSk1cMXk2cX
	pm4eGg3N1Y3PeWUu1yxHJDL6OQFE0GeuszCTgIRc3X/ss8rfbmtSH6YAnbvqilIY9KXMnFP/vxOfB
	lF3gsLCVfI06ZtbJhLYjRxDl1pfeQmKoYSOhOO9yiORoTlD7gvIg+xCdgGoYg0PbQo8XIkvgHOCuL
	MyQUAMbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCdW-0000000Fq3l-08a5;
	Thu, 03 Dec 2026 19:38:34 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCdS-0000000Fq2l-0JsW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:38:32 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so1004965e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326708; x=1796931508; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7S+h4FnnCCA+O6dhFxA7ssjqo5kc3GFoMsw60odNjc=;
        b=GAKwaXOtfQXMCxRU/TtbfATAVcm/tBBeEmr/YS1yH55xcrIYOeyeBA4Ui3ox2gQpqD
         1f7Uc/oW7D8X6r6F7JGiiFZKlfQn/LHw9OWW5TaXfleRjAkBYAsOG0n0+rjQhBKf/Uoj
         B0IX8eJ9YXeGQOKlXrjvYGrTf04/iGFYUUG/Fac8SuzTypPKxTyZy8vWTGDSn8B6b/ds
         WowbhBBkriXtJUhYV0TfWIo7tZsJy+/Gd3dT5i6WZD7QA85gprWpEmW6fFTym/0qWKoI
         I5zkhlmliqg2ZwJCS0Bs4TiaQ3Z8zH7OOwrCK4fGrHffyCPS9Qq90YX3rjbBM+2lSkSC
         /1Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326708; x=1796931508;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7S+h4FnnCCA+O6dhFxA7ssjqo5kc3GFoMsw60odNjc=;
        b=ovnTuA1/BjRQhBcM5B7UQZbmEnEp37FA1SGmmv0mHN3CB+b7Sw+SLzdaaMxbMI5njB
         gjbrW6dEOw0JuDi0+jY4i7Juu3Wzd0WY9IqsgjtRih8rhqjNNuFhbMUBtOSP1PK61Qaz
         n5zFQdKsSeyfXSwgpYxe7rR9vL6wtx2Ke7cEfB0gXbd0umqbg+eNsjnGRIiLcvLEzmeg
         3SHB8mpVI0Mxtopx5nCMA3fhYu+CfJW0ZmIjaprnmJJM08WqVZ8Fu2AdP3UHyPeW/cCC
         iVgwBMGgulzqvMid3dW2vytYoa6B5/hVkKrFWN/zyLbCwhLgVPOlJixOiDHVp0+Y+Fq6
         mgVg==
X-Forwarded-Encrypted: i=1; AL+hErFf1muBFxXoslvJk1QG/ftgaqSyMmvs+0BWUcBNPBuRWaZ9du14AIKh7Luy1ObKDtChN2lHc8LYduHWl/foXhcH@lists.infradead.org
X-Gm-Message-State: APuU4Z84PZX9WWofdu4VaUaZkfyykoeDxWmvd1RMJAgn8VWkh8nG1BM3
	3B/YfV5J5PZO8mRZSjSAXIbMepFbW07di7NKE6OyumLYzK7kbdpxG0IRj2qB0T2es38=
X-Gm-Gg: AZFdTZfUfm7sr/JGxtRg01TCAQYsdLIvNPpkBF+TlZPTqKSrBglSrq9NwqiGTZbOMA6
	Ku7lwLC3xmH9zB9cdd3+tWv4H6xpINESUcp85/IKUavKxvafIRpPFoPUBuH7/pkRkTP+pTjZm5z
	Nv/KlY9+k/B6qwe3RUeHZsqKsTB0RhA2MWOZp7jvc2che6lhIqPYIBIhjxeVEtXwSTCW0biOFpI
	6tFqbC5TqnxYbS4WDiOr1EUnBcSMqvp8r5XltRR/JzfjXEOZNQIWD5JLxddLbYgtKK+ONtdPZ7z
	CH4GXGJ/PZqzN0R4pC8aIjsSX72pirR3BG18cNi7LrE1bKpwatg02/ZfHf80FX4Di90UX1Xr+i3
	9GAQo/1JIcVIBdip5N2QiyZdYpXXCI+y/9s6g827VkZ1eObT1I6kKSV8lGvkS/dfjaQQceGyzoW
	hnmzDMH4idfL8YU+LB/7//DPRUMtUseTrGOwlfobX+M+YrGnz2qMagMCiJZp5E20Cb6u/suwFWQ
	r6C6FHi2Pm3VR+c13n9HdabWfR+ydqbu8H4zvkzJoi24u2GWTMIvcsQ9blTlnY8K0pziFkhSoGh
	YF95U04FurF3p7vO+57j/rZHZnzz/yVGT6cnlrIxnoOMrPwaa9lvcEL4kswDkXeUsnefoD7mH8d
	xhdCscX8AZe+yMfUsZeTAHbCm28+leA==
X-Received: by 2002:a05:600c:1389:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bb88826937mr840074985e9.9.1796326707926;
        Thu, 03 Dec 2026 11:38:27 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0a642asm214885e9.0.2026.12.03.11.38.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:38:27 -0800 (PST)
Message-ID: <f6fd5020-f64f-484b-a922-e8ff207c3626@linaro.org>
Date: Thu, 3 Dec 2026 20:38:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 0/9] drm/meson: add a second RGB plane on G12A
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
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
In-Reply-To: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_113830_138556_657575FB 
X-CRM114-Status: GOOD (  16.26  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 20:21, Guillaume La Roque wrote:
> VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
> G12B and SM1.
> 
> OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
> Scaling, AFBC and interlaced output are not supported.
> 
> Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
> framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
> and devices-only suspend/resume also pass. A green 100x100 OSD2 plane at
> (1000,600) was checked against a border drawn by the primary plane.
> 
> Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.
> 
> Based on v7.4-rc4. Built for arm64 with Clang and W=1.
> 
> ---
> Changes in v2:
> - Address Neil's comments and add his Reviewed-by tags.
> - Keep the AFBC preparation in the OSD2 patch.
> - Lock the legacy CRTC disable path against the IRQ.
> - Split out the OSD1 pending-update fix, which also applies to older SoCs.
> - Bypass the OSD2 RGB-to-YUV matrix on DSI.
> - Flush OSD2 only when its plane is part of the atomic commit.
> - Document the DIN0/DIN3 bypass paths and check an offset overlay on VIM3.
> - Link to v1: https://patch.msgid.link/20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com
> 
> ---
> Guillaume La Roque (9):
>        drm/meson: honor framebuffer offsets for the primary plane
>        drm/meson: isolate primary plane scaler setup
>        drm/meson: keep RGB scanout state per OSD
>        drm/meson: parameterize the G12A OSD color matrix setup
>        drm/meson: handle primary plane zpos allocation failure
>        drm/meson: select RGB plane registers by OSD index
>        drm/meson: serialize OSD state updates with the IRQ
>        drm/meson: clear pending primary updates while disabled
>        drm/meson: add a linear RGB overlay on G12A OSD2
> 
>   drivers/gpu/drm/meson/meson_crtc.c        | 143 ++++++++---
>   drivers/gpu/drm/meson/meson_drv.c         |  25 +-
>   drivers/gpu/drm/meson/meson_drv.h         |  45 +++-
>   drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
>   drivers/gpu/drm/meson/meson_osd_afbcd.c   |  36 +--
>   drivers/gpu/drm/meson/meson_plane.c       | 409 +++++++++++++++++++-----------
>   drivers/gpu/drm/meson/meson_plane.h       |   2 +-
>   drivers/gpu/drm/meson/meson_registers.h   |   5 +
>   drivers/gpu/drm/meson/meson_viu.c         |  52 ++--
>   9 files changed, 481 insertions(+), 238 deletions(-)
> ---
> base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> change-id: 20261124-meson-g12a-osd2-24b18a3c10c8
> 
> Best regards,
> --
> Guillaume La Roque <glaroque@baylibre.com>

Please rebase on drm-misc-next

Neil

