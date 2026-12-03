Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE71606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 23:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E4ac0vQS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=IHAsPB26
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8qUiNqRDTTeG9glRhfh3cc49GDSMakDjMz1EiZFqdug=; b=E4ac0vQSK2+2TubpHwp+k6Yp/s
	wLos/QNLqOUNVdbUyuvizG9lcIYj676aqR7GsqbpxqOC0NiJmH41BtX+TusWJhzr+IaFEKvNaMfwG
	qEzl5WoOhZwY7T36jeimBMTknuiW4RYOsHBuEWP54C1buH5meGZNbYs7spBeR3B7jUMBRk+UrNgM8
	EJAFA1cxfivUV0tPIbLTAkKERiUt1E2dPO53Yt1A0uNVoaYbOy4b04XC5lGeMVwtv0i4l4EQMDV+d
	1p0NO/ScUYOBGOAL3knCSdAEW81I4XDxxOSnyaSG5pt2fU0TF1nr2lTa4E7i8rg04K1XB1wSxAXKM
	XJ2PrvCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGS5-0000000GC4f-2nG8;
	Thu, 03 Dec 2026 23:43:01 +0000
Received: from sender-op-o15.zoho.eu ([136.143.169.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGS0-0000000GC4K-0T7k;
	Thu, 03 Dec 2026 23:42:57 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796341322; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=kgQuY3qpiOBvToP8EAT9yDApttsxGEqKxSBENhcSXFM5F7O0YQROLnDf47/KSX3GnUkx9PIkBklanKC9dxtSSF8B9/87ZgsG5GO+FvGW5Z2nzy7M02hx49nTVg7BvwPbhL6TqxETRVCmcNbHzlHcc3DdH2GfneR7/4UicMyjQd0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796341322; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=8qUiNqRDTTeG9glRhfh3cc49GDSMakDjMz1EiZFqdug=; 
	b=gLb/AWJ+0kX5mgaa1D3hV4TgwNTrHI3SR1M95nPJqfVI8FQNqQe4i1M8vV9Bqy+U0/1PfnU0BjOYXvDKClUYRi6uvHpQJXq0/7FeL8io2UuQLjAJwaSZQs0kgliTSyFU0ZG4k3N1dDcFXtbKPNWWgVB5sQCv1+SFggidLBnCYJg=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=IHAsPB26KuOw6+yjSuf4fG/PDxnQYYd/7Lq0yRAbDHHWdBMpYzzOxEgIYH0asWsVxW41YIe3Sg9YpBH8UkJKUS8Gs7s4k2MyaT6M8RKCa4queqncT3Ppnav9jy2zZ7I/qkD23MH2fKRpwIOaKC3zhl3wYj6sxy0fkbXoxxEOuYM=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=8qUiNqRDTTeG9glRhfh3cc49GDSMakDjMz1EiZFqdug=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796341320177932.2691741071943;
	Fri, 4 Dec 2026 00:42:00 +0100 (CET)
From: Igor Velkov <iav@iav.lv>
To: netdev-bot+sashiko@kernel.org
Cc: iav@iav.lv, andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 tglx@kernel.org, linux-pm@vger.kernel.org, maxime.chevallier@bootlin.com,
 lukas@wunner.de, rafael.j.wysocki@intel.com, wei.fang@nxp.com,
 niklas.soderlund@ragnatech.se, paul@pbarker.dev, florian.fainelli@broadcom.com,
 opendmb@gmail.com, Thangaraj.S@microchip.com, shenwei.wang@nxp.com,
 Haoning.CHENG@cn.bosch.com, willemb@google.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v10 5/5] net: phy: postpone PHY interrupts during
 sleep with MAC-managed PM
In-Reply-To: <179632987837.3146.12860767392112121060@kernel.org>
References: <20261202-b4-phylib-mac-pm-irq-v3-v10-5-2f938d473f17@iav.lv>
 <179632987837.3146.12860767392112121060@kernel.org>
Date: Thu, 03 Dec 2026 23:28:28 +0000
Message-ID: <179634050835716.phylib-v10-sashiko@iav.lv>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_154256_436371_56CAA1C6 
X-CRM114-Status: UNSURE (   8.34  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can this condition ever be true when phydev->irq is a nested-threaded
> child, such as regmap-irq, an I2C/SPI GPIO expander or a switch irqchip?

No. The cover letter lists this line as not covered. Enabling it in the
noirq phase is not safe: enable_irq() goes through chip_bus_sync_unlock(),
which on regmap-irq writes the mask over I2C or SPI.

> Can this enable_irq() abort every suspend with Wake-on-LAN on a
> level-triggered line?

Yes, the level-triggered case in the commit message: the PHY driver has
to restrict its interrupt to Wake-on-LAN in its suspend callback. I have
no such hardware; bcm54xx_suspend() is for a separate patch.

The two Low comments are right; I'll fix them if there is a v11.

