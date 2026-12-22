Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11460606A685
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RHye9N7g;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPPvnOA/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AolmSorCBzOhV9hiAWyMMjtDOU36fu5Q8p33c2iuQrI=; b=RHye9N7gqT/7be+kPLOLHYYo7W
	pnrQ2+cv/yCZDyITMO44bBbFiVxSrnOeXSk7SvKr4YutkdeQ77kRCXUlz3JghMXOI2pOvhAYsPFaJ
	ySdW92LQhItGHgGTfVeRHWUeBD3QJkgsoLjrinRmQfzcc6x75mSZFJB7+avNfluc3ZGSfvEeNmvAP
	ctegg7/54PwPsSM/qG5XpM1oIhbOKcFfQGyONlEU9hwd8KczVqYC+clpGEU/Ta9XjjzWEK7xXlQ1Y
	K0mDZeGhwRCCB0/3Uq9owPc+IWv/bNU67n1gJaO6xe48FrtnILHGHOxKX90R3nTc75HsEVHH1azrc
	eVZLwbAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyCm-0000000AZ8C-0bbH;
	Tue, 22 Dec 2026 11:38:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyCl-0000000AZ7z-0tN5;
	Tue, 22 Dec 2026 11:38:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DCA0A436B0;
	Tue, 22 Dec 2026 11:38:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42FDC1F000D9;
	Tue, 22 Dec 2026 11:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939534;
	bh=AolmSorCBzOhV9hiAWyMMjtDOU36fu5Q8p33c2iuQrI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CPPvnOA/p//UbZtQJg2Y2vKRkIi36IewNWNNsx3uenCBhR8tL7NuooODJKWD/9tZe
	 fJ9Dfp1G+7Xy0NnOa5Lmi3PIwg4wEPGldRi8M7lJ3WaZefmw34qqGScxKFvKgCR2Pf
	 6VvfCjYNK2otSSGqPeHERs3oZVhRbqgtpnmFSC8+3ROUUoFa7/46r/vrzdpuHHS0vk
	 7dadH8td+WQz5YgZ94yHtLseI0QOHz17cRM6k415HQCp0drEN5nGlcgLz+I2KXRdcw
	 9llu/+ncnhIMICUzxIW8O9olwutO1aeWDjddnkWx3LM0nHBecbAXVco8ofQxdxSdap
	 6ov9l2HRVn+7g==
Date: Tue, 22 Dec 2026 12:38:52 +0100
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
Subject: Re: [PATCH RESEND 6/7] dt-bindings: arm: rockchip: Add Higole F8R
Message-ID: <20261222-speedy-bird-from-atlantis-8fe366@quoll>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
 <20261220223720.483103-7-dieselnutjob@tuxtab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220223720.483103-7-dieselnutjob@tuxtab.com>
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

On Sun, Dec 20, 2026 at 10:37:19PM +0000, Philip wrote:
> Add the Higole F8R, an 8" RK3566 tablet.
> 
> Written with the help of an AI assistant (Claude); reviewed and tested
> on the hardware by the submitter.

This does not belong to commit msg, but changelog.

Also, you cannot test it on hardware.

> 
> Signed-off-by: Philip <dieselnutjob@tuxtab.com>

Please use full name.

Best regards,
Krzysztof


