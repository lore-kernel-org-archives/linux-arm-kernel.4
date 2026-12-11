Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC932606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U0guB0wA;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LCFtBNja
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PM3YOyT35okv8fRNqdVxMMqa+LvBGHRgu3cSe2uqOtw=; b=U0guB0wAKQppHx
	/dGOpEDFyGlRLBLeCs6f7UIwP5h2RxEVhl+LEQ3zyEZ5ITJzbpl69uEoebThr5aGHXp4KootmCmVR
	Q0kYByK18TYztimN0S9ZFdYBDowpSy+O9TSM2Ouucbr1uaIUmHQBeUd3OioHrMixcusDf+tyPeBAQ
	FaHIKIOLS7XuBmqj3Fhe/zF/CaF+mINxa3VvrLUjD7SrtLa8TjTC4EKeRpFc6c6/iIy9DkuU/Ll2G
	jf9vX9dsavIRGM8MqrpQKA3c4QvqsYSnwuhX/xLnisd93LTHWviDXHpocqHynxiiVfcQ2iHCvu9NG
	0W+iX91wNfs7mLxQuWqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1vq-000000012DU-2K86;
	Fri, 11 Dec 2026 14:49:10 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1vn-0000000129T-2dXx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:49:09 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E34FD1A19A1;
	Fri, 11 Dec 2026 14:49:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A28DE60223;
	Fri, 11 Dec 2026 14:49:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1288811ED085E;
	Fri, 11 Dec 2026 15:48:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797000543; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=PM3YOyT35okv8fRNqdVxMMqa+LvBGHRgu3cSe2uqOtw=;
	b=LCFtBNjaLQx4BkN45acNplvITE3hSFuqLmCMLDcO5lM0IK/PEKEp79/9tiSJ06a7SWQIGX
	oa8Jvz0uZy2u5/JaLvbk54tBnqYstrApFo8lk4wfUo9zt12y4Atwz6UQjpyyBREYAFz1oA
	EGRA0HSP/wkgLLO6ZVXrrSrcH4XZi0uD1NTmQJyFu67D6ed7fD7eX9EsNscJEa1D9aXOJp
	JMhWx5Z8tBRjRajVZt9w4dJbZkwaYB0lJ2CFbFohw15LJelF4j6W3cPvnOPWJEl4abDVYY
	33SPizXnEw9gHLDIYngPbbjg1qZjhYNbdO58WljM9KDFwtfTn2MUAIvFxG0/4A==
Message-ID: <71acd8ae-5048-4fc0-ae22-6c27ca74691d@bootlin.com>
Date: Fri, 11 Dec 2026 15:48:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 12/12] ARM: dts: turris-omnia: Describe the WAN
 port multiplexer
To: =?UTF-8?Q?Marek_Beh=C3=BAn?= <kabel@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, davem@davemloft.net,
 Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 Eric Dumazet <edumazet@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Russell King <linux@armlinux.org.uk>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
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
 Oleksij Rempel <o.rempel@pengutronix.de>,
 =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>,
 Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com,
 Daniel Golle <daniel@makrotopia.org>,
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
 Frank Wunderlich <frank.wunderlich@linux.dev>,
 Pietro Ameruoso <p.ameruoso@live.it>, Aleksei Sviridkin <f@lex.la>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-13-maxime.chevallier@bootlin.com>
 <axk2gdWw1w_WudUN@solitude> <699e75e2-447c-4b5c-9922-5a2632b9ff04@lunn.ch>
 <cf1da36c-832b-4c9c-82d9-213e7d939e89@bootlin.com>
 <axqVb6gEUMpzE13C@solitude>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <axqVb6gEUMpzE13C@solitude>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_064907_944990_90E199FA 
X-CRM114-Status: UNSURE (   8.50  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On 12/10/26 13:39, Marek Behún wrote:

> Maxime, I am confident that your board is revision 32+,
> I remember I specifically sent you such board in order for
> you to be able to play with this.
> 
> Turris Omnia (rev 32+):
> 
>     +----------+
>     |          |
>     v          |
>    MCU--+      |
>         |      |
> 	v /---SFP
>   MAC - MUX
>           \---PHY - RJ45

Yo this is nice !

This makes me wonder if I shouldn't be sending the GPIO mux first
then, between this and Nicolò's remarks, it would help a lot with
the reviewability, albeit making the series larger.

Let me give this a shot and submit a V2 then, this is cool !

Maxime


