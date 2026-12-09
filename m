Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E0D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gs0IU2FK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=VO25q++e;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=AKn97ue1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zGSy6v8uT2TYc4kfpt2XDoOq3xAEWSBjLppBfU1N7Zs=; b=Gs0IU2FKc94e2v
	MQFljNsuJxfabtbj6aRiEtd6FaKYQM8wEVxrvqmHUrAqc69aMMtaKforXdWtd+arYKtrfO3CbOzf9
	VS3mDeF3WAu8PLmBjWr62seYXOyavPTBoIKIIfOB6j6C6kbFYTm/qZEzg9vA2tOkIi0wJ6aMcYkgV
	5G/YUvFEC4zIlRHwzSkKtP0jNk7aIdjR+WMosW5+5JMnANwGCAqIXl6jsK86U8MRRpFibOFmlCg8f
	PQ1To49tLZ/WaWRYVzM6PvpFEpiRxAzxauLWA6Z3hPDjGXTGW4dIf326S4tPekpmAmyvxKIQTDe3l
	VYqY4QlF1EJpEuwawrcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDvq-0000000BMpR-1hG1;
	Wed, 09 Dec 2026 09:25:50 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDut-0000000BMcD-0p6K;
	Wed, 09 Dec 2026 09:25:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:To:Subject:MIME-Version:Date:Message-ID:Sender:
	Reply-To:Cc:Content-ID:Content-Description;
	bh=zGSy6v8uT2TYc4kfpt2XDoOq3xAEWSBjLppBfU1N7Zs=; b=VO25q++edEKkkcQTk902+86/i5
	azGZQf+s2po4EGUh/b8p8fBa2tzJtPEEoNo8AM0pIYrym7yVWoQRpyxoME8afIYs7yHrO0RaNEjNF
	eJzF+Z/IUFs6wYpr9rseBbjzLYZFuQCDcQkDoiIrBnrxu0aRYeC0II5lhmeAkwO42TNUSCVbadjD7
	nPXFp9X2jV79PF0crCj1Qi2wpwevN2gXwr3O/A0U8ae4HYkHr0cjPREkweFNIloC+dWqYXNWN0z38
	XXdOayhd/WGfNpmS4rMHmDnqoV7/Nl7GvD9s9Ske5XusM+2t/tgy44F3Q25nudz6oOz0xk7ucBA73
	ix2yuB9w==;
Received: from sender5-op-o11.zoho.com ([165.173.182.11])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDuo-00000000Y4R-03SW;
	Wed, 09 Dec 2026 09:24:50 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796808265; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=mQIBIxqOZsDZ6yMftYSVwmi81Rh6ZyleCDo6Ug15i8vgVV22o/BrGmDCEx4XglU36NoLFrdJmQ7gyzWwcA9YhaRWEoz9xbsu/4nCLB4ks44e7UMVx3K67eynarIlAwurq31RPT/4G2Td3yRCzRyys0D2XDuMRY4/MJnQx6bF7C8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796808265; h=Content-Type:Content-Transfer-Encoding:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To:Cc; 
	bh=zGSy6v8uT2TYc4kfpt2XDoOq3xAEWSBjLppBfU1N7Zs=; 
	b=WGiiW91sYpXm6CcF6d+il8+cdgFBa/oL9SWwA9DidND5YGSQRdcOMPEI+wy7/WpDyEm6RWgpqTewom5U8GA1UQ3nFIpFw+DEKrARKpi6gwYsU/R4KbQ5vD71XTvYjuzq3JLfmeyuAYkn9igMMGiAemdNB8tyQuAj0j1La0e3IOM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=AKn97ue1igHLEZ4cOtrgdXoizwZ9/pm2Z5Kcjc4drqapG8qjLY4FXQhlGYunogAyg3/v3fXp8u5FmF13BBpdXUCvZQgPnol9IePZUai7kHUSY/aQSIJeOCMe4oxDrbD/5SxmG0b3yweFUuSgYgIjLeCbd3BUZS8qkuLx7f5e3aE=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=zGSy6v8uT2TYc4kfpt2XDoOq3xAEWSBjLppBfU1N7Zs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179680826066036.095016691973115;
	Wed, 9 Dec 2026 01:24:20 -0800 (PST)
Message-ID: <e5dc7278-519f-4211-9969-bcae3bda4ea3@collabora.com>
Date: Wed, 9 Dec 2026 10:24:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] media: rockchip: rkcif: fix the MIPI stop path
 locking
To: Daniel Golle <daniel@makrotopia.org>,
 Mehdi Djait <mehdi.djait@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, Hans Verkuil <hverkuil+cisco@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <cover.1793702189.git.daniel@makrotopia.org>
 <744eeec346f96d580a9215c657951f5a737e734e.1793702189.git.daniel@makrotopia.org>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <744eeec346f96d580a9215c657951f5a737e734e.1793702189.git.daniel@makrotopia.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_092446_412062_6C9E5127 
