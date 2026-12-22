Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9705606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EnzIDd76;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OItx9SfW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/Gc3wBnWmVgm2yUuDTBZtJ8wy8/H2tAYKzD1osLlCiU=; b=EnzIDd76F4Rw90
	ISHc7GhT6z7U166dTD/7nnok3KUijgwvmscsLpYyJwrG7Pf1COlihh/J9PJJTuRbzqvu6ggtXvHSj
	K7Vgk6DTrwT3mvzq6a1dlkP29rvqMcQf37S9xB5aNCtQKSn233HoSMvHI/FuVMohusqQa9axLGYQ7
	53kE3S8NEUm1o2lPOdLaX1e8PH/efgf1TSzA9Hbj5sX/whA+mM2TVz893oSAyb2Z038dAgpJQdQq9
	YFwp5xrMdMXsV58UZDhFyghZIdQptFcoyyQ/hUn8Wj8ll4TLTJigAzfsWydB+PkN+yGsyXZfXZV8s
	UUG28QaQyA/vxgA0UZmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvb8-0000000A9UO-2mAo;
	Tue, 22 Dec 2026 08:51:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvb7-0000000A9U9-1bLs
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:51:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D689D414F7;
	Tue, 22 Dec 2026 08:51:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7088B1F000D9;
	Tue, 22 Dec 2026 08:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929512;
	bh=/Gc3wBnWmVgm2yUuDTBZtJ8wy8/H2tAYKzD1osLlCiU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OItx9SfWQyCWXQfVWzGYzO4qXop8KDFd+0XsU362hjMUhkSg5JBvkDQQynBdgzkJK
	 ibRYEWOmFLZm+bvVHsjuMRhfTJURJCHbHxPLnRRv4wv7NueV6aakRKgJqIl+iJizrD
	 m25CQTRrNGvcYdMGkmn6yS1Momv+RlikhaTyNssNt50nZKVpE7nSZlVIrfCFpDVEvD
	 GScoa8V/sbM7tgOrn34Y8o2j1I49VjmAjUsxfVyTFkVlUTuHixLDWXocziTI/YXqf6
	 pKLERmTFygAcOUKWpWTCd/QyiUvK5/+zD5oayOe0955EUfGWN0E7FSdEjiOesAvsi/
	 MDDoEAzUQn6BQ==
Message-ID: <2bdcb382-6b26-49e3-9668-92ea5d8986bd@kernel.org>
Date: Tue, 22 Dec 2026 09:51:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v7 04/10] iio: adc: at91_adc: switch to
 device_get_match_data()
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
 <20261220-at91-adc-v7-v7-4-9ef936d4e3d9@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261220-at91-adc-v7-v7-4-9ef936d4e3d9@gmail.com>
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
> Use the firmware-agnostic device_get_match_data() instead of the
> OF-specific of_device_get_match_data() as a step towards migrating the
> driver from the of_* helpers to the unified device property APIs.
> 
> device_get_match_data() returns NULL when no match data is found, so
> reject that early with -ENODATA instead of dereferencing st->caps later
> in probe().
> 
> Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts


