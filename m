Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79727606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 05:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZVi06sBv;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=HpOWEYuG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZpZ4d1sWi7iJ56phl1ZrUOB7oZp6/wSF3hFnsaG6oQY=; b=ZVi06sBvKTVOutg+CfTmO0GPma
	N/6VWyDS2ElHZedJ4Z3MU5IvZSEXKE6uhPr5cEsw7bEfzw9cfz6y6dgusMtxWL/0bzm7bO4IrH/Z0
	1vNT8uZvtU984Q0aWypM9df53IegeauDaAbyZwFQwtLmQs7xqkOPEj5ARwYkNbhPfBNuKA6sg2fd3
	SmDMLyWRGOMuarxLhwSCbJSz3/GmmT0DtnohFqdBOz/6r8vaKcJfjtHZhodUNHJzHZfvoHsBvEVCz
	CgDLv2fY9PuuC5OOE5P3SqvlEPRZ13lj8kF2YbnjOsbtimrmExC9Gg5ELcqrRv7AwTyy7Uyku3fX0
	DhrkTNtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xangx-00000008DnT-0H5P;
	Tue, 08 Dec 2026 05:24:43 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xangt-00000008Dms-35op
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 05:24:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796707477;
	bh=ZpZ4d1sWi7iJ56phl1ZrUOB7oZp6/wSF3hFnsaG6oQY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HpOWEYuGtHUau6Am8L1iVPuJ7nfIp9J8lKT1LLSIvfHmBgwIjFMEqwUfdvJL0JkIi
	 lCevgjTUGeh2jT70q9jU/4n6TYx022zrr0T4vJ7l8pPs+E2vxL7EPX1wqF+/TpWR9Q
	 aVuNq2qOYIKTvy0nv2gTgMygDLDoPnxAraBZAJRaF0A1K/YD6ir5QJ/VOjvCphMkC3
	 d5SQqrplzQkzha+nhWbDdMVkBQmdvcH3iOdZZUgIc6+6D580YzoD79ZKscyQTt8Hgp
	 0LGUZDfTvOnEyrFjpqzDOu98DH9TKgx1h9MBjkpf3YCWOZNEvX888pNTAOpKmVQUq6
	 jGdgngujVmiuA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id E7637601B3;
	Tue,  8 Dec 2026 13:24:36 +0800 (AWST)
Message-ID: <f776e7302be98b5d25ca5c35bd30563c6ac8e1bc.camel@codeconstruct.com.au>
Subject: Re: [PATCH v10 01/16] ARM: dts: aspeed: anacapa: Add EVT1
 devicetree and point wrapper to it
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Colin Huang <u8813345@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	colin.huang2@amd.com
Date: Tue, 08 Dec 2026 15:54:35 +1030
In-Reply-To: <20261029-anacapa-devlop-phase-devicetree-v10-1-26ee3cf9d9d0@gmail.com>
References: <20261029-anacapa-devlop-phase-devicetree-v10-0-26ee3cf9d9d0@gmail.com>
	 <20261029-anacapa-devlop-phase-devicetree-v10-1-26ee3cf9d9d0@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_212439_975176_C4E0FACD 
X-CRM114-Status: GOOD (  12.37  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-10-29 at 21:38 +0800, Colin Huang wrote:
> This commit introduces an EVT1 development-phase devicetree for the
> Facebook Anacapa BMC. It updates the top-level wrapper DTS to include
> the EVT1 hardware revision file.
> =C2=A0
> A dedicated EVT1 DTS is added as the base revision for subsequent
> board variants. The EVT1 devicetree is derived from the original
> Anacapa devicetree and incorporates several cleanups and fixes:

Incorporating cleanups and fixes while moving the code makes the job of
review harder, as I need to account for multiple goals simultaneously.

Please avoid doing so.

>=20
> =C2=A0 - Remove redundant vhub pinctrl-names
> =C2=A0 - Use default SPI2 memory mapping

What do you mean by this?

> =C2=A0 - Fix dt-check-style strict violations
> =C2=A0=C2=A0=C2=A0 Remove p3v3_bmc_aux lable to fix '[unused-lable]' warn=
ing.

Can you please address these independent problems as independent
patches _prior_ to the patch moving the code?

> =C2=A0
> The top-level aspeed-bmc-facebook-anacapa.dts now includes the EVT1
> devicetree, allowing EVT2 and DVT revisions to inherit from a common
> baseline while preserving a single build target for Anacapa.

Please see the discussion on the cover letter. I'm not sure where you
got the impression that a single build target was required. I expect
multiple build targets, one per platform revision.

I understand it might be desirable to have a build target that
represents the most recent revision for the platform. That's fine,
please do so, but I'm asking that you _also_ have build targets
(devicetrees) that represent each specific revision.

Andrew

