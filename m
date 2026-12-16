Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4BA606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Iw/YeIW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBHlCA/Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Sjda/pzDHDeXqzitzvrXd5hkJXTC9bn/qctqJSPL5To=; b=2Iw/YeIWIK7jbweCk80lYdlq2g
	4N6h0yBeEGi1iDW9FGMebEXITAK4xdHlK/ySLCpBarw8PWP5Klt7mHxQPSm+4FafpslTgPFIrZTpg
	6+X3UfYcQm7Skkt9SFBDg0BV36mB8PWu6LQfEP9HX5IWkWYLqxpTVaLUuuUfeUmELylBiDw0RJBBK
	ErwATGsDCefQ2YBqwQ2g4SfVjXcBHPDl9u4+qWN6JPAk5T6eIkhZUMBrSzaxuEw8SGOf2noybAdm8
	qnmyQI4OAox1kmsrA6/CiG9E+9WHcxoE20iNz1RVziM9IzM2qLgiiuOitPrJQGv6YNsVgNKhYhpDq
	xqjtNsNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdv67-0000000Ezlz-2ZYq;
	Wed, 16 Dec 2026 19:55:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdv63-0000000EzlC-1KIu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 19:55:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7954D6111E;
	Wed, 16 Dec 2026 19:55:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394A41F00936;
	Wed, 16 Dec 2026 19:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450930;
	bh=Sjda/pzDHDeXqzitzvrXd5hkJXTC9bn/qctqJSPL5To=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VBHlCA/QUgyJRZUDYNrys4HR6TLrEPBmR5/j6ViKrChNxF/CruFVp0qbk+gdEiHOQ
	 1nyQSb43I0B1DibAtLOfZ1QCKw1JxEkyXuunJ2Wt86ySzafW5LmHTTizEPmlf/8031
	 Hpqz9yUr0JTxuhEVpgC8KdS6BxBwjn52I9MepcvePcexTitoRO2ORPVky9TU18bd9+
	 OXauWiU8AtZXJgoTLfiPmRGB0oM8TaYsiUEk4TXvnlY/QBQt3QutjoyalYfpLx3pLS
	 HsC/ccq8Ml7y0qZzqiYiK4nQ1d0OvfwUwmZ1DByK2OaQK+p7vcfk+gBWyJSAIvt52/
	 3oWzCJ/KPKd+g==
Date: Wed, 16 Dec 2026 11:55:26 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Cc: Corentin Labbe <clabbe.montjoie@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] crypto: sun8i-ce - add hmac(sha1) and hmac(sha256)
 support on H6/H616
Message-ID: <20261216195526.GD2008@quark>
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-hmac-v1-0-c8228105579b@gmail.com>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 06:34:24PM +0700, Woradorn Laodhanadhaworn wrote:
> This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
> Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.

Has this been tested with any specific kernel feature, with benchmark
results showing that it actually improves performance over the existing
optimized CPU-based code?  In almost every case this style of offload
driver has actually turned out to be slower, sometimes by a lot.

Also note that SHA-1 is very outdated and rarely used anymore.

- Eric

