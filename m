Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCC3606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XRrGIzcA;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Nx1ffYi8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9AFpKTUzUXuYsgM5o82Jp8JF+k0I5ntTiMGTcRPapEQ=; b=XRrGIzcAeQ3Rj/Xxe3F3BGi2q4
	5lfAAAdc056x6AvBfO1KE+EiSL9wcGpBlAmdhxPIsd+L/8dlvWoBaSftvLrkseuzuoOk9ecS9uS+G
	S2Rtl/4EFDnmwt6EAFrt+dEifgMnt2476mNm1Sc1FBvlCdg0Qwupsr7Yp0/ReIqeVF+32oK/YaiV7
	s6/ct2pdBrC1dMsjxGF3RidwZue3j0CdeFOZemCxAL6HG+DSmRAfu7RnGcSRp1SftOdnK2RDHsTxo
	hsiNBFzVlexnjIFAoXn2EtCtWW380OQVspJgPyhp3nudJi5nm9/Xfkmgtrc+sw/8K2zKfUeBM4BAa
	a7jtddfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdWv-000000089V5-4AnC;
	Mon, 21 Dec 2026 13:34:21 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdWt-000000089Tc-3rQE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:34:21 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so30072315e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797860058; x=1798464858; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AFpKTUzUXuYsgM5o82Jp8JF+k0I5ntTiMGTcRPapEQ=;
        b=Nx1ffYi8Xb39qYvpPWCrA91fnxdHo3Seba2cNaWmILe0W0fHn05K9DOnx+QUuQA0Ti
         3M6LYOMtabctaSW/ey8Wh3RCUj/Tz1N56iELQbp1zSKAPF0OLINTmMyTClrrZzOK/ztJ
         Yo2EzEOh0wLJg0FgpBnuXaVp7DrMzxmI/+PdUnGSJ6ygdj03/+pI29Y1TQGCLVbykGb+
         RId6E/X+Dtsgu6aRwghhkNi8ycTGYmrNQdnC1SNfpS2o7R5JexdgmTO3xGDkL+q0U7r3
         3aVg6tZpt5iLlZONCmvK95EgGEI4DqkpCfz8OkM/4DzjMNGff1MMnyicK4owK43EqVJo
         E9nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860058; x=1798464858;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9AFpKTUzUXuYsgM5o82Jp8JF+k0I5ntTiMGTcRPapEQ=;
        b=2cfyRVyF9GFM6qnBncDEO2hDy9VjP5VXPkbhBhxMMpANroVgTTUbaKyaiAWTbEFgIB
         7j8v4SZZpUN+DBpCnupKt3eHauR3hD9CbO74eAf9Wz46rt2COtHBc6qqRgMDj3qyqyLb
         OPIDasHtzHfg1pVReRFhfo6QbXctuHMJrxZ3pk/DTvJchf2jx6zz2x7SKszdBZgvumiY
         H1yCKYKZ4DET5aW3DDwPPgL6KURmaKhcZOrzeRNBHIBlW+1GfcaXG1IM1THu8auyyp/U
         gV4AOYI3N2qw+XB9H9tajGiR2+8QUfsvdORafRvNuJEfO1c0KqC+5XVYHv3SukH9xQR7
         p5eg==
X-Forwarded-Encrypted: i=1; AL+hErFgx1zUQjT2Rt40MQG349aHEnFV1UjEilMJ2DBe5KYzurITTaN9QZi4AlFuBwxDwlWGYz11oBkjybtFPTgz15Ss@lists.infradead.org
X-Gm-Message-State: AB4q+uGdblm+BNOCKwhBgU1mb63+umKc+eGc+CO9kBK/0gxWuVXqU1Gb
	iNMnz7XY9+1zg0cjzZO2CGZ33glZgGPtwKJwPmBI8YUisGoZMromFLSHzd3M9zso1Wo=
X-Gm-Gg: AZFdTZcZZTHVFKGycp7USvIBbBTb/U8joSCzUJM4GLj0wrImdk/+GmQjqpxwK7M8yrF
	kTnIXiZTnxJcut54XHtsn6MEziWHMY3qq37AxZWd32qaGXG5UzXkR9v/Hf8qmCyBQWNR8TyRTrl
	Ia0STEda0DfT2t6vxzPVhmJ6eKXFVnpdRI3QsCFjxqK6D1JrZydKSKzWnAPSR7BMgxivNgBhoUc
	WE7jHiDtlQy9h32hVpMKMJQnWfl3uMVlCThap0O/9DE13POpzk3NjG5ELI95uuWW1QnFx/ZcZP7
	b/TN4MWZGVK2KkSjeRqwNF/Csw7+JwGx1XML9tnCm1xHQhErsnQbSdIHHSFO8s/MZIwKdhKSU9D
	TkHdndETEJwsEduwncF7+7pVp/D47Di/cFTLzR5ZPm7SsyOVcwjMdAtVoKoDgeTqrsLgb+mjtEg
	6+hvim8TUWvh41K4igMHxZXNlMZU/vXTDUAnqglPrc5BOpFwmXlLXajsfzXMcQL0aTOLovJ+dgi
	UoqLTz4BN+MWX4o9/eFhDtfK3fpxW9/OzRYC0CPeq0+g8mU3VcgCtAyxvIHOKI//2KpILSGhNAb
	B9khsLDCzCa0xbZdMNEpM194pxk89tbhq5kAUTGTNfQ+ikVVjkE8Nz0+WOEN3NGN/6iticIcz5w
	hlaZg1GNM11R88stTyuK2LPWogctutQ==
