Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12709606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aKwN5YrO;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zlFuWIqC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s52XaDH9KCBfFS8kOPLc5LlbqUYQqCeC7UzuYyxDWa0=; b=aKwN5YrOGnh8bZGmVUWl7a+oj3
	MB9GLPNYAb7WdwfgsqBjLgpeLd6eO1hLPE/BxYUaX3c39M3KDqltyQWuxpQ/bQm8Il47WqhKNuF3Y
	nOnJYleWjVpEva6fBbj0oDTUPlDzKYNX3qVD6xtQgz6RWgMKLUPWlHk2oK2kOyHnPp4CK/UzRNTdn
	ihGCxCieomUGX8RqeRwo62ARD06iADRJPRyuLAetKE8i41j+01I4k5dX3Vn3mQG6JNIDPKjdPF0MN
	PLvGSGCAWh/7B14bzPj7gUnHYps0JAd9qGZXLLHbxwFGVulrUtTAe4mL0d6an6kYp8C+7yQ0efOYM
	me/4JrZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYfO-00000002kS9-30B2;
	Fri, 18 Dec 2026 14:10:38 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYfL-00000002kQr-3FWP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:10:37 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso695225f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797603033; x=1798207833; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s52XaDH9KCBfFS8kOPLc5LlbqUYQqCeC7UzuYyxDWa0=;
        b=zlFuWIqCTHTz3uz7UvfMyN9UkxeQfhRMxbV4WD2RUCs3OPbvm2lwFDxf2IPOnqM4Ws
         0FbWai0hf4XESjbCz6UBEppolxB1TLVjslAaj/m5EzL6pzN9YzHRUDrHE3GIJOzKv6LO
         ecG7xf6RvZ6EAweAn/Jz0EiGB3GrV8ZM5T5Q+xpfPUfyNaJ+nfjZFpAQ8h01u+w2n+Le
         th4wqLRbA/RiHFlKmkg3zav+uGzxaDvtGh0iVJeZA5I31P56+vIlek9VDSv9WnpFjwPD
         79sGZDK3/Z9DavLiqXFcXonvVqvVv4P57WLdSsCoAXidiVrx2K5GmsyBp3Zcwz5oNY/C
         cRHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603033; x=1798207833;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s52XaDH9KCBfFS8kOPLc5LlbqUYQqCeC7UzuYyxDWa0=;
        b=yLRGWpwuwnkl6yna3RTZC8AxT6bTOkjYjCYbUaqvSjQ+Hwlu8Rbmnw+h/NseGKoI+V
         Kx/cg08F3am53HpuX3ee1ov5VjfWNjxI+Y8qjaySgR+8OycqRWCzfpv0MjhM8um/fJhL
         RjDvmmFUkt1nlwoImaGeKeEc0R8n0EBbWQU1P73aoQFv+tuWYwJyFJYnUJ5SJHYb0TFx
         jIDGVL4dPuzg1qdOahUNfaopa6PyrXqrABhDl4WiFJuXZC0hWP6DSJH/67z1ukYp54H4
         Vv+VhbCKNCv7lD+VLbm/eZUqT6h+/B0xtiyeENNu5fniDydcgGPhD5gtbOb7jhB4vDUz
         twiA==
X-Forwarded-Encrypted: i=1; AL+hErFNJQ5vF3gcHIQwPQsnAvSz6mbRYypvZvPsHm2yx462yfJjBlxFSrMJNSs6VuP8NGxtFC6Mn11AEoyckSmL0Zh8@lists.infradead.org
X-Gm-Message-State: AB4q+uHqWqwqra1zhX36kDJRtnrDnSrPiMHhN+j3rB3TV7k7sNelOsYH
	vAR7D/BwowE5Mz9CyIh/Kzx0hQgNMhQqZwvFQr2dFhftk34FwYmHoeCg8I+noaJyWEw=
