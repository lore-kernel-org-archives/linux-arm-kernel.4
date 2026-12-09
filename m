Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27DA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4wGeT7p7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxMbM1SQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FbflQq4jEt1xICGBmw/WAdkX7CFmkpVo4WGsM6kzfMI=; b=4wGeT7p75ZZlDCqNl1mWtPKCTH
	clvVr4hLK+D1JtXmYqMVsQqnc/SDACgIBFXJXwJLmDQEnx4Ik1gjJj/Faw+QaMRRXQ+r68Y5yjU/k
	e9jPjMbQyMxYzGHsmZ2L5cnoUk00AaFRC0ghmErHAfj13c5i3LsUtBNGpSgsSUOgNPHIUc+dkO3TA
	dqVAevA5RAv/ht+ChsBH2ciB9fkpX7xSQYqiCDYvahUfMuBhk4fgEqR0wE+XeCORqCu7pI3OsqGnn
	bsxzYZo1gEr2jvlc8iJ4csqFWCZXAKx6UQf5poEWPNrDDbr8x6uxX61RY+d1UmSENQzOfRhxBLHj9
	d+G3ftSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLFF-0000000CoNg-0jH0;
	Wed, 09 Dec 2026 17:14:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLFD-0000000CoNV-3Bnq;
	Wed, 09 Dec 2026 17:14:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F285761B41;
	Wed,  9 Dec 2026 17:14:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 645A71F00A07;
	Wed,  9 Dec 2026 17:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836458;
	bh=FbflQq4jEt1xICGBmw/WAdkX7CFmkpVo4WGsM6kzfMI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CxMbM1SQcTVEbg7y1OwrwXQ/zZKEk2Z8jiZSg+O7N1YvUp53fanEyhWFL7wRAasxy
	 G58R188vo6JP+ALxiwQTEWaEdeTb9UHIohb6KQyx9gGcyGyHf996V1UZ8TwwkWSzgU
	 JmzjlH4bB5JdT/hCg6arv+ChHOpSTEsCX9Ksdw0wecHPk+6GgB09evCOrkOYrak78U
	 eoheXneOhYPFZvaqiRJ3diqH+Ujg4FeuLBJ+cHyygJmpIyZQ3J36OaGrb9bImdYcLX
	 zSK/yyED9+lEY8cn/ynDR0iZT7j2xeGFAFex3p5mAxyh/bj2C11NftvToq8kUipcMF
	 Uq156nHJTRU1Q==
Date: Wed, 9 Dec 2026 11:14:12 -0600
From: Rob Herring <robh@kernel.org>
To: Benjamin Robin <benjamin.robin@bootlin.com>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Swapnil Jakhade <sjakhade@cadence.com>,
	Yuti Amonkar <yamonkar@cadence.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>,
	Abhash Kumar Jha <a-kumar2@ti.com>,
	Thomas Richard <thomas.richard@bootlin.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	linux-phy@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 03/22] dt-bindings: phy: cadence-torrent: make
 cdns,num-lanes optional again
Message-ID: <20261209171412.GC2241606-robh@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-3-0b493387347b@bootlin.com>
 <20261208171801.GA972052-robh@kernel.org>
 <vu8NViMlRySeCKjr0_25CQ@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <vu8NViMlRySeCKjr0_25CQ@bootlin.com>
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

On Wed, Dec 09, 2026 at 09:37:55AM +0100, Benjamin Robin wrote:
> On Tuesday, December 8, 2026 at 6:18 PM, Rob Herring wrote:
> > On Wed, Dec 02, 2026 at 04:08:48PM +0100, Benjamin Robin wrote:
> > > Make the cdns,num-lanes property optional again by defaulting to 4 lanes
> > > when it is absent from the PHY node, restoring the behavior before it
> > > was made mandatory in a previous commit.
> > 
> > Why?
> 
> I am confused. Because you clearly confirmed to go that way:
> https://lore.kernel.org/all/20261201205904.GA3870511-robh@kernel.org/

That was hundreds of emails ago, do you expect me to remember?

> Or do you mean that the commit message should be improved?

Yes, commit msgs should answer why, not what.

Rob

