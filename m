Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1A3606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 07:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bttkYJNi;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=LZ9bajNz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y6rwliEUSGC6wzVbG32QWc2QtSOtbbxQIB+ZnbvgO0M=; b=bttkYJNiS5fqfK/To1SZJnZ1Kn
	6Z4WttlZXNpra+BaRhEK3ZWCD/auYrhrnRtz+TFy5GzdRvjs2aw1MC3favFlFXSJe99NkqavXCpve
	uSMiZ1kiXio2mfxRzspFnLBYBgzIJcwqKamqUp9roKqg0pECpfx4TRH88zaR8jFHS3yZuEB7fMHso
	O/bURS/uCl6nQXIirJSHxC3D6FIbligMJWSuTDJImF2YkFmSXu8wc+EG7CL7D9FY4KRQ/EOdM8Fs4
	nR8UFzj4tjTpP+qTWaWthDKYSznvkaUgAD9mNK+zEtBNjYa2VcW2uR/JdwH5UfQuepKx6hN5bz7ZI
	6jvzZweA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1j1-0000000Dn0e-1paC;
	Thu, 03 Dec 2026 07:59:31 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1iw-0000000Dn0L-1pL6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 07:59:29 +0000
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id E94C41FA58;
	Thu,  3 Dec 2026 08:59:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796284762;
	bh=y6rwliEUSGC6wzVbG32QWc2QtSOtbbxQIB+ZnbvgO0M=; h=From:To:Subject;
	b=LZ9bajNzRrojO8YDN5yrJhgPhcKZQ7Vt3C/bYt3bdBWQfJ1Rw0zlt9zQfypxJi16V
	 yL8rfPA2WqooZgXpPxE9anmND05iTfP9jC3Jr0OlSDg4RvY2NE/ZAR6HdkMmYTTh+2
	 6YAQyhDDcPdg0Q5Q/iKF8Wd60qFv/JXfdTavfBqPYTL1jEmrqMLcwVU1+U0WSH71W0
	 vD4p3MBtbM3ZMU38c85ig57pes59gU5LeUzYdtKhQaSX5zhbyKBsrlCn9ai77oWyMS
	 FaAYkFvcAW/RdUchp5nq3KGS6q5eHEFvhKI2+lB1gCC+JEsKbK4naSxu9rrpehR3l/
	 GwsJbNk8fBiHQ==
Date: Thu, 3 Dec 2026 08:59:18 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Matheus Barbosa <code@matheusmbar.com>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Matheus Barbosa <matheus.barbosa@toradex.com>,
	Leonardo Costa <leonardo.costa@toradex.com>
Subject: Re: [PATCH 0/4] arm64: dts: ti: k3-am69-aquila: Add Lotus carrier
 board
Message-ID: <20261203075816.GA24263@francesco-nb>
References: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-am69-aquila-v1-0-b0cc598db8e1@toradex.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_235927_639670_031D0292 
X-CRM114-Status: UNSURE (   8.87  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:42:17PM -0300, Matheus Barbosa wrote:
> Add Lotus Carrier Board mated with Aquila AM69.
> 
> This patch series adds support for the Lotus Carrier Board with the
> Toradex Aquila AM69 SoM. Lotus is a carrier board for the Aquila family
> featuring a small form factor (Nano-ITX 120mm x 120mm) and built for
> volume production.

Reviewed-by: Francesco Dolcini <francesco.dolcini@toradex.com>


