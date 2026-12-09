Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B17606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZaaRtBr3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq/K27lK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oh1rCRMTCrknztq+AGAAE++wcTGLREX3FkyAGkfTBQg=; b=ZaaRtBr39gk9EUthP3sH8f8WMr
	eG70KEXmQHCOSx+4TxB3ofVY9oTzn7xRnkGRb0SozjIvwCO4lppqKQ1QedpMSK3gg0q14b+lAaZ0F
	Tq2PiCF372sqFYZ8l/ZMTYgRoELqILPYWwSRijcP0yYsVs/NpMTTqq3wpRZJt2zETqDtPt1PMegqa
	TC+fFUh45CJcocqv1OAzWZZF6sj5rcTxRNW2Zo3g6fWKBq6vE+v/KGCEHE1WZ6v5/XW5DPqYtCHCa
	XTPL51zXE0+2hcmnGrw3n4Cf57nTMAUy03aPGwwHxGEa0ZB4t1w29NlV8/ea6BtRwHUnEHhgHUGoB
	uJcTz0LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEyY-0000000BZum-2iOq;
	Wed, 09 Dec 2026 10:32:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEyX-0000000BZuD-0ths;
	Wed, 09 Dec 2026 10:32:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C681344704;
	Wed,  9 Dec 2026 10:32:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD6441F0092B;
	Wed,  9 Dec 2026 10:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812360;
	bh=oh1rCRMTCrknztq+AGAAE++wcTGLREX3FkyAGkfTBQg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lq/K27lKmUhVi8PISjfAraMezrp2k0PS5NnoKDozNj1FBRCjIMs7jZySZ8FreF0eO
	 knOawOXzOpqER0xCHfq43uP8YdRZBMxu6+7GylNonFNBro5VCUc7IV7YSPx5caoAL8
	 ZCXAkXzIV+8PHoonhHdauyUWsUyZfDe+nQJdZudTSpnjXTc/E91SFZd1L1jy2VW7yj
	 lm/XxRohrPe6G/HmMKXZsFlnU/uTXOD5kktMvS9zIFj6hcKakb/jePlUBLy8/meJf4
	 DNYx2DKKq3QkjK9NSK3TDbPpswjJCvmms6CXVsAkhUUFBh5ohn606xeAmHaWXE+O8s
	 Ed6xdSzEwWL2A==
Date: Wed, 9 Dec 2026 11:32:37 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Stefan Roese <sr@denx.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Christian Marangi <ansuelsmth@gmail.com>, devicetree@vger.kernel.org, lei.dong@airoha.com, 
	Linqi.zhang@airoha.com, linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, Rajeev.kumar@airoha.com, 
	upstream@airoha.com, Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Subject: Re: [PATCH v5 0/3] i2c: mt7621: add Airoha AN7589 support
Message-ID: <axkuKLeQESMV7_uu@zenone.zhora.eu>
References: <20261202180430.3572052-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202180430.3572052-1-john@phrozen.org>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi John,

> John Crispin (3):
>   i2c: mt7621: assert and deassert the reset line
>   dt-bindings: i2c: mt7621: add Airoha AN7589
>   i2c: mt7621: add support for Airoha AN7589

pushed to i2c/i2c.

Thanks,
Andi

