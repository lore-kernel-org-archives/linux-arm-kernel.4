Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99F1606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4hM7AW5D;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Xx5nyOkQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tEx1L2g5A3EO2QOVNay05lG1+ysLia3z5ml12i25Nwc=; b=4hM7AW5DlYv4DJ
	HV1mIkTiMMWlx9n/Qcw9jirX2beQH/IzWkx7xF2d4aXTP1rrBW4+VqijHBygHQaugJvbT0YEfG8uw
	AWpbBk24r1U/Pu9xfQFBd3GQCBgpy8fqT9XioUwRHbhLwiQMsOREsN6DbEeKYzWN/k+wnqu9cMAnx
	jsxvaxhXWQdLfBkCHM6o78cxXW5vpjx6z/yF/5jSoempVwZRNoWFv5asSzBXBY6acrCeBLazVYRes
	jUhLbb0EHeopczoB2YEZD0IXw/yIaaO8lN2O8H+MS1ubNBlZXErkzfOMtMHFtsfOHC2nE4RPXKCoX
	UIW8yOge6bsjBYf6E6eA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawN3-00000009GBK-299h;
	Tue, 08 Dec 2026 14:40:45 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawMs-00000009G6o-042E
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:40:43 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9ED1E1A1918;
	Tue,  8 Dec 2026 14:40:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 655A960259;
	Tue,  8 Dec 2026 14:40:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A2B1511EA1618;
	Tue, 08 Dec 2026 15:40:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796740823; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=tEx1L2g5A3EO2QOVNay05lG1+ysLia3z5ml12i25Nwc=;
	b=Xx5nyOkQ45VQeuVEgKjwtbbpq5yrGEY7Su75oEYknp/FRjz7HGVDji8pyDsh40cH/ADVDN
	eF+C7NINZS+g9He7wAM/vr1OOqItaF+E6ZO1c4IffpAGthMWWqkPzYMHU89yjxs/+zVQ32
	3/2YYiS2LY4OV3Fk2Bh0v4zuiyT55T/P1ImX5cqaJfE03qMgkYTXEprBBdgce9pZdokaDt
	iL/1JnMnzzMKaxK1EPYVOEAJs8mVLyTKkfwY8n3yUjWdwtr+HJF96POekkg3MNYgwzomP5
	jRrhhl2fTFeFg9YIfpn/4NOiYSAdw1DQnpD2IuA2kzMNz1YrQFlTOggXDCidQQ==
Message-ID: <3f4048a6-6a54-4f97-be54-2b7e225cc9ec@bootlin.com>
Date: Tue, 8 Dec 2026 15:40:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 06/12] net: phy: phy_mux: Support SFP cage ports
To: =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>
Cc: davem@davemloft.net, Andrew Lunn <andrew+netdev@lunn.ch>,
 Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>, =?UTF-8?Q?Marek_Beh=C3=BAn?=
 <kabel@kernel.org>, Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Christophe Leroy <christophe.leroy@csgroup.eu>,
 Herve Codina <herve.codina@bootlin.com>,
 Florian Fainelli <f.fainelli@gmail.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 =?UTF-8?Q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>, Simon Horman <horms@kernel.org>,
 marcin.s.wojtas@gmail.com, Daniel Golle <daniel@makrotopia.org>,
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
 Frank Wunderlich <frank.wunderlich@linux.dev>,
 Pietro Ameruoso <p.ameruoso@live.it>, Aleksei Sviridkin <f@lex.la>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-7-maxime.chevallier@bootlin.com>
 <CAC8rN+ApTHr4wGCVZy1i4xxtk_FrKuyV_9VSO7qbrEVOa6yt3A@mail.gmail.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <CAC8rN+ApTHr4wGCVZy1i4xxtk_FrKuyV_9VSO7qbrEVOa6yt3A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_064035_173078_1D09B704 
X-CRM114-Status: GOOD (  23.54  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/8/26 15:06, Nicolò Veronese wrote:
> Hi Maxime,
> 
> Thanks for the series. I have a design question on this patch.
> 
>> +static struct phy_mux_port *phy_mux_choose_port(struct phy_mux *mux)
>> +{
>> + struct phy_mux_port *port;
>> + unsigned long id;
>> +
>> + xa_for_each(&mux->ports, id, port)
>> + if (port->has_precedence && port->available)
>> + return port;
>> +
>> + xa_for_each(&mux->ports, id, port)
>> + if (port->available)
>> + return port;
>> +
>> + return NULL;
>> +}
> 
> I understand that the userspace API and active port selection will come
> in a later series, and I'm not asking for them here. My concern is that
> phy_mux_choose_port() and the workqueue state machine put the selection
> policy in the core now, and that policy is specific to the hardware-
> switched case. Software-controlled muxes will need different policies, so
> hardcoding this logic and planning to correct it later seems like the
> wrong direction. Changing the core's structure later would be harder than
> settling the structure now.
> 
> The example below is only meant to show the structure: the core keeps the
> port list, availability and activation, and each mux driver provides its
> policy and private state through a void *drvdata pointer. The
> hardware-switched mii-mux-auto driver would be the first user, and the
> later active-mux series would fill in the optional callbacks.
> 
> Here's a rough sketch of the interface, signatures only:
> 
> struct phy_mux_driver_ops {
> /* Called under RTNL when availability or mux state changes. */
> void (*update)(void *drvdata);
> 
> /* Optional: called before the netdev is attached. */
> int (*prepare_attach)(void *drvdata);
> 
> /* Optional, for active muxes: userspace asks for a port.
> * Return 0 to accept, or a negative error (e.g. -EOPNOTSUPP). */
> int (*request_port)(void *drvdata, struct phy_mux_port *port);
> 
> /* Optional, for active muxes: report whether the driver can
> * switch to this port. */
> bool (*can_select)(void *drvdata, struct phy_mux_port *port);
> };
> 
> struct phy_mux *phy_mux_register(struct device *dev, int max_n_ports,
> const struct phy_mux_driver_ops *ops,
> void *drvdata);
> int phy_mux_activate(struct phy_mux *mux, struct phy_mux_port *port);
> struct net_device *phy_mux_netdev(struct phy_mux *mux);
> 
> Would this structure fit your plans for the complex port MUX work? If you'd
> prefer to keep the current structure, I'd be happy to understand why.

This is more or less what I have in mind for the rest. The choose port
is really for hard muxes, and will be replaced with a real iteration
and more callbacks afterwards.

I didn't want to add unused ops at first.

The mux ops I'm planning are :

struct phy_mux_parent_ops {                                              
        void (*attach)(struct phy_mux *mux, void *priv);                 
        int (*select)(struct phy_mux *mux, struct phy_mux_port *port,    
                      void *priv);                                       
        void (*deselect)(struct phy_mux *mux, struct phy_mux_port *port, 
                         void *priv);                                    
        void (*detach)(struct phy_mux *mux, void *priv);                 
};                                                                       

The ports report their state to the mux core, which can then select/deselect.

it made no sense wiring that into this V1 though

Thanks a lot for taking a deep look,

Maxime

