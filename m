Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39845606A335
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nMmoeX2E;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AQjv8tqk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UrzxrMli9MqHWWOnlxIMwADX4Cy46LE3zjc1x1f9nRU=; b=nMmoeX2EHk8YZBh5mYd+vUBese
	1vsqMc6obQQ70pF60WsVl8Ki3IENaZLK3Q8MIvgtLLRAO4w7Y4huMfMJFpNZ0czVRwLaSdWqrQUto
	zbsV0P+PDXY3+BlPfrEYdiz7fGtCOxcKFLDlaWZZEXDj4cH2uhwxMlPdhjxdNT7k9ztzbZyFNMlsu
	wDaTuSm6aO/IZEXWpSRtNAJ8r2RY/tf6yXU2w5Lg78ARzu2bfIk+Jvqi0RvPTKtp8ElmltmKBqI3c
	3T1t4u3LVEtXYKdW5w9Fhd/sdw9CEz6GXJXqiBlWo8fZuAoVC0F9VzqCKlcdm6RVpXsGS4IoC7u8Q
	ZHEdE7AQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKUz-00000002s4r-2XnI;
	Sat, 12 Dec 2026 10:38:41 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKUx-00000002s3s-1nX6
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:38:41 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so17718845e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071917; x=1797676717; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrzxrMli9MqHWWOnlxIMwADX4Cy46LE3zjc1x1f9nRU=;
        b=AQjv8tqkV60ZCITf4rMSgwtRjJnj9Nx/oJM/Zbcbv0gin8RscP3MIcdS1IZJfXuIjo
         KBRw/3D8pN6mFYKWEymjU7a2V1f94EoN5BVPCuYMv7pZT8GKSOQNOs4wXI+y5fZDI+o5
         2sJv8tBb/+iLY2+irgW2OcLP8dbdKtypmTBue/nQXmziIwARpWy45SWOASjYY7Gt/Sho
         SBux0oupkf/x5wCiLFJa3GhTE6jxW6b6/D0vbGHBvcf4tHLxbileLn1xjCnrpZ/Qia5h
         qKGogptPFpLSIE9wyYzETcPZaAuI0nI0z/pg74gLK7eWAR1JSHSWK1JwR5FmhqmnujQZ
         L1VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071917; x=1797676717;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UrzxrMli9MqHWWOnlxIMwADX4Cy46LE3zjc1x1f9nRU=;
        b=wpTBQl844tP7ME51riEevUVjKWF3AqyVGfGgD50Q2fngIfozcaPP2A9uUQUc3F1/Q9
         0noxXpVCEK8EIL8eWuWLUuVu+5gJgpjnglnDZkhs0+Fb4kzxRhXb8Hi5cuE8IPsXKOyY
         PcTbdQv6YDHzKzSpc8y4xXMgr6TnMLSOAfTr8vCSvDaXHgAGZg+0NohiD92AJ2D7dcvD
         hc9jnuB2DJwQo39gpbOxLaKaNNPBSKjb5cAVuEj34UxJPYaFj6uf8kODA5D6OKiGHnhz
         oStjgjlzUmQeuYm/P+ALkfPT3PDWp4JUeyuA6P8rZ46aexkWgAblgMssqDGk+WsEBfg7
         jqRA==
X-Forwarded-Encrypted: i=1; AL+hErHy904JrQ13Wv13Fn54ALhS67Dx2J14WGKxbx/VHSTZF0cvAkjZZsGUCjZ3zWXLQ7GBOOAXgb9fLkWnjA1YjT65@lists.infradead.org
X-Gm-Message-State: APuU4Z8vmWGjFi0lBF/Jcoe1WnJkb2k8bAhCADOdwrmtXL+zJUmqpbd/
	EcB3CUw30tf+53YNomH3iFLk7OI/fQ1KUkvhr4qKwx+j3zM9iqZNBwdrmZawaYqfdK4=
