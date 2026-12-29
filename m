Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7995606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 03:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YHOezrv/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPY1aolq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=; b=YHOezrv/7pCfqGPzYAgvYPZ7ls
	NbEoc9xNxGMtBlQ4IuP49Iz8xaC3x9j3Jy50NSFhXTLM0Q+/SjaROdQf0ZTLRLc2mKN1hvFRdkHx1
	za9aTDP9Nw9bqCerzHOpBeg1gD/7F6EIO+J/X4GBTfl8aQm1lUglGeYTk+lB0roeZdjcnlj7+bjMW
	FkyTgBTpY5GiZk5th5nRD2QQH+R71y/a2l96iHkaf7uB2FEdak/4sP7Wt+8RBRXmfXFRt0CoCEcxc
	OyDhKhWURl8heEP6gmXJLX0ETVYSgswruw8ZU3Xx63tqVtizPZKYIOF5nxMw2ltt2YhvTC/XP1N9h
	fK5vBrcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOAo-00000003Mjo-1dw1;
	Tue, 29 Dec 2026 03:46:54 +0000
Received: from mail-oo2-x05.google.com ([2607:f8b0:4864:31::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOAl-00000003MjT-3pbY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 03:46:53 +0000
Received: by mail-oo2-x05.google.com with SMTP id 006d021491bc7-71e107c5b58so1903485eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 19:46:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798516010; cv=none;
        d=google.com; s=arc-20260327;
        b=EvcaEPWK7VZbn+jAgjdJ7LTZwy4X6fG1G2olyDfdqPxPRXL33Rt36wwBT+qYte+V1w
         34+c+tAiS3Lbu1/R5w/CGBH6GdkryzSb3xyPlMHl2gy0OeXs23XEfMymqqAAbKq2ERgW
         vgq3FDQH6flYyg1epZgSvW5mj0x1EuS7wdsZLSRWTklvRQV27YZ79EAnBDQDRDk/CHrn
         dL95ojtcoYaE3aJtvPxgA+OJnHRp4LT7eLzSLK36dVs5xI9/1NbTCwCB08gTQXvzaWDM
         TP47Gi4JDJq9OHJcN/SbqsIXIKXgQXgi4Ut3243yfQMM8DJiWjqNX1Zm6rTojaFU1waI
         0uWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        fh=FUJSnNb2E+sARemxYB8XAPaal5ZRBfyggHoCcz/+8Aw=;
        b=du9G15E7Im/tEEtbTzQnYCMmiJM7i69X1DNUD6aL308HIMK1J5do1JRmIgXDOngIac
         Rw9gnM/XsgcMDBDC3M7OkH2zkYG3+Ku5q13Xox0BmCbj8RR/aZBZkChbfn3JL0BOB60G
         UZ5qReirKQqbOvHJQROpdLVGs6mJ3WlyNJO6YNZ3EvXPpyCO564yadqGPH2Qht/RjW1y
         XvnALlb1d4YczzjHmIlFCNerChJvw9H2Legs86QNOXcxzfDWLsl0aoUc6yQBeJCxcWv1
         vy7uWfj1De9ZqWwco9IU7DnLVObWeKSblynlPdm2G6koFxfN+h+lgeidK2Z6bT3azCeF
         pOoQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516010; x=1799120810; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        b=vPY1aolqBI9pfpnHFRUrvMwhobhzm12fVdgVM5NU8hhpKRllTuk8rRtJUCcaHXG6M+
         5ZzMPbGsxTagGCUNxHncIr15CDQrxyck6THFLNhGQWcXz0tgM0vn0D/xZprOiXBcj7oV
         cMWO+BSMTcpwjBpu3Ym7QhZ3ZdKUHfUi1NmMRpYP39OxnQWdJYCOYt81U0rjqEfpOt5V
         6r44dT2pUiekdLfo4EejqrhgSIxrP88IVZOA7dVlOXBAjbTFVqz2H8xhMkMx4oHSjKK7
         LFkijWKJqR6ifxvikAL+bK2nISB5GGPLxtVp/69qdIbZxgsnPAscIu0bLEID7II/aLvu
         tXkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516010; x=1799120810;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S7Se+4PrdBEdGn/KIH+pLfcFZkv5kAHZl25Tv9Cik2g=;
        b=rs3hq2ZrSj+7jqgsmloFcTpwVap0NAe2yTvv863y7Rgb8ousnMUOYxp5uX+v0Ata02
         fYhCohGhKmtMyYOzlLSqeGrvuWxyRrY5u1fBnmQ9IUc7sRe1d4M31fbDoHeUJ7TNhPS0
         fFb9a97bDt/tIBMDmvBeVohOAgIb9nlzfyfAFvt+vK+qtVfBkz1HaKNh5rh0MkvFApJp
         LyO4BEB5Z15dTmmQlMbNwG7cb3ay1LFJlVm7uu30+n/xNxoeXUCPoORT3CTFWHY8a/Wk
         nJlCVoUbzyoYYwqNUyFiAEh5BsI+XhacrAnSeFMa86vtjTAtf4TjhXCUEM/QJtfQc6YQ
         66Cw==
X-Forwarded-Encrypted: i=1; AL+hErGppFJ1D7XherNf8uoOk9ODJZbU1bS22FAFOPLjGBnqelct9SdZmMuCZELXnFFp2Rqq0vylGH6MLDAbCXZIKqqW@lists.infradead.org
X-Gm-Message-State: AB4q+uFULyc9DjfT+kbxHHtm0flc+q8RrG7U42ehiZ1Fkt4wJiMcd9WW
	S2sKhEshtLFquup4AkPjJIdgZtxK5FvwmoGl1adB0vUzb6V5B+xujDyPhm2IkKO1IY2IwxA5MGO
	tQD/y6Ne1KuqScOze+Bsuvn71Q71/cHo=
X-Gm-Gg: AZFdTZcBi62z4JD0hY1kLuMRbHkSTxChz3Iss6KwqIBjgsMm6n7JRglYgVzUz5OsO5V
	1+RlXCggKypR24FvNp08KoZ28ofkoYW2hPfw2WZAb0qwg73DP+YH57ofZzYtdW7Y0MZM6hIcsOu
	rBRmN/lsdEJmatCk83OZjAsLonhRa6NOOZke1UzMoliNrcWSXJMfTFxD70n1N4PBJBb4UiX0ino
	Nw9aXcVbo2cOKlXfBkSCS7qWir7Hll8qTGfaxrJAPrF1mGUpddNpueDBdKZspDyesqAaU/1nd28
	C7V7vZClVuUpqcRYGBZ1dMIltsipdV8/1K0AiKp2LfL0vRm9HfWC/BN4d9BXFosclTFS9NuC5N2
	Gh87zEFPseqAGORKK9Ihyi9jAc0HNF51kCzSnoCp7yBuedsxIbIHU1Qgl
X-Received: by 2002:a05:6820:5711:10b0:715:21d1:b81 with SMTP id
 006d021491bc7-73ac85476c4mr11736938eaf.80.1798516010464; Mon, 28 Dec 2026
 19:46:50 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 22:46:47 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <31d99bd2-4d22-4de4-b799-d218025a77c2@kernel.org>
References: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
 <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>
 <20261228-deft-neon-cuscus-84ef8c@quoll> <31d99bd2-4d22-4de4-b799-d218025a77c2@kernel.org>
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Mon, 28 Dec 2026 22:46:47 -0500
X-Gm-Features: Aa3M54pyi9Q_50Gf2upS_IHq7WU9EAKoXHWSIvWXOl_AtxVaxSvtcyvee9YrL6Y
Message-ID: <CANiBRxc_UueC=EJP=eQG9c34b_+93MeO8+PVKJJoAhVvjZDvfA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: samsung,exynos5433-lpass:
 Describe Exynos7420
To: krzk@kernel.org
Cc: peter.griffin@linaro.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
	robh@kernel.org, lee@kernel.org, krzk+dt@kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_194651_988278_B365F2AF 
X-CRM114-Status: GOOD (  23.79  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

Sorry about the confusing wording in my previous replies. I didn't
review some of the AI-assisted text carefully enough before sending
it.

I've gone back to the stock G9209 kernel and DTBs. You're right that
the missing gate in the downstream clock driver doesn't tell us
whether SFR0 has its own clock.

I could identify the DMAC and SRAMC gates, but not the SFR0 clock. I
also found that the downstream driver enables DMAC before all three
resets (MEM, I2S and DMA), not just the DMA reset as described in v2.

Does anyone have an Exynos7420 TRM or a CMU_AUD/LPASS clock diagram
they can share? In particular, I'd like to find out which clock feeds
SFR0 and whether the LPASS reset logic itself needs the DMAC clock or
only the PL330 does.

I'll hold off on v3 until I can clarify these points.

Thanks,
Jiang Tianyou

On Mon, 28 Dec 2026 08:40:35 +0100, Krzysztof Kozlowski <krzk@kernel.org> wrote:
> On 28/12/2026 08:36, Krzysztof Kozlowski wrote:
> > On Sat, Dec 26, 2026 at 11:49:52AM +0000, Jiang Tianyou wrote:
> >> Add samsung,exynos7420-lpass alongside samsung,exynos5433-lpass.
> >> Exynos7420 (hardware VERSION register 0x00370100 observed on silicon;
> >> Samsung's universal7420 driver maps the compatible to LPASS_VER_370210
> >> without reading a version register) retains both the LPASS TOP
> >> (0x11400000) and LPASS-s (0x11500000) register ranges, matching
> >> exynos7420.dtsi and sound/soc/samsung/lpass.c.
> >>
> >> Keep the existing Exynos5433 sfr0_ctrl clock and example untouched.
> >
> > I do not see how you kept sfr0_ctrl untouched. Or what is this even
> > about. Your new device does not have sfr0_ctrl, so are you speaking
> > about existing device? But how could you even touch existing binding?
> >
> > Sorry, this does not go to the right direction and LLM gives you all the
> > time wrong hints.
> >
> >> Unlike Exynos5433's CLK_PCLK_SFR0_CTRL, Exynos7420 CMU_AUD does not
> >> register a pclk_sfr0 gate (drivers/clk/samsung/clk-exynos7420.c:80,
> >> 3320-3332 declares the enum entry without a gate). For Exynos7420,
> >
> > Drivers are irrelevant. You describe here hardware.
> >
> >> describe the sramc clock and the reset-only dmac clock (briefly
> >> enabled around the DMA software reset pulse so ADMA can clock-gate
> >> independently afterward) and provide a full example with power-domains
> >> and child nodes. The example uses literal clock IDs corresponding to
> >> ACLK_ADMA (5), ACLK_SRAMC (8), PCLK_I2S (3), SCLK_I2S (1),
> >> PCLK_UART (6) and SCLK_UART (7) from the Exynos7 clock series so it
> >> validates standalone.
> >
> > I understand nothing from entire commit msg.
>
> And to be clear: whatever you claim here that Exynos7420 does not have
> SFR0 is not true. It has. Its address space is almost the same as
> Exynos5433, so SFR exists and it has the same or almost the same
> register layout as Exynos5433. Exynos7420 comes additionally with two
> watchdogs, sysreg and VIC.
>
> Best regards,
> Krzysztof

