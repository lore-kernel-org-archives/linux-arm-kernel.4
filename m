Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C359F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0XWxbIM+;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NBy/GSGY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GXOFDsI2+Vw1Vw99qwVOdi3WOjKSPGKXPs4Q40alYXI=; b=0XWxbIM+OUIy5bmStbeNv7w/xl
	n4OLoOnNqcgOeMjq94Uag5Tz/CZjYudUe1AfWiPjSIQ6KzFBZe0wETKZ1fmFTB2gDLCsEc+c40/II
	86MC2h/osXqNq1NrXwXAxBAao/PvsqOXh1fRNZeEHW2O3QCfYyx3hohSJEMSePZk5OgNQ4JxZL5t8
	Jn74us95w8OyqNDeCfgTf3BDr96qWTx/ditCzia5P0NugfiGATtNMasdWnNe4jbmrqDSDcVUPXzpE
	YqeuAfeSy8YWa4uJNuwvu7oyudwrGuGy8YeTt57HFYQPVJj6pXiogZUCaX7WGom+Sf3hHWA4TLSsr
	mHStXGCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYMA-00000002fzB-2wJU;
	Fri, 18 Dec 2026 13:50:46 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYLy-00000002fwk-2QtM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 13:50:44 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so6705075e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 05:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797601832; x=1798206632; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GXOFDsI2+Vw1Vw99qwVOdi3WOjKSPGKXPs4Q40alYXI=;
        b=NBy/GSGY/gEc4b+PY6TulRy2ttuEI/FCOmgTs7fzODsKSBp12yx47WGh2PBQ+Ahj0U
         ZLu/V+C3/vRQGrFidAfrdSiryiKM+rJ5oQw6lrLIHrojnUv93n+HJ7p52vVCU/UMhGcc
         ciNIpo/U7wbGryAp2HDqL8TYyCrpL7BejESXwFWq9+4R/JwSG2Zx89tv8fv2chyxck6Z
         l70ues6RvlQ9igd9HeYEMcGmtzie4Xj/Mk/y0qvKP52SfTdkz9rr6Xpt+v/gi43kpUOk
         bdZk6EQS5/PU3qyMTZdUl8B6cAz5VCYPnK6b2FpsAMnQMK41i8KXKXgErX92R3s1Eb4N
         Tz6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601832; x=1798206632;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXOFDsI2+Vw1Vw99qwVOdi3WOjKSPGKXPs4Q40alYXI=;
        b=LlVE54c8rlTFqCwHjF7Eu5YKV4N5knk9FnYmQmMVuJ5R82VrEM3lX7bjEl8SI5lP0e
         N09fpSX5SB5D4RKcvdgahFKlRq9OlzbFfGzGL3gl11UunfuspzrTvojU/ng+8wlRHBjX
         UV/G8iNYzQZsaGhKuWvlxuxlxo9FadwvSPqpKl0aZBJ7JCKDWfbHM74SNZQGebtvzk8T
         OqK6xlfDj4WMyMgor+c9K2mV3WBq2Chb0YGj/D5/nQp+dReALqJKY/meIsupvvAWjT2X
         cR1+e+CK1LxigWGySAQMax9K4HFu2wkeSx+QTmAUtCss3xBtaW7xeu0pxqGvEOyymACz
         aqbg==
X-Forwarded-Encrypted: i=1; AL+hErEo515EDcxXQCaTvUpN1m189dBSrkdQfyeW8m25qOaheAqbiohA+UtPfNRBddTp+Fvv3TXrV571Op2eWISpo3o8@lists.infradead.org
X-Gm-Message-State: AB4q+uHiWLLyQ2v/yYQOiCbbwFPGxv6JkPnXSeDaRYUgrhs9w+YmX1ZV
	NO7YNElh4POn8ofQLNA6EltiInvfV8lWYcdxahj4r/Y6hGbW0qNcsro6zrnweh4pzzF2jxeP3zh
	7qAe0GnGkOw==
X-Gm-Gg: AZFdTZdJcOCvHqXkPqIo0lFpBtFkW/bHZis1D/umVe6YzGlpA8ibaZAVNjofsYuFoQm
	5D/ROSNa0e5Iz5cXYKAwZn2CM8M7e81DiTSzlRT1473EOr9S64c9l0gnxqstMf85RCnGoD/P6yq
	43ssOUj3itcYkExTsBUYFo7xh5Sr7Bs5dIkFGIpgvCQaWg6FutrQR6HBYChcxiHD1toTM5Z6Ok4
	410Qq73jknNVUzrD1CcCwuv3Un2bkRUbPZ3pwgWo8itggyKpOsJBUv6PJSgGf8JjA7Kd3ac+9C4
	u8HNw/rd0Irlf2dREcGgsoSR768LMpJtjajlaE8zT2Vyrp1leuZpfdK3rkW4+qyMDvgHPbtCbaJ
	wMnCbPIN1D05emcHKell3dwuWqjGX8R8GJ1aLuHuTt9o3aVR9h1K49M/hvtX4lTCT4chIDjKkTK
	fpnwSbIt67LyNxHeEzoPnQlSolFdHRHZwpbduZDhm+3c7M44h0oY+vgb/Y9chx0e8qHsfCZgc1F
	CJvjXV3ussx1/+RuS0zbUQhPfwCZACBdPgl8mAiZAOoA/5jKrVOVVwgW4aodB/2zGFcTIPfOYs2
	+KefrI9jeswEt2MHHvuYqKtQ5Y9NwSDbsENltMc5Retf5k6eNYZmaGE=
X-Received: by 2002:a05:600c:3acf:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd9e0f34d1mr99346185e9.4.1797601832121;
        Fri, 18 Dec 2026 05:50:32 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm35400465e9.3.2026.12.18.05.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:50:31 -0800 (PST)
Message-ID: <f02c6bef3409ced5335d356a43060c38de054c4e.camel@linaro.org>
Subject: Re: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
Date: Fri, 18 Dec 2026 13:51:12 +0000
In-Reply-To: <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
	 <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_055034_681455_1F441E23 
X-CRM114-Status: GOOD (  19.22  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tudor,

Thanks for the review!

On Fri, 2026-12-18 at 09:47 +0200, Tudor Ambarus wrote:
> > probes colder than ~10 =C2=B0C is untested). Give slot 7 the hot trip's
> > hysteresis, and unused slots 0 K so their falling comparators do not
> > wrap to the highest code. The thermal core has no callback for a
> > changed hysteresis, so a new hysteresis of the hot trip takes effect
> > the next time the thresholds are programmed.
>
> The hysteresis of DT trips is read-only in sysfs (thermal_of only sets
> THERMAL_TRIP_FLAG_RW_TEMP), so the last sentence doesn't apply here and
> could go.

Right, good catch =E2=80=94 I'll drop that sentence for v5.

> Nit: FALL7 ends up at hot - hyst, the only falling comparator
> inside the operating range. That's harmless today (INTEN bit 7 is clear,
> and pending doesn't latch for disabled sources), but parking it like
> slot 0 (hysteresis[7] =3D threshold[7]) would make every slot follow the
> same rule, and would matter if bit 7 is ever set for THERM_TRIP.

I tested this suggestion (hysteresis[7] =3D thresholds[7]) on Pixel 6:
- lowering the big cluster hot trip to 58 =C2=B0C (triggering hardware thro=
ttling)
- while checking throughput while cooling back to 48-50 =C2=B0C
to make sure hardware throttle release doesn't depend on FALL[7].

Throughput recovered identically to the 5 K hysteresis case, so parking slo=
t 7
is indeed safe and also simplifies the hot-trip lookup.

I'll include that in v5.

> > RISE[0] enabled. If any threshold, hysteresis or interrupt-enable IPC
> > fails, roll back via acpm_tmu_restore_hw_state() (clearing INTEN first
>
> I wouldn't do the rollback:
> 1/ thermal_zone_set_trips returns void, the core does it at best effort.
> There's no other driver doing a rollback.
> 2/ the core has already recorded the new window when .set_trips() fails,
> so rolling back to the old one doesn't match the core either. If a
> recovery is needed then it is better suited in the thermal core.
> 3/ firmware IPC failures are exceptional, I doubt retrying would fix
> anything.
> 4/ it is unrelated to the storm, the threshold/inten path was already
> partial on IPC failure before this series
>
> I'd drop the rollback, has_hw_state, the INTEN-first ordering and the
> threshold/hysteresis copies, and keep the v3 error handling

OK. Dropping the rollback has the allows dropping ~130 lines of code and
also makes patches 6 and 7 easier to follow.

I'll switch back to the v3 error handling for v5.

Cheers,
Andre'

