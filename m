Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878AA606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0XMjFg+H;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KdvwzDjp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fT47az1QJD2yzg2HVZ5JWjZHRjY90ccwJcpIWPy2ZYY=; b=0XMjFg+HT9SVUM1+UG4m1gYJtz
	qoIwTIJSpp+42SJhO77X32gky31MIIpIlRUw7s/45ew8fFOdCyRtDHf6L7RgtugYa74djMQuF2rn9
	+r7tmII3q+EkGm6To8Abz0vLDYLwXMr8WNo+xxm9PuLpkx/VPYee4g+/LpmMRGtZUMXrbm/rrXLep
	h3VKv0WBT0k2/UgJJTipXCk7wuYKTgIU9mXvTLc2rKWD4mgqlUwXXE5gmKGbjyqhxKW//ay2v7v21
	sJIib4TS/VZdf8fzIt/oFNJ7rsIX3yIauCzRziJcgxpddkH6QWEQwrQpOg31qpaBL69EQb0J/GRqx
	Dg4+yCvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay5j-00000009c29-14Vn;
	Tue, 08 Dec 2026 16:30:59 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay5g-00000009c09-18VR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:30:57 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso35496f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 08:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747453; x=1797352253; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fT47az1QJD2yzg2HVZ5JWjZHRjY90ccwJcpIWPy2ZYY=;
        b=KdvwzDjpMvibymeID+2ApwI+TvDDbVuRWL1k5eZbi28Z9RVvriRM2pDcHeJbN1v8e1
         Z++XeoPFQZSlgzegBTZA6c5QBZp2kTsZeX7oT4ZZWC/7mUAL1weN5yS3/m4KxVCThy2X
         L0LW4pVJJ6wHBNRSX7IJ3FW4YL0PPUFRpxKru8sjwB00yBSC0Y5G9HW0y7pHC6tfqjrw
         1sKnAS2kRVZ9FvPRM/GOf21PR+K1KJZNmmGfX+LIoGi9E0Yz6EbvWy1NO/Qs77+6bgND
         LdFvZah/8lgFX+H8jEC5JztiXrKgB6hmmig7k1JyFvIHwAXHw1GfEhaKNk//wMD+oFWA
         aOyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747453; x=1797352253;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fT47az1QJD2yzg2HVZ5JWjZHRjY90ccwJcpIWPy2ZYY=;
        b=H0ezflmIJ9j6Ewh+SUyBGW/Njp80PnliyVTHmF2QFRgqgH6i/fSJehX36KG5UOYXM5
         dYbx7BDkwlEmCcbhx4PGy2RS6w+V3yCzPEwuOJrujP7mHaecjHF6LRm19z7w0+/MeAwD
         JULMd8yOhRzghW326ykuTdIeJKsKs/4rhlXJch+3YwYN+Wahc6YZGdwN8qL7NEc79mzB
         0X0KxiVdcw4VyAK5JhvyUxAKeJ3DFXBpVXUMaKtcVG8GzSGpbO2DPiF8e5nHf+qHB6GS
         R8bnqBVm7R9ar/hdKYH37t9k97yV/eLXtNwbhvO5n0/MlHQYBHHSlSk8tBWmJ5Ac++it
         7amw==
X-Forwarded-Encrypted: i=1; AL+hErHNTxIQC88w6Vj1JpfdXP5j1Mm4cgZZ81603GdtPVhk1oNich01HUqSyoutOWRvC49+FBIbpvKmRzvEVVx9WdeY@lists.infradead.org
X-Gm-Message-State: APuU4Z8OVLlinRtl+MQYqP4l1mpBoJ6Cg6vkOyu0nVtN/khxWJ12IT2L
	rtmk1EDEtCDZEHRWxcg5639WqwvxLv4UleAnX4VyWe94VOzLuXKyxQFpWFiZ0NnoJZk=
