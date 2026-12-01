Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF88E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I4IX8H0p;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jg5qZLH3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BkvvfYWdztbDEZ34MSWmJEN7wqNHBUq9DlCTmbbI7m8=; b=I4IX8H0paMX0M2No0mlRIv6FCn
	dRQFzH9DZjPxHGsRLrAQx9eclbdHIN8CZAV3tcELBl+h+/QP/j9oruFpiGgLBgdAm+1U9Tzvhqf2K
	ky2n6UDx+H7RSD9P4xNO5Nn4gei/uTD2ZLKjJMLz/NdH9HXKJKioeW5wI4y7DsyAvoqX/bFacslTm
	iBhTVpiQFPPEyimiEd40zartSlpJ6jPpHxBqIKgybCye/HNfxJcdS9bTJtfdkcDQWRy59cbEMOeef
	e9EjTjRW37gCCptWlo6FV63/s1zmHm5uQNT4dEenKafAsG6NoQteF4f62oz+M+CGS97m9ovWOQ2tG
	3RsfPlDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUWk-00000009NNL-2IQM;
	Tue, 01 Dec 2026 20:32:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUWi-00000009NND-3IuI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 20:32:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 36BCC444B6;
	Tue,  1 Dec 2026 20:32:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CAA1F0089A;
	Tue,  1 Dec 2026 20:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157155;
	bh=BkvvfYWdztbDEZ34MSWmJEN7wqNHBUq9DlCTmbbI7m8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jg5qZLH3pqywPg5rEDSX0kb8v/LjrT3NIacwJHPXu+VH31nUz5MOntk8FJwR4CPlQ
	 aNh/Z4rM7mawkYBbPJHvyK4kz0cAIGLpWsZlQbue8kBafrTa5ltjUXsB2+oHliTRtl
	 nTFsB66m3yIDaBfkIUronLLclVlu54SeRnWZeA5TCKaGNCBjN1lhJRhyiUpbocHQDK
	 BXizA+9qTBm6aaRwTVvZ/NAJqLnHzIPM8GSwML0FCDSZh4Y9qG1muHoV/2I7XAhOOq
	 sr1DVD4vxjsDvllrv4QRjcS5R+FE8/qcWzg11CiVwHSPvDkVJrfo93PgXqurQUkkEk
	 SejBL3bm582WA==
Date: Tue, 1 Dec 2026 14:32:33 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: James Clark <jjc@jclark.com>
Cc: Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Robert Nelson <robertcnelson@gmail.com>,
	Richard Cochran <richardcochran@gmail.com>,
	devicetree@vger.kernel.org, Nishanth Menon <nm@ti.com>,
	Rahul Sharma <r-sharma3@ti.com>, netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Roger Quadros <rogerq@kernel.org>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Vignesh Raghavendra <vigneshr@ti.com>, linux-kernel@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: ti,k3-am654-cpts: add
 ti,gtc-push
Message-ID: <179615715270.3754409.2517844007230404686.robh@kernel.org>
References: <cover.1795143925.git.jjc@jclark.com>
 <753a575720fa88245d12b19081741687271f6c2c.1795143925.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <753a575720fa88245d12b19081741687271f6c2c.1795143925.git.jjc@jclark.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 20 Nov 2026 10:47:00 +0700, James Clark wrote:
> The Global Timebase Counter (GTC) of TI K3 SoCs is the system counter,
> the one the Arm cores read as the architected counter. It can export one
> of its counter bits, selected by GTC_CFG0_PUSHEVT, as a push event
> output, and the Time Sync Router can route that output to one of the
> CPTS hardware timestamp push inputs (HWx_TS_PUSH). The CPTS then
> timestamps edges that fall at known counter values, which gives pairs of
> CPTS and system counter values.
> 
> Add an optional ti,gtc-push property giving the GTC CFG0 syscon and the
> HWx_TS_PUSH input the push event is routed to. The CPTS driver uses this
> to write GTC_CFG0_PUSHEVT. The router itself is configured separately, as
> it is for ti,pps.
> 
> Signed-off-by: James Clark <jjc@jclark.com>
> ---
>  .../bindings/net/ti,k3-am654-cpts.yaml          | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


