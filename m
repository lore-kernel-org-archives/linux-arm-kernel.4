Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1B8606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 23:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xWVenCHh;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BWDkmbop
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=; b=xWVenCHh5qLoFELtwxrmZ8przo
	UpnfwwHz6PDb+nEWZ3jHOXUPa8RkbjDpCXK2rCBUMWWnE3Mt8SWV1ITSJZtt5e2rdKbd4kAAlY3Fu
	+7npPtylLzLF6kX4GLNkBoInk0wjJldsNOB42B9lWo8/rPZYJPWf90g+ogfsd52km1ho0rB7NGOrG
	dU8f1vzl41Fle4tOzJrJUsutJBRW5w8p5np7E/K/HDz9k0UA0Hw0Q9Wx8P9nT0ubXEVCHiEjijN6N
	uR3sb7MnRW00WAXxNJaBnydFEVhvobFXtjvNk/pdq6PKsJ3iWuw7QOMaHe7+fUEhku+pn7u2OXueI
	uROAvGnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKZA-00000000hqO-2qa4;
	Thu, 17 Dec 2026 23:07:16 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKYw-00000000hjR-1Ne5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 23:07:12 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so1153903a12.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 15:06:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548818; cv=none;
        d=google.com; s=arc-20260327;
        b=dCjPjSDo3n30a5cvm4fwtzU1h8yA+tP8YZSpZcg5/ZP7ltqE/uWJdFWiswBrwGWtrM
         721K8CXlWsJUV8ngud534n05zLFcH36di0HvjJOLuR6zAAbQqyGz2off0dCY+DDrvH4F
         LMHlyDa7xB4HIBqOZRU5bE1LYMWpkVPU5/AxUHpGu9P4Y3Jkiy9UR1YxJsTggYsKVqF6
         nEiFJ8XUNMocpctBHYpDIGO2zO3itH1BjcdVmb8Zec8rY3ZVE1qAJNGnIxO8csbIo2Yn
         WIoGeTf9L6lNWTvf/m2OIq/wVUbFUboMyepkxMf98gv+UbjRIFuHoB6/B10ykd4Dafrn
         72FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
        fh=jEPDuVLrFnO5+ajlbCDAcmw7zKlNM1/6S4EPsWYvDbc=;
        b=Lp0w/FMO1EJO5LHPJS5CwsQWREIRL294biRpaEOldNypVT3cp+KLiPPSUF8VtHnlzl
         FDHBAh8b6Kq9umYIEhbU679YbZ7lsiXZvXet//6Xej6YT+poRjdqBZrXYB5y86+Hpqcr
         NSn+cUS55icUJVzkXdnQ8jmDz2BeDaCgMMfLllz0lqmph/E1t1QxOW+zCBShWO9y/Nc/
         fTdfOgtRbcKmlOD12hpVj7U84mamSHIoSM47AxbhZGdZ3+9PADYtIMfKCPt4yDKmbxpN
         U/NIIalOM4LubRZFKvPQwFwjrPfvsd89ViSWvW2qcrFkcvt4l93W85IvtBqSeUFICHXH
         gDow==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797548818; x=1798153618; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
        b=BWDkmbopfag4QOUvyEFNj55qXKM7xOHsk8Xcj7lIEoSjxRG6FMLwFBnid6K2lc/tmb
         iLEe8S3TrREX2zqUXLlgm0yb+jqQBsdS7GWztWSIPxCyaqlOH8GlHbM/ChFh8DmVAq6C
         /bH2jVM9d/V0PZ1Hrso3Ljh4Ls2eBj/bpQcbouVJpMkM+JqfVOz6+oIy3KR2l+JQ6Oor
         fCK1iihGKP2w2YJsppa18ZOsuKftKKp9zWk9y7GdQHH4s+QG8eZKIO5ipeNwCuU+6fJj
         vvOc/zXggluKre83aLx9oBPHMEl3aikKFh0xReUH3E0DbEf6tjQkKjXROsbH2WyZgEYG
         ci2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548818; x=1798153618;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
        b=iczGNh8uLN2pahw+FK+bkPQhg0BMbyKHHk9ZD8t1ZOMuBcKLnzW+IPwbtcD+3ttiCb
         znRorPVcjl2hGD9rkNhPD0OfiWNa6NcYDqwdmXuR/GlyZSC4EkMiTb46WRkrfC5jr3Dn
         xTJrEYIGwdN9fGmBkT+5hn0I2ae+ID1mXl5IygaVWj8EzBATmLdQcF8ms5wcWppghpDc
         o+UFPkzQRiEjmuH8PRxxipYNHEhwP7XZsZ5uUQgQohtHhR+L7VQh/kCpnWytn0U1i+Py
         738Q9DDYIDPpgI32/+0j077RF6TNKNeV6EPPBqyfkm18BUB2BCDdLPv9kJ7e3gDsmPz5
         BBlA==
