Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D633A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ja2fYFjF;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MZeP77Wb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UUO0KdmOXAwQoJEeMKT+VQTpVJ6hhF1SfB5kasVzsFw=; b=Ja2fYFjF6mPJSaYRKQk7LU6B6C
	0iJcbhxrZHkqeBSm4MGHgT6bkYQBjv2e7DVpfSeNVWfQPuf2fA92v2tVBNCbr+OVu6EsC5a6eDyhX
	oPpzWLPGgDw3ADrpRiBi6AUfIqtaX8BKqHel2bqn4iHP5azbVeeSF6xfUdy7PnVc6oSXtTMCYc2UQ
	FF1dORKOJxIrtLMTi+U8kKztIXk6wtUKwQAR23sBVYeFHG18ybtz+WMqyvYI3u2qC8ZuGLUBco1O5
	zuP6dDot6H9NHI1+dyNSigha48uswNyU2JY9G664AtyFHXeSSyGVHQY2mkVddmTyfzW+tIx2hEEm2
	0xG7XGLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvfF-000000001iu-2e7e;
	Fri, 11 Dec 2026 08:07:37 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvfC-000000001iA-3nYb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:07:36 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-48dee593f18so386645f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 00:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796976453; x=1797581253; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UUO0KdmOXAwQoJEeMKT+VQTpVJ6hhF1SfB5kasVzsFw=;
        b=MZeP77Wbx/wGSyXvZGeVH7Uiv9W25bkkNLbR5aIMRgy51VzbEYV65r7TA0HxzBDUlQ
         wKiQKYeWXahLlTKxpro00DK2epmbGWjxMoSR/y27UvdQqysyjkYnXuTtk2ldAB1mC2Rv
         JkzR5akkviYtICZ3g7Wo8b37hy2nl1ypp0o8qri57+X1vYsissEU1aGRd8Atmfp72QxQ
         6jwW5eVwPcscbt12T1Ab8f4WWGVtw0aXaY8blCEU3r5cCn5ui1R/Q0Rqd9tP2eDkJt2q
         KFqhTY2OCUpuc7UKHIFMpCCZD8AETLK7IMIkMH1d7fClLUHqlKRaNXWKH2mGB2EBDWnV
         9Hvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976453; x=1797581253;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UUO0KdmOXAwQoJEeMKT+VQTpVJ6hhF1SfB5kasVzsFw=;
        b=AXQBvEpGTD6QfmTZCjGdJZKvWVPLCyI6xHzsN0NeeyH3dTQSzswTy0AuJflkjG/orc
         T+3OVqxda5onQdIpsSkpejvud871qZmosrnTwFlbkZVX+EamDF250sE/j3C2kjvpliN7
         4+nTk1R/OKbuwEsyDxQ8z8SoyDxQtV1EJAGbyx3/FwfH/bEI9X27FpMzSXO8VvxxLzQT
         ZbBiTBlEVboi7cmy/cTT8+GPvh8sg87UDcOwaSBoDCHJmEU4s/un5zmu1tYVpP8Qblla
         yGZehXjsWwosZ9/tQMBTlFy47/6svvOui/OH1AfOFl3ilX8HieRZWEocSJTWbbWdxz1F
         4PwQ==
X-Gm-Message-State: AB4q+uFQdLit+9Ckbo51f2m6WWEVjWaImKvuvAXy2hnKAUeIrOvjIdjh
	VcJKZH5n7JYLKIpTlziGnRvMU0B61FkGeAngg8LArVO2qfa2DqFe8VAZs0awZN4Luto=
