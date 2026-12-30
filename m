Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65B6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 04:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d2tQ9rg4;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=RWntPfDo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FotuoYCuKMzvp/DjUgTKlo8UeWq7JM8j0Y6rdgzhPtY=; b=d2tQ9rg4Lndb0R
	nkAW75dCYWC7Wpkhja32HwGs6634DLaaHc/u8aGqGndhZbrZnCVW/oQBs9IPMj8SOaiB0NTZfGaM9
	aehonv/03fRFMbJcHUZ7mK6b/cjjHHiUN92c8PvnPhbL4O7B+XlvIpM4fX5rTVuWtc37tt7LdbgFQ
	FJCDKkBAwNfJ0Rm7/1rXn8jL6tFMhQDcsz9l2bUiHvt6KINghVUs7BhuXOcpQT0XVafbBxrSkbA3Y
	57cM3J4a8irLThn+nsLAXpeS8A7YYn4Triu7+6oBNS06RRrkfBNpySlQ0pZAUmjT4lI7gB65rE6P0
	AZ4EJY9KyBNRSjojVdCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikuL-000000051L2-3nFC;
	Wed, 30 Dec 2026 04:03:25 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikuJ-000000051Ke-3325
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 04:03:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=FotuoYCuKMzvp/DjUgTKlo8UeWq7JM8j0Y6rdgzhPtY=; b=RWntPfDorFAXIjcxq/uJNOlPxT
	yXW2w047esV4eiJ+KwrOH3QfC26aI7hsCBM40HsJl0LQGGX3jMvsNKJ7xZ+eMzw4nxzR2Hqos0ZgO
	waduRUe9gF0CCmkBDXYixBYZxGYiaiJJZns4akoRdn5Cqfr406MqwE1SQDucmGCF+3lazf0bRx/ny
	0qTLgPHSZkTK8CooMiFtkJ72x2Tzdxs5t52uMWNwPktDcAwZIJ/LAKm2JZuX8hMxHrypj+csJ3yJt
	N/b4KdOZdXuxzdMqT/AxbsNqhqmKLbfI+hNB0HYpX43X1i35pzBTqm/fxWXCqpBr9UkKAlXeC6NgP
	LyKdAmBA==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xiku0-007U17-0j;
	Wed, 30 Dec 2026 04:03:04 +0000
From: Emfox Zhou <emfox@debian.org>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
    Guenter Roeck <linux@roeck-us.net>
Cc: Daniel Palmer <daniel@thingy.jp>,
    Romain Perier <romain.perier@gmail.com>,
    Rob Herring <robh@kernel.org>,
    Krzysztof Kozlowski <krzk+dt@kernel.org>,
    Conor Dooley <conor+dt@kernel.org>,
    linux-watchdog@vger.kernel.org,
    linux-arm-kernel@lists.infradead.org,
    devicetree@vger.kernel.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] watchdog: mstar: msc313e: add the M7642
Date: Wed, 30 Dec 2026 11:56:09 +0800
Message-ID: <1798602969.watchdog-withdraw.emfox@debian.org>
In-Reply-To: <20261210115236.7-1-emfox@debian.org>
References: <20261210115236.7-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_200323_773893_7CEECA83 
X-CRM114-Status: UNSURE (   8.48  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 19:52, Emfox Zhou wrote:
> v1 added a second driver for the M7642 watchdog. Daniel pointed out that
> it is the same block the MSC313e already uses, so v2 adds a compatible to
> that driver instead.

The M7642 DTS now uses the existing "mstar,msc313e-wdt" compatible directly,
and the ARCH_MSTAR Kconfig dependency is part of the DTS v4 series:

  https://lore.kernel.org/all/20261226145004.5-1-emfox@debian.org/

so I'm dropping this standalone watchdog series and will not send a v3.

Thanks,
Emfox

