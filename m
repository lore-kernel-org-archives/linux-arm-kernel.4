Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44404606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 11:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rGMm77so;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diYzBsUY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z10iLhMdOiNnR4C5ARy3tEjNAAaQWCxQu9UkRBzYL5A=; b=rGMm77sodNuX69
	uJWYvLJCUmVwbRFbQIiAaENk5csWZPCrwPoSDFEXTztBjMYawsHJAKQbdxcu37qkgXHYRmv0GO6GZ
	OC4iSd0MwsMS+99d9+IApebdnzEN/WzuvpY+YQmAX1pBmKPF4Hq1GuBxwLw5GyEOgHITNDaEOykKf
	G+Tq48qBNmZsFKtS6oUorL/SLqY/XWfjNZlnJlTSGK2llDbyRsPnlbuI6BaJ6lFrMATb3Bj6HWSAw
	00uE6eCrqHofQTNooMoZIoeVzCsND5Vlu8H/2Wkm7lkp/rbDzDevRVnpOLt0Eq29mW4FUvoMitumU
	mjhUnz3R+d/XU0i9+3ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoKC-00000002NOZ-1WjE;
	Sat, 05 Dec 2026 11:53:08 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoK9-00000002NOE-31Eu
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 11:53:07 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1384152f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 03:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796471583; x=1797076383; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z10iLhMdOiNnR4C5ARy3tEjNAAaQWCxQu9UkRBzYL5A=;
        b=diYzBsUYAheU1OCeQGVjP7kY1jd0A2QsKtMdhPigdyTKvcTVkmL8KAQJ8ooBs5B6I3
         N7ribYshVRXNp7zkcPoC3XRFLsgvBzP66u/qpxFZ2L8inNa6tgdMlKIcYSLe6I6Ecnns
         JgZijS32sIfoJLa6ZKmEKEMqSEfDN0D1DTMFy9jW8eacykGP6rx2pYCucEcqKyA4l1nT
         GJmfcDzL5g9TpgTYKKlu4GEsonyXx4qARnpVt1Q894KuuU1WKG7cnjdjjGwdjiRgE+PQ
         XhAWTB+REcNN1dD/kz06EtEOe+5C2/YO5Ox5LxHlZrOairBchfN8pVzmke30xsI/ZV5Z
         ywkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796471583; x=1797076383;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z10iLhMdOiNnR4C5ARy3tEjNAAaQWCxQu9UkRBzYL5A=;
        b=WAGJM+ct68HR2PgaS5joLLOsq3jljer2koV+tKWVJMVHbmdoWrdIXH6tbBZ4jEHn1P
         t8uAc3C/oLouPEU30z6QmCVHLiXWp/3Ihv0yViWDapIC+QD6wBLgTgcsQ3NwxdrZmg3t
         YzTUQkA4cbu8B8TYTUQe/3MH7YaekAvHSC9/awKNT2E3vdodl+nhw9ZTMbHUr5W8kzKN
         3LUpnEv7PiZ2HFBNXqPE8JD+gsptEYwVrymemsfTD07R3LtW0LhZaI5l26aLvPcu88fM
         M1cl9dW1R1bVW2zANpXc1nyIvI/h9bsR/1XDx93JpkrZuXMl880x9vsQpRVf1FguDWfH
         sK+Q==
X-Forwarded-Encrypted: i=1; AL+hErEj+6EP/TPxkYr+7ZmtiMH3ESZurmtmkOyFEi/m4F4ZKfHIk5bFmdt3sAX8azf8nXlzlgrQFCW/eV+OfHvudLke@lists.infradead.org
X-Gm-Message-State: AB4q+uGQ4UJWdsl6OGWW3LM43T+umfYc5CSRPJmrl6xYnuGSm2DfeLCg
	RSmhM/1Uzxb6MueG8bOGHs77v4y/Df6RAV7LalrZNKKdxyGUwZvdBypA
X-Gm-Gg: AZFdTZeQyAiO4IaOjxYoAyTAcZMR5o7+0vW2Ps6vplv4UGnfVcmGg6qiFgaB+gBkH7q
	654aSzEimP47BT7SBo/Yb183hS6VmHo3IjbukuejmVVyAv0t+JSiK1XeiWhyOmfxlW9mILdrUBa
	ISAscnXNitcOFkincrPBrF6C5RBZxofb8tkHj9Sl3Q1bIi7jbmzGtw3FJqUq14QDnwWE/OKtCRn
	RoCU6Sc5HM9rsVx7Ffs7HfwW4ny1R1D3W/Dho78yQCfBQmsndnUE4K7YD4QSx07K50TS2h36yIi
	nup3yKzSfuPGvcJ9ce1aAiGeZdz43RyFxW1NayYDwUE2Ufhjxw5Cy0+kltyTwoH17e/w4hUf6mT
	p/n59wjLAfK88hCxS6RlIoRIRe8W6h4UnagksPMiHt4LOKDUrQur6+LBaPf0dT1RZSnyRbjk13F
	GkmzNOI3QPgSuAQWhGX5HsfXDc2K1Hw6RwGeyf85H3Gh58n6eN/UegsWXi5Cew7M0fJoB0ocBQA
	UQVVcZFyGlLsaF9akgT0cXrxFOtem7P90W4KNZrWoSnMJ5mw/P4SR9+KdZSSpFR3jsthmA5sfrS
	6STN2wFxmCyOPFzcTzAAl/cj2VGEliXONmh2HJM3c8CImJhoUUdaqfqwsUcfiEkD
X-Received: by 2002:a05:6000:25c3:b0:48e:7508:bc20 with SMTP id ffacd0b85a97d-4d1e291c3b1mr10926262f8f.2.1796471583113;
        Sat, 05 Dec 2026 03:53:03 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm10496566f8f.28.2026.12.05.03.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:53:02 -0800 (PST)
Date: Sat, 5 Dec 2026 11:53:01 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, Jonathan Cameron
 <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Nicolas Ferre <nicolas.ferre@microchip.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Maxime Ripard <mripard@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, u.kleine-koenig@baylibre.com,
 linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v6 7/8] iio: adc: at91_adc: use HZ_PER_KHZ instead of
 raw 1000
Message-ID: <20261205115301.02c2a170@pumpkin>
In-Reply-To: <axLTiX7d6VUKpopD@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
	<20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
	<20261204143302.3aa7b7ed@pumpkin>
	<axLTiX7d6VUKpopD@ashevche-desk.local>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_035306_060406_85CB6BAD 
X-CRM114-Status: GOOD (  15.45  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 16:51:53 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Fri, Dec 04, 2026 at 02:33:02PM +0000, David Laight wrote:
> > On Thu, 03 Dec 2026 19:30:11 +0200
> > Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:  
> 
> ...
> 
> > >	adc_clk = clk_get_rate(st->adc_clk);
> > > -	adc_clk_khz = adc_clk / 1000;
> > > +	adc_clk_khz = adc_clk / HZ_PER_KHZ;  
> > 
> > That doesn't seem to be the correct name for the division.
> > HZ_PER_KHZ is (named) for converting between Hz and kHz,
> > but you are converting between MHz and kHz so it is worse than
> > the literal 1000.  
> 
> Can you elaborate? adc_clk is in Hz, and dividing by 1000 (HZ_PER_KHZ)
> we convert the Hz to kHz.
> 

My brain hurts :-(
I do just prefer the constants...

David


