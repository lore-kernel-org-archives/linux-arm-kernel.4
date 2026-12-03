Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671CB606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 21:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kbvadoED;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DFptfG3f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4n49K1U3TFJPrE4vrh2twLhBtj7Fg1cB4NCLWrpNVgU=; b=kbvadoEDdcB2W0s2z3Pf7JE7O5
	/HBQfnd7CT+9bM4yt90fNl+KiS35CR4eDK9WdpxsZjHjJfXh+P23GoEmK6cK5YSWksQWlTUIlwYsr
	laJbvrOPS1ogl2QWs9Dx0sNK21Elikqvt6ogkq0mDgoMN55xloRxc2wXrQ1IJnCE9tdaKssW+wSVy
	ocwi/5gjngPhxQwXJvL4varo3DKEhTjQyQHbDRe1wTHFg0AxUWnDd/5VRBhaUPDcYSEodBrHcLwvK
	44B6aI3ZTyZvzKshU2BVjmDnOLA21pWmgdR1Nz0WBxx6BxHnn9wsSiCzOQJej4w0kOVgffHqzUcp0
	zxgbIPcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCYp-0000000Fp4h-2e6H;
	Thu, 03 Dec 2026 19:33:43 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCYe-0000000Fp1O-0DUT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:33:36 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso201251f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326410; x=1796931210; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4n49K1U3TFJPrE4vrh2twLhBtj7Fg1cB4NCLWrpNVgU=;
        b=DFptfG3fkcacFYjYpIkfhBEv1PSYO26+HiPhqxYEMQD9nTzpFGMXQoGmRHEbkTplxH
         ut9Nxu3kdPtIEMQcWB2I+35GpSyLCqqJCS/FMk+SQhCgeS3IcBCa51R7kyUCXmtIVl1c
         MFfAjZMWPstnNRLVHnSoeMjlJKzN/uLoeSjdM5fIvS4C0hXGL9FoxEYMgMTZmdHclSvT
         ubkajv2qsJ8iiYN4utqawvsdYST/qA8AKlidORa7zj9a4gztdbb7IHmfM/eKqNlNWwue
         bG52fvGOaRCZSRlKGqQ1oBM9TgLmKrBKH10VjugWG56aeyqAwxMc+c6wG6fvvrEqjTZ0
         wyUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326410; x=1796931210;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4n49K1U3TFJPrE4vrh2twLhBtj7Fg1cB4NCLWrpNVgU=;
        b=Bo0OQjKHD1MZEF9T80nPcsfsyMKOmPGtUE8ERYqzIot0zFP8fplDUk4AQIiv7vwyg+
         QKGSUxTDs3yr1VgKqTs2AHBnpX1HOp+qpAGwUcNfeq4UHjAohWWy8eEBgzFGqvZebDZb
         JlShjuZwUbgsmE8VI9BmpWSC3Xjc2o1wmGsvEPxObmvon7aPVxRzC6QOcJoS2ZTcmPd8
         akA3QvUghC5GHDgIdx7AIw9rE0nxoELZWmV8TgOmm8PI1sXUvrFY5gUaWnSmT/qrFuOF
         Wjo7/Kp9sufzpJkqLwD9rNTtceNyl5CwPy1jIjjsQ8ywckr8rrAOEbEG6HJi8iG7u5uh
         oaiw==
X-Forwarded-Encrypted: i=1; AL+hErGIRMleJecdAfLodL8+DcqXxTY9/Ysuhuo+NXamqjWwpCD7xkEOEHl0FBlnDStWxk2/fpOyCU0SNus89a51PNLx@lists.infradead.org
X-Gm-Message-State: APuU4Z8QLe4uaZ09j+FMLz/C/yXPER58A1S9CBqXNQQhLozvTzpm/FLV
	M9bM2kakY/7EkxUXUbH+f3+wukyJqxJQ9+cDCGFJwspiYKNEqarIJeI9CQ0r0h1yJSs=
X-Gm-Gg: AZFdTZdG3jTR2NsAsY9TpJ5NxxLPJgoOjAjasq2SB0Fx/8eDlmUe0ljwu776d1DcR98
	h8Gwf4YmV4N46TzcSO5DuGRo/eOzXh7BiFWJDDOPpIe03G3+yMA0/iG6i8lxdHvIb7K0K1swCzL
	jWtLod4CUvNVi+Vnh7Bb1uNfiJnEVsUpdRcVM7EuCZ4bIjHVD8AJiAPSI/kKz8JEDclGBWFkp4i
	Bd9BEOBfJck1SFmXw8gZ4rbaT+FzSweIRJKgB8DWu54WH2o38/BOEaYg6suVbe2MOIi2mV5KNYh
	e7Qc/grCJl1B8sJM4QMyoWIlnkuB7vm3zOyt4K09v+HzadAlowSoB3Qx+L8h/TM+puHBJN1+5kL
	ay0LKW/PLZOieRuwQHqabgKF/XIOpkgpKjczFFlJaqGpBeGUED1gD1QrrfLv7m1UePg99WxN/cm
	nq4GbHR8Fewg4PZ5YRguSjsS+wDvw73MB3VEqQSKX4ERggwPAssF4/k9KOso/XK5LvLNI3eVC6b
	w05GurE8p0UatyLIc/JlxXKd/Mqlk8QoNKgsXEE8tPLpiN0fVZQCR/Q1MAd+VqMvfsvB0zfJABg
	ogm2MJt/hIfPbwewZmg1BvXsfaa7xxFuePs1YxPJyyB+oeKj8dOaLHXrakp2OKh4RcftTmL9v5f
	3WCZ6MnKM
X-Received: by 2002:a05:6000:29d3:b0:4a5:4367:dc84 with SMTP id ffacd0b85a97d-4abb400bcd6mr57837814f8f.18.1796326409781;
        Thu, 03 Dec 2026 11:33:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm892299f8f.34.2026.12.03.11.33.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:33:29 -0800 (PST)
Message-ID: <605cc69b-52e3-42be-8182-20347728ad0f@linaro.org>
Date: Thu, 3 Dec 2026 20:33:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 7/9] drm/meson: serialize OSD state updates with the
 IRQ
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <20261203-meson-g12a-osd2-v2-7-8a4a57d32e20@baylibre.com>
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
In-Reply-To: <20261203-meson-g12a-osd2-v2-7-8a4a57d32e20@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_113334_549872_7884762A 
X-CRM114-Status: GOOD (  18.03  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 20:21, Guillaume La Roque wrote:
> Use event_lock when the IRQ consumes the cached OSD state and when atomic
> flush publishes the commit flags, matching the lock held by plane update.
> 
> Clear the cached enable state under the same lock before disabling the
> primary hardware. This prevents the IRQ from programming it during
> teardown and prepares the shared state handling for a second OSD.
> 
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_crtc.c  | 13 +++++++++++++
>   drivers/gpu/drm/meson/meson_plane.c |  9 ++++++---
>   2 files changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
> index 71efaa58c183..70acb034b812 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> @@ -168,13 +168,16 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
>   {
>   	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
>   	struct meson_drm *priv = meson_crtc->priv;
> +	unsigned long flags;
>   
>   	DRM_DEBUG_DRIVER("\n");
>   
>   	drm_crtc_vblank_off(crtc);
>   
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
>   	priv->viu.osd[0].enabled = false;
>   	priv->viu.osd[0].commit = false;
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   
>   	priv->viu.vd1_enabled = false;
>   	priv->viu.vd1_commit = false;
> @@ -193,11 +196,13 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
>   {
>   	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
>   	struct meson_drm *priv = meson_crtc->priv;
> +	unsigned long flags;
>   
>   	DRM_DEBUG_DRIVER("\n");
>   
>   	drm_crtc_vblank_off(crtc);
>   
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
>   	priv->viu.osd[0].enabled = false;
>   	priv->viu.osd[0].commit = false;
>   
> @@ -208,6 +213,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
>   	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
>   			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
>   			    priv->io_base + _REG(VPP_MISC));
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   
>   	if (crtc->state->event && !crtc->state->active) {
>   		spin_lock_irq(&crtc->dev->event_lock);
> @@ -239,9 +245,12 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
>   {
>   	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
>   	struct meson_drm *priv = meson_crtc->priv;
> +	unsigned long flags;
>   
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
>   	priv->viu.osd[0].commit = true;
>   	priv->viu.vd1_commit = true;
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   }
>   
>   static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
> @@ -333,6 +342,8 @@ void meson_crtc_irq(struct meson_drm *priv)
>   	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
>   	unsigned long flags;
>   
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
> +
>   	/* Update the OSD registers */
>   	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
>   		meson_crtc_flush_osd(priv, 0);
> @@ -393,6 +404,8 @@ void meson_crtc_irq(struct meson_drm *priv)
>   		priv->viu.osd[0].commit = false;
>   	}
>   
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
> +
>   	/* Update the VD1 registers */
>   	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
>   
> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
> index 4d8580263d36..ea198582ebbc 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -413,6 +413,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
>   {
>   	struct meson_plane *meson_plane = to_meson_plane(plane);
>   	struct meson_drm *priv = meson_plane->priv;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
> +	meson_plane->enabled = false;
> +	priv->viu.osd[meson_plane->index].enabled = false;
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   
>   	if (priv->afbcd.ops) {
>   		priv->afbcd.ops->reset(priv);
> @@ -426,9 +432,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
>   	else
>   		writel_bits_relaxed(VPP_OSD1_POSTBLEND, 0,
>   				    priv->io_base + _REG(VPP_MISC));
> -
> -	meson_plane->enabled = false;
> -	priv->viu.osd[meson_plane->index].enabled = false;
>   }
>   
>   static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

