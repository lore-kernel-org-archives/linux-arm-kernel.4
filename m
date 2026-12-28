Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A4F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PGFIkYfy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWZLa0uP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DApJh3P1ZK76njUJZmg1Ggzii8Rps+uV2y95R2TxVPA=; b=PGFIkYfyoUnSkcP0F6T62YRO6h
	5PlZ3D5V6ZlL69ZtqMkc6y7LIyM7YWbhKMh1zqeRJOrjOEpJN3LyphHsJ4jjTAmrs/CxU5kraVnvY
	nLwveitCkao+MXI1qQJC0GLT/CZwpHMsTlxdh4HxZX7OhzSewsHdMC4WzJ0tnetODEaIrkP2/Gwa9
	lfvE2uP4/npK3EIBP5fOHvX3dziPfgOX40OLa7r8Gh2gsmBjsDA14ICKvmnHsn3Eb1ZK40JUn2oJi
	Vjcw5ymRtXtjWMNsfxTGEOT2fSTHBwsqDmBzjeaUOBBbDsuFf4yL4i5foYeNSVl8N9SEU/Umjj9/9
	XG4JrXWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi82S-00000001uhz-3zXq;
	Mon, 28 Dec 2026 10:33:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi82R-00000001uhj-1Her
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:33:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B608A40A64;
	Mon, 28 Dec 2026 10:33:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C5E11F000D9;
	Mon, 28 Dec 2026 10:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453990;
	bh=DApJh3P1ZK76njUJZmg1Ggzii8Rps+uV2y95R2TxVPA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AWZLa0uP/93AKcFq3M8JrB2Otro7+8lV/+SBHYThkPtBoTZzFnNOR3Tq2FQfQBxY1
	 SQbobF69EqPMvtfME2Vf/r2sO3unZlTlfeKwyTtsZJmRKq2pMI6zA7d94P+HK12bIX
	 DbcZ+Zoa8p5vzJ2TcTPTkBFDDu7/U5RS7OIEDUXW6JK/HQG0OwPVoxuGw88VxtQeFC
	 4XMGkV/alSsoLf/5yFsBQeRJO+RUbS4JmUzfBfrh9darYGoeyYJsd87F9LgYR68izi
	 CPuKJCvVLyNH4SO7Lwe4yXrNHoNQL9K2ufnt0RJSVzwu+z/RW835bVjBFzogIfQvgM
	 jkDZvGejwLJpg==
Date: Mon, 28 Dec 2026 11:33:05 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Adil =?utf-8?Q?H=C3=BCsrev?= Tepe <tadilhusrev@gmail.com>
Cc: Sam Protsenko <joe.skb7@gmail.com>, 
	Alexey Klimov <alexey.klimov@linaro.org>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Chanwoo Choi <cw00.choi@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] clk: samsung: exynos850: keep APM RTC PCLK always on
Message-ID: <20261228-spiked-emotional-bloodhound-3ae6f0@quoll>
References: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com>
 <ed714090-fec9-48f2-9e17-545ffd33d962@kernel.org>
 <20261226195731.2164182-2-tadilhusrev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261226195731.2164182-2-tadilhusrev@gmail.com>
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

On Sat, Dec 26, 2026 at 10:57:31PM +0300, Adil H=C3=BCsrev Tepe wrote:
> On 25/12/2026 08:39, Krzysztof Kozlowski wrote:
> > So maybe clock should be taken by APM/ACPM device? Does the firmware
> > operate/needs the clock regardless of kernel driver?
>=20
> Yes -- the firmware needs it regardless of any kernel driver. The APM is
> a separate always-on microcontroller; it reads RTC CURTICCNT over APB
> from its own power-sequencing handler, which runs on coprocessor
> (WLBT/GNSS/CP/CHUB) power-up independently of the AP -- before any Linux
> driver has probed, and while the AP is suspended. The consumer is not a
> Linux device.
>

OK, this will wait for merge window to finish, though.

Best regards,
Krzysztof


