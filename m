Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD5B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 08:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZCkQw4xT;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GqeK38sH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i9qcbuQtYt0xPlnxCKIYAvqC1v9Q5FMpsx5ecglja+I=; b=ZCkQw4xTmp12V5/e7E6La2fTAV
	fj1wHonqiZVn/u07Fjk5T7o20H6hw7UAe/FQ939YfRzfGtSZQzvIF3pu8dBT362ZRDqK2ftRxaygI
	sx3M8OQc1cst8HYDODxX6sZmp14NYSD3q6H7BpTHYQ2aGgiGmT6VONjuJePMwscT3Gh9tbVvd95WP
	/3FwIx0x8oZEH/KiAbpa/8n06kUvyxHYrZh93UF0Q+lFJa2Vdh2mr47+9zrJb+Kb/1rjsx/6CCbLS
	dNc85BPRALWb19szN1p/jC0oAVVXgcsVDyDbKtL46QnVFEslRAmziyviqEKbYL2ipxj6wceZa2hwd
	y1Z7vFfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfQV-0000000AcdM-1EyH;
	Wed, 02 Dec 2026 08:10:55 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfQQ-0000000AcbU-1KTL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 08:10:53 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-48e47347279so7768299f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 00:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796199047; x=1796803847; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i9qcbuQtYt0xPlnxCKIYAvqC1v9Q5FMpsx5ecglja+I=;
        b=GqeK38sHVdT9eJtHqhqxz9xoZdCA7aI64VXUFoGlxG5BXtD9CPCrh1yu+nxEDXI3S8
         V8YLz5Pfw5WlXz+74ZjnFxsvnKYRQ49Xjw8QWYJ0/Ai+vQUBFAPxrqpgaId5JBVhVN0W
         mbfjixIoPx9KHcOYMiQ0Ii3QtZxEp8IqK2o2BINYuKRus6ePTpBQnh0ITtb0RmJAfFV5
         /vRu1OaKlMPDeu2mlV8fsLBFxn5952x2Y75LTWUxg6csrIURC5XuPpcKq0qjtNFK+vSd
         NFA9k0YP6IM4LSrSr3JFys+2nMVNpyDvl14Slg7hxMJrKEag0Zoge6vzPn0CZpBv5wxI
         9d0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199047; x=1796803847;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i9qcbuQtYt0xPlnxCKIYAvqC1v9Q5FMpsx5ecglja+I=;
        b=uqjpZu6ixhpc37NmlgwNrSDHcayGAyv4FT/N/3jAZ435QJg8+zXOuwMBUtEl5dOoGM
         ZtvfJ9A5sPFtPhBAxe5w35IxRIg9UI6rsiYxbX2FNuglnpK14ZDdUMTegyoZUd80RzS1
         yhLGtxgPSbzjL9xuHI+Pkl+KT3vdJ/++QqO0CfG+UXQQmTTExpY43XKqvlKThaHVlBJi
         NdMgOU3VjlIj+IE2MYNv+XhMQYMAZOigcjgUVQWSXH2RKuwik0RcSWhyNrJ6k+DibeeH
         JGNDPMLexnqnJ1K6lKq+IObR6HW7ZjDCM4twQ1PWLOpyZ/bOzTZOEGO5VPxDBgylE3ie
         dAEQ==
X-Forwarded-Encrypted: i=1; AL+hErGkHq7q3T27lAQmAL3SIGnuiUCvER4nZ/T9pquVH/GLyXNmjOo9u03sPT7JL245ZP7R2sRiyuOlBING9T17XbBx@lists.infradead.org
X-Gm-Message-State: APuU4Z+myqXBFXtf+TyvVwezYIa1TGrD/sEwgKkV/I2u9+fCeIkoKWyB
	o5C4Ap+c2LKAU3BDq3dlqD9SfEG4jkSMedcZs+xFSX2DedeLUCX9BK+1VRZuRREmo/g=
