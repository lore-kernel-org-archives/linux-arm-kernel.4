Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A060606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X21S9J5G;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=jcYa3BGt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QCpC65oeyy8waCiUz8jop/BP0k5Rs55HW28T6mevtpQ=; b=X21S9J5G3GFbpLFwu7L1mDo4Yh
	ljk0UcpxG/WeNO2C2dn/a5kKtJk/q9Q+eVN5s7Rrflm68gkS8WM1+wv+UWY1yDDnOf/08S+XKEo/h
	yWx9Dne2f2Di9nK/0J1xSRZ5Ph5nk3ZEuwvmg+C0INR355xmIdvJ2avhLNfLAUSNV947//modf8tf
	dGTk3AFoKcz5tV0oj7uIfSJUZNBQVni2F9hWWLvcZe7G4+Os8MfcbjQ1KQsItHbRnyq5rX40jxk9s
	JqviFu9NoCcBN3HV4hcQR/GBs7gi9cMDQmv8gId/D/nV4XFxT/o8BqoNyROJzDdPGSDfEt6oEbFrW
	uyCNaKfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAJK-0000000GgWY-32GV;
	Thu, 17 Dec 2026 12:10:14 +0000
Received: from abb.hmeau.com ([180.181.231.80])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAJH-0000000GgV2-0wCr;
	Thu, 17 Dec 2026 12:10:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=QCpC65oeyy8waCiUz8jop/BP0k5Rs55HW28T6mevtpQ=; 
	b=jcYa3BGtdLWbdfYoMvzpbI1A9c7TtYK49NLzpXSIBP9nCcUJ6AtOVouxgkuxmf2Xa3oavB2PNT6
	1qNzVqr/6wsEbiKj+FLj+1zrflVo0QqIK6fxqyovjLjgh+eMWVVjcg5J3t/walg/a0MuZCXFzTNVz
	XcsS1Xu2PSS92pZj5hHZtgO9Ic5DfuTTr30Ay1BHx3DD+MdeQjoWLnJ16hdDQGCpIA3K6qILKKto9
	l3miEhVWPnCjIYt1c2kz21Gy53PyVBMcCvq7QzLr9vn2EPIIbczqNUmmJnp8OzXoMjln1OewE21L2
	BnPuQAhkwV9NtLxa5ntIJ8FAnu4hi5SivkHA==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAJ9-0000000AJx3-1gmX;
	Thu, 17 Dec 2026 20:10:04 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:10:03 +0800
Date: Thu, 17 Dec 2026 20:10:03 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: shyckless@gmail.com
Cc: clabbe@baylibre.com, heiko@sntech.de, davem@davemloft.net,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	john@keeping.me.uk
Subject: Re: [PATCH] crypto: rockchip - Don't unmap the destination if
 mapping it failed
Message-ID: <ayPRGyu8OEBSOqNt@gondor.apana.org.au>
References: <20261209-rockchip-sgs-unmap-v1-1-602cfb0bef93@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-rockchip-sgs-unmap-v1-1-602cfb0bef93@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_041011_267229_04946141 
X-CRM114-Status: GOOD (  16.58  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:00:03PM +0000, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> When the source and destination scatterlists differ, rk_cipher_run()
> maps the source first and then the destination:
> 
> 	err = dma_map_sg(rkc->dev, sgs, 1, DMA_TO_DEVICE);
> 	...
> 	err = dma_map_sg(rkc->dev, sgd, 1, DMA_FROM_DEVICE);
> 	if (err <= 0) {
> 		err = -EINVAL;
> 		goto theend_sgs;
> 	}
> 
> This is the only jump to theend_sgs. But theend_sgs unmaps both the
> source and the destination, so it calls dma_unmap_sg() on the
> destination entry that was never mapped.
> 
> Only unmap the source there.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 57d67c6e8219 ("crypto: rockchip - rework by using crypto_engine")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested on arm64 (W=1, no new warnings); I don't have an RK3288
> or RK3399 board.
> ---
>  drivers/crypto/rockchip/rk3288_crypto_skcipher.c | 7 +------
>  1 file changed, 1 insertion(+), 6 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

