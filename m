Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B50606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 14:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hWw5xLuW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDFYkN/a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ql/W+k1b9R/jurCdOLt5BlQfW/JtAg4qyeafBQM1RWI=; b=hWw5xLuWiU46wcH/CYYUHmITx6
	SgcLjf6Sy2O0dO1v+8guLJFkkxxMXLiYR9Q0bsmYysufRURLI9n4aXcx6zgEUWm6ovhmE85tx7QoB
	yCWae2XrhzPI5wQE8vDsC1smWTq3OtcW5mCmbfPBq4pY07rqV66X/5KjF2Ta/blJt8TMVwLlIj9LE
	RfONxfHcxZA0jeTIvUe1hYDi8C8ZyC/PTZen4aPtpHNjtmt0Tg5NHUNqQt9gNVbNoSzyhqQVAT86M
	3VFbxqwyUterw9aOvbQjs/utQe73qyqLfvndTja84CI3mi8ayBLUxQIsO/VwkmLIpQAq3WgUqusn1
	WnZ8TknQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdq11-0000000E2Fb-49XV;
	Wed, 16 Dec 2026 14:30:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdq10-0000000E2FO-0srF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 14:29:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3FEF961F0B;
	Wed, 16 Dec 2026 14:29:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C69441F00936;
	Wed, 16 Dec 2026 14:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431396;
	bh=Ql/W+k1b9R/jurCdOLt5BlQfW/JtAg4qyeafBQM1RWI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FDFYkN/aa49Khy2F+eG7I2EwFhtTF7B2XVf5BgklIJXTw0HdMm+kwXizJDr/Qom89
	 EnHVPOiiAhe6D+EQ8s+adl7/kKHVROggsNhbl/UYRdaqKOcy97d9O0jMk3iN90uqns
	 +Qgpov4DrSQbMO/OHiE/+oOljQtC8Uklb4chPVuYLEbUIH7+qhdBCKgQQCmaBcXUn5
	 EznRhdyDJXcwYvobJTopbNgA2msEMffqyiRNb4XDaYVpCXI3caCwcx4hh5PUNKzCYI
	 DkV7rzUK9nCXfuPkBOB7R9Q7i6zx86urUBizsaWI6188nE3OUzUlnSnA6eUR6UthNR
	 QMFMsuwAmDE0w==
Date: Wed, 16 Dec 2026 22:09:26 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: Conor Dooley <conor@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	richard.genoud@bootlin.com
Subject: Re: [PATCH net-next v8 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
Message-ID: <ayKbltY-I09V7Oh2@xhacker>
References: <20261215130541.17085-1-jszhang@kernel.org>
 <20261215130541.17085-2-jszhang@kernel.org>
 <20261215-sprung-devourer-e269335e6e79@spud>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-sprung-devourer-e269335e6e79@spud>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 07:23:22PM +0000, Conor Dooley wrote:
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> pw-bot: not-applicable

Oops, thanks. You acked the dt-binding before, I added your ack
in v7. I missed the Ack in v8.

