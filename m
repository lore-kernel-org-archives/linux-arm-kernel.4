Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7444606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YQKYOKH3;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oRCvUhrY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dpEL23IkveGlOYHlv0T8I9/5nWNT9NsBHtDgA7JRTyo=; b=YQKYOKH3IL9jjEbtIC0GmLWU/s
	GuvEYh16TLZVA9Y6HaTuLP3NUBGw2cAzKg9PylaOYW5x56xpcWxdGSm+g1GcBXrEhdtR1S/SOdHgx
	YUHjX0F/mwm3xhAvPyo0v6dlb20LL9ytYBuCoKWZY3l/rVivGMpfpq0eixTLdmwlnmG/Jzws8fUVY
	812nNtqpslpdkQUdZPIDD09+mvBZg6GGE+u5andyq90ojOQmK7cwKEhJwibVj9wzjakyb1dXO4Dil
	xetDkd1ucgisDc0Ry3eHc0YSSVLB1HP9j7rupmgWQyyLJ4TTZd0tmsE6piNirbFjByAp72y8h/K3a
	dIklZiVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY041-00000004S3U-2ZJu;
	Mon, 30 Nov 2026 12:00:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY03r-00000004Ryf-0dWL;
	Mon, 30 Nov 2026 12:00:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 816A261F7E;
	Mon, 30 Nov 2026 12:00:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EF811F00896;
	Mon, 30 Nov 2026 12:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796040046;
	bh=dpEL23IkveGlOYHlv0T8I9/5nWNT9NsBHtDgA7JRTyo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oRCvUhrYGcO02D1ok9T797/Yf7wcjbvvh3fEf0TU6qv1qhKtfChvqAuNnXICO7PHp
	 KZV/0cEM9eR9Rvz9Qwym9x8DTzWnA8XJy2AQ6FwnsGvdRp9HApn+DKuOkcFaollpR6
	 rtb3zTQMTL9iAX+Pwu1vwKsdxKyWNCnTVJqjdvDY=
Date: Mon, 30 Nov 2026 13:00:42 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/14] arm64: dts: allwinner: Add Allwinner A733 USB
 3.0 support
Message-ID: <2026113058-tucking-snipping-b716@gregkh>
References: <20261130053428.253765-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130053428.253765-1-alastair@d-silva.org>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:33:55PM +1100, Alastair D'Silva wrote:
> This series adds USB 3.0 support for the Allwinner A733 SoC and
> enables it on the Xunlong OrangePi 4 Pro and Radxa Cubie A7A, A7S, and
> A7Z boards.
> 
> It adds the USB 2.0 UTMI PHY driver, USB 3.0 mode with Type-C
> orientation switching for ComboPHY0, USB2 CCU gates, DWC3 glue
> support, an xHCI W1C port change quirk, and DT nodes.
> 
> Verified on the Xunlong OrangePi 4 Pro with a SuperSpeed (5000M) USB
> 3.0 flash drive. The Radxa Cubie A7A, A7S, and A7Z board changes and
> USB-C orientation switching are untested on hardware.

You are mixing driver changes for different subsystems and dts stuff all
in the same patch series, making it impossible for any one subsystem to
take these.  Aren't they supposed to be broken up so that they can get
merged properly?

thanks,

greg k-h

