Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDED606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jPMYCZFW;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jzUOFIYL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JsUD4kZIy8TnUtD0CENqdpKAZXW0N2c8+oJaUSTSmEY=; b=jPMYCZFWEcLfJ5uG+HC4EGbcdx
	8YDtdx6E2Lk+6JpRL/m4iRG6XHd/eDL1rTtGVgYDk6j/Iu4le97QwJD2hjSmqNT2UuVrjfEDbqQ/n
	acmzO0X+HhO17uhwEyzY2ckXjlaMNRt9rMN8IsZ+QwEDSl3tVcyDi7UgbylTuGU2ghdnGoehMdslm
	U2knpNDNZjy4mGjyow/oZkapVndtnN3/qMQ9MR7jpEebcoIXuvon3DnnxkKcnBqEiKYj6Zx8c+J8b
	ZT8fftr972p4Lz7Q13j1Cocp3sGQYvfJUBlPIKCa4r/yUJKGrS9PSiLLrL1VeikU/78pr826raUzC
	4/uaUFfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb24m-0000000AJ9Z-3KDh;
	Tue, 08 Dec 2026 20:46:18 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb24h-0000000AJ8N-1iOp
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 20:46:16 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so58825a12.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 12:46:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796762768; cv=none;
        d=google.com; s=arc-20260327;
        b=LX7TfxPkwft/gWUVfb/5DVyMVhOcw0WkYAPiDC2uDZ61F9HS2Rdvh47hoViF+QHZxM
         7rQFuVDwMMDQOwxG+8vkSk1qJ418MpRN+vT+Nuh+nl2g3wsoOwtSHdvU8du3DL58GXyi
         5MrjiHmiK4vE1PNbcY0Eqqo1+wF2Y/oLWjGwQmCcO1UQWE+RFlHDYAhlZHOXCoNJc92U
         a8D/2lBANM1xbPA4YWcYs2G4wLpUV6bezgipprqybZqngE8GWL5KCmQaVK3Tw9ONl0pP
         1Jy2nyBpXpu3pyIWB6W2oNa2kzzYFMnj2/bM6ELdPbbSg9NgeZN2wfdLMucW4wmfoKg4
         grlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JsUD4kZIy8TnUtD0CENqdpKAZXW0N2c8+oJaUSTSmEY=;
        fh=fgrzKjhEoJ1k+LOWnM6Ej+9ff16tbzc5E/odCJ4IF4o=;
        b=nXV/6xA7GHAbJoQ2uUWPD8k7vXjZlWj7IKHzIuiKbjrVihsA5RKbXzrQ+spX2nVFJS
         osVzrxbb4lXXmvrqSPDvzFa1TH76URh5134ez6o6GCyrJnG6o+b+wLscoODuizimz3xD
         kU58w6oRECmQ9oJ7obLppvnPzRqsCEnj/rJr5NDTL2KgqTcMFFO1ypoViMqyLxy+I9BM
         cbJOsw6EV8ZsuF3Dt1RPDGi2bM1ctrCtbX3nV2haxbfFLlR1VtQ0oQ4BdI47ErMsCAWs
         wQZwkLyEgsfEYMtmqKh4OqMTgUjlq3nqICwHzjhte94MicZh75a6+WEsGcsdZKgOlmfY
         1sQA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796762768; x=1797367568; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JsUD4kZIy8TnUtD0CENqdpKAZXW0N2c8+oJaUSTSmEY=;
        b=jzUOFIYLuiBDH2SHQbQ1Q+dRGgOSSmPiLgha2fHog7vxzY/B5gpmOdJbvCaV0uFwuU
         2p7aeAKXkDsgxpu+ox9C7PyMXTlGTVuuPI0L1vQDrPu+yes4fOpZ6j9f7i3Xjas7Z9eQ
         Ar7lBeupBh07eLfHTrRHi5yb3mkLScRJPTxsw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796762768; x=1797367568;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JsUD4kZIy8TnUtD0CENqdpKAZXW0N2c8+oJaUSTSmEY=;
        b=Iz/jjP+Ya5OZf95CoJIp6tWA5BnsX2P2nvPsj26tjCAJCXCECVSjgrTwdb/7aD9iK9
         4OCk9S/L25x9YTbCVTHRFcansBs1yiT9b8tTY1JCWJuDcC4pwMJqf2OWSJmgm8slS3NU
         8QALzjQQsY6Eg4Dfd2oVhWfv5fy2NQWPTeh4lF3Et7PEV218FGlHT6d870VgwYIEpI6Z
         vfPWUp8KM7Ge65q5fkHUoT94A5nAk+RH8mc9WxrVZoso1UjoFQPFZgA+SfJ46FQ+Ktwm
         CeDL2xqpptbe0Q5BAK9otsRY8Awt2aI3SZxsaObh3JJYTiK8uLmAoDNDlT3Kve2WIvpP
         XU7Q==
