Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAAF606A326
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 23:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I0L4RTxp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8YG5sLy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H9+Kn18jYhNu9FHx9TvJMQkRKyLf0AdhoZ4CEFkTVSw=; b=I0L4RTxpQMX3NU
	HmLE1dcJeog+KHUnuW8oXPzgaFGkDysN6lVh3Ori7r9wR/M107sXlnftE+p3wZeMPVD3keBTrxtWz
	/UP+CxMwvGvycMSSlGFaY82Qqk15sfMl4Tiwd0x0JHp0m8OS+UZDEb2H/pYsbpPC/desi25RoZNmG
	c2IVtbYskhk0vXgki6Y8/4OQSxO1PaxjnV2kOG0tcfB+Qg81zIoSvhTwlw0wx2GTFbOE721oA/oXI
	41uc/1ATtKJnldu6i8Cru9IJ3andOFGFYxnagfL0HPeCQm2554OaemeVVi3Z8Zgi16Q2aIimfbIIT
	G5OqpdQU2tATblOUHJew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXRot-00000001J7c-00Ee;
	Sat, 28 Nov 2026 23:27:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXRor-00000001J7W-48O6
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 23:27:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 40D0744898;
	Sat, 28 Nov 2026 23:27:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62F641F000C1;
	Sat, 28 Nov 2026 23:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795908421;
	bh=H9+Kn18jYhNu9FHx9TvJMQkRKyLf0AdhoZ4CEFkTVSw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=N8YG5sLyY75j1qN60EeJH3lz9fz6+VOUkGX+/qPCO4ATzP5rywtWHvW7YLPcZGo9b
	 YF68m5/oSG0TjNKr5w3fo/sfDBls1uZP9xr0TIBt4duI+Xp2BH1eFVdsXWJ40JRMic
	 Ba1N4lByGw3i5N9zhiV0oF7dlsnhbluxpY4Pm+uDVSgmhEYLLVLn4ua53EfRfdppuN
	 ZDuLzYRKcfGpAmqgx+5LHKnUmeIi1c61M2t6zuOSMwm33Y4p2iD8SBLy6oZw4x8dDN
	 PKokXopG5XfD5bra3Zdm0IfOZ6BXTb1EypB9trGCD5zCiy04xWS5mLLkFg3IUf8CV9
	 89G21+5SBsYBA==
Date: Sat, 28 Nov 2026 23:26:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: linux-iio@vger.kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
 andy@kernel.org, nicolas.ferre@microchip.com,
 alexandre.belloni@bootlin.com, claudiu.beznea@tuxon.dev,
 giorgitchankvetadze1997@gmail.com, amin.gattout@gmail.com,
 antoniu.miclaus@analog.com, gregkh@linuxfoundation.org, mripard@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/8] iio: adc: at91_adc: fix NULL trigger dereference
 and convert to devm
Message-ID: <20261128232651.472c3d37@jic23-hlaptop>
In-Reply-To: <20261123070101.53868-1-abdelnasserhussein11@gmail.com>
References: <20261123070101.53868-1-abdelnasserhussein11@gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 09:00:53 +0200
Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

> This series fixes a NULL pointer dereference during trigger teardown in
> at91_adc and modernizes the driver to use firmware-agnostic property
> APIs and device-managed (devm) resources.
> 
> When the "atmel,adc-use-external-triggers" property is omitted from the
> Device Tree, at91_adc_trigger_init() leaves external trigger slots in
> st->trig as NULL. Patch 1 provides a minimal fix in at91_adc for easy
> backporting to stable kernels, while the subsequent patches modernize
> the driver and convert it to devm_* APIs (removing the manual teardown
> code and the st->trig array altogether).

This needs information on what your base is for sashiko to figure out how
to apply it.
https://sashiko.dev/#/patchset/20261123070101.53868-1-abdelnasserhussein11%40gmail.com

Easiest path is use b4 to prepare the series and ask it to generate that stuff
for you.


Jonathan

