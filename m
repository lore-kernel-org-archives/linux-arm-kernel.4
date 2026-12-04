Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BBD606A6A1
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XLuflVG7;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pHURWFN/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OOX0KKXnEd5i6gOeEnOeIrpGhn1IrMdmC2gcu8tKbcE=; b=XLuflVG7nUGsxkaB/H4TW5BGFX
	ApEXWVqsZ2KgTOSNHHABDIItzc7va+4bGFHrd2AuRG4G9JSVZ+3LluaFgZ3xkGTFNygFb6sKKfGnr
	rvgDP+JqF0l7+my75IA9ZzLVrfHhfKkU7gfTNXChmNcyBZUwzS/JZ4puPmqZg7VAPF7ecA9QOWL1g
	2HY4zE5tDs5rtT2px5SuG76gZSt3mElXILcaNM1NgAgEB3atnrg0Rqkml5h49mS/HN75LzBQ40r8y
	aJbpW0mq2E20eZw+AUkYB3WBWpZfOH0qlL/4oEcxLptoMbtf1ibfu2goq+oLHWm9HtkI6IBuYcrIJ
	ZCGV0dpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZ7P-00000001Jjg-1C9H;
	Fri, 04 Dec 2026 19:38:55 +0000
Received: from mail-oa1-x48.google.com ([2001:4860:4864:20::48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZ7M-00000001Jgf-1TN8
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:38:54 +0000
Received: by mail-oa1-x48.google.com with SMTP id 586e51a60fabf-4a68926c8c4so903998fac.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 11:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796413094; x=1797017894; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOX0KKXnEd5i6gOeEnOeIrpGhn1IrMdmC2gcu8tKbcE=;
        b=pHURWFN/+XH+QrSXKlu8VPchbIvX+f6f+0U2962pI6N9JYu5hIRcCviSTLilV3jBwL
         5ID2mqzYFtbghAuQyjRvTdap65fshYS/i3x0Dt6zf6RhYtYKQy3s20vBO0k1+387kLrr
         PbBwkQnUpx7kT0M2m8pZafsPEdXhLhSMSTCsWcFOQYGcAsZxryCfz2By2fiN8L7ikPXP
         SFtTGAnGrrSND40WMITjviA6vHcInngKhmQzVrzIISyyzaF0r0oD1NkWRIh2MBuL8qeC
         QSLACQL20kQgNONSjSepLwOHQSUaliqLFyPlnfJC+Cw54SGolUgNfmKoXb9/PU0mgbRQ
         CRRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413094; x=1797017894;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOX0KKXnEd5i6gOeEnOeIrpGhn1IrMdmC2gcu8tKbcE=;
        b=Epd5p32r3PNXrNG/IOuW3VxEbFgZdY8h+wWPpwUETaSB1jCBj0RXvJKKV5UPX/4EUU
         xjTlbkW1LITa6sEzHnIPiD64Xbt9KS1frUGiusEG+1sReMl3dgHfKX1/c3QyNcJ99PtP
         9OBJku1EFZrYt5OpIDZ9KQvyFH60VcO5jTcfemB0+mp8dSD3olr1RFNtmtsGsYr2bICe
         bXvCjerOAltPF8kq1Ta38A0f+b0ckuCE46t7q2JFHnk+M3mpQW4yXyDuDVjMBw5IYfqW
         coSFm79/iU1dwnFPy6kzAqlgaEKzigeTeWTPuTjZ8s/7n3mbvKZNGu+kEBGCyuIHt/TP
         9XoQ==
X-Forwarded-Encrypted: i=1; AL+hErFbMZiEsjxl/tpfMfs1DEU+JFGUPprrjSOQ6GAz0r23sa1l4yoRsypjEKnden52pSoMmDimt84jtwVqAb/L8V+/@lists.infradead.org
X-Gm-Message-State: APuU4Z81XRsCqYjWdtaZMSEI0jkdY5mK3QUcgRgzDRAIdZ3f3X0aqwdv
	Ug4puO7qToTeXtrDhzOo6/xxZxnzWupiX0+YJXMveH+kzgB9lY4X/IcqlpZlcwwQnP7iYMOfJTr
	A7mbWerU2pD5187ZCNM8kQXZ13g==
X-Received: from iojj9.prod.google.com ([2002:a05:6602:8209:b0:9ea:3f2b:3781])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c74b:b0:71a:ee17:febc with SMTP id 006d021491bc7-71bf20a00b1mr2060632eaf.76.1796413093818;
 Fri, 04 Dec 2026 11:38:13 -0800 (PST)
Date: Fri, 4 Dec 2026 11:38:13 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-9-2b0e4e8d9ea6@cressey.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-9-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMWnAbOaOtzf1YE@google.com>
Subject: Re: [PATCH 09/11] clk: bm1880: Size .hws by the highest clock id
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
X-CRM114-CacheID: sfid-20261204_113852_696371_02DB6B83 
X-CRM114-Status: GOOD (  20.40  )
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

On Thu, Dec 03, 2026 at 04:15:47PM -0800, Ben Cressey wrote:
> bm1880_clk_probe() sizes hws[] by the sum of the five clock tables, but
> the array is indexed by clock id. The sum is 68 while the ids in the
> tables run from 1 to 68. BM1880_CLK_AXI6 is stored one element past the
> end of hws[], which CONFIG_UBSAN_BOUNDS can report, and
> of_clk_hw_onecell_get() rejects its index.
> 
> Size hws[] by the highest clock id plus one. Keep that count in the
> driver rather than use BM1880_NR_CLKS from the binding header, as in
> commit 26ec588063d9 ("clk: nuvoton: ma35d1: Keep the clock count in the
> driver").
> 
> Found by an LLM-assisted review of __counted_by users.
> 
> Fixes: 1ab4601da55b ("clk: Add common clock driver for BM1880 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/clk-bm1880.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
> index da8ff672ee0f9..dc13d90bdd919 100644
> --- a/drivers/clk/clk-bm1880.c
> +++ b/drivers/clk/clk-bm1880.c
> @@ -53,6 +53,8 @@
>  #define BM1880_CLK_DIV27	0xac
>  #define BM1880_CLK_DIV28	0xb0
>  
> +#define BM1880_CLK_COUNT	(BM1880_CLK_AXI6 + 1)
> +
>  #define to_bm1880_pll_clk(_hw) container_of(_hw, struct bm1880_pll_hw_clock, hw)
>  #define to_bm1880_div_clk(_hw) container_of(_hw, struct bm1880_div_hw_clock, hw)
>  
> @@ -883,11 +885,7 @@ static int bm1880_clk_probe(struct platform_device *pdev)
>  	if (IS_ERR(sys_base))
>  		return PTR_ERR(sys_base);
>  
> -	num_clks = ARRAY_SIZE(bm1880_pll_clks) +
> -		   ARRAY_SIZE(bm1880_div_clks) +
> -		   ARRAY_SIZE(bm1880_mux_clks) +
> -		   ARRAY_SIZE(bm1880_composite_clks) +
> -		   ARRAY_SIZE(bm1880_gate_clks);
> +	num_clks = BM1880_CLK_COUNT;
>  
>  	clk_data = devm_kzalloc_flex(dev, *clk_data, hw_data.hws, num_clks);
>  	if (!clk_data)
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin

