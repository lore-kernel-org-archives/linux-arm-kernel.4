Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7088606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 22:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IVEm2cZl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1tXcEs+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AKAYvqux3brP3+AnjkL1Cm1Wbe3iuSzlW4DjJ2QLMUM=; b=IVEm2cZl27tP20cN0k3XiQLN0C
	J+TYEKaCOIBFnyRICwywYFtFkPIjEZGgWOB5N/DZYqhDSgdqtP0gsP5/6mU9Y58RQBRaHP58SkVPK
	kHd+cEbKmanW8N6z9lXo25Qox2ApeVmUdbeJWmIQd9rCABdx0SGo+7guKZX7JXsMu9JSwbRWqfx6Q
	A5jGmpcPmcMBL5cpWUcSEKuaOZDBpZwePBofjlTboW/s/9MleKODgg18J5+y3W5k0CFxC4p6JdPfy
	tUZnpaeW4eA1j83IxR19oZ8ZQGS+sN0MpxGeJ7gjyN0ubO/DYCGan1yeWMq7r4QoFYAdQviYpCBbA
	yutDOyFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhwKQ-00000001Kvi-0ygj;
	Sun, 27 Dec 2026 22:02:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhwKP-00000001Kvc-28Sz
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 22:02:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7874C43E14;
	Sun, 27 Dec 2026 22:02:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E49F1F000DA;
	Sun, 27 Dec 2026 22:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798408976;
	bh=AKAYvqux3brP3+AnjkL1Cm1Wbe3iuSzlW4DjJ2QLMUM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F1tXcEs+MTIg9t0rQ8NgA73DvE6PEX64JmWs2Do07+j6Xx+AkMs38QIdyT1BNB5yV
	 3hvzEllleM6xjyDYkpMtrjPCR9stw89YLFGtPtBGtz4Ob2B/kFuSamxRirZfEDUEgo
	 XySziybXbcMyfx1EkyEt+jjR7OWHyMBaJjtvKxCnP/WbbjeZ3zMZdOtgZSCgTPwzyX
	 ixPRXTHcM59c8D0dLAWjeE8S60cEGZsmzNvM5QlY+ev1dxMFhWAPRdpT/Qmj8L7zE3
	 hMiMs0dm4k/+K321Xf6xirIHzm+zO2QYcXtSx1Ssq6A0OuuPIQTHwObCgMoX4wqNl5
	 94ZQzlmRjeAGQ==
Date: Sun, 27 Dec 2026 15:02:51 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Linus Walleij <linusw@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: allow big-endian kernels to be linked with LLD
Message-ID: <20261227220251.GA3036516@ax162>
References: <20261226182336.25194-1-pepe.schlehofer@gmail.com>
 <20261227193039.GA885922@ax162>
 <20261227214705.1537-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227214705.1537-1-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 10:47:05PM +0100, Josef Schlehofer wrote:
> Hi Nathan,
> 
> On Sun, Dec 27, 2026 at 12:30:39PM -0700, Nathan Chancellor wrote:
> > I don't think there is a point in taking this patch now that this symbol
> > is deprecated and made not selectable with the dependency on BROKEN
> > added by commit fe91e4e9da70 ("ARM: mark CPU_ENDIAN_BE8 as deprecated")
> > in 7.3.
> 
> It is deprecated, but still selectable on ARMv5. The dependency is
> ARCH_MULTI_V5 || BROKEN, and ixp4xx_defconfig explicitly enables
> big-endian. The patch leaves BE8 behind BROKEN.

Ah fair, I had misread that as '&&'.

> I checked that defconfig on a79543c10b20 with Clang 23.1.8. With GNU ld
> it stays big-endian, while with ld.lld it silently switches to
> little-endian. With the patch it stays big-endian with both.
> 
> IXP4xx can also run little-endian since commit 2262f02ac2aa ("ARM:
> ixp4xx: Relax endianness"), but OpenWrt still uses it in big-endian
> mode. So I think the patch makes sense as long as BE32 is supported.

Yes, I agree.

-- 
Cheers,
Nathan

