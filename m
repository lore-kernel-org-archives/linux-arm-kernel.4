Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7C1606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H8PHlqfC;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=DSVzp3KG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZPasZtmAdPDWEwNBaOmmo0oNxHgWHJNemHlDFW6vGCE=; b=H8PHlqfCIW6SRc/bEdlkdnt2/N
	bxaW8gjnb2V8PWmf5R6/60sp5kysOTBUbZSyFLYapGRlbUH5ZBgmzRPivrG6iz5seFJKPposoZPfc
	w3CJE0jZYm9viftAB6zNgGD4XiJbq0Ua/rJOnCgGOoqwqGcIpAPeb8hyW8USMfCnEP8HgZj0f8uGg
	mH0WgOZ9OxQr4dsIUKXJzdDH3LOsVADCrxmpn0GBNVAH/Nxuj9spZJYPqSlSN0BgaKMG2B2hBheuX
	M+rDLigfRKzx12TTq8cPsAJ7j5+J7zGB/K4OViIPqGP5y73e170M2AwsWFLey1xDlvY6BpEhK/CfX
	sECrjdVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzgB-00000000fnB-48Lf;
	Fri, 11 Dec 2026 12:24:52 +0000
Received: from abb.hmeau.com ([180.181.231.80])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzg9-00000000fm4-0Qsq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 12:24:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=ZPasZtmAdPDWEwNBaOmmo0oNxHgWHJNemHlDFW6vGCE=; 
	b=DSVzp3KG4jPueqJOU5/pdsEzmunBVX6dAOVLmYkBUJppq3v1xloigQS1NgGTZHl6EOl84vIRr6t
	NqSfHur34i+PzDD4gUSiHJU/J5BKez2kSfwDBLS0mv+RHfY+pPr6lg92FBZ0281kmiuYfRtehalwa
	chglmVB2JMwXooMsepFB4PBGUN2WNOZfPAYmDwvK4A5NAVheHr/HD4xpZhNc1LcUfbUCH1w1if1jy
	NGTbF4yISbqHF8eBEdtPMBBfIyZgrw7nHOOKwd/2s1vWhXfKJ7tQ7IbfCtbGjIWuqWs4PSI8hJetz
	V+WTMib+rYcI2o2PXEnlA2NBrWwZPPcyU9kg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzg1-000000082wA-1xVi;
	Fri, 11 Dec 2026 20:24:42 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:24:41 +0800
Date: Fri, 11 Dec 2026 20:24:41 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Neal Liu <neal_liu@aspeedtech.com>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org, linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Subject: Re: [PATCH] crypto: aspeed - fix debug Kconfig guard in
 aspeed-hace-crypto.c
Message-ID: <axvriaOIG0zhMsew@gondor.apana.org.au>
References: <179635036578.74470.16637355587084242712@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179635036578.74470.16637355587084242712@163.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_042449_208074_2EB79D74 
X-CRM114-Status: GOOD (  12.20  )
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

On Fri, Dec 04, 2026 at 10:12:45AM +0800, Pengpeng Hou wrote:
> The Aspeed cipher debug macro tests an option that does not exist. The
> driver-wide CRYPTO_DEV_ASPEED_DEBUG option controls the corresponding
> diagnostics elsewhere in HACE.
> 
> Use that option here too. This changes the diagnostic path, not the
> cipher implementation.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 62f58b1637b7 ("crypto: aspeed - add HACE crypto driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> The original patch was prepared with Gemini. Codex assisted with this
> review and revision (Assisted-by: gpt 5).
> Built aspeed-hace-crypto.o on x86-64 with GCC 11.4 and W=1
> (CONFIG_CRYPTO_DEV_ASPEED=m, CONFIG_CRYPTO_DEV_ASPEED_DEBUG=y,
> CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO=y). No runtime or hardware test was
> performed.
> 
>  drivers/crypto/aspeed/aspeed-hace-crypto.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

