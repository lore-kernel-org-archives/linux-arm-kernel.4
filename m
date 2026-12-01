Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763E8606A329
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tjiwSeUp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3A6SI5w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4L+pBIPIq67RD3Wz4urBnAvPXscjttO7niMCUvCx1mM=; b=tjiwSeUpCctZZE
	NxLnc1vtJT3FNs4eWTFIbuN57+mx35Lx1wPvPdzseVFLj80exqLHjkasWwfpfS909yAoryXOmXczb
	2gDKOMwe3iF1GmSUbG2qZdTiOPT3jlW/FhgeFYulft2WnTWIEsDPDW5lvS51+lVm93A6NRFex6FFa
	z41tl79stBxTfmDOWuX2TI+pwcKCufXrceNtLOR4H+6gKgI+KOX2gvpxNuRzvCJPTd3fF64qbGZGw
	15wOzZKjSYO81WaChbq42VXeLX6iXbNr6WZpFCbZlv2uLzZP97P02O9xFmhW0bjgpC2umzqwtBtk3
	JGkZLlHlZCeVjxXCR+2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP9p-00000008Qbh-1RFB;
	Tue, 01 Dec 2026 14:48:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP9n-00000008Qbb-3ref
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:48:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E55D4389A;
	Tue,  1 Dec 2026 14:48:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD5771F00893;
	Tue,  1 Dec 2026 14:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136515;
	bh=4L+pBIPIq67RD3Wz4urBnAvPXscjttO7niMCUvCx1mM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=B3A6SI5wzzdkiS7t/ABC4xHOgjI5csoUPeGPZGuQtI7SwzIpVx4Ix5teMHkYv7MF7
	 2FTZFZ8yr8gC46/JZti3b9GDkhiKm2EJZRQsmWqvREiYFWwMdGqRpXLnfjBGe4at/G
	 UR1mbaMY1tbSA7e1frcvZaLGkZlgEUuh7Ngf/29V7zvwQKnUNGGBM4yRRPGLadn4re
	 n53w8pNrDp3yqrjb+M9smA7pMr4kMSzw7f1GVyysqtlM53sOd41rkQFThxpPp9y+pr
	 ek17GnkPpwmnDIe52QdNl4+qhGZ1Ocs78sM8yLq0MB2wae8+E7/RG14iE92GlFUp34
	 Qjo3qLmrc74yw==
Message-ID: <4f0159b4-4c4a-43a5-b204-0f6fbaccafb7@kernel.org>
Date: Tue, 1 Dec 2026 15:48:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 0/5] tty: serial: remove redundant
 pm_runtime_dont_use_autosuspend() calls
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Michal Simek <michal.simek@amd.com>,
 Peter Korsgaard <jacmet@sunsite.dk>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261031-tty-dont-use-autosuspend-removal-v1-0-7bdadcadc4dd@kernel.org>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261031-tty-dont-use-autosuspend-removal-v1-0-7bdadcadc4dd@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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

On 31-Oct-26 18:09, Joshua Crofts wrote:
> Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()"),
> driver core is now responsible for undoing any
> pm_runtime_use_autosuspend() calls on driver exit.
> 
> Remove the redundant function calls.
> 
> Signed-off-by: Joshua Crofts <crofts@kernel.org>
> ---
> Joshua Crofts (5):
>       serial: 8250_omap: remove redunant pm_runtime_dont_use_autosuspend() calls
>       serial: fsl_lpuart: remove redundant pm_runtime_dont_use_autosuspend() calls
>       serial: xilinx_uartps: remove redundant pm_runtime_dont_use_autosuspend() calls
>       serial: port: remove redundant pm_runtime_dont_use_autosuspend() calls
>       serial: uartlite: remove redundant pm_runtime_dont_use_autosuspend() calls
> 
>  drivers/tty/serial/8250/8250_omap.c | 2 --
>  drivers/tty/serial/fsl_lpuart.c     | 2 --
>  drivers/tty/serial/serial_port.c    | 1 -
>  drivers/tty/serial/uartlite.c       | 1 -
>  drivers/tty/serial/xilinx_uartps.c  | 2 --
>  5 files changed, 8 deletions(-)
> ---
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> change-id: 20261031-tty-dont-use-autosuspend-removal-e821bc1ec476
> 
> Best regards,

Hi, another gentle ping, thanks.

-- 
Kind regards,
Joshua Crofts

