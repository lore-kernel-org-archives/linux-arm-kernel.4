Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289FF606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CgusjzQ4;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PtMiSsV2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YbW9SoKPis/CvqnSeFuTG033UhHFlG95yeD1bY5GAz4=; b=CgusjzQ4Vk5Tr7BfRRzhyVG8Zq
	hqquR84NTCaVNWhGrqlB0twKL/FKPiolhxP+GFXb0wKH5cCzI3MpIJCkaF4qRL0ngUuVZj43T7Xow
	vTMFktpkaBmTl7UhGAdvb8dCWLcloQK/bb5dQzmfGb7bknfd6+rG+GL5DrtlM84Vu34hvEFqRqWjV
	2ZazPnWtKgL6v2f7D0XRJuXHiKXWsV3NuNZM8G7aS27phHPwYUisvI8TZtHjzDp6f7E4dtk+S/vNu
	LIrxJ3UAtIgmZ6g3AniRDQOAG6E97F7d2INerAgkBINv/djeRqmuFqmutOnLkxhzsp2xM9NZsFwW1
	D7VF+GuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOTO-0000000H5Ak-1fVp;
	Fri, 04 Dec 2026 08:16:54 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOTK-0000000H57p-18N9
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:16:53 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a357b1c649so339177f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372208; x=1796977008; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YbW9SoKPis/CvqnSeFuTG033UhHFlG95yeD1bY5GAz4=;
        b=PtMiSsV2vYml2ImI1GkY/Irxr4T8s9+gu5euSvhBo3900RG9QctXMWaR3E93mfsIL2
         Vz9eGRF7jCvXAH1tMCFbQeWz2PxSi1CTWj3oZDnXbT69ag1hKmeW8Vge5p4GnPX+bfRr
         XnR0lFK5i1IFz/F8eMtXej2lsTDsCDWQj+TK5tp2C+Utvf9hWlTimAe2XWUVmHAN4pte
         xrvQa6EZ2kf6o8ZD0ZiePCDujKM9zL629amfedPie3xoJ9c80O65M3kYIHJd2d9Dp0jQ
         IZg+Hgng7L0qHywWBFlXXhk12xeH4bMXWSL8TbuXD3BIb2XaLWsVeKduJ26DoSx6JXZH
         JqAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372208; x=1796977008;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YbW9SoKPis/CvqnSeFuTG033UhHFlG95yeD1bY5GAz4=;
        b=hO6yuy82q5Pk4eceXeRekIu4DD/eHfG2EZGnZ7QOpJN/i7AlFnwLHvsfwP0o1GXTAW
         6TI7jnhp5SFtHG9WWeCbda8hZ+sD8sMn35czTbfc5cawNrxNCCuI2uTaSh79atAc6EqA
         ca9ClzPcu7DAyd7fwLWAXdJFs/dcoZuAorp+Sb2gA5LOgveHMAz6Bcqa3MaXKiqNVcfk
         oTd06OQUAxtvg2GjcvjXcvY4A94Wdgqyxt/Gs5PQcc4eB8Qq5dxkXNQD/mqtPEx608HV
         dD3kxUDCgHm3J9gG6BB1s1xNWCf7UBKKLGA7t35JKZlcospMm/gnq8KW3yj4Gd3s+J2x
         0e+g==
X-Forwarded-Encrypted: i=1; AL+hErFPWzJSSjyReECWHom5jQ42geDr5Bd/wz8+QB8+J76oTZUEvUonRO1XnBHGqkgozmd2knvo+gRzlsxjGHHQxl1n@lists.infradead.org
X-Gm-Message-State: APuU4Z8yOHq0mX5RzzhtHX36OM8HB8hqXEWXkSN5ZG3p/RMBY4GTQTlQ
	TsEHggg+lpf5XpWN8Llb9iCd1PymfD7D+J6BG1z9o4GGdo7nvYk2bcZES1LsArhJwyc=
X-Gm-Gg: AZFdTZehHawnGafFtoFHXySIVKr+g152ecTsHuFjzsNGtHwbGu0cfW/LxQ9KjlZXjj3
	Qkixx4U/3QmKdt2jeSqcFFOK/Pr02mKv5mDKVEhmCZa1eU0Xu8CLIJ3fzRjMuYwez7DKKXOyotD
	Ov7GytCe23OZNmcnypwZH/7j4tTg6pvXfK+mLpKreJf86HZoJy2nCp8U4BVY7rjeT+F7No0M5mH
	tu/1dAL94+JKKrW3PZoCc/Z3SD8iDtDgRu2tnBzezfWRAC2IFHqTjSHBjH1Asom25eeHQ+NMURo
	4r7E4p4R08L6xd3GY+FWY1PvUqZCLci3872QEsHxMI+ZkVkUra397UnxqAd7FlFn97gElrTXvJi
	ie476n98v8g5+JYize837qSzGbpbP8DrMxUbhQ8fiBdqm27ufJTaUEdCkItYOOBdG5PdfuGOOs3
	+M2mwhcALYOOAXRVTcGD6uvo/rYjDSc4tFX5jF68qqOkertuKHgOse0VsRJ6PAneYalOE2BtDs5
	dKuMd7LhisghcL8NWLm00NxbEcwS1d54C3fu6k43JWldaVLZ6evL+Tz7POVlXIUojZ2HKu2G8uP
	93CoiTSvUBXyiWhuLGO3oEDnL0wkpnAUZjLqW8xwM2RDtuXJn6iaFeq0sAKQsqqUhu3pZm1ScnU
	qhhem0VwZ
X-Received: by 2002:a05:600c:4fd3:b0:4bb:c0b7:6cb4 with SMTP id 5b1f17b1804b1-4bbeb8bd744mr21048075e9.11.1796372208214;
        Fri, 04 Dec 2026 00:16:48 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm147433995e9.6.2026.12.04.00.16.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:16:47 -0800 (PST)
Message-ID: <41978f61-8ff2-4ad3-a7e6-8c029f8dc593@linaro.org>
Date: Fri, 4 Dec 2026 09:16:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 2/2] arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable
 NPU
To: Daniel Drake <ddrake@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
 <20261203-vim3l-npu-dts-v1-2-66070d7ff83e@baylibre.com>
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
In-Reply-To: <20261203-vim3l-npu-dts-v1-2-66070d7ff83e@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001651_894868_0FAC7F9D 
X-CRM114-Status: GOOD (  12.92  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 23:02, Daniel Drake wrote:
> Enable the VIPPico v3 NPU of the S905D3 on the Khadas VIM3L.
> 
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>
> ---
>   arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
> index 4e1e9a502666..fbf5136c5631 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
> +++ b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
> @@ -97,3 +97,7 @@ &usb {
>   &sd_emmc_a {
>   	sd-uhs-sdr50;
>   };
> +
> +&npu {
> +	status = "okay";
> +};
> 

With the Fixes:
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

