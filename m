Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D774E606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 04:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WxlL1XUm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAiYRGlZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=; b=WxlL1XUmdfqJZLabP3rZ3hIfXe
	KP5uOXzkD4KxPtUdTPq+cXHtCOEIthnQu245v6/sk8MENg5Pp/WmBuAKHP0506eWVTPMkxeX3Zgap
	bVF/+vaKSoV8YD0PMmL0s/UXOqdETKtM8oWVVcPvcHBosjsi0KczQCWy4tZsHKT9UVWIUnJmxgGgf
	YSP4ECNSpgJ46+q9YOTnczygZEKVYI1FknR/x5SwFLItrv0LNa02JHvqn3DwNmzjQs4VAItAZFM63
	4QZCcnX61AwhfuTwPmRtQ0rFw4deeuHrOifRCAUhqUz5oHfMAb81Kwdi0R2evKEhMUIhORJlM4/Hh
	xjrvdebw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXslI-00000003BGx-1pSp;
	Mon, 30 Nov 2026 04:13:08 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXslF-00000003BGY-0U0G
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 04:13:07 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-15ea896ddc8so16395660c88.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 20:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796011984; x=1796616784; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
        b=AAiYRGlZ3Lm2Wbf3kxDeYrwJ3pxbjjOlLjf9HUDgWywcGOHRJwYhKCGZmHZzx8M3fp
         HTG05wD4ltecDuAZK5/TUd7ZRF+lJ9kDs8qfrnsOs+sg+7FAm/zp6jIB4rH4OkAb0KiM
         PWOwkBF9unDDypjI/xdBKZ1uiPIv2g0EtN07JBrOI3rrTUoUUi2zfXHg6O1p7e0MoWTG
         kJiQ4W+7DI4QFXIbWysRTrFRCoIRQ/NkIp2tpOI8N+yd1puA3WWH+H0WgLUON7uMKfyM
         wleS/A7fPIOLdeyl1NC+4XO0EsycpA8AHjUc3ObdNAbfGqL6M+Z/aKS+E/YIyHYRcGEF
         0H6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011984; x=1796616784;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ud5jaW6/p6/GirLiV3/nLyaaIVFde0Vf873lrmvz1Vw=;
        b=RAbIhamXW7RCPwKdlYjbf+KgQ8r9WfdVCeujNkt8Yl45nUYzvi+dHGw2rWAvrWKUkW
         hZKKR/z8X1vgIxUw1sxiYt/rOovP/97DdO0L16LWodZRjar6Wp5k0eeWQL9qoYBUfxRw
         l7NXKQN+uJIvyD8/d2bZ1qx+y3ePc/V7LThhlRvyWKPpSEJCMPbi8df6l6ruY/Hkr/lZ
         cVbt0Xr01JH7uYfQtmYFb6ZGw8ohRSn4f78dqVGakvMwKs+ga1Gfoayf515vPha4GlOm
         2yxqQbOp2oxYc03YtToq5EfoCmHNaFOdWYONgK5lKl7iYMe6K5KJyE7eRsYZKswFb/ge
         zHBg==
X-Forwarded-Encrypted: i=1; AL+hErHaE3sQSN6Pkkc5itwHJfy+IvvA3dBw+dQJDpIqZPk5CoGjW8jiybo5I5ZeyBHtJ7rl5/+Kh+mGAUEzTv5TL3t/@lists.infradead.org
X-Gm-Message-State: APuU4Z+tAB/kHb85B0Hx40gLEaj+uz3DCSP/eDHS0k1cxQrB9dIQtJu4
	OECDubZVioAVem0WBMdQuS9eJ9LPg18TgycWMMbN9nt8tYFUIXxb8pEF
X-Gm-Gg: AZFdTZe9mY5fKM5uAmuLqADekGtFA/BiAnWAqujFwJHVjMUotjX92WAKRAYYwPr3Vqj
	QR8V6cQGmQviVQyWu5ppGM53KjL9iT3CM8mWkBeTv15As/X+hOVb57EaiHxiDQ1rFU9zczdMzr5
	caEXVZjEvGzSqVXpABemrKl+M0bSqhVbdpBbS4lIgPLWKDRUA2yRzYZ3G4c0JIlphyzafbSFNZC
	/mnmFq4OvCTObxarjmlNUOXrVwP1Xn60HcRrJlBfaqnT+B1iQLIdXWthd14wYW9iWOvLaKromvi
	Oqug+RpnJIK6/XWiYJIonc7PjFEM8YPiTp5FPuxRvUYorSVis5Fmd1SerMB57Q0jGWrmKcULCzW
	kMg9S17ATvYCXyPWdpVlV7rSFKgxzfT5m7baCVLH2V/aOxVe+p5EnVKKVRo6rn7ss+NyZ42V/2P
	8YLiNgE+K0xfbTipF+Jd+hxhSofL2BzkNHK8EFqvsEq+XrZzLoYytGllU/l6evcq2lcJsR3FmT6
	57trhQ4AfgAfFAFcyrqRDe4FmZsIWio7MjdR1MgcLMVe8d+XI5taIV+cScvg+dNjX8nrJmK401N
	2yD9+N43Ei+Vh95y2FA3UqaodPGK+buNixvfS0Ex5AGFwL0TrOCcrBL1MM202JVdq2bzwg==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:aa92:b183 with SMTP id a92af1059eb24-1b556898c1bmr32085936c88.15.1796011983660;
        Sun, 29 Nov 2026 20:13:03 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm72090659c88.15.2026.11.29.20.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:13:03 -0800 (PST)
Date: Sun, 29 Nov 2026 20:12:59 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	=?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
Message-ID: <awz3XATT4k0l4T0Z@google.com>
References: <20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_201305_158408_55E091A4 
X-CRM114-Status: GOOD (  10.33  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lukas,

On Sat, Nov 28, 2026 at 02:51:29PM +0100, Lukas Timmermann wrote:
>  struct s6sy761_data {
> -	struct i2c_client *client;
> +	struct device *dev;
> +	const struct s6sy761_bus_ops *bus_ops;

Would the driver benefit from using regmap instead of
hand-rolled transport accessors?

Thanks.

-- 
Dmitry

