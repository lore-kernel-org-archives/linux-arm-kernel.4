Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5854606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 02:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=agxUtYs9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T3op7Tog9qvlmYSJHXnyR5QMPB0GS18TtuJfE1+UgJw=; b=agxUtYs9kS6Fkj9R/9cTb9pIZe
	PiSeLu8dIsqfY5TxkznuCPle/kj0G8ELFrxfLsl61qm92oyDnB98J5SCNzvD3G11f2JPPP3z3b+Ir
	buMIkztnHQEMHDkhNvRqy/XV/fLgnXZoN4BbipMhhRIL3aW3MOjsE+JS5HJBW7WAPUQrxTHaFVXqH
	TQiiewsfFEe1RMWUbnhEG5dPWjVqXGE2z+GoViyUUfbPMM7+yz8RnGWdKDVC7MzdYOce3cyaS5Q9e
	ieTYIGHiqUuGUbjDDEBPlH3n8cFJWcK+EbJdqHaNK81mWTf9DvdNb9lDIym0debIB62IOPAN9BY+W
	pOklN5jQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDm0-00000006Lc1-0dJ3;
	Tue, 01 Dec 2026 02:39:16 +0000
Received: from mail.alien8.de ([2a01:4f9:3051:3f93::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDlw-00000006LbV-1QD8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 02:39:14 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id ACC3A40E01E1;
	Tue,  1 Dec 2026 02:39:07 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id IfQ4HqojRNlv; Tue,  1 Dec 2026 02:39:04 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id DA05240E0140;
	Tue,  1 Dec 2026 02:38:49 +0000 (UTC)
Date: Mon, 30 Nov 2026 18:38:46 -0800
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
Subject: Re: [PATCH v7 01/10] EDAC/aspeed: Stop keeping driver state in
 global variables
Message-ID: <20261201023846.GAaw4zNheOnmaP9Y4T@fat_crate.local>
References: <20261130-edac-v7-0-3aaf6d243f07@aspeedtech.com>
 <20261130-edac-v7-1-3aaf6d243f07@aspeedtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130-edac-v7-1-3aaf6d243f07@aspeedtech.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_183912_555416_34001603 
X-CRM114-Status: GOOD (  10.50  )
X-Spam-Score: -1.9 (-)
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

On Mon, Nov 30, 2026 at 03:24:28PM +0800, Ryan Chen wrote:
> The register map and the interrupt number are global variables. The
> following changes need to keep more state for the device, such as a
> lock and the chip type, and adding more globals for that is not the
> right way.

Change that commit text to:

"EDAC/aspeed: Add a driver private struct

Collect all driver-specific variables in a private driver structure, like it
is usually done for EDAC drivers."

This is much clearer.

Also, what is "struct aspeed_edac"'s name telling me?

Your struct names should be descriptive and say what they are. For example:

struct driver_priv or so.

And then declarations like:

	struct driver_priv *priv = mci->pvt_info;

make perfect sense.

Same with:

struct aspeed_edac_chip

which appears later.

This is not an "EDAC chip" but an aspeed memory controller chip, AFAICT.
Right?

So "struct aspeed_mc" perhaps?

Naming is sooo important.

And so on.

Other than that, I cannot spot any more nasties.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

