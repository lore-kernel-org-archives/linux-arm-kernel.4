Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E443F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NmeUMqc9;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PDi/8rKn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EvPd4xZ1wFa5dCuAYwXwg0PUAwyh5QAUwNhii6hmDzk=; b=NmeUMqc9gjt/RW3VyYaBLau/hW
	sayWyPW/2vh5u+2YRKFi8yfAI3WmU+txgKJmkh0X3txypJucBeaZjRFU6pqRPj5KbfrmKq+8Yn0Co
	V+ISdEZji/W2CbgAOsZR6s2KFqSY1m+7rILg3QxX7/fhiOrfLvs/VScHoMSBJ//cccUuu1oaOJlaQ
	usGaOucLTyxtQyOecYvHlROdNhK57X2u5UneRLly63U1IwqPpwWE/4KkIsTSNWHy5PEPwCbXQpZ93
	xd/SvKNBBTeS4ZQYj8lzLrWHpBlmYeoJqn1GBkjmJiUfnK05hy40oV9kseyhIInT8NSltENnduRKC
	6oEJvGog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOTA-0000000H520-0Kyo;
	Fri, 04 Dec 2026 08:16:40 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOT7-0000000H503-0sdS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:16:38 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4c84abcb549so504536f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372195; x=1796976995; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EvPd4xZ1wFa5dCuAYwXwg0PUAwyh5QAUwNhii6hmDzk=;
        b=PDi/8rKn4X7xRAj/V3Rw8EsAYWmY3NHOD3HSozn3b3sazFFmEhHC5YIiZI8z4m/QmX
         a9OsND4XTDZ8tNCBOjZu9oC6pESeNYlXXrGaJ3tARtb16mRgC1FIFAqB2G7+T0Noc8SL
         0gHuy3zqmcE95Eroryg/TwIIdBvx/lGPff6aK/ANbXfl6BEBDZQlott4cR/kRd+PHKxL
         8LWQXahnnWrPtz1u4wXO7UTVQLHvWNn3dTtzF/lsxdJnHVwbi0wBjrSIeZmik7kMddSH
         HbViPdZjnp0ud5b4t7eAa8vKS1p5hKS47IkEchfrTZyLbviuRHGODiL0Rec1LJjU5Cgu
         XzVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372195; x=1796976995;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EvPd4xZ1wFa5dCuAYwXwg0PUAwyh5QAUwNhii6hmDzk=;
        b=mrfwveqPEQHjCvgAB+Ouvg4lodv77hiTYW3E09RCSBZomJ/E9ge2iKcZ+XM+KfFrfO
         aS7leYgS1KYh7Tnz00zlrq2lKA6gy8yOyRvY3uozKl/rwTzwi63VIAlx//pChVQn0D8Z
         gL42xGWqh+Hjvt9gT7SmDsHf//lRDJPdjX/BCXxDpgc09Na9X3IrTuog2fYY0ZujJCnJ
         /OjMWSXByMZfDwhi+APbWAVUYaDIuxG5xrjoLl+dcQnB6jtoIxOUkxvVYvBP4gTyI320
         5DQnSylP5O7/zw0D+q7HFqJG8KYcse7g5zyIfmxD+9r/QXTpE7sNl/qBoVDOtcNmpOdv
         8cBQ==
X-Forwarded-Encrypted: i=1; AL+hErHLrI33rM298ycr1XcYQic5dmeCDaoo+2aDz+mOFGA2143ez/gRuv96M+CjGe3XBqlY2TLSOIcGKQmXmOngUOQt@lists.infradead.org
X-Gm-Message-State: APuU4Z8mbiDFXlKKKtK7yn8496q/JbVeXRB10h8ciE2k1Hh5hsue1l6r
	EkPcYAdCXqmCHUid8Dlgr+rO3g3ASHUM4I+Vy5jd56PMqz4AwCijQNl/uoRHOPEnvyc=
X-Gm-Gg: AZFdTZePl9qQREk4LuSe8l6mRAEqB6Miz9tiFnOMDuRq8yWQfYPPGE5kCVEETwfqPGZ
	3Yg3oEF+jvX6Y/TycqdwQ3C9zidu0hamIBA3/vlfWMw8glFIi2bm8GkobcPorHZSCgeKIuOAqZ1
	dftB7HAdGp3OpmK1RIZVC0TcaEnFDJohizdZti7a/wYOR2CRdScUXlri3XjRKVluANQr5ZFCt7i
	zQ8J7TdVmMNb4WMzrMpUGtj6d8WUCJvcJ0MCrYMEIMyUVNTXetJHH9a3Pqd/lWEC+aNU2jJPeAz
	/FHuiIwUPICIXyTmDhymNOUum+31AzgodiuTQWgXE4LQ5RsK2Mw5RoojrB3JhtpZ261CN5nPUi/
	C4dfj9HF2Quf51qg+aJ4fwjrNWt8eEKV+gsb70MvQu4kstO/fZRmePGt0Y+fk/h1A21bhe6+50+
	+YsTLB2Qu+R0s15CwLvZtS4m7pc/t/wBSKXPEOeM2hjj6OdsdkaaFuB1dlAGfQ3QwTpBjTmZWth
	G1etGoI5Hht18V6AyybbuLJPPTaXySpIP+iKsyjty6H+MgONWAwvawfIIRY94n4t5TsjPfJacE7
	AOEFyEUbj64IEsYFNv4OgiFBYt1RB4365KWokXgSroqigoxWNYYBEJdkUT+3Py1W2N+dk/YCCDQ
	hBqeTBMA=
X-Received: by 2002:a5d:460e:0:b0:4ac:2194:755a with SMTP id ffacd0b85a97d-4d1ebc9fe37mr1646970f8f.41.1796372195390;
        Fri, 04 Dec 2026 00:16:35 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm4034716f8f.10.2026.12.04.00.16.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:16:35 -0800 (PST)
Message-ID: <e04ca770-194a-46ca-a7aa-b187d8929073@linaro.org>
Date: Fri, 4 Dec 2026 09:16:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 1/2] arm64: dts: amlogic: meson-sm1: Fix the NPU interrupt
To: Daniel Drake <ddrake@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
 <20261203-vim3l-npu-dts-v1-1-66070d7ff83e@baylibre.com>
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
In-Reply-To: <20261203-vim3l-npu-dts-v1-1-66070d7ff83e@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001637_273471_C556DDC7 
X-CRM114-Status: GOOD (  14.75  )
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
> On SM1 the NPU interrupt is SPI 186, as confirmed in the Khadas VIM3L
> vendor device tree (mesonsm1.dtsi in khadas-vims-5.15.y).
> 
> Override the interrupts property accordingly. This fixes interrupts on
> the SM1 NPU and allows NPU jobs to run to completion on Khadas VIM3L.
> 
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>
> ---
>   arch/arm64/boot/dts/amlogic/meson-sm1.dtsi | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
> index 8f5b850b1774..dae336d5f820 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
> @@ -587,5 +587,6 @@ &usb {
>   };
>   
>   &npu {
> +	interrupts = <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>;
>   	power-domains = <&pwrc PWRC_SM1_NNA_ID>;
>   };
> 

With the Fixes:
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

