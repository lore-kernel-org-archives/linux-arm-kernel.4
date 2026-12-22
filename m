Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 225B1606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MvNlx6f6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYtl/0k6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MWD+yyaxWtKB/3HpWwXxkV4dVSSj6y2z1dhJNLrxM28=; b=MvNlx6f6Ftdfnj
	DunjOAKfH7ATWqdFm1GPnOPYvRBoUwlfyDXs8AbOCTmf+lLe9x4BArF5fBXjd0rikiNs87C8fDbFY
	OuvFyQsXthnyxn4YIS6uGoWva0SvFcyvNNDd49cFMX9pkYnG2Ey9J4iRLW7I3YFDog5TLX9ImoF6e
	XQ4Mq75+axCwIcomlUQtP8uDPMKDpLnK3ZguLDRBi4ULfhQ7HG4xamCygVQUH0Nplo7IYCnMsqJh6
	zxvtVBLZ+eTu3o4p9p4VVtKtXGslbzZ5mbsns7FbmoVQo5PKTrO7xI5TJUEIiByLgdB7r0c6CmV1S
	N2l3jWHZqltDqlV1xraQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvaK-0000000A9HU-10dK;
	Tue, 22 Dec 2026 08:51:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvaI-0000000A9HH-3r0J
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:51:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C02140128;
	Tue, 22 Dec 2026 08:51:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F085F1F000D9;
	Tue, 22 Dec 2026 08:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929462;
	bh=MWD+yyaxWtKB/3HpWwXxkV4dVSSj6y2z1dhJNLrxM28=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iYtl/0k6FhP47qmQz/X/pvj/J+GByJOQpEEWuOdw3FQlGjSf0DbgF0LVqZ7sDpNs5
	 RQeirRuo/FDqZNesYPDcinlvIzw93RiRorqnyHxO++Zv94Qlw1+egF0OaV+8pVtd/S
	 YrhN/glUvsSsLgdtV0uBlvB7d/YHQ7Agb04dUqzL/cP/JC0PYN5uCFnc0skYouhWkA
	 HEN2hgfMSADs+0WiIOGvEqPj2Yg6QcOClNWi69sN1Y4rlotCMH6KaLwrnNHlZMMHE6
	 Y9EwE1FHdgFviITL3x9B4usn2k5ykxzLy0k/N4RLA5wEubEZ2Moo+uUZY7YOJPhXky
	 W51kRe+CPR82w==
Message-ID: <bfd8df32-3209-4bd0-999f-e9b4fb3a370d@kernel.org>
Date: Tue, 22 Dec 2026 09:50:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v7 07/10] iio: adc: at91_adc: use local struct device
 pointer in probe
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
 <20261220-at91-adc-v7-v7-7-9ef936d4e3d9@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261220-at91-adc-v7-v7-7-9ef936d4e3d9@gmail.com>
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
> Convert the remaining &pdev->dev and &idev->dev uses in
> at91_adc_probe() to the local dev pointer, and pass sizeof(*st) to
> devm_iio_device_alloc().
> 
> The diagnostics that used &idev->dev now use dev: at this point idev has
> not been registered with iio_device_register() yet, so its &idev->dev is
> not the device that userspace sees, while dev is the parent platform
> device that probe() runs for.  Using dev unifies the device pointer used
> across probe().
> 
> While at it, reshape the devm_request_irq() calls.
> 
> Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts


