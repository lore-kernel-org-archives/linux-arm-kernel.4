Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F0E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 02:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j7GLUCZh;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=SB+hJakJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VBebR7awtCGULYPLthwspcV46wy+YuhZaA4sOJg/5XA=; b=j7GLUCZhXKfjFJSh3NEvYfvpAt
	g58VyAnNqYncZdUOWAUSx7BFLHrptpJLoMyhfmyH88mQ+xbkPDhZCUxMuZFY72iG0o4jEY2+uJZ/x
	6uPCsz5G2lGiKl0lAU2qLeehK0Ve4slqCjHfSEtcDjGqB5cLGmM58EjJt2dsKiK+RMZY/pnUWQXh2
	0f1Hi+TUOrt/0QtiNvltTIdFm3a7N20P2WFrerpl1K1WPyaQahejjde9jg6jftAz7ePxwCvRNOqMt
	boQopawpZfTeK7cXAvfqRUzf+nidtXTtbwmThV4OeV9LV1xdgQ2ihwGucKgWXYMLoZLZwGVe+13Cd
	Gg9wQQ1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7Z4-0000000Ak4i-0Neq;
	Wed, 09 Dec 2026 02:37:54 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7Z1-0000000Ak42-0dTi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 02:37:53 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 0C5EB40E0268;
	Wed,  9 Dec 2026 02:37:45 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 4PhJ6Gnlk9fc; Wed,  9 Dec 2026 02:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796783860; bh=VBebR7awtCGULYPLthwspcV46wy+YuhZaA4sOJg/5XA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=SB+hJakJX4PMe6/JkU3NOU7E76rbxpNe4+mUqypvri8iyNXsjrSUl1cobCNiHDhyj
	 J6joDuT1w35D6FdqajAucIedxwADLGGgHNqrIpUBBoirH2c+62unw7SzJ5snaEUday
	 rV5VI3GxE0Nug6crrLb+E4VSN/SPG2Tub2eJpguWKGb56NOoyjuvYv7kaNym7JjNL0
	 qahgV9tc9oHyVKUQan5s49ATuClmYtiQmrJ0iljQEG3UXW4oN/qORgt1RlT8wo3ZdQ
	 j2i9MPcF8SP0mvl+uj+0LetSed0TiZnt7j/QUUFVh0nDtiopozLzSq3iOlHPcdT0GI
	 jsdSmywMdHVPKk+t56eIveygCypkzo7sO3P1f3ju8fmSk7rSn3H9rYT9+1zXlRg4VX
	 92UkYXd3KmGmSXGc1aaRGKtyAF0wkEljsVZKJOfyjOwbuDoFTMHF4qaS2kYBLmlLpN
	 Cz1uEUPG62F+AKVvL8pKx3U74o2nxYptlN3w9kutG0CdahnGCLBgHJG+r2x7iszaKm
	 V2x/aop9l/rcaFua0r/oEKrewk9yD7mWaMM6KEmQXpU5ivhQRBX3mhI451/VIvhwuk
	 W2AhSPKJ7/XS4QyR89I8+ZX4Hiyt84+dxCw4HdxcogOsJyCEzCHxkgR6uDGdk99wJ3
	 c2KWNpG1HLJqxX/a4s59kaFo=
Received: from stx.tnic (108-77-136-24.lightspeed.sntcca.sbcglobal.net [108.77.136.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 2C30040E0244;
	Wed,  9 Dec 2026 02:37:25 +0000 (UTC)
Date: Tue, 8 Dec 2026 18:37:22 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>
Subject: Re: [PATCH v8 06/10] EDAC/aspeed: Allow reporting an error without
 an address
Message-ID: <20261209023722.GCaxi-4slqb3HUxb3A@fat_crate.local>
References: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
 <20261205-edac-v8-6-8a27981a6053@aspeedtech.com>
 <20261206200701.GCaxXAZcRS625bMHbj@fat_crate.local>
 <TYZPR06MB792039B2F6A3AED7493B6E90F2552@TYZPR06MB7920.apcprd06.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <TYZPR06MB792039B2F6A3AED7493B6E90F2552@TYZPR06MB7920.apcprd06.prod.outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_183751_382519_1182D0CF 
X-CRM114-Status: GOOD (  16.43  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:21:38AM +0000, Ryan Chen wrote:
> That would drop the address on the AST2700 every time, but
> the address is only ambiguous when a corrected and an uncorrected
> error are pending in the same interrupt. When only one kind is
> pending, which is the usual case, the address belongs to it and can
> be reported. Only the interrupt handler knows which case it is, so a
> per-chip flag can't decide it.

Huh?

	If (mc->single_addr_reg && rec_cnt > 1)

gives you exactly that.

Sure, you would need to fix my version to do it this way but the bottom line
is, the single-address-reg thing is a chip attribute.

> How about dropping this patch instead, and letting the AST2700 handler
> report the corrected errors without an address itself in that one case:
> 
> 	if (un_rec_cnt) {
> 		count_un_rec(mci, un_rec_cnt, addr);
> 		if (rec_cnt)
> 			edac_mc_handle_error(HW_EVENT_ERR_CORRECTED, mci,
> 					     rec_cnt, 0, 0, 0, 0, 0, -1,
> 					     "address(es) not available", "");
> 	} else if (rec_cnt) {

This is an unnecessary mess with all the rec_cnt/un_rec_cnt conditionals. When
the situation is perfectly clear: 

	if an AST2700 *and* multiple errors

no error address reported.

Hmmm?

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

