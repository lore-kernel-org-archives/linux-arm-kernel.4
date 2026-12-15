Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0D0606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 21:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uZ3rfIvf;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Hkwx21Hw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RHeBqnKUNtrj/8aJHGEMCc9jQBJuBpucJ/2dqxyMvlU=; b=uZ3rfIvfDSzmizgV3RnY2OaH6o
	oARmTOQ7Ql5qqkR/3FzGcmOr7bWw/aH1TERID7NiJO0LpoQRzTkUOGkjgWqt4T6diLcKx4p7I9h9o
	011m91PEqMcuA/jyQIPNMCuOEkP/oVPxeRWY/eLLKLA7F6X2xWH6X52OFIN/EsCPT8gcYJz4lp3ZE
	5cm9ZrXmwPzfks2jdwplO2sXa4DXR+Pr94Yr91333uWn6eMOPcM8TjMNvAdss3JOMyibwl5aqCBCz
	1R1QROtllfcyJQtnFAKOVJ8KuJjdQ2srQ71DIMJFGsHoA+Lp7w6dqpgJenUELinPxFLTGfn1GV/41
	zZpY4YsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xda38-0000000BeDt-1y9W;
	Tue, 15 Dec 2026 21:27:06 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xda31-0000000Be8m-46T3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 21:27:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=RHeB
	qnKUNtrj/8aJHGEMCc9jQBJuBpucJ/2dqxyMvlU=; b=Hkwx21HwmB9L851K/vf7
	KyVKefXh+eYtKODw95fcNU45sofN+E/yW+e7OIRdFNp0U6r59nxQe4oOTwhXVWfj
	cRgvIv+d6kFIyHehhlDb10L2gjiFZSzMFd5kVCi6qADAbQ9lHXJO83Q0vk3xZVQv
	ONd9AxM178XRnFwEYdicGAlMfzJP58+Hp0BL3yLrG9638HTX0kcc5MXNndJtr3CN
	U299J0wai0+dvJCf8HB3+U8/jOjApAYjwYL9g4NP4EfiaTsnUdd7nMohNFUrQdX5
	1zTdw+cldZ2PPsbQ4zf40+GRcBKpeaff++Kc6KlYEGNTUTXW7ECLwiLYLSQrjEU9
	7Q==
Received: (qmail 776847 invoked from network); 15 Dec 2026 22:26:54 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 22:26:54 +0100
X-UD-Smtp-Session: l3s3148p1@gxQ80bJihrgujnuH
Date: Tue, 15 Dec 2026 22:26:54 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 1/8] i2c: core: add callback to change bus frequency
Message-ID: <ayGwnoIZA94appxy@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-1-778a12cfe93b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261015-i2c-mux-v13-1-778a12cfe93b@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_132700_927270_FF520C7F 
X-CRM114-Status: GOOD (  18.14  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> +struct i2c_bus_ops {
> +	int (*set_clk_freq)(struct i2c_adapter *adap, u32 clock_Hz);
> +};

I was wondering about the seperate struct but thanks to your excellent
cover-letter, I understand now. We can keep it. Maybe it can be
reafctored away in the future, but for now it is okay.

>  /**
>   * struct i2c_bus_recovery_info - I2C bus recovery information
>   * @recover_bus: Recover routine. Either pass driver's recover_bus() routine, or
> @@ -744,6 +753,7 @@ struct i2c_adapter_quirks {
>  /*
>   * i2c_adapter is the structure used to identify a physical i2c bus along
>   * with the access algorithms necessary to access it.
> + *

Unrelated and unneeded change?

>   */
>  struct i2c_adapter {
>  	struct module *owner;
> @@ -760,6 +770,7 @@ struct i2c_adapter {
>  #ifdef CONFIG_I2C_DYNAMIC_TIMEOUT
>  	int user_timeout;		/* I2C_TIMEOUT ioctl value in jiffies */
>  #endif
> +	u32 clock_Hz;			/* bus clock speed */

If the comment needs to explain the variable, then the variable name can
probably be improved. I think this is the case here. 'clock' can mean a
lot of things, what about 'bus_speed_hz'? I know that DT uses
'clock-frequency' but I was never happy with that name. It sadly was
already defined back then. I also understand that this rename will be
quite intrusive to your patches because some local variables later are
also named "clock". But I think it will make maintenance in the future
easier.

>  	int retries;
>  	struct device dev;		/* the adapter device */
>  	unsigned long locked_flags;	/* owned by the I2C core */
> @@ -774,6 +785,7 @@ struct i2c_adapter {
>  	struct list_head userspace_clients;
>  
>  	struct i2c_bus_recovery_info *bus_recovery_info;
> +	const struct i2c_bus_ops *bus_ops;
>  	const struct i2c_adapter_quirks *quirks;
>  
>  	struct irq_domain *host_notify_domain;
> 
> -- 
> 2.55.0
> 

