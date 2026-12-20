Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048D7606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 16:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X5cQAlE4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ydc6qr+O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cSoHEsUIapX/hGZE4ZlKwIQHX7rHU6DP6yyawi33LKg=; b=X5cQAlE4lB19wCYKCGL4ipZAtS
	0HKWSPN939XkAI+vp4MSHisZtp2VbNhjRmDRYO1ZuZ2GBEfRvEQgmj7QqPAc0DDX96QnoG7JK1kL3
	OZ1V6SVc5k7Ga0sa47ien/oTGZEaMdFKo7G6sYWu7enKQJYHuLDwjImeYyTJOdrzq/+dUVF30tPN5
	hZlwN0TndbpO/M3GRJYsTPDnCTV30T+UuIYWslWQmMUm0w9SV9Kn+u6X1QUasQQzJNbWp172YdvhH
	nxIuqFoZp3nD1ketqL/pQ6rpD0tXuAeXMi41UuOzR2vEr2uUkIpkNW7bL3g8P0cNvOWZjHOZHG8KQ
	C6NfvblA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKCS-00000006Zzp-3ncz;
	Sun, 20 Dec 2026 16:55:56 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKCP-00000006ZzR-2yCh
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 16:55:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=cSoHEsUIapX/hGZE4ZlKwIQHX7rHU6DP6yyawi33LKg=; b=ydc6qr+O3WsqPPbsMahsh/DBo9
	qqzqJDByMzijzfUKlBbcQ5LqUj54GW06n/mEuGnfazVlsSj94I/PyP32XGEci4GAsKMha0lP+o6V2
	a7C7zA1AWNjh2lpWxak2Vx0C8qwfy/b2MPxGcFTGHmhmkjxNPheWHY15t8Kp+vGqNq9E=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfKCI-006Gs0-J9; Sun, 20 Dec 2026 17:55:46 +0100
Date: Sun, 20 Dec 2026 17:55:46 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Cc: Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Russell King <linux@armlinux.org.uk>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] ARM: kirkwood: check ioremap() return value and unmap
 cpu_config
Message-ID: <f1eaa8d4-4382-4c21-8f69-69a82ae9dc46@lunn.ch>
References: <20261220153828.26048-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220153828.26048-1-davemadmaxxx@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_085553_770801_905FCB05 
X-CRM114-Status: GOOD (  10.28  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 03:38:26PM +0000, David Maximiliano Hermitte wrote:
> In kirkwood_disable_mbus_error_propagation(), ioremap() is not checked
> for NULL before readl()/writel(), and the mapping is never released with
> iounmap().
> 
> Return early with WARN_ON() if ioremap() fails, and call iounmap() after
> updating the register.

As the comment above this code says, if this fails the system is
likely to be dead in the near future. So in practice, this never
fails, otherwise there would of been reports of problems in the last
17 years since the code was added.

   Andrew

