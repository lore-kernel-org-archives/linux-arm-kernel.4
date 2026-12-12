Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7622D606A335
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iM/yuvq2;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EZ17ZojX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=; b=iM/yuvq28omagMQZpbR3kaKUL7
	JbEc3dgl3jk3d0Joj7cvyRX3NwXrxWEgcGqsEBTERC+Wam2ltQzPwb3FIjhWUBTtwHpL9BZpUt5Fh
	9D7TfmZ5SdBHlHBsd0KHgh1LYam7jp8AWfgnuXvvoFf6U9L6Pf4MYXs5m9uCew0Z5WjmFUMpahoO3
	aAweZPk6MhguPDtgiszFtDFGwsbo607O4F5j7ooi30rcBcbkwOfetSIE3r3SfY6t4c74NMNr75tco
	zIA1hA0RcspqVPlqKwQkPIpgYyJLdKIWrh5HSjzMjySjXVzxrm170nOA31JC++qj1S/7Bxdt5Ho4m
	gi4/SWOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKVA-00000002sCV-0jzx;
	Sat, 12 Dec 2026 10:38:52 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKV5-00000002s7b-3Vkr
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:38:50 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-49d05d51553so12397095e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071926; x=1797676726; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=;
        b=EZ17ZojXdV+Iqua7ziP2TYqrh3WeUBXP2AaKuYtulgEnIsr/pMBlSExq9cmLkYXNUC
         I6jN2hRewgtZH8BD/ypXK29Hrpt2k20SQBTISi0ir//2m6LcryglrP4T8PMQ9AlR9Mw/
         fwogCSrz8WuSxi+pe6qY6UuZ2OEjUvgI0mYF7AvcBdl4Y+xvgDxLV0063S9K3TIjD26a
         Ne7FZOOdA2bBnCh7orx9hePT7gYt82m5H3G1BfBKpYl5fi5QJ3YfacSUiugsz3v1LRKJ
         CY4urLpuIhWG8vGJrhj0yHUCK/ueMwGGLB3P9NOiSlE8AcGyRjnaaSAIPqpz/kE6fNd+
         gw+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071926; x=1797676726;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=;
        b=t59EbkLlEzoJMD8L48uSv00CKcLe95SZ9M8m67cAz161viID0fxJHaK0t2V3fPQb0s
         DOp0fygIJ4ZromDAI0Nq8V4XHGujk5tLGtXz90GdTMizZOE0H9MlsbAxUzUr+xYhLaA2
         Qon92m0hP8o1fjtd64yVH750fiCZKMbelYSNxD6yr3fcVOfkhoP0Ny0yANemOEIyyfDy
         4N1Q5NQzAE4Q41Wlum7Q/8mrlVom8Ty8bazv0ziCplcDFVOnVHrik+NvYVFcJXhWqzFr
         lAVkc3eIOi9JFtMiSCuwSOfuK3qjHfJHPnjobUQKgpw/X2bhE/wz1U8UcgcsrP30yYOl
         8oSA==
X-Forwarded-Encrypted: i=1; AL+hErFNuf75qRia55ERuSAkqiWiRIrH5YGWM4Ca/z6iEAtPBM+OtkxmYKsTN/SJPO5eo31dntEhJJPCJKhVz4JQ2k8j@lists.infradead.org
X-Gm-Message-State: APuU4Z/uZpVW5VS+zG383xiyPGw3MsHOKWFMSHu9bS2RDOkfkTESJl7/
	HjUEbbDCcArsRLpsYQE74x+Xc4dREKko+2gIS4CSeZUUIeqXP9jI7iuYFVzAOqtHzpo=
X-Gm-Gg: AZFdTZdW1saMHbvxUcOLnLg9KrmCbHaDbLsdjGVlBFQv2qY/Ct6PPSerjjbBEO/Tre6
	axwrMrg9MgkzFwYcrkphaWGzV/1sf1MXvE+2c5tpLlSqRNZxV339dVbTR2wFBb3uCCWng+CYN3v
	CMSoDoXAuPocTnG9jeQLIC7Nrr3qyYwgjG2QOnXwiu5u96Oh6vwCdKjDSDaFONaioArbcUrun1s
	79VKheWICVqVFbK6+451f2dnCcXhCViqbyPlClZWiC6NYLwL3jeY4B9DYnXkZw/8u+ciE4Kjm1O
	RgyBlBA8pGKh+zrVri0JjK/uzaJpnzH7t2QfXouCQAz9KMVzoLc69YVhXweGjsfyMEtoI7pPWZx
	LSxPcFtc85H88SaEJ3GYV6CUsqxA1jYTZLSRgNKp/ann5+2E2jK+s1rbLkYTWKzjvjKkgD3cMSi
	bnHhD5fmT2z5sj81nykRYCuGjgtT3k7za0KcSAyy7pJ1FDpH8YIHTimORs2FQKrXJame4ZYh7fZ
	bYiAfET8JZ3w7jo2+MsPU2Ad2MkqQ2YL0Ap+xXwfegJiDko3NBwJGwKzhFW1B9sB1hJMEm4qAHv
	k7nJwVPabD9vx84Ci41oEShyqq1zUrdEoaH8INxVbr/HcFHz/xW3ItEsS+31LvYOHcaKI7LkCix
	zZQYAQORAuDU6VZYVJlr5RthzpsM7Jw==
X-Received: by 2002:a05:600c:620f:b0:4bc:26be:ea23 with SMTP id 5b1f17b1804b1-4bc368cb117mr13065495e9.24.1797071925808;
        Sat, 12 Dec 2026 02:38:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm31973415e9.9.2026.12.12.02.38.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:38:45 -0800 (PST)
Message-ID: <a70cbc48-46e5-4211-8e29-c7dfa6724c51@linaro.org>
Date: Sat, 12 Dec 2026 11:38:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB
 ports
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
 <20261212103055.170862-7-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-7-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023847_956154_ADDC9722 
X-CRM114-Status: GOOD (  17.64  )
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
> None of the USB ports of the Khadas VIM4 work. The USB controllers are
> not enabled on this board, and the switch that feeds 5V to the two
> type-A sockets is never turned on, so a plugged device gets no power.
> 
> The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
> and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
> be a device, which is not supported yet. The board takes its power from
> that port and does not supply 5V on it, so a device there needs a
> powered hub.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> index 91f81f7949bf..31868a1b4d4f 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> @@ -475,6 +475,20 @@ &uart_a {
>   	clock-names = "xtal", "pclk", "baud";
>   };
>   
> +&usb0 {
> +	dr_mode = "host";
> +	status = "okay";
> +};
> +
> +&usb1 {
> +	dr_mode = "host";
> +	status = "okay";
> +};
> +
> +&usb2_phy0 {
> +	phy-supply = <&vcc5v0_usb>;
> +};
> +
>   &vpu_thermal {
>   	trips {
>   		vpu_active: vpu-active {

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

