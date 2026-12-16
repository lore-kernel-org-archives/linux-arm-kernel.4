Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1A8606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WTZ0hm/F;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H4EpihNx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zR/nvBsWHF4oPqH6nhgV0V8poind3swEhNlq4+TewBs=; b=WTZ0hm/FP8e2SJ461phjoMJDBz
	obnFkpvY4IJ8LuczS/k2gnHn++g1GSHzIOCvqiLoniv3z+zT9oCSGFAjPaZj/20FmkRX9bO+nVykL
	SPvcLXVGERM9Y//0CtlXdfVlzp7E/dlsbrr8RGZcQifayD3Y0dHvGWe/NkhvFabYmCyhl9FOih9Sf
	moYAy9e+2LkDiwE99CQir2DXuG/4a4JcuMRyVIOSabfbJWAKU2NeF+rvE9DSNJwHLu5DdqniB/YjS
	POhySDN/8YSGr5XKftjLZHZcGnQKiVEa26f3ZxmVSsSc9eEaa+PjhhcsG8oYt9rAsegornGhhSNOd
	Q4wPeyfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrwQ-0000000EPHO-0yEL;
	Wed, 16 Dec 2026 16:33:22 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrwN-0000000EPGB-0ykT
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:33:21 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so20080445e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438797; x=1798043597; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zR/nvBsWHF4oPqH6nhgV0V8poind3swEhNlq4+TewBs=;
        b=H4EpihNxnnAy6MLceKdqjBIpMp8N3f34vWoCx2yTHmQfenhiYpsaj9hRXnCsKCbrfj
         IUglbu6Cy43ni5VIViN5DXbaNmpkKQ+dJBK8KBBndjr2zFEokzSR59L1RFFS5HR3EW9d
         Fex5D98qJWMgbOVOzXpwNOhfbg2eC5VK0Z+GcmsofMyinhM9GicAzXZVWdniSB0orZYS
         CAavasraROidQ6OP206gowcrF8a3cmtjnzlMEqzz/OyiB/lu9bjGx1Zd4xqqL0Mt7Sr0
         NsX2ZjWINhfLoFyAiTAsLYR9Gb4yJF4148haeZs//A8ywVnmvvGJsepK8/1s2lPSMMcY
         Ochw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438797; x=1798043597;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zR/nvBsWHF4oPqH6nhgV0V8poind3swEhNlq4+TewBs=;
        b=a3bFN2cxXQwmWWTMwEhmExr3XcugruGn8OdmYzYr0Lx55c3fcQk2COQpUdxm0ZsW/p
         EAF6oYaK8fzaHJEAa5NSs+3H2UTDPUlJ+9VvEV0hxjJMGNbZt7hVGZtLNNciREmKuPwD
         vyoqOXW0rUgEoZDq7/MZ3ub86V5dAM6LGgnKI0kVB94tHgKoMF/2TxH5kj42hspNAuZF
         pHK6uDCe1MUN6AyxCMRTmBjpsIjoi7KjhTeTJvviLlub8pmHLN6bjvABwxK9XAVPbeKS
         OK0ojIRDIFfrVGhEJHWP5wnhX7ItFOIFrjl8mDmNJbnn0OgDs0q54MOIjU1YfKdPKqJr
         BfcA==
X-Forwarded-Encrypted: i=1; AL+hErFJRsgBNAwBXdlNL1rNuS7HUwNq/6YTp4RrbYE7Mvvt32rw656Pik+yud5i1Lz7VIwAJ5rCroo4KuIGPxMD9ILZ@lists.infradead.org
X-Gm-Message-State: AB4q+uFvstOLiC2W05VIbWrTpDo/0OoGk45xpvFQ3xgnedOEBW4VOENT
	Bjomka3wwUBYHJxKPDqUuyZ/tZPDeSajGNDZ7z7rUdIDIv4CG2G+dIWKFGrT0L1nXfs=
