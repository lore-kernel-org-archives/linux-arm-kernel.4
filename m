Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63271606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gUj3+luj;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ny5+YsNj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=; b=gUj3+lujG/Q8yDSMc2pb63v4rP
	eNKjWzmf4rhmXgK/ri9XMbO3FYbAM7ZV+xAPEkS0TO0RiXKK96aY0ZJ7+FdYjwGAgH/NPcIp911nK
	xfDYQTtLey9VP9WfXptXU/Lb18lOAo6LfcZarw7nTZLaBuUKy8FeK+yT83Jj9KS/1tnqa3Yg98rVT
	HFY9Co/7wjnIyMZ5+KaQcHjjmA7J0Slyqkf2ggjOZikUNBkErP+rFGA5+tTf7V/tbSfKykNtNXBPD
	+BwvGMoi759GTRHvYxC07ZrfduGPJiO2jV3bJni0WE5R1qpDS5+SdEjhPv3cu8WEB9UsD+inc+Ot6
	44i2+HBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI5k-00000006Lo2-1KBk;
	Sun, 20 Dec 2026 14:40:52 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI5h-00000006LmM-33hH
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:40:51 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so33744795e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 06:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797777648; x=1798382448; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=;
        b=Ny5+YsNjAHyU+WG2Q3droHKVdJe/NS4b6PZvoVaI37UxCjQQxPcPSw81r/NKFOsCcw
         0v5fyBp+Qq9WsgZwLMSovzV8AlLo+aWo5uiG1kAsCk0QcdJeKjU6aH6GrT1BgFJLTULJ
         sI2tkPYhREetP3KSYvI3vmLpTJWx+B9cG+W8g0qrzrZpopxW+czypM3wH6JY3rvGKMlL
         mVe3VOkSVUlU/HfDbLJTEGNzWnTEKHIvX7FRYj9wJW6Gk/ghsjD1da1WMhyCrGgL0sDr
         SfC47f46D0+69dBHu62QkCPjp51/A4VjBtMMOTqKPQJ8Fe84bAHNf48auhNYNbQp+0Ld
         6evg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777648; x=1798382448;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=;
        b=UGdcxyOGIi1YRKv78zflSv941hz+7PKIMzf9go+NFvcgGlEcwBvdkpG1Jv15NXDSsV
         lMj+ncYZC6mf3lcBsqGEMis77pdI7gesjKn7fJQXhqqKjcqaQKaePBedcKYuvo/vyGs9
         W0L/nk7UsQVcPcMBwf2M6idnnaseqYjZjuMCGL0Afa4TQCT6akJRy5zDDo3BqmvibH3Z
         GQfvNi6P6nCy5hqE2lc/stPFjvcIoqMI/JBv5q+qpR3/qVbSv/ukmsT4TeTT4d1vFCn3
         t+PezqOVfvR13/E8xkFnVXlrKjWxaYaMcWuTyUfll8SNmPPjzBaThoGcEX+I3Z5C5Sya
         OW1g==
X-Forwarded-Encrypted: i=1; AL+hErGEvGC6BJBLk4FbDGtwUSW/N0sMEEbL81DqiuJqhPopWgmPSrvHjoZOPzZJZwcM45Bv90O6GJpiYNfiF2H3Qtwb@lists.infradead.org
X-Gm-Message-State: AB4q+uGR9iv+BgYH/tIbDeyaIBBPpK+rF9fOxCRZwUa8Uf1WCWaARCjy
	plbaVtC7NY1dNBM6lS/SRV98FSybV80Hmf4dx/Rgf6Td4GpNd1Fq7E7yN7sEMHPCCAo=
