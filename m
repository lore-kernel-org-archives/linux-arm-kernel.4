Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74236606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 13:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wU1uZy7V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rgqr3Qpo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bFak4C1xNQ5klBigdpmIfjYDS9wmpSLItr2M/7vX4eY=; b=wU1uZy7VVhUzk5
	Gy1hjavFP5mQxpS9SwdwMbvCbSt+H2Vu7iMNE9773jSil36XLO8Wqa9xwSAu/FP0lV/+CDd3rX4jw
	bH/2jKrkcpb9I+8vUAQ8O1CXI2//EZljF0QxE6f1BsBeibVh77nUM4j7WbSJAK+8QlrZGD9xdt17I
	qVZNU4iC3o8qNpmt+cYwxdnEOhLT2oO4bZZP+H0ImZfb0fQGwCMaApFzM0ExISjPE8rJ/q53Gio2l
	AHgS0yC2x3XFwPyrtiv+L61rCZtkZhoiQ8ho19xmPYOmD+zNrbunMfH/BOGrxbPtvCAcUF+4MBBly
	ngwad5/Ofkkljn0uaCWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGYx-00000006CrE-21VW;
	Sun, 20 Dec 2026 13:02:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGYv-00000006Cr7-3NOB
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 13:02:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D68FB601EF;
	Sun, 20 Dec 2026 13:02:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983651F000D9;
	Sun, 20 Dec 2026 13:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797771772;
	bh=bFak4C1xNQ5klBigdpmIfjYDS9wmpSLItr2M/7vX4eY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Rgqr3QporWaA9hyACHpimY60t66dzx2gzKhVVX6myiK1HPGcKhZNFtLo3wh9+SF1i
	 rHtSsabO6259okAPHfteR4X3TFZbFoVNHTxUCw8Aj5B1OGfWQCk0c9rFnnAYhifPu8
	 eORmsrsx3OouNgCL8rPDXoMmbaOv5WPf6dRN9uLefXHPf+tOzBLpsNPoJQDsTy9ice
	 +VZ5jsF7tq/HjDE4poUpcMxl8u8UsPeVKUQXUSuNtybTADEa7KJl/FqhRO4gPZpVdM
	 kMrUK5b9/chkbINLYRNZtFnpmpxUhfFomvYzM/2jivyo5u5wLAoKKPIJTv3yG+T9PA
	 xUJPBQrqK0PjA==
Date: Sun, 20 Dec 2026 13:02:40 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Nicolas Ferre
 <nicolas.ferre@microchip.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Maxime Ripard
 <mripard@kernel.org>, linux-iio@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, Joshua Crofts
 <crofts@kernel.org>, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v7 00/10] iio: adc: at91_adc: cleanups and
 device-managed resources
Message-ID: <20261220130240.77a0ec79@jic23-hlaptop>
In-Reply-To: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 14:21:14 +0200
Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

> This series fixes a NULL pointer dereference when unregistering
> unpopulated triggers and continues with a set of cleanups that move the
> driver to firmware-agnostic property APIs and device-managed resources.
Series looks good to me. The question I had on the device properties
thing was more for my own interest than something that is strictly
necessary, though if you spin again for other feedback then add a note
on that. Anyhow, will leave it on list for a little while to give time
for other reviewers to take a final look.

Thanks,

Jonathan

