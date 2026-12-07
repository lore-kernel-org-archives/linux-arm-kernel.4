Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B837606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 02:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ac6tJkwh;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=QuruYAZN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XrwL2dN7Jgb2mxpTBGtCUoW/2mD0MU+xymohzjpUKYQ=; b=ac6tJkwhy7o+E5Ml0VA6mkot/Y
	XSGUYOE4QjlPieV4aPfQE/896r6llvkOvIf+h6Sde/fSYUpSPAaLTfssE+d1PdIqTCe2Lmwxy0tDU
	KB8YzfXEKOFoUFELTxeATBquyoxJPbvJ2MYAvUbInP/YG+JckxYGZy1IHM5JWFbMMrfhSh9pRAhSs
	M+cY1rtq8tSc30tsshKFdZTZQLXDCQM9DPt3fNIM9pDqoBjGuTe0oNb/BcxTA7GXywvtKETAbkm5g
	m2BBHX83TB0oBzMuank0sUES6Rgg9hC5HCncozz3OVj031uSYTHNtQeiXCfOKs7tJHAzoJjPCJBjT
	aemHAK9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOjZ-00000004SoI-1pR2;
	Mon, 07 Dec 2026 02:45:45 +0000
Received: from abb.hmeau.com ([180.181.231.80])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOjU-00000004Snj-1iR7;
	Mon, 07 Dec 2026 02:45:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=XrwL2dN7Jgb2mxpTBGtCUoW/2mD0MU+xymohzjpUKYQ=; 
	b=QuruYAZNPFhegpKwNYpXQA0DpYJJAvQt0KODo3IU8CwZ29YQHDax9xS8r0y9eRj9XAD8qIlpR0a
	Z1m7nHt7b8M6B1GnS+t7fzcCE/cviwcKBqdOV3p3ZqEb9qzWtNqtsMYq3llwxWIoPfi3C3jduRoa9
	JwVOeLZEIWcSH+WOji98QocCu45OaoeB23bb6Jd79b1sYkoRSYSd/ud8s7KArQvcxeVddGj54p8qZ
	cwvyWJRjALj7pGnVdYWMYgiQAZYn+1K1f3mkrmDvW27cJOgei7qI+FBn1odRhDmUYwdLXwJrkbroF
	JVW7entTc43QVRA4K0NeXnUO3am5E0Mi/34w==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xaOjK-0000000684s-199P;
	Mon, 07 Dec 2026 10:45:31 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 07 Dec 2026 10:45:30 +0800
Date: Mon, 7 Dec 2026 10:45:30 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Timur Kussainov <kusainov.timur@gmail.com>
Cc: Corentin Labbe <clabbe@baylibre.com>,
	"David S . Miller" <davem@davemloft.net>,
	Heiko Stuebner <heiko@sntech.de>, linux-crypto@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] crypto: rockchip - fix hash timeouts and debugfs leak
Message-ID: <axYdyhmNP7ZkNKso@gondor.apana.org.au>
References: <20261128204745.1044083-1-kusainov.timur@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128204745.1044083-1-kusainov.timur@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_184540_448243_DB0D9FAA 
X-CRM114-Status: GOOD (  12.95  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 03:47:43PM -0500, Timur Kussainov wrote:
> On RK3288 (tested on an ASUS Tinker Board) all hardware hashes of the
> rockchip crypto driver currently fail with "HASH idle timeout" and the
> rk-md5/rk-sha1/rk-sha256 self-tests fail. Patch 1 fixes the inverted
> completion poll that causes this.
> 
> Patch 2 fixes a debugfs directory leak with
> CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG=n, which leads to an oops when the
> stale stats file is read after the module is removed (found while
> testing patch 1 by reloading the module).
> 
> Timur Kussainov (2):
>   crypto: rockchip - fix inverted hash completion poll
>   crypto: rockchip - fix debugfs leak when stats are disabled
> 
>  drivers/crypto/rockchip/rk3288_crypto.c       | 19 +++++++------------
>  drivers/crypto/rockchip/rk3288_crypto_ahash.c |  2 +-
>  2 files changed, 8 insertions(+), 13 deletions(-)
> 
> -- 
> 2.47.3

All applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

