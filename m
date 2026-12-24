Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B712E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 12:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QVVeXEAn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeKhcxNm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qUiYSFRDelwn9bR24PhonFpnv0yVk3HgbcIXVLvyVHY=; b=QVVeXEAnjH4t7JthLBik2bmusU
	Wa6zhuLLf9tOfo5M02f6DoqaOpTENJd0xqZhsrT8b5mneo3KSwNDnqCqB4fy8H7vithR9oNuLR6qn
	HK2sibpzkI1rmhH+RCQc+asRZOEwgVEeg2oE2xperHbf3CP8RDhEkonFXQ1ZO/MOgdlB0RWeQtZAJ
	gvknrzLeu56lzrj0FyCcE8fNzCG9yo+IA26fjuADcxOEhPTz6UEuzdphrP70if8QSswVzpnG+5E37
	endMJ9Lzob3AbLlijTwdJMy7oTV29sis8yBVnYnt+Cd363y/2A3TkakeBsdUU7dUcZz9Humr2rlS0
	zmQULj9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi0W-0000000F5O1-2EoR;
	Thu, 24 Dec 2026 12:33:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi0V-0000000F5Nt-0ZJi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 12:33:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3FA2360608;
	Thu, 24 Dec 2026 12:33:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 561411F000D9;
	Thu, 24 Dec 2026 12:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115598;
	bh=qUiYSFRDelwn9bR24PhonFpnv0yVk3HgbcIXVLvyVHY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VeKhcxNm3fSeoHf3pxZ5X+PCB8slNME/YNLDqBJcqkZPDoH1HElcFB0AeZPuS2Omc
	 tZEkXQ9nOhMs5dsI6ea8FeKmG6Yxx4w1zvUqD4lkqHsJGDhQPT3ghjxYiHRO5Gfu5E
	 +oSFFh0cqzH9MC7njJra2NryBI55jw4Sgb63+GK/P37WZo/TYuPPD3Fw1K3LzT0Zer
	 JjEhHjhtuGMiIkoYguYuOEwod3iMQTTR4zRT+2sT8bIW3xvg22/fqI4+HoF0TYVO5X
	 /1vhSd8X0FoExMzwK02iHAOohOHsPUEY282okw46RsYdzabql4KnwZWBSHeKqd5Lgf
	 oD3/GMD9GMfXQ==
Date: Thu, 24 Dec 2026 13:33:14 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Michael Walle <mwalle@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Carlos Song <carlos.song@nxp.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, linux-i2c@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] i2c: imx-lpi2c: fix SMBus block read with PEC
Message-ID: <ay0PeeBrJJnEk-eE@zenone.zhora.eu>
References: <20261104121108.659820-1-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261104121108.659820-1-mwalle@kernel.org>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

sorry for the late reply.

...

> @@ -612,9 +612,13 @@ static int lpi2c_imx_read_init(struct lpi2c_imx_struct *lpi2c_imx,
>  		 * keep MTDR non-empty and ensuring continuous ACKs. Only update command register
>  		 * here. All block bytes will be read out at IRQ handler or lpi2c_imx_read_atomic()
>  		 * function.
> +		 *
> +		 * msgs->len is 1 - or if PEC enabled msgs->len is 2. Two bytes
> +		 * have already been requested.
>  		 */
> -		if (block_len > 1)
> -			writel((RECV_DATA << 8) | (block_len - 2), lpi2c_imx->base + LPI2C_MTDR);
> +		remaining = msgs->len + block_len - 2;
> +		if (remaining)
> +			writel((RECV_DATA << 8) | (remaining - 1), lpi2c_imx->base + LPI2C_MTDR);

I added one little change at the comment above

@@ -586,9 +586,8 @@ static int lpi2c_imx_read_init(struct lpi2c_imx_struct *lpi2c_imx,
                 * controller immediately updates MTDR with the next read command, ensuring
                 * continuous ACK instead of NACK.
                 *
-                * The second byte is the first block data byte. Therefore, the subsequent
-                * read command should request (block_len - 1) bytes, since one data byte
-                * has already been read.
+                * The second byte is the first block data byte. Request the
+                * remaining data bytes and the PEC byte, if enabled.
                 */

As the existing comment becomes the inaccurate when PEC is
enabled, as the controller must request one additional byte.

Please, double-check.

I applied both patches in i2c/i2c.

Thanks,
Andi

>  
>  		lpi2c_imx->msglen += block_len;
>  		msgs->len += block_len;
> -- 
> 2.47.3
> 

