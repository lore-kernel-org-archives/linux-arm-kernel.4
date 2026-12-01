Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8F1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dOeDLpCL;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=2eFSkgQx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ELBV0tYueYWyA2adCzNyYxruGjAsnRM2W3Hso7ptJoU=; b=dOeDLpCL1TzC6o
	c2T9XzC2LlWp6GBmJz25oubGdZbs1CmgKI4KyYSD1l2YMQmkGiznsTDbtMCNYmR63/EyyPjl4eBwC
	wS1qyZoViZuzCOJEb/qGAMBCpMpcYndFYYLWf/6mTbOyw3fGQ36SBCj7u20Kk2EE510Y77e6UjRZe
	whikcaJSBPMvl+pDsJHPakCQZ1QokBw+69F33B+Eh7vwKBk9M0CqVCgopnWjT5xqLfytpWzVRQ6Fw
	LZNHPIiWA4Cg/hutw0cB5PI4furruip7rJouGr1EP5NHQM4MFNkeC+o01Nurzx9hFwM6zMgvcdhFT
	dta676xoRq2dqDWq3Z2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM6W-00000007bnT-1LHb;
	Tue, 01 Dec 2026 11:33:00 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM6U-00000007bm2-10hO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:32:59 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c4d21051042so882014166b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 03:32:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124777; cv=none;
        d=google.com; s=arc-20260327;
        b=N6vhns0LSB+KjhGOVQ53JX++TxgxfO91s0E/iw6xLDQoZWYAKH5+lVnFHqJM1kT75J
         FuY8XGV+soG5AgEHdwbxLqjMGaZOsbz/oioNlQuar9tFpnidQT+qNjPUPnjLTf4wijmy
         /l9xpffIiah//kZQe+NMWtf+J2hVJ5he7XEX1ZnPTh2WGEzM38pudLn5JICL+pE1HXcc
         SmqSNwShZDO8Y82VJv5uIDEuuPDHMS7g+guns8KUuCvt6aAHMsEKz9Nh6WHHo/3g1V6t
         P8cyNj0JUbVzw58YV7UVW7hSkt9cjpB55X7mzcqroikFK/ifPxNCoYHIarVhiKc8kVTh
         AQLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ELBV0tYueYWyA2adCzNyYxruGjAsnRM2W3Hso7ptJoU=;
        fh=WNqHTNTKIfvrawe/Gxbu4Trwb44XR4drG22/LOBXHNE=;
        b=pQu0C1/broKnrauflf0TKhBvt2ujeJ41tRKNiLdhQ7Wu4m/FFOy4s1iqwh8nisVyhG
         TTvdk9KKAa9x0JBLC5wWLFH/bAeuXv3c/Tp9Dh/5v6+L0BfVqToRWdp67v84uNdA3P4/
         Ajev7Ud2ZcG5OxxO5ROq1YQGlnNw7UKy+xxfpyhxjj61tPYPKUNFi+LaMlalqPRUavsY
         SMrf2inzlDAv/JC6f7VSju2t2hZ788j8ZBOQC37cMrZcMRT8Z78HrrUUFfHkqXe2Fk38
         nw3dy2AMHjlpaSZnsvB1C/TJSbTaAjfNnuEI4VXCklXxpJ7Bfs4tX7nVzHEtvRPwBZNG
         Ffuw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796124777; x=1796729577; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ELBV0tYueYWyA2adCzNyYxruGjAsnRM2W3Hso7ptJoU=;
        b=2eFSkgQxB0uXEIqGqadTlU91UDFD0vSQor35CTNCRQi3mJGm9GVzR3Xm3VF5v/Ux/k
         c1RhTTvkyYmf7p26sGqETGBK3qR7WHmNn9zqCmDNCtxUl4WzcvOwRLYeIfPSWMYdFKGu
         NFbba1jcsy+EmVD89PJMuFq9+UVz0Qirqt2KHHvJvSb7Vji0czfASqhjcIv8Nq9wwepW
         oBtjYXA4M+x9WF8inCdeWpxriOTpsUSoXqp+UXZnWJ6KrgszM3SBXKqn8IxxppXuhhU1
         3FOAM2Au7KH7W7It1WeSqM7KlRIv1kItHDf+CNPLAAH7DzFiR7Ef9ZqQbEVt/PP2cHiD
         DsOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124777; x=1796729577;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ELBV0tYueYWyA2adCzNyYxruGjAsnRM2W3Hso7ptJoU=;
        b=stDoC2C6BMqo4fsdgbmxzp5YBw10A0FoOjgmYU3DcYukqo36zulzBWvS/NYJ7L0ncI
         GFmGYDrTq83DZSJgJ+TXiZEgHLjFn/WgG1UHht4iTCfuo8KtAuZhIvhjSDyNuLAlRlpe
         AlG7qyYkVyjvdKgJlHmI0JV2zHWgNFIAGW0lztWSxZFNJq92Sv2yxrtrziFHBkbWYn/F
         zre4XlmW5zW5tRFuNq8ogyEnbsPSDHS+u8OWucFGbGdYfhgwQ6fLgM1mBLIazeOUQtrW
         8btzF21p2aH0ue2Hydi8nzUZQLOKfMCHnPL05VGhcxUjVuAbVy8L1N8resqQZsHI10q8
         o4qA==
