Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BB0606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hf/mU6Lx;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pP0G+RLx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uzMsUtRTihZgfBlXElW6D/IS+1C2sAulJQfj04MBOjE=; b=hf/mU6Lx/VE/bJJKPNbnbrLGw/
	vSux40TPl9BAqbWA9Hog0vOqmmZOlRAxm/YRbciOP0xuETHwKLAOP9iniQ/rNa31Q1qU3c2Vg6xcj
	BL+Dk+qzI7ayrq2eWvliOKaCA36fItoUAaGuYNNwoHvhR1qC7XlwVwp3nEW+PsnihQVCNuTCFNRcJ
	R/es/jNbokLlB3Rv+wp6gPBgyWSDnnZV4FuSESas4MGZm5SvRT5SRTUnvmvWds2ifdoKTNeQIJopa
	9sexIplTWyApep/Wk6A0XUtgvhR0Zm4Dk+BFFim+vl45PiD7pRCwv7V5vGZ50PBLZ31elGrURM2GE
	NUbfifAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe88B-0000000GI0m-2P87;
	Thu, 17 Dec 2026 09:50:38 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe884-0000000GI01-2FT0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:50:34 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso621524f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501026; x=1798105826; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uzMsUtRTihZgfBlXElW6D/IS+1C2sAulJQfj04MBOjE=;
        b=pP0G+RLxJwd3JTBiPy3+OBIhpNtF1gYAWcsTvDlqxC6d2u2BpPDHzm5kK+1izU+haQ
         i4NIlJ30cQsSzNSJi0sgFP57pX0tbQEMUF5u0xBv6CYfrzk4pzIS5o8z+Kt6Tfn0EeLt
         LXvxtnW/hAg7u/yG9CLSFc+mDPoi5UCFgyqugJAustvF+QZLd92+ljXLelgCQdkfej4N
         1TX27+J20hx2FGqvqR9P/ZhbhYAsHMphPO81dKwUMHFpB9CFJFf34/ALkQBsFHnTnfRe
         dhtR7NJAq4GqDZ/spUR5+b8WLB5qrYyODSlUA4QCCeWAAI0bC3oZz/jgV0rgZma/1adT
         LMKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501026; x=1798105826;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uzMsUtRTihZgfBlXElW6D/IS+1C2sAulJQfj04MBOjE=;
        b=QPL8LEbFIRQ1D3TDLEpoYgRBg0WK5ITWZmQuwcbPGCmR6S4fyJsZRBElR/f9ShTum4
         PqnbPvNwAvfegxjwqFHtvwU+sE8KchwMb5l1elOhMeuEHmlhxgot2nDNdWnn9wQsyeLA
         lBkZEi5xZz+wdOybS44eOjOU0g+uR78nsFctk0GE07bH/SjYPmqRfV+24CCbL1L5P0W7
         b56kiqKGWjPSgIqPIA7p5qkD3cI4BM5zeXM6bC21BumWMRZ2UFgR53xg7AzCDQVQ4u8U
         EAd3usubKp2EnV4B4kDf4do7CGezd/uniC5/ZL64lhJFljsor5p/s3i6928k7HPLFwjR
         1IcQ==
X-Forwarded-Encrypted: i=1; AL+hErEmsH/+2CrXf4jtsAhVnAozQxKnJa8anuXisYlCc9CtDIDgEiVbnt0J8A1yq8r8zh5zWFsPwZziaMbNdnJ4BGoC@lists.infradead.org
X-Gm-Message-State: AB4q+uEauDQ1UUyLL4lJCm+rxHwUHRYSrhCbGeE747GlF5td03ZTHNhf
	jEbUTX4oAbS5kDq4uZgHf6Qy7LTZ3ugdJUXaeBWF9TUnWxMnDxz1mqFpccxbPYPJ4cQ=
X-Gm-Gg: AZFdTZdtcGFtzn3Wf8KOP+ySu+OlBxJ9Tu6FMVdeHOBIBg2SAHo0ihN5nu362wsxnuK
	4FYDeqi8Ssx0BZA87aCvo9wjVM7n28XKr3xcQiUEOGyl1fBJ1GWO2rX8C81P77BJG6qyIuIzsx2
	9ZNHhS8BaDdTeAVRwmEFnilEEA7wMPsLZnx/FnJEeY/JVSg6rrxOdgWEdcgcwobapLp2mQREPfA
	yuqGdAizyLeXR1wprGhf247T7kn9A29q8QG/Bm5skOu9GUz23phsLlab22mpHjwPIVO4OoNDklQ
	CAWCcNQFKPV4aDrxMhOqEbFHP33GU5W9pHBTmB7OI6299tE//fQy3Tpla6f1LGtgP7uPalEneJe
	iB1IH81BfyOBCUpqV5OrWx4AhOzh/mvbEBriG9qsQQXFc5b4Bn7vlZQ+fS2jdjEaNTgv2Pt3ivj
	GS7NStedFss50WNtnrc2DiFOdLeOkABAHSYtgv0JYeH4vNlPfVvQ7Lq3f7UrOIyxOovje86SwMz
	kDxkyPZSAZ/6yhi0rnt2+NbjJ7v5rut8H2OwY+iTBfA9kTAAFxDmto+jD1zdwk9orI7jRWLQkrr
	sq8DUNzBdsbR9dmbiKpJdB1gUgsaCmNrfzEYgPQ7ixuU8HQgHx3yRMb/qUwLow==
X-Received: by 2002:a05:6000:2613:b0:492:aff5:da4d with SMTP id ffacd0b85a97d-4eb83cae129mr5659291f8f.7.1797501026525;
        Thu, 17 Dec 2026 01:50:26 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm10830969f8f.43.2026.12.17.01.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:50:26 -0800 (PST)
Date: Thu, 17 Dec 2026 10:50:11 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
Subject: Re: [PATCH v2 2/3] dt-bindings: timer: arm,arch_timer: Allow ARMv7
 timer without interrupt
Message-ID: <ayOvyILqoa710rGH@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
 <20261217-arm-arch-timer-mmio-early-v2-2-2e3365a99012@linaro.org>
 <sashiko-outbox-274884@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-274884@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_015032_991221_6642E347 
X-CRM114-Status: GOOD (  27.23  )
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

On Thu, Dec 17, 2026 at 09:26:37AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: timer: generic arm,armv7-timer allows missing
>   interrupts
> - [Low] dt-bindings: timer: interrupt-less branch omits interrupt-names:
>   false
> --
> 
> commit 7c0c52f65871d380e893ca37c4e491dbed520e50
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> dt-bindings: timer: arm,arch_timer: Allow ARMv7 timer without interrupt
> 
> This commit adds a oneOf branch to the ARM architected timer binding schema
> so that nodes with the standalone arm,armv7-timer compatible are allowed to
> omit both interrupts and interrupts-extended.
> 
> Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
> 
> > diff --git a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> > index c65e48a155ab6..34364b78fa184 100644
> > --- a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> > +++ b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
> > @@ -108,6 +108,15 @@ oneOf:
> >    - required:
> >        - interrupts-extended
> >
> > +  # Some ARMv7 SoCs (e.g. Qualcomm MDM9607) have a functional architected timer,
> > +  # but there is no visible interrupt in the GIC. The timer can be only used as
> > +  # a counter, so the SoC must have another working timer to function properly.
> > +  - properties:
> > +      compatible:
> > +        const: arm,armv7-timer
> > +      interrupts: false
> > +      interrupts-extended: false
> 
> [Severity: Medium]
> Should the interrupt-less exception be gated on an SoC-specific compatible
> rather than the generic arm,armv7-timer?
> 
> Allowing missing interrupts on standalone arm,armv7-timer weakens dtbs_check
> for 76 in-tree ARMv7 DTS files using that compatible, letting omitted
> interrupts pass silently.  It also conflicts with the binding's top-level
> description, which states the per-core timer delivers per-CPU interrupts.
> 
> Existing kernels and other OSes matching arm,armv7-timer fail
> arch_timer_of_init() with -EINVAL without an interrupt, while older kernels
> still enable vDSO clock symbols in cntvct_functional().
> 
> Scoping this mode to an SoC-specific compatible such as
> qcom,mdm9607-armv7-timer (without an arm,armv7-timer fallback) would keep
> strict validation and backwards compatibility intact.
> 

Yes, this is a valid question. I justified my choice in the patch notes,
but also mentioned I'm happy to change it:

> My thought to make interrupts optional for arm,armv7-timer instead of
> a custom compatible was that the timer itself works as intended, only
> the integration in the SoC omits the interrupt. This is somewhat
> comparable to a generic I2C touchscreen or sensor without the
> interrupt line connected where we need to fall back to polling.
>
> I'm happy to make this conditional to a qcom,mdm9607-armv7-timer
> compatible though if you prefer.

I don't think we guarantee compatibility of newer DTBs with older
kernels though, questioning that seems strange to me. Taking the I2C
touchscreen/sensor example again, if I modify an existing binding to
make the interrupt optional, I wouldn't expect having to add a new
"myvendor,i2c-sensor-polled" compatible. It's still the same sensor that
can be alternatively used with polling, even if that's suboptimal.

> [Severity: Low]
> Should this branch also set interrupt-names: false?
> 
> interrupt-names is declared in the top-level properties without a dependency
> on interrupts or interrupts-extended, so an interrupt-less node with an
> orphaned interrupt-names property would still pass schema validation.
> 

This is a false-positive as far as I can tell. The core interrupt schema
already covers this. When interrupt-names is present, it requires either
interrupts or interrupts-extended:

  timer (arm,armv7-timer): 'oneOf' conditional failed, one must be fixed:
      'interrupts' is a required property
      'interrupts-extended' is a required property
      from schema $id: http://devicetree.org/schemas/interrupts.yaml

Adding interrupt-names: false would duplicate the common check.

Thanks,
Stephan

