Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FF6606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zxZP3ohl;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KIVN70oG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LSG9m7UqknGfnbjcl8XfP5wXFcLWQlRzpWMcPTwv6zc=; b=zxZP3ohlzjFsT6MmwQlHMbQL8l
	K2rsC2VKalkeNFa5UsbIdUGfs7RxRFsZeRFreJ2yqDA+/9EbdLeG3rsA4sUxpXjUejqoACmnuKOPh
	jnDDQ+5EYy6JEmOmCnZ1oY4+jQBub5+TiTxWN9mmhYmNcRP3wBHgg6VirOwlC7QYSTMwGdm0xm3Cw
	NItH0M8fKDXQMirGWaGexKdom2QyFAkqGkq3QXl6CcMJTXPtynll/RVrABPwgNHVppPvsWE/DE3bA
	XmPCIF+3t3qXJiqkMZS7YZ/RgWs97CzrWFPh51eEK0pnQSjF84zXJjqDXumNfWvLeRE/dsZViC57y
	iBt77PLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwyZ-00000003oCr-26d4;
	Mon, 30 Nov 2026 08:43:07 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwyG-00000003o7a-1nmN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:42:50 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-3866a784546so14404531eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796028167; x=1796632967; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LSG9m7UqknGfnbjcl8XfP5wXFcLWQlRzpWMcPTwv6zc=;
        b=KIVN70oGksbvWLxz43M9tLGh6Rn2LGEBtOCxeGwrG5brT683QAcKj+7LDh6p4jIxhC
         xOBCcsW9mtkfVzr3CVshnVr7I3M5Fd5K5gxM2rlhXI4soSL8kvJ7GFNJQzvj0iW6eESE
         XbFvB1NrdtvUFv8bMIA/8/+pslBKgczTKgDD6dpPF5bm9lsia6B5vqoXwBr4DAqoTILW
         eNBqxKdIX487MkvA8kZ33TtMwBBXfe6XZnsi41g03eAu3C5NF7mknBPzZcJL1ixoLsIY
         7N/csiz1Bv1YlKLKzWVqnmtvxSZPysENFg3c9OK5cinoM6BVHl0mpMkvcyhb127indeR
         BOnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028167; x=1796632967;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LSG9m7UqknGfnbjcl8XfP5wXFcLWQlRzpWMcPTwv6zc=;
        b=uw2UxAPuSut5oTJ+akFd9jC/Ec67dyP9Brbg9yCSYCPv4k4uSWWMmaKmhhvIUmM4EN
         1B0+iNI8GhsKtzyqUp/v77pcwJyy9Ea6CPS/bH6FhX8/J3XEJI6Ss0oo4n4v4ExaDQS8
         lmsMin3m6NBAxP8VkFrxAC9fBD3aK2MQRCc/bSDx30gUhFBUGbZPVwyJf6hIpvIypF0v
         tCvSUINZLuVkMOheF31ISw35OnGHJ+1BRfZ/w7H4kwuhZ+Vth6Dgabx0IjaYsImQvElt
         l6yc1qK07SwF+VoIMTEzffjiPSnPs35w6mK/Yh+BZgl8MtWsb6eyv2oCVL7Nf89+QeJE
         32uQ==
X-Forwarded-Encrypted: i=1; AL+hErHjUtVeiVaEbzBtHiEzCYsw8NX3qjH3Ctoz9SW31uC4fc+KkkQWeSIClGDaFnv/zK9nvpVe0bCglzygIMSqYs8/@lists.infradead.org
X-Gm-Message-State: APuU4Z+tkjcvMxLtgpYviiGm1WIbqkCykF+s+zU7XUe7fTZ6SAaaMJaq
	axDfuQ8JDDpWgCUoap6+Gy5y6x9pzA9RP9JBjx26RF/GtA4JmAglprWZ9Q5FutJFa0k=
X-Gm-Gg: AZFdTZetFvt/iPp8iHAfr+QETJfCZ3xMnbfiF1+IRlWvs6hxL7rmg+u97wH61HS+kiQ
	Soto+JoCEcK0fslmDT53YM9mvkMgSUe1F++2tOXUQopZNMV0VFGG59WBhTZLdvWTfRRy+G3uhsR
	5J3ke913SxIypF/AYTM81wOQEbe2e2rL8rojAysSEegPT7vVrMXDgwY2K17rGvcTtCynXOIPGBc
	6aZsOiGLO8rJ1WzJ4xQeerPl7z0pqHZCZJEtS/n+DmNK/DkZHEIT2lUrFvsYjfJSnW2Bv0HVaQX
	9c9467VlCwn4bS7fQ3OMacWUUDYggpJxFlvWP4iBju5zdlfdJ3hckCuSz3Vb8++hgMvb6AjZJRf
	i5bgxaWn1uekO4d24AWSeyspvgaDnTh5dC9MtApQ6IJn9dgifQS50gs7+uZnA/diiieGqIlYx8R
	K/D98je9JSKueIG8gtBuBjxg1BR7yP6S4BOsbFIGWkkvZuEmb/63h5VOL2yROamOP/XiwPdv0cP
	eoTBgH/mVyOXob3t524JzJt1ldwI+Xn/AnZK9jpfOEVrnyUBPkAGWtD3w0PVl3Iw2apr9g2V5F2
	dfsiQjeqN+H+m9vBpYuxO1PdBVPhLCaH0LWRmltbPBYo3gaPCNU=
X-Received: by 2002:a05:7300:dd02:b0:386:9957:750e with SMTP id 5a478bee46e88-386995777d2mr27871011eec.27.1796028166760;
        Mon, 30 Nov 2026 00:42:46 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm13600990eec.22.2026.11.30.00.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:42:45 -0800 (PST)
Date: Mon, 30 Nov 2026 14:12:43 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vireshk@kernel.org, linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev,
	linux-gpio@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH] pinctrl: spear: plgpio: Unregister the GPIO chip on
 removal
Message-ID: <aw03A1WWQLtpFwuz@vireshk-B250M-D3H>
References: <20261128110232.875407-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128110232.875407-1-202300460064@mail.sdu.edu.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_004248_477992_1B2DE8B4 
X-CRM114-Status: GOOD (  19.29  )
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

On 28-11-26, 19:02, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> Device removal frees the PLGPIO state while its embedded GPIO chip
> remains registered. Use managed registration so gpiolib drops the
> chip first.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 604bb7da7780 ("pinctrl: SPEAr: Add plgpio driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/pinctrl/spear/pinctrl-plgpio.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/pinctrl/spear/pinctrl-plgpio.c b/drivers/pinctrl/spear/pinctrl-plgpio.c
> index b5fc76e114be..b17df26c82b1 100644
> --- a/drivers/pinctrl/spear/pinctrl-plgpio.c
> +++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
> @@ -612,7 +612,7 @@ static int plgpio_probe(struct platform_device *pdev)
>  		dev_info(&pdev->dev, "PLGPIO registering without IRQs\n");
>  	}
>  
> -	ret = gpiochip_add_data(&plgpio->chip, plgpio);
> +	ret = devm_gpiochip_add_data(&pdev->dev, &plgpio->chip, plgpio);
>  	if (ret) {
>  		dev_err(&pdev->dev, "unable to add gpio chip\n");
>  		goto unprepare_clk;

This driver doesn't have a remove path at all and can't be built as a module and
so didn't use the devm_ variant.

-- 
viresh

