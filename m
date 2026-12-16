Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B992606A329
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rrFWSxDw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=JtuehkgH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/AZjXi1mF5LO4N8BdA4H8qyjVmwYCs6NOVLIh4qfW2I=; b=rrFWSxDwDLM8r8
	Y/z+70yKEGU5WRl6FGrF/n2y4mKDCxWEeGWN6IPey6TfrcGxaQdxQRpwQakeV3coF9E+4aMVg8yhd
	3Ybbu4kLGoUnxSREI8pKGMs/Qul+ihBoyfU4kyH3exTJcxgmeMiklGMaGbdLzNRCDxqJOWgHzz/h1
	3VNMuyiirMtijHps5GanaMPS+HSunbMkbEi6GNmQ/ZbMaAvimVshZi71kxJhxsIBa9LLRhgdC4AWU
	Hj3Ac57B7mmQhSUGyq3cHp9kl1yn8Ij8pkwPi8dqdzEenTsU+WiJpnIgniMuGZ0BhVl1YEBwz1l84
	7MaqJX6rGeeh7X4GMQVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduw0-0000000Eynz-21iD;
	Wed, 16 Dec 2026 19:45:08 +0000
Received: from sender-op-o15.zoho.eu ([136.143.169.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduvw-0000000EynG-1SnP;
	Wed, 16 Dec 2026 19:45:06 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797450263; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=HJHEUij/2Dus+qlAsx7+ROkiJHFxeA8bk+bX+Ef6IWkPqJKHgG+JG63uIlPphut4ZFf9Q25OSmQnE7Qm/ZeMsP4TlrGMQ1velDDFULXNdSC32Zip+U268I6xD9P56Xf0MFMS4isoJlm8Gy1NNKRy7Zslep3xV9zuXtraWnkJKEc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797450263; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=/AZjXi1mF5LO4N8BdA4H8qyjVmwYCs6NOVLIh4qfW2I=; 
	b=IyJLcR5kUZMS+V7CS9SirOLu8p8x2TLHYidfZrz+mz3TK3T+BuTNWcL0prmJxU2YZ/ADGB00wGBO5yxdiS8YPJwdpuSp39U5tHN5a3pk9FeFOHvE4A+9KLt7GIeXzCJzUiiRRB8Qg8/Pj0kyPNTVZQZyl7e9jpiXiqh09QiTzwQ=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=JtuehkgH6vXTGjlsaLfdzriP5hC1jbL4r7OADUKoVpnE+3tL1gV2xs08ILGkwUAdBH9dmnDas9dYSWQnMNWjOWQc+h2sfdkBbdGfTrFkb8Ja4rqkPQOTqo7XlQfXNQxCiuNnxOBNG321zbImxOmqIHoUkxZn23U18nD0YpaYzRo=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=/AZjXi1mF5LO4N8BdA4H8qyjVmwYCs6NOVLIh4qfW2I=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797450261950825.8685722420456;
	Wed, 16 Dec 2026 20:44:21 +0100 (CET)
Date: Wed, 16 Dec 2026 21:44:19 +0200
From: Igor Velkov <iav@iav.lv>
To: iav@iav.lv
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Thomas Gleixner <tglx@kernel.org>, linux-pm@vger.kernel.org, Maxime Chevallier <maxime.chevallier@bootlin.com>, Lukas Wunner <lukas@wunner.de>, "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Wei Fang <wei.fang@nxp.com>, =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, Paul Barker <paul@pbarker.dev>, Florian Fainelli <florian.fainelli@broadcom.com>, Doug Berger <opendmb@gmail.com>, Thangaraj Samynathan <Thangaraj.S@microchip.com>, Shenwei Wang <shenwei.wang@nxp.com>, Haoning Cheng <Haoning.CHENG@cn.bosch.com>, Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v12 0/5] net: phy: postpone PHY interrupts during sleep with MAC-managed PM
Message-ID: <20261216-214128-re-72cbf9ae@iav.lv>
In-Reply-To: <20261214-b4-phylib-mac-pm-irq-v3-v12-0-8fef3c4163a2@iav.lv>
References: <20261214-b4-phylib-mac-pm-irq-v3-v12-0-8fef3c4163a2@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_114504_665664_AEDDA529 
X-CRM114-Status: UNSURE (   9.31  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 21:06 +0000, Igor Velkov via B4 Relay wrote:
> Tested with v11 on net-next d61ae230f2f0; v10 on 7.4-rc5 gave the same
> results in longer series:
> - Helios64: without Wake-on-LAN, 5 of 5 s2idle cycles suspended and
>   resumed; with it, a magic packet woke the board 2 of 2, and under a
>   flood of magic packets a postponed packet aborted the suspend 5 of 5,
>   2 of them after the interface went down and up.

This misstates the test setup. The kernel carried downstream patches:
the Helios64 PHY interrupt in DT, and one that keeps the Rockchip GMAC
powered with Wake-on-LAN enabled, so the Helios64 WoL results were
taken with MDIO alive. Please drop v12; v13 will correct the texts and
rerun the tests without that patch.

> Not covered: closing or opening the interface while the MDIO bus is
> powered down; races with other users requesting or freeing a shared
> line;

v13 will also describe the shared-line case Sashiko raised on patches 2
and 5 as PM ordering, not a race.

pw-bot: cr

