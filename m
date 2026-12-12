Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D67606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F4VoDtda;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RDgUF4RV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iiXvLmrEJ2K3NmBBbOdi50GupAuLlsSDgbcuc1mn8ls=; b=F4VoDtdaY2HnHTJvo+xWevyQUz
	EpRhaJjg4ohbJ35LVx7L3XdgRuXm9cMgq9YVnsnv3U0NGd3/ibz+w5/U9F1k4aaUmRLnXiiiynSbZ
	QPzqND2QAqKvkGSFOILWfZfdVRcSkGW8pyOQbpfetQG5I0qiz/cldkmvqjYhjweMHjYjC513GZDHC
	epljXD2sT/LbgmwyEUtUDLL0Lkuc5XT8HdZ0DkmNZp0Ibdr2TmyN6BFUVVD4jIH+dSa47RsrWvDqS
	Q8CEv8L4xmtW6a8rcOV8o4kNOusG1fdLRszt5XZTMWxEyHbzyJLy7cdTXazEe6nVljc/F9WfdYc44
	f3qtHIXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKVO-00000002sMX-3p2i;
	Sat, 12 Dec 2026 10:39:06 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKVI-00000002sHQ-2PKS
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:39:03 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-491846221ffso1078676f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071938; x=1797676738; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiXvLmrEJ2K3NmBBbOdi50GupAuLlsSDgbcuc1mn8ls=;
        b=RDgUF4RVcyGpyqOsJpfYcfMNkfL/V6qebRfuImhNDD5un4Lt/qvxuVjVSnMl3J5SmT
         A+eRC27jd+25OF0EVhC9Hy7N9VF4oBetYRyMfGAHZIM5ytl6C7UM/6yWY3sw0q/E8N6Z
         4cLdAa2mni8ikCkAh+QubvC1edvOjtPCRRGRZJjNzih5OFe14DEeaU4E8VrMcBWPLo1U
         kgBvLBNkHBI5eIkJHD0nQXeM6SGIH/nYNCsKfs5x7pYHelGRDYD2YFf6XK8Ej/srTKgs
         yD/DRVMCAOMEag9iZHitqD9cP9biq+GIXOdekuz6yJE+XoR3WwDB7bksTAUn1XRWMIUO
         y//w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071938; x=1797676738;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiXvLmrEJ2K3NmBBbOdi50GupAuLlsSDgbcuc1mn8ls=;
        b=niMiybhHbDE8S+2hCBG0uuWnINJDfYUkMNDfOpK3GruYx70XIxWJgCE2O4UrNjFy3m
         w1pNkAmww1qzSUsl51qwKb9KQ43vMuBRLZANn6hAKJdKCOQbdeopueuPolP2jgoVNs0t
         KryBqJCP48zPa4B3M5LkCyTTvGEk2bYPSoSYUAHefcAlHFeoGlK1Glhjq8To+oXNg5ge
         9T9ojh4K/k3Bz50pWPvIdqU2qcxQ0ND7aO80nt/WxXTViI/2xkvUEYMwycLuyxBYR4Go
         PZsvT7GwHRq+w1UBqveGyUMNjOgXE9OyNexDbCO2lENghxbipWNv3CaDIIFcqspFD64h
         iinQ==
X-Forwarded-Encrypted: i=1; AL+hErFZYcMG5N7pKXCbDEF9CeSMDN2CNF0RxwSWN0v4KbUSL9Bww7JPrk5YPwtKsZYdXdPdjMUWy6mImmsPTq227NrD@lists.infradead.org
X-Gm-Message-State: AB4q+uEZlzngpBhEae0dJ62SmrpyUe5syeiaApVSkDsUmaScc2QB/QhI
	66s7ETW5yU1K1efalvNFfIy1tQkCtyP/B0Ns9tDez9PRuEDmg+Doixb4vNF3zN3Io1M=
X-Gm-Gg: AZFdTZdl3Zgy9DCgnWtAjA4NpaH78xEqHL5w3A+xaVbMAIpxRGV97caiXpNptyMciU5
	PeYtCRuLtNvJNxCyPemJwwnw0odp905ruS9gzzp42lDxZeyRvXz6zA/Cd1jNNiqsO3A3CV3QGuF
	gjDk+OK3RCakX8Re/V61EM39hf2JGp6x7cDQQn/WVA0hFEdg21FXpVOktmniwWjMSY1v5uVjfW+
	vrxNmeSQs65LyrF9IQOoO0V/yKOu4+KfLN/pFH87vp24S5LqJ6yalS3McvAP4YOLR08+UljcGlO
	Vm9xNR7FvL9Vu7hGX/nH3lobh1NC203d00AUnWEZvw6zLS5VyXCUT2Gb6s3bbDUIZ8aqEC9zm0W
	siazuXnfDgfK/N4dMLKsNORapR+M52vSUkdkB2IW35SFxZmg9DaFqCciqWwCfc799+vPKei0Z/3
	oHu+p6pH4X0OAFSzAmSLNXpIdSRZo4iILu1MW7On2/kmzoewgD3HdQM++f8BFZd+kVclxffrI90
	hVTW9Egt2RPfvbZxAZeGHi1BHMW5TgMzZMweZfjsIBxIm08f37Y05w/HiYOvsRKzEn1mw4f9xg6
	SzR3oTX5snVwpaaHMkl9SitEY+JuCcZckPhAWoTyI3KD43eN7V+/B377YaU/nf9OxAAjOM1H0aR
	4uhxPL/d0J8CYWYSZfpo6uusaEuIsUtI/Bg7/qSzihV1R1u2bPyA=
X-Received: by 2002:a05:6000:4b04:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e4e5b4776amr2240738f8f.27.1797071937946;
        Sat, 12 Dec 2026 02:38:57 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm10228914f8f.8.2026.12.12.02.38.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:38:57 -0800 (PST)
Message-ID: <6f43baa0-4399-4662-a7a6-31ddf9441be4@linaro.org>
Date: Sat, 12 Dec 2026 11:38:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 8/9] phy: amlogic: phy-meson-g12a-usb3-pcie: add T7
 support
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
 <20261212103055.170862-9-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-9-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023900_786838_1AEEEF85 