X-Gm-Gg: AZFdTZdmTd4FHQQJvVg+JTBtEJjedBaJ+16THsVS9Nd19ke+zRHL1+UvN3gzGcUwYd7
	RDLMd1o7N/RJlRJR4WPzMOJLyUDoymaWcj1kUq4Fqst5LW+ae5ey4nakQyi9klNtQFRnL6Hv1U2
	o1aOFNLP6VNzsBMrLKpjJhdE7kp8A9OOnpImybKHaO7eR9he3T8jw74TaI6ORDil7fHuV1wf5FL
	RBeEAI389cpzxpvQtLjxE4w7zj4NIQ+N+gxfugXrCcUDqhykAi6ngtlf5byhuRhGIfeUOEXK159
	OEN1QwSKbSOF0XJBfX2/nN9wF5LlSw1Ntm3HqlB4vgSp8SKNycONh3Fh8AVRaIWEOfW4q+xSKTI
	6bUurUguzVXp4rfKsZ/wiJZDLRxbu91cjG1GFUpk3OfrCQQ079KAKzP2F/irCcCVm+FlNlzw8KL
	jFtSZ+2ajcKNSQ5gC4AWtIezdO9oRRduq30Qv+4k/VqkTgIhz1AnUSVdy3mfyjcc1vkIgmBCSF1
	ocG6OV/++N9pOz0ZWQHl+bHY02tbYlDSStX/xLRWpDtKblECRW7qXBB+0URsrdLdfY04cJ562v5
	0D4MNZ0O9PLhwF64Q050e0VhRWkwZV7kjbJGziyh/H7HqlGZq+uav9+vCbzbv6WkAUuh/A==
X-Received: by 2002:a05:6000:22c9:b0:4ed:fd2c:fe06 with SMTP id ffacd0b85a97d-4eef34a08famr7472361f8f.6.1797777647905;
        Sun, 20 Dec 2026 06:40:47 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm11053772f8f.57.2026.12.20.06.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:40:47 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: msingh2127@gmail.com, Neil Armstrong <neil.armstrong@linaro.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jian Hu <jian.hu@amlogic.com>
Cc: Kevin Hilman <khilman@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>,
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
In-Reply-To: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
Date: Sun, 20 Dec 2026 15:40:46 +0100
Message-ID: <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_064049_782226_675D5C7D 
X-CRM114-Status: GOOD (  18.51  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat 19 Dec 2026 at 11:02, Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org> wrote:

> The Amlogic SC2 (S905X4) shares the S4 clock register layout, but the
> Amlogic 5.4 vendor register map for SC2 lacks CLKCTRL_DEMOD_CLK_CTRL
> (0x200). Both the demodulator core and the external ADC clock use
> this register on S4.
>
> Reuse the S4 PLL provider and clock IDs. A separate SC2 peripheral
> clock table omits both clock paths and the demodulator bus gate while
> preserving the IDs of the remaining clocks.
>
> These two patches apply independently of the other SC2 series.
>
> Testing: Booted next-20261217 with the combined SC2 and thermal patches
> on a Jio JMSC200A (S905X4) into Debian 13.
> eMMC ran at 50 MHz and SDIO enumerated in SDR104 mode. The clock
> list contained neither demodulator nor ADC external clocks.
>
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> builds, hardware tests and drafting these notes.

Being that close I suspect the ip are actually the same ip, just not
documented or implemented in the AML SDK. If it is not necessary, I'd
prefer to not add another match for this.

Jian, could you comment on this please ?

>
> ---
> Mayank Raut (2):
>       dt-bindings: clock: amlogic: Add SC2 PLL and peripherals clock controllers
>       clk: meson: s4: Add SC2 support
>
>  .../clock/amlogic,s4-peripherals-clkc.yaml         |   4 +-
>  .../bindings/clock/amlogic,s4-pll-clkc.yaml        |   4 +-
>  drivers/clk/meson/s4-peripherals.c                 | 243 +++++++++++++++++++++
>  drivers/clk/meson/s4-pll.c                         |   4 +
>  4 files changed, 253 insertions(+), 2 deletions(-)
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261219-sc2-clk-c3c16df667f7
>
> Best regards,
> --  
> Mayank Raut <msingh2127@gmail.com>
>
>
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

-- 
Jerome