X-Gm-Gg: AZFdTZfbcZQ6e0yhliYKqXRgCw/aV7L+zbfFqCkI2fmE03LTMLkhdGiwTnKpurNFyBP
	F7qTWX7qGGpLiyk6sqcnKBJFyx1Ydox3mcCkLFry7f6NfnwozJnPbdzI5MlUjGSiWgzRfIvMI8M
	HcosmA95h6hWtebe0SpnCMi36pxJh4ecmLD6g+8oe4WB6FahTuHF8IW1vh2OsrqnbaGszKq7iyi
	pWwKD0hYxkNG6FkPRKotG6GM2g7BA6BLzb22RPFbgXWgHYc+KCBUHpwU5HvO6+dUn7z60jntTun
	c0DW2aFQfkwoJYhRAgcKKmCPV+3pbIP5epM7OXTnAl/OkVqidUtngaZWs/2aTgxf8zkhtSo7hvZ
	v5qNn0zF40p+QGFCs/TPzrq9kdLIO9HieM3zvdGD9SaYOuJAs8f+e7sOhhzCWHfRsxUV2NjYHyV
	MTIo2F0q4U/LNqj9z5HVVuGZg5kSr9De86Cf56//skiJy38daDWLHm09zEZxbRLQcIthDvqNsTX
	L+gsvtiIrmgr/6IWUrJD5CA9xRkiuIdJQXJnB1Ya01/QbjWH+VVg+URPzkRZSDgwYzKoS/auebG
	LM1GhIyKy1xShNVBvmu1kolY2WXAGDQptcoalYnoRChF3dHaLGZ0ayIesr5RtDyVxwXu5WcBc1S
	7h3H4HISrlvqoOA6hEufoxOTI6TDXww==
X-Received: by 2002:a05:6000:2992:20b0:48e:b62:d133 with SMTP id ffacd0b85a97d-4e339d66508mr1927450f8f.5.1796976452688;
        Fri, 11 Dec 2026 00:07:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:4f13:b985:acb:4d4c? ([2a01:e0a:106d:1080:4f13:b985:acb:4d4c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm3253081f8f.8.2026.12.11.00.07.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:07:32 -0800 (PST)
Message-ID: <a6c1ac3f-dd4c-45e7-aa33-c0863e185dea@linaro.org>
Date: Fri, 11 Dec 2026 09:07:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 0/4] Describe the Amlogic S7 clock controllers
To: Carlo Caione <ccaione@baylibre.com>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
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
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_000734_979198_E368A3AE 
X-CRM114-Status: GOOD (  17.10  )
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

On 12/11/26 08:54, Carlo Caione wrote:
> The S7 clocks come from the firmware, over SCMI, and from the PLL and
> peripherals clock controllers. Add the SCMI node and the two clock
> controllers to the S7 device tree.
> 
> This series depends on the S7 clock controllers series [1], which adds
> the bindings and clock IDs used here. Jerome applied it to clk-amlogic.
> 
> [1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/
> 
> ---
> Changes in v3:
> - Add a patch pointing the UART B pclk to CLKID_SYS_UART_B, its bus
>    clock gate, instead of the crystal, so that the gate has a user once
>    the peripherals clock controller is described.
> - Link to v2: https://patch.msgid.link/20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com
> 
> Changes in v2:
> - Prefix all the SCMI clock IDs with CLKID_SCMI_, so that they can't
>    clash with the clock controller IDs of the same name (e.g. PWM_G to
>    PWM_J are peripherals clock IDs on other Amlogic SoCs). The values
>    don't change, and neither does the DTB.
> - Link to v1: https://patch.msgid.link/20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com
> 
> ---
> Carlo Caione (4):
>        arm64: dts: amlogic: s7: add the SCMI firmware node
>        arm64: dts: amlogic: s7: add the PLL clock controller
>        arm64: dts: amlogic: s7: add the peripherals clock controller
>        arm64: dts: amlogic: s7: use the real UART B pclk
> 
>   arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 ++++++++
>   arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 83 ++++++++++++++++++++++-
>   2 files changed, 109 insertions(+), 1 deletion(-)
> ---
> base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
> change-id: 20261028-upstream-s7-clk-dt-f5b25465e9ec
> prerequisite-change-id: 20261026-upstream-s7-clk-3fbe6f33652d:v2
> prerequisite-patch-id: 9ce04eba818962dbb245b10f1709937eb8054600
> prerequisite-patch-id: a02fe1ec065748194293c458aae0bd6f6e7f152d
> prerequisite-patch-id: c04475f82637c268ace81e969b67c159a1b0ff4a
> prerequisite-patch-id: 8b60ed5e40d0bda09cc368292cdd7cffc621fd8d
> prerequisite-patch-id: 7e4acbe8258ab4bf7b5bfcaa0c7b764b011d8105
> prerequisite-patch-id: b9efe5d77d21ce83acca108e1050c5ae1dfe9701
> 
> Best regards,
> --
> Carlo Caione <ccaione@baylibre.com>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

