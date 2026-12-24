Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC646606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 13:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xOzXAC5N;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zpohAON6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eDERO0+plM97Ru/EvscMrfFpJVq/8J7zPbbty4xXhKA=; b=xOzXAC5N9NrPw1gzRxw47GGifY
	moQp7pvAhZrQ6eiezTQ81y+tdquEEZfwvOyOjkVGfn3LWiM3slSNz9pNXfrviDyiNh/DHEn5F1JJf
	K9A0rCAhS29cOLFoqgwlVKoBRf29aJQpMLOc8EVqNH/NEUapFbZ0NDhn4BoJ0E1AY6az4/Uo3j1PT
	ApUEVSHkNwDHUijFb7Z/qzlcTPoO8P+Lxj5JiemtvaR6y0SJ5TdGSum9JTCFryI1Vjt8BvarIaYZH
	n8ld7VZJJguwy+4lWX3tpTONFXwC4rsqtcmQ8z/r6Vc4CqTuhdv/f5F1zyj3YdxF3vtvgmTMD864/
	GZPFj0sQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjLa-0000000FEvY-2sjs;
	Thu, 24 Dec 2026 13:59:10 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjLX-0000000FEu9-02KB;
	Thu, 24 Dec 2026 13:59:08 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 084B04E41A33;
	Thu, 24 Dec 2026 13:59:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B626D604ED;
	Thu, 24 Dec 2026 13:59:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3204B103C12BD;
	Thu, 24 Dec 2026 14:58:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798120741; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=eDERO0+plM97Ru/EvscMrfFpJVq/8J7zPbbty4xXhKA=;
	b=zpohAON6vTm1C1yBxA3OgueTy9eV6iXlZ5O1s2YaTuV+uxYrnc+n1Rdx7YvCklazqqIVXB
	VEvN6nQEFOyuAFUe0I8/4T2YklGHEO+o9/u94QxjBv6Iuxujb1yfXWM2zb2PMeccFWsK6O
	n5/SyBu8MBKa57Fju7tS9/eKqimP7Ncpp2VQyrboMMp9+vATo/qaKK7T8zsGmwBnVHScq8
	PVhZb9pTwRPgZo3yUA0gHBQgTLJpxuo4NfgcecaVpgQi9/CQUzLxjzY/PXWPfafEZgTbC1
	deihlZuqOLlnBmh6J/nsuZdD6meRd6t82P3lLGMrcSMzjyTdn5KuohuWaAHuAA==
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
Subject: Re: [PATCH 4/9] clk: report a refused parent switch from
 clk_set_rate()
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-4-3c515a04a7f4@baylibre.com>
	(Jerome Brunet's message of "Fri, 18 Dec 2026 20:05:10 +0100")
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
	<20261218-clk-ccf-range-fixups-v1-4-3c515a04a7f4@baylibre.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 14:58:53 +0100
Message-ID: <87mrpu4w6a.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_055907_187267_D244B4C3 
X-CRM114-Status: GOOD (  12.72  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/2026 at 20:05:10 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:

> The hardware can refuse a parent switch during a rate change. In this
> case, clk_change_rate() continues as if the clock has the new parent,
> and clk_set_rate() returns 0. A failure of clk_pm_runtime_get() is also
> silent. In the two cases, the notifiers that got PRE_RATE_CHANGE get
> POST_RATE_CHANGE for a change that did not occur, or get no other event.
>
> Return the first error from clk_change_rate(). The clock that cannot
> change and the clocks below it get ABORT_RATE_CHANGE. The remaining part
> of the plan is still applied, and the rates are then recalculated.
>
> The parent that CLK_OPS_PARENT_ENABLE enables is now released before the
> clock is gated again. This has no effect on the hardware, because an
> enabled clock keeps its parent enabled.
>
> Fixes: 71472c0c06cf ("clk: add support for clock reparent on set_rate")
> Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

