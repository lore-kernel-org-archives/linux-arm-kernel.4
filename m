Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB49F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VSPMZeUd;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K0ikIKe+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M8REf+L1LmtLVoGbDnRKWfw/LSiyhCp271Nqb5eTRuo=; b=VSPMZeUdIsd4yWo+vkr2RcVstR
	OAmlk04Kbd3qcfJLlzDvDRMd5dfnlpmzIVxrZoyWAGo3/7e6JOJoUldlCHWb+8S6q9IjDhxfZszhP
	y2rDsYmfYRIXwT77DD29w7OPCz/BYX4C+dU2053VlLq8LGR5FsNqfUtguPPapUWMpSI/CUOXruc3F
	A3c7tdHz0i9hFhh6IMsmGzgT9APz1LMxnufY/Xm37wulZLnjK3zH7qew3NpZ10QQqSXeJgcFCT1JB
	jeVpJ4V3PE+827fQn5u+nnux5X9B4QzUHXTkiVou3HNdm8jxp1F2zjSJFSb6ZQP2t4z/hrq0r62CZ
	rgUFy+vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYyk-00000001IEV-1raW;
	Fri, 04 Dec 2026 19:29:58 +0000
Received: from mail-oi1-x245.google.com ([2607:f8b0:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYyc-00000001IBG-2MXE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:29:53 +0000
Received: by mail-oi1-x245.google.com with SMTP id 5614622812f47-4dc57e2a3f2so1664205b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 11:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796412588; x=1797017388; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M8REf+L1LmtLVoGbDnRKWfw/LSiyhCp271Nqb5eTRuo=;
        b=K0ikIKe+K8WcB4/lMyV/DH1jHAclXzZzRYRe1h1ZmLrF4o2iVZvKPR6MRzOtqffeUe
         fjgx8Pqc6X7foVYIANe4IJgG1sBPWG2/fzMWzU/SzyPyYPqzJhtOdGU3YyGKBwSZHr/V
         2ZST7E5zCXaE4h08mXclLCm8jWucuV4xy6NBmb44IWbpjxUQ/0HL/QxnlYOgBKuLD3p5
         KKAGhDNflI8l18pK1ffbhkxvodGE7WxYgSTQWbw6ZoUp0l0IyLwAksK0ctgypv1H5o0l
         jNjnOkOis503DJ/t+EI9C/Zyvbt7zHWkZoA/UJfVPt2FDBQmAN0SPYiHC2df2Nu3/FQ8
         a1zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796412588; x=1797017388;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M8REf+L1LmtLVoGbDnRKWfw/LSiyhCp271Nqb5eTRuo=;
        b=zUJQPK98Ppfwl35QVNKAWnDVaVJJX8EvB79WVUqHwbSt/R+lbqVclUzTHg1Q9B4dZ9
         AWgINkIGaZGtMzhR6o6gIrYsaT0jdTdWtG6R2UhFz+xpIvIf3J4r2eskhI/UZARWbmCj
         y0enfp3sUuPQAePSpGYHqIAXst5qQAicknGvZIcvIUwYihdYdHuKs50AwJ/MUkfqTtW4
         IMCz3ztIBqNuk4HmOlPqV06KzSsum+ZH+6vO9mLozh8Va5ZixzinuOLaVXODSBVrEoZa
         xlKmqqQOWQzCpufEiHEwLjU1RJ32hs9t70b0s7D5Qj7zMWDaF2sI33UI4f5RoVb0uB/F
         pxGw==
X-Forwarded-Encrypted: i=1; AL+hErFv0K8W9wnp5i2lDqN+6NixpVijiifJL2xVwhu2SijuXG9DSoGY98m4nuaPbY6e/E2oKttzCmGkn9wbrmI0zTe/@lists.infradead.org
X-Gm-Message-State: APuU4Z/5HnuT17MHWtMNxS3Y+xbTWkVgfBHI9lzW1/2HCtjBeOjDxXy5
	OgGhuvmQel9kJ5HhEICLikhL+6fCtyXjJOl7uwY7vXbLmLQEXxZo9HgWnlbWMw1cgeuzHqWFqoC
	YTfk6O9R5P8rqPVeGMgA7d6Nx+w==
X-Received: from oatk25-n1.prod.google.com ([2002:a05:687c:4399:10b0:4ad:6687:8fcc])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14c6:b0:4d6:9153:2965 with SMTP id 5614622812f47-57f208b1526mr3399730b6e.54.1796412587956;
 Fri, 04 Dec 2026 11:29:47 -0800 (PST)
Date: Fri, 4 Dec 2026 11:29:47 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-6-2b0e4e8d9ea6@cressey.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-6-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMUomiW0otC7uga@google.com>
Subject: Re: [PATCH 06/11] clk: clocking-wizard: Assign .num before accessing .hws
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
X-CRM114-CacheID: sfid-20261204_112950_635407_7E74AC03 
X-CRM114-Status: GOOD (  20.84  )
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

On Thu, Dec 03, 2026 at 04:15:44PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but
> clk_wzrd_register_output_clocks() fills it before clk_wzrd_probe() sets
> num. The count is still zero with Clang 20 and 21, where
> devm_kzalloc_flex() does not set it, and on v6.13 to v7.3, which use
> devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
> the accesses and CONFIG_UBSAN_TRAP makes the first one trap during
> probe. Nodes with xlnx,static-config do not reach this code.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: bb487924b161 ("clk: clocking-wizard: use newer clk_hw API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/xilinx/clk-xlnx-clock-wizard.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
> index 9f8830b40122a..d1e9b11da2011 100644
> --- a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
> +++ b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
> @@ -1302,6 +1302,7 @@ static int clk_wzrd_probe(struct platform_device *pdev)
>  				     nr_outputs);
>  	if (!clk_wzrd)
>  		return -ENOMEM;
> +	clk_wzrd->clk_data.num = nr_outputs;
>  	platform_set_drvdata(pdev, clk_wzrd);
>  
>  	clk_wzrd->base = devm_platform_ioremap_resource(pdev, 0);
> @@ -1337,7 +1338,6 @@ static int clk_wzrd_probe(struct platform_device *pdev)
>  		if (ret)
>  			return ret;
>  
> -		clk_wzrd->clk_data.num = nr_outputs;
>  		ret = devm_of_clk_add_hw_provider(&pdev->dev, of_clk_hw_onecell_get,
>  						  &clk_wzrd->clk_data);
>  		if (ret) {
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin

