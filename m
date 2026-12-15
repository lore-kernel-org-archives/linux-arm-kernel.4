Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CB0606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ksCbHgTk;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GXO/DPL4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9VBNfk/OR8xNljplGXuk+KCLpdI96lyvwduaBtuKSDk=; b=ksCbHgTkP1dlve
	c3U3GBXUXpIlYS4PiRZH1BcbzcZD5FLg6QqG4F1ifvGwksDTbLDzVj85pGxrWAiV9+Y4PjNZ+NIvw
	G5aa3Heq8eyPGBCLIN8Y+Es8gxYN0R9YMLYOcYI/oHxWRMsQ/2nmskY5D398kuJ8Y9LqV5FdUqooG
	KsONOsYA9TiId7F8uTIzVAHGTiRgPDfcHiyKluS+ta+Ye2hDYAklX45RWI22/n4UIMK4nKtVlAPCo
	yJCjEy7RTTZqRfsmJxOcL14sWWJtV6y9M3NTTqcNVFu1Bkuw/3oEs7ISrChVnvilh+rbX+p0ldYMF
	n1LMitwB3Cn7z28dKfww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNBC-00000009owj-3y8i;
	Tue, 15 Dec 2026 07:42:34 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNB9-00000009ovt-1mqt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:42:33 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B3AF84E41953;
	Tue, 15 Dec 2026 07:42:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7C56E60080;
	Tue, 15 Dec 2026 07:42:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E0A1E103C19D3;
	Tue, 15 Dec 2026 08:42:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797320545; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=9VBNfk/OR8xNljplGXuk+KCLpdI96lyvwduaBtuKSDk=;
	b=GXO/DPL44+J6QBa4XRNt3tT65bwYm+AzjfwZs2fzDsGDWZA3mxyriUiDCjSNii7gqiF+fJ
	fcsD5z8R5Q2flJkaZnxSFblwypHSZeqf880EQEG/LhMOSPb/htwvex/J//qsIXWURNxGeF
	LOVDzQKAO8V7r0navCauk+rh7hHKfBwUBWPqCfF7G0I+roKsaarGFIrvv16LtR5P34VVem
	jPK5hXj25pqbWdjlLp9klUxais3tjdpq0DToGavErahKHI2mgzXPRzbbb50cZF4RIlhH8K
	lsaLYRayoayzj+tIOO0YO9VWfcKNO7ErO/5oBSblViNghE/hBc468rJL9FckLw==
Message-ID: <85ebeb5e-c8a4-4a8e-8083-4d3ec44720d3@bootlin.com>
Date: Tue, 15 Dec 2026 08:42:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 02/12] net: phy: Introduce phy_mux, a MII
 multiplexer representation
To: Vladimir Oltean <vladimir.oltean@nxp.com>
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
 =?UTF-8?Q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>,
 Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com,
 Daniel Golle <daniel@makrotopia.org>,
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
 Frank Wunderlich <frank.wunderlich@linux.dev>,
 Pietro Ameruoso <p.ameruoso@live.it>, Aleksei Sviridkin <f@lex.la>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-3-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-3-maxime.chevallier@bootlin.com>
 <ayAX7Ez3dl1UGSiH@lxl00025.wbi.nxp.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <ayAX7Ez3dl1UGSiH@lxl00025.wbi.nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_234231_614755_367D5841 
X-CRM114-Status: GOOD (  10.17  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir,

On 12/14/26 17:28, Vladimir Oltean wrote:

> This isn't really a comment about the code, but I'm preemptively worried
> about a naming clash with the Generic PHY subsystem. A problem which,
> AFAIK, exists there, is that a Generic PHY (like SerDes lane) can be
> connected to one of several consumers in the same SoC. When that is
> addressed, I suspect the "phy_mux" name will also come up there :)
> 
> Could your data structure be renamed mii_mux without losing any of its
> intended scope?

Sure, this would make more sense :) I have no problem with that

Thanks,

Maxime

