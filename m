Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA666606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 18:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QpMnXuBt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjLd0OGu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4P0wMeEwiRFzGJXDORWdgAoNaYPkFuNkbDqHxxHyrK8=; b=QpMnXuBtKgAEps
	yXahusKX16yjX3qsyRlU8vdxfXlQA+37VfoSF75hoG1LTpxaWGNRLEH/mtu+1/Odg6ukE7N+cZNdn
	vWBPjkrHvKALP+jjyUzz22nF37nS9AwWbHAF58KOe5fzShoHIihsvlWM6vQ0/Tr3mV3Z1z2OWX60h
	XWDEuM87ZOOUFgaUxqLFFVSkW9MlXNo0Asq3YVWt4DQ6Bw3Ue2Y0yV1mmjXHJyCvuuJa5ig1rTNIH
	Jye0xH1KYuSB8RZyUAliX2w7o1IvYlaNWxeAdZrrcPdSjodxcELXGa1zpNpNXCimb8fbGEFzlW3de
	9KG/twy2lfrzMnHvpHAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiyoC-00000006G5k-3IcY;
	Wed, 30 Dec 2026 18:54:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiyoA-00000006G4o-2elK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 18:53:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 19577619D3;
	Wed, 30 Dec 2026 18:53:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB211F000DD;
	Wed, 30 Dec 2026 18:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656837;
	bh=4P0wMeEwiRFzGJXDORWdgAoNaYPkFuNkbDqHxxHyrK8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GjLd0OGuQ6l0jb41ZVV66eLAKho/NfA7rk5ShthgAh5k4fgd6DUflPbj+uozTwgHl
	 wDwiR77wcLv5BbpZmNlY05n2ZOVBP0NF0k0TopKTdiInv2qBxUXVvF/5/Hs8nXLzv7
	 Zm8X4hgE4twRpekC5pxCAiirn489bHpd/I8mcKE8pxdOKDjqmrVtdrz3MTPIi1htuy
	 gbD4bvSp/6OKiyhvsTjHRySHLPJNml/B7Ks26DUZdKKys9+k1EjLfm8uzvAjdYKnwE
	 477DEQoiQyl4Gv5MWFl8qYSa1tPyIYMP02at/rhUP4Q4H+8YjeFhHAysnhryfJvhw6
	 zpOFmfELOb3bg==
Date: Wed, 30 Dec 2026 18:53:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Varshini Rajendran <varshini.rajendran@microchip.com>
Cc: Eugen Hristev <ehristev@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>, Claudiu Beznea
 <claudiu.beznea@tuxon.dev>, <linux-iio@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 0/2] iio: adc: at91-sama5d2_adc: buffer fixes for sama7
 devices
Message-ID: <20261230185348.1fc336b8@jic23-hlaptop>
In-Reply-To: <20261216120806.1636329-1-varshini.rajendran@microchip.com>
References: <20261216120806.1636329-1-varshini.rajendran@microchip.com>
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 17:38:04 +0530
Varshini Rajendran <varshini.rajendran@microchip.com> wrote:

> This series includes several fixes listed below for the IIO device -
> AT91 ADC. This is a series generated as a follow up for the discussion
> in the mail chain [1].
> 
> - Remove Touch mask activation for unsupported devices
> - Remove temperature for buffer capture
> - Fix the corresponding xlate to get channel number for temperature
>   channel
> 
> 
> [1] https://lore.kernel.org/lkml/b9f6771b-17ad-4e0c-b7bd-ea8d2d475932@microchip.com/

I took a look and have nothing to add to Andy's comments.
Hopefully one of the folk in CC who are more familiar with these parts and
drivers than I am can also take a look.

Thanks,

Jonathan

> 
> 
> Varshini Rajendran (2):
>   iio: adc: at91-sama5d2_adc: skip the touch mask for unsupported
>     devices
>   iio: adc: at91-sama5d2_adc: do not expose the temperature channel to
>     buffers
> 
>  drivers/iio/adc/at91-sama5d2_adc.c | 36 ++++++++++++++++++++++++------
>  1 file changed, 29 insertions(+), 7 deletions(-)
> 
> 
> base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c