X-Gm-Gg: AZFdTZdh+Ltj9pOPnbnxUJBSqeT5dkgq4tRkUTJ4mBb2JoR0G6zQRrKpUk61s51oRVn
	Yo8BUUVqxeMHbc1wS7fV8HK9tiAaBvd0q+VvmSY8rETGN74UCOemQt3+Qcom9U3sKG+5sg9uIOT
	dKpmwUGeuBLqNNcpucsZNuI4lxTZ/gmeV/dXVXhKgBohT+9uprx8C0yocmHNKvhKYPa2DYsuF4Z
	NdtdgjxZk1M5XDdtLQvKzg4qLZVrgKy9ye+BDnT02jqboix16Ct7LfSher9wZPQ5BhUFk8mFzoW
	kYlMBxLNlnDQ2IaDx4bNnUJbFlnB5908awP5bnBHDfvdRVV1yc0GaGe5vNxsuE+C94y646PyihK
	EEuK9ElCAOacA+VY5iBbxnJjMrhI8U5Hs7yce5mZiOw6pr10vaOT/qShtsYtlXlpvv1U9lu+QuZ
	Z13ka2kxYYIQcnMxKUNpB79hnrOgvxJAiEE1JrSKkZzi1zXUjC5hlMZNn51MX9+6/KXcAr0kng7
	tNzTdZJVH9JDmxfaZx4MVhKuwSB3E42zCZiOdtlwml0pVH4auQBra//ut7nHfRPURzeLKOac2wD
	74OP79ivj0+GcFNFD8r7x/R4jfb5W7xxSA7xLDRW9o1AI+l0/eAogUxbNzyEFhJQW0qoOXEHSNn
	GtGgoLzEn3XgbwtqP4RRXwcOedU5y4YgMegqqRTcpClXAFwqu27Y=
X-Received: by 2002:a05:6000:3109:b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4ec205e7a68mr9668155f8f.49.1797603032287;
        Fri, 18 Dec 2026 06:10:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1? ([2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm15017159f8f.25.2026.12.18.06.10.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:10:31 -0800 (PST)
Message-ID: <0827917d-8b5f-499a-bed5-4858efbeeec2@linaro.org>
Date: Fri, 18 Dec 2026 15:10:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 0/5] drm/meson: Add RDMA channel support
To: Ao Xu <ao.xu@amlogic.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
 <1aac87a1-3852-4f86-8a7c-73d0ce66bc84@amlogic.com>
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
In-Reply-To: <1aac87a1-3852-4f86-8a7c-73d0ce66bc84@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_061035_867760_8279A07A 
X-CRM114-Status: GOOD (  15.66  )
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

On 12/18/26 13:41, Ao Xu wrote:
> Sorry, please ignore this patch series. The subsequent RDMA and VPU pipeline refactoring will be combined into a single patch series.

I did a quick review, and why the current RDMA code is completely ignored.

Please take in account the current RDAM code using channel1 to write the OSD
afbc on on G12s with the Mali AFBC IP block.

So if you introduce an extended RDMA support, which is great, also move the
current use to use the new RDMA implementation.

Neil

> 
> 在 2026/12/18 16:09, Ao Xu via B4 Relay 写道:
>> [ EXTERNAL EMAIL ]
>>
>> Hi all,
>>
>> This series adds RDMA (Register DMA) channel management support for the
>> Amlogic Meson VPU driver, along with the necessary device tree bindings
>> and DTS updates.
>>
>> The Amlogic VPU embeds a Register DMA engine that can replay register
>> writes on VSYNC events. On GX and G12 SoCs, the RDMA completion interrupt
>> is a separate GIC SPI (SPI 89) in addition to the existing VENC VSYNC
>> interrupt (SPI 3). The current binding restricts the VPU node to a single
>> interrupt, and the driver has no infrastructure to manage RDMA channels.
>>
>> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
>> ---
>> Ao Xu (5):
>>        dt-bindings: display: meson-vpu: allow RDMA interrupt
>>        drm/meson: Add RDMA channel management
>>        drm/meson: Add RDMA register buffer management
>>        drm/meson: Add RDMA channel hardware configuration
>>        arm64: dts: amlogic: add RDMA interrupt to VPU nodes
>>
>>   .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
>>   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
>>   arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
>>   drivers/gpu/drm/meson/meson_drv.h                  |   2 +
>>   drivers/gpu/drm/meson/meson_rdma.c                 | 601 +++++++++++++++++++++
>>   drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
>>   6 files changed, 652 insertions(+), 4 deletions(-)
>> ---
>> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
>> change-id: 20261218-meson-rdma-f12131ce35b1
>>
>> Best regards,
>> -- 
>> Ao Xu <ao.xu@amlogic.com>
>>
>>


