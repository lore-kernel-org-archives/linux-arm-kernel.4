Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE15606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hXV54jcq;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=G367VSKo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yf2nFkDWWYtDZasO0POAG8tilfFXGwlCpxvdxAOhaGA=; b=hXV54jcqLfqRds
	u0hVzvD7o5DFt86bzizLnTVVhhZuY+Si07RPRFaKeXYn+KiPRHwMw7RrKdCvsBMRkhp1JP+0EbpES
	x5bJeeIfKuCemaquE+RZjljj3vkbXZr4vzQtOo98/weoSr2l1GTIrsqDvIJwPu/MPfClBKXMJ6d8/
	pykpFDypwzJihJVGM/AM9R8zrl2PCXE+m/L3XW4tTJ6HfktYvCEEOoAnMsNUO64286ZPnU4NDrcFa
	T+nWHrlSdo+Gxh8k5PXcYfsS3QsksUS2X0PB6VuBqDlFd1N1eayU7iUhGYrANrN/d7u1u+VcfRP4n
	/NhKNMi2oKxpvj6vtyBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYivW-0000000BNLj-46uJ;
	Wed, 02 Dec 2026 11:55:10 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYivR-0000000BNIC-2e8N
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 11:55:09 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso12932895e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 03:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796212502; x=1796817302; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yf2nFkDWWYtDZasO0POAG8tilfFXGwlCpxvdxAOhaGA=;
        b=G367VSKoXLlET6MjBvyajcBY9IA2epRHsZ97Q3J1vaLc3T/Ehxp/BknFjUPjPu71uO
         yCDEjfGZrZkmRnwTaVu3DqtXmzTzEynfao26npazcn0RWUT56S75UhjrSvVQbb7yNds8
         ZDOXEuc5JWUyOoHCGkKpxuZ/yDdfTlZlZ5zGOLst6qn+qCT2bcPC7VOn3lXrxxRT0eIe
         /OAz2wga9mrCNxjmiodzsDWxNUs9God7qaccrj6N1W4rCxAr+OBRWFPvykugGqih0YwV
         89eMLZDAYQ7FHChaM/E21SVYSTGNVXm10FsN9uD0uH9PoeAlgXCcQReBRC6XE//H3q2i
         HsMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212502; x=1796817302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yf2nFkDWWYtDZasO0POAG8tilfFXGwlCpxvdxAOhaGA=;
        b=K5L0w88d90mcnssTi1DYCvq9UT0BFn4p6M+kTmVzFIQZ15gPYw6L0GBI+mJP2u2iAr
         Iq5X4teGw5JUa8avcGNAKCuVcfY8LKlplvInj5Gkdeu/hdBd2m0rWgwrV9nOi58QDT95
         FNo99oyodFMRp/6qdEJbU3RmxHp5eepI3r70eHh7qGRFPf8jTcwRHPzv16ZHRjubuykQ
         0Rwe6kgdrpCNu7WDgu5ClWRzSCf46TLHFGkEi6e0RXwY3hSi/4x/qHUClz3h09c/+2Qh
         Yy3uS+03oIJhnsk52tOst8CNy3f0cBn+xaqqxPoJsKKw9FP70KDDw3XJkWbGC3sMzrT6
         xYoQ==
X-Forwarded-Encrypted: i=1; AL+hErGGgHbLKyXTTqn+NKXcKTkiVUefLwzaXuC/qCjeEEeMPeR8zpUVVpfDY/3yjeEwtBrPWHPmx3321264W3QNU177@lists.infradead.org
X-Gm-Message-State: APuU4Z8FLAfbkzDpU++ZCIGqWEjyS+rMnIKcxfpfZ3L+eMwmkvTxP1Iy
	vEk1E0Zuhs5rfj2WS+uzo/wPPNVrV9Rgyvba8ojkODMAZxklZz64TKVB78R002/OuRE=
X-Gm-Gg: AZFdTZd5bpcUFL/3g5TaFx9SrqD84qA1XoztPeUrNkmHSUkj7AJyuWGTKYs5HKhNCG3
	a5nGBvOh6mnHxKDMmXxKq37ZZZOnzjqQ1TL9DkYHh4L5nEvK7rqB3RBTjk4dHwHqyOn0XwRRZqL
	E5QE+Csvj4suO5q9daZERGSn9tw6T/UgWPK5DlTDBLEus1P+0KL5mk7px/x1XMfNG5IXhHG7JxA
	Rxyh23rqF3Nw3daqZRPnS8EMotWcUS0v24g2sgHIgoVcG4BhhuC4QjChPfFTTiKBE1R9elHDHLM
	gaJCrW7kdsuHGa92vLGJGY2QOSsSfDlD5FZKiMBFRfnkv9gUcnhPdMWujIEGZB/IOFznijT1/kL
	lH5YENIMOB+Drn9sfVUoLm6pYcaOwdObOsR8gFG24Dapaxyanf46fEqruexOQrgiLup5E5SkZ19
	ziVOckBjoW41IlC3o7UpV0IxwWTc0DcpGV8baeZ2IAmw6FqLH2+ckIHhvv4PXU5FKN1A61sUR6b
	hlToRQ5LzO/uqf4A8BpHgCWN8lWQTzWFkGPKcVLXCCN06hTeMPyxtJS/ZURqgHhA5fGvJI+F4e+
	Tpt8OhT6+hgq45POlQP6SXXzfvHTEfNvP5zu2X0xCQXT9uZhuNNln8ECIrzipsNrURubwf+t6tA
	LD/rX2plzqAriX8dLq/5iiJMJ5HU=
X-Received: by 2002:a05:600c:8b76:b0:4bb:b796:66f8 with SMTP id 5b1f17b1804b1-4bbb7966874mr297087275e9.21.1796212502329;
        Wed, 02 Dec 2026 03:55:02 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda? ([2a01:e0a:e50:3860::642d:5bda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88f148aasm442082765e9.0.2026.12.02.03.55.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:55:02 -0800 (PST)
Message-ID: <06626b18-e2fb-4551-a079-2d0f78a30e4d@baylibre.com>
Date: Wed, 2 Dec 2026 12:55:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/8] drm/meson: honor framebuffer offsets for the primary
 plane
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-1-aa982300c20e@baylibre.com>
 <7d819864-6493-4fa2-8455-47998ef78bda@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <7d819864-6493-4fa2-8455-47998ef78bda@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035506_001653_80D57096 
X-CRM114-Status: GOOD (  12.66  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 01/12/2026 à 09:21, Neil Armstrong a écrit :
> On 11/30/26 22:57, Guillaume La Roque wrote:
>> The canvas and AFBC decoder use the GEM object address directly. Include
>> the framebuffer plane offset so scanout starts at the requested buffer
> offset ?
right i'll fix in v2
>
>> within the object.
>>
>> Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic 
>> Controller")
>> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
>> ---
>>   drivers/gpu/drm/meson/meson_plane.c | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/drivers/gpu/drm/meson/meson_plane.c 
>> b/drivers/gpu/drm/meson/meson_plane.c
>> index 76eb8b80ad8a..639234d2f9d4 100644
>> --- a/drivers/gpu/drm/meson/meson_plane.c
>> +++ b/drivers/gpu/drm/meson/meson_plane.c
>> @@ -368,7 +368,7 @@ static void meson_plane_atomic_update(struct 
>> drm_plane *plane,
>>       /* Update Canvas with buffer address */
>>       gem = drm_fb_dma_get_gem_obj(fb, 0);
>>   -    priv->viu.osd1_addr = gem->dma_addr;
>> +    priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
>>       priv->viu.osd1_stride = fb->pitches[0];
>>       priv->viu.osd1_height = fb->height;
>>       priv->viu.osd1_width = fb->width;
>>
>


