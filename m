Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AF5606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O7DQmMMc;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fB25M4wS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=; b=O7DQmMMcFvNiT+v1/zZFMtmqfF
	xM6W4titLAV9qm4aNJdlVEnH5TIkAIJSN9Bb/PREnpxuWr0kViOt1JzEeLKpGTjOm29OGR5+PJVyF
	hpGI+B2g055vXqlMIH5IzVc+kCPyN0RaUNTyAGTX3CoZLCCqd1stYLUnh59oF5+9m87XbEHG1XSG7
	WwQ96CNt6eDHSyBiSguY/sx8+SYZqmaz9dgVtU2KTADDOpZRQSNcibIkH+VfUGqIzchZr8QUN/y89
	XZ6Zhctx0BXklcDf0eSDsE4jdPTH69oxVLkYTUzdz3rrtMGbqIFU7q/1lB+dPR1EaLi+8KK1km+IR
	cDZsQDcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWZ5-0000000BKCN-18Er;
	Tue, 15 Dec 2026 17:43:51 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWZ1-0000000BKBj-1xBU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:43:49 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so9145075e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 09:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797356625; x=1797961425; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
        b=fB25M4wSQiJl5c6no2Ze/OlPIg8hborpwdeXCzK9309LL3MTwOzvjWm0iubuitrOn1
         8NQUCabi2qMVPkXWyKLISa2ulCo2+63icqDt4PPuEE1e5k/1LCRTbjBK++Wjzpv69XUc
         XFk6Ku9EiK4EJQaE3G7+8yd7FRQfJcLJaiZ4WksyV9lfVb6QfXiZ9/LMmdn7c+a/grCT
         uyVSWMngDEVGfmiF3/havnVEe0xkXQsICGjoIcrnSurp4FMJ4IUymZjCKejoaXLBULdm
         Ki0eLLX6W0SKgXFtfY56Hm2bUdOWa+hLhUqYZ4ceACYH2GQCt++0+xBT4/i459p1WWkm
         82AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356625; x=1797961425;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
        b=UyoQ3nJXg/A34BA47R1WwKZr9/wvEF8k4zuY5Y+fGIs5CAgIcLYJW+KC8j2Oy9/zax
         1vKsBwBjEXZ4lZKAEHRLi5WR2DRS/Vo5yPoITLLCw7WZTUkVgjZVcDYaYNKtcxUZSsUk
         iIhm6qTfaq22FD3B7ZnDvC7OXuqC2dASQGiSbmFfsBiV59zLHzf+8kyr1ZK43IPhmuZc
         7Wn9b9mNa08weqTun3RE30EDs7rQFf6QvgkEr0MBI3M207mdkGefxS4hp3kivi++PdtS
         1fdCZPRjzoZdy+UFJ89d7hAo0nhe6+GZBSnDBW2A8hn1FCNLlgcoTJcFsSaGPKvT0h/R
         rdtQ==
X-Forwarded-Encrypted: i=1; AL+hErFYMmj9qZt5bUUN/7gVX16A+te8lwVEXwYbXT2rfB47EjZOycrLXhAEBigLW4HbDrsBbdPno6mHtnN/7Lx4mMcg@lists.infradead.org
X-Gm-Message-State: AB4q+uHwflrUU7xdmV9M5eCm8acNEex1Pltd6gPy3uYS9HymH5QpffuJ
	kO9IYgtKhl9FVMtMo/k9gtRKz2ghHfl1iUT2b+d74kwOH1k92nJCSDxc7zCpWbkfom0=
X-Gm-Gg: AZFdTZdtlsn56TlnjzhMegmRLkcGfzeeOp50GUTq0m2/PbeeK+4t6AqxFcugDSz6Pgj
	HH0HusflY0jBqDt6ka7Wpwy96oQNCSEGUXVn2ftFirDiuoxVgLsO9KonOkOWlhJmCckBAXZnNlg
	pCaYbllN0glWqR9aRccVKDWBDiNtPtoZb5XNdPVbHFM6OZwCxuRHHz2MlKXZh5GNLoa4AhzFJYv
	s3tlmvyJ9M+uH3sJs60eb5Z1/ntEj1nVjQ5FwftXzYsFshn4lTqnwW1Y9B6mubiXePY23Kh6R0t
	7Ocf5ITnjnVNek5xwobQBx6rDkbeG86vav54zPaAxiJcVbzj7CuQMyvoZTW8jikz3ph3wJuc0oX
	oamIFZnhbR+gxOMkwSEbATIBMLGB5ZMWx97yZBMcGwEF651uPIQI3NoNvGpjc+N3bNJoCSFyabd
	YQZCjFX1tA+QEgvhaVnUJqPvAkKh8zPovcNU5NY6nH1z4Xl0zWU8VjX6rrIZr2icNU3qDUEI8m0
	5s8XlAHvoYJxd0B2qIQ/2m76olunq+MkYi9hK6eR3wdQQzw+cWErdu87SECtnFfhsp5ebsd1DkT
	shCzNVvtWT2N2QcgXrkUj4L23TVM5LGMeRTNh+EA4VT2nA7zyC2oZJw=
X-Received: by 2002:a05:600c:540f:b0:4bd:46dd:e650 with SMTP id 5b1f17b1804b1-4bd46dde6f3mr157213125e9.1.1797356625059;
        Tue, 15 Dec 2026 09:43:45 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm65675455e9.1.2026.12.15.09.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:43:44 -0800 (PST)
Message-ID: <a619809a450218bd8119e0db2d11b83817764e52.camel@linaro.org>
Subject: Re: [PATCH v4 2/7] firmware: samsung: acpm: add TMU set_hysteresis
 op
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
	linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 17:44:20 +0000
In-Reply-To: <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
	 <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_094348_408179_D2A2AE74 
X-CRM114-Status: UNSURE (   9.74  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tudor,

On Tue, 2026-12-15 at 15:41 +0200, Tudor Ambarus wrote:
>=20
>=20
> On 12/15/26 2:57 PM, Andr=C3=A9 Draszik wrote:
> > +static int acpm_tmu_set_data(struct acpm_handle *handle,
> > +			=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int acpm_chan_id, u8 type, u8 tz,
> > +			=C2=A0=C2=A0=C2=A0=C2=A0 const u8 *data, size_t len)
>=20
> nit: const u8 data[8] would match the ops prototypes.

Updated in v5.

>=20
> Fine by me to go via the thermal tree, but I guess it's
> Krzysztof to decide:
>=20
> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thanks,
Andre'