X-Gm-Gg: AZFdTZf8wA7OM8hVCzMyFKUgqzSqtgFZoxN8HuHFG/52dVDjBSBNBt5QxpkgnkqFWeC
	KHQeEk35M1OoYdgHDpPlNu1p/kkTNhne7OJyxNGClYqaf0h/LRZYFdYN+v8b9qeOnpg0vMiMeuv
	TJl+1QL/cltstyRt/oQ/aHWFcsRa4nM+WGlqjppOSniuZ2UW7zIhUeFNWrjnkowFu1foIognBaX
	QS6PLrMDtrPKf109Qqc6/Dmz/OAzn0MeL/2JlD93soiInvJggPZjOwPI31YYyCXBwWWw9N+l6H9
	GZy54RIudhKlAiirXbDdaI0OdkzyIAUoQYm/Wr61wkT/z8MJY55wI6XDA2Qvyd+ugjT5QU+Ex6q
	k0KRlglfQBAGcuEtG9j2UN2WV7j8696gKW4kgJWSjIhjdpAoGGyHHdL/Y55/TlGfunX9Aj2Oxfj
	ogHI/Mc9VbErFnFPB4JLxuh7poY3GxTkeDIDygmbbnsiizSZ/Artc60pcUjwXFgChJm7bY9h2l3
	1QD4cbZkQ59c+pWrxkUV2mmEF8zkFJpPhLmXu0k7rvJg+S8RTUMvIlz9r1RcZB0mdZGqStGdG4I
	chzAk8Zf+HZxpzKEMHFOsdElv8Jslwv68CXMSc60CLU5GiYlD6m/GMjvjJs2mS/StyL5t3Z0P47
	DfIEaJcsL
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bbeb913aadmr309385285e9.34.1796747453121;
        Tue, 08 Dec 2026 08:30:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5? ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad703sm32205f8f.47.2026.12.08.08.30.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:30:52 -0800 (PST)
Message-ID: <312fc06f-8019-4161-976f-c26d552a4a08@linaro.org>
Date: Tue, 8 Dec 2026 17:30:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] drm/meson: constrain the DW-HDMI regmap range
To: Zinan Zhou <zinan@mieulab.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20260718090710.70534-1-zinan@mieulab.com>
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
In-Reply-To: <20260718090710.70534-1-zinan@mieulab.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_083056_344058_AF8CC6B1 
X-CRM114-Status: GOOD (  17.18  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7/18/26 11:07, Zinan Zhou wrote:
> The DesignWare HDMI regmap declares 0x10000 as its inclusive maximum
> register. A regmap traversal can consequently read one byte past the
> directly mapped G12A 64 KiB resource. It also treats the Meson TOP window
> from offset 0x8000 as DWC registers. On the older indirect interface, the
> address is truncated to 16 bits and aliases register zero.
> 
> Limit the regmap to 0x7e12, the last register defined by the supported
> Synopsys HDMI controller. This also keeps register iteration below the
> Meson TOP register window at offset 0x8000.
> 
> Fixes: 3f68be7d8e96 ("drm/meson: Add support for HDMI encoder and DW-HDMI bridge + PHY")
> Assisted-by: Codex:gpt-5.6-sol
> Signed-off-by: Zinan Zhou <zinan@mieulab.com>
> ---
>   drivers/gpu/drm/meson/meson_dw_hdmi.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meson/meson_dw_hdmi.c
> index fef1702acb14..1004108fb7ca 100644
> --- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
> +++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c
> @@ -100,6 +100,8 @@
>   #define HDMITX_DWC_ADDR_REG	0x10
>   #define HDMITX_DWC_DATA_REG	0x14
>   #define HDMITX_DWC_CTRL_REG	0x18
> +/* Last DWC register; direct layouts place the TOP block at offset 0x8000. */
> +#define HDMITX_DWC_MAX_REGISTER	0x7e12
>   
>   /* HHI Registers */
>   #define HHI_MEM_PD_REG0		0x100 /* 0x40 */
> @@ -564,7 +566,7 @@ static const struct regmap_config meson_dw_hdmi_regmap_config = {
>   	.val_bits = 8,
>   	.reg_read = meson_dw_hdmi_reg_read,
>   	.reg_write = meson_dw_hdmi_reg_write,
> -	.max_register = 0x10000,
> +	.max_register = HDMITX_DWC_MAX_REGISTER,
>   	.fast_io = true,
>   };
>   
> 
> base-commit: b0a652436b892eb9a036a031b33099dca036faaa

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

