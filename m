Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85818606A681
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xk2O3wGa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B31z/c98
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=onQ3pqtgXP3nVjjYLwc4Q3fy9TxL61d8x1LIg+F7ypY=; b=Xk2O3wGa64dKCCRo9bzCE1n3zs
	7GcoslrstqZJY3nc+PPSt5ZLECWhqGIEbmonApZnIwAafIn+ltA7SnLRhjfggtQUl5YTiFz4U6gM6
	0prxKcUazwjArdrF6dl8Zx6Vp741dbg47KAAao54AAapO8pRBStnjfyXLW2vatcQshGcgI9P9gutF
	g0C/xTk6W4rI+AfKzJw++/QyfObkssnbWAmfPQCTvL/ZcWqCLsJETJDhSAPwmA/7HEc8PAwa/KK23
	Vr2X5NJVqOnYM4Fr2bx5dgN2JlyOWvszsBF8pSZdLg5YQnPBoVrzncAxdeqrARv9PZ237C54z2Pjp
	yPUCBHsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Ym-00000006ieX-2L7a;
	Mon, 14 Dec 2026 08:37:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Yl-00000006ieL-2dIL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:37:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 1D901418F8;
	Mon, 14 Dec 2026 08:37:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 529A11F00936;
	Mon, 14 Dec 2026 08:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237447;
	bh=onQ3pqtgXP3nVjjYLwc4Q3fy9TxL61d8x1LIg+F7ypY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B31z/c98ooMr/vJPrMtO2dJ95l2opJIKcWQxTyExGlxzN+KPK1QEBPe765NTvOojD
	 zmsMgtZpWiFSNuiL4N9vaJGUf4z+UE2S1rDPLEulwKaC6xQoBJjMXzX1PuuYqACaTD
	 OpIf9VkaBoCTXr8Z8rFYkLgnNyn1t1IO2iLcw97kbnZSEuqJfCLSWYcSYrt2RGlwub
	 xDVvJpzoOeVWgB1fcjm17QSyv6c7mB1A7WccGqISgpVdZgDyx8WyimUsPEksSnzVMc
	 vwEIhn+kPZbaWzLvY+Z7vFVdtzA17mveenajvwy+rjoEMhQwvLXddY8NKkkhD12g/c
	 UOg6qVh2KkZzQ==
Date: Mon, 14 Dec 2026 09:37:19 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Thara Gopinath <thara.gopinath@gmail.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, 
	Stanimir Varbanov <svarbanov@mm-sol.com>, Eneas U de Queiroz <cotequeiroz@gmail.com>, 
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, Eric Biggers <ebiggers@kernel.org>, 
	Demi Marie Obenour <demiobenour@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Russell King <linux@armlinux.org.uk>, 
	Abel Vesa <abelvesa@kernel.org>, Udit Tiwari <udit.tiwari@oss.qualcomm.com>, 
	linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, 
	Pankaj Patil <pankaj.patil@oss.qualcomm.com>, Jesse Casco <jesse.casco@gmail.com>
Subject: Re: [PATCH v17 0/2] crypto: qce - Split the crypto driver into core
 and crypto parts
Message-ID: <hh4z7dvzfcq6hxqohkooikgwqdq7ows6is3jzxqrottrm5lb6a@hfjuq22ubd5e>
References: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-qce-fix-self-tests-v17-0-7845dd46b078@oss.qualcomm.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:48:42AM +0100, Bartosz Golaszewski wrote:
> Most users don't want to enable the crypto features of the Qualcomm
> Crypto Engine driver. However, they still want it to scale down the
> interconnect votes to 0 when unused. Additionally, more features for
> this IP will be supported in the future (for instance: for secure media
> playback use-cases) but this functionality will most likely require a
> new in-kernel API.
> 
> The best course of action in this case is to split the driver into its
> core part and sub-modules providing additional functionalities
> registered with different kernel subsystems.
> 
> This series contains a single fix followed-up by a commit spanning
> crypto and soc drivers doing the actual split.
> 
> Merging strategy: with Acks from the SoC drivers and ARM-SoC, this
> should go for v7.5 through the crypto tree.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Bjorn, Konrad, Abel: this has cleared sashiko now. Can I get an Ack for
the SoC part for Herbert to take it through the crypto tree?

Bart

