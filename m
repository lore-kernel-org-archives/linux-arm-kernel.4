Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8AD1606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bgcewGcq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uxJLttM5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WQPUrEVZWsh2tp0kr0jAQzST0U9Htl8oWHmSdK7tYfs=; b=bgcewGcq2hel4b
	Mo53BYogBqseMJmQcG+bMcXPjy7RL+WebleZxQD+bg0kwvGalJQkgDrwEx6aqCzYWpG+s9OogTB28
	0gYfOglv2QxsQ0jrMvQA0xmuOq1Jkt3DchZmBoJ/tNWETwv/9XSxV2gYiCl0Hnb4x3m3AvTfcM8vH
	eTMuya/mOpClqkWYsVo3RdQEMe/DyIt5CUifX9vH0ilZtLtxUh1ssSbiZrDCDp2lQuGb1tQQOPuAR
	XtpiZEpnhpI1/qAdzdXUXPaqef+MCD6qzdfk7//aowhzbx+9HE5AoJH7RawykkiFBbVOZDMqc3ETQ
	jIyBaVrqCAeIQgUBZCtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6cG-00000007lSZ-29wi;
	Mon, 14 Dec 2026 14:01:24 +0000
Received: from mail-pi2-x0a.google.com ([2607:f8b0:4864:3a::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6cB-00000007lRi-3oYO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:01:22 +0000
Received: by mail-pi2-x0a.google.com with SMTP id 41be03b00d2f7-ce116651417so1924065a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256878; x=1797861678; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WQPUrEVZWsh2tp0kr0jAQzST0U9Htl8oWHmSdK7tYfs=;
        b=uxJLttM5gffOEz5WMOMYvP25BFQ6hQVypJu4DyvNPr9BDROowinxK494ItYOz1FlR2
         1GSd4rHCDkCSbO+rHdYhv93AfRsxm7gFkGJ0wxv3o8SOg0zj/jU8po0hLF7D8lor9a4l
         r2WVuCC500PGL1DWV2+vNlYAuusVY/ZMCuJ5CnzA+E+atsY4n5LTN0lWdzXlusW7qQ8L
         mGARzM1+XL82gxNOUQos7tG6A/3SBvcsDPKHn3HANG5VcH/gGHcl3r0jOqTz1RTOTOcd
         1kl6f5Ogyumkl5D8QNtwGDS7AmeFy6NPcK9SfrqUzHIXbFNoWmZXaScTyJOyoPFUVUpV
         K64g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256878; x=1797861678;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQPUrEVZWsh2tp0kr0jAQzST0U9Htl8oWHmSdK7tYfs=;
        b=yBQX4MzJrKTbaweyEhiiZpQLd8EN0TzuqBnDgEBK4U5Hg6niFtAKVkPoyaHaKIvDht
         KlUvuPz8owNoISO54/RXrNf8iumahlJ2STopK97xuDGIWkZ7uiMofpVwKwsDvY0/yTV+
         42uwWXSwjluQnlc+zOewvLSHqKq1zw8Uw1Y/0zGurCLsqdwPic76irFucn4riZpoGPCa
         s+K815OFybLhDuKwhXFpDr7Xdwt5o71+JkCDOY7TGL3yIJmMRnHW6UeoTS2UUjfWTG6O
         m1cETmTfpnZ+HIdPSUJKZfALY4g47HvMWZcP/ud1AswL0MU45pngacDTDyxqfq4c44IM
         XIag==
X-Forwarded-Encrypted: i=1; AL+hErE2a24U4unXDh2JFCfsAUqXMZvPfZSq770j3lkYWWnH37co9bxmCyBGuk1InPw1EmCQB1YsNMeGLJavQE3/+cBH@lists.infradead.org
X-Gm-Message-State: AB4q+uHmn/BH4tDCKB6nmQYJhe6iqBpXDhfx6odcXBio1Khnicc3uVHb
	wIdDWl0u1vcGgUnilx8m/0wx3/5vnk4RGaz0RGSmkRh9fc2ZzyvB77ot
X-Gm-Gg: AZFdTZe51jUY8XWNPzfkU9yKxG4RiZmYx/NUHh/2bzelU3+BFksAjmux16qmarf9E2M
	lZU2OevvU+/gOBgCVzkuqsXvPqCD4BxxWfLkQC7DoMg8en/Rz+ab8kheGgQqe0psXXGgOscHU4D
	5+cjsgOXTfGwlw9Lpen+CAiPmEH5vFJ/mXRED5QYAGOFeEVIub0SR6fljGRW+dQt+xhkhJum6rm
	S/zgyDZpJtjudgAY12hmZY6LPoTAR0p9s0ryzQE06eIIXdAy/qtp3cD2R5/YO1IRscDWD0u4OdI
	RVlCMQQ7tcTmkZY0TjgYlAVtDqoHMvBWSUip6GSXhLf/DACUP1XkhHaG3Uqn5JS2V58Lqp/34gl
	OuoKtDukoaAVDoBzeD7OYWPzJ38eqHqKJVBIXTRS7d0DkHtlge6Lcd3dzPex9j99EDZQrumqmKH
	zl9fm7GqiJVMkopduVaH56CGSlE1jaBl6WXIlPG8E33sdva9TBo7p7j/o+grX7schOHEVI3lM2j
	wvdtGaFLLYiZ3hGbQyBUaMYXfsz0KqTvP/K4XvKdlkYSrRlCxiQwQlx32DZUhRYYIGAjcPIE3fx
	yM1dOR1ugVq0nqBCSQosfNP35OxulhgI7gM+aHK3c7RADyXLn6s=
X-Received: by 2002:a05:6a00:2e93:b0:8e1:3062:d2c2 with SMTP id d2e1a72fcca58-8e9e97178dbmr4532808b3a.27.1797256878237;
        Mon, 14 Dec 2026 06:01:18 -0800 (PST)
Received: from [0.0.0.0] ([129.126.71.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea451741d2sm3645516b3a.34.2026.12.14.06.01.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:01:17 -0800 (PST)
Message-ID: <d0ae66b8-582b-4bfa-9e92-ef25d5e04cf2@gmail.com>
Date: Mon, 14 Dec 2026 22:01:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC/RFT v2 02/18] clk: meson: pll: add support for
 fractional mode enable bit
To: Ronald Claveau <linux-kernel-dev@aliel.fr>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-2-e23b60e8a3d8@aliel.fr>
From: Chuan Liu <chuan.liu686@gmail.com>
In-Reply-To: <20261212-aml_pll_clock-v2-2-e23b60e8a3d8@aliel.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_060119_963502_072319BE 
X-CRM114-Status: GOOD (  21.84  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

On 12/13/2026 4:44 AM, Ronald Claveau wrote:
> Some Amlogic PLLs require an explicit enable bit to be set when the
> fractional divider is used.
> 
> Add a new `frac_mode` parameter to `struct meson_clk_pll_data` and
> update `meson_clk_pll_set_rate()` to set or clear it depending on
> whether the calculated `frac` value is non-zero.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>   drivers/clk/meson/clk-pll.c | 3 +++
>   drivers/clk/meson/clk-pll.h | 1 +
>   2 files changed, 4 insertions(+)
> 
> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index c7ef84c8a23f..2caca36f7105 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c
> @@ -490,6 +490,9 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
>   	if (MESON_PARM_APPLICABLE(&pll->frac)) {
>   		frac = __pll_params_with_frac(rate, parent_rate, m, pll);
>   		meson_parm_write(clk->map, &pll->frac, frac);
> +
> +		if (MESON_PARM_APPLICABLE(&pll->frac_mode))
> +			meson_parm_write(clk->map, &pll->frac_mode, !!frac);

For additional context:
   1. On older Amlogic SoCs, DCO-based PLLs supporting fractional 
division or Spread Spectrum (SS) typically have an explicit control bit 
to enable the fractional functionality. Newer SoCs have generally moved 
to VCO-based PLL designs, which do not have this control bit.
   2. The frac_mode bit enables the fractional functionality, which is 
needed in two scenarios:
     - To achieve finer PLL output frequency resolution.
     - To enable Spread Spectrum for EMI reduction, where the fractional 
value is dynamically modulated.

Since our PLL ops do not currently implement set_spread_spectrum() [0], 
setting frac_mode based on whether frac is non-zero is sufficient for 
the current implementation.

However, once SS support is added, this logic will need to be extended 
to account for the SS enable state as well. The condition would be 
conceptually similar to:

if (MESON_PARM_APPLICABLE(&pll->frac_mode) &&
     (frac || (MESON_PARM_APPLICABLE(&pll->ss_en) &&
               meson_parm_read(clk->map, &pll->ss_en))))
         meson_parm_write(clk->map, &pll->frac_mode, 1);

In other words, frac_mode must remain enabled when either fractional 
division is in use or SS is enabled.

[1] 
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/clk-provider.h#L293

>   	}
>   
>   	/* If the pll is stopped, bail out now */
> diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
> index 1100bd795056..c8ca0a037413 100644
> --- a/drivers/clk/meson/clk-pll.h
> +++ b/drivers/clk/meson/clk-pll.h
> @@ -24,6 +24,7 @@ struct meson_clk_pll_data {
>   	struct parm en;
>   	struct parm m;
>   	struct parm frac;
> +	struct parm frac_mode;
>   	struct parm l;
>   	struct parm rst;
>   	struct parm current_en;
> 

-- 
Best regards,
Chuan


