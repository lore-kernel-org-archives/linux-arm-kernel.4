Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C06606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 18:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AlVxhl06;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEimTVUG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MhY3nqSE4ATENo3vgL6Z0arOxZ8e8Cq1HU3vZknGq6A=; b=AlVxhl06eGhLSFa6NTfCz0/HK5
	mVe6r2/KYCwkhoHh0PAgdSG3ivY3icY7+syDrk5k1n3VW6Bb3HucNk8CFyZHf98b1pqxzxoT1S5+X
	gKcVW05CeYIBMK5HoDcXs0U8+XwvVmSJdkUo4q04W4CY6qbFN3QYcR1hrhk0F1Ga7puwB5SaucJ98
	pxxstuocz+gqLdqEQoHSn3/PaVFVXhfQaJoT8XZbb56v2laGc56Qw7F7ZeuMc3CjzJPKBSHpb/7QT
	zrMUacvHZeCbx8APicmQjF250lkcHTegW/5oGPxxTZGowTnysr01HJ8NXxwnOsU9+C8m1dnJopKmv
	kq0twoOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSc3-000000094Ti-3H4U;
	Tue, 01 Dec 2026 18:29:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSc2-000000094Tc-2YSx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 18:29:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60D0943D75;
	Tue,  1 Dec 2026 18:29:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77B0A1F00893;
	Tue,  1 Dec 2026 18:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796149798;
	bh=MhY3nqSE4ATENo3vgL6Z0arOxZ8e8Cq1HU3vZknGq6A=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=LEimTVUGblTDWStSnK8d/2v0vJ8IRls6rsgiTHplLty93YCD2HK+TS5CG59DOhX/j
	 l7LPHhBx9zrvcBuILRazHOiKnCPs8dXcKClQwQyvX8G/1YNDIFIOoAqzYEkw3O2gto
	 C45FQ0OdHPBCfxSMDe3fDTIyPKGxyyhcZwJCIknu1AChKHATe6skYTRuw6yQx72Pdu
	 KEKPaqjX0ubN2ru7FWXvl/nd+SDzo58BMIiWKyKfeee2qQ7QhGwZQmbAcpFkPC+Iqk
	 wPObt/kkwsofu3OSg/GdO3DH+yy0RkvaZCZGxmAkjn3MSgqoNYmMuCxlUfHjW00dzt
	 BuKAYNennUt0g==
From: Thomas Gleixner <tglx@kernel.org>
To: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>,
 Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Fil Dunsky <filipp.dunsky@gmail.com>
Subject: Re: [PATCH v5 2/2] irqchip: Add Cortina Systems CS75xx peripheral
 interrupt controller
In-Reply-To: <20261120-cs75xx-intc-v5-2-f2be75c5e97c@gmail.com>
References: <20261120-cs75xx-intc-v5-0-f2be75c5e97c@gmail.com>
 <20261120-cs75xx-intc-v5-2-f2be75c5e97c@gmail.com>
Date: Tue, 01 Dec 2026 19:29:54 +0100
Message-ID: <87bj74q2fx.ffs@fw13>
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

On Fri, Nov 20 2026 at 20:24, Fil Dunsky via wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
>
> The timers, GPIO banks, I2C, MDIO, SPI and a few other low speed
> peripherals of the Cortina Systems CS75xx SoCs share a single GIC
> interrupt. A status register shows the level of the 15 sources and an
> enable register masks them; there is nothing to acknowledge, each source
> is cleared in its peripheral.
>
> Add a chained driver using a generic chip on a linear domain.
> The driver depends on OF and HAS_IOMEM and can be enabled independently
> of the CS75xx platform support.

My comments on V4 still apply.

