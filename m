Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DAB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 21:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xxCwXHin;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=drKtmZU4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BsKGid+dYybKkuMxoT+h+jwWTrDhvySmRGJFnnUVK70=; b=xxCwXHinAOE35rRuWWUv0RGJ89
	cM0T34qI9Xs7dlur8nc8c+m8+H8HcLXvp3hsTKEU7rPS9NVXs0wkj68u4Q/zWJOWvsj4fmxgEpjJo
	HC0cTyPc9MArIbUATphK2qbM5HblAXH08O70wiM4N34obrsLrC3dij7KLntp4Iqw45113vdHRkD3F
	iy02IDjmp4IDYCt28Lwqjbqz+wJBb259iWmY3+IzIKfFY+XayDb1Y6pJMDmY0O6b/wMpkbvpIotvz
	SFi0u+lwQL20t/v43yeI/rsa7yw3pquQ1RvcxJ1VvfRsq8ht9/xE0mYOD42u3iGjsOIlihFqm90AF
	jaBkJaeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xda87-0000000Beu4-1PCG;
	Tue, 15 Dec 2026 21:32:15 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xda84-0000000Betb-2tuJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 21:32:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=BsKG
	id+dYybKkuMxoT+h+jwWTrDhvySmRGJFnnUVK70=; b=drKtmZU4vSVOx9qvX0tr
	oU1WJXI1juiRM2TQ7rWQW2Tt7LENJ/r34cC5GN4F8ZBvEu3l/Omkiq67O9MOWO67
	9sY2aXKij7ODZ9sQCs9BIxcpypSRJ30at9/Eo5YbuY/7KcDcu3VKcboTfkex8M7F
	5E9Q/If80+LeCtH6mp4OlFg70TiK6VdUE1QqVbkEM8L9low5Wtdq25jcUTXTotn1
	GTMi7IpgN+0DTaGasvvAikUr7GJC2bKWC0onAlFp38atVs6R/xNgVHN7cHvFHPWc
	gx5t3ofK2ACtrxQroj60kXfFHwF3vE8univYqwk36qhQ13K9CPkG26DiO2b2KEDN
	OQ==
Received: (qmail 778130 invoked from network); 15 Dec 2026 22:32:10 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 15 Dec 2026 22:32:10 +0100
X-UD-Smtp-Session: l3s3148p1@gIwM5LJiPLQujnuH
Date: Tue, 15 Dec 2026 22:32:09 +0100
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
Message-ID: <ayGx2ThOTEi75Ubq@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-2-778a12cfe93b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261015-i2c-mux-v13-2-778a12cfe93b@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_133213_021581_BAA3E57E 
X-CRM114-Status: UNSURE (   8.00  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> +#define I2C_MUX_IDLE_AS_IS      (-1)
> +#define I2C_MUX_IDLE_DISCONNECT (-2)
> +#define I2C_MUX_IDLE_UNKNOWN	(-3)

Very minor: my gut feeling tells me that I2C_MUX_IDLE_UNKNOWN should be
-1 to ease debugging. If the default value is -1 / 0xffffffff, then we
can see easier when states move away from the default value. Also, if we
add more items in the future, the default value is not somewhere in the
middle then.


