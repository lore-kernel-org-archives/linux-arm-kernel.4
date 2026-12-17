Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0787E606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ORhauG1/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=hSIKc59Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Mk65e3wDX6fOJa+Ls44YQsZ1TLqLNOmm7U0cHtmBQm0=; b=ORhauG1/HWBGI1wPlQmJi2V32Y
	7wgADUoU/Ml36ByW2GZuUzZ4e/5m/nnv+eILme8WiVGEpJY6733Jm0tcL07d+ZZrYI6Pj5cCB94yy
	ajJF02ruR6zTi3O3NSwdwS2PhC9Qo6/6iDpjQlUyRfFA3idy6+Vb0yWYOOOswrdozKhI/cVgSkcN4
	U4812lHC3FsYezEvsNZEoIwgN5PCmFdT7lU1m9+sH90D1nZftoqANgmelMFNLfcqa2OWYijI788IG
	DyFe66YyrNOZypTyLs7MbFu13JJ0ekVwVjRpLbwroY7DXkFDrC5/ah9jPFr4ktPEVi0/tDp+R8KX6
	suNSKmvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQh-00000000IOl-2MSj;
	Thu, 17 Dec 2026 19:46:19 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQZ-00000000IJC-0fIk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 19:46:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Mk65e3wDX6fOJa+Ls44YQsZ1TLqLNOmm7U0cHtmBQm0=; b=hSIKc59Ylt+3eNRqyhlLltMN8d
	oFfSbk8HMp4lXpegevxKSEr6YO+ClpAzVScz9htKJzKSzAfT5GnbamTcMZ3h6/QGUNCjihXdYmjlc
	rSEWEL+1nnIiXK5Q2EDciP8tV8kZNFvM55IpXE5+H47nSrTJuhExidmpX4dk28M61jHs=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeHQM-005kVs-Qu; Thu, 17 Dec 2026 20:45:58 +0100
Date: Thu, 17 Dec 2026 20:45:58 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Suraj Gupta <suraj.gupta2@amd.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Michal Simek <michal.simek@amd.com>,
	Russell King <linux@armlinux.org.uk>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Daniel Borkmann <daniel@iogearbox.net>, netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, git@amd.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2 1/3] net: xilinx: axienet: Fix NULL deref on
 remove after MDIO setup failure
Message-ID: <fcbc80cb-7df8-4330-9cad-7bfe5482594d@lunn.ch>
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
 <20261217122704.3807004-2-suraj.gupta2@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217122704.3807004-2-suraj.gupta2@amd.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_114611_205344_239593D6 
X-CRM114-Status: UNSURE (   6.98  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:57:02PM +0530, Suraj Gupta wrote:
> axienet_probe() only warns when axienet_mdio_setup() fails and carries on
> binding the device.

Is there a reason for this? Maybe it would be better to make errors
here fatal to probe?

     Andrew

