Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE908606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4rLYgeeK;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=itYf/Q5n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RiD/AmZiZTgQeyXCVGW+UDGNVY7loPgJaeYJmWwAdAU=; b=4rLYgeeKWzCzLA/5Tyqc+WDEY8
	XItHJUzFtY9VKXw3hMcVNo2T+tTn1trqJoTOO7NpG+fMtclpyYrt9hFC1usufUn3hj3eg4AyTPG33
	sqII8F5loVaW1ZpLdoiyIPgDShdkVRF9qKG3oPh4IV1ZoY8AmA7zsxWUcZmozfmlOBq/+XxWtMzUf
	j+XSobapQ6veMQheUuaX3CIv4Ju9PIv/3q4q8bxWUUJdNZyt3cHvPmA12MyU8ZdtrH/aEARgYNr3a
	3BWYD5uwXgqKJ3sSgp8w4XnEJGjPGV4VHPmY/+JzvotJyWOW0UBFo/9hc70t9OdkXQWqFtIHgdfHD
	+bjV51ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTUM-00000001e99-3aEW;
	Fri, 18 Dec 2026 08:38:54 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTUK-00000001e8K-0TBv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:38:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=RiD/
	AmZiZTgQeyXCVGW+UDGNVY7loPgJaeYJmWwAdAU=; b=itYf/Q5nU2ExTTB0k3W9
	Gw2xV1bEQ6x5YCG1e3K/HLu7VPcEstHdlJdT0Foat39twDHsyQ0hiQv3otYopizy
	Spchj8DX8xl1Wuq/jUFGnVP88A5uJ2DHLnk/lqoFKSILYafp9IDdBFDEEvr8typQ
	e3fERjCyacpZTl4Li+jnRJf2RtxyoDsci9mQi8FNowu9Bwh9NhDqnKMHZDolvW5J
	ZLUuMoCALQdLCcsd9uEw59TPR6X7iJKXFS2GSF7FRZu2/MZgky1J/LRqiMZpiOq1
	zEfV6SFLuHeTrCCg76on5kmrWKp6tdkN23VN3E79MfgbzYKGK9TFLCRncMggjaVk
	OA==
Received: (qmail 219669 invoked from network); 18 Dec 2026 09:38:50 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 09:38:50 +0100
X-UD-Smtp-Session: l3s3148p1@ijvrb+RiWuIujnuQ
Date: Fri, 18 Dec 2026 09:38:49 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 6/8] i2c: mux: ltc4306: set correct idle_state in
 i2c_mux_core
Message-ID: <ayTxGcMI3uA1T6lT@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-6-778a12cfe93b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261015-i2c-mux-v13-6-778a12cfe93b@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_003852_434719_73C75F77 
X-CRM114-Status: UNSURE (   6.64  )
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


> +	if (idle_disc)
> +		i2c_mux_set_idle_state(muxc, I2C_MUX_IDLE_DISCONNECT);
> +	else
> +		i2c_mux_set_idle_state(muxc, I2C_MUX_IDLE_AS_IS);
> +

Hmm, while here, what about renaming the variable to 'idle_dis' or even
'idle_disconnect'? An idle_disc is something else ;)


