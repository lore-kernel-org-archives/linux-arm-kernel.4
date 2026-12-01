Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C06606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FYMDAROz;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NXESKbTy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RSYYuOwe6Enc5BYp3/5OpcCbyeRnTCovQpbl8+0hZlA=; b=FYMDAROzQddYWRnqp5MOl7bRdr
	/WNSAYJw68zlRO4xFvUzCn5y8WjuuEMA3DDPjUSjcO1Udlc93hP8gL4I9cI5J2JwMEyt1uU5OyNpd
	0+aeRVCmcrRbMbnkoTPeDJoc4r1kPhxfqpKAGu1KPShc0y4OcEK7jt6EAiXX06FSmNq7pjTvbPvaa
	MyS62HrEVBne8ky0tAzHZ/N3U4c6xbjhqoO/wACKY7AAVYyLb4InHBKL92YtWRLMdNnOSt9BNvRK8
	iQe/XSEZMsXFU1xpEurcZcKCxLJl6VvoCT6pLjdvphGaUBXQQeV19nUVgrxWglACRPWqB3HFZMTuH
	pR/kmdQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMBJ-00000007cfo-2AFY;
	Tue, 01 Dec 2026 11:37:57 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMBD-00000007cdx-3xKl
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:37:54 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so760691f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 03:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796125070; x=1796729870; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RSYYuOwe6Enc5BYp3/5OpcCbyeRnTCovQpbl8+0hZlA=;
        b=NXESKbTyquvhgQGNb2iDlmUoE2RsH4UrWXbc9yNgzO7JqJwHUHqCa1qJjwx9xuSDvF
         1MoblXbgL+ofPizLDGGiLwtJuw9c7MAwvwtxv07OaasEtbPS+ljSvdxUs8NMy7tmt2uu
         V7dBm0wQPs5SbXLcZJZoEdb8Jxf6BjK2qVb/HXCktnHiDFtjRg1PgfvXaIv7H7+leV4y
         KCl0biDalxROm25zr8DKcePWmkcovaFMejxRjr9ZQR9M3z2N5CCoYnbIYLnrx2ylorfx
         gcSmJXPChxHfoNGHhzfFEir3dBvUfVY9hWmOqq702DZM4gn7rbXhxQlY1yWF/cGpSn4V
         9tCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125070; x=1796729870;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RSYYuOwe6Enc5BYp3/5OpcCbyeRnTCovQpbl8+0hZlA=;
        b=dVN0e9uQSgKPUiqQGNvNsmPZHYoL4jmUwjiviyq8hjV7lC3oDr6nxhKd7/Qxfiqu51
         gtEtfbcFPi9YBHKDCfMUJlvuwgwI+j6GVBDWRfRtttKp6SJ0RuY+uDVFnNIBzviGJNg4
         YpFJ7aircPzt2y7wJZLzaE7jinOwLe7hhNV92aBXKtr+Y0njeFVEZxnlmLncna/dusSC
         IoNEOEDfGgHQRg50jzSi4UIndV2TwnE58BhdXUPLTV43UugRYyy1jYE6JStfjLcXew40
         kYxP2F4Hco+xlx8N+GVniy42pQHvoYALZiCtP7+EoruIf6V6c9TjHgyDustD5AFlqVFP
         rQzQ==
X-Forwarded-Encrypted: i=1; AL+hErHCyxXS+nEEEMyMR1hVscO+n7FHczx+FO/1hLlSbuMyxldJm0Dqo5hVw0qUU7V+I5pe5KjHiLE9hFyN6IedF395@lists.infradead.org
X-Gm-Message-State: APuU4Z/CbMPL+8Y7pNRaVQj6fVAi9tIMJm6DgLGj4Wr6Th1buVyLXHpL
	9i78YNLRmYmZs3WW8pK38ViTB3EsurljzATpNCeUCxopp/TzFaYRVA7rYZf126eic8E=
