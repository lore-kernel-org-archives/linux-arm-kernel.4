Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864CD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 03:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g5QJQkIn;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Cg2sxPSP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ho+QkjHaOYlnst3sSgzUuHCSm1tGsKB4jKG36xKQ6n8=; b=g5QJQkInBrqf/C0+UW3tMj4yzf
	k2iTRZRpzlbx9YQHtK+xInalzBX+4hGN/jwKZxGwRdzdpYG19Lj0AMZS3lj1j4Qym7mW18hF/OE01
	dJuUqk1CcJOXtFvwkmpJi6O/3FG3H55/2duKcke4BjrBvpWiT017/qvw+xawMLgHPaRsE8IRdnZUj
	rQ6jkI4TJh3ROiHFRWkpHv6addvSRFs4dgTc/saSyHUGzvRr1iHT7JjCVl6pmEdJmIk8QV2PNEN2s
	8FlCNhXrG9zOvZ0HbY9Mv+J4FzD+zr9+RI6p1M6C7FoV2Gr/hyCPVb3g2zZEoV0CA1IwfDzSmqe4m
	oMncp/Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8Rs-0000000AnBl-1QqW;
	Wed, 09 Dec 2026 03:34:32 +0000
Received: from mail.alien8.de ([2a01:4f9:3051:3f93::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8Rp-0000000AnAj-0bxE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 03:34:30 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 051BB40E015B;
	Wed,  9 Dec 2026 03:34:25 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id MGC3-hwP5Cpl; Wed,  9 Dec 2026 03:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796787262; bh=Ho+QkjHaOYlnst3sSgzUuHCSm1tGsKB4jKG36xKQ6n8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Cg2sxPSP7Vnx/+ryn5T6aFVd7Hj4es+P4FZh7u6GVq3+nIPVg/+VUeIsyjWvzgKIs
	 XtsFSoURSYELd5GWkIfMN90lDCNPkp5hyFFQOopMhEOnTEO9nxRW2dTDKsJxQZhWLk
	 64kCgZAGG3ETcMbk+qgCKvcAYJBMEgqFWPkdwjAXNm435jCDT2KjTWI2NebC8G6BaY
	 RzAeACBALGzLjunci8dk7ktJZyh4gNI5iYxrk0vVqXdEAKihOwmPcr+bONlL1G5JIR
	 TBqyKjgS0rMoX9/sa1sp7k5aGCYJsI9ECz0jd4M1Q7Qad970w/4lMN2M56Z1g+VD8/
	 m+HDLdiOGw8CSM8mdkeNvMUsGMchaZvA9TjkM+Uits+C8oPd9z6ww8zzjjRcWY0uoL
	 A7w7+24R23YgjmfkpHiMp0v3B/3Pdy1ex6Jep4XTKXDH0/fQMDsIDUL13w/n1VnbR+
	 iFfUUlNhMqlYfs1CujzAsRV1OebaNp8inJx8rI8xYSSrketYUHbYUwqqNzowAijGJJ
	 S8gyHfnbLoYRP3vMft29hH/hZ3XU0gJojVOVcMurfTtqLVAh+eyEEeTfWnfTLp5Cs/
	 JYczzljFbidsDv3whpjdXyWxMFg2i8dvUqBUmwnv8M29LwXcgWcgjknNVfeNaJxCyK
	 rZXQ+xDotZILbrUl71D/dko8=
Received: from stx.tnic (108-77-136-24.lightspeed.sntcca.sbcglobal.net [108.77.136.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 49D1740E020D;
	Wed,  9 Dec 2026 03:34:07 +0000 (UTC)
Date: Tue, 8 Dec 2026 19:34:04 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>
Subject: Re: [PATCH v8 06/10] EDAC/aspeed: Allow reporting an error without
 an address
Message-ID: <20261209033404.GEaxjMLP_L8e9ufBKU@fat_crate.local>
References: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
 <20261205-edac-v8-6-8a27981a6053@aspeedtech.com>
 <20261206200701.GCaxXAZcRS625bMHbj@fat_crate.local>
 <TYZPR06MB792039B2F6A3AED7493B6E90F2552@TYZPR06MB7920.apcprd06.prod.outlook.com>
 <20261209023722.GCaxi-4slqb3HUxb3A@fat_crate.local>
 <TYZPR06MB792098CC108E0DF097D3C761F2552@TYZPR06MB7920.apcprd06.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <TYZPR06MB792098CC108E0DF097D3C761F2552@TYZPR06MB7920.apcprd06.prod.outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_193429_397166_954469B6 
X-CRM114-Status: GOOD (  15.15  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:49:39AM +0000, Ryan Chen wrote:
> Another is that count_rec() only sees the corrected count. With one
> corrected and one uncorrected error pending, rec_cnt and un_rec_cnt
> are both 1, so neither check fires and both get the same address,
> which is wrong for one of them.

Yes, they are but with the nested conditionals you're basically adding them
up:

	if (un_rec_cnt) {

		...

		if (rec_cnt) 

			here un_rec_cnt + rec_cnt >= 2.

Basically what you're doing below.

> that rule works if both kinds are counted together. I'd do it in
> one place that both interrupt handlers call:
> 
> 	if (mc->single_addr_reg && rec_cnt + un_rec_cnt > 1)
> 		/* report both kinds without an address */
> 
> so count_rec() and count_un_rec() stay as they are, and the AST2700
> handler has no conditionals of its own.

You can have conditionals if necessary - this is not speculation-sensitive
code to not have them. :)

My point is, it should be written clean and easy to parse for everyone
involved and for ease of maintenance.

But you get the idea, we are on the same page now. :)

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

