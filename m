Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A33606A688
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ptp94Hp9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpYFDQsP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u77XbIiUQjyyNtEhTINnOcoB+N2AxbUHEnFCtnbEF7o=; b=Ptp94Hp9JCZCPqMF1+pCjIH5Rv
	diZHIE4l+n5NJ8G1qJgMX7Y7A4XvRzHzOoyD7pLTn+AZHNHMX4WFt3uwvlQDsHTAwnOmJ0nfVm3MK
	/t/vegXI3DJwXAEmQJlzTNo1UctAXqWrRVNNDaKtaEuC/a/w+mpTbwNPCMObzjoiB7fHyvD4nMKVH
	aNv379bIyr+DvYvxOBtECMOinpmOenRjFj6ut0wGmDjPUdQAPVW2ALj7GnMbA7MxOgZKwebpi3jcv
	ro0Ty5aBH1j57pvpxavGTbiG89XK8oTr24bI8qKI2uWGhV88qOSWPmGl1/6tNNukxJheCGEtRlfuG
	EvWmJPdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLWy-0000000Cquz-10Tt;
	Wed, 09 Dec 2026 17:32:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLWx-0000000Cquj-2rcD;
	Wed, 09 Dec 2026 17:32:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C0B6D6119D;
	Wed,  9 Dec 2026 17:32:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAD551F00936;
	Wed,  9 Dec 2026 17:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837558;
	bh=u77XbIiUQjyyNtEhTINnOcoB+N2AxbUHEnFCtnbEF7o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DpYFDQsPe+aFtTljBfIjcFxHAGfzgO+7hjCzW45rxaoFkVwniYbLeEsBVyVbGqXOM
	 ZGS6whtp9z4/uVufmOP139H32CCvkERnyfHOyMA3cY+DWtx4b4HePG7eyY4sKrZZBv
	 +o/Rv2l3cRO/EAWVJbcbfVo7ylEo9OhhU7zAIw+eNb0umyMTqOTJNA7GZxUn+elrOn
	 9anHVaXx1lQpeiAvEtC+O5a+MzOfH0GlnAdGQPZs/GYNSfbKIAFjZ8pm7BHcTAHa8P
	 5WwgDAxiNYZkUknaH/0eIfhX+xbdIzdgs6gx+ho5llaaobqEgUalEvHETMJ3F1XehS
	 OF1dSu8YvaOSQ==
Date: Wed, 9 Dec 2026 17:32:33 +0000
From: Lee Jones <lee@kernel.org>
To: aiyengar1990@gmail.com
Cc: Mark Brown <broonie@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	driver-core@lists.linux.dev, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 2/2] mfd: syscon: Give each syscon its own lockdep
 class
Message-ID: <20261209173233.GW12361@kernel.org>
References: <20261128-syscon-lockdep-v3-0-2c786aa075bf@gmail.com>
 <20261128-syscon-lockdep-v3-2-2c786aa075bf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128-syscon-lockdep-v3-2-2c786aa075bf@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Arnd,

Any thoughts?

> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> All syscon regmaps share the lockdep class of the regmap_init_mmio() call
> site. On RK3588 the VO1 GRF calls clk_enable() under its regmap lock, while
> the CRU's GRF gates take the SYS GRF regmap lock under enable_lock. Lockdep
> reports a circular dependency and turns itself off.
> 
> Give each syscon its own class.
> 
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
>  drivers/mfd/syscon.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/mfd/syscon.c b/drivers/mfd/syscon.c
> index 21a7fcdd2737..e0d5558b3382 100644
> --- a/drivers/mfd/syscon.c
> +++ b/drivers/mfd/syscon.c
> @@ -13,6 +13,7 @@
>  #include <linux/err.h>
>  #include <linux/hwspinlock.h>
>  #include <linux/list.h>
> +#include <linux/lockdep.h>
>  #include <linux/mutex.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
> @@ -29,6 +30,7 @@ struct syscon {
>  	struct regmap *regmap;
>  	struct reset_control *reset;
>  	struct list_head list;
> +	struct lock_class_key lock_key;
>  };
>  
>  static const struct regmap_config syscon_regmap_config = {
> @@ -62,6 +64,9 @@ static struct syscon *of_syscon_register(struct device_node *np, bool check_res)
>  	if (!base)
>  		return ERR_PTR(-ENOMEM);
>  
> +	lockdep_register_key(&syscon->lock_key);
> +	syscon_config.lock_key = &syscon->lock_key;
> +
>  	/* Parse the device's DT node for an endianness specification */
>  	if (of_property_read_bool(np, "big-endian"))
>  		syscon_config.val_format_endian = REGMAP_ENDIAN_BIG;
> @@ -162,6 +167,7 @@ static struct syscon *of_syscon_register(struct device_node *np, bool check_res)
>  	regmap_exit(regmap);
>  err_regmap:
>  	iounmap(base);
> +	lockdep_unregister_key(&syscon->lock_key);
>  	return ERR_PTR(ret);
>  }
>  
> 
> -- 
> 2.55.0
> 
> 

-- 
Lee Jones