X-Received: by 2002:a05:600c:698c:b0:4bd:b787:3d6c with SMTP id 5b1f17b1804b1-4bdb7873e21mr92786595e9.12.1797860057883;
        Mon, 21 Dec 2026 05:34:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5? ([2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm223235525e9.0.2026.12.21.05.34.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:34:17 -0800 (PST)
Message-ID: <be1dd84f-899e-47ab-9a14-65c7c36e0e40@linaro.org>
Date: Mon, 21 Dec 2026 14:34:16 +0100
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
 <0827917d-8b5f-499a-bed5-4858efbeeec2@linaro.org>
 <7bdd0966-9833-4e39-9928-5ca9dc946cc9@amlogic.com>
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
In-Reply-To: <7bdd0966-9833-4e39-9928-5ca9dc946cc9@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_053420_000098_029CE481 
X-CRM114-Status: GOOD (  24.41  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 12:41, Ao Xu wrote:
> Hi Neil,
> 
> Thanks for your review.
> 
> The motivation for this RDMA refactoring is not limited to Mali AFBC.
> 
> On newer Amlogic SoCs, some RDMA control register bits have changed. Also, different VPU modules may need to use different RDMA channels, so I introduced RDMA channel management to accommodate these hardware differences.
> 
> In addition to Mali AFBC, other blocks in the OSD and video pipelines will also use the new RDMA interface for register writes.
> 
> Looking ahead, VDIN may be implemented using the V4L2 framework and will likely need RDMA support as well.
> 
> Given that RDMA may be shared by both DRM and V4L2 drivers, I'm wondering whether it would make sense to move the RDMA implementation outside the DRM directory, similar to the existing Meson Canvas driver.

Yes probably, not sure where it could be appropriate to move the RDAM since it would not really fit the DMA framework.

Most of the HW vendors provides a similar RDMA HW, like Mediatek (drivers/soc/mediatek/mtk-cmdq-helper.c), so perhaps
a new RDMA framework would be necessary to describe such HW.

In the meantime yes it could be added in drivers/soc/amlogic like canvas

Neil

> 
> I'd appreciate your thoughts on this approach.
> 
> 
> 在 2026/12/18 22:10, Neil Armstrong 写道:
>> [ EXTERNAL EMAIL ]
>>
>> Hi,
>>
>> On 12/18/26 13:41, Ao Xu wrote:
>>> Sorry, please ignore this patch series. The subsequent RDMA and VPU pipeline refactoring will be combined into a single patch series.
>>
>> I did a quick review, and why the current RDMA code is completely ignored.
>>
>> Please take in account the current RDAM code using channel1 to write the OSD
>> afbc on on G12s with the Mali AFBC IP block.
>>
>> So if you introduce an extended RDMA support, which is great, also move the
>> current use to use the new RDMA implementation.
>>
>> Neil
>>
>>>
>>> 在 2026/12/18 16:09, Ao Xu via B4 Relay 写道:
>>>> [ EXTERNAL EMAIL ]
>>>>
>>>> Hi all,
>>>>
>>>> This series adds RDMA (Register DMA) channel management support for the
>>>> Amlogic Meson VPU driver, along with the necessary device tree bindings
>>>> and DTS updates.
>>>>
>>>> The Amlogic VPU embeds a Register DMA engine that can replay register
>>>> writes on VSYNC events. On GX and G12 SoCs, the RDMA completion interrupt
>>>> is a separate GIC SPI (SPI 89) in addition to the existing VENC VSYNC
>>>> interrupt (SPI 3). The current binding restricts the VPU node to a single
>>>> interrupt, and the driver has no infrastructure to manage RDMA channels.
>>>>
>>>> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
>>>> ---
>>>> Ao Xu (5):
>>>>        dt-bindings: display: meson-vpu: allow RDMA interrupt
>>>>        drm/meson: Add RDMA channel management
>>>>        drm/meson: Add RDMA register buffer management
>>>>        drm/meson: Add RDMA channel hardware configuration
>>>>        arm64: dts: amlogic: add RDMA interrupt to VPU nodes
>>>>
>>>>   .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
>>>>   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
>>>>   arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
>>>>   drivers/gpu/drm/meson/meson_drv.h                  |   2 +
>>>>   drivers/gpu/drm/meson/meson_rdma.c                 | 601 +++++++++++++++++++++
>>>>   drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
>>>>   6 files changed, 652 insertions(+), 4 deletions(-)
>>>> ---
>>>> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
>>>> change-id: 20261218-meson-rdma-f12131ce35b1
>>>>
>>>> Best regards,
>>>> -- 
>>>> Ao Xu <ao.xu@amlogic.com>
>>>>
>>>>
>>


