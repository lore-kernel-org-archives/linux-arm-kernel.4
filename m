Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EDD606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xlqtgMah;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jJ6I7S1f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JHYUzPb/1UfkG3XyodiY3Okss8A3BJSv1gTodsM8ET4=; b=xlqtgMahVcdRMjn5btCYOaoPP4
	Bdm4KA99CBbPPnw+R+PdvYPWAEooZV9gbZ1SE9bRjUlfXDYrh1d5p5poIoMGE0aBM1G1VKnLpnVQx
	9C2hNFG6t4nWtCO2OLZwrX1Ys8oY1C90uLgmbUyFxubGT7arGHAQgnJxiXT0BwoBPKCHZcNxoT0W/
	oSWe+Qf9Hrwr/CwNRwA3b7Fcf5DM0VDlE1lIbP58PdRON1iObpHe8sQfyYMmyWthWDwXw+V++SV51
	CYrOBluuqeT582td1UFrhJVbFwquWIfknluNcvsquftoF2GZr7Nc3NZCy/ouGJlMz+XU5hzrxQqe5
	dJxSb9mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYg0-00000007SY3-2fFv;
	Mon, 21 Dec 2026 08:23:24 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYfx-00000007SXT-1uP1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:23:22 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so29865895e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797841399; x=1798446199; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JHYUzPb/1UfkG3XyodiY3Okss8A3BJSv1gTodsM8ET4=;
        b=jJ6I7S1fLFgN8lF9/I9I4vf8EHnV/l48zEARMpr8Hj9SnoHk9udarJqLelSxfeQ9y3
         wrfWgVznf82zEXRL8OnbSk+OIMv4IgeIBtZFmZwxY0qLtsJpAIeD5OtUZp0WM9gJ2NLs
         o/HNhgMFZosUGJzRdBUTkXuiz59oOtQV++AwgjawIyIVipgDrfG6p73Qn1AOAGIbZPtM
         MESZ59AV8wOx8+0GKuu4S8KTkNihEXxgT2TBdr6X6kJRy5Z4LDkGAxqb586q6isFUY5I
         gvSNk8Mwhqtr71c2e8qQhEmQTm+Kk5hPbb7MrV94YNyM6Ab38IXWeBiwnCi70uZX2/rc
         KOQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841399; x=1798446199;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JHYUzPb/1UfkG3XyodiY3Okss8A3BJSv1gTodsM8ET4=;
        b=CNF49qPeTZL1YRR95CEgJ7XEBeimG4e+5Ma5PQM1ONhU7zBKKF9+OGj6ieeQ1Rm5jS
         HGKmVam4sjoaKXB5QKqRaKdCslBleNNndYqSm3+iVWfdBlk9n9rHEPIyKPmfoaANUyCN
         G0Rp5YyWqh9wbVISIc9wd31+A7jPdP7+SN1cbsZEIEqc0JaeCtIgovpQQCJmyuY1BFCp
         tBqFITQjl3ZXAvZL9kOHkm+/ZN5s+4hWFEIKk8EyWnh/5C2jr++XwIs0P+awWhKE7O6s
         Ph8qcSD5VoW3zvv2G9vqNos01DIK3f2gE4JQ3ae2kx7RlXsKEh1WFeibRk8lQx1QrKrK
         Lmww==
X-Forwarded-Encrypted: i=1; AL+hErHqNOj6fXZ6rgDxTFjq5N8MEqS1elfVAaDUEvAdQVSCoVPBjvCR3hJlwaOnK0VF8KU+vrsZb3dXRFj3ItglL9rl@lists.infradead.org
X-Gm-Message-State: AB4q+uEgpnwiB3IX1JLzlgRbxayhn90Q3xTkDju15ysNEjCRtb6MwpVM
	+YxTwbO3D9h0h+UEp+LppPO7dPtkVE3fndUy8NSKS1iqV+iYDertsXDJOL8bfBol40Q=
X-Gm-Gg: AZFdTZfXe2PeCdPrHh3M62t+WWPoEp8jPjJKY2+meGzDCq3UbSJE9GYxnU3gTqDBEoh
	VZ26wVUt6YXczvW4G9HT3ot2Hp+aoxRAP1K41sxwvUPenBsxpLQVYnd8FwyRoJaoVoT/4AIRpUq
	gpdpZNShMAb0Bo8dyDsjbBntXHtN2esvC9UvlyMjN6ZOIQCgkpOvPcbtytf5InQ5u2rVjFltvYl
	YcTQuJp+CMyBzQrnwRlxDHckbjo0PFanRamV0o8osCcXnvL6G97t8URtfXCviJ959CS4DMLXpQk
	mt7xF68iRGu/cltAB4GndkYaOuD5+Q/ShTXhfJPt0zAwXbFtQs65ldxUnq9W4P1PSZOWMrSi2O8
	4fSS+uP8LcjtINlB7scA9R9772Bl7tMO42cC9f1Xcp8TUmJYDaeR4siIA/Q00K0T5bVUddAO/pA
	ES2SOQZ5jrDodikGPr4D7EzVkq6+836mYTQq6SOqC+/eEt+Ux8IJAyMUI9Y7473YOnEntAdBquj
	AhA/PWj29Aa5YkhpFFD1GUH0g9/A2DUtPWT2WzZ0QQ7CABy/5LNkVTsuTZlPL11/cbneJsMwpUV
	myOTfm1GQdIsWFRNV7L8Bhznwtp9SZ01qUnh7yAsD6zrKAat0oES0hTOnRL/UlbG5Yr+wnzR44n
	GjSyYvlKQKSsS0B/Z2MjapC3+hyc=
