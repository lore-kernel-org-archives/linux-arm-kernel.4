Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD793606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 14:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H6yV7w+I;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4JSTLuC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WiSrMmQ5ZCgLH9IjY4PRVRQE/uLuRySZoCVRK+1WUGc=; b=H6yV7w+IuDGi3ffdi0BDcWVjpZ
	yGhN+T8p62dfFl+HGfuKE0vO3XU4v8lfv0InFrLd4FOhWVuBNUK6ecFmhgsvvsSjq6S9bQQMc0x7b
	PuGjKZ3kBiu2BeXZdidnvo4IA26X3TtU0tERLPusqjPoVUUudseIEw5M82ija5r36/zeTdHoH/o3b
	zC4kQ7H0rE8/iMDIHPXVvMZUPi1/kucNjvGZYUQD9ZbHyZecpewvnMpiEgXIN/UMXLvBqJ6qchb6/
	2jXfBs/fAmNkVrKZ0uUFFGdDGW4aOzfp2s+ACG2BpoqPsZR6yoU0MYHzkQwZK7KqyFxi6QZ4ogwA5
	WnCDhFQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYl0E-0000000BgQi-2PSj;
	Wed, 02 Dec 2026 14:08:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYl0D-0000000BgQT-24iL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 14:08:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id E613040801;
	Wed,  2 Dec 2026 14:08:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BD1331F00899;
	Wed,  2 Dec 2026 14:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796220488;
	bh=WiSrMmQ5ZCgLH9IjY4PRVRQE/uLuRySZoCVRK+1WUGc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e4JSTLuCHXUxHisj3iUA/B2Z/vWG1M1injP6nKL/nZSU+DSH1EM+gBMrelLCofETg
	 zr04SdsVjotI/c2LveQE8NY0IOCcHLoT5EGDDg4VEeWtwajbNt6O3a6tEuub0/EGpg
	 5ZP0XYJDfI1kyEUBudNfvbRjibEhTw/u3OwKm7rW4nNdjRZwY7R+qm6pMqyNATBavn
	 pYmH2+oR7Hu+yYBl1jjkqbPcclNnFjOrtDfXT7gkkrc9BVYAT95BVvFcEha8evzh+f
	 JrP/MdaKHD7eko3EIFpskefc8lGDvo1GgJVb1kLeYMZR4aqNurYD7lfvKhoQ1byHvo
	 /lDTS8x4mhwxg==
Date: Wed, 2 Dec 2026 15:08:04 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Tony Lindgren <tony@atomide.com>, 
	Haojian Zhuang <haojian.zhuang@linaro.org>, Linus Walleij <linusw@kernel.org>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, linux-arm-kernel@lists.infradead.org, linux-omap@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 03/12] pinctrl: single: Protect group and function
 updates with pctldev->mutex
Message-ID: <5hmhxk64ppnshlfwespdt5mrzuylthicuyhoniq6rigoa7bmx5@o5zbryavzzcf>
References: <cover.1796203691.git.lee@kernel.org>
 <e3661508bf5b5be195e5114af378ea4b7c3d0d4e.1796203691.git.lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e3661508bf5b5be195e5114af378ea4b7c3d0d4e.1796203691.git.lee@kernel.org>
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

On Wed, Dec 02, 2026 at 09:29:57AM +0000, Lee Jones wrote:
> pcs_parse_one_pinctrl_entry() and pcs_parse_bits_in_pinctrl_entry()
> mutate pcs->pctl->pin_function_tree and pcs->pctl->pin_group_tree via
> pcs_add_function(), pinctrl_generic_add_group(), and their removal
> helpers while holding only the driver-private pcs->mutex.  However, the
> pinctrl core debugfs readers and teardown paths traverse and modify
> those radix trees under pctldev->mutex, leaving concurrent readers and
> writers racing without a shared lock.
> 
> Acquire pcs->pctl->mutex instead of pcs->mutex in both parsing
> functions so all generic group and function tree operations are
> serialised against the pinctrl core.
> 
> Fixes: a4ab10860723 ("pinctrl: single: Fix group and function selector use")
> Closes: https://sashiko.dev/#/bug/linux-e32b7426-4575-4354-a2fe-409cde3480ce
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

