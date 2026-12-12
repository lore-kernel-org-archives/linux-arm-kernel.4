Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C8E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CK0mjf9O;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gctQJ3Or
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cbHPcogo/4zgW97eY2AY5CDQCUUar4/w2Y312dhfquo=; b=CK0mjf9OZdOEbZTtuVbuVb0nLL
	JMLjViSY5o7sBb6IctOmm9twCuNsKbTYiARaSMYKc6BNjMUtP1k8oa9y9uWwhhgchORxG5dRn/Z+E
	2o4P4cxlwJw1piHqKeKygkjfq50X33h82/T8ov1tBTOsUP8oWmL56YlCR/laZ4iAemmLJuBA9ojtA
	YBo3scGtZjaz7OrdR6OAI6LxFT1krTh35RW1vmE2GyQEkeEdXwsawGzMcficn41fz6rAEW1th/wHN
	cGbIiUiyqSwvEwOHoxf++qFchsfk/QbyhBP71y6dANwnSFy5yrcrwXvE5SlxKROvKK8HPQLOLgZuI
	F7M47h6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKXc-00000002t2Y-1C9R;
	Sat, 12 Dec 2026 10:41:24 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKWM-00000002sol-1e6D
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:41:22 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so19886455e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797072005; x=1797676805; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cbHPcogo/4zgW97eY2AY5CDQCUUar4/w2Y312dhfquo=;
        b=gctQJ3OrqHhrtsvOus8rk2OWqgZ6GdGF9bnlFDmv5wR/cgbdIoK47P9TGdfVgoOGIj
         dminMuXYaRsHE0IDBajlh77tvvNMVJz9wNc6Cq6y912qLN18NSLqdhI74fzaEMwjjKBY
         2gkA217CoS/0diNoDOhuhAbnt32K+o8ZfJMgRn/iTfJpmZ535uE/DGdydDmE5NkHB4Ql
         SzA5q9vLaVDcZ/4csxf+S59OLdwdZcRkqV5G6js4sYy5SpBDt3NNL6/S7QBMLocgl1Jq
         Z5Xm2clJuOPzbkJl+z5PViwMhUK9npEMXJdUToWL0QfYxSCfXy6k5M+7XB/YVQ0ik2D2
         aKXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072005; x=1797676805;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cbHPcogo/4zgW97eY2AY5CDQCUUar4/w2Y312dhfquo=;
        b=ld1degZPzA6lp+lUdH5Lq745YIkCUh6H/G4VFBTClJiX1bE8OAZKmy3g3BAbcyACe5
         WwxbFAzvcT+OEAS28TgCQw8Q81r0IJD6MjnQ/Culo3FHDYuK2O/6HUCYJ3WoRzNoDCJL
         xffoIqQlIlm8SzPt2fyVGcSRn4QF1lpEbKWGCN0UktlPw1UynxsCbTehWe96AH9KE9sc
         VE9rwjNJvMtsW3obls+rYJXmgzTdTy9OzrFCGfBcs5kMlfY7KmQcptuL1J8XsjWew242
         v8J5Jb9zjptVNJcXnkHknhGBbnejb2gFmT5dI1ZoKdKwwQu281IIyNfjli4NGh/Vsu6T
         T3xw==
X-Forwarded-Encrypted: i=1; AL+hErFryx9DKjUPG25Mnt4jAHuVYw5eWIeBMIwlH2LR7sglGJ3EpwtKkBVdSbaeAmy3KJsh+DrZOJ/5lYn/dSkYOQ07@lists.infradead.org
X-Gm-Message-State: APuU4Z8y24Wq0NiBbXZgcagafOACg52lh79ph6LYYiguUcCm/Vvd4MOs
	vL35kPAGm7M35XVonbrq4aW6Jvz+bUFIfdmcpM5jizeDmiqcbSBNQ/AvkKLq2y5R1So=
