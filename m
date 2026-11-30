Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEB9606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3EJStC3v;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=NHTGQlyb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+1kCNuH7Nm0VqMlCFMw1g2xHriifr1sF2i0v7j9/YI8=; b=3EJStC3v5mDu4cKX8XcskkMlZK
	08BCCpdvWZOnkMLxupqtqJDetTajId5nwvQVMiY9Pgt0KYHQOEuFP8jJaoYtPprsiJ+rYsNITwUdl
	CEwukE5EMGC9KfkTq/Eyh/pOl9/EOChpl6us/lrIgcsPrO2h0anMR/GGHy3LZ2Eh8Kzx8jrlHVkNQ
	qMPMmYu7FBhNPAhdeWwIwZ27aPRQB8Eds6FGqPFSmLDWoJvWwZv4BgUDaTmVq+91l2bGQGCgZ/5Mq
	PmkhI5leDTxPJE8J82r/9VpE+jsOaFq/hZw+GA8HL9JqIb1JQ6Z3EjeJMv2ym2MWhMrrU7GaCNK3s
	aZw3JwqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1CV-00000004eFW-1fwd;
	Mon, 30 Nov 2026 13:13:47 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1CO-00000004eAq-2m9W
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:13:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=+1kCNuH7Nm0VqMlCFMw1g2xHriifr1sF2i0v7j9/YI8=; b=NHTGQlybeURpABF5j1qc0J5qxa
	sQu+xQc9IxXyw1OF+mEUCQ315MSrc+z3Iz2RlUC2neUFHWxR6rcbg4Y6t1KGGQo4/YSCaO4HCufit
	59OQZBhhbRlco5ggAqajPO4p4H7oqcY/nc+n4dWi5i+Vx5Kq9bPIpcN23Q3S4cUE/G4s=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xY1C4-002MvW-1H; Mon, 30 Nov 2026 14:13:20 +0100
Date: Mon, 30 Nov 2026 14:13:20 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: George Valkov <gvalkov@gmail.com>
Cc: Gregory CLEMENT <gregory.clement@bootlin.com>, briannorris@chromium.org,
	johannes@sipsolutions.net, krzk+dt@kernel.org, francesco@dolcini.it,
	johannes.berg@intel.com, kees@kernel.org,
	miriam.rachel.korenblit@intel.com, rongqianfeng@vivo.com,
	wenst@chromium.org, rafael.beims@toradex.com,
	avraham.stern@intel.com, error27@gmail.com,
	s.kerkmann@pengutronix.de, sebastian.hesselbarth@gmail.com,
	robh@kernel.org, conor+dt@kernel.org, Frank.Li@nxp.com,
	chunfan.chen@gmail.com, arend.vanspriel@broadcom.com,
	peddolla.reddy@oss.qualcomm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v9 3/3] ARM: dts: armada: WRT3200ACM: add
 marvell,invalid-reg-hint-in-rom
Message-ID: <9f0741a4-825c-4e05-954c-ec2a49ff2e8b@lunn.ch>
References: <20260827175850.89395-1-gvalkov@gmail.com>
 <20260827175850.89395-3-gvalkov@gmail.com>
 <87jyly1esi.fsf@BLaptop.bootlin.com>
 <CADOrJmYw8J7kH+wAhK6P8_J432R2Usn0Tv+Xc73pwFOaXM=_xA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADOrJmYw8J7kH+wAhK6P8_J432R2Usn0Tv+Xc73pwFOaXM=_xA@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_051341_183081_4254170F 
X-CRM114-Status: GOOD (  11.07  )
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

On Mon, Nov 30, 2026 at 11:45:33AM +0200, George Valkov wrote:
> Hello Gregory, and thank you for the update!
> Is there anything else which I need to do or just wait
> for the last patch to get accepted and backport to OpenWrt?

It should appear in v7.5-rc1 in around 4 weeks time, and in v7.5.0
about 9 weeks later.

Backporting to OpenWRT is up to you.

	    Andrew

