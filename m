Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45546606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x/ya+ehV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Ize4o41B;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wBr/lsv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QO5BhAyLqCb0hYwS9qMtCDAdtmfmi/RgGKo3vII6cak=; b=x/ya+ehVq6Xzc3
	Q4HJM+XUC5CAtgV3lBoLQ+80y9/MRL1vqGBTZvXVMb+QKEaZnyDPlrBFXtaG+/0kauuuwmrNdnGD5
	sYS5GLDwhyvE3oWjxTTIAZwSCFm+UU4H276VHaxCL6XeDZUPngJON3MyRk2fjVoHo7sFlVQG3vBSO
	szgHhxk+dur9j3BJRBZdT90132DASbGSwa5EcOSll+Bj5qHfd78E6KJQSw4/+93JBCvrCtD9f7m5u
	O/6bdlotVnrwr6Nht2dLy2bh7qQEIcbnrIxZWQMAg+PzV/kO5o/jTiwsKDsKJoxF/HawI6X3Dd7IY
	LMv+X+FSWGyQWcWQF1CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZULj-00000000d1y-2K6B;
	Fri, 04 Dec 2026 14:33:24 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZULU-00000000cxy-2UUG
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 14:33:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=QO5BhAyLqCb0hYwS9qMtCDAdtmfmi/RgGKo3vII6cak=; b=Ize4o41Bfd9voVLqPmdvglU3v1
	UzrvjpbUNZLqZe/sjcOo8tAoKhgOLPpP8snzJ3IBruHF8j487e3MMchM/EL0k9riM0WlzzQ3UVm8o
	7ZAV+3ZtzfIiHhbN9jWIXrApSmI6PQWb6THxm8Gx+N++8RjcQVmJDSZINjBgq2bk6l0BUcqQE7dkD
	2LdLxnZmaFZfnWDq7vI7OQHCdk0KajSPQxCQOLP+mi8DmiOinOfCQXk6cQ+rqA2OVfqrKyOpo5TsR
	3D00QO+4EIKO5T4ihz60Jnw+mjfyjefGH456ipn6g5q+RMG5YubsMghwsd3qSjIu0vbjLpw9xphOi
	7NHxqfUw==;
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZULR-0000000EUk1-40A0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:33:07 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-498f5fa5103so669219f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 06:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394784; x=1796999584; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QO5BhAyLqCb0hYwS9qMtCDAdtmfmi/RgGKo3vII6cak=;
        b=0wBr/lsvswXNJYZznNqRW8B2pMWcp/rzpejZEy+58uMt5qEoJ9LvV4yzXzE6U5j5D0
         TTJRO2Tr4uelM3kgMWcz2ds2OcC4qmmRcREsOq/jKEL5EKkY6j+BBERmPg788lqZE0Rl
         0fxTkUiDuo8xbf77dMO+uduUSTfqV/JGCGT5XSI7uS4sfVmWRisHpg8s/6FoARy1zhBG
         TeY87yziFRzHOE5MAbYBGkYost6eZED8CIouzNLmIL5rf+YboKx0sFxZlPY6H1p0JKKf
         oIDUAxuFsABscgH49Mhqv81zUq2JeHND1XAzy60G9tcVe4bXeJ6cDsiDB2XbrcrgvPuC
         nNjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394784; x=1796999584;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QO5BhAyLqCb0hYwS9qMtCDAdtmfmi/RgGKo3vII6cak=;
        b=ybVpSRZQuiukwe86Rzm1VZsFNX5Vyr5dDS7RT1zsITuysjptWyOafjWelDrEv04lqA
         Xd7SAJvvyYqxomfKWv7sMAPCTJuAdwQExj5NQndsQ89NaLBuUFUJk/LzfYX9j1Dz6fn5
         hj13dMENNupNJLQMTWeJ0MY+1XHxBm3CvUZBRH0GYdMWc0fiGzNgRXJ3BY+Or2fh1KT9
         vyHBi1PI2TOu2miWtUr0+q9zUFqIF+Pf4LJuK9mE0zDb9GDYb7P1ykxLN+6RGIUA1hzv
         JAjxMyHng2kL181S3I02ObeWGx3H3QGDuXnIc95Xrl+Flb3ilfn4sBP+VFxvH72Uc2dO
         5JHw==
