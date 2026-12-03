Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6A6606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=htYexBaS;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ft7s/o96
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7BtfB6sFaMgPDESeaMQ6+JfGFqj0Gu4ta+XnyCY2bfo=; b=htYexBaSp5S092RLn6w3sMw/8N
	CU++YHo11oH+FRLavZgQkWrbMo5Tye9mYORhfQVVBmB1Qzop0gVp/RuUYPVaHGtiKzeiIQWnbwWgY
	RzbVBe4tEylk3QJtTUoo1PiWj3ACFbjV6TDOUCbAcCX5A462ro7/har8QyTRQmzZCoj3BZ3cg34SC
	Jb8DINm4etWkOv7iQGACLYyq1KkKYe6Rd/dJXm0URuTHtj7c9UfSw4VsubEo10cvmvZyhIjcBoZv4
	iwRvZBLG6U6DMzdkG1Yl4TGorYO91OCCx6bwIGDasV4qFSr/Xl46YvpXt1mqcevsa09geW7NsG5g8
	U7PZzzjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBrz-0000000FdTS-3cjk;
	Thu, 03 Dec 2026 18:49:27 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBrw-0000000FdQi-0tG4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 18:49:26 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso210716f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 10:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796323762; x=1796928562; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7BtfB6sFaMgPDESeaMQ6+JfGFqj0Gu4ta+XnyCY2bfo=;
        b=Ft7s/o96oXBhTqAmRByDqwHXz+1Wl57iTQm37kt3GhoXJeFG5MmyUjuaFsGztoiROo
         URWJEVH98ts5fIFdC8FXnm6cqna/+91Pwb/o6kLXlkAeM3eFp0IpzG4t7vty7zvK8OZ1
         vAX0Jzkm4mwdWjVZXxacJcLusLitgfR9Ba7LkB+l6/ustz/fRLqVqFpVx6i3hW6jC9Id
         2a6H6t5IcjvHES6zMu/0r37Vl4q9wzxjJiJEe2lJ8UTn7QZ98QlqxihTAoab81DwETsh
         LzfXnCfFoKYWX8f9K7GECXsj3KV8Tkj0v6YiPYbA2Wgpr6Xf2XzUEmAqYHR3xhTCNvwB
         OEQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323762; x=1796928562;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7BtfB6sFaMgPDESeaMQ6+JfGFqj0Gu4ta+XnyCY2bfo=;
        b=TIuh5zSvF0JyB52p7FQbP+7qrW5be4e4HKm22E+q9RXK7DMdrp5b6mwILkaEJG7GSN
         65XqhyCnDwf1aACRHt0JeJHBXlm97/Aj10WFieSQEsOdATz4j/vHzZeax+oG2CjPmvNG
         8MAD0p2CDEfQNPhXHnIp6ElkEOZo9UEE+7BSIhUfEg8NWYZqnBnyi3z3mzlENx3CB5kB
         lAGlsAxnRzGnU3f47IS7y4H0GvB7QuH9q2bfnBikfYhc/jRXVPWvu0bCn9UjFonWDACS
         Bhr+nLl6lpitk9bf7W3R8Mct/L92r1uQ1+gUuAMraWDwZXlQBBVYaGXgqf6ul5sJgymS
         kDcg==
X-Forwarded-Encrypted: i=1; AL+hErFuFmgfsSMTykWn4yDzPSYs7TQe/DrDSjpZ1L/nGeAZ32wY3C+ulSZJ4k88QK376YinSijyh8qjJJ1e/hukhnKa@lists.infradead.org
X-Gm-Message-State: APuU4Z/c2Ccxmmry52mxwhXNvPyA0f96z2/YxQq6kpJQfMMSaQgrCJy3
	K8FIV9tCiOPjuRXR6tTlEhNVq7ZAgbTmseOvNh/GkohD/tBzRdoXtdeXNQLIpNVohIg=
