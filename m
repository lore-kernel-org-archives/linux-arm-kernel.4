Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21E7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zAsmU0EV;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IjBXg5Jr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zqETSvvmnrsuG31bE9S0dWI0ggvAkouCYp46LiyBNss=; b=zAsmU0EV87KXhY
	EzbyUS6VZSirHVEGnKqi63H3pQslqRFXFDv18XT7a41GAEbIfhHygPfuBRO78HTKzACI+5owawKxR
	8jPFSZngt0ITJgiEeSExcC07DucRrnznnM3kTooGPH157HCh7tmo1duu6jr/5Av7I6rSMwLsxjAKS
	EPlEGhP3OC94KaACq+38G9dNW5V5QYxqS+D992yqiCWLtYyjTfxMwQGU1BvZ0Eohh3XCzpqm1PsXj
	TKuw2TGsHD4EIiyD+kd7uzJCdcM3EzPYDCdxwGOdl01MGujZqq2Azt+sBE1k0rcyEEY5u3vvLTRR7
	Gx1N5wFZVYTmTaCysHDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiwg-0000000BNkg-3FUG;
	Wed, 02 Dec 2026 11:56:22 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiwe-0000000BNjB-0adF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 11:56:21 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so120704415e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 03:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796212578; x=1796817378; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqETSvvmnrsuG31bE9S0dWI0ggvAkouCYp46LiyBNss=;
        b=IjBXg5Jrv6cELT3DrhFtP496TQoVHLzlnMTeZolGvExBwv7DOLf8M57XS2+6Rn7kNW
         hxKIoyxYmAK7CpvMCJNzIEKCqMVd1a0Hv9DofAekD2p6YPVV5T538XB00QENsUSFbHSq
         vSYKkSrCyfE0rnu3AhXkIm/HcAQJj+eAhKqvx50evLdog4VzLum07meBBW3d/YT67632
         dvdtRXqdJb0CrJ4e9YeLuU79CUikcnxUaGzFh22UQJxhOv0gruNYUInIKSU7DXK5lBpz
         J33INW4aU01GOixBJxM4Xl0CGW8/t2pjDrL4Z3oEQ4rmPE7r8iAIFripWy6mvQi3ADMg
         8IVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212578; x=1796817378;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zqETSvvmnrsuG31bE9S0dWI0ggvAkouCYp46LiyBNss=;
        b=FDnq7aIQ2eHWGweRVGfbFZlXghwSPsLsM7ay8CUs1g+vTOVdgYYqBDAGbxOKbqg4oG
         nGpKFsqdil0VVANbBN/eoHv3TzafRbK3FMm7V0OA5efm/xCD2wWcfI5ZzQr/Cm5ZeFoo
         voddZQK608WaMpUDyaiMuIOqpFsyDvHQFYuMoCpUAt1ztNcsByVI9pRU24tpcKeMTrqQ
         JcrGqfgwiUCyST7l/dmUIDK30yRK9WRisbAnL6P3+n4gLZJKwDv7sag4Sxd5RIC0GcCy
         b5l6xn7eqGo1LfyVs1cDlCJlH1kRwVb1J0nlap7vmnaFm2KxMAWYBWpYAXzc4oPkCcg1
         xOeQ==
X-Forwarded-Encrypted: i=1; AL+hErFXSwz8jKlgMrc4JXbsjAm2T52t4phuGY5HP7ukEqRt7g3+Zzgj9j512C/mmLznbZSYRR5FChd1/swdC1pXXbdL@lists.infradead.org
X-Gm-Message-State: APuU4Z+voWb95V4Q6XU4DpYhAxc6tdK1iVmKHfM+Xar/at4QrypExYeD
	/ha+aPrQ6YqyJUs2oFsM5HTvEs53g0vGd5WCCHTNCT4IeuZiSy/g4AZdptDpLOiQi2E=
