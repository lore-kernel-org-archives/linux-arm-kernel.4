Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15977606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iFSZUDDz;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hRjz+Mdh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YJkNem53eeBF1zKjsazoYRfJm/vrjnh+FSBgrtejm6E=; b=iFSZUDDzbqLgmptOla8OwGo4sa
	74itbs4NI7awlM5WfTXhGUw6c1SnGF0zk++wIsFF4uple+7/HWzZrsRhe/tWKT41EJrUyLp5WZ+rZ
	tUvbr3xXSLURUJIUzgVIE+6nkpm3qcWnnHgvpRtBPhymEi2jjiKG+1JqPyItzJeNnl8avCNUkV0WD
	bXMcpDb23Cvc7ESGxhnq9zoV547KLEDtIjAOHV4AqBdStzeULplewsk6i0XJLM5byaeluvfMXUQBJ
	H5KhD4I3Ued/wvWSKm0oKkkbUmTIZ5VsEQ95CToLUYvCCIs/GlpwqA+vg7kZQEDATnrKTb06vzVMk
	2iIPuAiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay3N-00000009bTJ-0NuX;
	Tue, 08 Dec 2026 16:28:33 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay3L-00000009bRr-0rVE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:28:32 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so34747115e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 08:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747307; x=1797352107; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJkNem53eeBF1zKjsazoYRfJm/vrjnh+FSBgrtejm6E=;
        b=hRjz+MdhAnOxATJaJy18YIAS8wNKBRsTSfBWSKP8pZ/sOAPLoDvpFYlcQn/F8oX6dh
         AcDp2KqU2zT8pglHi87zRBwskBRxaYbQoIFnO/WwUtye+AaEE2RSY/6iswR+t3f4hemn
         jOsXjEYHsI7TEwmVUWOfZQke+gIj+hlvp5h2lOmfc1RyV2Lc0T+0pPO/dbLkuIUmEIHM
         miH8oWPEcQ0H9OgaxAR2ObRjXPGrigDUrjzrbRX9kuP3LY+GhW06eewNgnKN32qH+vW0
         l4MaeMpgUOPgSu23daFa0jCQMeBJnN7xkWXJyF//d+BTtTgY6O20HGnfdua0JIGzBXzw
         0+WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747307; x=1797352107;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJkNem53eeBF1zKjsazoYRfJm/vrjnh+FSBgrtejm6E=;
        b=mfNkMzsx0XdIsd3+05FHsJNkyOEOVefvCPp7czLt/cTq1WqL7o+VXS/olBEX2Zq0Zs
         Pd2OuCE5RGFUbrzzxgdhCF8Csne9ELUOgPiKPuTul1QM+V9vqDm1JGfXoweaUGVZcKOz
         BoyaNlfArRYeu4bBDqCPTG7dZtXGmg6dKM8RXJYAMp9awZ/suCyvNTF242kP8ZV/PcI9
         EQEkSO+jUyAdzNUz+SV8rCtU+/m2BbH3RvQQ9AEJRPhRZWuowBiZHliyZYNMuYM0L66b
         NMysljQ0bpXN0RpOerBiXkr36vPoqWUp+cnTPullV9gwMRH7m7SyHeRUtJ/DRRVapxnJ
         XJGw==
X-Forwarded-Encrypted: i=1; AL+hErFC4Al4wWlq6ab3iqA6CqDF89R7Ymbm7zqV3r0htHRN34qfWjxiFmCuJyBDA3TnqSEpombgTVPkdrnDUE6pyn0R@lists.infradead.org
X-Gm-Message-State: APuU4Z8xCpkqo9s8T+CiYWOZCyTL0yJ+FdRFR4W6YUCoG6pI55rNYRBh
	fxeG3Wkob4avhim4lgxgRAhvwRdrH5qhIyKmsgMYDvCATWUa9UW2fTNvNynHeewtl3M=
X-Gm-Gg: AZFdTZcW3TIWzxHHBJdv8W1Zvs3U/0q/FbsoKA9Wq843bVNnfldI5PgElrBRCiEeA5F
	pq2nV1kbVqWxRONCgf62rO7txjVH2uHkf4QdW1GY/ImTHiLBDNLCzikFro6pbUCefqZmBhL8jxn
	Cxw8+QX+fesgWA/7G61/kY1ymrND7S+s10ShG0FI1Lo/CixUOpCjVWTD/3V8tbACcG/B4ovvHAn
	WY5C5sbLMzCY4vuHh/jkyYJ9vq4I70oWkUlQkESy9RzYr6PWTClrYtCVu91LJ3mj0NbmVwAAN0h
	TVkFBp7x0DIZLkcNdAkOlNO12xVKHt00CtsCqSVk+CskjKhm8PL2a/uKQRPfDdqExir6kMfabpb
	Yd04PaTEgFD/aiCFgLVB73RQSwiZDi05HJm7N8oVzpcLYoMK7s8oC/wUzIvB7xm8v+J9jBlgQOU
	ftb69o4CEkXRKWISGawIclxUdR856awSZGr6IDgrVQO2cBRHhIlN/6jIaS8vDxmKkQrIuePZ57P
	LvSHrURZG3uwsrBPuLr8GIsMCfGpxYtBtrZELQE4x07nBLpQnbpveUPCbjhMnRzYqFaXUAQWrPw
	C1Px8ZVvyPwcP3V2icEoiLFUsc2hJVHEJSaXEm5/CyWremuqFC2NSAvr1lucG8fIwdLkrbvooVt
	cpKRFeoU=
