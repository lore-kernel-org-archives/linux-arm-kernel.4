Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D454606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 04:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ncT8pxUL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VhT7NOTz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/f7J3Fb142FPeZy1tbov9GIhLU2jsntjkx0BtDiY+jM=; b=ncT8pxULomAP0bBpVwbPIFoWfc
	YPa2EzNdmscHlykxas7S4STudVlTsw51pEoZJbin6LjjJ/CwOwVZauIMj/k42eiZzMXPnvxSdxQ08
	1gyI43gg7/YZnD3EEkEqboFmeoEL9P9ADarBNah67j8DT5kgSuofx/OAZfCjP6qOU6ddIEfabq9dV
	V1tiZO/xRweyJdHKz/num8zeBJdREHD3FmYET+T3IKZemZFFYj4j8vHHG0kJHGnUsOCM1qmlb89mB
	A7oUMlPhQP4M9GfeQsqwOAWvZ8Fo3FfYgAv5H0sPegjzvXdArjBqRApj2Tgwa9JY3bfhmvJLWwQBp
	JRJ/RyfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xemWR-00000004497-3Y27;
	Sat, 19 Dec 2026 04:58:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xemWP-0000000448x-379Q
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 04:58:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 43624605EA;
	Sat, 19 Dec 2026 04:58:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E36A61F000D9;
	Sat, 19 Dec 2026 04:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656296;
	bh=/f7J3Fb142FPeZy1tbov9GIhLU2jsntjkx0BtDiY+jM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VhT7NOTzz5q4xgHwgFVVvAhLHETBHTuhm7hPVeR9LCvYPnCUgw6Fb6Le6hrNYJ0Um
	 twJ1/HpfgJqJHvsecjxgRQsWwZWkm/BLk9ie2JaSfWlV6D3IlWCFZUBU2GL8dJsaqK
	 MFQwR92X12+UgL4ZQsEEN80Jbvu72SobJygxzLNO0mPcz5nftxVKpFIKhZnggOx93u
	 LtTE86Hbn6WiCMHyzdmcgOhsL1a/wnWSwZ971Al0qRLYpCwSMTeDEripqb3cZBU5Vq
	 uN3hH+19CLtxZ6asBwxZ7tNM/9K9Nd4rPrIFdn5A0lROFzBlkjyZLB3dOevaoaMoMt
	 1BsgUK34C/5Lg==
Date: Fri, 18 Dec 2026 20:58:15 -0800
From: Kees Cook <kees@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Marco Elver <elver@google.com>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nicolas Schier <nsc@kernel.org>,
	Mostafa Saleh <smostafa@google.com>,
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev,
	linux-hardening@vger.kernel.org, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Mark Rutland <mark.rutland@arm.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com,
	linux-kbuild@vger.kernel.org
Subject: Re: [PATCH] ubsan: Allow sanitizers to warn when UBSAN_TRAP is
 enabled
Message-ID: <202612182056.5CE37FA56@keescook>
References: <20261217110524.2799846-1-kees@kernel.org>
 <20261219000602.GB1622007@ax162>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219000602.GB1622007@ax162>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 05:06:02PM -0700, Nathan Chancellor wrote:
> Because then you could just recommend people turn on
> CONFIG_UBSAN_BOUNDS_TRAP than having to turn on CONFIG_UBSAN_TRAP then
> enable all the other WARN options for whatever other sanitizers they
> have enabled. I see it more like the global CONFIG_WERROR vs.
> CONFIG_DRM_WERROR. CONFIG_DRM_I915_WERROR, CONFIG_DRM_AMDGPU_WERROR,
> etc.

Yeah, that is much more idiomatic. I was thinking about it from the
perspective of "maximal enforcement with opt out" but "opt in until
everything is at full" works just as well. (v2 sent)

Thanks!

-Kees

-- 
Kees Cook