X-Gm-Gg: AZFdTZcijo0lrZ9hR3DRQve9wUXDooOaq8E3aHmeqgvilwebFJgKh1V883PWd6NTZba
	GfpQZmN5huEOjU+j34mdcbflfnRAFws0U5+4B96z9IgolE+IIP8NqgY4vyFpIq6h92lyvPyRR4I
	Oiyy0mDUjU1J0KiZX7rXk6pewH1DJDfKLTYNyNje5E34nwSWvIxNne9kQt5QtYVK81dJF64kK33
	g3K9bSj4vNjAiHu1NOM5Qm3RGts+hEhsbYGjn/wzrpFUn4nSD7yPfbo62Vm9HTPd7a7UdOiKYel
	spHYaphDkAZfBat4OgqhcHbSHTQGEto0rQh3q0LgkR+hj11stz7tn1+SSpIBPidR3mNG9iMqB/j
	Pmuwn5xnrQ9s4izhidilLuVr/XPh5Y0DhwuHT9EZbLPP6QxyD32sLD5THUsHFfHNjWLh07NgE+P
	BsQqu8TGvJRNBnwkD45wud7JZ14PV1z72b7ZmQKDlhiC4E8lRClpF/JwyEnQJn1idaQ4n+iU4ZJ
	/KequCBO8Gk24UhBqlf2EDjpcCcemm+u7MBxrcn1+tbjxKwzRx4IvoTtyNOTDxwVEp/ISnJq18+
	7mZRBbPvxHqMhH9GHv6a02TeGGA+tWMtH95fqJDGVpCP+8LYrfXq2XbEQzjmWTPqIABfy4sJjOt
	N+GfvMr6E
X-Received: by 2002:a05:6000:2385:b0:497:9e2a:b1e with SMTP id ffacd0b85a97d-4abb36787a4mr78754079f8f.9.1796199047053;
        Wed, 02 Dec 2026 00:10:47 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:70ee:b799:4e14:5156? ([2a01:e0a:106d:1080:70ee:b799:4e14:5156])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm85901416f8f.55.2026.12.02.00.10.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:10:46 -0800 (PST)
Message-ID: <fd93b20d-36ec-4105-8e99-6f0e9f528cc4@linaro.org>
Date: Wed, 2 Dec 2026 09:10:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v5 02/12] dt-bindings: phy: amlogic: document the Amlogic
 Meson HDMI TX PHY
To: Rob Herring <robh@kernel.org>, Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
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
References: <20261127-meson-drm-create-hdmitx-phy-v5-0-88c43eb95468@aliel.fr>
 <20261127-meson-drm-create-hdmitx-phy-v5-2-88c43eb95468@aliel.fr>
 <20261130143715.GA412731-robh@kernel.org>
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
In-Reply-To: <20261130143715.GA412731-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_001050_605775_1510188F 
X-CRM114-Status: GOOD (  14.72  )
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

On 11/30/26 15:37, Rob Herring wrote:
> On Fri, Nov 27, 2026 at 04:27:03PM +0100, Ronald Claveau wrote:
>> Add a YAML binding for the HDMI TX PHY found on Amlogic Meson SoCs.
>> It covers the GXBB, GXL and G12A variants, which are described by
>> their own compatible strings:
>>
>>    - amlogic,meson-gxbb-hdmi-tx-phy
>>    - amlogic,meson-gxl-hdmi-tx-phy
>>    - amlogic,meson-g12a-hdmi-tx-phy
>>
>> The PHY is a child of the HHI system controller.
>>
>> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
>> ---
>>   .../bindings/phy/amlogic,meson-hdmi-tx-phy.yaml    | 33 ++++++++++++++++++++++
>>   1 file changed, 33 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
>> new file mode 100644
>> index 000000000000..c5dd1036c375
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
>> @@ -0,0 +1,33 @@
>> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/phy/amlogic,meson-hdmi-tx-phy.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Amlogic HDMI TX PHY
>> +
>> +maintainers:
>> +  - Ronald Claveau <linux-kernel-dev@aliel.fr>
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - amlogic,meson-gxbb-hdmi-tx-phy
>> +      - amlogic,meson-gxl-hdmi-tx-phy
>> +      - amlogic,meson-g12a-hdmi-tx-phy
>> +
>> +  "#phy-cells":
>> +    const: 0
> 
> You have no resources here. Make the parent node the phy provider. You
> can use a auxillary device if you need a separate driver.

There's already an analog DSI PHY phy provided by HHI as a subnode.

> 
> Rob


