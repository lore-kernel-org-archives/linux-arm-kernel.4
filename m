Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D904606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zcDH4PHe;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Q+mL9DSO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wdC6y4/G0UfrrQopXt1mvuGPys4pV72RS40Cn64b+gU=; b=zcDH4PHewbe+WNfBTv7njI+/Xd
	uYVd7RIGc3aky69i2VWmGq0/7ZDXHjCdtROuHFwzjyDajIQLl1Oa2M9kRTx1Tj05A+S7SHngvQq5B
	UsuXVs1QfpRzokwOaVuMN2zHTzF4FSK4Y/Kc3jVtlcCYWeiMQxmdpTffvq1k93Qj8ddSbt0YCayW9
	AKDgd0TviyNwHeB4USk7eO06SPWKIl2PMBG+nmC4DH0UVB7bfGGP1fj5UOYOuAGdxejBiUWd/QexK
	i9m2BJe28ubDuzMRiWRf9QSQf/MJCmpj2Xr4mByAQk1LE38hy3hkaA54aLlwWpxLVCDpqLZd3HsCc
	VEy4hWuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbReS-0000000DTfE-1tGV;
	Thu, 10 Dec 2026 00:04:48 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbReP-0000000DTdp-46x5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:04:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796861080;
	bh=wdC6y4/G0UfrrQopXt1mvuGPys4pV72RS40Cn64b+gU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q+mL9DSO1EbNUDzhauP74UZKAV677mioqy8cjKuwH0qQbEA2zSZVDpr7m5/tWOiJR
	 gck3ZNpntgGa+LUP2U9papZ8R6gMx/kbF3Sv5JriOXH/vr37UkFumQ9H9qltpvHica
	 SJpbxT40LeimR/rpP7nZaowMldPfZDqy6IE5aey3t266s5R/qu426wdZiWb9cFluzn
	 H8D19KWHtq2XZwZ3PD2G54/WUhM14Sbf/wPpZBi4sc8llWTS/CCzsqCE5Y/QOhKj0y
	 XI4qckkzPyOODMIqHSP+8Gkyeg4Ikg52BvCi38qqsbNhrh24LKi8bSWEj0K/BmEVLR
	 IbT4y86hSxn3g==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id E637D6017F;
	Thu, 10 Dec 2026 08:04:39 +0800 (AWST)
Message-ID: <9ba4a2dd1e070230927eab0b18b9361364fff02b.camel@codeconstruct.com.au>
Subject: Re: [PATCH] ARM: dts: aspeed: clemente: Remove nct3018y rtc node
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Mike Hsieh <mike.quanta.115@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, Cosmo Chou
	 <cosmo.chou@quantatw.com>, Potin Lai <potin.lai@quantatw.com>, Mik Lin
	 <mik.lin@quantatw.com>, Mike Hsieh <Mike_Hsieh@quantatw.com>
Date: Thu, 10 Dec 2026 10:34:39 +1030
In-Reply-To: <20260831-clemente-remove-rtc-v1-1-84fc5787a6bb@quantatw.com>
References: <20260831-clemente-remove-rtc-v1-1-84fc5787a6bb@quantatw.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_160446_214294_4E222B0A 
X-CRM114-Status: UNSURE (   9.09  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

On Mon, 2026-08-31 at 21:47 +0800, Mike Hsieh wrote:
> The Clemente platform has a second source RTC chip (PCF85053A) that
> shares the same I2C address (0x6f) with the existing NCT3018Y.
>=20
> Remove the statically defined nct3018y RTC node from the device tree.
> The correct RTC driver will be dynamically detected and instantiated
> from userspace/early-init script at runtime.
>=20
> Signed-off-by: Mike Hsieh <mike_hsieh@quantatw.com>

Your S-o-B tag needs to match the address you sent the patch from.

Please fix.

Andrew

