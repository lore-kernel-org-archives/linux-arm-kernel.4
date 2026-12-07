Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6EA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 06:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tu2T/TOf;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=jOAY9qa/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zSmayX5TxgnVMiN79B2f2lKwXwOmsO1kVuvkZsfE6UM=; b=tu2T/TOfU00JS1w7nVnZ2xJuZa
	O/5pvaZ+nizT5aG6U+S1DmQS8m9GegZqD7ijV6o9LiUT3UDkQnbOQ1aW1UjdtQ1YSX//jevOISb9M
	68lZo0BIKhgC7aRtKWyVpVCMavV6aCetMJmESfPkC1oIel5gcpZVjXIcZtaolZ7zPzaNpVR+9/GKi
	Osi8g7yKSK7bk8PSIlPS8zTjzTkkpRXZvyEn59McE8dU+jrfKgUdaB5HQSfQjvdkZrQupKmls3DK5
	lf45kQZN1EtuqVNhUVR/OeYaXAOlkd3X0n57JQ1UUHF8LaBTqg3uNRzjUu6VZtmchD9kTKpy+xsNO
	wlMDTvxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRsO-00000004glm-0JF4;
	Mon, 07 Dec 2026 06:07:04 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRsL-00000004gkz-3B3e
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 06:07:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796623619;
	bh=zSmayX5TxgnVMiN79B2f2lKwXwOmsO1kVuvkZsfE6UM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jOAY9qa/1f8s9FiLNEkSTIWONkBUDB79EBYziOrlz9BETHlbnWL/WI4XrcTUcDQRv
	 ctRb9klXMIS/9ezZJ/W9yRXKIkhp657DFWmJnF4vrTKafXL9soTK4zUyqr0iqp0s/+
	 wsjJrmn3zLlPO4TEMBM5bF7nFGFFmCMTTYOvgUO7hcJ/YUoBNHb6GUFgoS5zO+ChEB
	 eqPnhEnzrk6ZWEEvexIheR2PvMsGE6LKwi9eukfzlGCqbPC/IzGJShiYgjW4MmqJa0
	 Vw5w4zzmrrXeCzybU2/HVwiZM+2jIJqxKdDdlDoBJKv14QL0y21XiVT7TIP22HcXHG
	 tYQ0LgTw3Y3cA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id F4053611FA;
	Mon,  7 Dec 2026 14:06:58 +0800 (AWST)
Message-ID: <ae0372a6d840aa1a15bae492a6b1f771e16a2b8a.camel@codeconstruct.com.au>
Subject: Re: [PATCH] arm64: dts: aspeed: Enlarge AST2700 EVB kernel
 partition to 12 MiB
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Cooper Huang <cooper_huang@aspeedtech.com>
Cc: billy_tsai@aspeedtech.com, chin-ting_kuo@aspeedtech.com, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, joel@jms.id.au, 
	krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 robh@kernel.org, 	ryan_chen@aspeedtech.com, vince_chang@aspeedtech.com
Date: Mon, 07 Dec 2026 16:36:56 +1030
In-Reply-To: <20261116051541.3503805-1-cooper_huang@aspeedtech.com>
References: <bc6e605a8c5bee59ad9bcbce5f4fe775c9c3324e.camel@codeconstruct.com.au>
	 <20261116051541.3503805-1-cooper_huang@aspeedtech.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_220701_992373_7EA933CE 
X-CRM114-Status: UNSURE (   7.57  )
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

On Mon, 2026-11-16 at 13:15 +0800, Cooper Huang wrote:
> If this sounds reasonable, I'll send a v2 with the rationale and
> representative numbers in the commit message, and with the SDK
> history described correctly.

Yeah, okay, better to do it now than later.

At least the change affects a dtsi that should be only included in the
EVB devicetree (judging by its name), and isn't currently included
anywhere else. That said, I'm not sure the name is helpful - why use a
dtsi if its only intended to be included in the EVB dts? Anyway...

Andrew

