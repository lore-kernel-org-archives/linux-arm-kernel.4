Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3539606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=igwBlrgs;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nw7iq4D1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=; b=igwBlrgsT+ufE8IouBklu04Re8
	5mygB/gU74psvPJi/1VsFgJ3KL7PcMNPVBBRyi/KHtFqJQNGa05R5W79sPxk99Gapcz+TOMGvkjk5
	knDY5le4vncjnchp53mVzNsiTO7wJ1w0OlXdGAYXU8LLNP2xdTIqTZFXSge1lYW4k/KixfN+VNSrR
	cN5aTLUQrxE4fzL2iF+apL7BLrCJ5JKzCgaqbNg/joLPso2uK520Ht0A3obxuVB+90V4HCuoroVTg
	JC3kU8elGfpQP1mZ1nQpmI0j2E2S6M/lXKoUSkbo55Oaa+B0soM0S/AJShx6IDzXxfo4vBiQeFjj3
	3v46p36w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYn5-00000001GGO-3ZJs;
	Fri, 04 Dec 2026 19:17:55 +0000
Received: from mail-oi1-x247.google.com ([2607:f8b0:4864:20::247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYmX-00000001GD0-0vXL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:17:32 +0000
Received: by mail-oi1-x247.google.com with SMTP id 5614622812f47-4b597558c4cso1290996b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 11:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796411836; x=1797016636; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=;
        b=Nw7iq4D1KuW7UcC12pfG8tQdbl6jVhwlnep5RLcHQGQY4bq/PCOA4ryGsjqrJ7s1wu
         w4LCHgdPB95Yu2x3uL2GEJz+ZvxJDtJSAW9jIJC2CCbOcOgNjUPny0aD/hIrcMfFIgtB
         X1bgjwDJ+w/AF9dT09cPLfFFYJamSMTVAzRYQ27NonCNPaWcoiQKCvl50IRklZS+TWwg
         wRYt2GFjSQKH50P1IUexy076LqYsRg8wIedGFYQ8GE5LoX8cmDoBMf4mOX9Z/SwRBrwh
         JISAGDatZu7Bfj+zX9zPUT6o2NXJ20dt05VRoucx5YhI2BI2q+w5kb0bvjcj9Npw6NdJ
         dZ6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411836; x=1797016636;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AldPDQfblQd4VsoJTYFMr/jjf/yS1xd+pL5zt7re9ao=;
        b=BAY8htTBoG3ZBLNk1HCyDvVwAAIveL3hrUSS8DYspdBNwicitQTcpkl363vhTVuDhS
         uTWkVRNheupgGpuyBY0USupOEiZdmiUAaoIIclUwbpL245TGi+B/WobhM64TCgs4pY7y
         y2s2r8ja245up+ahgRS7UWcgAnUQYB/lKzFlE2kRQRPkhNicViYPfmrosWpjdyRVzivJ
         gbxhPXgEAp4KsUeVhm10WUeADkYdzzLDNwoBAjNQGiBXwlDpCAUcwUxaSTfbH8GDPiDK
         q3inJG/gDqQkRfqTFl3ICqF5w8TnLnNU+tpMUxpHWrDa02AbtOPZRedPMQOCU7JSufwo
         7apA==
X-Forwarded-Encrypted: i=1; AL+hErE0+irY5VtFTkxUBKGW41xsA07CBO/zL6xv5siSoIjTW79gRaUnwvOp5unaAkP0PBwODtivRi4ZdsOCVrVl88si@lists.infradead.org
X-Gm-Message-State: APuU4Z/NfOJleMPhdWo2fHDFVVFc7BD95ZOO2MfvUtoOE+16RanOQ7oL
	8sTIjAyareF3YWiTV19ASkGIIqdslVzq84DbRJWeydQtVNSONS4FVn5QecVezrUgPuYMXu/+y5x
	aP3E6LY1Y7TXtxHFmMLn+YEXpOg==
X-Received: from jabdy34.prod.google.com ([2002:a05:6638:1d62:b0:61c:b9e6:7e1d])
 (user=justinstitt job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1c85:b0:71b:8a74:fc20 with SMTP id 006d021491bc7-71bf2063655mr2902120eaf.39.1796411836320;
 Fri, 04 Dec 2026 11:17:16 -0800 (PST)
Date: Fri, 4 Dec 2026 11:17:15 -0800
In-Reply-To: <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev> <20261203-clk-onecell-count-order-v1-1-2b0e4e8d9ea6@cressey.dev>
Message-ID: <axMRndsHnLlBs-le@google.com>
Subject: Re: [PATCH 01/11] clk: anlogic: Assign .num before accessing .hws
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
	Changhuang Liang <changhuang.liang@starfivetech.com>
Content-Type: text/plain; charset="us-ascii"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_111721_269176_EBDEE568 
X-CRM114-Status: GOOD (  18.99  )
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

On Thu, Dec 03, 2026 at 04:15:39PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but dr1_cru_clk_register()
> fills it before it sets num. With Clang 20 and 21, devm_kzalloc_flex()
> leaves num at zero. CONFIG_UBSAN_BOUNDS then reports the accesses and
> CONFIG_UBSAN_TRAP makes the first one trap during probe.
> 
> Set num right after the allocation.
> 
> Found by an LLM-assisted check of __counted_by users.
> 
> Fixes: c4e2f5e69ba4 ("clk: anlogic: add cru support for Anlogic DR1V90 SoC")
> Signed-off-by: Ben Cressey <ben@cressey.dev>
> ---
>  drivers/clk/anlogic/cru_dr1.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/anlogic/cru_dr1.c b/drivers/clk/anlogic/cru_dr1.c
> index 478a52d5fa36c..b4ab385455e8b 100644
> --- a/drivers/clk/anlogic/cru_dr1.c
> +++ b/drivers/clk/anlogic/cru_dr1.c
> @@ -187,6 +187,8 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
>  	if (!priv)
>  		return -ENOMEM;
>  
> +	priv->num = nr_clks;
> +
>  	for (i = 0; i < nr_clks; i++) {
>  		const struct cru_clk *clk = &clks[i];
>  
> @@ -200,8 +202,6 @@ int dr1_cru_clk_register(struct device *dev, void __iomem *base,
>  		priv->hws[i] = clk->hw;
>  	}
>  
> -	priv->num = nr_clks;
> -
>  	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, priv);
>  	if (ret)
>  		dev_err(dev, "failed to add clock hardware provider\n");
> 
> -- 
> 2.56.0
> 


Reviewed-by: Justin Stitt <justinstitt@google.com>

Justin