X-CRM114-Status: GOOD (  25.36  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

Thanks for the patch!

On 11/3/26 11:45, Daniel Golle wrote:
> rkcif_mipi_stop_streaming() takes the subdev state mutex, and the
> interrupt handler calls it at the frame end that completes a stop. A
> mutex taken in hard interrupt context sleeps when it is contended, and
> CONFIG_DEBUG_ATOMIC_SLEEP reports the call on every stream stop. The
> state itself is not read on either path; the lock serialises the
> read-modify-write of the interrupt enable and status registers, which
> the streams of a MIPI block share.
> 
> Guard those registers with a spinlock per interface, taken with
> interrupts disabled, so that the handler and the process context paths
> exclude each other, and leave the subdev state alone.
> 
> Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")
> Assisted-by: LLM
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>
> ---
>  .../rockchip/rkcif/rkcif-capture-mipi.c       | 24 +++++++------------
>  .../platform/rockchip/rkcif/rkcif-common.h    |  3 +++
>  2 files changed, 12 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> index 686b995525b9b..53cfd37bf02bd 100644
> --- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> +++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> @@ -721,17 +721,14 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
>  	struct rkcif_interface *interface = stream->interface;
>  	const struct rkcif_output_fmt *active_out_fmt;
>  	const struct rkcif_mipi_match_data *match_data;
> -	struct v4l2_subdev_state *state;
>  	u32 ctrl0 = 0, ctrl1 = 0, int_temp = 0, int_mask = 0, vlw = 0;
> +	unsigned long flags;
>  	u16 height, width;
> -	int ret = -EINVAL;
> -
> -	state = v4l2_subdev_lock_and_get_active_state(&interface->sd);
>  
>  	active_out_fmt = rkcif_stream_find_output_fmt(stream, false,
>  						      stream->pix.pixelformat);
>  	if (!active_out_fmt)
> -		goto out;
> +		return -EINVAL;
>  
>  	height = stream->pix.height;
>  	width = stream->pix.width;
> @@ -746,6 +743,7 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
>  	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
>  	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
>  
> +	spin_lock_irqsave(&interface->irq_lock, flags);

Please use any of the modern guard helpers instead.

>  	int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTEN);
>  	int_temp |= int_mask;
>  	rkcif_mipi_write(interface, RKCIF_MIPI_INTEN, int_temp);
> @@ -753,6 +751,7 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
>  	int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTSTAT);
>  	int_temp &= ~int_mask;
>  	rkcif_mipi_write(interface, RKCIF_MIPI_INTSTAT, int_temp);
> +	spin_unlock_irqrestore(&interface->irq_lock, flags);
>  
>  	rkcif_mipi_stream_write(stream, RKCIF_MIPI_FRAME0_VLW_Y, vlw);
>  	rkcif_mipi_stream_write(stream, RKCIF_MIPI_FRAME1_VLW_Y, vlw);
> @@ -769,26 +768,21 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
>  	 */
>  	rkcif_mipi_write(interface, RKCIF_MIPI_CTRL, RK3588_MIPI_CTRL_CAP_EN);
>  
> -	ret = 0;
> -
> -out:
> -	v4l2_subdev_unlock_state(state);
> -	return ret;
> +	return 0;
>  }
>  
>  static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
>  {
>  	struct rkcif_interface *interface = stream->interface;
> -	struct v4l2_subdev_state *state;
>  	u32 int_temp = 0, int_mask = 0;
> -
> -	state = v4l2_subdev_lock_and_get_active_state(&interface->sd);
> +	unsigned long flags;
>  
>  	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL0, 0);
>  
>  	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
>  	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
>  
> +	spin_lock_irqsave(&interface->irq_lock, flags);
>  	int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTEN);
>  	int_temp &= ~int_mask;
>  	rkcif_mipi_write(interface, RKCIF_MIPI_INTEN, int_temp);
> @@ -796,10 +790,9 @@ static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
>  	int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTSTAT);
>  	int_temp &= ~int_mask;
>  	rkcif_mipi_write(interface, RKCIF_MIPI_INTSTAT, int_temp);
> +	spin_unlock_irqrestore(&interface->irq_lock, flags);
>  
>  	stream->stopping = false;
> -
> -	v4l2_subdev_unlock_state(state);
>  }
>  
>  static void rkcif_mipi_set_crop(struct rkcif_stream *stream, u16 left, u16 top)
> @@ -881,6 +874,7 @@ int rkcif_mipi_register(struct rkcif_device *rkcif)
>  		interface->in_fmts_num = ARRAY_SIZE(mipi_in_fmts);
>  		interface->set_crop = rkcif_mipi_set_crop;
>  		interface->streams_num = 0;
> +		spin_lock_init(&interface->irq_lock);
>  		ret = rkcif_interface_register(rkcif, interface);
>  		if (ret)
>  			continue;
> diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
> index 4d9211ba9bda8..16a5ecb25c2fb 100644
> --- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
> +++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
> @@ -198,6 +198,9 @@ struct rkcif_interface {
>  		struct rkcif_dvp dvp;
>  	};
>  
> +	/* interrupt enable and status are shared by the streams of a block */
> +	spinlock_t irq_lock;

Please weave in some notion of register into the name.

Best regards,
Michael

> +
>  	void (*set_crop)(struct rkcif_stream *stream, u16 left, u16 top);
>  };
>  