X-Forwarded-Encrypted: i=1; AL+hErGPySPHM4XwCA2cj24z6jPwJHRao7X3/BesZGJJS5WKYmcmzuo0+hHw5SqfoFPIXHDoLO/GX1EodtbFIYUh9swm@lists.infradead.org
X-Gm-Message-State: APuU4Z+adHoZGlVQUYMDbF7q7z107I1tPhS00Nvt9E6++p+pvzd+MDHX
	eBqhDXQuq5bOIiNuGRuPW1qJrOpoX+/BuWssdrkOHCull9EWKrqeumfwqlQ1tGHN2Dzxd9aM4Ei
	0npsWt9nFiwyO0WkYOXWafo816jxv1vA8Cp9UdWtFMg==
X-Gm-Gg: AZFdTZdptM6zxHx61/YaRQRK8tVtUiDZzBraG1nZv02iTmfZQluur0jx6oJHhXmQfuU
	y5Xuf4XQKiX96GNevypSDx1ON5995SyBabiElK2faQQzCcDotvUATXkBitMefVDavAW/dyVkQ8N
	7MbV25xide5kbP+zO3mVmTHeLbuV6SAofWk9fPmVM7zhDS7UvZVhdTSohtah+uDPcCQGGobc9R+
	H4cFb7+zuaDGEap7T2OrHBbvCoWb2pdRBWelnXSZtKn0AOzAxLrnUXiT7hIUrn1yJci+pk8+J6u
	pzuXxd5oOGsE7Emy9y7CZ8Qgwp+Tv7rsmicVdHOb57Q+iwiiHZAunJ70Yw546lneyJN3yaUd4re
	KA9+Ha7rMl9gbn1ZoIbHJtJ3vjyaGRrO+2ZKd1jbwBrrmy3xWZxYC5M6fTFumO5jCtjSM4w==
X-Received: by 2002:a17:907:e98a:b0:c51:9ab1:d1e8 with SMTP id
 a640c23a62f3a-c519ab1d4ccmr1628609266b.47.1796124774716; Tue, 01 Dec 2026
 03:32:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121-orange-pi-5-sdcard-v1-1-e431e7c46ba0@mainlining.org> <c6930807-24de-49c2-adcb-5dbbc3da0c45@cherry.de>
In-Reply-To: <c6930807-24de-49c2-adcb-5dbbc3da0c45@cherry.de>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 1 Dec 2026 15:32:37 +0400
X-Gm-Features: Aa3M54oPQVkuJYaxNqJ_mW1QW-zLU4AbaAukvoMuv9ws_a-vfI9uFKbQU1c_OYo
Message-ID: <CAKTNdwH_QMdQAhMQpyAOuyJjsdSHMO44-82faSNAvPOv5y=hdA@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: rockchip: Add CD GPIO to Orange Pi 5/5B/5Pro
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: Dang Huynh <dang.huynh@mainlining.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_033258_288428_CF16A534 
X-CRM114-Status: GOOD (  25.72  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 1:56=E2=80=AFPM Quentin Schulz <quentin.schulz@cher=
ry.de> wrote:
>
> Hi Dang,
>
> On 11/21/26 8:03 AM, Dang Huynh wrote:
> > CD GPIO is currently not defined in Orange Pi 5, this breaks
> > SD card hotplugging.
>
> That's not the issue. The issue is that the card detect signal is muxed
> in the SDMMC_DET function (c.f. sdmmc_det in rk3588-base.dtsi) and that
> relies on the SDMMC controller being powered on to detect such an event.
> This cannot work when the controller is in runtime suspend, so we have a
> chicken and the egg problem. The card detect should resume the
> controller, but it can only work when the controller is running. Hence
> why we now go for the gpio function (via cd-gpios) instead. See
> c7a9549ce46e ("arm64: dts: rockchip: Switch microSD card detect to gpio
> on Radxa ROCK 5 ITX/5C") for an example.> > The SDMMC_DET_L pin is
> connected to GPIO0_A4 on both OPi 5[0],

FWIW, I've done some testing on RK3576, which I believe uses the same
IP block for the SDMMC controller. Long story short:

- Native card detection via the controller itself works only as long
as the PD_SDGMAC power domain is on (on RK3576 either of the two GMACs
keep it on, so it only can go off if both of them are disabled and the
SDMMC controller is runtime suspended)
- To have the controller enumerate the card after detection, I needed
to add `card-detect-delay` of 200ms, in line with what cd-gpios does
on Linux. Without it the detection bit is latched but the card doesn't
show up in the system
- If the power domain is off, the controller doesn't get CD events,
and after PD_SDGMAC is powered back on its INTMASK, CTRL and PWEN come
back as all zeros
- The TRM specifies another card detection mechanism ("method 3") via
the always-on PMU1_GRF (SD_DETECT_CON/STS/CLR/CNT at 0x26026110=E2=80=930x1=
1c,
IRQ 282 irq_sdmmc_detectn_grf), and it latches just fine when the
controller is suspended with its power domain off. But frankly I don't
see any benefit in using this method over cd-gpios, given that at
least on RK3576 the pin in question is part of the GPIO0 domain, which
is always-on just as well.

So cd-gpios with matching pinctrl sounds like the right way to go for
all boards.

Best regards,
Alexey

