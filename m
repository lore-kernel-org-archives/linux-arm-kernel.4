Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FB2606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z/1vzQAu;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dgcuHf20
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=puqzQgW7tX/RZxAVf+l7zu5bTZEqp1CKu/YwQed2Y/M=; b=z/1vzQAuAr2z/JtnWPrAEtSnr3
	osJHjMq2Bebf4j1TnDiiMw3UF/0Q7Tnji/fN2BdznxBNKKgceXpoNxXmWnz9KqUojbqd7w2xzW3es
	jLprB89+tCAXUMFOULbXnDwM7AntfVHjOqx9r2wvxjEQV9mQioO/i7+sAnfu0VHaBtfnrwLIiRihf
	qGp9eQDb26lIPfsj2xpJu9PgZ9lYnIj3/VO1en0tchOpsEerVBX5iVI2i7Sxwy4wsuUM+V8S3CtdM
	UiSuDxl56VMsQFVwPdMnZdpDa6vlGxanjLQyUGNyFovmagvKTQWD9obPcAIyX15gKX8oKJrZGSNfo
	5ZCP2+ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYzZ-00000001ITG-1zDq;
	Fri, 04 Dec 2026 19:30:49 +0000
Received: from mail-oo1-xc46.google.com ([2607:f8b0:4864:20::c46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYzM-00000001INp-36Pe
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:30:45 +0000
Received: by mail-oo1-xc46.google.com with SMTP id 006d021491bc7-7170f8d912aso1370579eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 11:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796412635; x=1797017435; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puqzQgW7tX/RZxAVf+l7zu5bTZEqp1CKu/YwQed2Y/M=;
        b=dgcuHf20kChC8kPcQqAzo24sa6cB9Pba4A+PWs9Xyvxqt83dsODeIZlbFaUYrlL1+N
         ochHdTp17FMGREIgJmH15xNG67zc5wJvjosfiTMnbuhZgvKSOi2Y+w1fEMB5z1tgJqW9
         PkWm7mkwcgZ4KmlE2fP6JLdQUz7hYHXe2UHJMP498bTSBealH0zjkyN4YC3EuVdGQHo/
         Dqu8/IyCPuoWBHuLWRaTJOwd/DdQt4XnRereK5sPoa3dsthZHs2ly/wtWovM8Ti64wzV
         EUMaSc2XYIbi7D061eQvlinEThLNkrqJ8+1ZElNHnAKMoTil8edUelhWzW+m7a0oP0R1
         GVPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796412635; x=1797017435;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=puqzQgW7tX/RZxAVf+l7zu5bTZEqp1CKu/YwQed2Y/M=;
        b=jPalMJqK2xk6yrTXJRlh9KrHTejE57Z8FcqEjjGgmcs+8PMU5rIjCdxG0/ZdM2UER/
         wre62oJJ+z22i+80H9VnBFfMIkNWhoMfFWI03vaSpfd8+X/DkbLVNIEcHWP6Z1PEvT84
         YMrLRYm4vXZN60vw+kihFxXo7d6loctj8gxJugVOlFgAkrephKeVe4mKMSTQKeEs6hg6
         SHXR6Lo9Hr1yGwBRPe4TtPiIwhZheeDO3r9lUPQAvSYZZcHp/Hlveniix4ZHaUCWvf/2
         RRLZGRt7f9wWrrFoE7f8KO26YBIeT/xi7uJ4sS4OV36SJBNQ+ey1PlRPpFt9OOlfTGua
         rGSQ==
X-Forwarded-Encrypted: i=1; AL+hErG2tFhlTuv6/iN3lqZE4GHEIf/6A6FsMaM0KXew8mG83DFOGYMZZ0si7XJC1WGFM3yAuvA1rNnDReWTEbtJhrfT@lists.infradead.org
X-Gm-Message-State: APuU4Z+Oj5HndDPH9+H13uVJ9OPUmbRReVgqfz6DSvTPWgfp9G++KIzQ
	cXH2HVEUFhQnMsbftNwF25edRbYl+AB7+Z4vcrYvLct8EuSMVJvJJV3WbD+f2JvAyvrRMz0pAp5
	sBhfnHY5KuqY29MkmO7kRS8GW0Q==
X-Received: from iofl6-n1.prod.google.com ([2002:a05:6602:8386:10b0:9e8:9d0f:5a50])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1691:b0:6df:d73a:1267 with SMTP id 006d021491bc7-71bf2087f58mr2553913eaf.40.1796412634909;
 Fri, 04 Dec 2026 11:30:34 -0800 (PST)
Date: Fri, 4 Dec 2026 11:30:34 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-7-2b0e4e8d9ea6@cressey.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-7-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMUzpukUU2AR6zw@google.com>
Subject: Re: [PATCH 07/11] clk: clps711x: Assign .num before accessing .hws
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
X-CRM114-CacheID: sfid-20261204_113036_807507_2A2F948F 
X-CRM114-Status: GOOD (  19.49  )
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

On Thu, Dec 03, 2026 at 04:15:45PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but clps711x_clk_init_dt()
> fills it before it sets num. The count is still zero with Clang 20 and
> 21, where kzalloc_flex() does not set it, and on v6.6 to v6.19, which
> use kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
> the accesses and CONFIG_UBSAN_TRAP makes the first one trap during boot.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/clk-clps711x.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/clk-clps711x.c b/drivers/clk/clk-clps711x.c
> index 27a57a9b3cb34..e2185b3daac99 100644
> --- a/drivers/clk/clk-clps711x.c
> +++ b/drivers/clk/clk-clps711x.c
> @@ -57,6 +57,7 @@ static void __init clps711x_clk_init_dt(struct device_node *np)
>  				    CLPS711X_CLK_MAX);
>  	BUG_ON(!clps711x_clk);
>  
> +	clps711x_clk->clk_data.num = CLPS711X_CLK_MAX;
>  	spin_lock_init(&clps711x_clk->lock);
>  
>  	/* Read PLL multiplier value and sanity check */
> @@ -139,7 +140,6 @@ static void __init clps711x_clk_init_dt(struct device_node *np)
>  			pr_err("clk %i: register failed with %ld\n",
>  			       tmp, PTR_ERR(clps711x_clk->clk_data.hws[tmp]));
>  
> -	clps711x_clk->clk_data.num = CLPS711X_CLK_MAX;
>  	of_clk_add_hw_provider(np, of_clk_hw_onecell_get,
>  			       &clps711x_clk->clk_data);
>  }
> 
> -- 
> 2.56.0
>

Reviewed-by: Justin Stitt <justinstitt@google.com>kjA

Justin


