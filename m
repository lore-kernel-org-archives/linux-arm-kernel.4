Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8FA606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=11LxdSX6;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lCENXZP1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ysRKuMElvL7/Gn0HRVCGBigKJq12Q3LCyXs8QCOicnM=; b=11LxdSX6deihV7yswsuiA6Y1g2
	ED6ANy67Kb93DzjB6xJjYpj5Wzl6Fr6GGCGtYNWv9WACdkSImMzK/WjcbNtJ1gWB6fhPzts0t0p3t
	KNF2jCzsdlOT3CEkxRoKqBQm0RkrggL6uGvqmgiHsU0R8Wqt4kfcgXqrN/0CUdpPjbw/fk1kTeCuh
	aLuQA+Zw4wWzYSsM+LjwJKKnCmrdhSVHIeImdpBOqnVypZlSsvz8S5nj7xG24kw6oTysBefLkAn9Z
	X1YAPVaazjhiCZZqMKl/A8Z+4r0Cfhw3kEjSXobwgwFL4F24mIA4UlpH4DUZxmgPlRzQUYzq2LyGN
	n3VzAKHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJCG-000000070H6-1tPU;
	Tue, 01 Dec 2026 08:26:44 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJCC-000000070GF-3PMP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:26:42 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso109434595e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 00:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796113599; x=1796718399; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ysRKuMElvL7/Gn0HRVCGBigKJq12Q3LCyXs8QCOicnM=;
        b=lCENXZP1g3pNusY7k/q1P6J5SyUYVObWAzFXIGx7phyNCnE4Fs6jS7ddxl8E9YB+pi
         385/QYYe4uXIp3ajkmWfkITqGg5fKxpdHAPf5JogcBwyW1cWSisb7dvl+hnRP1JPuSpu
         3scpuj/RIrGAz1eDL1wn8cWDjoV6LubIQIMj5mn7D+rPYMvwZbjZqofc1wL5m7PMb+pT
         4FT1d0LJjSkLA5JSIqelVD/5sMjNRm2rK0LE7ZwWe6LzTkXxh6yK3OGWpZ9v7RXhl61X
         yuQJTjeKwU5Y7EFxp7eZu+6NpkCVbcez8tk+d9ONTmk62yQBf/2DJRtRKgdDXSSE63DY
         yYYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113599; x=1796718399;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ysRKuMElvL7/Gn0HRVCGBigKJq12Q3LCyXs8QCOicnM=;
        b=NoLzAf2VET5ELQoAEFLotFWwBLkTE9sIgdB90b4XP/cvE77WU2O101b6ukvbdyPFvY
         azuZKlPtbsgBo/OMTsPbcPzHHHFUIQrVq/C0agFb5STM9xW5M8flIzhiQaoBdUD5oclR
         mW8CjeQGgKO2THVQw9d6ML554ukK0Uyr/v9blxWljrnZ/eGpW6GDGqPc0HVHfZkUNK98
         Uyg4k2mpdVh02Ri0XI0+48g0RPt+pX6VUHtidkOHxdAr22H6WM8W3hdivZAPRx9iDb73
         Z2i79Nqhu5y/9TAYtuLewb3ebt2yFQLSxCjfcG/bfRMJfIrG0FfI6r54mOshDfb6YdKT
         cmAQ==
X-Forwarded-Encrypted: i=1; AL+hErH04FBEfwbHV4vEBEwoQto263mrEuzjuIUHiYAYyLW3gYPAJOMjTRBsHu5KQmUsvkJ0/taJbD5CRIzw5G6ZQyL9@lists.infradead.org
X-Gm-Message-State: APuU4Z8L+hnVvoEZlhjcEdWDvG+rFRRcWZtct8EbUShOYcnDzdpt8T5x
	pp83ZbBBhRj4oFLWbLlZPnWLruBySIKra/qQ3lNXxXL3pP4l4p8LRJzjDxoQi12uUgc=
X-Gm-Gg: AZFdTZdgmhQpXshjeTFE//kd527N3cv7Th5Cs44eaQWMPfDdivQOD8UdjxsbfRmbLVc
	u+aE0TpZ7X8qeHDjQZAT1yS/BGXrJ0RN6S4ivhN2sPnRNnL+NgcoGTSo5Ml9eEo7K9t/FI1O9Bb
	Aj98ZXvioNeBvyZ4Hkp2ODen1hj2follMYnt0v3ahC8eCVvcq2/tZaq30ZgMF5ry4qhEdkArBdP
	VShUg2BH2DDQ212F999yS7aOvUuf2VrP+WSAhIIfUOsmWt586IJqV49tm8Jsawz50ZQSoVBReCL
	If+t3xZlC6peqwLSoWB/e/AmAvxyrUFMgHLQF8lek51jq/mnVfqdUpJeSrVZ/jAWWtqt1mVQOMI
	/TuF24LXkEabMwq0AjlCqLi1WhnVqIbTpFkJZZvkAbLvU1y1n7DYS6ZIIHfz2+0vwRV+EYJzVKO
	Zd8XIaDhD6cDjAsDLG2BR/LA8YNQ8LTgDUzndsfK/J2OxJtK1LU1y/Tk8oi0F3IjAE7fDPsfhMw
	UNIsn+tQS8FmnxWNUMdxAgy+rYn2rMcsS7FZZoFYzhsGfFvmTeJhgCl97aC2xdBWb4TaoBY3CXY
	xEFjj6VU8K6QwoJUJVI51tCMA75ndISFifb0TMAPMAVfQdEf2NsgEOok2jAStTJhsR1m7c8bHaE
	a2XpKiRc=
X-Received: by 2002:a05:600d:8449:b0:4bb:8e95:8ce1 with SMTP id 5b1f17b1804b1-4bb8e958ce4mr533759945e9.23.1796113598711;
        Tue, 01 Dec 2026 00:26:38 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8? ([2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm510798905e9.3.2026.12.01.00.26.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:26:38 -0800 (PST)
Message-ID: <39ecfb60-c790-4bbc-a45e-65035e8e8a0d@linaro.org>
Date: Tue, 1 Dec 2026 09:26:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 5/8] drm/meson: handle primary plane zpos allocation
 failure
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-5-aa982300c20e@baylibre.com>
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
In-Reply-To: <20261130-meson-g12a-osd2-v1-5-aa982300c20e@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_002640_886184_0D0AFF3B 
X-CRM114-Status: GOOD (  15.41  )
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
> Return the allocation error and clean up the primary plane if its zpos
> property cannot be created. Otherwise probe succeeds without the property
> that describes the plane's fixed stacking order.
> 
> Fixes: fd311d880c76 ("drm/meson: Add zpos immutable property to planes")
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_plane.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
> index 3c73fd678fb2..1c65aedd3926 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -575,7 +575,11 @@ int meson_plane_create(struct meson_drm *priv)
>   	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
>   
>   	/* For now, OSD Primary plane is always on the front */
> -	drm_plane_create_zpos_immutable_property(plane, 1);
> +	ret = drm_plane_create_zpos_immutable_property(plane, 1);
> +	if (ret) {
> +		drm_plane_cleanup(plane);
> +		return ret;
> +	}
>   
>   	priv->primary_plane = plane;
>   
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

