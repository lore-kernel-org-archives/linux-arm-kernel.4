Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A89606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3ughm803;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=t0rS821R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pKIchq/jg/TxTCjJffBhSW+n92cybcXMQJkcSAbipaA=; b=3ughm803bIKkx/UC/RLyZBDFMU
	FIb2+SSzQ0xNuMzmY4aVvOo1G8Cv99fMBCYKTvO/nA0hcx+QUpjhVy9bIYYMo8xkUFdne8+ErKGn2
	G+BbGYUB+BFdxYumsdQYKAIsn5X1nQZQo9oAu5vTQQUpe3NKyrIADth2CG1VEbV0ehuBVZzheFJbF
	I69R0UnltVdCYvjrz3bxsyIjckDB6DWtiZzhrvjFgdlt373ENi5Qy/uLip1//ENoSxThpAqlDjgxR
	q9I2+J1ZsGcL5bTOvs+7Jstn748lEQmEpkfh/V3ni2cdwyC26PPLCLyMMZvorGo59G6Q63wAlE7Np
	ZaXZbYWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjdS-0000000FGGP-3udr;
	Thu, 24 Dec 2026 14:17:38 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjdR-0000000FGFU-0Wgh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 14:17:38 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 127961A1BDF;
	Thu, 24 Dec 2026 14:17:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C79A2604ED;
	Thu, 24 Dec 2026 14:17:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 47F61102F1ED1;
	Thu, 24 Dec 2026 15:17:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798121853; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=pKIchq/jg/TxTCjJffBhSW+n92cybcXMQJkcSAbipaA=;
	b=t0rS821R2Ov96t/N4YpaMwatWLsq8AXr5n+Oez55CAvDI5mzcvEEKMSeSRZFhg1dzBSbF6
	MdNKMNb1VC9XUFLD7hO0Ij+AQVjyQuv/LM6Xxsz/PWqTOgpndTT/5vya1CTdyMCZX+nUqP
	MnqOd+um3UQQRYXHNDYDZ0lmEPpGj0f9Zt7juik2F+xwdTqp0Ehb1XLCCYGQRjYbM2hUO+
	4ZOVwJdenA57QZkwkK5iPBL8g0djEjFFxm+bh2JVvrGjm33hlk75E6jgQm9UMyQflGjftm
	dyDMMmz6acmVjHLBet7RtB+veZdPJri6tydJrsyDW4srb5d9fdotFuob8SSmPg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>,  Brian Masney <bmasney+clk@redhat.com>,
  Jerome Brunet <jbrunet+clk@baylibre.com>,  James Hogan
 <jhogan@kernel.org>,  Mike Turquette <mturquette@linaro.org>,  Michael
 Turquette <mturquette@baylibre.com>,  Krzysztof Kozlowski
 <krzk@kernel.org>,  Marek Szyprowski <m.szyprowski@samsung.com>,  Ulf
 Hansson <ulfh@kernel.org>,  Sergio Paracuellos
 <sergio.paracuellos@gmail.com>,  Heiko Stuebner <heiko@sntech.de>,  Neil
 Armstrong <neil.armstrong@linaro.org>,  Kevin Hilman
 <khilman@baylibre.com>,  Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>,  Jonathan Corbet <corbet@lwn.net>,
  Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>,  Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
  linux-clk@vger.kernel.org,  linux-kernel@vger.kernel.org,  Stephen Boyd
 <sboyd@codeaurora.org>,  linux-arm-kernel@lists.infradead.org,
  linux-rockchip@lists.infradead.org,  linux-amlogic@lists.infradead.org,
  linux-doc@vger.kernel.org
Subject: Re: [PATCH 9/9] clk: warn about pass-through clocks with recalc_rate()
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
	(Jerome Brunet's message of "Fri, 18 Dec 2026 20:05:15 +0100")
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
	<20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 15:17:27 +0100
Message-ID: <87bj6a4vbc.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_061737_318260_401EE406 
X-CRM114-Status: UNSURE (   7.79  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

> --- a/Documentation/driver-api/clk.rst
> +++ b/Documentation/driver-api/clk.rst

...

> +A clock without ``.recalc_rate`` runs at the rate of its parent, and a
> +rate request made to it is passed unchanged to the parent if the clock
> +has ``CLK_SET_RATE_PARENT``.

Isn't this colliding with the existing definition (clk-provider.h) which
recommends to initialize the clock rate to 0 if there is no
.recalc_rate? Maybe this kdoc shall be updated as well.

