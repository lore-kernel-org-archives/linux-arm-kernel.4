Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A42A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 22:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HYm6Pdr9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLtbMwFA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=; b=HYm6Pdr9D+YXP5
	r1nJulnCyzrFqZhvm+CkwJS4ajNqEoSHrSu+1dgOQZ6CTRwgX8rHDiL/srCT/EVyYSA/vyz5sJmIy
	5NdlZ/0QQ3YKO+Gk9+aIKeA3rmswCZNvLUYsu3pUZ9y8YTPZhGNVKk9J4RhlB0+P6eUfDJmWEeZgj
	wWINmWUM3lzA95HnrNx49hBjBEwQop1x5JpNEFH+FQ88fvb0rtUA8uWPO5Nghbd+ENnJjico/hJop
	J/rG2NHr3Dv7wr/RVQLp1Xnu91wvHY0fsWkuBWbjQua23H1ZH2mdjI5fuaWDSvy4XYqWrVPK+4RI0
	5GSkV8hfFANhwjF8XuJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYt05-0000000CwTC-0Iky;
	Wed, 02 Dec 2026 22:40:39 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYt00-0000000CwSr-2dHv
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 22:40:31 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-48dee593f18so13007467f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 14:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251227; x=1796856027; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
        b=fLtbMwFAE+ZHqGpdM9SvNzEpmBbRsocwoycvytpKYf4QFoUilESLRuHXuG38Ipt7fj
         hgBOjrwdHB7VB9XOcxbtSc9bjV6lyRt+/CDAYqDu0V3tBc50MFDnpHLBePJu+CMvhmWi
         CGAJt/YaztoHCEH04j3k+NQnCtfXaMWt+czfguNV9eYDKRmFfpdC2Va4T1lvFnT62q4A
         g4N/Bkq1se0iLnB+Eq1nwKvIVtggd9OoLJa+eTcrIeST8e1vf4ymlADp7U67Pj7wUltd
         0Rpadqd/Ua4/5SMqeqAR33tGn2DMKb8wKmScDwes2y9xIyey9uVjA15ab76AXPgBAHEX
         5XKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251227; x=1796856027;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
        b=VVQJqLAaY/s/mHf5RBnfIZxIV/4Tq2Rf3rmW6XIu4c/NQ+a2qBb8KxiIU6sjKDNZ61
         4UVZlWvJ3IfZmQVUKgnGFtO92kH0olobj6sJkHAEZ+xEeTqUgiRv4XSaSh/YQ1un1/4l
         Tne3xuAkKZETOwO3+Ej4XrTTPMdyAfpIdsSpOh8bkwuF8AQVSZx2bDkBUf4c5KzsDue2
         Cy2Vs6NchQGsbO7e7eA/K8VXzyx2A94+QQzvkwfWIE56Y20DaNNNlVdjEAZn/eEJ561d
         X80B0ebUOFft2pKzs45XwBQG/FL4f38W4QjKYf7ZbVRbnVk5saE25/lAInfjfG4Iym86
         CZYQ==
X-Forwarded-Encrypted: i=1; AL+hErGg9ZhfqhWb2j4pNjr6AQPsup+6uuRHl2i1DVezOKDbF4A1m5mM+1hA0N5cBQdRYh4UaEfLwyI8ZZddh8Pq0L+L@lists.infradead.org
X-Gm-Message-State: APuU4Z8MMVnd1lf+Dt4+vrLR8WTcIuQx7XvtDYQNw1C1qiDrji8DfGRO
	b7Kg9nOC7tbivi5AGHmJp9y6ELl2qB+4z9TKRsBfhFkvumksZm7hiAq/
X-Gm-Gg: AZFdTZet8Ni/27ThfEvxtv7Hq4IpU9CbA4PsIJERkqkFJ2A34Mv7BUmM746+eOtUknK
	RBDmVhQmE+iQKApyCO5RXCH6HZow8n85+hTU+uKBszePks2n1OkrOosx2kejlcTPK+E/O2Kh0S1
	nP+y6kU0elLI4ooGzM/aErw7ryaVpIJ+ps+fnHh41idWfXtbPbYT9/TKf5GW+FDaCKiPf3mfzC3
	w9rx7kFxh/HGKvrCO/PZEXVEuSN0Vu3KK68mggJ/u6lgwcrEWb9nONciWl1fJEDY80s2J/aaJ4Y
	pJqhzd5v59wu4bhM3q8jk8GNuFwNsiTe3xHXlumv1EHX4Or95L+uA7y5gT452imRSQ9cg3d0Dl7
	9Olwh5ZrHzy8QPEsh7XW/RH70/l7LzFNlSZYathZZXV1tDmBLvM8Ek2WcoU9iLTfEE1r+Sxtrcv
	cVDLVbR8LRQD3oQ8Uvjp3jAp72WHIel+dI2FiE/T5b7msqugGYcY5rJ+RPya/WiTi1eg6TBLeVB
	S5hO65mgAWwcaZjiK0A0xhkAW2x+lp5f824E+yd4FAMzYGSLCD8n77Df6owJgNzcr+QUdleZc9H
	tGwXtbSJ2u9klWUhw8xYy4VB/3kOWxFH4hIJ+33CqVuybdEn86u1Ug7hL5+hP2tr
