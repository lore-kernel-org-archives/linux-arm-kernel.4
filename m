Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D92606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 21:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=brE6hiTb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGDpIRA/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b3/EEntT4yJZD1HeB3Ea8x/xRx+QmGITzWZCHp9+DSI=; b=brE6hiTbJLvZpi101GBJ1LM9kQ
	1MPcQatUVeUl4OZSNicF8lDnNQ7R4ciEEz52bKQxSWORZh9kyNWr0DnaNaQG7OZ9dO2JXfmcVyG6N
	fqB6kJvH7WEeHCEYcwF/bNPRe4FXxAnEjV2C7VZ2FTlGoOpOYqHgHiT15lSvCVsJMEeDHtv+ZswPl
	n1J4Pl8FJNSsF4/M0VxZKlLwPEQ8aTXizZMhX6NgE/5Iv6fQXcAT+v7e0yZApCMFxTs/zqy9KPdzj
	Qw8wGkrcnDWGJJ5s5klcn/qsEb4dR336nHJlZdiFIYq7pUnwY7dVmgf/Mmsa0zuSSb8CaTmFL0DJj
	ctY1M67A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Fz-0000000Bb7H-0wMj;
	Tue, 22 Dec 2026 21:18:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Fy-0000000Bb7A-0LMx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 21:18:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 806D844960;
	Tue, 22 Dec 2026 21:18:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC4AF1F000DB;
	Tue, 22 Dec 2026 21:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974329;
	bh=b3/EEntT4yJZD1HeB3Ea8x/xRx+QmGITzWZCHp9+DSI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GGDpIRA/XHssYmexy1xuYrPSkC2gRFlZO3g9JipE6H3ZZElqR0Robam/k0yjx7qJY
	 /qjlBGIcw0lz88jl2sl5FTA+j8hQolcyLdOfT6MHB1xdeb4PlOahwg6dIFPMeD+728
	 RXKcpmOA53/oWbOD37u8Tk/kVpXxEW/98qABWIUtNUU2vOGRixpF8BAEyvP/dyAnqN
	 EdDK774dbccZEcPGUIbhRJSMR4UH3WLh47VXS+DfsfunIg2CC4oXIZczsLwgLLtL8A
	 zuJ+oMGC1BjL5HDKkfJMOJ4dUrz3ak+KlkPvft1ionjCAzx+g6HIB0WJ3BOR5p7z9D
	 SDfOa1k+z0pBw==
Date: Tue, 22 Dec 2026 21:18:47 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>, Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/7] crypto: mxs-dcp - Keep the state of a hash in the
 request
Message-ID: <20261222211847.GC1103432@google.com>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
 <20261220190011.313877-7-tomaspaukrt@email.cz>
 <20261220194742.GA6798@quark>
 <1L5.Zr0R.1Vp80ygTzAJ.1hABmf@seznam.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1L5.Zr0R.1Vp80ygTzAJ.1hABmf@seznam.cz>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 06:42:01AM +0100, Tomas Paukrt wrote:
> Hi Eric,
> 
> > This sounds quite critical!  How were these bugs not noticed before, and
> > why doesn't this commit have Fixes and 'Cc stable'?  And why isn't this
> > driver already marked BROKEN?
> 
> It needs a fairly specific situation to show up. You only get wrong
> digests when two or more hashes run at the same time and they are done
> step by step with init/update/final. The driver keeps the state
> between the steps in the hardware and in the tfm, so the hashes
> overwrite each other. A one-shot digest() is fine, and so is a single
> init/update/final sequence running alone, which is why the self-tests
> don't catch it. I only noticed it because I wrote a test module that
> runs several hashes in parallel and checks the results against the
> library.

Actually, the existing hash bugs are even worse than that:

- Concurrent one-shot digest() calls on the same tfm are broken too.
  dcp_sha_digest() calls dcp_sha_init(), which does memset(actx, 0, ...)
  and mutex_init(&actx->mutex) on the shared per-tfm context while
  another request may already be queued or running.  That corrupts
  actx->mutex, actx->fill, and actx->alg (zeroing actx->alg silently
  turns SHA-256 into SHA-1), and can also skip setting rctx->init.

- Even a single digest(), update(), final(), or finup() call in atomic
  or softirq context sleeps on mutex_lock(&actx->mutex).

- export()/import() copies struct dcp_async_ctx (including struct mutex)
  and omits the hardware state and sha_in_buf.

As for the self-tests in crypto/testmgr.c, they are primarily designed
to test the CPU-based code that actually matters, not drivers/crypto/
which is known to be buggy and must not be used anyway.  None of the
drivers/crypto/ authors has ever cared to improve the tests, AFAIK.

> Honestly, I don't think many people use the hashes from this driver.
> It's slower than software for small requests and for IPsec too.

Well, maybe just delete them then, and actually Cc stable on that.

- Eric

