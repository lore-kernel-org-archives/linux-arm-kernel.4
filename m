Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182F7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BuQAf7tL;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oaDo49CS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rJKc6DrIRjOsKqkTYWHJp2oden6LJTdvXEHLCWxqS7g=; b=BuQAf7tLQoLQXXrLpTcSVOIDX+
	HdHPEV7+4+86INYuDXpiTehpVZ2i2lzoZrofGyyW0H12z+cwxDQILJhjMJcsrAGRPaawN0aD29c/q
	YuK1y2OlddQZq4eEq1TheCPr8nZefQ5HlQ/0YuYeKZA93L9oA8vOWbc03xLO2wSFFMm67pzp5Zkkq
	iVXoGsfYwLZSBsBsk8woMOnavAIVlMeiC1VUeMVHOu00bbFdr7pfeU/TKHOcMK4DoU74h1qn5nmEf
	1HDeJSBBKMWv5f3wqunZw/9rKe3u3IeNS+Jb2Xfec0GrLoKI5Du3j1hvzuxg4jxkqK3Bc9Y77fJ1F
	36O/j4Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYf7-00000007SNw-1NX4;
	Mon, 21 Dec 2026 08:22:29 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYf3-00000007SMn-3crP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:22:28 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so438166f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797841343; x=1798446143; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJKc6DrIRjOsKqkTYWHJp2oden6LJTdvXEHLCWxqS7g=;
        b=oaDo49CSR7S0C49YpACmhgLhbNq87xyVwoegGasS/hKpDz4qwoi7Dpitx8ZEkWh5de
         BAHlEGg1RVFNixXAoYVGbAqxnYS7E51MSvfEcJsbTM9b170iTapy2PxlhwHiO3xmTqR9
         TUWjBJtYBz1nSux8Nb1Pj1AsPpQcYkeacl4YdiFcDNfBzWZEDLMxk3NX7iJyUBuuR//G
         F+iS46C17ZL7SNhQpB/LzamwZc6sV4kE5NzDv78FKxXpkNwXIOW6f4oXu6b79F2VPEzq
         Ybh3AotUH3rE5Gy3Dq5BM5xC+8+3PTouXWAb8ujPuGoGJSd7ZKR11VM3Ztq+F7eRo/JO
         y9CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841343; x=1798446143;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJKc6DrIRjOsKqkTYWHJp2oden6LJTdvXEHLCWxqS7g=;
        b=L5rY3cglQZ+mpDo2IzJ04Gwx05HdQyrXq6841CalrDXXfDMYv0EWmglTIejKJ+e+op
         A165n8rR9yflscOmGeHwMSeNyCHgZws3jl49MeivnH6ycS3hR15KrQACesX2dV0Mdi0X
         nMieiPQu2vjtoMk+Lc2Q2L2LLNaks9WLIduExO3UwCHxKJBaNSawYo0fYYQMEo5p9O8w
         bS3vy5RqNayiyLm135g5f88pUdHYxp/yWSAutvCtmMToz87xk57+QJsGxqIKNhsYYHea
         S2+F33yg0EtmzuVNJXKuYZ4xLNS409TFFnSKf/nGr85EjHGvaLN4VkrCH4fiYNGO+Iut
         lAjQ==
X-Forwarded-Encrypted: i=1; AL+hErEcDbSRCoR6MEuneZVocnKWVxb6JqE4MpHkOnu2wVmxkaTVI1QUpZnGyPGDYbpgc9mf2CeesgTN2iu6ONCm4Vjy@lists.infradead.org
X-Gm-Message-State: AB4q+uELmbWfywMlQxyh/UDIS4b6CBpXCInXiiZ1fUUIhFWZmfitiYpU
	Kf/0vGRsO+db1Wq9eWsk1m7FyLy1nww+M3DP52Yb4Z6bicsHQi87O1aOZsbPk0hDwa4=
