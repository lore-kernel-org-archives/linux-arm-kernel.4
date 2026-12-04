Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56A0606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pEm06hYk;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XoCFjOH8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gHF7GAOA4BxqsbooW//XeNyIZEBlezU4LJ7vdxdcKDY=; b=pEm06hYkynLtmZ
	Fd1O+5ruIDekgMcOD/aFHPodNY5f2RlldeRhQURSjZ8yr0ZLFpVzBUxxc7LmAWIDCIXXkz7aUtt5X
	vWTikWgaQrtVX75XvlJ3OoNsEi4VGXOpE8PaXa6CncdugNI1npmHpMY9PdUn8SmgMfKL4d8zB0v10
	9zYHATZRQkXmgEKSUSXLWNbH48e+JHrgfI0soR3mm3kjGc2Ju4QhTwEYjHlRYTVC8ZaqIgSqlSSQ5
	DKsNCmu5Dwhs7SxCp/N2Tc/TpiQBVkhujrsBu+csGcogMdyPveWkc91F543yrojCjk37j9J4Pjmi0
	r6NfAbc953opFR5tK/rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOaJ-0000000H6qK-1jM7;
	Fri, 04 Dec 2026 08:24:11 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOaD-0000000H6o3-43zq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:24:02 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-48dee593f18so653634f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796372635; x=1796977435; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gHF7GAOA4BxqsbooW//XeNyIZEBlezU4LJ7vdxdcKDY=;
        b=XoCFjOH8SpqC2hsczo6de5vMlFDYF8XIN9kA5/wx6PbjznUzswrqC9j+4zwFcabT+b
         V6m0BDQxJi5yFb5856S6wPjg59PHQUe+Ohja6fEpxakGehz7rpcwJFrZF1ZBC7/7iRG2
         ODGkgOuQBSCc5jqjWzYeBnIJ6oRc+0XAjI2ngOw0FZhqNs2HzvJPVU1ji5KY5rzG1i29
         KMDVv2g3sr5lU9RQuwPTbYKgqbrDhIw5lCTiV7uq/PdYonABvincpopuvPDTajkUiajE
         aIcXEq1lipAc4+OtDJzNRtMX4XckD8YLDOo84dLYpswrHqpHL024vPBNQ79t8GKnr856
         K8Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372635; x=1796977435;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gHF7GAOA4BxqsbooW//XeNyIZEBlezU4LJ7vdxdcKDY=;
        b=vLP0+ha1Gh7pfEP8bq4kaN9fmbtKMWp5JDXCQthZ4qXRcJZxnssiYrOEtJK3oLk4n5
         ZN8D+l09vPJCG4ZIYXzj2lwSsgqp945HtnSuJ2QTYcwalDdzQrxLpcvnTRm3O8SZ0zz2
         nwD+F7Z9EyxLx2oH5nO/RBIlQ4IzVHwgdz6hHOkS/xID5bBB/0ObhQS/ATC9zvc2zUE4
         GDp69Fs4d7tM+fhqILmFQC+rfHcc54ReQUKQzufwyGcTnpwOyxwuk820AJipz4VYw7Hh
         IHiAATOzMg3UIKfyg5Y9kzMENjUR2DFLCkwmtfPa2x3xGpgjIiTkXrKHMey1WOdjd2SH
         3l0A==
X-Forwarded-Encrypted: i=1; AL+hErHen5nyTcHlzVpVyjqulI+ANTGF48ju2trzyS4BF21xsr6Qh+YkthQAEu1GacvX8TBKVLjVqhubjwqHovxXkJOP@lists.infradead.org
X-Gm-Message-State: APuU4Z+wENPkJFdSxxnA6GO+1KuXZHT9iZ04NMBtn9arLf64ZjldZ/Nu
	iUl/+sI+wC4ggYFkSx+dZIIe9EW6yPvrVEJJB7balhxC2bpyydbho6ZHpQ0hZ64tg5Y=
X-Gm-Gg: AZFdTZduc/FXohucN6odboGOTQqRQpxIJp4OrcMNFeCuph5OM9WvKrZulkiMvSzoX6y
	7uNevHAqBsxhJwxz8v8ldruSSOd3VGms0egvrSGFEMSnG77L0VZhBCjMohelPGbboruLlpxBPBZ
	quEuPHwm5ToGeUdSIJsl/qJtHgtufEmSXv5FqPk7t54P67H2Q3a9P5L7zgmd/9PiUImOg9yopzY
	jR3YFYMje1PqZP0ZhBpRO0D3UWW5pO71k4Gzjv7wvS2UuF76FChAYJSQIb6nEMnoFHajg2VuVEK
	w9R2/ca18qYsFxlFtTlJdx+40BGVi0auGD2xsOrmKkto3dBAh7q3Xh+rG6mEnVGpvhjZWa2kasb
	IiWRg/Y9R13Ca56+fqob2hRo+GKYzMusrGepKflVafTVX9BEE++thg8w4wg3DzPjqI0MOrX7Fcv
	vYFSE92awoQmWPI13d3SB418TZPE6gFO/yCLx2jHpPLRXbwNg+1xTSIL3SqTP2D8dbPdzPkftjH
	l5yyJzKjf2vQpGYxaZlOInE7EqIYUd7q2XGINbaf6rMWb0pvfBI6QJPJPnE8EpSgofSvfy7YHPy
	h4cMDS4uWb8ewa4WQdCLD7FECYla9VcLJ7HJbMV30MPKz73aBMjigq8lIhqC0nCYqtiWAw==
