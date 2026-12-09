Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10CD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CBbfj2vU;
	dkim=pass (2048-bit key) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=TrE8lFfO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7DqVj5otsZISfRTbhvi1R7W3tgjCmMfXVFpyPbo+oyo=; b=CBbfj2vUECMAejNvHBPdq1W6hW
	ziHDrSbckWqOWCJOVv+Mlq48kirgjpskcwp2sE7kUDyl1n3loOpQha5BgWIevWO2zY7EiVkfBAchB
	QXRW6JcrGGS0Dzu9b9gVX2YLbRKtjcJiQZtl84V1MX67kpEw2f8gHOLt8w7rcYFEJLnhW+HqbUHzq
	VNFLcoGLMFE2t9ZbIyd08C9/6NsRTTlQn+EZGe4loJTuhPWjm0Xb0aUkz5wlnfIjiV3z8wyRjGQZG
	ATcw4mhQUE6tvjpCeUjJML8vbidZ7tm6xzRS9yOH22zc/VJZIUWojhoWGxpypMK22ExfJ1L81UnYK
	RelLbSsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHOT-0000000C5Lc-1VHh;
	Wed, 09 Dec 2026 13:07:37 +0000
Received: from mail-oi1-x236.google.com ([2607:f8b0:4864:20::236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHOQ-0000000C5L4-2Ey0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:07:36 +0000
Received: by mail-oi1-x236.google.com with SMTP id 5614622812f47-4a451915d8aso583566b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 05:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796821653; x=1797426453; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7DqVj5otsZISfRTbhvi1R7W3tgjCmMfXVFpyPbo+oyo=;
        b=TrE8lFfOSU/XICHgOv5CqD454kCvOJPh9NBtH97ot7b+8WXzbjxAo2lRyE8/0NbxuQ
         RX/ysFbT9YFmUBUgvDc9+/84tfifwE6bw3KSFmjSNqi+ZVYSqSE96XIPduItDQ1FisLi
         STJ8CwfnlfLPtVm+ZYLlr7LAyyi/U8ZRSrfBZUClmaJvtIfVp1eimzXdTRfsSeB50RxT
         SvqX9Vc3hCSbc5UkvByKWpwBIe461rBklxG9sAeAQX13KQCrehJpsUPRPtkfmTj/uAJF
         fBeFnc/lrYK55kfxLMkAyVNGtLuqoHyRlzg12atEy5Y0wcDo6tZh0dMyplshMyOBmTQH
         5IRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821653; x=1797426453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7DqVj5otsZISfRTbhvi1R7W3tgjCmMfXVFpyPbo+oyo=;
        b=v5zrK0OZ80pCITbE5sjmhxXKUN0d/SNs2orszI6C0onN5ECKSrmJa/K4xP+fFdEa8K
         Pln+PvA4osSjvRk4GED6wJaSJQjxViMIkCovxz7TtPEtUDTkJgL9hbK8DV4n2wO3O3DO
         rbUDCkKPFef1K6QQ8Zv83SZsULK03B6Pz6u/TV5s7rVc3i6gu0is8mqEYtFye2fijPip
         UKbecAh2e/24GRnUYI0kNXJNWKqTOH7VGsY2HaSHoZ9/cvZ2N93jUIbJXyDWEiA/bXO9
         Ks+ThLTd+i/NdBDQNmCjNszzN1kTn1WlLK5cJvr/sgZshRscpPhdJi2GOzQLS8a+nvI4
         +laQ==
X-Forwarded-Encrypted: i=1; AL+hErHn4Rp8sYOWFnYUkzrQVhu+RtqiFcfaIj4CnImquNIy/Fe+EO1pq3kYK4wOTeT7c2fv7vZTxeWimDiIOdYguvmY@lists.infradead.org
X-Gm-Message-State: APuU4Z9pGsgwOTjhckj1yDTHsv2iNsj98YamL9/l8fqGqUz+xr5w/rzz
	uUt+aPD5zO+VzFJPDAeoLjFjCjMzuF2P4FKhaS6vZIvlgalKJxk0PrPaWzcWgXxCdGk=
X-Gm-Gg: AZFdTZdoBrd0nV3y5D6PNSBTzmy1NAo/roChystnWPUVYpZqtpfmgEY0oNdkw+wHaFS
	4BdWAmUcZEZ1qBa3VINGN42+AICDapf0x2zAIFOG0zjyOXuKhLZxGeT/1V6l1SjHoNLG7V41o6s
	xSb5Z5rWuV5WKdDTnQdaSBbM3komFakQudJ5Ij049lyiZZBEhkkCv/KuRXorDbinNQIHfIBpotG
	0KJ6/Wce1M9xmThxwuypWYjVyojSZJxkaPNp1+6i67qpCOtrTNwhUWHspXnGbSogMQz2pgqRtpY
	tPvx1zbi4Egb7RjSdY74BByqHn28pNU0Q4sPwYpqNJjMcLjY2ex4MAivsTEYWUytxTaXy4FC9qq
	145Q6t6wBRa+ApXSR3YOfMYpaeEfTHGTfmw0/Lnh0k4IiX0F0qDeMiXbfQZvPGHlmR05jaHpmeC
	3jdbtBVMR5mz7WJaZen7rawfwzpfmGjsAwa4RvkJyb/m5EQbTtwOJ55KWvQT3oU5zI4GQhXvQCh
	+JgJzqyUIm4fDpsXDA9ReghlxyZGL+vPiQo6T99NwfQ5yu8OZToPraHbiEsquyEark8nS2hQbaI
	CJmaVGvdulCHDFiOb57iYJFK0qcTtitR+N3ELVuTCGYGjWDQfNPwVaGTc5twCjNL3jwhRAZLqsK
	gBCZw66ALlOUMn/HU+a001IVW98ajkKwj55E4LiO9VxqChwRv5Ce6CrSamkjIAzyTQ6KfTQ==
X-Received: by 2002:a05:6808:4f5f:b0:53d:55e9:246e with SMTP id 5614622812f47-57f93f3e89amr2282732b6e.61.1796821652921;
        Wed, 09 Dec 2026 05:07:32 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:57d3:3838:9e09:fdde])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc185esm1638367b6e.2.2026.12.09.05.07.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:07:32 -0800 (PST)
Date: Wed, 9 Dec 2026 07:07:27 -0600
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
Subject: Re: [PATCH 5/5] ipmi: kcs_bmc_cdev_ipmi: Refcount state across open
 files on remove
Message-ID: <axlSj8mIi4w2cTBb@mail.minyard.net>
References: <cover.1796754196.git.william@wkennington.com>
 <e1c268bcf82e2f12dfa9994609fb1a45c5eda4f5.1796754196.git.william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e1c268bcf82e2f12dfa9994609fb1a45c5eda4f5.1796754196.git.william@wkennington.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_050734_603713_F5D3DDDA 
X-CRM114-Status: GOOD (  22.11  )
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

On Tue, Dec 08, 2026 at 06:24:04PM +0000, William A. Kennington III wrote:
> kcs_bmc_ipmi_remove_device() calls misc_deregister() and immediately
> frees priv and its buffers via devm_kfree(), even if userspace still
> holds an open file descriptor. misc_deregister() does not wait for open
> files, so subsequent read(), write(), poll(), ioctl(), or release()
> calls use freed priv memory and a dangling kcs_bmc_device pointer.
> kcs_bmc_ipmi_release() also calls kcs_bmc_ipmi_force_abort() without
> priv->lock, racing with IRQ handling.
> 
> Move priv, its buffers, and miscdev.name off devres onto a struct kref
> acquired in open() (serialized against misc_deregister() by misc_mtx)
> and released in release(), add_device() error paths, and
> remove_device(). Serialize open(), release(), and remove_device()
> hardware teardown with a dedicated dev_mutex, and gate IRQ event
> processing on priv->active under priv->lock so release() aborts under
> priv->lock and remove_device() clears priv->active and priv->client.dev
> under priv->lock before kcs_bmc_disable_device() releases exclusive
> kcs_bmc->client ownership to peer clients such as kcs_bmc_serio. On
> removal, wake blocked readers and pollers, return -ENODEV from read(),
> write(), and ioctl(), and report EPOLLHUP | EPOLLERR from poll().

On a cursory review I didn't see anything wrong, but this change makes
me a little uncomfortable.  I'll let those who use this code comment,
and I'll do a more in-depth review later if necessary.

One comment inline below.

-corey

> 
> Fixes: d4e7ac68f771 ("ipmi: kcs_bmc: Strip private client data from struct kcs_bmc")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
>  1 file changed, 130 insertions(+), 27 deletions(-)
> 
> diff --git a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
> index b303d5929..345c8099a 100644
> --- a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
> +++ b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
> @@ -345,14 +409,22 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
>  	}
>  
>  	if (count < data_len) {
> -		pr_err("channel=%u with too large data : %zu\n",
> -			priv->client.dev->channel, data_len);
> +		u32 channel = 0;
>  
>  		spin_lock_irq(&priv->lock);
> -		kcs_bmc_ipmi_force_abort(priv);
> +		if (priv->client.dev) {
> +			channel = priv->client.dev->channel;
> +			kcs_bmc_ipmi_force_abort(priv);
> +			ret = -EOVERFLOW;
> +		} else {
> +			ret = -ENODEV;
> +		}
>  		spin_unlock_irq(&priv->lock);
>  
> -		ret = -EOVERFLOW;
> +		if (ret == -EOVERFLOW)
> +			pr_err("channel=%u with too large data : %zu\n",
> +			       channel, data_len);

This should probably be rate limited.

> +
>  		goto out_unlock;
>  	}
>  

