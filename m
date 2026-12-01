Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F749606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HSQ0hrAO;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TX3fqt5K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A6l9+/3otAYukGRUDWR5QKHXK54S2Hf6P++jsETTVKQ=; b=HSQ0hrAOsumpfb3wFOtmL6GoSR
	dfTkOmICiIuSj4HX7EPSK1xFadE2qlYhjnppTolrMBsDxdImef/9OUm30QbuLtf+8/KWJFhmBDfEF
	8vcjF9A1rvD9M+BcMKRtqN9qEYoCrQgnIGJRPnM2C/pFdMQ7DcIrrh2aCJpGDOwRQJUOpUl8HyA1S
	5xWDopiX/CB6ESIHy3gMY0XX1N9PRo61KufQjDw6S8R6rCmW4TgaJkTeK3HfbNikizD5Sx7V+Inb4
	7Tj6gmGkPKKOyYR+tr1HdG8XZZgSreocMH7gHnVgbSBe79oEYu6TXrxDzQAQlnIM+zub38x3Lgj7A
	n/ZVXZAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJEC-000000070YP-046W;
	Tue, 01 Dec 2026 08:28:44 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJE7-000000070Wl-3xND
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:28:41 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so53473245e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 00:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796113718; x=1796718518; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A6l9+/3otAYukGRUDWR5QKHXK54S2Hf6P++jsETTVKQ=;
        b=TX3fqt5Kj8HhCQbHU9JjupibkkkZ5yY5CUxc+772SPtduaC6ezdgEkZ5Oa4zGICXiS
         kLfg+d9fOiDxVibbPe9xsa2DA1V93hHRyazkMEDKBgv968vIm7inbRNhJrSd7b7Jl6Vd
         P6nheSKZDec45bcNcPxbB/FSUwcUnW2g//zSkXccaFVvfNJ6EgDCn5c2DqQTBaNYVFtb
         1TdR8E8O/t43kcQqnyeroLjBk2lzBF7HnLtD73t/Qfixu8kfZXwksc4Q5VvA5zRH3aTy
         RJp12SIyMkKrrK3ykVuBSGSuIAgJOkG5mgsOOenhGz0a0COpqgPINXw77Jv0NmgiytdM
         9ONg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113718; x=1796718518;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A6l9+/3otAYukGRUDWR5QKHXK54S2Hf6P++jsETTVKQ=;
        b=r//C1CBdxsFx4it/MD8hTHQvsoHkjdCiDKq/CsgN0cfykT7yCIRtgYdYEgNnP/OhuN
         gcoMvHXzrnrB7W0eMq0UD+UK8hTVI7nrIHGebZIZSW8C/EYqTYMzh9QshvnsdbkIxmh3
         OK19fzL1kc4GuzGjVWy3MqjbUafEoj4ppjvahPcG2tPN46iMuf9k8ej23wAwyb2FMkVG
         lk6F7W0JTbqjtnNyF+sQ4dbrP58zfhYJqpWgRG8RiK6a8WXwDLTysRJaubWf39U6kpXf
         NkOcEnEJjJcBRrkVXSSYpJVZxULuEJYnczRCDUM98og9lyTYMPK5D6XGB9YIsI/y0TMZ
         UiAw==
X-Forwarded-Encrypted: i=1; AL+hErE1KJHgaoqmoujXgiDQ5rOJFf36OX7pcJcz+I2oyxTDmleE0efNpzmnICWilxmfx8/ewzWGSffIY4qQGwVJiUbZ@lists.infradead.org
X-Gm-Message-State: APuU4Z+xAE2RhVizDUZMTmX1uk5r9LWRv1Ug+o+Wb+OMXwd9zMyRfqea
	er4jfv4UkdKWnEnvEcdxYMUNn0mTZXnOCI6/LTxUsW2JB3Dt/2FyzBTRtae729RlewA=
X-Gm-Gg: AZFdTZdOICXWG+dlTfBWeRZ+NH7iXu2fMVh3eiJR4Iq7XVvBUW04/h6YCtYFcgFBXfw
	t5l6+7H22vyKnUM91hzRdm3i8jJUY3HfhxEgk7gvDKqySCNA020dTf7OiLNbpY9SiY4qESxkm1b
	vdKslNkGgYhGCtnihMwfWLENzS0QHSkOH2wp09U/FADJxUOaMTszXDsqkIQf3Q5miD2KM8uIX2T
	XMTJWZ+Uud8A5q9mFDNgLXylWaZjIykmQJ4NBz508+bkh+6pAvoJI7S1ElBiLjWLb4FIqtnGI0R
	3F1Tkjog0QpwpAaqMp9DcFzdMx4ZJvFdDTMhR+1+tZYQOH+2gxiKGQS088efQAazZfdg5zf3JP0
	SbLRo5ksUoLbvxw1WewlDD1ej7Wf6O8Tg3/cgGSckfuAugW+ps420H/5J0qXYuRS/bz84tZ/yWw
	zC4lx5LZ43yYFNB0nVM0o6x78k11ZI+K4aBmKHaPCrUXwnmpF2vnzLAPuIpoqmCjgl7mLf18qX5
	Iaqq8NPOukHk2YDKtzEClWpUB6gjCvpDe2ZbekCzqG3wu9vQ1/tI6fyi4lPWh8GSR2JMXvkdn7W
	ChfZACxJZUJgoHJtt8J+BfpiZllXi312TMnoN5vPHwwouNX0sTjmPnpNGFjWIq699hPwb3hLiHd
	mJs3yORoi
X-Received: by 2002:a05:600c:5249:b0:4bb:665c:a078 with SMTP id 5b1f17b1804b1-4bb8893a89bmr728686575e9.28.1796113717984;
        Tue, 01 Dec 2026 00:28:37 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8? ([2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm572016165e9.1.2026.12.01.00.28.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:28:37 -0800 (PST)
Message-ID: <b43c8837-66db-4ef0-88b3-5407740bb77c@linaro.org>
Date: Tue, 1 Dec 2026 09:28:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 4/8] drm/meson: parameterize the G12A OSD color matrix
 setup
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-4-aa982300c20e@baylibre.com>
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
In-Reply-To: <20261130-meson-g12a-osd2-v1-4-aa982300c20e@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_002840_014102_2B9C825D 
X-CRM114-Status: GOOD (  15.88  )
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
> The OSD wrap matrices have the same register layout at different bases.
> Select the base by OSD index so both RGB planes can share the CSC setup.
> 
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_viu.c | 32 ++++++++++++++++----------------
>   1 file changed, 16 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_viu.c b/drivers/gpu/drm/meson/meson_viu.c
> index 2716d970fe8c..eb6a6f44cb2d 100644
> --- a/drivers/gpu/drm/meson/meson_viu.c
> +++ b/drivers/gpu/drm/meson/meson_viu.c
> @@ -78,32 +78,33 @@ static int eotf_bypass_coeff[EOTF_COEFF_SIZE] = {
>   	EOTF_COEFF_RIGHTSHIFT /* right shift */
>   };
>   
> -static void meson_viu_set_g12a_osd1_matrix(struct meson_drm *priv,
> -					   int *m, bool csc_on)
> +static void meson_viu_set_g12a_osd_matrix(struct meson_drm *priv,
> +					  unsigned int index, int *m)
>   {
> -	/* VPP WRAP OSD1 matrix */
> +	u32 offset = index * (VPP_WRAP_OSD2_MATRIX_COEF00_01 -
> +			      VPP_WRAP_OSD1_MATRIX_COEF00_01);

You can simplify as:

offset = index ? VPP_WRAP_OSD2_MATRIX_COEF00_01 - VPP_WRAP_OSD2_MATRIX_COEF00_01 : 0;

Or define:
#define VPP_WRAP_OSD2_MATRIX_OFFSET (VPP_WRAP_OSD2_MATRIX_COEF00_01 - VPP_WRAP_OSD2_MATRIX_COEF00_01)

and:
offset = index ? VPP_WRAP_OSD2_MATRIX_OFFSET : 0;

>   	writel(((m[0] & 0xfff) << 16) | (m[1] & 0xfff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1 + offset));
>   	writel(m[2] & 0xfff,
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2 + offset));
>   	writel(((m[3] & 0x1fff) << 16) | (m[4] & 0x1fff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01 + offset));
>   	writel(((m[5] & 0x1fff) << 16) | (m[6] & 0x1fff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10 + offset));
>   	writel(((m[7] & 0x1fff) << 16) | (m[8] & 0x1fff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12 + offset));
>   	writel(((m[9] & 0x1fff) << 16) | (m[10] & 0x1fff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21 + offset));
>   	writel((m[11] & 0x1fff),
> -		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22));
> +		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22 + offset));
>   
>   	writel(((m[18] & 0xfff) << 16) | (m[19] & 0xfff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1 + offset));
>   	writel(m[20] & 0xfff,
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2 + offset));
>   
> -	writel_bits_relaxed(BIT(0), csc_on ? BIT(0) : 0,
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL));
> +	writel_bits_relaxed(BIT(0), BIT(0),
> +			    priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL + offset));
>   }
>   
>   static void meson_viu_set_osd_matrix(struct meson_drm *priv,
> @@ -426,8 +427,7 @@ void meson_viu_init(struct meson_drm *priv)
>   	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL))
>   		meson_viu_load_matrix(priv);
>   	else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
> -		meson_viu_set_g12a_osd1_matrix(priv, RGB709_to_YUV709l_coeff,
> -					       true);
> +		meson_viu_set_g12a_osd_matrix(priv, 0, RGB709_to_YUV709l_coeff);
>   		/* fix green/pink color distortion from vendor u-boot */
>   		writel_bits_relaxed(OSD1_HDR2_CTRL_REG_ONLY_MAT |
>   				OSD1_HDR2_CTRL_VDIN0_HDR2_TOP_EN, 0,
> 

Otherwise:
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

