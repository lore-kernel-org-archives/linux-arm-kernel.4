Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5CA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 05:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HoSCyuhi;
	dkim=pass (2048-bit key) header.d=dominikbrodowski.net header.i=@dominikbrodowski.net header.a=rsa-sha256 header.s=k36.isilmar-4 header.b=l5nhsW76
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v9QR9cLvPBntbtdwtS8O4MhjHPMcC6/WG2gVfEECYog=; b=HoSCyuhikhqE6/2bKPnazA9/3y
	xP2Xd9+jdIQVFxrKC0un7QiOlQNUbKE8nZgn6iu4iuAVeoe126YXstceZuDWrU18EhVSE+rhbB8Ao
	xscQEjvqJigkKrj0Jq4NXXAAQht4X7Tkz9XS/LOEwDhbOBxbrveoRkzMXuotavE2InwSQswsPW8f4
	8jqxUvuFwDoqF6U1SiZ1GVThtvzybsPNyh3VOtvGJN/VHtsUi94d/EbjovT/LKXfNnseWlKD5/9Xz
	fvzrvSf1mUj434RqrbZCkHVNW98gFMrZabjc0OxKzfOfn0FqBFZtDOIa/IIJBI707BuAs6Wmoymmp
	GqTy0NzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2wB-00000001ajI-2Hvu;
	Mon, 28 Dec 2026 05:06:23 +0000
Received: from isilmar-4.linta.de ([136.243.71.142])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2w7-00000001aiv-2UDm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 05:06:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dominikbrodowski.net;
	s=k36.isilmar-4; t=1798434373;
	bh=vWANxDHxmXYdrM5Tz1fh4HrDOcBp7pXwxNvhCaLMjPI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=l5nhsW76/6nvlVqNKdhTJ4IZMGEegY40sBiFjatRZ97tVzNd63ZrYCYHjXuCb8tUN
	 SpaRfO5CuZQENplMh3k3x9URqTAIa1iAHE6ft09UxoThZ5Els02H5kPdc6h3P9TAt8
	 L2MlxQ8EHXzC7kPMq90MpcFW918wu/7129XDWOpeofQvrmKINCC8pkCCuAbp+JC/wU
	 CQAUykAaGYVRGfx6z0qm+wZn41yaZE8fQkD+Ssi3QgNbThc4lVpg8yHZrVo+T8jIy9
	 buMRU13BcQhLI3s87zXnhsU5Ehb/VVA+N/xZ+tFcqW16v/XxHfr/Jp5rsjbcN3Xt42
	 mOKBDj5ftXILQ==
Received: from scops.dominikbrodowski.net (scops.brodo.linta [10.2.0.113])
	by isilmar-4.linta.de (Postfix) with ESMTPSA id F3A8D200ABC;
	Mon, 28 Dec 2026 05:06:12 +0000 (UTC)
Received: by scops.dominikbrodowski.net (Postfix, from userid 1000)
	id CC02996001; Mon, 28 Dec 2026 06:05:50 +0100 (CET)
Date: Mon, 28 Dec 2026 06:05:50 +0100
From: Dominik Brodowski <linux@dominikbrodowski.net>
To: xingjian.du97@gmail.com
Cc: Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Russell King <linux@armlinux.org.uk>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@kernel.org>, soc@kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] pcmcia: pxa2xx: update socket timing after every CPU
 frequency change
Message-ID: <azHuLlLvU9BIKRlk@scops.dominikbrodowski.net>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_210620_270308_22D41977 
X-CRM114-Status: GOOD (  12.47  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Sun, Dec 27, 2026 at 11:38:43PM -0500 schrieb Xingjian Du via B4 Relay:
> From: Xingjian Du <xingjian.du97@gmail.com>
> 
> pxa2xx_pcmcia_frequency_change() currently updates socket timings on
> CPUFREQ_PRECHANGE when speeding up and on CPUFREQ_POSTCHANGE when
> slowing down.
> 
> However, pxa2xx_pcmcia_set_timing() obtains the bus clock by calling
> clk_get_rate(skt->clk). During CPUFREQ_PRECHANGE, the clock transition
> has not happened yet, so clk_get_rate() still returns the old, slower
> frequency. That leaves the socket programmed with wait states calculated
> for the old clock, making the strobes too short once the faster clock
> takes effect.
> 
> Update the socket timings on CPUFREQ_POSTCHANGE for all frequency
> transitions so clk_get_rate() always reports the actual post-change
> memory clock rate.

Shouldn't pxa2xx_pcmcia_set_timing() be updated to make use of freqs->new
instead?

Best,
	Dominik

