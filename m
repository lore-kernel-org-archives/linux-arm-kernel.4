Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332E0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 05:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NrDCe1wa;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fv17zbh9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=; b=NrDCe1warTnnUdRQLDrGNvDUDy
	0+bJ8jIC125BgMylSJk0H+ElbXMRwaIMeF5e8fjbQXNtvdeUWZk2J9icelWUYfss+tv6Bt3drA/st
	d4ofxqRGhfWSiL8p7zDrDCqA6ISLYyn7uBB77v0osKwCb9F/A5EFryTdDOp0Oh5i1tahFIX42EVAK
	AT/5AZkJ7LkhMnOA87oFeRXxxJr3yNnxIYcnBmFZNKHX9xdYVlkTTYZJLPmJ9sgcK7QL7mI81YH8R
	zWmN4psLOc2rDRNLA6G/KktdxNSPUBqGLDGH17tui96W9HpGlnZpYunq0v63P+55o3OTf4z3bG18E
	rbUwobyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyug-00000006HjT-3cKl;
	Mon, 14 Dec 2026 05:47:54 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyud-00000006Hj6-3Csr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 05:47:53 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1615687a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 21:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797227270; x=1797832070; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
        b=fv17zbh9ZYQ9K8YPHn2iieziBfoLj4C7MvxD0xg/gI884vwqIr2cSzGXhM9ytex7EB
         OUls2KlykWnbMqQZrVCQJcIaXOY+3xW7vkb9jRV51peA3o4b0PFqnr7tFr45X/H7aZLh
         B/sp1ebgYtEjuRCaVQOucXf0MXhXew9S6ITaIk3mfmUBcjpuTEH+ydRsW6QiqCz420Wp
         P8M9F1EdvWCFkYHF9lEiB+yYpm+c4DBgE8Zsn0b3c0UIg5wIvKcRbg/kzcAn2PgxiWkX
         QdHMo9Li4563zN+MCsavbfs6afuYnxO4cCG3MZgPk+oo3BT8EBindZv00uQgBhUfREZ+
         +W8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227270; x=1797832070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9bx/1AIvqkT71CYHmZhXcNkItGXILQ3szRxA5qBd2VU=;
        b=Rr/Dj0efylW90oCp6ggEfk/XrXYwweJKX/9L7E+kXlsi7YRqRj4KagSFsd8usxSuIn
         1oQZHTF2cK6RktB3MRLQrk+ep1ms/iDv27o3+Lpz5713t+kkLzOe2hjxhGKftAvXYVE8
         ww+7Y6d8ShAq7bb4cgwatIGoOx7euITsLCznmIpKie08flJkUlxieCnIfkoKpCwUNgVJ
         anJRPMb3mRM3lt+S4RgaxD7vbiUTAX9U1TIb4SI8L1MSx2CSk3NnLmSRSqr84KhZH7cK
         yaOTP6WcxgW06D3SdW/Xt8uNkobIvk9VKApIVJCHabF/uDCr57kdL/Fa4o/2GtAPUg3f
         zCKg==
X-Forwarded-Encrypted: i=1; AL+hErGXj3JY+Sai+8LcqNrGdbSRLkpvNeu9Tb5rgpgh7TmkoXnVBRTwk+hkuKkYIor4rLE17Y+Vaj59dVatQIA2o4Ft@lists.infradead.org
X-Gm-Message-State: AB4q+uHVRFlEeNHeM9V4GnNV+9Hp6Pw/MAAHlx5fDgzGYbH8vWtGykDk
	QgAbRig/+JBgaf2HlaceZxE4T/+UzfOX+IjAP4nhnrDCYrb6UnZ5usvhMpy/2KFU7UQ=
X-Gm-Gg: AZFdTZdaim1SDpqxy3OxpM9frAnjnwXHDv+lr0YWV9Qdu54miwH6+lcm9XyamQImDmK
	JL4bTCWIHlGYLzUkobmN25C9fJx+0102d4QR5Pzql2s8BfReVHt9kX0R8+0xZ0LfrCnptkTARK6
	BNqY1GIIChE/CU5V7jIXtj72mtSH0AV2Bj3ErF4ICPat8Zem9zP03bXUcrB4JG3y2E0HsrLrEGE
	9c+VfZ6ievCBpeh9xQwi0Wl7AsJsFfdLe4o7jl3uvTX1oIG6bJ5pbCI+bJAZkXsPbJxf5GS3Blv
	F/KNZdmuU/JqOPwW79qSigOhITNY0Goc0OaK2bwXoQ4Y8aI4nxM16iaQjQprvFpCoEFiSzMkIx9
	d+1qXwCmXD0z6gre8o+MkfoP9PIZLm0eYCwf1mG2whk7dSN6R3jtgZO3loBz0EAntQ6kdHEOOsv
	z9/Z15EPV/0w2D+i1oMCbC4nt9lVlmvb91/11GOmD7gfdyxwBdtid86zxMxP7TcgbO3Sy0JToKF
	VTCKVafEMWMpWQHsPTuKzBpFtdCeSH7DK6nWfO/7ZdCol2gUAcP3BTbk4zHOG+hEkweMUWlmFyJ
	EJtyDkXllhTd+Dwq5Z94lYCrgVO2Eb6gAYSDVDoeALr6JzVbTUg=
X-Received: by 2002:a17:90b:314e:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b8e06a150emr4493359a91.31.1797227270237;
        Sun, 13 Dec 2026 21:47:50 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm11321152a91.11.2026.12.13.21.47.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:47:49 -0800 (PST)
Date: Mon, 14 Dec 2026 11:17:47 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Junlin Li <junlin_0118@163.com>
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	"Rafael J . Wysocki" <rafael@kernel.org>, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] cpufreq: apple-soc: release args.np after of_iomap()
Message-ID: <ax-DA-jZkpQHTfIw@vireshk-B250M-D3H>
References: <20261212105501.82997-1-junlin_0118@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212105501.82997-1-junlin_0118@163.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_214751_833578_58EF99CE 
X-CRM114-Status: GOOD (  12.85  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12-12-26, 18:55, Junlin Li wrote:
> apple_soc_cpufreq_find_cluster() drops its reference to args.np via
> of_node_put() right after of_match_node(), then passes the same node
> pointer to of_iomap(args.np, 0).
> 
> Keep the reference until after of_iomap() returns, releasing it on both
> the !match error path and after mapping.
> 
> LLM assistance was used for code review.
> Runtime testing was not performed due to lack of the required hardware.
> 
> Fixes: 6286bbb40576 ("cpufreq: apple-soc: Add new driver to control Apple SoC CPU P-states")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>
> ---
>  drivers/cpufreq/apple-soc-cpufreq.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Applied. Thanks.

-- 
viresh

