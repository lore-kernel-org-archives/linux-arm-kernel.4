Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12978606A691
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tANgHg60;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIZdVDFD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P0a2yeY/Wm6pcpzLmYwKd/NTkPIV5H1LtYOfw3Z36Vg=; b=tANgHg60DDaN7y
	3ThjaIVOl+xSgbrGyYWjTULV25+JlhDtbC8c96QvYgS9GIvBpggDviJDC2l3nTBLe30yeakzHtIRQ
	31pcogKNNqqkrggIl3iTPU97PM47KYSG/Q0heYw024Pzu+6PGwMlyo/B1Fe45YpNhuKMZCS0DG4/n
	xp0D6N4Ujslwfd/J1Yo2urZ9igMz4+QGRI7BxhLErPjOvqv7a/3qKUxxfWxR+AldqcljNzUGLnfsP
	QbRauDno62sU4RajJrEgFQ78DKZeCdUwt2oPkEPMtqeZi7t5IjpkjVhQjxvWYxa9xcrVcUdLHwANW
	x9AQZLQB99Y8qGbJvFyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidpF-00000004ZAV-3JxZ;
	Tue, 29 Dec 2026 20:29:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidpE-00000004ZAM-02dP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:29:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9346B61885;
	Tue, 29 Dec 2026 20:29:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 741431F000DA;
	Tue, 29 Dec 2026 20:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576178;
	bh=P0a2yeY/Wm6pcpzLmYwKd/NTkPIV5H1LtYOfw3Z36Vg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KIZdVDFDZW2c06WkVMH/5vmefhgn44cWiYIli+ovMNsMyrjMFw7bmuCrv2xjoQxEO
	 004Jcw2hY6ZGWvzYip2Tz8OvEAVCDEWY1Wd2VqQKPLqEd/sLWnnscalSjL/7prlwLW
	 jQalorRmPvBMBiszJzWmevCx1blknFfJEwgLhMxwFtdvCsaCvglPY8qnqQdz3QiA46
	 S9/Ac0/PrZII8xYTnQMv71WvNamJH1VVq66WbU7WT3wZqsovdZ/bkigHuQOxGg23NL
	 saPyF+AHNH0fdYTB3fuc/31AxOhyu97WQ3Ft1lSGXo1fHADkbQ1SMs6GNSf/Juo9WF
	 pnS9p3XcpFWyA==
Date: Tue, 29 Dec 2026 20:29:27 +0000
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
Message-ID: <20261229202927.5dde3940@jic23-hlaptop>
In-Reply-To: <20261220130240.77a0ec79@jic23-hlaptop>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
	<20261220130240.77a0ec79@jic23-hlaptop>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 13:02:40 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Sun, 20 Dec 2026 14:21:14 +0200
> Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:
> 
> > This series fixes a NULL pointer dereference when unregistering
> > unpopulated triggers and continues with a set of cleanups that move the
> > driver to firmware-agnostic property APIs and device-managed resources.  
> Series looks good to me. The question I had on the device properties
> thing was more for my own interest than something that is strictly
> necessary, though if you spin again for other feedback then add a note
> on that. Anyhow, will leave it on list for a little while to give time
> for other reviewers to take a final look.
> 
> Thanks,
> 
> Jonathan
> 

Applied to the testing branch of iio.git.  I'll rebase that on rc1
once it is available then push it out for linux-next to pick up.

In meantime any last minute comments are welcome!

Jonathan

