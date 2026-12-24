Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC92606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 12:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CEXBMmHl;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fHsvtAFs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Content-Transfer-Encoding:Mime-Version:From:Cc:Subject:To:Message-Id:Date:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B3YqMgFIjnBFZmRItPqepDOisIf57nSLhPtT7IKUl0o=; b=CEXBMmHlL+HECz
	WNcVq4BLVinL5h2WgjUBb2gANngYFqQeU6uGMOwRVMVE/XPtmkk09jN5pXBdS+Vf86hKNKWS8pkvO
	ToSMUz3J2UmnK+b3OCJPAIYKWgbzKpdBvVqcAM2qs7RhXpPhU8bwwG8uIBf+fOE1gusHlQzqQ2l04
	BTEpgmDr8JuLA5ZfVMrkPnhDZSvseM5Z2essAgsrL/mQX4rCd0k7ZUQr8E02EzFdLKxrVbIzFczJ6
	snj4FRMv3lYOy25ndlDEQ8MPMjmVmr00OQ1H0OvbZa+utUL/oKrbAuzJ+nkvRtBbXqOdEChNopjMQ
	eFJ82mRca9uz38y2iO8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghew-0000000F1og-2tw4;
	Thu, 24 Dec 2026 12:11:02 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghet-0000000F1ny-0vX0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 12:11:01 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C5C70C0D61A;
	Thu, 24 Dec 2026 12:10:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8847B604ED;
	Thu, 24 Dec 2026 12:10:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 65F6D103C13C8;
	Thu, 24 Dec 2026 13:10:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798114254; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=B3YqMgFIjnBFZmRItPqepDOisIf57nSLhPtT7IKUl0o=;
	b=fHsvtAFsg66XWJdnNSV1Ndp4W7TUy7mprqIEDv5c4weqLuPSant/OU7HJubVVPS79DecOO
	dK9qULnQl/w9tPzMqubq2o4xHAh/1aoNop5/xC0Xy1C9JN/FJWJsI42vGWmQ+gIHvGKAp8
	gMiH7VuEmJXabvZax+SqjVrNYlvycGHi8W6RmzqgTBhAiHEw31NZvguux0F1YIaaUMEai6
	4gOVWoZnQ7c2XY93Nja+I00pNpQEY67SA0x9Sl/8tgBi2RcqBAOLmk1WK/H9A2nLAyqoJQ
	8l+Zydi2tgiCkAwWbxOzue8mPkLn3QjDebsldWvTLCWh8rP7z4Bxb5rNJw7WzQ==
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 13:10:47 +0100
Message-Id: <DNSYAXUFVX3H.3VID7KTMYRQDV@bootlin.com>
To: "Vant0m" <vantom@protonmail.ch>, "Daniel Bozeman" <daniel@orb.net>
Subject: Re: [PATCH 1/2] pmdomain/rockchip: skip QoS operations for
 idle-only domains
Cc: "Jonas Karlman" <jonas@kwiboo.se>, "Shawn Lin"
 <shawn.lin@rock-chips.com>, "finley.xiao@rock-chips.com"
 <finley.xiao@rock-chips.com>, "Ulf Hansson" <ulfh@kernel.org>, "Heiko
 Stuebner" <heiko@sntech.de>, =?utf-8?q?Alexis_Lothor=C3=A9?=
 <alexis.lothore@bootlin.com>, "linux-pm@vger.kernel.org"
 <linux-pm@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
From: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <G8-TLDaldDaTO-Pj_cGftoKbL9bUhh-e__rNgwAlmWy84F9ns8v3MogyunVsnY5_wiv1O-9SuMzX8dUjJbZM6fuvhrNhClKBcxgygxM0w9o=@protonmail.ch>
In-Reply-To: <G8-TLDaldDaTO-Pj_cGftoKbL9bUhh-e__rNgwAlmWy84F9ns8v3MogyunVsnY5_wiv1O-9SuMzX8dUjJbZM6fuvhrNhClKBcxgygxM0w9o=@protonmail.ch>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_041059_479218_80A7063F 
X-CRM114-Status: GOOD (  15.21  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On Tue Dec 8, 2026 at 6:11 PM CET, Vant0m wrote:
> Hi Daniel, all,
>
> On Tue, 28 Apr 2026 01:32:17 +0000, Daniel Bozeman wrote:

[...]

> Alexis Lothor=C3=A9 (Cc'ed) reported the same fault on v7.3.5 in November=
:
> https://lore.kernel.org/linux-rockchip/DN1SU0VCVFX6.IMNIIA3I6N4E@bootlin.=
com/

Thanks Sylvain for including me in this thread, I definitely missed it
when investigating this issue.

[...]

> I don't know which of patch 1 and Jonas's change is the better fix;
> that is for you to judge. I mostly wanted to say that a Zero2 with
> the mainline DT now needs one of them, and that both work here. If a
> new version comes, I'll gladly test it on both boards: after the last
> few weeks, they are used to it.

Same as Sylvain, this issue has been bothering me for many months, so
I'd be very glad to see a fix merged for this issue, as it currently
completely prevents my platform from booting.

I just pulled linux-7.4.y and tested both:
- the two original patches from this thread
- the small GENPD_FLAG_NO_STAY_ON tuning from Jonas (+ the additional
  continue on EPROBE_DEFER from Daniel, otherwise I get the same crash)

And both versions allow me to:
- boot my nanopi-zero2 successfully
- make a USB wireless adapter probe and connect to my home router

So for either one solution or the other, on top of Linux 7.4.0:

Tested-by: Alexis Lothor=C3=A9 <alexis.lothore@bootlin.com>

Thanks, and merry end of year,
Alexis

> For both patches, as rebased on v7.3.7:
> Tested-by: Sylvain LE FLOCH <vantom@protonmail.ch>
>
> Thanks,
> Sylvain

--=20
Alexis Lothor=C3=A9, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


