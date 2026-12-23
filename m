Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E06D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pXPtfZ6Y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQ+wFH9h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PtMbAUJ9U7jxfX946mpmfOOO4zuolFjPqvxWlg2NRQc=; b=pXPtfZ6YPSFs31f16QcAtarBRI
	9wpxtS0O05W6D5BLM2kiWlpthlVgzpamyBA8hIS8dp7z6MfGhs3N1OziGwsdeXezPqqmEcNHK0u3O
	u70m4JFaNKYZ2V1Oq4a9g9gAV7Ur97oHpFSEw+IiRAOyqldLBlPqstGLjIRwY9dDIeNz+7G5Laq04
	9yz8KAPx97PPNC7R8MSo04SJMsew4qw769hmNXcD39L7Ze48H1RjDBu3QgRihSUdmE/Hrqp4O+u1v
	YeKqENhKcIGYLK9HAhTYbrpmTiVIwvkdKiwWO2NetBmhJUxQUhjhb0vLl+61VZrNltTVDa/F88JQM
	HJ5yF5Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJcl-0000000Cyu8-49gM;
	Wed, 23 Dec 2026 10:31:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJcP-0000000Cysw-1fzF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:30:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D801043667;
	Wed, 23 Dec 2026 10:30:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB53F1F000DA;
	Wed, 23 Dec 2026 10:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021848;
	bh=PtMbAUJ9U7jxfX946mpmfOOO4zuolFjPqvxWlg2NRQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QQ+wFH9hAcSN6SgHyQHYorbVJF8R2qyByqAS7BZWc2Gvtx6/qKvlcawAhOmBLa6Mq
	 B/mnHaFEf5AoFf3fazXFpa76iKm9olgw+1/B7YPpc+MRAekxqIPIXX9izlhgJ2D01S
	 mJyTn3RvvhfAb90Q7t0g+xU/fhkqaf8NVtAsv48NPxNKpCl+5k2jW96w2529NpNvrD
	 ndh8GapAYwNwF610yKFCBbZtgOpyw8F18wbj4okDQQOK+Uv6MpVfg7VHqACw/O3W9O
	 H6raooFkHUrVZbFQAqkgcJjPIRvy93HrHXQ0ciltr29QiaaOcApd0hFR2VWZIFgISO
	 PvxerOxgXuFoA==
Date: Wed, 23 Dec 2026 11:30:45 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Stefan Eichenberger <stefan.eichenberger@toradex.com>, linux-i2c@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] i2c: imx: test the block read flag of the message that
 is read
Message-ID: <ayuipd31_81sS4wP@zenone.zhora.eu>
References: <20261113110501.1142036-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261113110501.1142036-1-mehmet.fide@gmail.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mehmet,

On Fri, Nov 13, 2026 at 12:05:01PM +0100, Mehmet Fide wrote:
> i2c_imx_xfer_common() decides between the DMA and the interrupt driven
> read with I2C_M_RECV_LEN of the first message of the transfer instead of
> the message at hand. A block read of DMA_THRESHOLD bytes or more that
> follows another message is therefore done with DMA, which reads the
> initial length and does not look at the count byte.

I rephrased here a bit as it's missing the imperative fix.

> Fixes: b460b15b3cc2 ("i2c: imx: separate atomic, dma and non-dma use case")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

pushed to i2c/i2c.

Thanks,
Andi