X-Forwarded-Encrypted: i=1; AL+hErH02o0kalPoW20HqR8YLC3/x+wHen+q+zk5duxNmePl5RgeRzo+UlsKNTbcl5WT1Egh8d255/I+MzpHfgw4Kc/Y@lists.infradead.org
X-Gm-Message-State: AB4q+uE7velFUrxrNTE3IxBoliL8+qgICBPGUYgw6D2e4ubwljm+xd9i
	syj1riuAn6qa9PBiO+crZv34hnzrFErb8TZ+E1Okc9IafAn27P9P3Wo6
X-Gm-Gg: AZFdTZdTXiMYKLYwlIgyDFOkogjwiToL0obSW9CHbTnsIkgy76whSk3U9finLpJNQgu
	ysglSt6o1N4i+CDCm1nXN8qMfzTY7zaMyjAebQJJ1CVT9P6ue3nJDmsgKPxryBTzGL8K24FPI4z
	qowFCnEMaDKm61IHuZkMrp6Lfy7+0eRwdws3plx0I1oCRxZ+w56peEFJRYGnuFz0OPBHVIiiVjJ
	bNHosM/wwuywNaE+NUwt/k2/J36Qa30Ede8fAfHq2PtVfES0GDYibOeaRaq014XX6lIiTUdmSxI
	N7wXDEorw8p+hKX1EX9kMiTkQ+Bb0jU5omJmUlsg57OKDLB1O77XtRuWpoBFWf1wlwcGWSgbz6y
	W/ARYdO07unwwRQPcOX/w5AN+nPEpIDcGs9eSFOiQopn87D7dozD7rxViIz5PTAtI6X/yba4eES
	uWNtA8t+pPlm/xV7OtHaZ8fYebg+Ni+NMkqzaEiP0rE0Wj9rQZrxZlokN4AfHgB9gMoLXULvlKq
	JYtVWFSMQkSyNqsWX76iHqVDIkWR5kqlMWdJ3IxPD5Y0V9Yz5K1bastCI6YhfR4NBwt6Uq5UWDH
	DkbeJzK3pHAOiSNJiOd/d8hHqKBOJ80N/YtNoUQvfH3K7RPGXD0HdiZVyQIm6iw/GYrAK1UQD2Z
	/DBvCbsybIQ==
X-Received: by 2002:a05:6000:2612:b0:4ab:c3f8:9f65 with SMTP id ffacd0b85a97d-4d1e86121d4mr4616202f8f.26.1796394783847;
        Fri, 04 Dec 2026 06:33:03 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm5972068f8f.41.2026.12.04.06.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:33:03 -0800 (PST)
Date: Fri, 4 Dec 2026 14:33:02 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea
 <claudiu.beznea@tuxon.dev>, Maxime Ripard <mripard@kernel.org>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, u.kleine-koenig@baylibre.com,
 linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v6 7/8] iio: adc: at91_adc: use HZ_PER_KHZ instead of
 raw 1000
Message-ID: <20261204143302.3aa7b7ed@pumpkin>
In-Reply-To: <20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
	<20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_143306_047864_8512625F 
X-CRM114-Status: GOOD (  20.20  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 19:30:11 +0200
Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

> Convert adc_clk to kHz with HZ_PER_KHZ instead of the open-coded
> divisor in at91_adc_probe().
> 
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
> ---
>  drivers/iio/adc/at91_adc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
> index ca998dc91af4..ed3431b17ad8 100644
> --- a/drivers/iio/adc/at91_adc.c
> +++ b/drivers/iio/adc/at91_adc.c
> @@ -20,6 +20,7 @@
>  #include <linux/property.h>
>  #include <linux/sched.h>
>  #include <linux/slab.h>
> +#include <linux/units.h>
>  #include <linux/wait.h>
>  
>  #include <linux/iio/iio.h>
> @@ -1113,7 +1114,7 @@ static int at91_adc_probe(struct platform_device *pdev)
>  	 */
>  	mstrclk = clk_get_rate(st->clk);
>  	adc_clk = clk_get_rate(st->adc_clk);
> -	adc_clk_khz = adc_clk / 1000;
> +	adc_clk_khz = adc_clk / HZ_PER_KHZ;

That doesn't seem to be the correct name for the division.
HZ_PER_KHZ is (named) for converting between Hz and kHz,
but you are converting between MHz and kHz so it is worse than
the literal 1000.

It is also entirely pointless churn.

David

>  
>  	dev_dbg(dev, "Master clock is set as: %d Hz, adc_clk should set as: %d Hz\n",
>  		mstrclk, adc_clk);
> 