X-Received: by 2002:a05:600c:8a18:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdb27346aamr76005165e9.1.1797841398780;
        Mon, 21 Dec 2026 00:23:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14? ([2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm40825185e9.13.2026.12.21.00.23.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:23:18 -0800 (PST)
Message-ID: <e77a63e6-ec01-41f2-9e59-8e46cbc385c5@linaro.org>
Date: Mon, 21 Dec 2026 09:23:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 2/2] phy: amlogic: phy-meson-g12a-usb2: Add SC2 support
To: msingh2127@gmail.com, Vinod Koul <vkoul@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, Jerome Brunet
 <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220-sc2-phy-v1-0-302c33ba949c@gmail.com>
 <20261220-sc2-phy-v1-2-302c33ba949c@gmail.com>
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
In-Reply-To: <20261220-sc2-phy-v1-2-302c33ba949c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_002321_530531_F34CFE2F 
X-CRM114-Status: GOOD (  20.02  )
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

On 12/20/26 14:26, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
> 
> The Amlogic SC2 (S905X4) USB2 PHY needs the PLL DCO clock select bit
> set in R18, as on A1 and S4. Amlogic's SC2 device tree specifies
> 0xac5f69e5 for R18, edge-drive trim 3 in R20 and 0x78000 in R13.
> Use the G12A tuning path with the additional DCO bit rather than the
> S4 edge-drive trim and disconnect threshold.
> 
> Keep the G12A R4 calibration setting (0x080f0f0f) used during USB
> peripheral testing. The vendor DT lists 0x08000fff for pll-setting-5;
> the two values are not identical.
> 
> Extend the S4 support added by Christian Stefan Kövér-Draxl.
> 
> Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/arch/arm64/boot/dts/amlogic/meson-sc2.dtsi#704
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
>   drivers/phy/amlogic/phy-meson-g12a-usb2.c | 15 +++++++++++----
>   1 file changed, 11 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb2.c b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
> index 5fe9d484d349..349859c2cbce 100644
> --- a/drivers/phy/amlogic/phy-meson-g12a-usb2.c
> +++ b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
> @@ -151,6 +151,7 @@ enum meson_soc_id {
>   	MESON_SOC_G12A  = 0,
>   	MESON_SOC_A1,
>   	MESON_SOC_S4,
> +	MESON_SOC_SC2,
>   };
>   
>   struct phy_meson_g12a_usb2_priv {
> @@ -222,9 +223,11 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
>   	/*
>   	 * The S4 shares the A1's MPLL programming: its stock "pll-setting-3"
>   	 * (0xac5f69e5) is the G12A R18 value with MPLL_DCO_CLK_SEL (bit 13)
> -	 * set, which is exactly what the A1 path adds here.
> +	 * set, which is exactly what the A1 path adds here. The SC2 uses the
> +	 * same value.
>   	 */
> -	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4)
> +	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4 ||
> +	    priv->soc_id == MESON_SOC_SC2)
>   		value |= PHY_CTRL_R18_MPLL_DCO_CLK_SEL;
>   
>   	regmap_write(priv->regmap, PHY_CTRL_R18, value);
> @@ -255,7 +258,7 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
>   		value |= FIELD_PREP(PHY_CTRL_R20_USB2_EDGE_DRV_TRIM_1_0, 3);
>   	regmap_write(priv->regmap, PHY_CTRL_R20, value);
>   
> -	if (priv->soc_id == MESON_SOC_G12A)
> +	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_SC2)
>   		regmap_write(priv->regmap, PHY_CTRL_R4,
>   			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_7_0, 0xf) |
>   			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_15_8, 0xf) |
> @@ -296,7 +299,7 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
>   		value |= FIELD_PREP(PHY_CTRL_R3_HSDIC_REF, 1);
>   	regmap_write(priv->regmap, PHY_CTRL_R3, value);
>   
> -	if (priv->soc_id == MESON_SOC_G12A) {
> +	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_SC2) {
>   		/* Analog Settings */
>   		regmap_write(priv->regmap, PHY_CTRL_R14, 0);
>   		regmap_write(priv->regmap, PHY_CTRL_R13,
> @@ -391,6 +394,10 @@ static const struct of_device_id phy_meson_g12a_usb2_of_match[] = {
>   		.compatible = "amlogic,s4-usb2-phy",
>   		.data = (void *)MESON_SOC_S4,
>   	},
> +	{
> +		.compatible = "amlogic,sc2-usb2-phy",
> +		.data = (void *)MESON_SOC_SC2,
> +	},
>   	{ /* Sentinel */ }
>   };
>   MODULE_DEVICE_TABLE(of, phy_meson_g12a_usb2_of_match);
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