X-Received: by 2002:a05:600c:1384:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bbeb8b930emr22744215e9.18.1796372635226;
        Fri, 04 Dec 2026 00:23:55 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm41491785e9.14.2026.12.04.00.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:23:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] clk: bm1880: Release clocks before unmapping their
 registers
From: Jerome Brunet <jbrunet@baylibre.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: mani@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com, 
 jbrunet+clk@baylibre.com, linux-arm-kernel@lists.infradead.org, 
 linux-clk@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261130-7242f82796-u06-0@mail.sdu.edu.cn>
References: <20261130-7242f82796-u06-0@mail.sdu.edu.cn>
Date: Fri, 04 Dec 2026 09:23:44 +0100
Message-Id: <179637262495.3916230.8575397708031870219.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3249; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=GlQLTiCokZRDZ+mfeaLVCY28BDpGUbRpHMSiMn+G3HM=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlCFZP+NjpZTLnwap/3Cp7nAp+r92YKZ1UoFGkmV+7Jn
 OUn02bWUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgInobGL4X3FhT0by7SV3DuZO
 eKX6s51f6JHkpbK5x7pvL2+0W3px3VpGhvbdHwT3xB40nvKsR+qeeKuDbmuctoDmjLCkD1t6RX8
 HswEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_002358_039815_2878C2FE 
X-CRM114-Status: GOOD (  20.49  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> BM1880 registers clocks against device-managed register mappings but
> never removes the clocks on unbind or provider registration failure. A
> remaining clock can then read the unmapped registers.
> 
> Manage the registrations and composite clock parts with the device, and
> unwind the entire set if a registration fails. Keep the PLL and divider
> initialization data available for a subsequent bind.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 1ab4601da55b ("clk: Add common clock driver for BM1880 SoC")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/clk/clk-bm1880.c | 188 +++++++++++++++++----------------------
>  1 file changed, 83 insertions(+), 105 deletions(-)
>
> diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
> index 122e57176c1c..30e7c519b199 100644
> --- a/drivers/clk/clk-bm1880.c
> +++ b/drivers/clk/clk-bm1880.c
> @@ -59,6 +59,7 @@
>  static DEFINE_SPINLOCK(bm1880_clk_lock);
>  
>  struct bm1880_clock_data {
> +	struct device *dev;

It is not necessary to store that, just make it an argument to you register functions

>  	void __iomem *pll_base;
>  	void __iomem *sys_base;
>  	struct clk_hw_onecell_data hw_data;
> @@ -99,7 +100,7 @@ struct bm1880_div_hw_clock {
>  	void __iomem *base;
>  	spinlock_t *lock;
>  	struct clk_hw hw;
> -	struct clk_init_data init;
> +	const struct clk_init_data *init;
>  };
>  
>  struct bm1880_composite_clock {
> @@ -133,7 +134,7 @@ struct bm1880_pll_hw_clock {
>  	struct bm1880_pll_clock pll;
>  	void __iomem *base;
>  	struct clk_hw hw;
> -	struct clk_init_data init;
> +	const struct clk_init_data *init;

If the problem fixed is re-registration, please follow the discussion here and adjust
https://lore.kernel.org/linux-clk/20261124231751.83938-1-joshuacov@gmail.com/

>  };
>  
>  static const struct clk_ops bm1880_pll_ops;
> @@ -174,7 +175,7 @@ static const struct clk_ops bm1880_clk_div_ops;
>  		.pll.id = _id,						\
>  		.pll.name = _name,					\
>  		.pll.reg = _reg,					\
> -		.hw.init = CLK_HW_INIT_PARENTS_DATA(_name, _parent,	\
> +		.init = CLK_HW_INIT_PARENTS_DATA(_name, _parent,	\
>  						    &bm1880_pll_ops,	\
>  						    _flags),		\
>  	}
> @@ -188,7 +189,7 @@ static const struct clk_ops bm1880_clk_div_ops;
>  		.div.width = _width,					\
>  		.div.initval = _initval,				\
>  		.div.table = _table,					\
> -		.hw.init = CLK_HW_INIT_HW(_name, _parent,		\
> +		.init = CLK_HW_INIT_HW(_name, _parent,		\
>  					  &bm1880_clk_div_ops,		\
>  					  _flags),			\
>  	}
> @@ -506,15 +507,16 @@ static const struct clk_ops bm1880_pll_ops = {
>  };
>  
>  static struct clk_hw *bm1880_clk_register_pll(struct bm1880_pll_hw_clock *pll_clk,
> -					      void __iomem *sys_base)
> +					      struct bm1880_clock_data *data)
>  {
>  	struct clk_hw *hw;
>  	int err;
>  
> -	pll_clk->base = sys_base;
> +	pll_clk->base = data->pll_base;
>  	hw = &pll_clk->hw;
>  
> -	err = clk_hw_register(NULL, hw);
> +	hw->init = pll_clk->init;
> +	err = devm_clk_hw_register(data->dev, hw);
>  	if (err)
>  		return ERR_PTR(err);

... passing the whole data was not really needed then

-- 
Jerome


