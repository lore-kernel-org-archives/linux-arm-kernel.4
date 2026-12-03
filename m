Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFE5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jx69f3QE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GOvIqIDE;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2LhaixS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vzfu/VRIdYjbEkba4Yi2ZMjyG5Fu/bNn2e3mJ/LW4QM=; b=Jx69f3QE4s4DV5HdmXJopbfZxb
	kGQvQFQdYnbUfmDq1IOQ9Ud7+oQN0JR4TuZ9C/Pr1AgfKCzaJMziG5V5wVQGbvQ/y7VqWSitCWlL9
	z+D5TSLBCxLPsKjiNx5fNYSzteSUQwJyNjadrrRoxuOztOpWzM/MfSDSKD02T7VuYf4G550xotNSG
	vQVXlEOiPj68+hWkE2vxliDTqHiVkfiSTuupu8eGqB0KsNtIp3olM+o8Ba9KYbRnuEpzP/jV5DzOo
	1LLPeGuE/lMTxRe7LXjcrArOrnlyP/lHhq1K9C1o8oCF5ekBsirNs68leDjmBFZ4Ck9YuwoUM/aet
	pgPoyedg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCYy-0000000FpAD-3wqK;
	Thu, 03 Dec 2026 19:33:52 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCYx-0000000Fp9O-3XT3
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:33:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:References:Cc:To:Subject:Reply-To:From:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description;
	bh=Vzfu/VRIdYjbEkba4Yi2ZMjyG5Fu/bNn2e3mJ/LW4QM=; b=GOvIqIDESQOXOkLsuqntJFabFO
	GLq0/DYQsOUZ1U/lyAAWX3+aAxHdGIksUN4YQOJupmYaW/3bnDGxP6sNfRijhINB2VG8WfBD2dfhw
	En61JIEvbh6EmEiN39dCzko8O0iQBXTDdEIrO107Z7opCqnnVvs9ZLtdRLRivF0EM2dgDJ6bSvCVV
	2qITX80QUMZ6lGJPPH6l16T7s2ZYYkTNagM/X/1R9Iaht8GBe+awNm0WAlxK1Q9uAdCStOI1HeusP
	1/xOw+yQyJORn377s/ozuzpDoynKe+oNO6ZYUl/EO3XRmSW+Q3BFXIUzttcUXDie/Q+xX+w/iBXPE
	uZhyFuMw==;
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCYt-0000000Dcbz-2vuW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:33:49 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-491846221ffso170130f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326426; x=1796931226; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vzfu/VRIdYjbEkba4Yi2ZMjyG5Fu/bNn2e3mJ/LW4QM=;
        b=o2LhaixS6Sz6uXK8J+KddQ3c7FMXKytg9v+YOG/NSx+Dlz0BrZhqHokYYnr56GmanL
         j/01rmQiS6Rs5QXPJpvNTYujyaAsHZe1EufIaZrJTNsw7g0mr3pRS01mW0rd6POfxJ8u
         ZcUO5FNtHzBqxE3XhVQyEtmJLEcB5tknyc8zHgiz6mOe5FG9gLsqIQpvXhK9CjN1fD4k
         X9yOKH5K637zwqOjx9/bdgJV+MjZn9VivgHfXdutuErRNzBFCqrA3KdQj27YQNLHHxw0
         yJArP0vy8aQx0OOBY9DHShBYUVkjm/3Qoiy9paJtNFAE9AeCxG9JBQYhEMeRrNefN5O9
         7s8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326426; x=1796931226;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vzfu/VRIdYjbEkba4Yi2ZMjyG5Fu/bNn2e3mJ/LW4QM=;
        b=wzWqYzojF9Fakl3h5LXC+uK8uRHJIlUPXEApl6aaNEHIa5gdlgOgbfocAvVW5scP3W
         d/eh/RB7aKJHDMD/DIIbO83AxgNHR/4nhSNv8HNo+u+2ee4u61NIWosMAqOav6qZpn7Q
         U8lV4CCsHrEZKj0pkrLruf0exgl/jDzZuCFmQhCYTvQc9FuVD24G5RzhtT2cDxfbhUru
         aTswDGfpsuCU9JBtQDslDC4CraH1h2vAO4JnBZrqXStyBh5T1lhgfHdTB5VaI21S+v8U
         tXQpx2VRecZDZsHZ65qlvl5WVgBypT8SPG14HfG1v9RiVNw33oiBNV5S92dSIMKBaXuY
         Cjdw==
X-Forwarded-Encrypted: i=1; AL+hErEZNIHR6c3by1I+DBWeeZEBvbxYsRnMeLdlfikcl5KGjw6vjrB7XTZbBU4ze/v718dw37SAwSZTH49eV0A6yrLV@lists.infradead.org
X-Gm-Message-State: APuU4Z8hI29gdroOW3dnZUdz2ABTsyU82hYbdVoPYYfW0QvphRrpXSmf
	NI3kpEMSSxpPkj7QK4o/3R00c4BDl/mUZ/PBWifxlbwSqaakzi5ML8G7WzDJ57TIkCc=
X-Gm-Gg: AZFdTZfFsMM74ySdWuhKKvRMmcVbPOkq+RZvxNwOno4rMIG+krKCGBSAtADRc8fJ3EK
	bhaVbtgGZCuA62nQk3aa5ysNDq5slL1M4XOSZVgj6v2cAynqLE9knqrmfYlT5OgvN8Qp4pDbak1
	nUin7PObZk6Ri6uRq75LNuf/fW+oFFugRL7t0t5vwvS2675mSXD0T1k3PCCyiKSJYevrp4P4W4B
	gwAT9Zg+EXPfXoDl2DjUYNzUos0A5hgq5r2yFz8Meq76fzz2AWBR7oHH33fLqO0YSxWCpRMs0Ko
	Tf+OKIbSeNUza90fAl/EYBKyya5O/GabxL7sAyRycP9C12Uu/yFEZPDEXoQXlaU/N7fEiMwVtK4
	5OkSDKJMa+SaHhOk0c4yx5ntezvLz1lCi4uV3wrK8UEfmDXalbhgDbQeIoF3Us9jO7nrzBD77zw
	VrmUPRDXzTGNp+Kg7Y99yfEWpYlv0Owtidzy8oy0UyazAm6EabW1ZC/3yQsrs4joG2rsoo3nBHX
	ufRrp4BJlpiGhVvtpH7ROq4/MaqBIZuYpZjHN6+UwAPkxkK6Z0o6MOsKlrdY9WxD68Dfg6lcukH
	Xv2BTN+qfpcvXEQ4o6W8kuemvRAYXBxA21ZaisAu64Z+2RlEJkBK3I1CUrYWiT4SHsTyHiyG+/r
	LSn4QysMODACkfYhrc9LcBll4HpFM
X-Received: by 2002:a05:6000:2b93:b0:490:9fe2:6a39 with SMTP id ffacd0b85a97d-4abb1baac17mr64799723f8f.20.1796326425862;
        Thu, 03 Dec 2026 11:33:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm1056637f8f.22.2026.12.03.11.33.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:33:45 -0800 (PST)
Message-ID: <cf2afeb2-63ed-4336-9183-60fd33715cf3@linaro.org>
Date: Thu, 3 Dec 2026 20:33:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 8/9] drm/meson: clear pending primary updates while
 disabled
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <20261203-meson-g12a-osd2-v2-8-8a4a57d32e20@baylibre.com>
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
In-Reply-To: <20261203-meson-g12a-osd2-v2-8-8a4a57d32e20@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_193347_856326_51DC256E 
X-CRM114-Status: GOOD (  14.64  )
X-Spam-Score: -0.2 (/)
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

On 12/3/26 20:21, Guillaume La Roque wrote:
> A flush with the primary plane disabled leaves its commit flag set.
> When the plane is enabled again, an IRQ can consume its new register
> cache before atomic_flush publishes the update.
> 
> Clear the pending flag at each vsync after handling OSD1, including
> when the plane is disabled.
> 
> Fixes: cc0c43a0450c ("drm/meson: Use crtc_state for hdisplay and fix atomic flush/enable sync for vsync commit")
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_crtc.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
> index 70acb034b812..19412d0d7432 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> @@ -400,9 +400,8 @@ void meson_crtc_irq(struct meson_drm *priv)
>   			priv->afbcd.ops->enable(priv);
>   			meson_crtc->vsync_forced = true;
>   		}
> -
> -		priv->viu.osd[0].commit = false;
>   	}
> +	priv->viu.osd[0].commit = false;
>   
>   	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

