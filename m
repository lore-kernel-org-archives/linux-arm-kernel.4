Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBBC606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mJQkziYb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsIZu2Do
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KmcDcfA3mph41Zf2MAzqZLi6QFeT0Dlb343pmVJnsDQ=; b=mJQkziYbMn7/JAwGdsL7hbHnV4
	P2uXcpB/2oiMD5KhKebZq0YWrLpOdSkzoxxTvWylV8byoQ+81lA2q/cH38rH9EERifqLkksgxotkC
	3k+5rp0hTKk4YWGVwbyYJa/OHGBhKhdRmQLa/H5XasFztjIh5rBSDCLg3ieI4BDsCFM7YKIPi62O8
	nv5n6tn8tRRWCHyt5web8dMx/6x78kBDvwTx//af5Px8YwwiOlbSjIidXBUWp0zKNN/9el8ndfc+R
	WJQso6sZqCEZ4vnnmFirypDcy1FbwET7reCjk5Xmr8scnKnUTH75xoJ10g3nhFVNj5PfibTmgPHSO
	ahIcAEow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTnD-00000001i9G-3Il9;
	Fri, 18 Dec 2026 08:58:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTnC-00000001i96-2CvY
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 08:58:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E416C6011E;
	Fri, 18 Dec 2026 08:58:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3FFD1F000D9;
	Fri, 18 Dec 2026 08:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584301;
	bh=KmcDcfA3mph41Zf2MAzqZLi6QFeT0Dlb343pmVJnsDQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OsIZu2DoLu86vu6HlbUrDP528ppW9AGQKcFP5xYmLqDlf1d+6rHH12a+3ffqbdxV6
	 gftPTwAHqJfr/ZyP2QIpJm76rGBhV4c4/odUrL5MZOn3ezxyEe7xXCYusHbPGMHYO/
	 o4rvYM50Mo2syZNVyK3g5zEip4WH26/lk/7f7YHovvpO0O9vkeq9Q2sYNekdbo+PIV
	 cWUoifsIeFFj+6zdkcglzeoFO7kuwmtgFBVwz8F0LaXCzFcna4ScFI9KL7JKcVrJqY
	 R5i27P7CjvRkxsKF4sXeHx+Qy87UCjIRBp3IXnJ3l16ia6gU8uio/nnS35OzWZPwWv
	 Ripyl9EOlTdOA==
Date: Fri, 18 Dec 2026 09:58:18 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Anthony McGivern <anthony.mcgivern@arm.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Nayden Kanchev <nayden.kanchev@arm.com>, 
	Konstantin Babin <konstantin.babin@arm.com>, Linus Walleij <linusw@kernel.org>, jacopo.mondi@ideasonboard.com, 
	kieran.bingham@ideasonboard.com, laurent.pinchart@ideasonboard.com, dan.scally@ideasonboard.com, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v2 00/23] Add Arm Mali-C720 Image Signal Processor Driver
Message-ID: <20261218-ecstatic-glaring-shoebill-6f774d@quoll>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 01:26:08PM +0000, Anthony McGivern wrote:
> This patchset introduces a driver for Arm's Mali-C720 Image Signal Processor.
> The driver uses the V4L2 / media controller API and implements the following
> ISP features:
> 

Changelog goes somewhere here as it is more important/relevant
information so we would not have to scroll 10 pages of text.

Best regards,
Krzysztof


