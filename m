Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564FF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JyNtEEX3;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xSKWrxFf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hv4uSe7W5/J1IrIQLVvGc52RWjQxzoor3ThEH1UlZcc=; b=JyNtEEX333bnUf0xDynnYKtATi
	lwYq0Vb+WL8le/gpvlfvcVDnj8Kn4UhndZh0DevOn7ahSJhCUIJ/jQeur1r2eX+qhskFPvI0j6NVY
	9EbJmx7CSazvBdo+ypTJA6JI5wMqwFIS8gpqRpNWbFZAZdw0FkFob/w2bfwn1lmLykLuCQdIrwX+n
	5yZqp71uzESz3fEQatOplPMRUbFnvZPEJ5GaN8mxiKR/4OPwfb4Oq4MWomzbCmeyGyJXJ17Aj8KN2
	s7FgHzGQ8Rj56RqMpq3uidaft1cm4DMXb9xrFqmqDCeKr1x+H7rstVKJ8zhD+hLA61g9+ydMuoXle
	FKccF/cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2BO-0000000164Q-2sd7;
	Fri, 11 Dec 2026 15:05:14 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2BG-000000015yk-2Lsa
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:05:13 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso668256f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797001504; x=1797606304; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hv4uSe7W5/J1IrIQLVvGc52RWjQxzoor3ThEH1UlZcc=;
        b=xSKWrxFfynGuPNDN1elj0X5W0w/997gnPkVBxMT2C+hYf8+V5VUWL4wgXRsKnjvHWF
         3Na4AYnRYcqsnfoSAUN3NPsvn2f1IAKUTxEdYzThQCShDksksm2YCzcrrybZWYzIbu00
         OsvVC8VJNoksa3D8y618Ft6k0Gv5NIz/QceSIN4ksW73TZ03Sms9jQgUBrziRp5Vtbde
         PiI80xsX/8kUmKbXUrFB1gtKjnUgeTnGxwPZqmFksQksm9cBP1wA0yOMqoeEVgO4GBux
         TVvU+furtnVxXGplIubuWICxanIMhyCDZrNbrm0a+17I1Y5zb6g3CywQ+c8JMUe3sNM/
         IfFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001504; x=1797606304;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hv4uSe7W5/J1IrIQLVvGc52RWjQxzoor3ThEH1UlZcc=;
        b=hoTv886RL6s9N1+yQsVdiesPCQUBInlaoLTL1JbauT2I2BgOpS2Egu4btLgQcPx1Lq
         JOPUwaWILJIklhvWNSN344F/N6pgtIftrOVObyh2i+LydeWm/l1zMB4/4ecmzqgUsc9q
         tVnNl/NEbILp30qtSvv4FqxW8anu15oclC4K+eBUN7DuEECjsm6dBVRUyMGoi3986/m+
         SMiFPRqsj+NwzuQIZr66afnD0cmov52MA+0zgIt2AfM2h7DE2gc1rdNfDxF6EGn4o7rc
         0BKmAMb2SzI9Szz4n4ikg0PBCqOaL0yfjmIiZj2s9V764K42jnLrPqVgmxKnBMFFK+4W
         mOwg==
X-Forwarded-Encrypted: i=1; AL+hErH5kCZ4cgMw1o2EsivPZMllLE9XaY5xNp9KQb49CIKGF3ZVdUK61VqonS9b7/HSLbarszot1+itVyIrIjak239o@lists.infradead.org
X-Gm-Message-State: APuU4Z9l3DkQQRgtTE5OGe6Y78U3g6AEYNQ2iCEINWkoet9UyIs3+OVL
	rZCK7Cex2y6wtDF87tRlGygyckVBxvNOgKdotwKvjGeobe4UGEvkIO2S4cI49a/Za7s=
X-Gm-Gg: AZFdTZceDuBnVw4RazhB/KUvjqT91Bjgl/QCMIbsuZmJ3NMyNdvKVhEBuvOQEvIcjCh
	wxygZ1jFh+7em6qIW3EhOLDYvaK8qi75KYHDl72hsdzTTkIfZkZ2uHqht5wWX2t9j1VQqURKx+/
	6+h5haV1FB7hwK2o362dhjFUGPLxbR+As0c18zXIQXU7DzQrwu1Fuv5hKbsrOXXHhiwv660yao4
	7cNL1yAmt6VqA2h3p3O8bvlJKnFarA/+PLy8oVNxipEgNCpxKurj26Kwj0kliccML8RFxxXsMpa
	Pj5sIT53/OjkWK24i929XHcpZGshzlXNMofJHNUEPXsu/VDQdvKOoikrawrZyoPj4Yduqfha7F8
	NyVWGbmpjH/+fGcwgb854HOoGXG51q1J9Wl4wLVcfpodWTaV4l3xYv4Fa9npdSyXe7BpfuW+wmb
	FFB4LNyy4stKeFmnCzxPQQB3nxp1FtPp77VQmsGWnluLUI69DAZLk+Cp0rmFQhlbKbfgSK/LLRl
	GGwMTHtPEHJKO8dxuxZCcVUeNGda9UOUQeVYbgyCPAxDC9mGDyBXixzuHandL9+C/7y0m411Z5d
	rc3/JOBTpn6ysMtujsQ8eAVGZ4/LPK5awZb0lMsXkrzKDv4WY3QSio0JwJN2E7W6iKjkEzvOXqh
	FnwAFZuLdDUYcLaZkHjxXOkkRU9g=
X-Received: by 2002:a05:600c:670e:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bc27a3fcc4mr55637985e9.30.1797001504130;
        Fri, 11 Dec 2026 07:05:04 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1642:30f4:8fc:e2d2? ([2a01:e0a:106d:1080:1642:30f4:8fc:e2d2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4b80e4sm53044615e9.12.2026.12.11.07.05.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:05:03 -0800 (PST)
Message-ID: <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
Date: Fri, 11 Dec 2026 16:05:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-kernel-dev@aliel.fr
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
 <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
 <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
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
In-Reply-To: <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_070506_949322_97421C4B 
X-CRM114-Status: GOOD (  22.38  )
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

On 12/11/26 15:36, Ulf Hansson wrote:
> On Tue, Dec 1, 2026 at 9:14 PM Ronald Claveau via B4 Relay
> <devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>>
>> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>>
>> When a power domain is found already powered on at probe time (typically
>> the VPU domain left enabled by the bootloader), the driver registers the
>> genpd in the ON state with GENPD_FLAG_ALWAYS_ON and never calls
>> meson_ee_pwrc_on(). As a result, the memory power-down bits of the domain
>> are not touched.
>>
>> pwrc_ee_is_powered_off() only checks the top-level sleep bit, so a
>> bootloader that enabled the VPU without waking every memory block
>> leaves those memories powered down, and nothing in the genpd framework
>> will wake them since pm_runtime_resume_and_get() is a no-op for an
>> always-on domain.
>>
>> This is a preparatory change: a following patch drops the explicit
>> HHI_MEM_PD_REG0 write from the meson_dw_hdmi driver, which relies on the
>> power domain to power the HDMITX memory.
>>
>> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> 
> This looks like a standalone improvement for the pmdomain driver that
> I could pick up for v7.5? Please let me know if you want me to queue
> this.

Yes please queue it, and add my:
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

> 
> Kind regards
> Uffe
> 
> 
>> ---
>>   drivers/pmdomain/amlogic/meson-ee-pwrc.c | 19 ++++++++++++++-----
>>   1 file changed, 14 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
>> index 338f70d77bf0..b3ae5cd7bea8 100644
>> --- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
>> +++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
>> @@ -392,11 +392,21 @@ static int meson_ee_pwrc_off(struct generic_pm_domain *domain)
>>          return 0;
>>   }
>>
>> +static void meson_ee_pwrc_mem_power_up(struct meson_ee_pwrc_domain *dom)
>> +{
>> +       int i;
>> +
>> +       for (i = 0; i < dom->desc.mem_pd_count; i++)
>> +               regmap_update_bits(dom->pwrc->regmap_hhi,
>> +                                  dom->desc.mem_pd[i].reg,
>> +                                  dom->desc.mem_pd[i].mask, 0);
>> +}
>> +
>>   static int meson_ee_pwrc_on(struct generic_pm_domain *domain)
>>   {
>>          struct meson_ee_pwrc_domain *pwrc_domain =
>>                  container_of(domain, struct meson_ee_pwrc_domain, base);
>> -       int i, ret;
>> +       int ret;
>>
>>          if (pwrc_domain->desc.top_pd)
>>                  regmap_update_bits(pwrc_domain->pwrc->regmap_ao,
>> @@ -404,10 +414,7 @@ static int meson_ee_pwrc_on(struct generic_pm_domain *domain)
>>                                     pwrc_domain->desc.top_pd->sleep_mask, 0);
>>          udelay(20);
>>
>> -       for (i = 0 ; i < pwrc_domain->desc.mem_pd_count ; ++i)
>> -               regmap_update_bits(pwrc_domain->pwrc->regmap_hhi,
>> -                                  pwrc_domain->desc.mem_pd[i].reg,
>> -                                  pwrc_domain->desc.mem_pd[i].mask, 0);
>> +       meson_ee_pwrc_mem_power_up(pwrc_domain);
>>
>>          udelay(20);
>>
>> @@ -478,6 +485,8 @@ static int meson_ee_pwrc_init_domain(struct platform_device *pdev,
>>            * prepare/enable counters won't be in sync.
>>            */
>>          if (dom->num_clks && dom->desc.is_powered_off && !dom->desc.is_powered_off(dom)) {
>> +               meson_ee_pwrc_mem_power_up(dom);
>> +
>>                  ret = clk_bulk_prepare_enable(dom->num_clks, dom->clks);
>>                  if (ret)
>>                          return ret;
>>
>> --
>> 2.56.1
>>
>>


