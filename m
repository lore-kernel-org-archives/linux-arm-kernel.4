Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D2A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LfRGFMbp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4vm7SQC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3nEVCzBH+Z8NnCPhfW4GD/68FbNka+TNQ+a3AseYbNU=; b=LfRGFMbpp9Jtrp
	Q2GjENwq1Y4V1X7gJTwp8uIn7BnHJMQBvtu8Mo9uCOiOkxYHx2YBFS5Vea2rsPHNqUDF14Ur9/VG4
	vyTAXJgGW/xm915mmSLNtUk1Ahbf7crU4ifY5TdZmrNQxEvlrggz+KofeRZdFIDyYL7JbyLpUkLX1
	K3Ew4cUJdqpJOUKTHjf+itKTuFqcMG5SSsk2Mn2Elb5kShiLWpTYaVSKvg/KIvkJj3E1tgQa/WWLi
	BxQP0Ag9qm/0PujBkMKp5mA24yo2YazOS0knGyHlvYUJOr9otD1aGaIV8ceHX/lEus/ZxV06f7JyT
	VvbhHylz1qR6Fg/drTRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvbz-0000000A9eY-049u;
	Tue, 22 Dec 2026 08:52:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvbx-0000000A9eE-1diT
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:52:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2945C43890;
	Tue, 22 Dec 2026 08:52:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CEAF1F000D9;
	Tue, 22 Dec 2026 08:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929565;
	bh=3nEVCzBH+Z8NnCPhfW4GD/68FbNka+TNQ+a3AseYbNU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=J4vm7SQCEhPjzarDAbe//nkuFhicSXuL/X4n3ZvX/mIr25SyK7zr/C9knjSAdi5kt
	 h7EtcbpZRqyGUiUbfZ/xGHvF8BdsHv6bvnv5djJAOfKCv9PFFdQuCUmjmgmf62xJ9U
	 QIF9Ho4goc3deObbvhkEFz1RfmZysTh/K+sUyBNvz2ED72Lk0IXmzioHbUVReCGNKX
	 /cqyJzt189SOaHm/e98DCrvpFkq2mV5Q3huzlSrbMZ+PsnCb3+Mi+dSNZGkh+oIN24
	 EcJ31jDetjn+gkTT91s6DA1LrqmvXaHxoeify0Rv5kz0C3+By9ZFpwedwP5yxsVlf0
	 MTWHka79LrICg==
Message-ID: <3bd7d480-f6ca-4025-a5cc-25062bfa8b16@kernel.org>
Date: Tue, 22 Dec 2026 09:52:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v7 02/10] iio: trigger: document that
 iio_trigger_unregister() is not NULL-aware
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Andy Shevchenko <andriy.shevchenko@intel.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
 <20261220-at91-adc-v7-v7-2-9ef936d4e3d9@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261220-at91-adc-v7-v7-2-9ef936d4e3d9@gmail.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 20-Dec-26 13:21, Abdelnasser Hussein wrote:
> iio_trigger_unregister() dereferences its argument without a NULL check,
> so it must only be called for a trigger that was successfully registered.
> 
> Document this so that callers do not assume that unregistering an
> unallocated trigger is silently ignored.
> 
> Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
> ---

Makes sense.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts


