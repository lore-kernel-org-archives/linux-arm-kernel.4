Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81377606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JpZkHgnM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8Rq/1V4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W7INL1IsGuVyx8f7rmJOEqurpRQVcyrIEn/bqVv5sj4=; b=JpZkHgnMYEc4nl
	B7M2jlnLbvl7Sx7qsZZF2kco/dtWitp8xRMUl0O2Rm1AumXA5rIVcbwPd35Ja8RhdBPJ3NZjvz/xp
	C06mFGnqxK/5gvvjYqr5cHSTXaCf3B132V/3IyKPwcReMuDMZLjPXIsEyHNXDOezOjbCn1kL3urm5
	gc5zBM6Z6FGwGbdXI5IA0BUHXBvmp71sM+iaCOLP7yEUsmycN6Z8nfRLrtXmlpIrHgvQmIEMz+8ew
	Fb4myLb3zGYg1AN+DwC2Y6yXl7IiWxs4533yxRd381Fap2+YyCmhlWz59AyjC460A7Gwl1qf6fx/a
	Gr1+RENlutH4WivuPSTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5aS-00000005Wxg-0s7m;
	Sun, 20 Dec 2026 01:19:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5aQ-00000005WxZ-1M9k
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:19:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2BF054185C;
	Sun, 20 Dec 2026 01:19:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D48B1F000D9;
	Sun, 20 Dec 2026 01:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729581;
	bh=W7INL1IsGuVyx8f7rmJOEqurpRQVcyrIEn/bqVv5sj4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=A8Rq/1V42Ffc1IKFJmXQhMvK/PmSBFrVRDXRavqbB3BWPrlfI03GqP/xD3qNndkM+
	 QGCkhP2jZPl8e6kFO9ZTsQpLXuAig4pbVQC7C9jkyiXMbijBJf3lWqlWVxyzyylE6/
	 kUVCk8Q087YkCFwS7RBSef4p3J6ZLHC6akgcBmfPryksWIjT4IogcB8/iAzzCzFEB9
	 2OrZRiy/hi1VsAaQL2V2w31phFlO1SKPZNpy9JvbU88LeTFXuPh2uhxBiPncxssdHp
	 zDZRU3UcFK7HBqKMkvQRs26kFpkV0AKayNZHLEg87+vr2W0P3hEsiJ2DwuO2YcAuX1
	 kIGDDPu+WhAnw==
Date: Sat, 19 Dec 2026 17:19:39 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Chen-Yu Tsai <wens@kernel.org>, Jernej
 Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 LABBE Corentin <clabbe.montjoie@gmail.com>, Willem de Bruijn
 <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, Ong Boon Leong
 <boon.leong.ong@intel.com>, Sam Edwards <cfsworks@gmail.com>, Oleksij
 Rempel <o.rempel@pengutronix.de>, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, stable+noautosel@kernel.org
Subject: Re: [PATCH net-next v6 0/7] net: stmmac: support ethtool rx-all on
 sun8i
Message-ID: <20261219171939.11b329c3@kernel.org>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 12:04:28 -0700 James Hilliard wrote:
> On H616 the PHY can count a bad-FCS frame even when it does not appear
> in a packet capture. Enabling rx-all lets a capture see the complete
> errored frames the MAC can forward. On this hardware, a 64-byte frame
> with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
> forwarding enabled. Both lengths include the FCS.

No longer applies :(
-- 
pw-bot: cr