X-Gm-Gg: AZFdTZcc7WqFtJjsKEBe4uv8lvvNxF1FVKvhrQGzM+zua5s8fGi+tJnGmGc76LRkGai
	iUohZSVAjYKg5kym4BOKLEllA6QWXy1BIqjs3Zy8wO5ybnbLmC+9xEGy4VzEoaH7uk4iJQlf0zW
	sVc5VMwZL0iaQH7txZR49oUtqQbZ65KzmFoicKDlEBz/1oMV9KNPsSWLQ43PkN92JJaAAT5FT7A
	0zW49g/6q057UwhT1TRTTyBq0UtVd5wJdGcyppVEsoQkzJMGd9SmItHHPiz+QWOtEaQ2aAZC8OI
	C5k7/7/zhAa9zLrV4xjUJhFcaXeq5xkjkDy5N2DhaaQujcy70wApl669cPFJpS0ykFM8nVsnOCP
	GfeD3sOajFcgOyW14Gm+CFE61n7a5ZxzGuTMr6c/iLnV+7df4N1+3mWIWov2YIAt9MCVPESlJ80
	zcZNPSOY9tdMrKggA4hNswggMKtJlvq24D17pWarDXUbYi0Zz3ut32oZxkzn5VGLcIXqF4/L+hk
	XNrgiZilh1dHrK+IEJpsHpUVmf6NHDV3YxxeQnvfaJY/DEk+EvQy8zRerCwz3NWz0elsLIDHq/f
	jHiTv0+hspvKGJcxvsD4vQ1ICyx2dlp6FYuaNYRAJvoC2UL9HW6yASXhrvSV4wdDMmk3V18Qaea
	avoIGPW1jVHXhKvChYUpAEygpg0q64g==
X-Received: by 2002:a05:600d:82c5:b0:4bb:e751:e04d with SMTP id 5b1f17b1804b1-4bc36887537mr16348535e9.13.1797071917384;
        Sat, 12 Dec 2026 02:38:37 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm151248885e9.1.2026.12.12.02.38.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:38:37 -0800 (PST)
Message-ID: <b364fa0b-2360-4d98-a073-0c4c71947621@linaro.org>
Date: Sat, 12 Dec 2026 11:38:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 5/9] arm64: dts: amlogic: t7: add the USB controllers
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
 <20261212103055.170862-6-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-6-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023839_639742_08D053E2 
X-CRM114-Status: GOOD (  15.83  )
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
> The two USB controllers of the Amlogic T7 and the USB 2 PHYs of their
> ports are not described, so no T7 board can use USB.
> 
> The USB 3 PHY of usb0 is not described yet, so it runs at USB 2.0
> speed; usb1 has no USB 3 port. USB 2 link power management stays off,
> as in the vendor kernel. The nodes stay disabled because the board
> decides which ports are wired and how they are powered.


Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
>   1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> index aacdd0db1ca2..28c98ce13526 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -247,6 +247,32 @@ soc {
>   		#size-cells = <2>;
>   		ranges;
>   
> +		usb1: usb@fdd00000 {
> +			compatible = "amlogic,t7-usb";
> +			reg = <0x0 0xfdd00000 0x0 0x8000>;
> +			clocks = <&clkc_periphs CLKID_SYS_USB>;
> +			interrupts = <GIC_SPI 131 IRQ_TYPE_EDGE_RISING>;
> +			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
> +			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
> +			phys = <&usb2_phy1>;
> +			phy-names = "usb2-phy";
> +			usb2-lpm-disable;
> +			status = "disabled";
> +		};
> +
> +		usb0: usb@fde00000 {
> +			compatible = "amlogic,t7-usb";
> +			reg = <0x0 0xfde00000 0x0 0x8000>;
> +			clocks = <&clkc_periphs CLKID_SYS_USB>;
> +			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
> +			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
> +			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
> +			phys = <&usb2_phy0>;
> +			phy-names = "usb2-phy";
> +			usb2-lpm-disable;
> +			status = "disabled";
> +		};
> +
>   		gic: interrupt-controller@fff01000 {
>   			compatible = "arm,gic-400";
>   			#interrupt-cells = <3>;
> @@ -624,6 +650,28 @@ gpio_intc: interrupt-controller@4080 {
>   					<10 11 12 13 14 15 16 17 18 19 20 21>;
>   			};
>   
> +			usb2_phy0: phy@3c000 {
> +				compatible = "amlogic,t7-usb2-phy";
> +				reg = <0x0 0x3c000 0x0 0x2000>,
> +				      <0x0 0x3a000 0x0 0x20>;
> +				clocks = <&xtal>;
> +				clock-names = "xtal";
> +				resets = <&reset RESET_U2PHY20>;
> +				reset-names = "phy";
> +				#phy-cells = <0>;
> +			};
> +
> +			usb2_phy1: phy@3e000 {
> +				compatible = "amlogic,t7-usb2-phy";
> +				reg = <0x0 0x3e000 0x0 0x2000>,
> +				      <0x0 0x3a020 0x0 0x20>;
> +				clocks = <&xtal>;
> +				clock-names = "xtal";
> +				resets = <&reset RESET_U2PHY21>;
> +				reset-names = "phy";
> +				#phy-cells = <0>;
> +			};
> +
>   			uart_a: serial@78000 {
>   				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
>   				reg = <0x0 0x78000 0x0 0x18>;


