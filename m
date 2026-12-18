Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B5D606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ajLfpw9o;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=FGWK1Ldn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d091zAbzOqkDtnVQ6AINl3szxJx8pSgsy6wZ1j7mZFk=; b=ajLfpw9ovlcZKfSBHF045sUynw
	PvgN0lvIn72b6yvayavgMq5DoSgzk0bV5GebTsNd6aZp3W/CtMSbQuK3suhyWHrtkcgbKSofa2Qee
	/sxOt0TS5YuHkIiigjNXiOC2SU+LkRpiBs6Jwf8qE/hO3h3k3tn73rbq0oYyeYfPo2vwhZS0jcph5
	wOb8AmguEy7lnrpAW94PeB+2zDYfb4KPe+AYYmiksmy/AImNHM77BHYXKksmBhIMrCKyQU1t1K8Ro
	oeWbezxbT3rHb2qLXPmSYZBPgK6YL2Kp9inqhzVaX0/yqfaKXD7T3gXRix3tlnvIZYQ7vJ7HcIPTc
	I5oeFHvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZG-00000001eol-0dzM;
	Fri, 18 Dec 2026 08:43:58 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZC-00000001emj-44DI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:43:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=d091
	zAbzOqkDtnVQ6AINl3szxJx8pSgsy6wZ1j7mZFk=; b=FGWK1LdniqxnSDR4Ge0c
	m2NdzXEPUGQPV9M+YE7IggMCsyBWxjNnPDSGCTCk/NSmVBtpbRL1r7QLuS2TuJ/0
	PMt2BFywFv3eFk8bDfqWySinAgyX74LVS3Hbgcw/NZeuulR0YxtDWp+7e8aV6Ru4
	eWuAX1pSm/o/vUpTO01iWyIHQ1xh91Xe09MuMh1mpDc5XgYxNQKocr7h1OEt0Zs4
	u6MYo4yjB85rGB6Uo7ttTmWg05Ct9rm4T5WeKaqJAWUVpDs4rdyu2nD+HpTCizAD
	543uFVQOwfCCoQM/sIg7thz5EAozvt+FI+B2ssMOrvRG2pJBA6BhPdBZSiLag3Br
	4A==
Received: (qmail 221378 invoked from network); 18 Dec 2026 09:43:52 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 18 Dec 2026 09:43:52 +0100
X-UD-Smtp-Session: l3s3148p1@mozzgeRiXswujnuQ
Date: Fri, 18 Dec 2026 09:43:52 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Folkesson <marcus.folkesson@gmail.com>
Cc: Michael Hennerich <michael.hennerich@analog.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13 7/8] docs: i2c: i2c-topology: add section about bus
 speed
Message-ID: <ayTySL3sl_u8J5Cj@shikoro>
References: <20261015-i2c-mux-v13-0-778a12cfe93b@gmail.com>
 <20261015-i2c-mux-v13-7-778a12cfe93b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261015-i2c-mux-v13-7-778a12cfe93b@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_004355_640995_6D8316B7 
X-CRM114-Status: UNSURE (   9.07  )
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


> +This is probably a bad topology ::

Can't we remove 'probably'?

> +
> +                     .----------. 400kHz .----------. 100kHz .--------.
> +    .--------.400kHz |   mux-   |--------|   mux-   |--------| dev D1 |
> +    |  root  |--+----|  locked  | 400kHz |  locked  |        '--------'
> +    '--------'  |    |  mux M1  |--.     |  mux M2  |
> +                |    '----------'  |     '----------'
> +                |  .--------.      |  .--------.
> +                '--| dev D3 |      '--| dev D2 |
> +                   '--------'         '--------'
> +

...

> +Supported controllers
> +---------------------
> +
> +Not all I2C controllers support setting the bus speed dynamically.
> +At the time of writing, the following controllers have support:
> +
> +============================   =============================================
> +i2c-davinci                    Supports dynamic bus speed
> +============================   =============================================

This list will be outdated soon. I'd rather add I2C_FUNC_DYNAMIC_SPEED
so it can be even checked at runtime.


