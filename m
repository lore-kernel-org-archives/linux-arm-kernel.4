Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A918A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 00:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bowPSu66;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiANH9JI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KI/2B1uQ5a4134z0TfmhQQajP92Eo2VNQXFeCYYx/vU=; b=bowPSu66K6Xbb2EpZdixIorWYB
	V/DZqP8dLrf0KEuC97lIYktjGYPpFyDUQchEx8JeuYiPio1rQ+jjvENoEBA9lWvvMJ8HizD8fcs7g
	aTm5GEnP666rMhfeD2dsrLCnUPxeRxfFTB90EJGWSWsHI/Szvn/XAx5G1UacqoHliECR59N69OB0S
	WywnCBjg0WkGXcWV/PD2TMCC+1ctwDiv7CTUAZGd66tJWHelSl1YBDVzS66nm6o2awYG+kSEPZXgn
	KhNci2eisAyImxw1NgoUn/Pk3e3wQ2IdzD7O2+CODx95NNDMyzqb6Y4gHVxKjfxnH4fZvUr2gX/1f
	lUrD9CKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xehxl-00000003ngN-0B6G;
	Sat, 19 Dec 2026 00:06:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xehxj-00000003ngH-2qC8
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 00:06:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C614A41152;
	Sat, 19 Dec 2026 00:06:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17FC41F000D9;
	Sat, 19 Dec 2026 00:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797638770;
	bh=KI/2B1uQ5a4134z0TfmhQQajP92Eo2VNQXFeCYYx/vU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LiANH9JInQpMmxEVQ+FkOsTphZWBSzxf+QKtMpGVfyCkcouGayEKrX3VVZl/08Aop
	 MGTifJkODORG5GgjeO5hggwn59an1QKc/+FQvSgIVaSgsywADa7VEdYZ5wEpnXWtpD
	 JVMd15rkxMuVXv/X2F52PnFf07WU5e6zOjgvHrhxYZ6TYIzP8h7Jon+dGqOHSgadIy
	 1CSfkQCk5TmzTbLsRefZ4cEcYVYXiYRVebBfNaA5T/321vBV6s4Ulq0aH535asGdMl
	 PMATWBA83Bk5lI4NdGLCeRFJH7GHG/yYNejwQ4/UKnPwndF/k71hkjQTs3fhkVBBgU
	 qtS3+d73CL2Qg==
Date: Fri, 18 Dec 2026 17:06:02 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Kees Cook <kees@kernel.org>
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
Message-ID: <20261219000602.GB1622007@ax162>
References: <20261217110524.2799846-1-kees@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217110524.2799846-1-kees@kernel.org>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kees,

On Fri, Dec 18, 2026 at 10:13:01AM -0800, Kees Cook wrote:
> UBSAN_TRAP applies to every enabled sanitizer. A kernel that wants
> out-of-bounds array accesses to trap therefore has to either trap on
> every other sanitizer too, or give up their warnings by disabling them.
> Bit-shift overflows, for example, are often harmless, but are still
> worth knowing about.

I am just curious, is this something that people have actually
requested? I find the position a little odd but I guess I can see the
value in being able to treat some sanitizers as errors and others as
warnings.

I wonder if it would be better/more intuitive to add separate trapping
symbols than ones that downgrade to warning. As it stands, this is sort
of the equivalent of

  -Wall -Werror -Wno-error=... -Wno-error=...

to default to errors but turn certain diagnostics back into warnings,
which seems like a riskier/less maintainable scheme vs.

  -Wall -Werror=... -Werror=...

Because then you could just recommend people turn on
CONFIG_UBSAN_BOUNDS_TRAP than having to turn on CONFIG_UBSAN_TRAP then
enable all the other WARN options for whatever other sanitizers they
have enabled. I see it more like the global CONFIG_WERROR vs.
CONFIG_DRM_WERROR. CONFIG_DRM_I915_WERROR, CONFIG_DRM_AMDGPU_WERROR,
etc.

If that does not work for some reason, it should probably be called out
somewhere.

> diff --git a/lib/Kconfig.ubsan b/lib/Kconfig.ubsan
> index 1ecaae7064d2a..c36bd64d11687 100644
> --- a/lib/Kconfig.ubsan
> +++ b/lib/Kconfig.ubsan
> @@ -35,6 +35,14 @@ config UBSAN_TRAP
>  	  out the details of a UBSAN violation. It makes the kernel log
>  	  output less useful for bug reports.
>  
> +	  Sanitizers that should only warn can be chosen one by one with
> +	  their UBSAN_*_WARN options.
> +
> +config UBSAN_WARN
> +	def_bool !UBSAN_TRAP
> +	help
> +	  At least one sanitizer warns instead of trapping.
> +
>  config CC_HAS_UBSAN_BOUNDS_STRICT
>  	def_bool $(cc-option,-fsanitize=bounds-strict)
>  	help
> @@ -65,6 +73,16 @@ config UBSAN_BOUNDS
>  	  to the {str,mem}*cpy() family of functions (that is addressed
>  	  by CONFIG_FORTIFY_SOURCE).
>  
> +config UBSAN_BOUNDS_WARN
> +	bool "Warn about array index overflows instead of trapping"
> +	depends on UBSAN_BOUNDS && UBSAN_TRAP

All of the WARN symbols depend on UBSAN_TRAP. Placing them under an

  if UBSAN_TRAP
  ...
  endif

section would help clean that up, although I do realize that would
change the order of the items (but maybe that's still okay?)

-- 
Cheers,
Nathan

