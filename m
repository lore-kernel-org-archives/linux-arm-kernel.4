Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392A1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2rJ9dhch;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=SXsGccrT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=69IMlxd1yyzCik/ilOvlhVjJOKvIow1TWfSAjqdXKAs=; b=2rJ9dhchA0g3NMFYR4H04AUqg3
	D7CSSS3irEpGNL9TtKSkhPkO1vVkEjM1UxMoc5xXk+fV36VxpN3LrUuQyhfoq2oo0lhpZSE8yovrq
	q64ObHUIBj3+dumLXqXOQJ32lfxTRlx0cagSBFuG6n2K8mNm4bZdRuN9O48ZyQxPIh45cUoPdaWHs
	Wlbgq6lynbN8LVZb1H9+12BSM4h61K9FB6hbt/TOBYRXqC6fjbB26NPHg7hFkqZDBSsiSRFndqwDD
	mzzLgaKvnzU4F7GqTFHgGTjZoLk9CULEizt4n8CUlxpbX9d0UD7fTVUcDq3DQY6rWdZu9kwu622sv
	UxvF9GkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmvb-0000000C6m9-1wnT;
	Wed, 02 Dec 2026 16:11:31 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmvV-0000000C6k1-1VnH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 16:11:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=69IMlxd1yyzCik/ilOvlhVjJOKvIow1TWfSAjqdXKAs=; b=SX
	sGccrT/tAM4bT7hazSsgIyqonMWogirMhVJ4XrZfnIeVHm8NeYzJaEDZq4dizwuuh+p9Ml0S8FGQn
	vOYbTvLcq8txyb4IVoHfX54gpgeWsM7UdCm0fsp4o/XUuiZ9PgOQ1wMShBMKdzPiQVHOSNojkmFGQ
	DGM/Wu4nePYJ3k4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYmvF-002rHk-20; Wed, 02 Dec 2026 17:11:09 +0100
Date: Wed, 2 Dec 2026 17:11:09 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Hans Ulli Kroll <ulli.kroll@googlemail.com>,
	Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6 2/3] net: cortina: Add CS7542 CPU network
 datapath
Message-ID: <cd91771e-9117-45c8-8923-039f8af7e6ea@lunn.ch>
References: <20261202-b4-cs7542-ethernet-v6-0-a8c1905efa9f@gmail.com>
 <20261202-b4-cs7542-ethernet-v6-2-a8c1905efa9f@gmail.com>
 <8fc46e0b-0b85-4bad-9c78-58cb5f2dd2d3@lunn.ch>
 <179617937855.5.11721813140107507027@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179617937855.5.11721813140107507027@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_081125_411998_B296E1C7 
X-CRM114-Status: GOOD (  14.21  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 05:42:58AM +0300, Fil Dunsky wrote:
> Hi Andrew,
> 
> Thanks for the review. The Cortina NI has one MAC_ADDR0 register for
> octets 0–3 and one MAC_ADDR1 field for octet 4. Each GE port has its own
> CONFIG2.mac_addr6 field at 0x18 + 12 * port. The vendor driver describes
> the resulting address as the source for generated pause frames

Pause frames don't really matter what address they use, they never get
passed the MAC into the network stack. They also use a link local
distination, the source address is ignored by the receiver. So pause
will probably work with any random source address.

> and
> the address for WoL detection.

WoL is going to be messy. Basically, if the user has changed the MAC
address, you cannot report the MAC supporting magic packet. Or you
need to somehow give the user a way to know what address it is
listening for. Maybe just rely on the PHY doing WoL?

	  Andrew

