Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFD2606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 23:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oHe0tkyb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=QUr9QOeS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zYy1MVD2pw1WLqd8mKpvNaAGieNUtMhXaOWLCtBBro4=; b=oHe0tkybvt5chXUew2ESmZMoVH
	5OSDobAhOj8aGrU+ywzZwP07ywr2lnFdPpzfcByLfXA/Ntmq9HpfUWonOzxqHw4YpAM2FC5FJFA9D
	d3vP57qxooUnlh11C28wrvA+OaE1xyXVbr2vxzQsM8ioDaQiJPvLWUQwgvAJ/6Pa55Nmh9xgOwN7r
	PBIZEgix+s/p4dthN6QMiVMGjCBHYORzhbwKjNkh3IzaUXsXxLuFyajnIPcdpBRFHCkCVr10/lNzr
	wt7slpRShGW6ikwAa5c5HvP9WI4nC/3kKcR8TFK2mkDmac5I22hIkZtL/H3UNw7h8zhDRRDlkot0e
	8X1TzhtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQk9-0000000DQcQ-2FKO;
	Wed, 09 Dec 2026 23:06:37 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQk3-0000000DQav-47YT
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 23:06:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=zYy1MVD2pw1WLqd8mKpvNaAGieNUtMhXaOWLCtBBro4=; b=QU
	r9QOeSuSRaXddAA90o8b6jt3wHM/UoW9lewgNR5hHsxY7OMu1b7C6FNdS8LXVrSlhC0HdHTRHctsi
	uKvSa20Y96SffAXz3+2g9PbqnHkziPArJMjz5rLdmmviFs58CsPXJe8T1WHnZzu7RvfUWwD03Pdmp
	9qugq7kHdO0h1WE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbQjt-004ET7-Q8; Thu, 10 Dec 2026 00:06:21 +0100
Date: Thu, 10 Dec 2026 00:06:21 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, davem@davemloft.net,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Heiner Kallweit <hkallweit1@gmail.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Christophe Leroy <christophe.leroy@csgroup.eu>,
	Herve Codina <herve.codina@bootlin.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	=?iso-8859-1?Q?K=F6ry?= Maincent <kory.maincent@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	=?iso-8859-1?Q?Nicol=F2?= Veronese <nicveronese@gmail.com>,
	Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com,
	Daniel Golle <daniel@makrotopia.org>,
	Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
	Frank Wunderlich <frank.wunderlich@linux.dev>,
	Pietro Ameruoso <p.ameruoso@live.it>, Aleksei Sviridkin <f@lex.la>
Subject: Re: [PATCH net-next 12/12] ARM: dts: turris-omnia: Describe the WAN
 port multiplexer
Message-ID: <699e75e2-447c-4b5c-9922-5a2632b9ff04@lunn.ch>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-13-maxime.chevallier@bootlin.com>
 <axk2gdWw1w_WudUN@solitude>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axk2gdWw1w_WudUN@solitude>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_150632_028050_D3FC239B 
X-CRM114-Status: GOOD (  17.65  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 12:14:14PM +0100, Marek Behún wrote:
> Hi Maxime, thank you! This looks very good. One question below.
> 
> On Fri, Dec 04, 2026 at 12:06:21PM +0100, Maxime Chevallier wrote:
> 
> ...
> 
> > +	wan_mux: mii-mux {
> > +		compatible = "mii-mux-auto";
> > +		#address-cells = <1>;
> > +		#size-cells = <0>;
> > +
> > +		port@0 {
> > +			reg = <0>;
> > +			sfp = <&sfp>;
> > +			takes-precedence;
> > +		};
> 
> SFP port takes precedence unconditionally on Omnia revisions < 32.
> On 32+, it takes precedence by default, but this behavior can be
> changed. I am thinking what would be the most practical solution here
> after PHY mux supports changing the port from userspace:
> 
> - keep the `takes-precedence` property in the device-tree, and on boards
>   revision 32+:
>   - remove the property
>   - add descriptions to the GPIO pins that configure the precedence
> 
> - add custom `mii-mux-turris-omnia` driver that takes care of the
>   revision on Turris Omnia
> 
> What are your thought about this?
> 
> Thank you again for working on this!

I've not looked at this series....

What i do know is that the Marvell switches have the ability to
connect some ports to either in internal PHY, or an external SERDES,
which could be connected to an SFP cage. The mux will select which
ever interface first gets link.

So there needs to be a reasonable degree of flexibility here to
describe different devices behaviour.

	 Andrew