X-Gm-Gg: AZFdTZc5YtSdsOne99Rb34fU86pMGzn0ETYmMLj2NLO8Gqq5qYhGQVzej+vJfEB29Bv
	HcONaD+OwDiUvYxHqgfhhUKM8wDPXhGBJHUYI7gjHm/B78TkQVoUijtHhC4GL6j8uTwbO41vuGQ
	ghE8Pwnu+HdLvTVIAkpjMXIXUfHl6cYKyJh7GXcs7iakyhRsgJ9uTYPpN188QnEMQuSwRsMSB4r
	eoeLW9FsUPVQ2eRg6S2tOroDRozqKh6kPKQ7cmQbK8YvqbtBUtARO4XMe+f0/1NsxY5bMXzo6qO
	i7wxZ426kzkMHXy6GeSen+7k8Cg8znoS33pf0PrzmwUrKkjvJfHmgIEySFEOWjraJn7bx6a7+Eb
	07Zqjfa+TnIKIqJ3/aPcBZZvw7ZRyK1T16rc/d0cmvQeABMsE5DWL2N2su7P3yJ58YQ2buxq3l/
	4mi7/pdHpdTPTyc2UiXvhfJRhk3BRN9iQREpjfH/rncHMSOD8ojd7WZZQITEMqxceq4slh4mYvh
	FOJoqHDSt9x6OXMDk2eWGG/cncOqKX8N/5XQWuSpJdZY4Jhf8e1vSvwib4y8ppkC/SxVROeV72t
	TW8pgAE7QXNQ49ro4/TceVeB2vRc4ml1MOmy7p//V0zlbVk7jiAEPBGMlbq+HlBhCTZOhIy66f7
	LSGzfF0f2TlE=
X-Received: by 2002:a05:6000:61d:b0:4bf:6241:aac2 with SMTP id ffacd0b85a97d-4bf6241ad61mr29725325f8f.33.1796125069825;
        Tue, 01 Dec 2026 03:37:49 -0800 (PST)
Received: from macbook (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm72427405f8f.16.2026.12.01.03.37.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:37:49 -0800 (PST)
Date: Tue, 1 Dec 2026 12:37:44 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: jian.hu@amlogic.com
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH RFC RFT v3 11/13] clk: meson: s7: Model the PLL
 pre-divider as a divider clock
Message-ID: <aw6wbLqTpp1mrPf0@macbook>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-11-f85a4460fd80@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-meson_refactor_n-v3-11-f85a4460fd80@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_033752_280019_812D0262 
X-CRM114-Status: GOOD (  20.69  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 16:56:24 +0100, Jian Hu via B4 Relay wrote:
> From: Jian Hu <jian.hu@amlogic.com>
> 
> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/s7-pll.c | 33 ++++++++++++++++++++++++++-------
>  1 file changed, 26 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/clk/meson/s7-pll.c b/drivers/clk/meson/s7-pll.c
> index 5b115c3ff35e..0387c25082ac 100644
> --- a/drivers/clk/meson/s7-pll.c
> +++ b/drivers/clk/meson/s7-pll.c
> @@ -38,6 +38,29 @@
>  #define HDMIPLL_CTRL3			0x1cc
>  #define HDMIPLL_STS			0x1dc
>  
> +static struct clk_regmap s7_fixed_pll_prediv = {
> +	.data = &(struct clk_regmap_div_data) {
> +		.offset = FIXPLL_CTRL0,
> +		.shift	= 11,
> +		.width	= 5,
> +		/*
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 1 gives a divisor of 1 and the PLL
> +		 * input is not divided. The hardware keeps this pre-divider
> +		 * at 1, which minimizes the PLL jitter.
> +		 */

Nit: the firmware runs the fixed PLL with N=3 (FIXPLL_CTRL0 =
0x92091bf4), so fixed_pll_prediv is 8 MHz here. The clock is read-only,
so I'd just drop that sentence. With that:

Tested-by: Carlo Caione <ccaione@baylibre.com> # S7 BH201

Thanks!

--
Carlo Caione

