Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE2C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 12:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FyYNpyL8;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=F2pHKbWL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hxrCQsSrbpXWBUwxDiYA0D8cGp4RGGYs4lMS6wK2dWQ=; b=FyYNpyL8WQY3Qc8pXonxFKY8SJ
	bP1o0vzwT+iKPFZUU5YqNvghU18Z8FciYDsKC0zBzN4XDAnk7yle3zcxrfrPoS7Ba3DSeEx17kewW
	XTQQcazaDxZ8GxZaM99SP9Ir8CiJbQZ6ziYyDDFuGtT7guuvJrd4AkGEDX2Wk5FF87NzUx3NRdWjD
	e853gY5O0oPXznDFAlXvx+CfzDpRuoLuMWOPOBqS7gcVkV+DM3FRIsDKdoB//UxaSGUXKsNKs43K7
	eRvBqcE5Lf1zaPUz+5O2MLXKxs5oj5tefMeh0Q311+4mR2AANQ1pfwV5J+JJwNL6ltMQhq1TOrwtd
	PQBzZ2Qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWd6-00000002Juz-1p9v;
	Fri, 18 Dec 2026 12:00:08 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWd2-00000002JqU-2xSt
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 12:00:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=hxrC
	QsSrbpXWBUwxDiYA0D8cGp4RGGYs4lMS6wK2dWQ=; b=F2pHKbWL5lqOQ5QEQy6N
	vcz5R/Rn+AfgUarjnPfNLqxw1wykwy+MrU4awXDRjF5b797wlliSKvjC4RY5RNIt
	bLa5N/gzSTfDDJvblNNh43WoYkYAe+6FKc4qeKMsunJmQxbxtWRrv2trBo1dBc4i
	ju874YJN6t7jIjreTw6UnVWEa1NYqNvJUdm1rlS/GORLZyTBoeaSRD/7n/JDh9MA
	mgMYdizBiRSWoNvH2iffOt0Lxs8UnF8DOp6GtX3HbNrep65pYNCeeRw+k0+0GKiJ
	jhipYDQSmr9nvsjpsF5h9kxX+GnyLDdb74u3/03pLTdtSNtwkb7ciLetOY+bKj/I
	/A==
Received: (qmail 291412 invoked from network); 18 Dec 2026 13:00:00 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 13:00:00 +0100
X-UD-Smtp-Session: l3s3148p1@+IReP+diwIoujnuQ
Date: Fri, 18 Dec 2026 13:00:00 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 0/8] I2C Mux per channel bus speed
Message-ID: <ayUgQIqpnEyC_993@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <ayTwdT_tktKzde8a@shikoro>
 <ayT0BLcnzMCeEt6T@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayT0BLcnzMCeEt6T@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_040005_060870_895FCC89 
X-CRM114-Status: UNSURE (   7.87  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> > I assume the drivers you changes (ltc and pca) have also been used in
> > this setup?
> 
> Yes, but with more focus on pca as we decided to go for that one.

Good, because the PCA changes are more intrusive.

Even better news, I just found out that one of my newer boards muxes an
I2C bus also with a PCA9544. So, I can actually test v14 then!


