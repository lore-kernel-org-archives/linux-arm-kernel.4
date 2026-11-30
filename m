Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5695D606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sQbqamHf;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=rI0LlZ9m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cdOzs+tUgEWYjtEH+nvPeeizzFa6eszY0kqnk6yTKIU=; b=sQbqamHfttAM971w7GeNEeRah7
	04GtOvVDNF/CV52rQoD9BnIVM9yzGaAjmupg13XWwSOoU1LOs5M43rJSBLu8Rs1p2daTYnsA2Er3Q
	1/Z5QreJzsobc6KpIyOgI1hb32vySH7xoI11N7EQ2fb9BKQERToKmuAmKl3mSJtH2CtUlRbcwhCXw
	LF/iCz6msqgMAsQcpeEUTnMy3JYPUTzr4RU3JfNidRu8rb6lCqR7CL+hKHywHvqiZcyUV207OW2NX
	6dXfisIph/qCxAc/4WgRTRVEqnrujMv9M4CmVLm3zjdqaQ15AAvXYbtqh7lKx0DFwvr+JD0iqW1iK
	LJLysH/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxoI-00000003wzY-2UoX;
	Mon, 30 Nov 2026 09:36:34 +0000
Received: from mail11.truemail.it ([217.194.8.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxoC-00000003wyi-3NtU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:36:33 +0000
Received: from francesco-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch [83.173.201.248])
	by mail11.truemail.it (Postfix) with ESMTPA id 9C5601FB20;
	Mon, 30 Nov 2026 10:36:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796031381;
	bh=cdOzs+tUgEWYjtEH+nvPeeizzFa6eszY0kqnk6yTKIU=; h=From:To:Subject;
	b=rI0LlZ9mugfA86T0XnJv0VvDrJV1xrgpOpW2ZS54wE4GqNIj0d5P7Jap+3y14rWxr
	 bLHySeM34wFvV4/AG1zrhQRWuNX9o50p45OK5Ezda60loEY2hM/Lc62WLH7PgX9U+F
	 rlnQg0nf0eILWjELndHZQB6a7V78kKDP93Ilg8YiPh4l7DqIciZIe8cAfM/t2tIl9s
	 DFm7ppUcdRJt/GMPQL3eINmoR0fxMraZm4kFABxNGMgAwBCCOZfFHoypOwp94OMEem
	 1a1o5DjiasRxl2ZrAuCO14jevEmiPswE6QVodJVRqVvOuJ9OdoVndqsui/+/OG2p2m
	 B1dPJKYs6fwvw==
Date: Mon, 30 Nov 2026 10:36:18 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: ti: k3-am62-verdin: Add RPi Touch Display 2
 5-inch
Message-ID: <20261130093618.GA51218@francesco-nb>
References: <20261107202157.163218-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261107202157.163218-1-francesco@dolcini.it>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_013629_007113_B69F6B7E 
X-CRM114-Status: GOOD (  11.35  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Vignesh,

On Sat, Nov 07, 2026 at 09:21:56PM +0100, Francesco Dolcini wrote:
> From: Francesco Dolcini <francesco.dolcini@toradex.com>
> 
> Add a device tree overlay for the Raspberry Pi Touch Display 2 5" on
> the Verdin DSI_1 interface.
> 
> The display is identical to the 7" one apart from the panel compatible.
> To avoid duplicating the 7" overlay, rework it moving the common part to
> a shared dtsi file.
> 
> Link: https://www.raspberrypi.com/products/touch-display-2/
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>

No rush, but I noticed later patches that were applied, but not this
one.

I just want to be sure it's not getting lost.

Francesco


