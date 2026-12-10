Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5541606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1PmFl2rF;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iVfDsJCx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G2ickzbvLNjnlHsyl/6inQrnL+Jifs2MYrz3LnD7c9E=; b=1PmFl2rF2TH/2wrAIqRgxVt2ae
	i3iSnd7CUZHDCJjhp0IkO/GQFA+iQvXP5E7Mw8GaADK3zHAJFuZ5Xrls97h4Gwa67wtWXsquAYebc
	TSxuvGa9wE/5Z4/BoVhKCQPDTVtX37p6dA+6MVWpwbiV6uiMVb8okItsAB0TLCzH19mROuNCjWTkU
	IrhysXrhJPoHGIl2W4msuqmGbY7RQkyb0sdIGIZxwLeFys4NFe3tsHJ4MX4QVSQfwhtj3vbIRg7HP
	XLkiaMVBk1B2oHPqP+b9k/sRLJayrXelp9p8YNjXQRVVyuyDpWYOLnjg+JTIo9J6W2yD5TUp3ybh+
	Sl//65eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfab-0000000FcQc-29hQ;
	Thu, 10 Dec 2026 14:57:45 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfaY-0000000FcOi-1jqs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:57:43 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so16887875e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796914659; x=1797519459; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G2ickzbvLNjnlHsyl/6inQrnL+Jifs2MYrz3LnD7c9E=;
        b=iVfDsJCxFDkIoAMZQ+XPHnYQV2tkVfjKOWv8NgNtmMlGxY69d9+7qV19+nWZmyUzJ+
         Oerf0ODvuY/keB2VFQlRUFHmwU+wF6KJ3FeWWjWgKOu9KEBNUD59z9IjqGDkE+MRZ74U
         5YqxAy9M9aQb4tjHf9oAOKG+TClEwMxHGS9jmJWo38u+eCRez+JhN/576VK6rBvznPEL
         VRl3g+LjDn0ESMPT1Epr5mMZmP+lieIUIxxMEAGFq9SwPhk9gbkUBp6ObH9rox+zfp38
         yW9hRG4Gs9zZYK/P0nJqZ4aXwCA3V/9BbJ5bWZGZg5Y+qwQKTuCBeP2UmOs9qnjOjevh
         CdvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914659; x=1797519459;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G2ickzbvLNjnlHsyl/6inQrnL+Jifs2MYrz3LnD7c9E=;
        b=ulmQ+Krc5G7KczbA02skoZp6QcdGFLH7FiZGaSzw+8JLpBTidUzSH9o4C7EVll9n+H
         DBdJUfJ0iybYYWJ4CcZMeLuw3rsqJBg6VMrjPPJbFCeZT1H8H+j2CSTrxZqqCB4rJaiy
         Adjtp7KpRHnjtS5DxNv1Y+uQ+u2iQoG5PjpjCoQskTFVHRmnf563wRKw3JT8xhsoS8p4
         2cOETuchIhzGdqR2BiW4N2F7f1H24pf6SCBoYEDNweKNBj/DgcGZ04GHtobIa8R0DGCB
         tztQ78wkzvSsxtJhAdzRqE42mTzVTbbv52TDvaTKKuSbufBISZAKe9+UfwEJhEq0LC7n
         wovQ==
X-Gm-Message-State: APuU4Z+9n0bJ481e+iWlKM1HprdFYi/W1jp6Qit65MXPGR3dW48RrS25
	V6+yJm8hLQDmMQmYpxzS53ZeEnYfdCynbWhqkgUVwzqD6fG2ZIzCVKN1t2xIBsdLF92hyNbQtTt
	2+iIX
X-Gm-Gg: AZFdTZf7X5p/MzJr0cDmLB95nEwiYHg5LAGDsGsK1/UVJKXYH8CC5n5enCrp5Abl69v
	Pu6/YPGwHSAhxigCq8rJTDJjX860hkJIRFcODoYrIaR2SDQUqhho/Hlol5dQmKTdCjjDAZIbAGm
	6f4hyycu3pjHI9JavdJW1Wy2d7qQ+vRzhd/KvwiKd3O8j6DQiE/1CxyawTyWX1m9ISlEdNtObMW
	Rz1bzaas2GgBeJi9xCmHz7VBhFsF1XuBAKGfow64pQ5gWGRN+ZU6NMbzmklhYjQYuI8kax/Yijt
	1/vI1RAHe2pHmLAcRnyXhodg2zLF9c+RtP3ACuHRqEti5kAS27GxEMWmxYDerLPtWCWARcQs57t
	Pjc/ySSJbXKX6z4bs/olMTjVde+1M2VkN+/QU3sx6Bl3wLgeQvPY3zkmatsAKscCJ+/5EOgAybH
	Bz1CkGMbg9gUy0l7HiqzWYMLtrnPraAkbGBQ/a8eNIuqwappqlHyh/LYtXuvj9JWdCWA5r7rL5Z
	PzMV0wv/VurzsN/A/PeFbD0So82OMqZmX6Tl7gmsOs0hxljIW5hQqvViv+sVu7mj6HH95cbLf03
	EOZDpfUvFkIKbVcdYOFKyRq/tWEzNryjjLMxhVAUq4hlBamZ0lgTzvfkBcD+0JQUZ+W7YUN7N5Y
	pjuYmgvqScg==
X-Received: by 2002:a05:600c:515:b0:4bc:1525:74a7 with SMTP id 5b1f17b1804b1-4bc152574femr44673575e9.35.1796914658974;
        Thu, 10 Dec 2026 06:57:38 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:89c4:c895:3c9d:1268? ([2a01:e0a:106d:1080:89c4:c895:3c9d:1268])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm14553205f8f.54.2026.12.10.06.57.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:57:38 -0800 (PST)
Message-ID: <9e555ce2-9adf-414a-8e55-6695e0653e0b@linaro.org>
Date: Thu, 10 Dec 2026 15:57:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 0/3] Describe the Amlogic S7 clock controllers
To: Carlo Caione <ccaione@baylibre.com>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com>
 <axq9PXZ3MC1KNUsA@macbook.tail959722.ts.net>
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
In-Reply-To: <axq9PXZ3MC1KNUsA@macbook.tail959722.ts.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065742_475339_BABCFA40 
X-CRM114-Status: GOOD (  13.47  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 15:56, Carlo Caione wrote:
> On Mon, Nov 23, 2026 at 10:20:44 +0100, Carlo Caione wrote:
>> The S7 clocks come from the firmware, over SCMI, and from the PLL and
>> peripherals clock controllers. Add the SCMI node and the two clock
>> controllers to the S7 device tree.
>>
>> This series depends on the S7 clock controllers series [1], which adds
>> the bindings and clock IDs used here. Jerome applied it to clk-amlogic.
>>
>> [1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/
> 
> Hey Neil,
> I'm going to push a V2 of this series because I need to fix something
> that just came up while working on a platform derived from S7. So feel
> free to skip this V1 and just go straight to V2 (submitting that right
> away).

Ok sure, no problem,

Thansk
Neil

> 
> Cheers,
> 
> --
> Carlo Caione
>   