X-CRM114-Status: GOOD (  25.58  )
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
> USB 3 devices on the Amlogic T7 only connect at high speed. The chip
> has the G12A USB3 + PCIe combo PHY, but nothing sets it up.
> 
> The G12A sequence alone is not enough on the T7. The PHY must be held
> in reset and released, the way the vendor driver does. The USB 3 lane
> also needs its reference clock, spread spectrum and transmit levels set
> in the USB control registers, and two analog settings differ from the
> G12A.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   .../phy/amlogic/phy-meson-g12a-usb3-pcie.c    | 108 +++++++++++++++++-
>   1 file changed, 103 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c b/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
> index f94c08b17267..de65c9b2d2b6 100644
> --- a/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
> +++ b/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
> @@ -10,6 +10,7 @@
>   #include <linux/bitfield.h>
>   #include <linux/bitops.h>
>   #include <linux/clk.h>
> +#include <linux/delay.h>
>   #include <linux/module.h>
>   #include <linux/of.h>
>   #include <linux/phy/phy.h>
> @@ -50,22 +51,50 @@
>   	#define PHY_R5_PHY_CR_ACK				BIT(16)
>   	#define PHY_R5_PHY_BS_OUT				BIT(17)
>   
> +#define PHY_R6							0x18
> +	#define PHY_R6_SEL					GENMASK(18, 17)
> +
> +#define USB_R3							0x0c
> +	#define USB_R3_P30_REF_SSP_EN				BIT(13)
> +	#define USB_R3_P31_PCS_TX_DEEMPH_3P5DB			GENMASK(25, 20)
> +
> +#define USB_R7							0x1c
> +	#define USB_R7_P31_SSC_EN				BIT(0)
> +	#define USB_R7_P31_SSC_RANGE				GENMASK(3, 1)
> +	#define USB_R7_P31_PCS_TX_DEEMPH_6DB			GENMASK(21, 16)
> +	#define USB_R7_P31_PCS_TX_SWING_FULL			GENMASK(31, 25)
> +
>   #define PCIE_RESET_DELAY					500
>   
> +enum phy_g12a_usb3_pcie_soc {
> +	PHY_G12A_USB3_PCIE_G12A,
> +	PHY_G12A_USB3_PCIE_T7,
> +};
> +
>   struct phy_g12a_usb3_pcie_priv {
>   	struct regmap		*regmap;
>   	struct regmap		*regmap_cr;
> +	struct regmap		*regmap_usb;
>   	struct clk		*clk_ref;
>   	struct reset_control	*reset;
>   	struct phy		*phy;
>   	unsigned int		mode;
> +	enum phy_g12a_usb3_pcie_soc soc;
>   };
>   
>   static const struct regmap_config phy_g12a_usb3_pcie_regmap_conf = {
>   	.reg_bits = 8,
>   	.val_bits = 32,
>   	.reg_stride = 4,
> -	.max_register = PHY_R5,
> +	.max_register = PHY_R6,
> +};
> +
> +static const struct regmap_config phy_t7_usb3_regmap_conf = {
> +	.name = "usb",
> +	.reg_bits = 8,
> +	.val_bits = 32,
> +	.reg_stride = 4,
> +	.max_register = USB_R7,
>   };
>   
>   static int phy_g12a_usb3_pcie_cr_bus_addr(struct phy_g12a_usb3_pcie_priv *priv,
> @@ -193,12 +222,57 @@ static const struct regmap_config phy_g12a_usb3_pcie_cr_regmap_conf = {
>   	.disable_locking = true,
>   };
>   
> +static int phy_t7_usb3_reset(struct phy_g12a_usb3_pcie_priv *priv)
> +{
> +	int ret;
> +
> +	ret = reset_control_assert(priv->reset);
> +	if (ret)
> +		return ret;
> +
> +	usleep_range(100, 200);
> +
> +	ret = reset_control_deassert(priv->reset);
> +	if (ret)
> +		return ret;
> +
> +	usleep_range(100, 200);
> +
> +	return 0;
> +}
> +
> +static void phy_t7_usb3_setup(struct phy_g12a_usb3_pcie_priv *priv)
> +{
> +	regmap_update_bits(priv->regmap, PHY_R6, PHY_R6_SEL,
> +			   FIELD_PREP(PHY_R6_SEL, 2));
> +
> +	regmap_update_bits(priv->regmap_usb, USB_R3, USB_R3_P30_REF_SSP_EN,
> +			   USB_R3_P30_REF_SSP_EN);
> +
> +	regmap_update_bits(priv->regmap_usb, USB_R7,
> +			   USB_R7_P31_SSC_EN | USB_R7_P31_SSC_RANGE |
> +			   USB_R7_P31_PCS_TX_DEEMPH_6DB |
> +			   USB_R7_P31_PCS_TX_SWING_FULL,
> +			   USB_R7_P31_SSC_EN |
> +			   FIELD_PREP(USB_R7_P31_SSC_RANGE, 2) |
> +			   FIELD_PREP(USB_R7_P31_PCS_TX_DEEMPH_6DB, 0x20) |
> +			   FIELD_PREP(USB_R7_P31_PCS_TX_SWING_FULL, 127));
> +
> +	regmap_update_bits(priv->regmap_usb, USB_R3,
> +			   USB_R3_P31_PCS_TX_DEEMPH_3P5DB,
> +			   FIELD_PREP(USB_R3_P31_PCS_TX_DEEMPH_3P5DB, 0x15));
> +}
> +
>   static int phy_g12a_usb3_init(struct phy *phy)
>   {
>   	struct phy_g12a_usb3_pcie_priv *priv = phy_get_drvdata(phy);
> +	bool t7 = priv->soc == PHY_G12A_USB3_PCIE_T7;
>   	int data, ret;
>   
> -	ret = reset_control_reset(priv->reset);
> +	if (t7)
> +		ret = phy_t7_usb3_reset(priv);
> +	else
> +		ret = reset_control_reset(priv->reset);
>   	if (ret)
>   		return ret;
>   
> @@ -208,6 +282,9 @@ static int phy_g12a_usb3_init(struct phy *phy)
>   			   PHY_R0_PCIE_USB3_SWITCH,
>   			   PHY_R0_PCIE_USB3_SWITCH);
>   
> +	if (t7)
> +		phy_t7_usb3_setup(priv);
> +
>   	/*
>   	 * WORKAROUND: There is SSPHY suspend bug due to
>   	 * which USB enumerates
> @@ -219,7 +296,8 @@ static int phy_g12a_usb3_init(struct phy *phy)
>   	if (ret)
>   		return ret;
>   
> -	ret = regmap_update_bits(priv->regmap_cr, 0x1010, 0xff0, 20);
> +	ret = regmap_update_bits(priv->regmap_cr, 0x1010, 0xff0,
> +				 t7 ? 0x20 : 20);
>   	if (ret)
>   		return ret;
>   
> @@ -272,7 +350,7 @@ static int phy_g12a_usb3_init(struct phy *phy)
>   
>   	regmap_update_bits(priv->regmap, PHY_R1,
>   			PHY_R1_PHY_LOS_BIAS | PHY_R1_PHY_LOS_LEVEL,
> -			FIELD_PREP(PHY_R1_PHY_LOS_BIAS, 4) |
> +			FIELD_PREP(PHY_R1_PHY_LOS_BIAS, t7 ? 5 : 4) |
>   			FIELD_PREP(PHY_R1_PHY_LOS_LEVEL, 9));
>   
>   	return 0;
> @@ -402,6 +480,19 @@ static int phy_g12a_usb3_pcie_probe(struct platform_device *pdev)
>   	if (IS_ERR(priv->regmap))
>   		return PTR_ERR(priv->regmap);
>   
> +	priv->soc = (uintptr_t)of_device_get_match_data(dev);
> +
> +	if (priv->soc == PHY_G12A_USB3_PCIE_T7) {
> +		base = devm_platform_ioremap_resource(pdev, 1);
> +		if (IS_ERR(base))
> +			return PTR_ERR(base);
> +
> +		priv->regmap_usb = devm_regmap_init_mmio(dev, base,
> +							 &phy_t7_usb3_regmap_conf);
> +		if (IS_ERR(priv->regmap_usb))
> +			return PTR_ERR(priv->regmap_usb);
> +	}
> +
>   	priv->regmap_cr = devm_regmap_init(dev, NULL, priv,
>   					   &phy_g12a_usb3_pcie_cr_regmap_conf);
>   	if (IS_ERR(priv->regmap_cr))
> @@ -428,7 +519,14 @@ static int phy_g12a_usb3_pcie_probe(struct platform_device *pdev)
>   }
>   
>   static const struct of_device_id phy_g12a_usb3_pcie_of_match[] = {
> -	{ .compatible = "amlogic,g12a-usb3-pcie-phy", },
> +	{
> +		.compatible = "amlogic,g12a-usb3-pcie-phy",
> +		.data = (void *)PHY_G12A_USB3_PCIE_G12A,
> +	},
> +	{
> +		.compatible = "amlogic,t7-usb3-pcie-phy",
> +		.data = (void *)PHY_G12A_USB3_PCIE_T7,
> +	},
>   	{ },
>   };
>   MODULE_DEVICE_TABLE(of, phy_g12a_usb3_pcie_of_match);

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