X-Gm-Gg: AZFdTZf4E4CorEU8alMl5YQXuViiwiOwR7CnwRgVzqz11P6z7VCG0JitUn7t4fYRaCP
	T6z35vn5Sz5iESJnIZMunMpyiIhdx4nfF9YdV2bhM1aaXlALyWIipWFY5+eEAp92EZErYroz93C
	k/BDUYw/OdSpnLuR/eh9wrTBhxOJEYvr+BM3bz+3O6rerT0jG+t6AuiZxvwRO6KsETwDgelVo76
	vftTEdXduWVJAPQdXx9HUd00aGKdb9LsceOxVEGqHfGSkrAfUuKAXhf/XR1lm8nyGYEwr5eLtDc
	iK/vl0428Dun7GgKdtGwGvKsLqZFygSWn8rJW8b8/BOOmZsJG68ZUpOgmZGsrTbnwaOr/5FpYg9
	sbnxUa4uPrcW+yC3UFFaM9atmk+i6bDmQL8isbUHecuWxQ/KSiBqILS+LAdN0VvBsH01eGHpTAm
	/tjB4OdVP5W45HSwChmuWAIyJfTJiRu6fTfNQkMEjC9BQeKMGAeKoBIvQbmBeXhB6CDRd9k93mx
	9/RPQmhVftj4rgZWWfFhDvOM785tD4venR26fHidqy6mEwKF6H3X39fkXpf/+yrNNF3tcZsNH4G
	GB6h9WwfwyTwUhFdm0NxnIs8HlmH843t0jujkBqMn5+cTtVuFKETtsmWChB1KQ2XMHP7vqYOR/N
	0lL839JrWxubb3UryGpJowXby9/E=
X-Received: by 2002:a5d:5f50:0:b0:4ec:a50f:faf6 with SMTP id ffacd0b85a97d-4eef4221518mr10337577f8f.6.1797841343469;
        Mon, 21 Dec 2026 00:22:23 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14? ([2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4521088f8f.6.2026.12.21.00.22.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:22:23 -0800 (PST)
Message-ID: <2dfa6750-b451-4989-960a-20e7958cc723@linaro.org>
Date: Mon, 21 Dec 2026 09:22:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 1/2] soc: amlogic: meson-gx-socinfo: Add SC2 and S905X4
To: msingh2127@gmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, Jerome Brunet
 <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261220-sc2-soc-v1-0-0aa7688ec65a@gmail.com>
 <20261220-sc2-soc-v1-1-0aa7688ec65a@gmail.com>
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
In-Reply-To: <20261220-sc2-soc-v1-1-0aa7688ec65a@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_002225_948200_E979CE6D 
X-CRM114-Status: GOOD (  11.63  )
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

On 12/20/26 14:22, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
> 
> Add the SC2 SoC family (major id 0x32) and its S905X4 package
> (package id 0x2), as reported by the chip: "Revision 32:d (2:a)".
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
>   drivers/soc/amlogic/meson-gx-socinfo.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/soc/amlogic/meson-gx-socinfo.c b/drivers/soc/amlogic/meson-gx-socinfo.c
> index c20f685e56f9..5e85690c60a6 100644
> --- a/drivers/soc/amlogic/meson-gx-socinfo.c
> +++ b/drivers/soc/amlogic/meson-gx-socinfo.c
> @@ -41,6 +41,7 @@ static const struct meson_gx_soc_id {
>   	{ "G12B", 0x29 },
>   	{ "SM1", 0x2b },
>   	{ "A1", 0x2c },
> +	{ "SC2", 0x32 },
>   	{ "T7", 0x36 },
>   	{ "S4", 0x37 },
>   	{ "A5", 0x3c },
> @@ -84,6 +85,7 @@ static const struct meson_gx_package_id {
>   	{ "S905X3", 0x2b, 0x10, 0x3f },
>   	{ "S905D3", 0x2b, 0x30, 0x3f },
>   	{ "A113L", 0x2c, 0x0, 0xf8 },
> +	{ "S905X4", 0x32, 0x2, 0xf },
>   	{ "S805X2", 0x37, 0x2, 0xf },
>   	{ "S905Y4", 0x37, 0x3, 0xf },
>   	{ "C308L", 0x3d, 0x1, 0xf },
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

