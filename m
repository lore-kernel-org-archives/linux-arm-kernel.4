Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2032F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 06:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=imNS7R0C;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Vw8R+pNK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EqTAg1SqggMjCAYKzPf8bbXYRQXhvlTxdmQ3eRKNwak=; b=imNS7R0CVqTEoM+rlOscbW1Zr/
	hLi09ssgb1D7j736umfh6PytSFnkr2BKNqcPgRJ8IiG1OWBRzutxvy2nmpFmnT0q6Vpmd9sL7HuGU
	mEorhIq3Jc5Rt9t2rDfqIKodnM+O9rKD6vBQBNDSpPnhDfC+UU1HAQypoNYpDfJAqDKt0y2TNyfm5
	pFDENHjoPtH+xIY2KJ4+m1kYJ07xXTc0yz8DTDuV9aMpSuvXUrD20Mv3s8CkkvMNj3RwS6FW+6sde
	wJ1R+9i+EIqxTIMxLjNHZWOqOgkV4mNELGj1t1W+dakMkoYZAuQA+0l413Tv1f86kWNEZVfY40X5N
	jVGmXMvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMQa-0000000Gkow-1vJs;
	Fri, 04 Dec 2026 06:05:52 +0000
Received: from abb.hmeau.com ([180.181.231.80])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMQS-0000000Gknw-3AuA;
	Fri, 04 Dec 2026 06:05:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:from:
	content-type:references:reply-to;
	bh=EqTAg1SqggMjCAYKzPf8bbXYRQXhvlTxdmQ3eRKNwak=; b=Vw8R+pNKx+4Zx3sVswkhHwrv36
	SMb8clW/Yzg5qDGPlBNvafPeWoGiG4FIvZExE1gkP+WNEeABSUUBp5jTAwHAFJFD5DFXzshPd6dBT
	9kU5ybJ169dQlIRC9Sz5hTlZN7XKovLIUK33TPOiOQoU6dBb+UXB6VACJI3hAT8TVF/eL4RRh+EAA
	6hsrdYJR6UYlXjktHe2R4IslXwy8oIcKZgUcUVI8//do7lD09jH20XbiBS47cTfQ1ZdcRAUAPMWQl
	ay7NIk9tQ4fkx2gLuARZmfqf8LeKqOaiOp1SyhPyMSLAnlqhrsuSC/A2G3o3jp80FeEkPv815+hMC
	qlQgw87g==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xZMQO-00000005FBg-0KP9;
	Fri, 04 Dec 2026 14:05:41 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 04 Dec 2026 14:05:40 +0800
Date: Fri, 4 Dec 2026 14:05:40 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: shyckless@gmail.com
Cc: clabbe@baylibre.com, heiko@sntech.de, davem@davemloft.net,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org, linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] crypto: rockchip - Drop the runtime PM reference on DMA
 mapping errors
Message-ID: <axJYNOru3FostXVK@gondor.apana.org.au>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-rk-crypto-v1-1-8fb89152fac0@gmail.com>
X-Newsgroups: apana.lists.os.linux.cryptoapi,apana.lists.os.linux.kernel
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_220548_994358_683A8504 
X-CRM114-Status: GOOD (  13.70  )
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org> wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> rk_cipher_run() takes a runtime PM reference with
> pm_runtime_resume_and_get() at the start of every request. The normal
> exit path drops it again at the theend label.
> 
> If dma_map_sg() fails, the function jumps to theend_sgs or theend_iv
> and returns the error without calling pm_runtime_put_autosuspend().
> Each such request leaves one usage count behind, so the device can no
> longer runtime suspend.
> 
> Drop the reference on this error path too.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 9dcd71c863a6 ("crypto: rockchip - Add support for RK3399")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested on arm64 (W=1). I don't have the hardware.
> ---
> drivers/crypto/rockchip/rk3288_crypto_skcipher.c | 1 +
> 1 file changed, 1 insertion(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

