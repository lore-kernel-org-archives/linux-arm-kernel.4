Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC75606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 23:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NaccDveq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDMY5rux
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SNNet53TzYJ0rPXrtA13jTr02nf7jTFqNfg0NzPRSd8=; b=NaccDveqii3zPt
	BxMGWeTWhrzJjSpCuKjBqF7qRu26BBr0UBUmcK7AlprKHqCio1dV4/fJKfp3DyDpXBcYHtSizKFp6
	NDcdQv7gXE+ZC0d7yJiybbGjzmD4zHB7N/yEuS/Xuo/wt7TS4AxpdJYhFQW5nv824arfTQrP2xTdg
	Eink6M3mDfUC0ykJZNpb8JmVxs+izt6CVhZzORg/vWu518Kj1Fsd0Ke6F1eceiRM1JAKZwtbg61dV
	2VbAZHuGhXX5Iw14aWAgztTGgIDjTnpifB3Mogh9+CUoM9S55VM6nImn6KiM3NQJD9YxebFeuRjTV
	wP8wrmZpTW29Af/Z97CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZzcB-000000031dO-2luJ;
	Sat, 05 Dec 2026 23:56:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZzcA-000000031d1-2Vkp
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 23:56:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B8E10601CB;
	Sat,  5 Dec 2026 23:56:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EF0E1F00A07;
	Sat,  5 Dec 2026 23:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796514985;
	bh=SNNet53TzYJ0rPXrtA13jTr02nf7jTFqNfg0NzPRSd8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kDMY5ruxXwyL8/o1bcoes2Z98AYSBoR23c00p0/OF5/M7eTgbdyQcGpuiTHF6N4Cb
	 h1QZ0dV2d4SDgdprtNzBFNZPMDi9kLRRxDIbRnuujcR0qAMsqkVaNILiNNzzjuLdE0
	 J/n6sXuYznC67NQAgXwTPfA8gdgDQJP4GF2ZODejGTLlsdhPtACeHhTbVnwvgYZlMM
	 DmHK8oDgdLa002wsiHsVrLU6RII+5n4qDLiQUfLV+fb/0b9OY7yGpK350+XqNnGALq
	 T30L2CMOcW8KjUtuMdDez7Siy7yeF1rcSZEzKOfAgHhYNWCwHqrARZYvJeJuCoNcxI
	 WkrIiZSk3X/oA==
Date: Sat, 5 Dec 2026 23:56:20 +0000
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
Message-ID: <20261205235620.07b711f1@jic23-hlaptop>
In-Reply-To: <20261202070458.87970-1-varshini.rajendran@microchip.com>
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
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

On Wed, 2 Dec 2026 12:34:38 +0530
Varshini Rajendran <varshini.rajendran@microchip.com> wrote:

I looked through the bits that are IIO related and all fine other
than the sashiko feedback.

I'll mark the series as needing revisions in patchwork but that
doesn't stop me picking it up if you reply with why sashiko is
wrong this time.  It is getting ever better, but still makes
mistakes from time to time!

Jonathan

