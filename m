Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8373C606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 01:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ym1mzgwt;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=XFxnKdai;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=b8TdKtf3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pbwLNCIGbI+0EyG06VQgm2g1FxMVSjK/6Z/REXzSejM=; b=ym1mzgwtzTGXOwXdXxTx7kzhX3
	RufVO3XL/4P+J/LFrSFdwLOMyXzfUz2ATK3D1YPPeFd0GcMtIWhCI1o27rXIEK7M78sGGl5bw6vdH
	nT4SxSdjPWKbfzCoT/6VwCyLlrDk4bSOVz57w1tDTEIC4GCXcw1EyqcnmMOiJI+wDCgaTzYNZsVVc
	bGKU8tnglIFrJxE+AoUxV8Ew4KNeYRd050tf9b40Ra9cJjTEnu+1Nz80h0o7QECC5vhiSPCxzqLQ2
	YflbJ/fkGGSQ+vj4zoCQqdrUx8y4VN9r1QQM1XYuJg7Q+175KnruX8BxUXiItnErawFUnIo91raBd
	MhtcYnUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNFy-00000000zXc-2S69;
	Fri, 18 Dec 2026 01:59:38 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNFx-00000000zXG-35N0
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 18 Dec 2026 01:59:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=pbwLNCIGbI+0EyG06VQgm2g1FxMVSjK/6Z/REXzSejM=; b=XFxnKdaiQiv17uYIHbYTsUhMNA
	NZIrpIyBqpwVDWxLnljNpGph8MQgDEjR8DBihpBCICTWlGuq3nyq/sbXyc22QW1s4vz2rDw6cN+yx
	Rgy1CxCU0eWY7udHatiVZLuzKSBthjQej9X63qHa9wMxAp1aHC5+9DtZduQhne357sAmY+WOtduLM
	53fjbCIji77rE4zvu9XXzHGOAv0KT4r2e5YZjKb9uQoP0jjs9RuukXGYCZ4vuzKM2v+0iXOLvRNyZ
	jye8Fx7KdKC3YYrd/BDqVCC228IPsSpXGa6xitk+qMbVo29D5ohHCuSlT8BSTxF/+8QKk6u22gRHb
	rU1e9FPQ==;
Received: from smtp.cixtech.com ([140.207.15.114])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNFt-000000089UC-3kqH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 01:59:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797559261;
	bh=pbwLNCIGbI+0EyG06VQgm2g1FxMVSjK/6Z/REXzSejM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=b8TdKtf3JEmqz1HKBw6KYRIbtA+KDhWhJBxCHVql2bpF1rDOtGdCVDTcW8W23xKa3
	 TCDVCKu4X9hirGXIajnmiKhsCBLrFnj84MPvpNW6KvdleaXulWpncFB3TeT689BRM7
	 DC0ek6Et++++Z4mgXe090C6ybaW24ca2MG3gydJEfON6KWKMAbSDTI1ajuQZRoNc5S
	 xqJMgRvPIlk++efj88kN90t+HlftEwBtjFxUecWb77bjvgT/RRZJKpQxrHIwY45uqk
	 yrpV5BoE9KbHEh2hjyFXxFbodEDjGACGM3bd1rdyxm8fVC59kWKpXCDxoRXNGnrrHs
	 1IvPVLlCwrwIA==
Date: Fri, 18 Dec 2026 09:58:56 +0800
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
	fugang.duan@cixtech.com, daniel.almeida@collabora.com,
	aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org,
	akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v5 2/5] drm/panthor: Support disabling system cache
 allocation
Message-ID: <aySTYGgImnzAaf9b@cix>
References: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
 <20261216123226.1848422-3-cunyuan.liu@cixtech.com>
 <ayLb-696Afqcw-Aw@e142607>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayLb-696Afqcw-Aw@e142607>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015934_361326_CC8B7034 
X-CRM114-Status: UNSURE (   6.81  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Liviu,

On 2026-12-16 18:44:11 +0000, Liviu Dudau wrote:
> 
> With these changes:
> 
> Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
>

Thanks for the review.
I will address these comments and pick up your Reviewed-by tags in v6.

Best regards,
Cunyuan

