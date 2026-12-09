Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E0F606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bTeJ11tx;
	dkim=pass (2048-bit key) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=igu61GQl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+jaU65r1GqCUded19RwbUjhlJEoceJP8ozSjrGnZZ9M=; b=bTeJ11txRiE5IFEWU765c77hCO
	cnq/aoAMJp5Pghc+RIn1kemRPGean2L8YabdPr+7OiGp4a2KP9mpoKTvXtVzOLoWRKqZIvH48OtiI
	+3NmDrLBsRBtlPt1oHJpWuj9bDvV+9oWnW0HrFqo7xXfdLryqzmXLyeWg/RiOm/4dTSdtEsqtPCYM
	1OyCPQUdJXpOmZ9ige6Am0VxszkwI7gtpXMmh4ZzOJwm7tWPM7YzmOgY1VqrsWzeZJwr6WPQ8y7LG
	WmEDRDcFbLwB7uCDL+82ecDKLsvJPYK1MDBy5o7kO2eWOuTMlNQcVdXX43rmMa9ew0LYo8qfbmKN+
	osFzb6Kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHDJ-0000000C3dV-484m;
	Wed, 09 Dec 2026 12:56:05 +0000
Received: from mail-oa1-x36.google.com ([2001:4860:4864:20::36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHDH-0000000C3d7-1Q7N
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:56:04 +0000
Received: by mail-oa1-x36.google.com with SMTP id 586e51a60fabf-4d37b7b345cso587224fac.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796820962; x=1797425762; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+jaU65r1GqCUded19RwbUjhlJEoceJP8ozSjrGnZZ9M=;
        b=igu61GQlpcAMwh7dw5HwMyXadaG+zlmna3697trkWzktBjVvzF69DEWZP3cFqjqR8e
         EPcPxk89V/IXj8GSm3KhFtCx+7Po3vZQRD/FSkh/fASszlJr39VfD1Od94yyl/AWg5Ax
         Zcf3l4v1nV5+ZbXxH4rRKQZE88/A2YmH6eftldcdVVFezeQY6AD/hTe3DzFDbPe1/urw
         zggK0BE/Ii1SrZ0j1D1QCkfTke0/wDvSDnlIPG41D18U/1vSsPSL6eL6ELNkandtZ4J4
         jori1i7Urxghij+WFjYhYu4433WfTzNx4iYe/L2K32OqIgBy8zO5TvOQbK1xmsQbEGE/
         CcLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820962; x=1797425762;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+jaU65r1GqCUded19RwbUjhlJEoceJP8ozSjrGnZZ9M=;
        b=0jE2s0Lh8Whmed4Lmuno06gEg5Mp913oV2aD91yCEV4tc876Hx3wdLKajOICO2LekI
         3bMVJ05DGdZVQp+NQPwARpHG4NQRJh+i8ni6QUhTVdiGjlJb6dHX25bhu0Dndqt02JBM
         nqLnu9cnji7VL5GOI2vSJWNcNZvuOYEb9+GEnfotE9ekMVrHiWo0KiPh8eqRD+bvtbDv
         jqRdK+1xUupYPXiU8Rd1MszqCjYylsNj/okyfJ/e2eR1omoxqK65s+a/tG0ufAgidhkf
         zQQpCEP3lqU3YIAmw9TfeVfQvkd2aAyT3Pd8y03DwU1D/EE/szaSiQwtB0a2/vgf9uE6
         b/9g==
X-Forwarded-Encrypted: i=1; AL+hErHHLbTkfqYi3n2FAPrfb0Z7qDJwBBotXd8Y8Hqx+6Tasl+UW87h3aCe3Y5WURQYxVmVc2KLMRFU35W/K3RHcgJs@lists.infradead.org
X-Gm-Message-State: AB4q+uFc5wwA6xOGLBMZGr2M7fJCK2XkgcHU1wYJm0XRcTESX1m/g0Gf
	6D6eNjPOf8Zu/n7O0nDBmRSWqZY5fJRwGU6IWZw/WqYGM7AOGTDA3Q4ZIkc9sm5hLQw=
X-Gm-Gg: AZFdTZe1gPmeArXyjCf8nHVtPTwHQzo9gKmBZEjzMsZlJpKFcJ9nlVXBaYAu+k48X5/
	BhpeGwUWxdnPGY252cvh/3Uobl4JOb6BGHjocKdyd0pbdL2t7nIz0qUfTLRUiY27GDRLfrdPTp/
	4n0tLH1sh2a5Okm6BFea/2rkoOC412rM2sUuNwI1r+tC4ENCy0GbPhD2K2JgDd0u8Xny+xd+zF6
	hgWFqTWMIoTsxEnsJJyx8PRWKx9I25RNcFxQ68guVeJH5JNWab/P1m2m9xrOv81J09peyg4HG7W
	JOfULXPE9DFo/M5BQ27hEgTopFjO3XrDPeMBoP/SPHfjvBFKbEr5N6sJjZuHI5JCumrzoZBIlH3
	ygiMlhxYZWBjXJDdTVskv1+LioGzI7aAHhLbcnqwi+Gu8O5R3O89ky9bWILwGthnd1qcgznGAYz
	G7UhrmeqXFoaaCfWR5QeW9Bo78kY8dJG253HHZrSr7h5S90SfYM6fY9UMEyQdrwclh4efrx8RIZ
	sv8nbE7Gl9RB+d4wo1N8yzltiYOMn9isfrX/dzCKV/d5uBy4M25D7H26eQ+D/Ae97woMdddeTS+
	a+p/m6Mr55WWAIm5s7r1dmWiyFkIPRWUEF+GZIRkWbOIzs6mJc+cAP10IXKsXDXiljEEK30fT8M
	fKk+A5Hq+F6D55A4lHIbtCTNXRnqPPmFtREnXySXRY4UDUW1z
X-Received: by 2002:a05:6870:e85:b0:4e3:a4e9:be85 with SMTP id 586e51a60fabf-4f514197ab7mr1596054fac.38.1796820961782;
        Wed, 09 Dec 2026 04:56:01 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:57d3:3838:9e09:fdde])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1e1214esm1892040fac.15.2026.12.09.04.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:00 -0800 (PST)