X-Gm-Gg: AZFdTZeTufJUxSN7wEFMRue4durfHCHGT8bottdnyXD5AJtBf+95SMN8IaUu/nEJ9QC
	HUdy86pMjvnhR/J3gQG5xGVyGsUT4fWK0Ka+y3prj34KVWUqnT+nOHuMBUlO2wrSHUBI8CWZinY
	Or70hSvJHvxRw3ozlGyFtZ4UNp8VORtOyW2JGu1TjqT0PG4DnC1laU7JhtG9qB+CbJQf+XJ3nEp
	N4R8+orl2zrX92ar2QyOgUeCy5IhYbsSTaWe2YeRzGD+AP4L/X3qq+4n06atV0ipfTvbJmtbO1U
	lHAx9VmFu5IOwcFE5Djo6qEjzK09AcB+kcxeWZ4erhAXQaJmNV3osQ5AJt8rx59c5KrJ4J0nCxe
	z4n1JyrrYK7pqTkeB3b190HdBvFGAOnzwscRqGW9D+l+jEaQervimtQ5sNfse1YsHLVIW3aN6Z1
	W3Ego+HdpydnTIbZkQAysI5y3/DsBXNWHYxCj/FWHYvZL93wWdfxnpBYpC0Ee7V3Exe0a68SmKU
	o5f3vU1OyCE8Nd5Uxpo7twG6a9EDHcifSbqnsV7sT5oU/JTo7prNUfFsGRbP15qHc5+yFOmMAdk
	rGXlYhqODJJeWqAPYkiUAxT8rO/nZcmwtDsULyMZ33amJMrpcJALBOm14xzFOfviClkqgQBg/SW
	0g9o3og==
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr745191865e9.32.1796212578075;
        Wed, 02 Dec 2026 03:56:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda? ([2a01:e0a:e50:3860::642d:5bda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm566427185e9.3.2026.12.02.03.56.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:56:17 -0800 (PST)
Message-ID: <e1a5fd7a-0fef-49ad-b74e-c5b721c9149d@baylibre.com>
Date: Wed, 2 Dec 2026 12:56:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/8] drm/meson: parameterize the G12A OSD color matrix
 setup
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-4-aa982300c20e@baylibre.com>
 <b43c8837-66db-4ef0-88b3-5407740bb77c@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <b43c8837-66db-4ef0-88b3-5407740bb77c@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035620_209918_34808E4C 
X-CRM114-Status: GOOD (  15.12  )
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
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 01/12/2026 à 09:28, Neil Armstrong a écrit :
> On 11/30/26 22:57, Guillaume La Roque wrote:
>> The OSD wrap matrices have the same register layout at different bases.
>> Select the base by OSD index so both RGB planes can share the CSC setup.
>>
>> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
>> ---
>>   drivers/gpu/drm/meson/meson_viu.c | 32 
>> ++++++++++++++++----------------
>>   1 file changed, 16 insertions(+), 16 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/meson/meson_viu.c 
>> b/drivers/gpu/drm/meson/meson_viu.c
>> index 2716d970fe8c..eb6a6f44cb2d 100644
>> --- a/drivers/gpu/drm/meson/meson_viu.c
>> +++ b/drivers/gpu/drm/meson/meson_viu.c
>> @@ -78,32 +78,33 @@ static int eotf_bypass_coeff[EOTF_COEFF_SIZE] = {
>>       EOTF_COEFF_RIGHTSHIFT /* right shift */
>>   };
>>   -static void meson_viu_set_g12a_osd1_matrix(struct meson_drm *priv,
>> -                       int *m, bool csc_on)
>> +static void meson_viu_set_g12a_osd_matrix(struct meson_drm *priv,
>> +                      unsigned int index, int *m)
>>   {
>> -    /* VPP WRAP OSD1 matrix */
>> +    u32 offset = index * (VPP_WRAP_OSD2_MATRIX_COEF00_01 -
>> +                  VPP_WRAP_OSD1_MATRIX_COEF00_01);
>
> You can simplify as:
>
> offset = index ? VPP_WRAP_OSD2_MATRIX_COEF00_01 - 
> VPP_WRAP_OSD2_MATRIX_COEF00_01 : 0;
>
> Or define:
> #define VPP_WRAP_OSD2_MATRIX_OFFSET (VPP_WRAP_OSD2_MATRIX_COEF00_01 - 
> VPP_WRAP_OSD2_MATRIX_COEF00_01)
>
> and:
> offset = index ? VPP_WRAP_OSD2_MATRIX_OFFSET : 0;

you're right i'll fix it .

>
>>       writel(((m[0] & 0xfff) << 16) | (m[1] & 0xfff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1 + 
>> offset));
>>       writel(m[2] & 0xfff,
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2 + 
>> offset));
>>       writel(((m[3] & 0x1fff) << 16) | (m[4] & 0x1fff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01 + offset));
>>       writel(((m[5] & 0x1fff) << 16) | (m[6] & 0x1fff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10 + offset));
>>       writel(((m[7] & 0x1fff) << 16) | (m[8] & 0x1fff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12 + offset));
>>       writel(((m[9] & 0x1fff) << 16) | (m[10] & 0x1fff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21 + offset));
>>       writel((m[11] & 0x1fff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF22));
>> +        priv->io_base +    _REG(VPP_WRAP_OSD1_MATRIX_COEF22 + offset));
>>         writel(((m[18] & 0xfff) << 16) | (m[19] & 0xfff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1 + offset));
>>       writel(m[20] & 0xfff,
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2 + offset));
>>   -    writel_bits_relaxed(BIT(0), csc_on ? BIT(0) : 0,
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL));
>> +    writel_bits_relaxed(BIT(0), BIT(0),
>> +                priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL + 
>> offset));
>>   }
>>     static void meson_viu_set_osd_matrix(struct meson_drm *priv,
>> @@ -426,8 +427,7 @@ void meson_viu_init(struct meson_drm *priv)
>>           meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL))
>>           meson_viu_load_matrix(priv);
>>       else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
>> -        meson_viu_set_g12a_osd1_matrix(priv, RGB709_to_YUV709l_coeff,
>> -                           true);
>> +        meson_viu_set_g12a_osd_matrix(priv, 0, 
>> RGB709_to_YUV709l_coeff);
>>           /* fix green/pink color distortion from vendor u-boot */
>>           writel_bits_relaxed(OSD1_HDR2_CTRL_REG_ONLY_MAT |
>>                   OSD1_HDR2_CTRL_VDIN0_HDR2_TOP_EN, 0,
>>
>
> Otherwise:
> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
>
> Thanks,
> Neil

Thanks for review
Guillaume


