Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69306606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eMDElKJT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRirOhxT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6KlVNI76yWbkVoOv/a7QFtjpi3CvhG/TsW/a0ut2xHA=; b=eMDElKJTsqRsBm
	1JiPUxE7k+OFcSZzeZ3KD7SUAZBncfgGDgE3sDrizpVH0giL+p03qbRicrm4gVCM1RUOJjfU5HViR
	hd35A3+93nIXwZLbVNeaj4KhtLcX2zHzGaq1hbdq51Zyqb+9KYp7AqYoTgkzaNcmS3JN28BHKHTHq
	9NGdFWneblxXpPfKpH5zocaS8omDI5bB/7nlJLtlcil9NW+TaPv4PERHvp1+6qsnvem/TekRz+e6n
	pxrqv7o6l6X3BH7EAxogvwPjYfCYUG6GF0GosYlhqRj1j1fZTI5hKSI5Um6yIu1f0HgShv4YYbAaL
	OhQ/Z1MWU2rwws9bfSCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0cY-00000004Vp7-2ma5;
	Mon, 30 Nov 2026 12:36:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0cW-00000004Voo-3ocw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:36:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5D4FF40A8A;
	Mon, 30 Nov 2026 12:36:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDFC71F000C1;
	Mon, 30 Nov 2026 12:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042196;
	bh=6KlVNI76yWbkVoOv/a7QFtjpi3CvhG/TsW/a0ut2xHA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bRirOhxTN2lyBIq0ySilFXV5YPh8bcm68x7dCzwuZATO2euv6QRqHmL0JeH/mrUey
	 15jdgkpQGzoeEmejbVyLUECw/c4EOPhVIeMILBLgKMQfbrGA2v6lU4ZNsYP8fVzbyZ
	 a7ywhkchjxLLmYD1Xok1u3fz+iDFIhy/2d5HHeTxGyNhLrLxTMgbhKh6pvU+RZy0Wf
	 FIV8JccAmnz+PeRaMEVHuRauq51zh9a3MtfeDp1yIh3HYlMkN8g0U2IyIbx6ogiLgq
	 1Ummer21mQI3OcBIA+M+cEQWt7JgZyKztn67hdb+JONUAcakWw+TTcShE7N2+lmzTl
	 LkXqOxGZueEiw==
Message-ID: <d3c8ba6c-583d-4578-bb23-b2d0698fcaef@kernel.org>
Date: Mon, 30 Nov 2026 13:36:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 0/6] i2c: remove redundant
 pm_runtime_dont_use_autosuspend() calls
To: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, Frank Li
 <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Chris Brandt <chris.brandt@renesas.com>,
 Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
 Alain Volmat <alain.volmat@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org, imx@lists.linux.dev,
 linux-renesas-soc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
References: <20261109-i2c-remove-dont-use-autosuspend-v1-0-49a08b8daf36@kernel.org>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261109-i2c-remove-dont-use-autosuspend-v1-0-49a08b8daf36@kernel.org>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09-Nov-26 21:50, Joshua Crofts wrote:
> Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()"),
> driver core is now responsible for undoing any
> pm_runtime_use_autosuspend() calls on driver exit.
> 
> Remove the redundant function calls.
> 
> NOTE: Some drivers in drivers/i2c/ still keep their calls because they either
> rely on pm_runtime_dont_use_autosuspend() before pm_runtime_disable() to flush
> pending autosuspend delays and trigger synchronous runtime suspension,
> or operate on a parent device rather than the platform device itself.
> 
> Signed-off-by: Joshua Crofts <crofts@kernel.org>
> ---
Hi, another ping on this series!

Thanks!

-- 
Kind regards,
Joshua Crofts