X-Gm-Gg: AZFdTZcdXfE4O5vizZ10Ji4AoBpOyI3fURNH0t4UJq+CQJQ8825cWIMTWCHh7Yei+ek
	iuOq3ZflviY6jdBShUHMl5K2sJrfY2V0/I3p2KJh07YLOAEZdWBUQ/w66NSwQ1EMztr7QHueyrw
	3UBg/IxBbVyAbDf2DtctFo3b3NV8bxi43blrvnsPgnV3DgeQXTBJLSZ+bsnZCflvPMiJqJGdWGV
	gY8t2pedHPWQBm6kHX4sB8FXR4ZojAStJCmB9jhY0PFy8K1QIn+DySiZO9vFxbTaMweqdX2EQ8L
	bRdyi35IyRwwM3q4O57kJ8om56STcptTTE8dCI2tFQ2gCsYrbpQimI7Xsb7j74ux4kBAnOEtcMp
	5xKdwFLSbtC+uNfWup6jKPUrZAHikxAfveWQzbm/oLxp4rbF15Bb02KZqrMUZrztVuD9dXZmwkp
	/hr2nbqUAo/AF2lC3raro706TXL7oHJLDpDAnJG2KGs5V7tBUSjYuRsXRmOTEGYOSODNMtM+loS
	5dK+M3nwQqwciUxHIgaaHPAkkF03Hj7ry/qxcC4aCBl8G9WhpPHfDA6/L5bIA84a3beynixUWm1
	+ly1Boq27ZF3q/3xB2u4V7ODOAf2eNOt/xssKVhiZv+KxjPiYIl7qEdDAe6oQKaU2hUSb7wYOPM
	GFxNscHy+FNW5pCh25HgKgjiowiqdow==
X-Received: by 2002:a05:600c:350e:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd936bde51mr56210555e9.18.1797438796607;
        Wed, 16 Dec 2026 08:33:16 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:77a8:e8de:7c85:22dd? ([2a01:e0a:106d:1080:77a8:e8de:7c85:22dd])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm119731915e9.9.2026.12.16.08.33.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:33:16 -0800 (PST)
Message-ID: <d3e6a01f-87f3-40d1-8112-a6c8e20f5ffe@linaro.org>
Date: Wed, 16 Dec 2026 17:33:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 2/3] soc: amlogic: clk-measure: enable the bus clock
To: Lucas Tanure <tanure@linux.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261216161258.1715473-1-tanure@linux.com>
 <20261216161258.1715473-3-tanure@linux.com>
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
In-Reply-To: <20261216161258.1715473-3-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_083319_320297_14AAEAD2 
X-CRM114-Status: GOOD (  17.28  )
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
> On the T7, nothing enables the clock measurer bus clock, so it is
> turned off at the end of boot as an unused clock. After that, every
> clock in debugfs reads 0 Hz. Enable the clock when the device tree
> gives one.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   drivers/soc/amlogic/meson-clk-measure.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/soc/amlogic/meson-clk-measure.c b/drivers/soc/amlogic/meson-clk-measure.c
> index 645da75f3675..78d73006564b 100644
> --- a/drivers/soc/amlogic/meson-clk-measure.c
> +++ b/drivers/soc/amlogic/meson-clk-measure.c
> @@ -7,6 +7,7 @@
>   #include <linux/of_address.h>
>   #include <linux/platform_device.h>
>   #include <linux/bitfield.h>
> +#include <linux/clk.h>
>   #include <linux/err.h>
>   #include <linux/seq_file.h>
>   #include <linux/debugfs.h>
> @@ -2000,6 +2001,7 @@ static int meson_msr_probe(struct platform_device *pdev)
>   	struct dentry *root, *clks;
>   	struct resource *res;
>   	void __iomem *base;
> +	struct clk *clk;
>   	int i;
>   
>   	priv = devm_kzalloc_obj(&pdev->dev, struct meson_msr);
> @@ -2026,6 +2028,11 @@ static int meson_msr_probe(struct platform_device *pdev)
>   	if (IS_ERR(base))
>   		return PTR_ERR(base);
>   
> +	clk = devm_clk_get_optional_enabled(&pdev->dev, NULL);
> +	if (IS_ERR(clk))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(clk),
> +				     "failed to get clock\n");
> +
>   	meson_clk_msr_regmap_config.max_register = resource_size(res) - 4;
>   	priv->regmap = devm_regmap_init_mmio(&pdev->dev, base,
>   					     &meson_clk_msr_regmap_config);

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

