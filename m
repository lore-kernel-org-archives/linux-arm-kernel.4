Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BC2606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rY+3QhCF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/zvG+2+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EsQ0sigOEKPUYx3yhWt1CJnKWdBjUlCtqbS+rTZm5nM=; b=rY+3QhCFJjXLDd2Ba4TcFu072d
	1IoUo1++UiY59j/dB+XaNZJx+DSnsROUATBWtIS8iayJxx9hwAWxnkRBKUWyTln/2fJ83bURLufut
	K3ILcrY8skQSxiyDqLKVkCmh59xm5fAt6MVMl9LTrEKl+j/kuNr+qzkF3wrgJDfxeLk5TyTx1Kb40
	RpglsW4qeXYyuykdUuk1x3hAjd2qyoi4bDuldQ43xff0vB7bPX5dfcL7hRx/xAEIf+Piez7r5CnCU
	WawEwVU/0vKeLkg0lZrVj8dK0HiXJlH8uzH8TuYfbmsYwB/urvbk7+wRDeF29fTNMyV60lGMwRb0C
	rsHs2oaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtze-0000000EnLO-1Emn;
	Wed, 16 Dec 2026 18:44:50 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtzd-0000000EnKZ-0vns;
	Wed, 16 Dec 2026 18:44:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7A0A2623AB;
	Wed, 16 Dec 2026 18:44:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 569671F00936;
	Wed, 16 Dec 2026 18:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446688;
	bh=EsQ0sigOEKPUYx3yhWt1CJnKWdBjUlCtqbS+rTZm5nM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b/zvG+2+8S040WRrmw5vC+yLJN0bMf0IvMxA2dwuwuCSeCkwuGYhlUPZ1WXx0I+By
	 ILK/Mvtf6x6w2JKvVqnTxv/O9+kXE0f6OJJx/x/xhRqMr5I/dfD8MIXoaTfm2Q0G7Z
	 PUAElFVgX4W1nKtTmFz1DDgjlJt4zt36ESFnp6XW0W+uwGbJYznP5UqUtY5J/nqZdd
	 ffg119/tDJbx6dV5HKi7NIr5NjmnQITpa9d3i9puJvvV3pMRAFgAsl4yLvzTTtjC0x
	 FH/V4Jius5fm5cBzag4ZfRpMqt2Ou1XY/rT27RNx0w0iCp8r2LiAlEKlnE9Mf+JDhE
	 w+ZgT1cNCe0Eg==
Date: Wed, 16 Dec 2026 18:44:43 +0000
From: Conor Dooley <conor@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: arm: rockchip: Add YourLand CodeBook
Message-ID: <20261216-preset-alkalize-4de78c11741b@spud>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
 <20261216135757.2179563-3-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="sQ5jbqH1/7B+Uc0d"
Content-Disposition: inline
In-Reply-To: <20261216135757.2179563-3-weihong.guan@gmail.com>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--sQ5jbqH1/7B+Uc0d
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

pw-bot: changes-requested
(cos of the vendor prefix)

--sQ5jbqH1/7B+Uc0d
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLcGwAKCRB4tDGHoIJi
0sZmAQDkjbTHDQn9tLjqMXTxJh7hIe0r//rMudkfvgY3XWeC1gEAm1Ap/kIwTnS9
Tent3RH+C56zkCUSr+4cvxDjwrSkkQw=
=Ygit
-----END PGP SIGNATURE-----

--sQ5jbqH1/7B+Uc0d--

