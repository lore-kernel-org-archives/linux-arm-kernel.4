Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CF3606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BYPulBzI;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=mX4ROOi/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jyihEOSZLGe5IYe44QVhEolsYLsqFldS7A3eX2FxQEI=; b=BYPulBzIl/yp001zPHrpk70n0L
	ioPAjtG74h0hrZaioCPvskCJ8H5XI9woe9jAFSy1AdDt4Fz1/RFxguF/KKC+RQe9Ce1i2UbgRZDNu
	6WtgVVKVjg6wt4Xz1qjSZYcoot3KLmONhP5XrLeHkaxOq2fmaVQYQ1F3vNBu8EVNICvMLBWUKhMTj
	qjiVnqA8+LihafHBpGtnMq1NA9FL2SYAAljyTt+X0S+m484mxHE6HYqtQjZPx2LOgGvWHcbXh4Pxt
	68HN+l0Q9cZVZSPutiHHl+LIxHEF35hSwyhcEvWEszkv3o2q2uqyYYSuEkfsKenNRRgUiswBmEa2r
	KofBBFqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Cs-0000000Drhn-0RyR;
	Thu, 03 Dec 2026 08:30:22 +0000
Received: from smtp5-g21.free.fr ([2a01:e0c:1:1599::14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Co-0000000Drgr-03m7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 08:30:21 +0000
Received: from L30177.local (unknown [78.242.1.252])
	(Authenticated sender: vjardin@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 8D53F6013A;
	Thu,  3 Dec 2026 09:29:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796286612;
	bh=PIJloDIlsFkmlGVGpCOMHr8FE5n/02aqpdz6Oxzr1cs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=mX4ROOi/DCRTRzuZwqipAcjHsbeOhVuHHrB9bIjytCDNYaVxFzRnmsTXbcqiaLDsG
	 uWwFdB13AhMJ6nORBZ7vGQ15HMe8FTIfB6fuwXvFDD6U6Y6GyypWKseEMtZ888+bLb
	 lgO5i2r11ncbpfgr4KGdWqDglkHU6O0DcPHvI6LWGNzbiSOxMOHh3ApOuuhL8VebIs
	 jsT9t4n2zz+whmd7aQg7bqMIEIMv5vwhfrjB0oJgIX9Kz/3P0TOtIyifiPela0ZQQK
	 F+h3Xzd0StD5eQknqYgolBUaeltgdiLGsPY9/DxDZ+xA+Q8hU6g0oGuV1YwtFKy655
	 P/QkJzBzy/Zow==
Date: Thu, 3 Dec 2026 09:29:46 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Linus Walleij <linusw@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Shawn Guo <shawnguo@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev, Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>
Subject: Re: [PATCH v8 0/6] lx2160a: change the pad muxes through the RCW
 override
Message-ID: <axEoev0-d17JT5VY@L30177.local>
References: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
 <CAD++jLnRWZrLfyBGGOikx_eeYXirahuB7E7yuDhB6KoSAQoA5w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAD++jLnRWZrLfyBGGOikx_eeYXirahuB7E7yuDhB6KoSAQoA5w@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_003018_472155_3C114B9C 
X-CRM114-Status: UNSURE (   8.54  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

On Thu, Nov 26, 2026 at 01:53:00PM +0100, Linus Walleij wrote:
> Once the review is complete, can I merge all patches except the DTSI
> patch through the pin control tree, i.e. does it have the right ACKs?

1/6 now has Rob's Reviewed-by:
  https://lore.kernel.org/all/179615294580.2975946.1139966437623174144.robh@kernel.org/

so 1/6 to 4/6 have their review tags for the pin control tree, can you
merge them ?

5/6 and 6/6, the DTSI, for Frank.

Thank you,
  Vincent

