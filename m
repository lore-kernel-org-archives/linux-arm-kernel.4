Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7B8606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 22:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C3HrawlE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ZDrA9U9y;
	dkim=pass (2048-bit key) header.d=rere.qmqm.pl header.i=@rere.qmqm.pl header.a=rsa-sha256 header.s=1 header.b=ajzcfFJu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W2a7ingojDqkoOXmIWx6duYCVJwNUO/pM+irfVXPOoU=; b=C3HrawlEDvlJ7COPyqlL5+ySii
	ViUyMBKXLhREKU273T6dWn6lRpdLgHUfw4bEL2lIjjGzlsS8F8KS4/lw6ZwarI0Y1IKUtyjfIT4HT
	NAUS5RKEKMNEGe4OQHMsl77cnTgtJlUuqOZ04bAOK8UWmo05cDvZ2uZYF0bU88+v/kTF/YB3ItZtJ
	wICkRCBtUOnCMscoXPD/zm+cRv8g4ttIBGg3NBMS3KEi4sujn4ICgpxO4YmeC+YWI7DAmbLO6UMuH
	s0OomDd/33U1toC3k3MAYyEXvIo5LYF3q40LgK644sfKJXR3dBl500uyFlOFxwIZ0MhL0G26/8Lah
	XLWJ+ERg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYspf-0000000CvrG-0Ffk;
	Wed, 02 Dec 2026 22:29:47 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYspa-0000000Cvr4-3f8n
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 22:29:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=W2a7ingojDqkoOXmIWx6duYCVJwNUO/pM+irfVXPOoU=; b=ZDrA9U9ycFUvdcSXTySzoBMWSb
	oP2rsn/BOLCGTBSl0v3MQfbirF0XWErdzJ6WKrfG9KN05TbWvpjSFZxwvoTDxL8BscTXqM+OEjVDm
	5jNOKTUfUHvlBJ/qa4CaF0aGueDCAK1AFFyqr0e0jgHfOTkgYNUtjqGrq0pBmBXuBeqZ+eZ/TXCag
	acTnNO4YqsniVF1IDutD0tMERGvaUy8xPwFmIOXgRMqro9/EY7iv8b8c13BpgMhu2/oeCC4zFvShm
	R8eRuUBi597L35TMwrR2+1EszU+LYd86Akh7oRRkAgp96eXn9ZlQj5LOYxMbGrpUPR/Qfi9uJpHCl
	v3B3muKA==;
Received: from rere.qmqm.pl ([91.227.64.183])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYspV-0000000Cjby-1gvN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 22:29:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rere.qmqm.pl; s=1;
	t=1796250536; bh=3W6DA1vZ/48FdtN6GRrkxYdgQuoNtZCsyepq1Z2AEPM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ajzcfFJuFp8uq8n5gMHulvbPYi4jGjE3ryBZKtwgMB51Aei/HsCJ0XTP2OyOcnJ7y
	 LPs7i7Jk8kvlYu26812uZ8urh1uKQOR0iwh0/fdDZLTtWU60W/yjqt3kHhsQaVbykZ
	 7ukZG+xWtKHGtlSyvmCintcVbh2plQyOjYH+5/gCk+w5+17rilyx/hx8CbKZFP5gQX
	 NpkV+W1OpUuTLD46vHEPTT7r4gYnBkYE5t1gFCxCB1ZzY0MuSkHy4VG8z3ODWyUQdy
	 s2/tpOEWAzuQ7aoUXcgRemLpmUHZ0EfL7ogpyKNdDKLiuiv7krc6efO8LwmFV1f1WU
	 gyYmR9TetYvUA==
X-Virus-Status: Clean
X-Virus-Scanned: clamav-milter 1.4.6 at mail
Received: from remote.user (localhost [127.0.0.1])
	by rere.qmqm.pl (Postfix) with ESMTPSA id 4jfsqS5ZcQz5R;
	Wed, 02 Dec 2026 23:28:52 +0100 (CET)
Date: Wed, 2 Dec 2026 23:28:50 +0100
From: =?iso-8859-2?Q?Micha=B3_Miros=B3aw?= <mirq-linux@rere.qmqm.pl>
To: Arnd Bergmann <arnd@kernel.org>
Cc: Robert Richter <rric@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Tony Huang <tonyhuang.sunplus@gmail.com>,
	Li-hao Kuo <lhjeff911@gmail.com>, Arnd Bergmann <arnd@arndb.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Thorsten Blum <blum@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Olivier Louvignes <olivier@mgcrea.io>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Linus Walleij <linusw@kernel.org>, Fan Wu <fanwu01@zju.edu.cn>,
	Andrew Gaylard <ag@ffroot.co.za>, linux-mmc@vger.kernel.org,
	linux-mips@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 2/2] mmc: convert sg_miter user to SG_MITER_LOCAL
Message-ID: <axCbojILH7JIjpC5@qmqm.qmqm.pl>
References: <20261202152437.664948-1-arnd@kernel.org>
 <20261202152437.664948-2-arnd@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-2
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202152437.664948-2-arnd@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_222938_020579_D38F90C7 
X-CRM114-Status: GOOD (  15.20  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 04:23:49PM +0100, Arnd Bergmann wrote:
> From: Arnd Bergmann <arnd@arndb.de>
> 
> These mmc drivers all use the sg_miter infrastructure with the default
> iterator using kmap(), but they are safe to use kmap_local() instead,
> so use that to get us one step closer to removing kmap().
> 
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>
> ---
>  drivers/mmc/host/cavium.c      | 3 ++-
>  drivers/mmc/host/cb710-mmc.c   | 4 ++--

Acked-by: Micha³ Miros³aw <mirq-linux@rere.qmqm.pl>

> diff --git a/drivers/mmc/host/cb710-mmc.c b/drivers/mmc/host/cb710-mmc.c
> index 31daec787495..1e6d567c1edd 100644
> --- a/drivers/mmc/host/cb710-mmc.c
> +++ b/drivers/mmc/host/cb710-mmc.c
> @@ -274,7 +274,7 @@ static int cb710_mmc_receive(struct cb710_slot *slot, struct mmc_data *data)
>  	if (unlikely(data->blksz & 15 && (data->blocks != 1 || data->blksz != 8)))
>  		return -EINVAL;
>  
> -	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_TO_SG);
> +	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_LOCAL | SG_MITER_TO_SG);
>  
>  	cb710_modify_port_8(slot, CB710_MMC_CONFIG2_PORT,
>  		15, CB710_MMC_C2_READ_PIO_SIZE_MASK);
> @@ -318,7 +318,7 @@ static int cb710_mmc_send(struct cb710_slot *slot, struct mmc_data *data)
>  	if (unlikely(data->blocks > 1 && data->blksz & 15))
>  		return -EINVAL;
>  
> -	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_FROM_SG);
> +	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_LOCAL | SG_MITER_FROM_SG);
>  
>  	cb710_modify_port_8(slot, CB710_MMC_CONFIG2_PORT,
>  		0, CB710_MMC_C2_READ_PIO_SIZE_MASK);

-- 
Micha³ Miros³aw

