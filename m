Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC658606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3WvpjaW8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnkMi+MW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H8hkQOj145NT42bOBLp4hN5KRsRZtHSy/9P18siqpG4=; b=3WvpjaW83tC/fY
	rR9Jatwv4lx0Vb2Pvq906CjxHFRhl7snnz4AFOD8bICO+5i4mpwFhbHg6oeveIICJl+CDVuAAVrrn
	gm0iITtFZ/SK+i/ssGzOEalXA5BlZCGPwZIqtNV+BGn2vMibsH9PRjW5EjrTSDyANHoDL7veArSr9
	kiyaNbqWUTvol9XdZjI3RKBJZ+W6iSy8x34r7MHfpcBWciIUxb8Jq4M8LmvzxeJiMMyolNm1sGdce
	JS6YzmZTONfwCBVwYwVa35d8vTegox2ghVYlvvMvvYH3SADlwL1YSP3X+Ut8+chQzmRA4QsJNtJq7
	/U+LdgwQwjONBUOAbbHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQX-00000006Wew-43vX;
	Sun, 20 Dec 2026 16:06:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQU-00000006WcE-1kxN
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 16:06:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 71A3860D62;
	Sun, 20 Dec 2026 16:06:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88ECF1F00AE7;
	Sun, 20 Dec 2026 16:06:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782781;
	bh=H8hkQOj145NT42bOBLp4hN5KRsRZtHSy/9P18siqpG4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dnkMi+MWJ+raO2bLhTiROUstmXPPnjmiSpZj5Jgc6677/jC5RtBBFJYgGPuRPnt7s
	 jMU0vfXtDhTkE0Fr9hUm52HjRcwrAKGijtRv5B7oP7f96otcAJsl8JdYHKNSVAVa1p
	 H7u122BqfNQHfqqSTsndAgpfa5TE/T6gLk9Sy+oxkwcsjfLHpCmWos2cFcFVN8uYhC
	 LgW0x30fLuhG1ZIXtOtQeUIy9jL9Y5utZABarm3dYXm/iNQFOfJokGF1TgAJ0osCfU
	 hGUyoqGe4u1iKZTJJxHOt9EYJs8nQ4vKgHY/jAhZDGFQqT7aneCoUFBNH4rx2349cl
	 rkbeXVCncc5yg==
Date: Sun, 20 Dec 2026 08:06:19 -0800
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
 <willemb@google.com>, Ong Boon Leong <boon.leong.ong@intel.com>, Sam
 Edwards <cfsworks@gmail.com>, Oleksij Rempel <o.rempel@pengutronix.de>,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 stable+noautosel@kernel.org
Subject: Re: [PATCH net-next v7 0/7] net: stmmac: support ethtool rx-all on
 sun8i
Message-ID: <20261220080619.2b8b7cb0@kernel.org>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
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

On Sat, 19 Dec 2026 19:58:55 -0700 James Hilliard wrote:
> On H616 the PHY can count a bad-FCS frame even when it does not appear
> in a packet capture. Enabling rx-all lets a capture see the complete
> errored frames the MAC can forward. On this hardware, a 64-byte frame
> with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
> forwarding enabled. Both lengths include the FCS.

net-next is closed, please pay more attention
https://lore.kernel.org/all/20261218131216.75238d79@kernel.org/
-- 
pw-bot: defer

