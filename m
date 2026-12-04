Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A095606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dIFLU7Q8;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lgHaBQ/6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i0p0p2uCeHnJCZP1bF4nsgy1JMncUB/5KkPcrMOQQlk=; b=dIFLU7Q8uB3eVROaKLHWBHroMM
	aR0s9SJUkLKxhLQy1cEfU2wQe5TuziCHL+Rs3To1wq7syDNGiCLigy+AwFOtNItsZL55+Pa/urO60
	SgH50TO+5gGD+tIPOi2o7dDWMmwCzLgqMR/zIBarBlaCmuxitWyllxUk1Gh5P+9Jeo6bS2+seYTiR
	zehRWJvdqYYs0Jw68xKpK2xYpxZu5s/PXbm6fbdxKgf2J3aMOx8I/BbbbOZ7LdFKdCVr/1et+oVxc
	8w1ePiiCWFELwuv9CNeKvEg8+ROuvdS+VJbUx16ocFcfPe1rtYM/czSHuVX5W3mMR/ts6ubfloi36
	c8Y14TKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYyJ-00000001I3h-1InR;
	Fri, 04 Dec 2026 19:29:31 +0000
Received: from mail-oo1-xc48.google.com ([2607:f8b0:4864:20::c48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYy1-00000001I0E-1Dsb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:29:14 +0000
Received: by mail-oo1-xc48.google.com with SMTP id 006d021491bc7-71ad1fd4f2eso922760eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 11:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796412551; x=1797017351; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i0p0p2uCeHnJCZP1bF4nsgy1JMncUB/5KkPcrMOQQlk=;
        b=lgHaBQ/6PrasTWyBQEqlv5u+h8aKGLSHwNuU+K09NgiMJ2kk13wzNQ71455ArWPUB0
         dO4Cx1go5XdPhLwQidyy7uDKkgXIuhX/xa8NHy+1iBWg9ic+s0J6tiyO2dlvLIWDExEL
         JP7Db4n1XXz1iwqwADbVa8yfbQsGNJPOtI6ne/ZVGetxEscmh19JenCUmiJcnMZfGUxG
         AJPW8orfOu0IFtk80z4sqs3OtBmJKdEkI3uVBM+WjvruVDIev3thFjAvzZgYR1VFONxr
         IJvIqDo6p8OAwLLVRGElo8AB5IV6lEYpQI27iArfiU3tDaIrWULWMI+V3hgjy4SdM2CO
         aYzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796412551; x=1797017351;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i0p0p2uCeHnJCZP1bF4nsgy1JMncUB/5KkPcrMOQQlk=;
        b=1jPZREJ7OcF8RWOjuzz2TVYibTlqAIFkpKsLzyi3SBvx68rLdVr/LDQZEiSsKUP0JQ
         AR8Whcj17lMpM0wPExfgvY3UesBca2D/7YKmZD/oG2zNA+4v5ShDc3lSmHixpSeDY3zh
         L0aH75+g12Y8ch8PsSur9VKg07XXA0O+7hlkA98xj4bo2lnClt6sx5EZNlenToPhtRAm
         bwCY1cJxSdYTtX+Ljab1cKKPqpaBOYQKLaIg4u5Nb8FgdHUKZ9GWmLagJ/yPeUxzbgjg
         0y+ucrAN3BCOo7w6DWq9gv9h8N5+eem20x2F7DhSyXY67aU2zAPE3PccRALeM8voU3ET
         mXOg==
X-Forwarded-Encrypted: i=1; AL+hErHiWqLr34uhUZk/ZBue4Pi8SfsGW0XZJjzN6NPzcREMjtiU+rtQLgLJTjoB/VYR9RXrG6RY4i5CCd/+pmqNWswt@lists.infradead.org
X-Gm-Message-State: APuU4Z9Akz5CRJ2aBpm2Zzaa35rRNJ25MCjA5nkxJrRAkpSZSYlPHpCs
	wCLP/te9yAM9yicrJEZvT2EX4jF0Tq2ECjUvbLm5rQ3Rt4CuyJEUkLAZdiekBhDijZy+bHb9Dcb
	cdnhFiO4ElXn1BGK/fi2KQnVKlg==
X-Received: from jabge8.prod.google.com ([2002:a05:6638:6808:b0:621:d390:8d01])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1692:b0:71b:7bd3:8a77 with SMTP id 006d021491bc7-71bf1ad52aemr2665572eaf.6.1796412550766;
 Fri, 04 Dec 2026 11:29:10 -0800 (PST)
Date: Fri, 4 Dec 2026 11:29:10 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-5-2b0e4e8d9ea6@cressey.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-5-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMUfFaVWhrzzann@google.com>
Subject: Re: [PATCH 05/11] clk: visconti: Assign .num before accessing .hws
From: Justin Stitt <justinstitt@google.com>
To: Ben Cressey <ben@cressey.dev>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Michal Simek <michal.simek@amd.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
	Samuel Holland <samuel.holland@sifive.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
	Kees Cook <kees@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
	linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
	Changhuang Liang <changhuang.liang@starfivetech.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_112913_335320_E45E55BC 
X-CRM114-Status: GOOD (  19.41  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 03, 2026 at 04:15:43PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but visconti_init_clk() fills
> it before it sets num. The count is still zero with Clang 20 and 21,
> where devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which
> use devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS
> reports the accesses and CONFIG_UBSAN_TRAP makes the first one trap
> during probe.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/visconti/clkc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/visconti/clkc.c b/drivers/clk/visconti/clkc.c
> index a75163b69751e..f8bb93d7027bc 100644
> --- a/drivers/clk/visconti/clkc.c
> +++ b/drivers/clk/visconti/clkc.c
> @@ -195,9 +195,9 @@ struct visconti_clk_provider *visconti_init_clk(struct device *dev,
>  	if (!ctx)
>  		return ERR_PTR(-ENOMEM);
>  
> +	ctx->clk_data.num = nr_clks;
>  	for (i = 0; i < nr_clks; ++i)
>  		ctx->clk_data.hws[i] = ERR_PTR(-ENOENT);
> -	ctx->clk_data.num = nr_clks;
>  
>  	ctx->dev = dev;
>  	ctx->regmap = regmap;
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin

