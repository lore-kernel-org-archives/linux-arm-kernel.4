Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B364606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 01:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0oy8+Z/q;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=Ic9XTZrc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:To:From:
	Subject:Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=acvPXPpIIrFe/Gzpdn6SePxnPzM/HCDpgCGOVi67g3E=; b=0oy8+Z/q19S9ojFaZDmDkcuQkZ
	IX2h9BHDPMOce8HeNmAdttIS0CupWvl1U00uBSaRYgBxnY3Nq4rnNVneMZQo4tGllKlXj8HYIyCuJ
	+0DIMD3TWKypFrQ6oTaXbJLOds22u5aGD7Jf6Rt/WuQPpHEUkAiDV669bb3ZYW02cWgi1Ai4NqiuM
	EBB67+0M+FMmv3W0/9hAZETtFLdyzosfsOGDnBMcGXTlA5g4d7sfu7L4ZFpO8YhgM3X7VaxVK3BSs
	8+QugoUNgXyWn+HE1d8uAF0zwB3GXsInnZOItXTXLABqEMMIDmoJ9G1HQiLH9uTja4ey5iz5rpHzv
	3BZ0vAQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTE7-0000000Dett-4A3c;
	Thu, 10 Dec 2026 01:45:43 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTE5-0000000Deta-11j9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 01:45:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796867139;
	bh=acvPXPpIIrFe/Gzpdn6SePxnPzM/HCDpgCGOVi67g3E=;
	h=Subject:From:To:Date:In-Reply-To:References;
	b=Ic9XTZrcHHx4HBSks2gCb6TCqafDKJwCogGT0IB8Dhd7ip97abHHvKQ2ONUEsvu5b
	 hGCqfnl6zZxhRigfiY4olqVHRZ1Xhg0IXh5mjCDoUPnGfUW+iRkSfv0GVcFoXWhl4H
	 BmIdQOcnRO1HHGB87B2JLTHVUJjWXQJncuKPkNJU5573fs6sng4i34Fr+HDaa1YotZ
	 5BByt1rHsFS4Xs/miNnBZJS6yR26rpaWNNg1pJy87WoKWZu/D3jXVh9IBqVDZjarKK
	 VWOVlT3qTcaCyatSKc5Gh9jYjIrtwJLhA6ZN51apfaDd6Yo+D9NK3dMrlRPrsA0zK2
	 n7KjPMBS+WXuA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id D433B6017F;
	Thu, 10 Dec 2026 09:45:37 +0800 (AWST)
Message-ID: <fa1283caf07353f82d814ed8589f5fb01fa09a94.camel@codeconstruct.com.au>
Subject: Re: [PATCH v3 0/5] ARM: dts: aspeed: santabarbara: Add system
 monitoring GPIOs
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Fred Chen <fredchen.openbmc@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 12:15:37 +1030
In-Reply-To: <20260807083415.672008-1-fredchen.openbmc@gmail.com>
References: <20260807083415.672008-1-fredchen.openbmc@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_174541_684695_1D881B7A 
X-CRM114-Status: UNSURE (   8.75  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-08-07 at 16:34 +0800, Fred Chen wrote:
> Update Santabarbara Device Tree to include several GPIO expanders for
> NIC, Switch, and system monitoring.
>=20
> v2 -> v3:
> - Reword the system monitoring GPIOs commit message
> - Disable power monitor nodes for ICs that now have multiple vendor sourc=
es
> - Add GPIO line names for the JTAG CPU debug interface
> - Add SGPIO line names for MCIO thermal trip monitoring and UFM read-comp=
lete
> - Add a leak-cable-presence IO expander on the module boards
> - Link to v2: https://lore.kernel.org/all/20260421130344.2751662-1-fredch=
en.openbmc@gmail.com/
>=20
>=20
> v1 -> v2:
> - Add system power fault alert and E1S GPIO expander interrupt
> - Add switch board SKU IDs and power good monitoring
> - Add NIC1-4 power good monitoring, reset control, and fault detection
> - Update the commit message
> - Link to v1: https://lore.kernel.org/all/20260129073749.3155383-1-fredch=
en.openbmc@gmail.com/
>=20
> Fred Chen (5):
> =C2=A0 ARM: dts: aspeed: santabarbara: Add system monitoring GPIOs
> =C2=A0 ARM: dts: aspeed: santabarbara: Disable power monitor nodes
> =C2=A0 ARM: dts: aspeed: santabarbara: Add JTAG GPIO line names
> =C2=A0 ARM: dts: aspeed: santabarbara: Add SGPIO line names
> =C2=A0 ARM: dts: aspeed: santabarbara: Add leak cable present IO expander

Reading through the commit messages there are multiple mentions of
design changes. Can you please split support to provide a devicetree
for each specific design revision? This helps us be crisp about what's
supported where, and where we care about backwards compatibility.

I've asked the same of Colin Huang for the AMD Anacapa platform. Please
look through the discussions on the list.

Andrew

