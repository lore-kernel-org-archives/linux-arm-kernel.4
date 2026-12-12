Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9822A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Am7GSI2k;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=KbHA6wrf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=so5L26jaUUtljAK6uFP/DF1DEa5mFJkMMs6gfjJw2ng=; b=Am7GSI2ko2nFUPJz6iZWHf4Mle
	WmUZCN0aZ3PHLEsk7vrxg7aTYhzppYKhc7fyolamdb3n3PlLHmKrjA65+i5/P4QfL63iMhGJGEvgH
	wC4BehHsIDpkJoO37J+bxtx5Rm3sNUrFzC0V3LlvJFbZ6GLN5K0OUU9TTKvjjTVld3Rj4zCm1nMIx
	87Fo0hs6IKJw6CgK/9FPdAjQdtwqMLM3lEeuyswlmXjdwND8MTF2LEGsG/Nc7wihW1d5nL3RaCpOg
	F7hZCa8cPJ5Sij6OX0CzBxn2rH5v7/mm2UVYYddmpqizpUyfiooPOizLVhhpHd+mjGZdmEBS0AHQp
	vJucbNkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEeo-00000002TWy-1fGt;
	Sat, 12 Dec 2026 04:24:26 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEek-00000002TVI-36kR
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:24:25 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 6194440E0225;
	Sat, 12 Dec 2026 04:24:16 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id I_CKRSeyeSzX; Sat, 12 Dec 2026 04:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797049452; bh=so5L26jaUUtljAK6uFP/DF1DEa5mFJkMMs6gfjJw2ng=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=KbHA6wrfZfi0mSaDEuo/PpjWwMveiEln3x+AXblqL7RCIvepoYNQsF73m9I+nqGF8
	 yfCLAhtIDF/qOgyHatdxQh/rG0xEpDj4W6Rx60vdIey5CiiLoVRRC4Oq2EUhkUgi3O
	 1V/xHE+nHdtEjW59K0Q1BgJn3kcoONeYkf8vmUKGktp3VPSeAQzFAfEjyPSi4FH9OT
	 qpDxTDMezLl2M06qaU/cHOf5eFNk/XdXF30ojVKLz/elCXE0JPJpi3yDLNXMphaRU2
	 TdGOABFeWiIjRoZhw7C0wTvfsri2uWJAn2RVdD6ZmsOwjhaAWL8iWk9gmCtcwZILYL
	 owd+tIbA2P6JwKFMIPImqDFgIDb5CzgDlDFTCYVGTqoDS/3qjWF4pRiZG9kUlcH46t
	 7Rj1Xp/n7AOyEiR8XlZNC21S4+nKWPoqUqcBBxPCPny50/pATo6XL32DfQ+Ch33ny6
	 mdICNi3fHLhRlMILGnY56W3WXwSWffLYG2zF2H8WXp3TUsES1kNQbDwd6sJSDd9YmK
	 dKxzaUDMJ1O3hVPwpVbXHHP0f3GdZpGq72+yk8NAt34I9YBr5Bj1F2cY5Vkiy1VyGC
	 T07L7eUhGrzdnmhb89FXwdBVg+Wvc+yUKMJopTdhERAtK8UDi+5GT/MHedh0KvzBX6
	 sZ8x+Hqvu+VUfXqlGb67Ilpg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id DF88D40E00DC;
	Sat, 12 Dec 2026 04:23:57 +0000 (UTC)
Date: Fri, 11 Dec 2026 20:23:54 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Subject: Re: [PATCH v9 09/10] EDAC/aspeed: Add AST2700 support
Message-ID: <20261212042354.GFaxzMWjErptOmzAZx@fat_crate.local>
References: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
 <20261211-edac-v9-9-c8fa9101bb42@aspeedtech.com>
 <20261211065151.GGaxudh9xevJw45GNX@fat_crate.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211065151.GGaxudh9xevJw45GNX@fat_crate.local>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_202423_001320_BD2194C3 
X-CRM114-Status: GOOD (  20.15  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 10:51:51PM -0800, Borislav Petkov wrote:
> On Fri, Dec 11, 2026 at 11:06:21AM +0800, Ryan Chen wrote:
> > Add support for the memory controller in the Aspeed AST2700.
> > 
> > Unmask only the ECC interrupts and mask everything else, rather than
> > trust whatever mask was left set, since the driver doesn't handle the
> > other events on that line.
> > 
> > Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
> > ---
> > Changes in v9:
> > - Report errors through count_errors() and mark the AST2700 as having a
> >   single address register.
> > - Also clear the interrupt of every error whose counter is non-zero, so
> >   that an error counted after the status was read isn't reported twice,
> >   as reported by Sashiko.
> > - Retest and update the log below.
> > 
> > Tested on an AST2700 by injecting a correctable error with the memory
> > controller's error injection; the failure address is above 4 GiB:
> > 
> >   # mw 12c00000 1688a8a8; mw 12c00080 31
> >   EDAC MC0: 1 CE on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0x406043 offset:0x510 grain:16 syndrome:0x0)
> > 
> > Each injected error raised one interrupt and was reported once, and
> > the interrupt status and error counters read back as zero afterwards.
> > ---
> >  drivers/edac/aspeed_edac.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++
> >  1 file changed, 76 insertions(+)
> 
> Sashiko has a question here:
> 
> https://sashiko.dev/#/message/sashiko-outbox-262515%40kernel.org

In any case, all but this one enabling AST2700, queued.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

