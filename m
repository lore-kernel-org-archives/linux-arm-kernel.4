Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D28606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cjxwOdWY;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Gs1SlSs8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:In-Reply-To:Subject:Cc:To:Message-ID:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kL10wIXpGOj5A0rYmFh0BMfhNWRb8m9D3THJ1F8Y6T8=; b=cjxwOdWYTClJwO+ZbYl7dwUoXm
	lCMRwjl4uKo98HxDh+Ng4fl6qUP7btgzHUIm8/XorkvNIySv013ep7zgL0/4BQQXqs5KmVPwenmuN
	8RVjkg1GKG50Aranrhu7i5CE43Xb/i8veODPG6bpVd24Bcw6ygGuUJI8zAjzwtdzD2P1RnB9Nynit
	DVzsIsWJE9ENHM3KRP5buy0DGKxvuMakRSDTNA1ss8tddD8EHQ0Qn76W/rQKtOo33i+vo2kYroslW
	DyIaDEYJxILiaQecFCcQejJDGXXgCyNQOHdMnGZBfbQkcSFDlurI8xb6W5ccny/swCVFZNDUy7ymC
	hFJlRw2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaGJ-0000000EI12-0t7j;
	Thu, 10 Dec 2026 09:16:27 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaGG-0000000EI0N-34oH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:16:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Type:MIME-Version:References:
	In-Reply-To:Subject:Cc:To:Message-ID:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=kL10wIXpGOj5A0rYmFh0BMfhNWRb8m9D3THJ1F8Y6T8=; b=Gs1SlSs8N80OWxqSGXQCGv1oJ/
	zhGmxWkKrwDE63InhgvpD6y6Yj//ITWwxkX3zKqkPFV53lS9A4dHLTkiLRiM3z5sn5tNSrfDZ0LBd
	9a9mELlMUozxHpAgKOXSJJoSXbEjgNKfhLwqUluYYLVPTMQfcxHx35ZGjrpWYUrtHFEVFIBGKM+VJ
	lOcBOPyXGejSu0NwuEgTfqo0FmfTUEY4cQ68Nb5nkblp+yXXLw0iGdl+m5w2wvKeAT2tRZZASodqn
	C74WEsBAq+++NQe7LVPkdz1xBhCLQo9ym5A9SfkFeNC13ku/6fIuikZ9L6OwuqkPe4IMsV9aViCR0
	db8WHomw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbaG6-000QZx-2E;
	Thu, 10 Dec 2026 09:16:15 +0000
From: emfox@debian.org
Date: Thu, 10 Dec 2026 17:16:07 +0800
Message-ID: <0ba9bac6e03da2006cec7bc55a10f510@debian.org>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
	Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	linux-watchdog@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
In-Reply-To: <CAFr9PXn_ofCNYdMWqA731izLX4KmJH7i-yFSiZSxot2qRj_Jcg@mail.gmail.com>
References: <20261210085155.7-1-emfox@debian.org>
 <20261210085155.7-3-emfox@debian.org>
 <CAFr9PXn_ofCNYdMWqA731izLX4KmJH7i-yFSiZSxot2qRj_Jcg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_011624_776009_E145FD00 
X-CRM114-Status: UNSURE (   6.87  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

You are right, and the offsets line up exactly: 0x00 loads the counter,
0x10/0x14 are the two halves of the timeout, the block sits at +0x6000 in
both SoCs, and xtal_div2 on msc313e comes out to the same 12 MHz this one
counts at.  So it is the same watchdog rather than a second one.

I should have checked that before writing a new driver.  I had compared
against the reference code for USB and ethernet, found the registers did
not line up there, and then stopped looking for shared blocks instead of
comparing each one -- the watchdog never got compared against msc313e.

I will rewrite it as M7642 support in msc313e_wdt.c, adding the compatible
and a binding entry, and send a v2.

Thanks,
Emfox

