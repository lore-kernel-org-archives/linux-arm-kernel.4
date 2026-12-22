Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F669606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a2Q7qfFw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUwRf43T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uwZAuE3xMazfsLyKq18gZp7PBgLIBuEYAMmHRxoUURM=; b=a2Q7qfFwDIMtpmZOVSAU7zZBlz
	kn2kBq+neRCtiVroEcbZEwomj4sl37yce5dPWdaSo+GDHoynG6kHctP+hKTxIAd9Hq6/Ocvu0IuKJ
	2KxAgJNmG9u2bIUqfe2rQ8lPjbhLT5nLswLshjd2+GtcWaLTHIjWYTN8L8zTgkF6RYqU0eP6mxy+C
	xr3Wt4ZRILyjDYeqrfk/26KnvCB9Kz8kufj+n3vRn4XCd+rUsa/eiEt4DhEnZP5l1VEKfrdeUEYKl
	bYp3aASe9ASjDnQovqPToTwtTKNT1XLKFrEH5ijnoJNUIgDS+IOHQaeGdm9+xNtCuRwMR4ALJ88eC
	KCdItMaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyBO-0000000AYZD-0fjF;
	Tue, 22 Dec 2026 11:37:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyBK-0000000AYWZ-3rEK;
	Tue, 22 Dec 2026 11:37:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A97CE40BF5;
	Tue, 22 Dec 2026 11:37:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D49A1F000D9;
	Tue, 22 Dec 2026 11:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939446;
	bh=uwZAuE3xMazfsLyKq18gZp7PBgLIBuEYAMmHRxoUURM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aUwRf43T/swmmYDDvY3wdCnHMbBFK3vSnlkALJcjYbpWEour5AaaJuRk+YHIP/c3Q
	 m4icnXsnlFyUSCial737Y/IVabglq8jVN7RLObGAiK0ZlupPGPeUes5frXgHM4nxwQ
	 86zk8puvTbgoK+upAIP/CmzoAiyf36xkmP5roshZkRLrwN9q3vSrXNRJ00chuq/CWF
	 HcBac7HBLQJCHI3k9XpF6nTlYGQFZ3aCjoPW4tikO8iU2KBr8q1FoMax/Su02Fr3tk
	 lDRAdJSh1FeCodEl58+Vv4Pr780O3E9rKAPwuUErtN2GwJ4Qqvrt98f7l7PqaUl0RX
	 vP7P5qeUQxKQA==
Date: Tue, 22 Dec 2026 12:37:23 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Philip <dieselnutjob@tuxtab.com>
Cc: Andy Shevchenko <andy@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Airlie <airlied@gmail.com>, David Lechner <dlechner@baylibre.com>, 
	Heiko Stuebner <heiko@sntech.de>, Jagan Teki <jagan@edgeble.ai>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Rob Herring <robh@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH RESEND 1/7] dt-bindings: vendor-prefixes: Add Higole
Message-ID: <20261222-notorious-handsome-monkey-1dad22@quoll>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
 <20261220223720.483103-2-dieselnutjob@tuxtab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220223720.483103-2-dieselnutjob@tuxtab.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 10:37:14PM +0000, Philip wrote:
> Add the vendor prefix for Higole, maker of the F8R tablet.
> 
> Written with the help of an AI assistant (Claude); reviewed and tested
> on the hardware by the submitter.
> 
> Signed-off-by: Philip <dieselnutjob@tuxtab.com>

We cannot take anonymous patches.  We need known identity. Please use
full name or get your identity known, e.g. signed key.

Best regards,
Krzysztof