X-Forwarded-Encrypted: i=1; AL+hErG7ES3Mn/LIXCqZUqFyDCN1SYrSN5uMyqqMkdfU8NXbUo2ePZ/pHy+5tNjehmffhdJ2Vjhcb6Nsup28paFJhF3t@lists.infradead.org
X-Gm-Message-State: AB4q+uGC8awwbdNalcg2SMnYl6zCFyfCe95BMJwsug/F/YTdAHvbd10R
	IUZjJxvYfOyWCh/7CaXbuKo011pdQsfe2h6AJbQZTzeepMnEKGblwIiMQ2dZrpDivqDjpYF9g9t
	rfl71XSq0VnbkOgj1G1C3IoPrg7VPjBqI1Z3JJoFuL0Id8d8OhhaTr6Q=
X-Gm-Gg: AZFdTZdR/0uwyq9s4H1MEovVMIz46YRgZ4JhcNz0KsDC6Q/ZJm7yR/BeSjx1H8iTEby
	TXf4jTL7/quaDWKs7AYawv7+phQT6toeu0U4d0NBG6xglB3WO4Zqj9tISDQmNcYXWZtmETW3e2G
	5XMGeZfS9N1jqriV3U2Sm2jJzl6kAhjavoWRAGaJyfAreIEEqyltFVUvuFL+cmPS+AZbOfNDyZS
	SrpHkh2UCUEh2mcb8KmMshYt/FrzuSzkT8Fft1b0ekI3buelnNinY8zRSx0nX/BXKfI6hoYh/Py
	jW2X+TrgpuVQAwm2vWoLhSStfN8AdIU6cKcrwYXDWsBmq7Pk9TkbZNt6cNSR+dZYlWoPpwN1On7
	uZkvz9dUAQLtZP0w8tqg0TCMMXRVgzWjtG/wHbuenlzjdsoVSrBvcg3Z8
X-Received: by 2002:a05:6a21:ed12:b0:41d:30b8:7261 with SMTP id
 adf61e73a8af0-429e9faba95mr3886880637.48.1797548818162; Thu, 17 Dec 2026
 15:06:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com>
 <20261117-mt8196-smmu-wrapper-v1-2-229f04d9f693@baylibre.com>
 <87pkvlovl5.ffs@fw13> <CAFGrd9rpU+HN4V9jQ1ZM4yCJt-X_ewMWsOuvvPMqJcz7CCgjJA@mail.gmail.com>
In-Reply-To: <CAFGrd9rpU+HN4V9jQ1ZM4yCJt-X_ewMWsOuvvPMqJcz7CCgjJA@mail.gmail.com>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Fri, 18 Dec 2026 00:06:45 +0100
X-Gm-Features: Aa3M54pbglg4CQmacRPwO59pC0VVFxedcHeULd7IXkM9c8qVj5iTfOfXWbvJgEM
Message-ID: <CAFGrd9pirESruTpGeWVJE7f5_tEROtV5MM41N3mf4CzCPo2Exw@mail.gmail.com>
Subject: Re: [PATCH 2/2] irqchip: Add MediaTek SMMU wrapper driver
To: Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Radu Rendec <radu@rendec.net>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_150703_262581_19674883 
X-CRM114-Status: GOOD (  12.90  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On Tue, Dec 15 2026 at 12:05, Alexandre Mergnat wrote:
>> How are interrupts in this domain masked?
>
> They are not. The wrapper has no known mask or enable register: the
> interrupt handler of the MediaTek downstream driver only uses the
> status, ack and ack counter registers.

I have to correct this. MediaTek has since confirmed that the wrapper
has an interrupt disable register at offset 0x8c, with one bit per
source: set to mask, clear to unmask, all sources unmasked at reset.

I tested it on the board. A masked source is not latched: an occurrence
that comes while it is masked is lost, it is not delivered at unmask.
With the lazy disable of the core this is fine: the first occurrence
after disable_irq() is acked, masked and marked pending, then replayed
at enable_irq().

v2 adds irq_mask() and irq_unmask() on top of this register and masks
every source at probe.

Thanks,
Alexandre