Date: Wed, 9 Dec 2026 06:55:55 -0600
From: Corey Minyard <corey@minyard.net>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on
 probe and remove
Message-ID: <axlP2-sQbThun6WQ@mail.minyard.net>
References: <cover.1796754196.git.william@wkennington.com>
 <211cdf480838c074d8a885d14988e6e3e5523a8a.1796754196.git.william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <211cdf480838c074d8a885d14988e6e3e5523a8a.1796754196.git.william@wkennington.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_045603_414102_0A5A2080 
X-CRM114-Status: GOOD (  21.21  )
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
Reply-To: corey@minyard.net
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 06:24:03PM +0000, William A. Kennington III wrote:
> npcm7xx_kcs_probe() currently requests the shared IRQ before masking
> core IBF/OBE interrupts, leaves the channel enabled if
> kcs_bmc_add_device() fails, and defers shared IRQ release to devres
> after npcm7xx_kcs_remove() returns. In addition, both probe and remove
> only clear IBFIE/OBEIE in KCSnCTL and IRQE/HIRQE in KCSnIE, leaving host
> SMI/SCI enables, HSTA, direct interrupt control latches in KCSnIC,
> KCSnST state flags, and any buffered byte in KCSnDI behind from the
> bootloader or prior binding.
> 
> Add npcm7xx_kcs_hw_quiesce() to mask IBFIE/OBEIE while preserving
> SCIPOL, clear SMIE/SCIE/IRQE before zeroing KCSnIE (per the NPCM
> programming notes for HSMIE/HSCIE), write KCS_IC_SMIPOL directly to
> KCSnIC without RMW because reading SCIB/SMIB/IRQB returns live signal
> levels, place KCSnST into ERROR_STATE with SMS_ATN cleared, and drain a
> pending input byte from KCSnDI when IBF is set. Call it before
> requesting the shared IRQ on probe, and after kcs_bmc_add_device()
> failure or kcs_bmc_remove_device() (before devm_free_irq()) on teardown.
> 
> Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  drivers/char/ipmi/kcs_bmc_npcm7xx.c | 72 +++++++++++++++++++++++++----
>  1 file changed, 62 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
> index 7f8c8b09f..23f83832e 100644
> --- a/drivers/char/ipmi/kcs_bmc_npcm7xx.c
> +++ b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
> @@ -199,16 +249,19 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
>  
>  	platform_set_drvdata(pdev, priv);
>  
> +	npcm7xx_kcs_hw_quiesce(priv);
> +
>  	rc = npcm7xx_kcs_config_irq(kcs_bmc, pdev);
>  	if (rc)
>  		return rc;
>  
> -	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
> -	npcm7xx_kcs_enable_channel(kcs_bmc, true);
> +	npcm7xx_kcs_enable_channel(kcs_bmc);
>  
>  	rc = kcs_bmc_add_device(kcs_bmc);
>  	if (rc) {
>  		dev_warn(&pdev->dev, "Failed to register channel %d: %d\n", kcs_bmc->channel, rc);
> +		npcm7xx_kcs_hw_quiesce(priv);
> +		devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);

devm allocated resources are automatically freed if probe fails or on
remove.  So this isn't strictly necessary.

-corey

>  		return rc;
>  	}
>  
> @@ -225,9 +278,8 @@ static void npcm7xx_kcs_remove(struct platform_device *pdev)
>  	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
>  
>  	kcs_bmc_remove_device(kcs_bmc);
> -
> -	npcm7xx_kcs_enable_channel(kcs_bmc, false);
> -	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
> +	npcm7xx_kcs_hw_quiesce(priv);
> +	devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
>  }
>  
>  static const struct of_device_id npcm_kcs_bmc_match[] = {
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

