Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66B5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jpjg3PQ8;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gVJL7P/p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Je9oU/uw4pGqyoOhCZw2Ijq0xv0z6GNppcJuU0DrjNo=; b=Jpjg3PQ832JozAuIMgk4/uuvTP
	/chy/14ZesByV87HktHunIfCICWeL7hw9eLaAgyVyUxb36zvorRCtfCe/tF+hWtfR75uARA2gfXN7
	lg5CeM8Ts5tmVygCxRXXIbCW4g+hteXjCioxRfUgA4B1mbJ1ZStt1vBMPnCh0qlkrOSl23TieUXfj
	+B9avYjpJzbZjf9L6pId7w812nXJDm+FHoC8xCM3qfLjLbrv9E+qFId0ON/l2mU2KpKaWL0ew+vRB
	/ZZpq5vnewGDk41yTHgCEFirKF2IDES7RF7AhMgjtyO1LqMl4c/P80Yzr4jVo0ccZU29SPcDzCfY9
	s0C5D5tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYrm-00000001GuD-3DSa;
	Fri, 04 Dec 2026 19:22:46 +0000
Received: from mail-oo1-xc45.google.com ([2607:f8b0:4864:20::c45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYrj-00000001Gpq-31lW
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:22:46 +0000
Received: by mail-oo1-xc45.google.com with SMTP id 006d021491bc7-71be335b7b9so1367423eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 11:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796412096; x=1797016896; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Je9oU/uw4pGqyoOhCZw2Ijq0xv0z6GNppcJuU0DrjNo=;
        b=gVJL7P/pwMTSLOaDnps4GBdRwtAS+vy05BWLnE60zNkDm/9rIxBQsI1IsxNTJz1ted
         GNL9IxlHNnAFeXd83sEQOAGL4g0QQcYoNBnNvn0K5xnPMyTZdjmOCIKGBjs6tIsDXNyw
         HIv0Nug/73113bwDFqBvXh9Vth3O1YoeuaaksFv3l3s/b5fR94Z6NoKLY2LnIEFwqFpp
         xrMxiMnQG3LK6TmmzEc67eNEL/H1y5S6qBdzbVJ7bb3eGPcErbKrx9NV94GypTiByknL
         EBV7IfZcZf8cmsAyjGP1MITS1VqCI9ZAYOJTe0oxVqZlJr8tVWYo2CfmSBEn7U+3aTog
         hFaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796412096; x=1797016896;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Je9oU/uw4pGqyoOhCZw2Ijq0xv0z6GNppcJuU0DrjNo=;
        b=iqBSKR6oou9iH+kQQbBD9G+SF92aTG+z41K8dv0C+DnUno6gdLGK0Uw5pD0WryUjlO
         jkHRhHrt35A+8Ojv6QK6YyczaNSr3vOm+phWimHVnm1O59UISYxDTEIEcfqsb5sb0gxp
         CeCji2R/1Uq0AVPt7OWEnGxs3WkcF1NVhnvabxjVgkHNPYebINL30vz50Wzx5CwNTEb6
         i023i0P2P6hJrY2XjLOx191dHBTmSHejfEwNqJ9MBfdnzFZoO+NsA6Ocb8Z8YC0uqv+3
         mr+QhNuEmjI2NqPYFZUDe8sGm4YClPW2qE899SmqLfrTGQIGu9W+K0k3oHfCnpaLFeiR
         nWlg==
X-Forwarded-Encrypted: i=1; AL+hErGyfCo2CyAH5n/D4EKNeMQhccgfI0b0FSQhklo2SwuIsUJBpZN7oR3IHNb6H0WZyAMbi6vcqIlx+zhautMyuEkF@lists.infradead.org
X-Gm-Message-State: APuU4Z8B4iHKKV7ZG9uXy7170sKvqs+9hjD9NEFBAxacvgdtKBbL6xiE
	s2MGDGA3n34diBmdYAHYILCN1TM+Uct+A/z4GFcfEsSvIuJzlHFTz72h/e3xF+dRXj3Q8DwMoC8
	Q2LZ/OJkVu8vZuUBK86pM6+TViQ==
X-Received: from ioi21-n2.prod.google.com ([2002:a05:6602:c655:20b0:9ea:45c1:e7a2])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a288:20b0:71b:7bb4:bb70 with SMTP id 006d021491bc7-71bf21b04b3mr1949610eaf.68.1796412095992;
 Fri, 04 Dec 2026 11:21:35 -0800 (PST)
Date: Fri, 4 Dec 2026 11:21:35 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-2-2b0e4e8d9ea6@cressey.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-2-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMSso1I_5TrXvpe@google.com>
Subject: Re: [PATCH 02/11] clk: lmk04832: Assign .num before accessing .hws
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
X-CRM114-CacheID: sfid-20261204_112243_833550_96A4AA27 
X-CRM114-Status: GOOD (  19.38  )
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

On Thu, Dec 03, 2026 at 04:15:40PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but
> lmk04832_register_clkout() fills it before lmk04832_probe() sets num.
> The count is still zero with Clang 20 and 21, where devm_kzalloc_flex()
> does not set it, and on v6.6 to v7.3, which use devm_kzalloc(). With
> __counted_by enabled, CONFIG_UBSAN_BOUNDS reports the accesses and
> CONFIG_UBSAN_TRAP makes the first one trap during probe.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/clk-lmk04832.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/clk-lmk04832.c b/drivers/clk/clk-lmk04832.c
> index e6e771e8eb145..ad66cf097b9ba 100644
> --- a/drivers/clk/clk-lmk04832.c
> +++ b/drivers/clk/clk-lmk04832.c
> @@ -1435,6 +1435,8 @@ static int lmk04832_probe(struct spi_device *spi)
>  		return ret;
>  	}
>  
> +	lmk->clk_data->num = info->num_channels;
> +
>  	device_property_read_u32(lmk->dev, "ti,vco-hz", &lmk->vco_rate);
>  
>  	lmk->sysref_ddly = 8;
> @@ -1530,7 +1532,6 @@ static int lmk04832_probe(struct spi_device *spi)
>  		}
>  	}
>  
> -	lmk->clk_data->num = info->num_channels;
>  	ret = devm_of_clk_add_hw_provider(lmk->dev, of_clk_hw_onecell_get,
>  					  lmk->clk_data);
>  	if (ret) {
> 
> -- 
> 2.56.0
> 

Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin

