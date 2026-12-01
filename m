Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B779606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TXptdv1q;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yN3GOaxo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qmX1nuDJpKtOEZe6dT2v1Dg6R+iv30OE8hu+LbGsOBk=; b=TXptdv1qL3uzMIb6bEOwJdeeQn
	NH22mIWL4tOjzx/svlwLtqmie4pQhqB7ZxAmmefjrYt8qUumSEW1kYhNiBH/vUCttczQWC37ldwf0
	nEuhjaACJ9HPh43AgXXTxtpxSCp3QRPlAmEjPOnL0S1fer4Q0QNCajDTfsVXOj/e0nAWsi0zTUYmK
	KbBhcZLKziVeLLEO3tZo6x+4AzxTvs7bLIQpi9NT+xFw+ou8tpiE5H+DRDz5gOisR2TT90bqnQji5
	V0FFtDXwsZxJKgZPrisn/yu3Rqe+mDJHMdER3r885+rpxRsaX5UDK+VobAGMUnl3QKcNzDjsqURUg
	RMJQK60w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7S-00000006yrb-3gYi;
	Tue, 01 Dec 2026 08:21:49 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7Q-00000006ypw-0Z21
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:21:46 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so8828077f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 00:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796113302; x=1796718102; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qmX1nuDJpKtOEZe6dT2v1Dg6R+iv30OE8hu+LbGsOBk=;
        b=yN3GOaxofSLDpJHOrfbMgUm5dh+gnofB0EarUsCd7YhPHcS2A+zL1Swp7V/GEp9WLM
         BYDEoaVZ+nacEp59v4HEh0NDiSVQR4FD8zXE6Kd46WpR8lwZFS/ZgfB9ETCR2p1TY49+
         jwVQGAQ/YlkisslFWwEFeunhnDkCCgFQDr1hqx/b7RdAuuyY9c7h0X/z9uvBvThB3rbv
         PFL6g5YsRsDLfbsfWPBDzOcT3Gd60ggkAdRkXV64DdhfQoyGoMJAGbq4OwTiTKqWS30j
         h8InNgz6fKzyaRHvuktfsPW0gpqpxhq7fTybayu40ocg9CS9jBLL2GSLha6ynsGUh6HW
         z/kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113302; x=1796718102;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qmX1nuDJpKtOEZe6dT2v1Dg6R+iv30OE8hu+LbGsOBk=;
        b=L/aHG52Ps12AUfeweDMEqCECfrKA3FpYa6279DBH60CoNTMojARjN8cOZ/RwWg1+Na
         veL8WC/zVHWbls5vpUH+FfZ9YxedQBo2FdCTW+cLy9gvnuK1BfGfExryK8GNqZ6bKofG
         K9mXDG6veymgCu7i36iTTF8EztsEKN7qnkXnX0IuCeiwZEzy0FdunkZzrVYJI941KMXY
         gibh0b6+cYFtolbyeDxNdT6rHXwXYKTy69Ct/gijsxIrzXyC1bC+SD+2x38fhFh2qIAJ
         lChe30d6caPt75L0zooD/l4uTKgyYavDu5/Iqp0AURibuRdOt7WiQoszxTr9R/2sTted
         VLQQ==
X-Forwarded-Encrypted: i=1; AL+hErHJ7kATSrvD+/55dIcgCSSdX4z5wmIvgqfAA/l+QicDXgikNhLiBw8L4sc7HrpWTHob9Ri+yyM2ObQvq3os6ZQg@lists.infradead.org
X-Gm-Message-State: APuU4Z/PrRlBciTEr2dd8eYMifU0uvT04UXI47pGRfqGIuuzu5eYoDVL
	KKPM5EDYWkfZHzez3a5hy0dBNvsFWoVxbSjzJJLAb0Vtx9jERUEs3zP78VBqX1GOFoQ=
X-Gm-Gg: AZFdTZd9mbdlHNfLu2+6eU5IUPlca8XbQuRjZW1dTkyzpPbJUEerHN5v7aPXGNqGU6U
	r3/UUZbYxETo7hXj0/zmks5GUtWK/Pmht+aiXQpD6oyi0uvzQldfxLwXyzINX1LsnUe//EY0Yhg
	AjyUl/pvvo277jzm6ZgHddq1f7z5B3wk0MQVGjYvlqwEb/et5j74bT7Q75csXoAU8d5X5dFKqii
	ZJXpcokpIyZzvc6rCUL/e68VZECeb758TFfySxiATG+ctWdAfiKc0MzaHH/+OF5w1HS4HOh4ztr
	LWs2jWs5OUP7+2jieniIceg1mwXNV/1O6PnNanoFUuIaHleUTpcfasFbb7UKbM9E8elARFoxmdV
	w+xuZorLVp2GGeSwS5brsO9JNNKFEXfbl6w7BKCMU/SL2pmVGrKo9+W+78TE7cBuOJjn8goQNXA
	8q5llMWqsJ7CDfOyegyOYD1FeL73Qt/+7UusUCSxmekJmsSKSDOxDPKssdM9E7QLO+4tieI8wGs
	htjdzF9YXB3wOf+Y1O4kn3USHtmvojr2yfv/47mun9MihLmcInDEP1IEfW5DP5NzM4R8L1VSA44
	P9eMt3rNBiU/NtqxAjfMxGNVEgkCHVrxQYf8oCCtUEOe2/V/cO975K8wxg9It/whLrCZUsIi7Aw
	BkUYsADg=
X-Received: by 2002:a05:6000:454f:b0:4a7:518f:bebc with SMTP id ffacd0b85a97d-4abb225e981mr48821935f8f.25.1796113301823;
        Tue, 01 Dec 2026 00:21:41 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8? ([2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm67490582f8f.38.2026.12.01.00.21.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:21:41 -0800 (PST)
Message-ID: <7d819864-6493-4fa2-8455-47998ef78bda@linaro.org>
Date: Tue, 1 Dec 2026 09:21:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 1/8] drm/meson: honor framebuffer offsets for the primary
 plane
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-1-aa982300c20e@baylibre.com>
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
In-Reply-To: <20261130-meson-g12a-osd2-v1-1-aa982300c20e@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_002144_222025_E59AD9B1 
X-CRM114-Status: GOOD (  14.38  )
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

On 11/30/26 22:57, Guillaume La Roque wrote:
> The canvas and AFBC decoder use the GEM object address directly. Include
> the framebuffer plane offset so scanout starts at the requested buffer
                                                                   offset ?

> within the object.
> 
> Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_plane.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
> index 76eb8b80ad8a..639234d2f9d4 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -368,7 +368,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   	/* Update Canvas with buffer address */
>   	gem = drm_fb_dma_get_gem_obj(fb, 0);
>   
> -	priv->viu.osd1_addr = gem->dma_addr;
> +	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
>   	priv->viu.osd1_stride = fb->pitches[0];
>   	priv->viu.osd1_height = fb->height;
>   	priv->viu.osd1_width = fb->width;
> 


