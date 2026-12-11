Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42AF606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fzvnid3A;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=C2bz2zAC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jAbF5a2FD+FuX6wajrfPMtEPdpgTVKk2Mr/PaM1qbUI=; b=Fzvnid3An9Aa/RlxBQWYnScFDG
	aAhclkUNP7NkbART0+Xy7hyGxaUdK55p6TwYqxbamGfO3akh4iCe2aJH3wYp+38OYOHW2mvfAR+Gf
	W3mwV2f2Lx7YurwtHAh9ATiw40UUjDgLO+YbwWjTScBo5BqIz7UCDczeJJ3flj/SAeSDC7zGdhYXX
	n/JSRbfZrkYy6hq5pMGzJFJe+oaRdl7ZKnLH0KDlN3zk59yiS73PJ1tXPfNTA7jsF+qwbstts1vfg
	BIWze48iSl/qNuSoNKaohq3pVIhU4gAtXVaLI/5QtooJCxqQ8sbXdv7icDYL+Y1wvlaPoG6JN8o0S
	BxZ5xbyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzjY-00000000geJ-1dbX;
	Fri, 11 Dec 2026 12:28:20 +0000
Received: from abb.hmeau.com ([180.181.231.80])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzjV-00000000gbx-0XBu;
	Fri, 11 Dec 2026 12:28:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=jAbF5a2FD+FuX6wajrfPMtEPdpgTVKk2Mr/PaM1qbUI=; 
	b=C2bz2zACa6OL1mFWQNZXDJWFHD1ZvNVh2YALFBMF07SLR+Fx7lbxqNCubhGLmNTlDb/iocQc47A
	rLQb/4OEQ6gfnhBIuMv+m46sHCvK/ZcLnHKtuN1w4D91OdKl42tc2iWDtmZNd1NT0ktXMEI21zVJq
	qkdGZYEvyyVKnbljIbGoMPeXw+LGZjiVAy/NlaawRfYGpZ7emnnofbqEEyGFuzHZNMQKFQrS/9jWB
	/lzAqO9tBPfk5zGwdibytoulNePRFpftY0D3y/iGYvuwDeaPpKYcIcgdK/6FcBEi9wQIq9bdGfYXN
	+sPaGGNY0+5dWPmajxjW1bqzHxD/x5/LGpNQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzjL-0000000831s-1YgP;
	Fri, 11 Dec 2026 20:28:08 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:28:07 +0800
Date: Fri, 11 Dec 2026 20:28:07 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Wanhui Fu <fuwh1120@163.com>
Cc: clabbe@baylibre.com, davem@davemloft.net, heiko@sntech.de,
	zain.wang@rock-chips.com, linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] crypto: rockchip - fix algorithm rollback on
 registration failure
Message-ID: <axvsV9dt0g4vc-Gj@gondor.apana.org.au>
References: <20261204100601.1674032-1-fuwh1120@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204100601.1674032-1-fuwh1120@163.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_042817_167732_3C303A36 
X-CRM114-Status: GOOD (  11.48  )
X-Spam-Score: -2.1 (--)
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

On Fri, Dec 04, 2026 at 06:06:01PM +0800, Wanhui Fu wrote:
> The rollback loop uses i, the index of the failed registration, for
> the type check and hash unregistration. Use the loop index k in both
> places to clean up the algorithms that were successfully registered.
> 
> Found it by self-developed static analysis tool and compile-test passed.
> 
> Fixes: bfd927ffa219 ("crypto: rockchip - add hash support for crypto engine in rk3288")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>  drivers/crypto/rockchip/rk3288_crypto.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

