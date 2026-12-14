Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE26606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HplYsfVI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ7O4V9f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7Cj6tntNiHYsg8+mf82SF56qPaB6zIZmC350OODxUH0=; b=HplYsfVILqLQdP
	I5ZakAwKlkFa7IgxvDU6ak7QhkZRYcLReMRehXqeWLWFG4QM0NvrXxI2cifFxts46e7sMOnBT3G5N
	dW82s5VfIJUsTBCsJLiRnt1If7h2vGfwpHmhtiTpWdb9trtPACMwsJgD9QZLiU8fFt6UcxLCG4x5S
	LtzWAtMRENbNdWTqeVqXHZpVQ7zOHb71J/GdcJMeLD0VZmI0I50QgZ6KpUSk6b6mVtTspwLYU2dCv
	llSH6MMLAU5euoLJk1a0kDImRvJag7u6OWU822MbuCy4lOv23NG1GiDv7cnFD6WybeQR1lvg1Uhbv
	mwyi49E544WWlcx7xOKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAG9-00000008RCJ-0FKL;
	Mon, 14 Dec 2026 17:54:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAG8-00000008RC9-0wZy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:54:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 57A8C62306;
	Mon, 14 Dec 2026 17:54:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9B8B1F01564;
	Mon, 14 Dec 2026 17:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270887;
	bh=7Cj6tntNiHYsg8+mf82SF56qPaB6zIZmC350OODxUH0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NZ7O4V9fqz3n6zpfuokN0xhpi6UWy/GNk3DwWIQEMTAff//upo5OdvbBVWDPVHxa/
	 /FlILjUCNkkX4kFGL82S3XM8V8BSR5pQyf3Oj3QghkN0qP4md0a8Acqkl6KOnuZCCc
	 kYST39gsTMei0iRFxGTa5sLqVF8rH8XjabPF1JzG+OS/HkM2XUrkVC6f1+ZU7etBDR
	 unNodSed0qKg4hb/XWQ4BLZ+1BEjmZgCXo74IBGB3eJWLD+i+TMXexkURg305ix71r
	 SWXs9qQAqwkaDtqUrdnKi+wM2ykVO5L1qnH9BizIKfRbUyrK5/ueQ+aQp1G5v0Teap
	 iupWn5nz+yHFg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] ASoC: stm32: spdifrx: Stop control DMA before
 disabling kclk
From: Mark Brown <broonie@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, linux-sound@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261209-for-next-v1-1-d6202f37668f@foss.st.com>
References: <20261209-for-next-v1-1-d6202f37668f@foss.st.com>
Date: Mon, 14 Dec 2026 17:54:41 +0000
Message-Id: <179727088163.34690.307489530267509920.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1411; i=broonie@kernel.org;
 h=from:subject:message-id; bh=hO0BHr7z0gfHp5uAEw///tPSFbqcvdzGJyIj0Y5GbAE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVdJNF6yfPa+lKu/2WPfbSWu4Vl6fISqbYeopv31z00
 XtmzwGLjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExk5jNGhuk2Zs/vf/3ccl7Z
 srTTQfhdcMuxCT4SCsHxjEc7n73Mf8TIcC/BRYQpLX3u8owkV+7l11Xu6NZ8PrZclH1vK9eF9il
 MTAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The control capture path can start DMA before kclk is enabled and
> release kclk before the transfer has stopped.
> 
> Enable kclk before starting control DMA. Once control DMA has started,
> terminate it synchronously on exit path. This ensures that no transfer or
> completion callback is still running when the driver releases kclk.

> @@ -315,7 +315,7 @@ static int stm32_spdifrx_dma_ctrl_start(struct stm32_spdifrx_data *spdifrx)
>  
>  static void stm32_spdifrx_dma_ctrl_stop(struct stm32_spdifrx_data *spdifrx)
>  {
> -	dmaengine_terminate_async(spdifrx->ctrl_chan);
> +	dmaengine_terminate_sync(spdifrx->ctrl_chan);
>  }
>  
>  static int stm32_spdifrx_start_sync(struct stm32_spdifrx_data *spdifrx)
> @@ -464,16 +464,16 @@ static int stm32_spdifrx_get_ctrl_data(struct stm32_spdifrx_data *spdifrx)
>  	memset(spdifrx->cs, 0, SPDIFRX_CS_BYTES_NB);
>  	memset(spdifrx->ub, 0, SPDIFRX_UB_BYTES_NB);
>  
> -	ret = stm32_spdifrx_dma_ctrl_start(spdifrx);
> -	if (ret < 0)
> -		return ret;
> -
>  	ret = clk_prepare_enable(spdifrx->kclk);
>  	if (ret) {
>  		dev_err(&spdifrx->pdev->dev, "Enable kclk failed: %d\n", ret);
> -		goto dma_stop;
> +		return ret;
>  	}

This is an improvement, but we're in a get() callback here so there's
only a read lock on the control and we could have two things going
through the function at once.

-- 
Mark Brown <broonie@kernel.org>

