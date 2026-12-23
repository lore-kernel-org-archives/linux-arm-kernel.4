Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE6B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 20:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WzhaFbiw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zimh0ihQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2cTVLhk5mHslMCP5gyJUipHPWIe5c4qT2DevbcwpPxo=; b=WzhaFbiwdDMIbs
	wYFd2Z2/ei87ML2OXbxMaEWgqSQi4+GoyrOHzz8OrRSFZLwAjFyakY+8g3Q0bpMcjJ8/UZ2uOB4hb
	tJ4dSUhVXqX4VzjOfKu/k0O7VMRGXhQGweT+cJfHwjPLFxkcdOkVueTaUaHfdqkDFe5kbGbdgKbhW
	DIp3rpSI7GGnwas200ZJWTNa8vXTvChlL/o4mCi8JFU3QyOlWnblBOaZIDO5ZGNVjI8z8J8Jtjbbw
	C2ZuC5vYjgzN1v3qzwNsrDnz27I/8LdwQ2JoqWWauB/LcFkrdPf8sxidB5ofXT+WEFEKc7aWnmlMS
	CjQewrU4tE9iobrdUItA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgTO8-0000000E6lI-3Jyg;
	Wed, 23 Dec 2026 20:56:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgTO7-0000000E6lC-1ODL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 20:56:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F7DB612D3;
	Wed, 23 Dec 2026 20:56:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54DF1F000DA;
	Wed, 23 Dec 2026 20:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798059402;
	bh=2cTVLhk5mHslMCP5gyJUipHPWIe5c4qT2DevbcwpPxo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Zimh0ihQQAvSnc9FJct/fphuXrwA8ZzeEBlY70ddUjT0vOdTcjjwOq28sShkiPC+M
	 4hTWoAisU5RcsGWYrJ6q8QRuMDrmpv8HSJW530nbcthn1mDsf6dxRK+UPiOIdhA7rC
	 /7zT1sauZSBVxdd1EhyA47cMtFCLWN+CEWM2IGg3S0E4ZNDyetZX+z4tOtEX7GzzQV
	 afAjLyzmg8K+PVTkg4CfV7sjyf7avKks7s9SjceCXQ80iZ7RV8dovtLJB3541yHAj0
	 v7wvvus2MbxU0D00ucAlbkjf70VBMf5hiGdBER9GcHztFunzkpTuxNvWh+hCIZi8f6
	 Vdf9Ox/E1+oSA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id E05F93B9CFDC;
	Wed, 23 Dec 2026 20:56:39 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] spi: airoha-snfi: strip plane select bit from dirmap
 offs
From: Mark Brown <broonie@kernel.org>
To: Vikrant Yadav <vikrantyadav4802@gmail.com>
Cc: lorenzo@kernel.org, ray.liu@airoha.com, broonie@kernel.org, 
 mikhail.kshevet@gmail.com, linux-arm-kernel@lists.infradead.org, 
 linux-spi@vger.kernel.org
In-Reply-To: <20261130162743.12168-1-vikrantyadav4802@gmail.com>
References: <20261130162743.12168-1-vikrantyadav4802@gmail.com>
Date: Wed, 23 Dec 2026 20:56:39 +0000
Message-Id: <179805939926.962067.7228703610746560116.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1183; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ktvZgWq7WmBISsrgIsHu6AQeTzgX8ouz11Fp4OA1IJQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1TNv9Nvzc9G9DgZmh9KqulhjVw8+kjbbV2e7XjbOsv
 +xwebtPRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACayIImR4WPtjabIkJyk7s9V
 Dr8tZv2TdPCU3/zGsXT+bAajJdsDuxj+F4U9miIYn/ZIjlGji8Xry+1THAeqxLKlpNmOv5tvIyf
 CBAA=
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> When a SPI NAND chip sets SPINAND_HAS_READ_PLANE_SELECT_BIT or
> SPINAND_HAS_PROG_PLANE_SELECT_BIT (e.g. Macronix MX35LF2GE4AB), the
> SPI NAND core ORs the plane into the column address it passes to the
> dirmap callbacks as offs:
> 
>     offs = (plane << fls(page_size)) | column
> 
> For a 2048-byte page, plane 1 sets bit 12, so offs is 0x1000 for a
> data or data+OOB access and 0x1800 for an OOB-only read.

> @@ -565,6 +565,9 @@ static ssize_t airoha_snand_dirmap_read(struct spi_mem_dirmap_desc *desc,
>  
>  	as_ctrl = spi_controller_get_devdata(spi->controller);
>  
> +	/* offs may carry the plane select bit, keep only the column */
> +	offs &= ~desc->info.offset;

Does this work with SPINAND_HAS_READ_PLANE_SELECT_BIT?
REG_SPI_NFI_RD_CTL3 still gets written with just plain offset.

> @@ -758,6 +761,9 @@ static ssize_t airoha_snand_dirmap_write(struct spi_mem_dirmap_desc *desc,
>  
>  	as_ctrl = spi_controller_get_devdata(spi->controller);
>  
> +	/* offs may carry the plane select bit, keep only the column */
> +	offs &= ~desc->info.offset;

Similarly with SPINAND_HAS_PROG_PLANE_SELECT_BIT.

-- 
Mark Brown <broonie@kernel.org>

