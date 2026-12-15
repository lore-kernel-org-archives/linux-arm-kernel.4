Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DAC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nlMEnpXq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDck/n6G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O6thULM7R5/BNeEPfrRHXrko1JKZ2fHfJPlMLx8SJi0=; b=nlMEnpXqhpeUSpyIbF2PERmlwC
	RHD+c+Abmxoo/OmeLPzpx84xpubb/FSaIXVJprWDiMJduZ/LCLy012djZkIowM88DJ71mXUzuMdQQ
	iaDLs5DYeOM4EigH6cDc4f4Xy4S3fgNwsaIvwnp3Am1XWtZPvSoigFbGSTIa4hZWDE1DgSar0XD8r
	fBwT+thcIyInATTe6kl83tleM7FqQx+7Ag3ddCh+yft6BdlaB+CjJtxzl5KkAHzAa6EPtmrfd2QGX
	22WaD6N1hLxsq8gfHdI/ANiZgO43rV+ObDPNnWvdLJ2OCZmoCiEUlS0edQ7r14Ok1YNGz+xx2592+
	hjlg4MIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR8M-0000000ANw8-0biR;
	Tue, 15 Dec 2026 11:55:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR8K-0000000ANvw-2l1b;
	Tue, 15 Dec 2026 11:55:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 86F66620BC;
	Tue, 15 Dec 2026 11:55:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633441F00936;
	Tue, 15 Dec 2026 11:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335751;
	bh=O6thULM7R5/BNeEPfrRHXrko1JKZ2fHfJPlMLx8SJi0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MDck/n6GfebdN4dqCZ3yl8cCw6vw6W6KxUtZcL4fgq4zDz0YiDELS0I7pgYNWMkSN
	 d4nABdrTxga7cZ15dA+RRK+T1sPSpUb0oWOWvs7+TSADbp5g5t5zVfYD5gDxPxv7oN
	 zERG7JMzz+nkjTg02bVURxCs48Yv+JwdioN79nX73SUx6U7qDOxnRB2o0x6z88GqfN
	 Sj7LOT/Epr3HqYtPTrg/EyAHjkCquTMyUpFEZ2YPjq7/Ms5WBJhXT86vdfUvTVVFS3
	 l7olXMqzhSIzgYKEZ+mmgdL4rIE9FcP1o3tJuUEmJscgGVnR0s56t+/75TyzbgOFqa
	 Zv8YSWlYUnwmw==
Date: Tue, 15 Dec 2026 17:25:47 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Brian Masney <bmasney@redhat.com>
Cc: Ludovic Desroches <ludovic.desroches@microchip.com>,
	Frank Li <Frank.Li@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andreas =?iso-8859-1?Q?F=E4rber?= <afaerber@suse.de>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Linus Walleij <linusw@kernel.org>, Zhang Wei <zw@zh-kernel.org>,
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org,
	imx@lists.linux.dev, linux-actions@lists.infradead.org,
	linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 0/3] dmaengine: convert to subsys_platform_driver() and
 subsys_platform_driver_probe()
Message-ID: <ayEqw3xkFixGpFXH@parshuram>
References: <20261106-dmaengine-subsys-v1-0-780eeddbf3ef@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261106-dmaengine-subsys-v1-0-780eeddbf3ef@redhat.com>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey Brian,

On 06-11-26, 19:06, Brian Masney wrote:
> Reduce boilerplate code in these drivers and convert them over to use
> the macros subsys_platform_driver() and subsys_platform_driver_probe().

The fails to apply on current code, can you please rebase

-- 
~Vinod

