Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E48606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 23:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BgdDz/2O;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIYmP/ME
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZbFc2/0q/kWSynYNDLu3W6SFZ5lxUi0ya4gjj/BKvPA=; b=BgdDz/2ORcEvfquzK452IuI5N7
	e2G2+OamWaIi1tlWdneY0n6/SkfYBpY6jP5rGIOEcyMDw4rQ8zxDU2WDADbzWbSAP9nfT1u0jg4pL
	zN4JoDqxVfR46Aiqj1hBjs8+cRhQeZ+Ztj5nYd7Ux/AWxuFyhI9Al8Vyxvxdm8QJlHBxYaXS0qtNN
	C046DDVzrR48W0LBNCV/MlqigghKgHS0azkGeAEpuwqqksXsx/vjnt96SRn3Poy57MNrbNj5LEVqb
	aktAosm6bT10Ii/bbWXU4YlrvSyLX/Yq9rHMQYNDwo9Y6oMAAavoFfB7yc7WLOc17qgAAt48wu4Hn
	YX/cs/1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsH2-0000000Flnb-1YhP;
	Thu, 24 Dec 2026 23:31:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsH1-0000000FlnV-2s6S
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 23:31:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 27DD442222;
	Thu, 24 Dec 2026 23:31:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6630E1F000DA;
	Thu, 24 Dec 2026 23:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155063;
	bh=ZbFc2/0q/kWSynYNDLu3W6SFZ5lxUi0ya4gjj/BKvPA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HIYmP/ME8K/M4+5d/1LBMOtiC1uLu8dQ4noa/CbRQgHXmlN0pH7Fz8i0hsU0gDC99
	 CStBXtja34ig+YINYk/SaNCKw6EMN1yhQD8YiMPS5S9Q4cFKOlLsDH97ULyACBQQzE
	 dfxH0Pnpw+Y7CqMrI9m5JbycYT+RWxtYvVsNwvYwVFmPSS4G2vphpX9ogOZJNV828c
	 ukkRUE6oBTXMoLT4mHccuH7BmbjTw/CuCQdfYSPw9Cl1BiVd0A9upqZISrdUPdDpS3
	 SonXBPuQXYara1QLqaC34BCvsAmws6/4Wif+Ho5Iq5SQ8aL2TmNEw6bSH8boRXHfD4
	 rUUbzO42j7vQw==
Date: Fri, 25 Dec 2026 00:30:59 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Michal Simek <michal.simek@amd.com>, 
	Manikanta Guntupalli <manikanta.guntupalli@amd.com>, linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: cadence: fix clk disable/unprepare underflow
 warning on remove
Message-ID: <ay2qDhZIHgz_f3Pk@zenone.zhora.eu>
References: <20260918164500.2726242-1-congnt264@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260918164500.2726242-1-congnt264@gmail.com>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cong,

On Fri, Sep 18, 2026 at 11:45:00PM +0700, Cong Nguyen wrote:
> cdns_i2c_probe() enables id->clk via devm_clk_get_enabled(), which
> auto-disables/unprepares it on unbind. Runtime PM autosuspend
> separately enables/disables the same clock as the device idles and
> wakes. remove() never forces the device back active first -- if it's
> runtime-suspended at removal (routine after any idle period, not a
> rare race), the devm cleanup then disables an already-disabled clock,
> hitting the "already disabled"/"already unprepared" WARN().
> 
> i2c-imx.c has the identical shape and already gets this right:
> pm_runtime_get_sync() first, balanced with pm_runtime_put_noidle()
> before the final disable. Apply the same fix here.

I reworded the commit log a bit as the driver core already
resumes the device before removal. The issue can still occur,
for example, when the autosuspend delay is zero.

> Fixes: 3d36dd1161ca ("i2c: cadence: Simplify using devm_clk_get_enabled()")

I think this commit is a proper fix reference:

Fixes: db3fad841d9b ("i2c: cadence: Fix power management order of operations")

> Assisted-by: LLM

This tag is not required anymore.

> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---
>  drivers/i2c/busses/i2c-cadence.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
> index da8770182a18..d0919593456b 100644
> --- a/drivers/i2c/busses/i2c-cadence.c
> +++ b/drivers/i2c/busses/i2c-cadence.c
> @@ -1625,14 +1625,21 @@ static int cdns_i2c_probe(struct platform_device *pdev)
>  static void cdns_i2c_remove(struct platform_device *pdev)
>  {
>  	struct cdns_i2c *id = platform_get_drvdata(pdev);
> +	int ret;
> +
> +	ret = pm_runtime_get_sync(&pdev->dev);
> +	if (ret < 0)
> +		dev_err(&pdev->dev, "Failed to resume device (%pe)\n", ERR_PTR(ret));
>  
> -	pm_runtime_disable(&pdev->dev);
> -	pm_runtime_set_suspended(&pdev->dev);
>  	pm_runtime_dont_use_autosuspend(&pdev->dev);
>  
>  	i2c_del_adapter(&id->adap);
>  	clk_notifier_unregister(id->clk, &id->clk_rate_change_nb);
>  	reset_control_assert(id->reset);
> +
> +	pm_runtime_put_noidle(&pdev->dev);
> +	pm_runtime_disable(&pdev->dev);

The two above need to be swapped.

I applied in i2c/i2c your patch with the changes I suggested.

Thanks,
Andi

> +	pm_runtime_set_suspended(&pdev->dev);
>  }
>  
>  /**
> -- 
> 2.25.1
> 