X-Received: by 2002:a05:600c:8b67:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bbeb6fbf6fmr295715125e9.4.1796747306415;
        Tue, 08 Dec 2026 08:28:26 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5? ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4d26sm32906835e9.1.2026.12.08.08.28.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:28:25 -0800 (PST)
Message-ID: <d9d3ca4b-76a2-4581-b34b-fbcdd2bb2c20@linaro.org>
Date: Tue, 8 Dec 2026 17:27:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v5 00/11] drm/meson: add a second RGB plane on G12A
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Maxime Jourdan <mjourdan@baylibre.com>,
 Chris Wilson <chris@chris-wilson.co.uk>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter
 <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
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
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_082831_277456_6EA39BEF 
X-CRM114-Status: GOOD (  19.19  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 17:10, Guillaume La Roque wrote:
> VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
> G12B and SM1.
> 
> OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
> Scaling, AFBC and interlaced output are not supported.
> 
> Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
> framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
> and devices-only suspend/resume also pass. On v2, a green 100x100 OSD2
> plane at (1000,600) was checked against a border drawn by the primary
> plane.
> 
> Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.
> 
> Based on drm-misc-next at b5a1ab58fb65.
> Built for arm64 with Clang and W=1.
> 
> ---
> Changes in v5:
> - Sashiko found an early canvas release on unbind (patch 9) and a clipping
>    overflow at INT_MIN (patch 10) during local runs.
> - Check OSD1 address alignment even when the plane is fully clipped.
> - Check the AFBC offset and size at framebuffer creation. Use the
>    superblock-aligned height for the G12A decoder.
> - Send the flip event after the OSD and VD1 updates. Keep the old
>    framebuffer until that flip completes.
> - Stop ENCI on CVBS disable.
> - Set up the OSD2 canvas before enabling the plane.
> - Link to v4: https://patch.msgid.link/20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com
> 
> Changes in v4:
> - Reject unaligned OSD1 framebuffer offsets.
> - Publish page-flip events with the pending updates and clear pending
>    OSD1 updates when the plane is disabled.
> - Link to v3: https://patch.msgid.link/20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com
> 
> Changes in v3:
> - Rebase onto drm-misc-next.
> - Link to v2: https://patch.msgid.link/20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com
> 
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
> Guillaume La Roque (11):
>        drm/meson: honor framebuffer offsets for the primary plane
>        drm/meson: isolate primary plane scaler setup
>        drm/meson: keep RGB scanout state per OSD
>        drm/meson: parameterize the G12A OSD color matrix setup
>        drm/meson: handle primary plane zpos allocation failure
>        drm/meson: select RGB plane registers by OSD index
>        drm/meson: serialize OSD state updates with the IRQ
>        drm/meson: publish pending plane updates with the flip event
>        drm/meson: release canvas slots after stopping scanout
>        drm/rect: avoid overflow when clipping distant rectangles
>        drm/meson: add a linear RGB overlay on G12A OSD2
> 
>   drivers/gpu/drm/drm_gem_framebuffer_helper.c | 116 ++++----
>   drivers/gpu/drm/drm_rect.c                   |  19 +-
>   drivers/gpu/drm/meson/meson_crtc.c           | 200 +++++++++----
>   drivers/gpu/drm/meson/meson_drv.c            | 134 ++++++++-
>   drivers/gpu/drm/meson/meson_drv.h            |  46 ++-
>   drivers/gpu/drm/meson/meson_encoder_cvbs.c   |   3 +
>   drivers/gpu/drm/meson/meson_encoder_dsi.c    |   2 +
>   drivers/gpu/drm/meson/meson_osd_afbcd.c      |  36 +--
>   drivers/gpu/drm/meson/meson_overlay.c        |   5 +-
>   drivers/gpu/drm/meson/meson_plane.c          | 418 +++++++++++++++++----------
>   drivers/gpu/drm/meson/meson_plane.h          |   2 +-
>   drivers/gpu/drm/meson/meson_registers.h      |   5 +
>   drivers/gpu/drm/meson/meson_viu.c            |  57 ++--
>   drivers/gpu/drm/meson/meson_vpp.c            |   3 +-
>   drivers/gpu/drm/tests/drm_rect_test.c        |  29 ++
>   include/drm/drm_gem_framebuffer_helper.h     |   3 +
>   16 files changed, 743 insertions(+), 335 deletions(-)
> ---
> base-commit: 215a33db83473a5e9826301b7648084d1568092d
> base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
> change-id: 20261124-meson-g12a-osd2-24b18a3c10c8
> 
> Best regards,
> --
> Guillaume La Roque <glaroque@baylibre.com>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

