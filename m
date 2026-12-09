Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA14606A330
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bvHD9tA7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsIBx2E9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=urLkU2rxd7+KmDL56yZxXmtg45aN80dUTqIlLoZm5YY=; b=bvHD9tA7zdzmduKVhCt1vVJ1wY
	9tDgCUpFGzGPyPBL1ofZNFJlBAqL5Bt3GSFZKUlxWnQ9ft6lkOdYH2BuQN2oE1V9tYkFolZr1R7on
	/Fn5fIjNGTgNG4bR2CLFv+luC7QnZ1+dmH0Mqc3slxFCKNSsm5LrTpo/jD39CSMfFh4BLVBCwiGKF
	y5xyaPlDjZplHjsXzn8XapE8gx/8v3SmZOwdFMe6rp23Pq2rdb/fyCS1xIeVdsyCz3x69FSt5BKlt
	1Ns0AL05vWB/8DCiGux5CfCcTh4FMZGeJy4aYj/saamG4tXLp0VZSzSIIsc5KYtnGAglyoB1to6Sh
	IzhsURVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFd3-0000000Bk9C-11eJ;
	Wed, 09 Dec 2026 11:14:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFcu-0000000Bk6T-3FO6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:14:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2D7AD44295;
	Wed,  9 Dec 2026 11:14:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 441071F0092B;
	Wed,  9 Dec 2026 11:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796814864;
	bh=urLkU2rxd7+KmDL56yZxXmtg45aN80dUTqIlLoZm5YY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZsIBx2E9rSiHt1nNPHImT+IgIGOnZqBDFzPH1lYJz2io4TlvJnQyBawoNcIZx3SP6
	 +lE0iuuSTq6KQR0Op0RKAn1d4eFAUMPqsBi294eY6DWFyYrwDJyIvA1kJ2qV2NVk/E
	 4UJT70f9LHh3Ii0KK1z+vT3FOIyQVeU6FOsqFQIpFfGcvbRsLKIKMea6hiLeB+7w1H
	 D/2wdMM6asvjzdoqOWPLovab/2yNNjjINYUi6L4Rn2sWiD0NY/N2NhA7m8pi8yy4/Y
	 4cj8K24ltHCFasJigQn41GpxDhXlXNk9JgGWKqiSwZBBwHErYzYuzQuQT5AWqvCFSR
	 k2jTM6keLRP+w==
Date: Wed, 9 Dec 2026 12:14:14 +0100
From: Marek =?utf-8?B?QmVow7pu?= <kabel@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: davem@davemloft.net, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Gregory Clement <gregory.clement@bootlin.com>, Heiner Kallweit <hkallweit1@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Christophe Leroy <christophe.leroy@csgroup.eu>, Herve Codina <herve.codina@bootlin.com>, 
	Florian Fainelli <f.fainelli@gmail.com>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	=?utf-8?B?S8O2cnk=?= Maincent <kory.maincent@bootlin.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	=?utf-8?Q?Nicol=C3=B2?= Veronese <nicveronese@gmail.com>, Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com, 
	Daniel Golle <daniel@makrotopia.org>, Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
	Frank Wunderlich <frank.wunderlich@linux.dev>, Pietro Ameruoso <p.ameruoso@live.it>, 
	Aleksei Sviridkin <f@lex.la>
Subject: Re: [PATCH net-next 12/12] ARM: dts: turris-omnia: Describe the WAN
 port multiplexer
Message-ID: <axk2gdWw1w_WudUN@solitude>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-13-maxime.chevallier@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204110622.1106492-13-maxime.chevallier@bootlin.com>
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

Hi Maxime, thank you! This looks very good. One question below.

On Fri, Dec 04, 2026 at 12:06:21PM +0100, Maxime Chevallier wrote:

...

> +	wan_mux: mii-mux {
> +		compatible = "mii-mux-auto";
> +		#address-cells = <1>;
> +		#size-cells = <0>;
> +
> +		port@0 {
> +			reg = <0>;
> +			sfp = <&sfp>;
> +			takes-precedence;
> +		};

SFP port takes precedence unconditionally on Omnia revisions < 32.
On 32+, it takes precedence by default, but this behavior can be
changed. I am thinking what would be the most practical solution here
after PHY mux supports changing the port from userspace:

- keep the `takes-precedence` property in the device-tree, and on boards
  revision 32+:
  - remove the property
  - add descriptions to the GPIO pins that configure the precedence

- add custom `mii-mux-turris-omnia` driver that takes care of the
  revision on Turris Omnia

What are your thought about this?

Thank you again for working on this!

Marek

