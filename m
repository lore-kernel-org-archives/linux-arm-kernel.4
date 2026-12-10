Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0A1606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 01:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DT5CoAQz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sns/DF7O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5MivPVNoRikgF/tLUnWHdXc3sT7+ZK8jGu6rOl20eyo=; b=DT5CoAQzZLzj6Pdp9eIbzTFv2v
	/J6fEolNv/2ibcnLVG5SMXEdjs8PwnHgQhueXsIy00TrMij3L1CnLXN5NqZM/ZgF+V5YGNclZi785
	/ONUV1YYlNFdpRlCiI7i8enl4t/4LsigYF3ItWehc+3r0k+LvjRCa49IXCeFdRuFdwDXVwznXwo/B
	ILHWGiG9qoXqIU7NQdJYHhCtrMuZRAgw0k0KnHusQmmwr8PjmM8wk5/npCTAFnB8s4PvFYzAKzb4/
	SjzeeaLfuVsYDZnDuWGxf9bYsEOmQYsgm9LUBA4hmd79Bt9nAk0HtDRM3o5y1BfysVDLamJTSpUN3
	+6l9kMlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSaW-0000000Db6K-1GNH;
	Thu, 10 Dec 2026 01:04:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSaO-0000000Db49-2TAM;
	Thu, 10 Dec 2026 01:04:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 494FA442BC;
	Thu, 10 Dec 2026 01:04:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16CD1F0092B;
	Thu, 10 Dec 2026 01:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864680;
	bh=5MivPVNoRikgF/tLUnWHdXc3sT7+ZK8jGu6rOl20eyo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Sns/DF7OVvANei86mcj0N+YEZLRruVH3ASvsXtLT+awAOh/AlZw+2x3bEQ4shKWRo
	 C+q6rehPYVrGcUQ743TT3BG7Dc+CF+3ltRsQfRfoM34O2R5LWjsukEXkeQJlr+ygqp
	 AmJiFDylJJbVlUWlUIwy8CQkkZngreqYiN++WJYMVhJjeU3luI34wE7McEu0ZAQCGg
	 ySdl8yL2/eLXQ5LaYZBhwpd0Ie45HZGvs1TkzdqVzCOjaYvpcNBGROHVXhEDyxHbzV
	 0A2jLSZ9l9HKlCZ64U0ePt4DbngtjqPz0ySDy8nkjP+Whcr5RhNUQ9hoyDqtNWJ2Wv
	 FWScseHY3u7uw==
Subject: Re: [PATCH net-next v11 1/5] net: phy: move irq_suspended and
 irq_rerun out of the bitfield
From: netdev-bot+sashiko@kernel.org
To: iav@iav.lv
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 tglx@kernel.org, linux-pm@vger.kernel.org, maxime.chevallier@bootlin.com,
 lukas@wunner.de, rafael.j.wysocki@intel.com, wei.fang@nxp.com,
 niklas.soderlund@ragnatech.se, paul@pbarker.dev,
 florian.fainelli@broadcom.com, opendmb@gmail.com, Thangaraj.S@microchip.com,
 shenwei.wang@nxp.com, Haoning.CHENG@cn.bosch.com, willemb@google.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 01:04:38 +0000
Message-ID: <179686467832.3148.5914697008573848831@kernel.org>
In-Reply-To: <20261207-b4-phylib-mac-pm-irq-v3-v11-1-599e85d37092@iav.lv>
References: <20261207-b4-phylib-mac-pm-irq-v3-v11-1-599e85d37092@iav.lv>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message does not fully describe the race this commit
  fixes.

--

net: phy: move irq_suspended and irq_rerun out of the bitfield

This commit turns irq_suspended and irq_rerun in struct phy_device from
bitfields into separate bools. phy_interrupt() sets irq_rerun without
phydev->lock, and a concurrent read-modify-write of the shared bitfield
word can undo that store. The code change looks correct. The comment
below is only about the commit message.

> irq_suspended and irq_rerun share a word with link, autoneg_complete
> and interrupts. phy_interrupt() sets irq_rerun without phydev->lock,
> while other paths write the word under the lock or without it, so one
> read-modify-write can undo another. A lost irq_rerun leaves the PHY
> interrupt disabled after resume.

[Severity: Low]
Could this description name the writers that actually race with
phy_interrupt()?

In the base tree, struct phy_device has every adjacent bitfield from
is_c45 through irq_rerun in one memory location. That includes
suspended, suspended_by_mdio_bus and wol_enabled.

link and autoneg_complete are unlikely to be written in this window.
mdio_bus_phy_suspend() has already called phy_stop_machine() by then.

The stores that can overlap with phy_interrupt() are in the suspend path
itself, after synchronize_irq() has returned and the line is still
enabled:

drivers/net/phy/phy_device.c:mdio_bus_phy_suspend() {
    ...
	if (phy_interrupt_is_valid(phydev)) {
		phydev->irq_suspended = 1;
		synchronize_irq(phydev->irq);
	}
    ...
	phydev->suspended_by_mdio_bus = 1;

	return phy_suspend(phydev);
}

phy_suspend() then writes phydev->wol_enabled and phydev->suspended with
plain stores, and phydev->lock is not held for either of them.

The race also goes the other way. If the IRQ thread's stale store of
the word lands after suspended_by_mdio_bus = 1, then
mdio_bus_phy_resume() takes this path:

	if (!phydev->suspended_by_mdio_bus)
		goto no_resume;

That skips phy_init_hw() and phy_resume(), so the PHY could stay powered
down after system resume. This is a different outcome from the lost
irq_rerun case the message describes.

Whether the whole word or only a byte is rewritten depends on the
compiler and architecture. arm64 often uses 32-bit container accesses
for unsigned bitfields.

The patch closes both directions, since irq_suspended and irq_rerun no
longer share a memory location with the other bits. Would it help
stable backporters if the message named suspended_by_mdio_bus (and
suspended/wol_enabled in phy_suspend()) as the concurrent writers, and
mentioned that the PHY might not be resumed?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-b4-phylib-mac-pm-irq-v3-v11-0-599e85d37092%40iav.lv

