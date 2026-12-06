Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04108606A687
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 19:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=suoDfQhR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=enVKxG5p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AhZvO8Rq+HAio41DwDDJShPxOKTqyfxwjuXXn+S3k6E=; b=suoDfQhRF0QN64
	1qNW1n0Uxv/nKSaokLdf/EtHemox3xNtLvldy3tYQl49s03pYLMR2cJtftOJ1ztGOPlpcVb/HQss+
	dkGVr07pX2rGpU5YOCFiEdZ1P4NdPOJad8yxvKwtsKsxosouZWvReIJ2/k5dNoJLhsiwJyChCDwNp
	lPl5JdgytmgH34vaZWC4C78DMNunVsW9Wa4EsqiQOw1gFD28HjbCDw5/2MHPSRJMO1YawYQsI9h4L
	BhlvNHI/nhDGnvDvS9GlBw2m19nFLX0mOIlB9ncnGwfpvSGeyJspB2iPOBKdlYFsXggLuiErhNAio
	pLX8ziyii1EjjcaBLLSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHnZ-00000003z0s-1olN;
	Sun, 06 Dec 2026 19:21:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHnY-00000003z0m-48nE
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 19:21:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C4E440432;
	Sun,  6 Dec 2026 19:21:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62BAB1F0092B;
	Sun,  6 Dec 2026 19:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584884;
	bh=AhZvO8Rq+HAio41DwDDJShPxOKTqyfxwjuXXn+S3k6E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=enVKxG5p2RvGj/2HFJVNqAWQkIlasKL4mZFk46Ds9eC3fPI1FpHTtxsc1iw3CiaVQ
	 Ji7Bgq4yIFsMmiHZPTQKiaDXyTDFi7n8BriSIG0haJPep3v00vvEAX9QGAvadUeSEo
	 Hkvk5G2k5e8O0FCFwCMEFy8TwrEZs9yFxyHafOrIBkMhaQ5dal7Nw11WwOfowpz8Ok
	 7jsMPT90V7RFvfW/gpX+IKkI5f9T2pVw20ISl+nYB1Jdrun/cmGX2FuNtTSm2gbKmN
	 KrxToZ3S6UBMSPU7QYATgrer9RIKeBr+5wkCFUe94/kII4+0HTjBOiq71XbEaFjy2S
	 2vYUzt0eAKmQA==
Date: Sun, 6 Dec 2026 19:21:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Varshini Rajendran <varshini.rajendran@microchip.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Claudiu Beznea
 <claudiu.beznea@tuxon.dev>, Eugen Hristev <ehristev@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, "Nicolas Ferre" <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v7 00/18] Add thermal management support for sama7d65
Message-ID: <20261206192117.0803a931@jic23-hlaptop>
In-Reply-To: <20261205235620.07b711f1@jic23-hlaptop>
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
	<20261205235620.07b711f1@jic23-hlaptop>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 5 Dec 2026 23:56:20 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Wed, 2 Dec 2026 12:34:38 +0530
> Varshini Rajendran <varshini.rajendran@microchip.com> wrote:
> 
> I looked through the bits that are IIO related and all fine other
> than the sashiko feedback.
> 
> I'll mark the series as needing revisions in patchwork but that
> doesn't stop me picking it up if you reply with why sashiko is
> wrong this time.  It is getting ever better, but still makes
> mistakes from time to time!

Applied patches 1-8 to the testing branch of iio.git.
That means they are queued up for the next merge window and once
initial tests are done will be pushed out as the togreg branch
that linux-next picks up.

Thanks,

Jonathan

> 
> Jonathan
> 