X-Received: by 2002:a05:600c:3509:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bb88814d16mr852652075e9.21.1796251226530;
        Wed, 02 Dec 2026 14:40:26 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm23486525e9.0.2026.12.02.14.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:40:26 -0800 (PST)
Date: Wed, 2 Dec 2026 22:40:25 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Stephen
 Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome
 Brunet <jbrunet+clk@baylibre.com>, Maxime Ripard <mripard@kernel.org>,
 Frank Oltmanns <frank@oltmanns.dev>, linux-clk@vger.kernel.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate
 divisions
Message-ID: <20261202224025.07df2dd1@pumpkin>
In-Reply-To: <20261118162237.1664352-1-romain.tisserand@gmail.com>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_144028_686192_A75B9295 
X-CRM114-Status: GOOD (  23.46  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 18 Nov 2026 17:22:37 +0100
Romain TISSERAND <romain.tisserand@gmail.com> wrote:

> ccu_nkm_calc_rate() and ccu_nkm_calc_parent_rate() divide their 64-bit
> products by an unsigned long (m, n * k) with do_div(), whose divisor is
> 32 bits: on 64-bit it would be truncated. The N, K and M factors keep
> it far below 2^32, so the results do not change, but use div64_ul(),
> which takes an unsigned long divisor, as coccinelle suggests. On 32-bit
> it is the same do_div() as before.

Exactly when does the truncation happen?
That is what actual values cause a truncation?
And if there is one, why does it only happen on 64bit.

David

> 
> Fixes: e9d9dae0d248 ("clk: sunxi-ng: nkm: avoid 32-bit overflow in rate calculations")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/202611151822.QXTOs54d-lkp@intel.com/
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
> ---
> Notes:
> - Follow-up to e9d9dae0d248 in sunxi/clk-for-7.5, for the coccinelle
>   report of the kernel test robot (do_div() with an unsigned long
>   divisor); squash it into that commit if you prefer.
> - No functional change: m and n * k stay far below 2^32 for every NKM
>   clock, so do_div() never saw a truncated divisor.
> - Testing: built with W=1 for arm (multi_v7_defconfig with the A31 and
>   A33 CCUs) and arm64 (defconfig), no warnings; on arm the divisions
>   still go through __do_div64 (no __aeabi_uldivmod). Not run on
>   hardware: the generated code for the rates the hardware uses is the
>   same division as before.
> - Tool disclosure: prepared with Claude Opus 5.5 (Anthropic) as a coding
>   assistant, from the robot report; I reviewed and understand the change.
> 
>  drivers/clk/sunxi-ng/ccu_nkm.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/clk/sunxi-ng/ccu_nkm.c b/drivers/clk/sunxi-ng/ccu_nkm.c
> index e5a8f22d50f5..a11d51dd0f2a 100644
> --- a/drivers/clk/sunxi-ng/ccu_nkm.c
> +++ b/drivers/clk/sunxi-ng/ccu_nkm.c
> @@ -35,9 +35,8 @@ static unsigned long ccu_nkm_calc_rate(unsigned long parent,
>  				       unsigned long n, unsigned long k,
>  				       unsigned long m)
>  {
> -	u64 rate = (u64)parent * n * k;
> +	u64 rate = div64_ul((u64)parent * n * k, m);
>  
> -	do_div(rate, m);
>  	return min_t(u64, rate, ULONG_MAX);
>  }
>  
> @@ -45,9 +44,8 @@ static unsigned long ccu_nkm_calc_parent_rate(unsigned long rate,
>  					      unsigned long n, unsigned long k,
>  					      unsigned long m)
>  {
> -	u64 parent = (u64)rate * m;
> +	u64 parent = div64_ul((u64)rate * m, n * k);
>  
> -	do_div(parent, n * k);
>  	return min_t(u64, parent, ULONG_MAX);
>  }
>  
> 
> base-commit: 3f8438336a3b340ffbda9e89480630436423782d