X-Gm-Gg: AZFdTZcGlvFioa7AM0PyL0mm4WVtEGj2T5C32W2ZGGM0+QWWmvv0n2C1M/AZDDuGl8g
	syDOJDt/EBnHiR6ro397/VVaAesA0S/Z+LWyBZ1FQK32ZelU5YPeU4ZHLbL4MOI+K9PGKQ7R5Q6
	7GvLxHaeGjnsZFcXv9NIUEZSRLeb3s/8nc8jVloRgmisUWzRGgSG74qzfHglmZTIExQVEMwKPd7
	69VfUH84jObA60De4xkf2+oAvUWZNSwr2PvcJDEFqnEl16bgrX9XDOJ8WpcZIxXDkpPo3bj7hDr
	IitYgt7QGRORDSRpq77M6W5e+9tCjglibZtd1IXpdWprsWVnFfx2yXTJwiScqiYtlUj7qKG+lDB
	/P4hBs+skAh6XRyOPQCblxl8PLbtlZYmNZmkOZmenx/pe8wS7PNhqE7c7ACP9ikKlBEpugC36aw
	1TsSoQ144uSjLts/J1w9e7o48fTrYJnBrrZw/gnb3khIIhX+OmWB2FzyBCYeOpBcDCSE4lYBnrc
	M3+FPUNDPsRNAkmAPuoUXCPZoB4MPa5zLissOAfqLwOfhpLDgUAtefY9VYkRS5S/u7zvxrYh7kZ
	Ox+KiqhzGFwWrxPxrvBMBIuF//qgXo/oTf6aHRchoiHg/GvaBlFtLeEBxnzQ2wRQqrRmvaZo4Me
	0n2vpdhMu
X-Received: by 2002:a05:6000:45c7:b0:49d:7da6:7d4a with SMTP id ffacd0b85a97d-4abb3956500mr56552185f8f.34.1796323761998;
        Thu, 03 Dec 2026 10:49:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm800452f8f.56.2026.12.03.10.49.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 10:49:21 -0800 (PST)
Message-ID: <6ffb6ebb-dd57-4ff1-bb02-f4ac2ea08878@linaro.org>
Date: Thu, 3 Dec 2026 19:49:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v6 02/13] dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl:
 Add #phy-cells
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
 <20261202-nostalgic-cherry-caiman-e0b82e@quoll>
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
In-Reply-To: <20261202-nostalgic-cherry-caiman-e0b82e@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_104924_297908_D23C9872 
X-CRM114-Status: GOOD (  16.02  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 15:25, Krzysztof Kozlowski wrote:
> On Tue, Dec 01, 2026 at 09:12:50PM +0100, Ronald Claveau wrote:
>> The HDMI TX PHY found on GXBB, GXL, GXM and G12A SoCs is controlled
>> through registers of the HHI system controller and has no resources of
>> its own. Instead of describing it as a child node, let the HHI system
>> controller act as the PHY provider, so that the HDMI TX controller can
>> reference it with "phys = <&sysctrl>". The PHY itself is instantiated
>> by the meson-gx-hhi-sysctrl driver as an auxiliary device.
>>
>> Add the "#phy-cells" property (const 0) and forbid it for the other
>> system controller variants. Add it to the example.
>>
>> The HDMI TX PHY registers differ between SoC families, so the driver
>> needs to know which family it is running on. Add SoC-specific
>> compatibles (amlogic,meson-gxbb-hhi-sysctrl, amlogic,meson-gxl-hhi-sysctrl,
>> amlogic,meson-g12a-hhi-sysctrl) to select the PHY variant.
>>
>> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
>> ---
>>   .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml       | 17 +++++++++++++++++
>>   1 file changed, 17 insertions(+)
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

I disagree, this is messed-up, you can have the top HHI exposing the HDMI
phy and have a subnode for the DSI PHY, and there's a CSI PHY which is also
present in this pile of registers.

So either we move to `#phy-cells = <1>` and a single driver can register all the
PHYs and we also register the DSI phy to the subnode and mark it as deprecated,
or we add the HDMI phy as subnode like the DSI phy.

Neil

> 
> Best regards,
> Krzysztof