X-Gm-Gg: AZFdTZdrZ4RMmolNTQJ0ijDTqP+NJDxTDEl0ihGnYoGyHfZ+637BrphB76Vj2N+98XR
	f72jWK/TeY/206RpC69Wk4RmHCb+KZbNmqI7l8CVqn6/dTBBTNAgZRLEaqUN6cIbA5rYgu0/2s+
	kVFXVAv3TKNPzg6kEqxnIrWVvyQSatDrMXCel+3WR1zzPvRR8aJyv3zqLP1uumss6NO9RZWGb7m
	9aJrhn2tl+pqExroXTL0YeC3SwO6kRZs6/C4TVCIpyIFTNKsFfWZCvDQAHXFavrn0S/gW1YNaOB
	JvDVGvMI0TeAiyIihMJ/Z3d0ab07qW+8d+DsF0dbwByibraWro4bL0gUbscnGx7av1JhVBP/E40
	/k/T5TSQDCWEKm6Z353thdjwbPHjMayG8rW5fKuA6wMXFL1pEiXn0eOBkMNJkg2Fw/e5neZd0QY
	JUmkzB7o56qym82NNQhLUAOvJ8bEgrQEvQDESuvpRO0/4A9r/9RiOTvCb2tIrFaLdFujo1Ksl9U
	Vn6B0fg/j4N4q7Bxp61ZdXll7G468UJoG95ZK9NNbKLmOIW/nc0CcghbEESNNTNE5KOVVcn3s/J
	ysXz0vBrp47+xwVV5jwynPCKbzKr4Nh+nUYgBCqNidlklJ69q8JltdH/w6qBFWuRCtCHWZjWLKm
	pCTDRtGC6P6zTwAwVSe6JPBwQ1WXeDBg=
X-Received: by 2002:a05:600c:b8d:b0:4bc:30d2:eaba with SMTP id 5b1f17b1804b1-4bc36818386mr13989835e9.3.1797072004476;
        Sat, 12 Dec 2026 02:40:04 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm123704325e9.1.2026.12.12.02.40.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:40:04 -0800 (PST)
Message-ID: <35a7093b-0884-4502-9272-9029302c6785@linaro.org>
Date: Sat, 12 Dec 2026 11:40:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 2/9] phy: amlogic: phy-meson-g12a-usb2: add T7 support
To: Lucas Tanure <tanure@linux.com>, Kevin Hilman <khilman@baylibre.com>,
 Vinod Koul <vkoul@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-3-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-3-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_024006_552582_0250133A 
X-CRM114-Status: GOOD (  29.48  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 11:30, Lucas Tanure wrote:
> USB does not work on the Amlogic T7. The chip has the G12A USB 2 PHY,
> but some tuning values differ, and the port also has to be released
> from reset and set to host mode in its own control registers. Without
> this the port never becomes ready. The T7 values come from the vendor
> kernel and are close to the S4 ones.
> 
> A warm restart also leaves the PHY stuck: USB works after power-on but
> fails after a reboot with "Host took too long to start", until the
> power is removed. A short reset pulse does not clear this state. The
> PHY must be held in reset for a moment and then released.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   drivers/phy/amlogic/phy-meson-g12a-usb2.c | 95 ++++++++++++++++++++---
>   1 file changed, 83 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb2.c b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
> index 5fe9d484d349..d0ef75439493 100644
> --- a/drivers/phy/amlogic/phy-meson-g12a-usb2.c
> +++ b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
> @@ -13,6 +13,7 @@
>   #include <linux/clk.h>
>   #include <linux/delay.h>
>   #include <linux/io.h>
> +#include <linux/iopoll.h>
>   #include <linux/module.h>
>   #include <linux/of.h>
>   #include <linux/regmap.h>
> @@ -147,10 +148,21 @@
>   #define RESET_COMPLETE_TIME					1000
>   #define PLL_RESET_COMPLETE_TIME					100
>   
> +#define U2P_R0							0x0
> +	#define U2P_R0_HOST_DEVICE				BIT(0)
> +	#define U2P_R0_POWER_ON_RESET				BIT(3)
> +	#define U2P_R0_ID_PULLUP				BIT(4)
> +	#define U2P_R0_DRV_VBUS					BIT(5)
> +#define U2P_R1							0x4
> +	#define U2P_R1_PHY_READY				BIT(0)
> +
> +#define PHY_READY_TIMEOUT_US					1000
> +
>   enum meson_soc_id {
>   	MESON_SOC_G12A  = 0,
>   	MESON_SOC_A1,
>   	MESON_SOC_S4,
> +	MESON_SOC_T7,
>   };
>   
>   struct phy_meson_g12a_usb2_priv {
> @@ -158,9 +170,31 @@ struct phy_meson_g12a_usb2_priv {
>   	struct regmap		*regmap;
>   	struct clk		*clk;
>   	struct reset_control	*reset;
> +	void __iomem		*port_ctrl;
>   	int                     soc_id;
>   };
>   
> +static int phy_meson_t7_usb2_port_init(struct phy_meson_g12a_usb2_priv *priv)
> +{
> +	u32 val;
> +
> +	val = readl(priv->port_ctrl + U2P_R0);
> +	val |= U2P_R0_POWER_ON_RESET;
> +	writel(val, priv->port_ctrl + U2P_R0);
> +
> +	val |= U2P_R0_HOST_DEVICE | U2P_R0_ID_PULLUP | U2P_R0_DRV_VBUS;
> +	writel(val, priv->port_ctrl + U2P_R0);
> +
> +	usleep_range(10, 20);
> +
> +	val &= ~U2P_R0_POWER_ON_RESET;
> +	writel(val, priv->port_ctrl + U2P_R0);
> +
> +	return readl_poll_timeout(priv->port_ctrl + U2P_R1, val,
> +				  val & U2P_R1_PHY_READY, 10,
> +				  PHY_READY_TIMEOUT_US);
> +}
> +
>   static const struct regmap_config phy_meson_g12a_usb2_regmap_conf = {
>   	.reg_bits = 8,
>   	.val_bits = 32,
> @@ -178,7 +212,15 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
>   	if (ret)
>   		return ret;
>   
> -	ret = reset_control_reset(priv->reset);
> +	if (priv->soc_id == MESON_SOC_T7) {
> +		ret = reset_control_assert(priv->reset);
> +		if (!ret) {
> +			udelay(RESET_COMPLETE_TIME);
> +			ret = reset_control_deassert(priv->reset);
> +		}
> +	} else {
> +		ret = reset_control_reset(priv->reset);
> +	}
>   	if (ret) {
>   		clk_disable_unprepare(priv->clk);
>   		return ret;
> @@ -224,7 +266,8 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
>   	 * (0xac5f69e5) is the G12A R18 value with MPLL_DCO_CLK_SEL (bit 13)
>   	 * set, which is exactly what the A1 path adds here.
>   	 */
> -	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4)
> +	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4 ||
> +	    priv->soc_id == MESON_SOC_T7)
>   		value |= PHY_CTRL_R18_MPLL_DCO_CLK_SEL;
>   
>   	regmap_write(priv->regmap, PHY_CTRL_R18, value);
> @@ -248,14 +291,14 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
>   		FIELD_PREP(PHY_CTRL_R20_USB2_BGR_ADJ_4_0, 0) |
>   		FIELD_PREP(PHY_CTRL_R20_USB2_BGR_VREF_4_0, 0) |
>   		FIELD_PREP(PHY_CTRL_R20_USB2_BGR_DBG_1_0, 0);
> -	/* S4 uses edge-drive trim 2; other SoCs use 3 */
> -	if (priv->soc_id == MESON_SOC_S4)
> +	/* S4 and T7 use edge-drive trim 2; other SoCs use 3 */
> +	if (priv->soc_id == MESON_SOC_S4 || priv->soc_id == MESON_SOC_T7)
>   		value |= FIELD_PREP(PHY_CTRL_R20_USB2_EDGE_DRV_TRIM_1_0, 2);
>   	else
>   		value |= FIELD_PREP(PHY_CTRL_R20_USB2_EDGE_DRV_TRIM_1_0, 3);
>   	regmap_write(priv->regmap, PHY_CTRL_R20, value);
>   
> -	if (priv->soc_id == MESON_SOC_G12A)
> +	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_T7)
>   		regmap_write(priv->regmap, PHY_CTRL_R4,
>   			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_7_0, 0xf) |
>   			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_15_8, 0xf) |
> @@ -263,13 +306,15 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
>   			     PHY_CTRL_R4_TEST_BYPASS_MODE_EN |
>   			     FIELD_PREP(PHY_CTRL_R4_I_C2L_BIAS_TRIM_1_0, 0) |
>   			     FIELD_PREP(PHY_CTRL_R4_I_C2L_BIAS_TRIM_3_2, 0));
> -	else if (priv->soc_id == MESON_SOC_A1 ||
> -		 priv->soc_id == MESON_SOC_S4) {
> +
> +	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4 ||
> +	    priv->soc_id == MESON_SOC_T7)
>   		regmap_write(priv->regmap, PHY_CTRL_R21,
>   			     PHY_CTRL_R21_USB2_CAL_ACK_EN |
>   			     PHY_CTRL_R21_USB2_TX_STRG_PD |
>   			     FIELD_PREP(PHY_CTRL_R21_USB2_OTG_ACA_TRIM_1_0, 2));
>   
> +	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4) {
>   		/* Analog Settings */
>   		value = FIELD_PREP(PHY_CTRL_R13_MIN_COUNT_FOR_SYNC_DET, 7);
>   		if (priv->soc_id == MESON_SOC_S4) {
> @@ -287,23 +332,39 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
>   	}
>   
>   	/* Tuning Disconnect Threshold */
> -	value = FIELD_PREP(PHY_CTRL_R3_SQUELCH_REF, 0) |
> +	value = FIELD_PREP(PHY_CTRL_R3_SQUELCH_REF,
> +			   priv->soc_id == MESON_SOC_T7 ? 3 : 0) |
>   		FIELD_PREP(PHY_CTRL_R3_DISC_THRESH, 3);
> -	/* S4 wants a higher HS disconnect reference than the other SoCs */
> -	if (priv->soc_id == MESON_SOC_S4)
> +	/* S4 and T7 want a higher HS disconnect reference than the other SoCs */
> +	if (priv->soc_id == MESON_SOC_S4 || priv->soc_id == MESON_SOC_T7)
>   		value |= FIELD_PREP(PHY_CTRL_R3_HSDIC_REF, 3);
>   	else
>   		value |= FIELD_PREP(PHY_CTRL_R3_HSDIC_REF, 1);
>   	regmap_write(priv->regmap, PHY_CTRL_R3, value);
>   
> -	if (priv->soc_id == MESON_SOC_G12A) {
> +	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_T7) {
>   		/* Analog Settings */
> -		regmap_write(priv->regmap, PHY_CTRL_R14, 0);
> +		if (priv->soc_id == MESON_SOC_T7)
> +			regmap_update_bits(priv->regmap, PHY_CTRL_R14,
> +					   PHY_CTRL_R14_DISCONNECT_THRESHOLD_S4,
> +					   FIELD_PREP(PHY_CTRL_R14_DISCONNECT_THRESHOLD_S4,
> +						      2));
> +		else
> +			regmap_write(priv->regmap, PHY_CTRL_R14, 0);
>   		regmap_write(priv->regmap, PHY_CTRL_R13,
>   			     PHY_CTRL_R13_UPDATE_PMA_SIGNALS |
>   			     FIELD_PREP(PHY_CTRL_R13_MIN_COUNT_FOR_SYNC_DET, 7));
>   	}
>   
> +	if (priv->soc_id == MESON_SOC_T7) {
> +		ret = phy_meson_t7_usb2_port_init(priv);
> +		if (ret) {
> +			dev_err(priv->dev, "PHY not ready\n");
> +			clk_disable_unprepare(priv->clk);
> +			return ret;
> +		}
> +	}
> +
>   	return 0;
>   }
>   
> @@ -348,6 +409,12 @@ static int phy_meson_g12a_usb2_probe(struct platform_device *pdev)
>   
>   	priv->soc_id = (uintptr_t)of_device_get_match_data(&pdev->dev);
>   
> +	if (priv->soc_id == MESON_SOC_T7) {
> +		priv->port_ctrl = devm_platform_ioremap_resource(pdev, 1);
> +		if (IS_ERR(priv->port_ctrl))
> +			return PTR_ERR(priv->port_ctrl);
> +	}
> +
>   	priv->regmap = devm_regmap_init_mmio(dev, base,
>   					     &phy_meson_g12a_usb2_regmap_conf);
>   	if (IS_ERR(priv->regmap))
> @@ -391,6 +458,10 @@ static const struct of_device_id phy_meson_g12a_usb2_of_match[] = {
>   		.compatible = "amlogic,s4-usb2-phy",
>   		.data = (void *)MESON_SOC_S4,
>   	},
> +	{
> +		.compatible = "amlogic,t7-usb2-phy",
> +		.data = (void *)MESON_SOC_T7,
> +	},
>   	{ /* Sentinel */ }
>   };
>   MODULE_DEVICE_TABLE(of, phy_meson_g12a_usb2_of_match);

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

