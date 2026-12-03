Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F4B606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bRdiMUtO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USMjV0Mh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lewZRhBQuvy7h3ZaZqBkx/aps3/hYM+oT71cGdMMu0c=; b=bRdiMUtO1RpUJS
	n6bcovKj+1Etmi9i6j9O7lt8uVhMGRNIdO7XWXn1DNjecwvdssiX0XiHA7lDpKFuY97t6c2H2oVxH
	Jr8m5Oy8W3aZKdEwH6nJ9tn8beaTjs+GQB8TB5/PtVZUuwJdEUvEEBjxfPsKWsjZ50OTHDtXfLLAn
	1sPr3kF+NP+0tbG0a9SJ3fIEFfBYPumikS3omxGrlWVvI6u+9E+e96OcByiMD0GPwxVPctj65nNN+
	SvRGA7g8963X39+fyzPrn8zuCRynQWczpehjZQN7crLSKQGGbGPIqfgPpGtdfQ3/bGPNHFsGB0K3A
	yu8TPIXqrHrssdl8yMoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ727-0000000Elnz-0bNj;
	Thu, 03 Dec 2026 13:39:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ726-0000000Elnj-0ASb
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:39:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 26B7262869;
	Thu,  3 Dec 2026 13:39:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20A461F0089F;
	Thu,  3 Dec 2026 13:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305172;
	bh=lewZRhBQuvy7h3ZaZqBkx/aps3/hYM+oT71cGdMMu0c=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=USMjV0MhhmrXsdKVwqu4ngz8VTy3c+GX4ZMATsXplAzbx13b3P6h4kRNVVja4GM7Q
	 yxaABvoAxCn3XfSr4DEOjN9/qUHquXaXkrCbQObUt+/ew7PkdZxXAiRW2ww0e/YNPo
	 8sYZCLrV2WnMl6luzviQysV9eejQqi6lpv7PCOJ+ZtetKXZdD8tyiNi6+yM2wOICgf
	 slAjHgS65CO5YWv6dMC55BT0+xmuXsI/8WLVr5IGtTk2LgrwgnUgnsJFG5guT0WJ15
	 4qdggjF/gozg7t5azi5pfzBvwdzMRLG0q5EZwHD243mlHaAfRCSMSuqhGKDPlNgAjX
	 YDiaqH2bNmnKw==
From: Chen-Yu Tsai <wens@kernel.org>
To: sboyd@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 jernej.skrabec@gmail.com, samuel@sholland.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130132638.83998-1-hppiscas@163.com>
References: <20261130132638.83998-1-hppiscas@163.com>
Subject: Re: [PATCH] clk: sunxi-ng: r40: select REGMAP_MMIO
Message-Id: <179630517089.293011.6161361219781610073.b4-ty@kernel.org>
Date: Thu, 03 Dec 2026 21:39:30 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 21:26:38 +0800, Pengpeng Hou wrote:
> ccu-sun8i-r40.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but SUN8I_R40_CCU does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> [...]

Applied to sunxi/clk-for-7.5 in sunxi, thanks!

[1/1] clk: sunxi-ng: r40: select REGMAP_MMIO
      https://git.kernel.org/sunxi/linux/c/aa3df0c1a1c5

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


