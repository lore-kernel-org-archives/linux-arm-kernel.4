Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1BC606B71C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s+TcJBCV;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=IQt2hJ7r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dYferVTo+Jtc1xrFHkd87Mm97SxdzZXueSdrzPgTmQ4=; b=s+TcJBCVgycvxoSNVWXACAgxnd
	h3Mc4EFcfi7PfkeVEs4AxG37OCQY2kkALfPDG4cGiL/TX4yvDjOlUCZC2Yd0UhFQPSNNg48wRbPZn
	gKpAYyF2miGtUvOthR2Z0Heo4FBJnIKrTY/KTLBwZabdXGUgN6iSkDAaPakWX00E47xz7gSXMxlsm
	VeRf5ACf3D5KyDlgO3lmSUahBd5omoC940k1R18MhsB9tajwxptCY23tBcYLaG8kxax4//rSmTfpA
	UeoyVoeS5Mt/qe4Z2ddhQ3A00hI0itIQc2OUp0YYJLXJhCHjiH0U6ZtMro7bCx6++O1UJZq3K5Pu7
	Wo25KJ5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmD5-0000000DN3Q-2GAT;
	Wed, 16 Dec 2026 10:26:11 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmD2-0000000DMzs-0kKB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:26:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=dYfe
	rVTo+Jtc1xrFHkd87Mm97SxdzZXueSdrzPgTmQ4=; b=IQt2hJ7rx6Xpyw8u1enA
	rvLtg/HD5V8ps17pzDt4NW/G/IgdBQ6n01EM0UdFsdJmbNV2hnucgScwvg3e4FDi
	xPxTVepYeEW1Y31tQgrCa7KKqubMCiF6ooHupF+IO+l2eIvfvq1PgGfEMhij0Gpd
	8+067uvqHHWBSmovnT5u9XMe0e1vx7zE0rEvkyOw2UekxUy9G1WEGSUJ3l900GDt
	MqFKloKc/gO5mHyZfvli+ydeylfbo0TBh95nfxkremNMFbs17iqTKfrLhqs4vrnt
	epu0bTCZD+WNPlQCEJhvNXpQYiiRmmo775bhQzcAv9bVZWCiD191PCryLtfkJ/FO
	gg==
Received: (qmail 1004775 invoked from network); 16 Dec 2026 11:26:03 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 11:26:03 +0100
X-UD-Smtp-Session: l3s3148p1@ot+us71i7J4ujnvj
Date: Wed, 16 Dec 2026 11:26:03 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 2/8] i2c: mux: add idle_state property to i2c_mux_core
Message-ID: <ayJnOxvoc3Jw1YXu@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-2-778a12cfe93b@gmail.com>
 <ayGx2ThOTEi75Ubq@shikoro>
 <ayJBCq0d8AGd9F_I@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayJBCq0d8AGd9F_I@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_022609_111148_41059D29 
X-CRM114-Status: UNSURE (   6.62  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> The reason for this choice is to remain reasonably consistent with
> MUX_IDLE_* in include/dt-bindings/mux/mux.h.

I see, makes sense.  But then, the default value should be something
like -65535? Otherwise, a new addition to the DT binding header will
break the above assumption.