X-Forwarded-Encrypted: i=1; AL+hErF025gvYAzFW0a6J0HU/Yruiku66Xsvh30mxcv0TvsZ9IbvmWgMq/KCD+q2IJBdxWUUffmhxJ+ZlU0eDQV+PTn6@lists.infradead.org
X-Gm-Message-State: AB4q+uG3KgbHNPUz/wn4Zr0Qizz0s/JkTU0SVqim0IcnZC2/fKIDqMcJ
	V52QS1DmhYrB/EpK8BTibxyOwwlL0QAUfK0MndwtkdrdXj/awg6VrBYmvPew5cOjOShjGQvldKc
	58qWKemRSTsJEubMv0YaNZU7BNG4w4vyqnAerveCM
X-Gm-Gg: AZFdTZew/BBS+NMNfGbl29vvQsDeFyOm89mPmowxH62GOAWDLswG+iQxdtk9OM4xk+Z
	5j/3vKc4LeHNAy2HqaGTLbt/wrIbiMMTiP3hdmv/hvTw6jnfFYsLm03eahYb61vnm8fyv3WSE+d
	IlcIazUu4i923xdYJko1K8LEfpSK5gdGD4ANwK6yajzhhuDoReJ6xpAxmb3aaWFpm0LPjPTLcYr
	/b0jhqhxvOkw1M0mbkuKdzgZmMUaqzrgREMiW9p8TQDZp88PKU+p/KJ4h900feqDEI62xUpE2qe
	Zu5EhYrGWf1DvAON1kclWlWiYnJqD97eENjeaapGR84rhohA2nmzFCttmSiD3haB6SEY6HjBxPb
	P/3XwmTRzLTL52gWDa+Qz3W1GCh25ovhFHWOo8v03ynLsCXJWEdpLvCb0A3EOu8IO9BvUEbDNZd
	q/
X-Received: by 2002:a05:6402:5007:b0:6ba:90b8:6584 with SMTP id
 4fb4d7f45d1cf-6be65f76890mr211016a12.27.1796762767935; Tue, 08 Dec 2026
 12:46:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260729133609.3465563-1-sjg@chromium.org> <20261203145959.700574-1-weihong.guan@gmail.com>
 <20261208133033.2212023-1-angelo.compagnucci@gmail.com> <20261208170348.1280760-1-weihong.guan@gmail.com>
In-Reply-To: <20261208170348.1280760-1-weihong.guan@gmail.com>
From: Simon Glass <sjg@chromium.org>
Date: Wed, 9 Dec 2026 09:45:54 +1300
X-Gm-Features: Aa3M54qqATlCYYxxNdFzXpL_MXTRy1LQ69cJBNiT_fQ3025dzFcMTh1pgHzN08I
Message-ID: <CAFLszTjPsMfz4F9xH6vZT1v8xaaVA3aWmuYEyuWK3AQKgsw5fA@mail.gmail.com>
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, Heiko Stuebner <heiko@sntech.de>, 
	Jonas Karlman <jonas@kwiboo.se>, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_124611_549816_FE4A3843 
X-CRM114-Status: GOOD (  15.11  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Weihong,

On Wed, 9 Dec 2026 at 06:03, Weihong Guan <weihong.guan@gmail.com> wrote:
>
> Hi Angelo,
>
> Thanks, that helps a lot. v4 is out:
>
> https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com
>
> I tested it on a Mini B from RAM with the root on the microSD card, so
> booting from the SPI NAND and the Mini A setup are the two cases I
> haven't covered; your Tested-by on those would be very welcome. Note
> the NAND partitions in the Mini B dts are those of Simon's U-Boot
> series, which matches your setup.
>
> For the timer: with v4 the kernel should say "arch_timer: cp15 timer
> running at 24.00MHz (virt)". With v3 it's "(phys)", and user space's
> clock (date, clock_gettime()) can then drift away from the kernel's
> when the firmware leaves CNTVOFF nonzero.
>
> Looking forward to the Mini A patches.
>

Thanks for picking this up. I still have a board in my lab but haven't
made time to do another spin.

Regards,
Simon

