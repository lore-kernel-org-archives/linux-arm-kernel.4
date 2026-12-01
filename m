Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6B4606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 18:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cKSM2hl0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GylihoyE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=75lFa/4fMKCWBZ6s5hE9e5wEBd3CUcQoCASonfGXRSs=; b=cKSM2hl08/8EiPyWlunpWIehCz
	rGGH2J0P32HtqvjJ2ZpzbLrbctdicjMLPWUSxM6uys+IcMbRvIr3kIPcT0sgpe8feeR+WB1YL8b0V
	NWKz48NkX1rBnAhOcGCXtb9i63PfFUK/3QD/MbA2MxHBYgLuldZU/s8UFCYt274yrERxQ4siqlAYo
	ZTB2hbYvSpCEU2P6GBDegX7PXl0Gsebce7eS7ko4O4DV8Y/ZivXjIoKzZHDc7XmvaEtjbbI1/cL6Y
	EtXYKJ7rg4fHZ36mAr6SH7LoeFjFVpXOcxxiRQAPjAyVO00zVPWVxqByjrcxlS9992kUzSE7Ov/Se
	g/bfgcFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSe2-000000094kB-0hEZ;
	Tue, 01 Dec 2026 18:32:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSe0-000000094jU-2QY3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 18:32:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3F1454109D;
	Tue,  1 Dec 2026 18:32:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A861F00893;
	Tue,  1 Dec 2026 18:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796149919;
	bh=75lFa/4fMKCWBZ6s5hE9e5wEBd3CUcQoCASonfGXRSs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=GylihoyEQodI8ndS0y9SHTS9T+XKWQpdI0SzTqqmB0grRmFJpxl89v4QGeQhbcesz
	 5wnFfxg9Ya6Yoc61YnjwK4Qpl1BmNuxKrGGAiYQTCIwGTeBNG9thCzskMdroTsNnRf
	 P8lRD2POQMOiZbS9anpd3GIawJjUC7zBAndGUsT9HTm/e9gMByOWptrn85RuqInOo5
	 BFDzoquadQfY8AG2T0MSxAkMzwTFu7e1lpEDv4bxzxuzvZX5hyKyNHUGkYksEwFART
	 dtgsCb/8EoJJtjrFrdc/oDQFnh9Obn34rBPZ7sH3A/8o6B7jcHF4MDbSocS9aDUuVN
	 4NLG9NlSZrJMQ==
From: Thomas Gleixner <tglx@kernel.org>
To: yogo.0917.sabu@gmail.com, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Radu Rendec <radu@rendec.net>, Daniel
 Lezcano <daniel.lezcano@kernel.org>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>, Adrian Hunter
 <adrian.hunter@intel.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Russell
 King <linux@armlinux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Alexandre
 Belloni <alexandre.belloni@bootlin.com>, Linus Walleij
 <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev
Subject: Re: [PATCH RFC v2 04/13] irqchip: add SiRF AT550 interrupt
 controller driver
In-Reply-To: <20261121-at550-rfc-v1-v2-4-b0309d0789b2@gmail.com>
References: <20261121-at550-rfc-v1-v2-0-b0309d0789b2@gmail.com>
 <20261121-at550-rfc-v1-v2-4-b0309d0789b2@gmail.com>
Date: Tue, 01 Dec 2026 19:31:56 +0100
Message-ID: <877bhsq2cj.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 21 2026 at 21:43, Yuugo Yoneda via wrote:
> From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
>
> Add an irqchip driver for the SiRF AT550 interrupt controller using
> IRQCHIP_DECLARE and a linear IRQ domain.
>
> Validate the chip ID register before touching mask/level registers, mask
> both 32-source banks during setup, route sources to IRQ while leaving
> DSP mask registers untouched, set IRQ_LEVEL on mapped descriptors, and
> bound the dispatch loop.

Most of my comments on v1 still apply.

