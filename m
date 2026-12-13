Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70121606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 14:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GnPFpg9S;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=awTDhxW2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SPImumMDY1BQYGlCCUPIB5CAZ3elKyLQ/XMDSWq7JlA=; b=GnPFpg9S2ebl941GVOCKS+blAI
	mOmtHlO9Cb3HSzcWdodMm9sEO002MBNZn0inJIX94xwvTCVyfODRdIUB31QDVtociM/xJrK3Zltrt
	YXm576W8uJem10KmbtzNkPRsH2RtShJgDlyRZgGXZTUNcW78xLbwlWdU0NvqNN1d30iIMYfGNn1yI
	Q6giUZia1dT5/uVJrpxz2WjYRZcra36zqnblOMVbCtZvGrp4TYkxRhEAW61UN6lJDEJ9+EtNTgHJB
	x8DLrWjG6T3AKmovG4m9cAbJlXThaqdWJSZlQpgUtFxN/61DbH0dXbBMomO/y95mBJyZcLscUinmh
	xYL7Brjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckwP-000000059pq-3Wjm;
	Sun, 13 Dec 2026 14:52:45 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckwN-000000059p1-3ZEG
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 14:52:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=SPImumMDY1BQYGlCCUPIB5CAZ3elKyLQ/XMDSWq7JlA=; b=awTDhxW2P+Mglq5lRUsuFQiklL
	3264wHPx6u2W5BmyxFfaWdk/i572Q20RpoB8pK7hg5vl2lwlS3+oRmv7GxaOtmjWC+FYl+o02VxHt
	Lv6CmlSNUVUECFVAgGktNCjYpFAiGI03nE77Xw97137pz8O4/rKubPbnF/lUU9ERb4zk=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xckwC-004w7Y-5A; Sun, 13 Dec 2026 15:52:32 +0100
Date: Sun, 13 Dec 2026 15:52:32 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Rosen Penev <rosenp@gmail.com>
Cc: devicetree@vger.kernel.org,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"moderated list:ARM/Marvell Dove/MV78xx0/Orion SOC support" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] ARM: dts: marvell: orion5x: describe the SPI controller
 clock
Message-ID: <c47fbf07-55be-4384-919b-5ea94b6c0fa5@lunn.ch>
References: <20261212223955.127814-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212223955.127814-1-rosenp@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_065243_905906_ABD9C42F 
X-CRM114-Status: UNSURE (   9.76  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 02:39:55PM -0800, Rosen Penev wrote:
> The marvell,orion-spi binding requires a clocks property, but the
> orion5x SPI node has none, unlike the kirkwood and dove ones. dtbs_check
> does not notice because the node is disabled in the dtsi, but a board
> that enables it gets:
> 
>   spi@10600 (marvell,orion-spi): 'clocks' is a required property
> 
> The controller runs from TCLK. Describe it, as the other orion5x nodes
> and dove.dtsi already do.

The clock is not gateable on Orion5x, which is why it works. But TCLK
is the clock used.

> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew

