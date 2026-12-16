Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E1F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pDLbFZD7;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s4YWO/gM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J4+Kjz4GFH6hSgVKzIICu4dOY+en8lQRBm3YAcp498Y=; b=pDLbFZD7UkUYPH6pxo2TWXlEeS
	3WUD5uskA0bZOOlDR51zndWCKoQEmXhpU7hoxJeHBMWYKiGmfpxgwBFpkXd/A3jFuhLReiwTcniWr
	5feImv03arzD1K6POzKltVPSBSj9jk88ObwFqw6jsawJ5ThzigEA7z9NtAU81Y8UlNyYqlVSwy6NJ
	qAA0SD2WBvspLbMcWKCftxsmg+k5DjIvIkNOKtatep7W9PlKZfVRtz28eRnnC41afdG9Y10UxwCSu
	QSUD+V8v6Kwz4Jun/5VPRqyH2ZWSiUNssLavzes31+tqsR2/Td6c+1PjD1S20+m+kFUTENT1x3kv3
	w6T5i6aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrwe-0000000EPNd-2YdA;
	Wed, 16 Dec 2026 16:33:36 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrwY-0000000EPJf-0INu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:33:31 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4a358881793so1365541f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438808; x=1798043608; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4+Kjz4GFH6hSgVKzIICu4dOY+en8lQRBm3YAcp498Y=;
        b=s4YWO/gMwzJh2Yoe4zS5l/P/5eC550jObR5d4kAW7vrQDBnGCYUh3mTooXoJe0qabx
         fpjJzygqpXGUpwkCj1qrDo3iA8UGCToSb3bHJ0SpHAZoAHiOFBMFzwdwi4dEoLWoS7Aq
         duJkpzAXaugvpu0nRnrvBMcQ/pX6fOoESCDbZ4dqJ8umV4YISg0srIRHaIQAjpHjb2CV
         pvIxXlPUqwy+hmVJV0zeHXJqJZ/L9kcKVfaki1KhQ0SRFOr8Z1Tw0CUyYnrFhmNMHSte
         6YZH0AbGsYVUUtn4FccSyeeALzI898tf+kjvBkE3LlvWfSUMhcgAUmA3IJCBfb0MjqA/
         NAig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438808; x=1798043608;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J4+Kjz4GFH6hSgVKzIICu4dOY+en8lQRBm3YAcp498Y=;
        b=faEuzO5z1aAtKstfZHVZRIrKPIeGqpwL3lE75r57EiYpC3jLpFSfd0FKF90E50goMD
         NI9Di5OlMbh0XomL5er0BLstykK8xnKEigttbb6leo6nhg66MiAvZ9MYWUpcs3G7Vqcu
         Blv8cqJe7+iTsftOXgfYYNe57qAPZAn8cBh4Nlz+8oTvtkz0g6t5ZqzpuTB3L8YmTNm7
         sIX2lP5/M2/+4yrPxy+8Pc/U6Z559Lez2b5p7A5rh2AC4Pc0F6XeZzw7NKDqfUyxO513
         rDg1QqkBJAi7BBJDmJ2VBlx/PvuX6hUjXC+99xDO4SBaCXJv4ihxki0RCi1yujV8XeDN
         Su6w==
X-Forwarded-Encrypted: i=1; AL+hErGbNYGSkR/Xajsg/JnOODMDBIh+TuAVnaXt/pgQMbaO+TZyV7TS28YIdcL2I2yX+Njrt/gz1E+iZ6UwebiBk52x@lists.infradead.org
X-Gm-Message-State: AB4q+uF3NuUv1Y3MeeCz1PFA3M9Sd7TfrqwXpjWmbpHcSMH5Gn+M6Azu
	VrUc726svSTSySZ4i9G2KTur/YOYjcEHPyCZ3Ye2i2eKD/4l9vbkZZ6JBdX+zOxWc6s=
X-Gm-Gg: AZFdTZcKVwaWq0kHy2tdMXS15oGLrEtUV/0PX9TEIGA9pvL/kFj7cTjhLj6a1Dau0e+
	XzvAeEmfiZ5fOJUFwomgWxMj2RTcflBJeT5FfXkFyybE+sKOZzksSdfk6h0jsWr1ERSMTBo7G++
	MvQBAqvNGl98I+wfRCGT56q1SMJRKrPt6uJuvC0VzOY2b6oKsdOwy3J3EKNmViDLqbLOtnt+c0K
	lhYwIkn9/EJ/ziQ0zD0amsC9LFLBZ4iiYJ/XzmEOgwhXUQ4zfjDa1tbvDH1NaNuEYq2XQg/4cvt
	6hQBXvmn+/+UnLIGP3/ktcTX/NQz5aQnSuo2qVRoTkiLvWrsZ/U1+ec/goDfQo3KRcgwVW1J584
	8yQOGPRRKm8Z0MCroz97xv+R3yLF+ckisOwmGVzprHecaSmWVNThinPhjdrWND5UjAL9o5rbwTF
	CB3kkePRRYjtldZwbnlgIiGBxkKQenwtcRp1FRwiE0y/KbCIqSNHcJws25ERNzbTbOuJMbf+2JR
	G6bZhYS9zKRx8Wuhfxcv+u1+IpOsi4czi69O8YyRhtgT38y7mr6NYfay/KeKUbb3oe5npQsvujS
	YhmQizLkBDcfbDArFouh2o+oq+IvVXEhubn6vDNCplGhOjI8K62SCQ34OHflZxNfgZYz+ABV3+S
	jVw+GoQpd1YrESov94vVxI10q8hJRMoA1CFMNXdTITCGyKttWyt7R
X-Received: by 2002:a05:6000:2f8a:b0:4e9:c152:4235 with SMTP id ffacd0b85a97d-4ea5ccbefe6mr6275437f8f.54.1797438808023;
        Wed, 16 Dec 2026 08:33:28 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:77a8:e8de:7c85:22dd? ([2a01:e0a:106d:1080:77a8:e8de:7c85:22dd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm6991352f8f.10.2026.12.16.08.33.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:33:27 -0800 (PST)
Message-ID: <9e14e6cc-3a85-4fe2-9ae0-2240068cbf8b@linaro.org>
Date: Wed, 16 Dec 2026 17:33:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 3/3] arm64: dts: amlogic: t7: add the clock measurer bus
 clock
To: Lucas Tanure <tanure@linux.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261216161258.1715473-1-tanure@linux.com>
 <20261216161258.1715473-4-tanure@linux.com>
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
In-Reply-To: <20261216161258.1715473-4-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_083330_136611_98A960A3 
X-CRM114-Status: GOOD (  11.83  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 17:12, Lucas Tanure wrote:
> The clock measurer node has no clock, so its bus clock gate is turned
> off at the end of boot. After that, every clock in
> /sys/kernel/debug/meson-clk-msr reads 0 Hz.
> 
> Fixes: d0a92020bb87 ("arm64: dts: amlogic: t7: Add clk measure support")
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> index aacdd0db1ca2..a44fdab1cd97 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -738,6 +738,7 @@ pwm_ao_gh: pwm@32000 {
>   			clock-measurer@48000 {
>   				compatible = "amlogic,t7-clk-measure";
>   				reg = <0x0 0x48000 0x0 0x1c>;
> +				clocks = <&clkc_periphs CLKID_SYS_MSR_CLK>;
>   			};
>   
>   			pwm_ab: pwm@58000 {

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

