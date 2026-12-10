Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A209A606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eDktse49;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQtCHH4d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=if2g4SSwyMh/d/l2aSD2YONMDcB5yrhcd4710lS23zM=; b=eDktse49tpcuL94kJpzEEy4vty
	G6ciQmLrnxTqbz5XqEeJrvo4FgN9nR1xH22rtHUKvLL1SWT2rD61Oqod6gIDiJR+BpMnWdt3dSUhn
	ym8Yb7xIs1+AORxyUxxsq+xh62j5xmWIsny4WEs1gd8uXf3LrV6Kb18mrEjAm23UiXjsELfyWyN8o
	li9u61PU0eafbFSFQcTsi/n7xCAL6Xnuv/saDxpOAamwSGOqzMrzcoeO8HbNnNwSV4MD22+yiHjDh
	9QGB2/iazznT+/ulJjhLC+oh1QZ6jvY1y83BBHa14OKvBC0QCQGOdfwdOq/k2xYTAj5sXnx1/c3Js
	yo6h9XWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbarv-0000000ERK2-0Cwu;
	Thu, 10 Dec 2026 09:55:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbarq-0000000ERIR-1sWg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:55:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AFF406228C;
	Thu, 10 Dec 2026 09:55:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D5D01F0092B;
	Thu, 10 Dec 2026 09:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896513;
	bh=if2g4SSwyMh/d/l2aSD2YONMDcB5yrhcd4710lS23zM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BQtCHH4dA6sjZBXgoU5yX1SUQO5OZ+hRgDYk/tEEMFcbUeZ0lFeWwFkNvKkpEZ+h9
	 yVZsXYf5OI3CrsHUfpy4L5ZbcrjTDR/M1+CvInYUu0hYRSYz9TY0mWEmGBus2XVXxh
	 PnIsNycNS51k4nmT0hMlj5x16SvTmYJV9p+Y1IaDsq3t5cjtA7FtJd1HETCulK4mvm
	 qOFnqDFDV/GHZC7sFKWTJDovXoEOchcnMf09FR0dUeNMluq58+KI9b3DIiyPsvoD3M
	 zfElFGhHwoj14Iex4KO5F+2lY/vGwxVJ8STobmwYbhFTjhNfFYj5vEE5sYJJbOS2/2
	 XG/cgIp2z4IMw==
Date: Thu, 10 Dec 2026 09:55:09 +0000
From: Lee Jones <lee@kernel.org>
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	mfd@lists.linux.dev, linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] mfd: stmpe: Disable regulators on probe failure
Message-ID: <20261210095509.GA12361@kernel.org>
References: <179619572843.13140.11186460469603468044@mail.zgclab.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179619572843.13140.11186460469603468044@mail.zgclab.edu.cn>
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

On Wed, 02 Dec 2026, Haoran Wang wrote:

> The VCC and VIO supplies are enabled in stmpe_probe() but were never
> disabled if probing failed later, leaking the enabled regulators.
> 
> Register a devm action to disable each supply as soon as it has been
> successfully enabled, and drop the manual regulator_disable() calls
> from stmpe_remove() so the supplies are disabled exactly once via
> devres.
> 
> Fixes: 9c9e321455fb ("mfd: stmpe: add optional regulators")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
> ---
> Changes in v3:
> - Register a devm action per regulator as soon as it is enabled, using a
>   stmpe_disable_regulator() callback, instead of tracking the enabled
>   state in vcc_enabled/vio_enabled flags (suggested by Lee Jones).
> 
> Changes in v2:
> - Track whether each supply was enabled in dedicated flags rather than
>   consulting regulator_is_enabled(), which reports hardware state.
> - Drop the manual regulator_disable() calls from stmpe_remove() so the
>   supplies are disabled exactly once.
> 
>  drivers/mfd/stmpe.c | 28 +++++++++++++++++++++-------
>  1 file changed, 21 insertions(+), 7 deletions(-)

Doesn't apply.  Please rebase onto -next.

-- 
Lee Jones

