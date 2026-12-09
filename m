Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D98606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1ka16LnR;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VOebDFyR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2J5sPY59/bwmtKGpIAXk14j6WMg15pQGcgnHta/adwg=; b=1ka16LnRMRx5q/
	K3VgV+0zcpKDPmJTG2l8uASbd1xG2AiDHg//rAybOWEw/jSkesSqUeuXO1Lfy56VwkfYwk5Zu93oA
	RtCYao2VU8FWnwBJQVbnkiQlV9qGTOapkrCsY9aYLSHXniOWne3fEhIbMjGTCpzxywN6xbKZR6eVE
	e6CPP/u5+zP9gjYOkZvp4L5aIfxj/w0L7lQCCooml1qfxHbAHNoCu3osp+qhq0lNl1Sy8XwQTeNMd
	BLtPP0AR54bd7EG1PQVplsIMM2IzIXal7P7123gqYGkXOESbAUb7GSr2VUpshkZkwceaXLifLOmeW
	ChPH+6bs0h81dDKVxlCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLg7-0000000CslE-2dqQ;
	Wed, 09 Dec 2026 17:42:08 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLg5-0000000Csjm-0Fzo
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:42:06 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so895476f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:42:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838121; cv=none;
        d=google.com; s=arc-20260327;
        b=TpvSDwMiQyxMFmjzGo2C3FFjUHaR1Eul52BiFPMRPnHlUWdG/Y1lJHcfb05fksIO8H
         mdtKXbfJoK4oXds/pFKpvuqiu99AbUffdLSSKxUullf31eT2RBiX+tEYiu60A3xYOJJ4
         7mW7NMIA/ixqMs2HeIGcGxZrhM0IKUp7RbLXzcjO3GJAEf2TWzv/xY3yaPAPyNZA7idJ
         hEXk7kRFYR7hJvPYucLgYTrjkbhT7y5xVUmYm8K8oHW5jA/4x/W7/oPfJpuNqrE12r/3
         5xhMXBdFpAF0gx4mEjcKDN2iot85vi+i+2GWdcE1GJYasDFChDGpL16GHNbfhHhBL3bk
         3Nnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2J5sPY59/bwmtKGpIAXk14j6WMg15pQGcgnHta/adwg=;
        fh=oS60Sf9o3w0rc1V3bTlTetl7H/ALnKxyBI8pKCSLmnA=;
        b=cuZwVVWecXabHsJpT0rOOHLgXiCIMu9KQKBMc6gkT0gnwGL+Zz+Ci65mu7gb37jmj7
         3+Ho6Qfzpk4qutIrcprEp6PwD9KYhj3R9yIjENadbDxwH9OFSMI0UIoDoBL0HkmSh9jc
         IFYd6xx3H8jrqbvlo/5esy+ICmCXkZKza6MY90G6Ph3f/rWSo7koRjwb39B5UKP8vXyR
         x2Kr3LLXMllqnz6d3RAAsQcd3Fi9rdad1iSmI3WEdLRsD/9sKL+rLoD+EmfcbJEklELI
         raEVJyqAXJkuM8uU6rQRCoB59RYJ4rrdMgi0jeVzEJhKL9nkK8I20QXkMH2/EMFRghkC
         p3Mw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838121; x=1797442921; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2J5sPY59/bwmtKGpIAXk14j6WMg15pQGcgnHta/adwg=;
        b=VOebDFyRF5pBv2lFe9Ic4JNcl9BPurgfd9xoC5QGD6gzU98U/BuUZ7wJnisF58bsn3
         A6WulB1HwyTJ3GD09X5u7IljCaRgCPB11PjftwrfzuX5x+etzIEPmquB2aDnGSFH584x
         /27tC+nFwuzy207nOgiiakArlVyOycmReoexSGpgEOveiRP26vN27UYisOxz5Cc86NfS
         xzGdXftAN+RXuXGMVGQLLKPlC5lJe1lHjLD+VA6pRGit9rveb0bre+U0GJoz9jHIOXFN
         NSO+vdrBvCRSNA+4KeHO4aSEp2/9auxKvr6UtFqs1cBtePAdd0H4JKFR137QN/BFm1rf
         ekSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838121; x=1797442921;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2J5sPY59/bwmtKGpIAXk14j6WMg15pQGcgnHta/adwg=;
        b=V0crwmk9IhtwNxJ2JpKsxi5Nonle1sifpCqy5zvaJTg12bwAugITVomQpssBIIF4Ir
         SwpHdl1JJ0yCv9jTkLoY+0zy0MdDRYLIFSAAfxdelh5u7TPnHWmd/giTbg8JvNx2e87b
         uCs56bDlykxZBclZ5tljJT/B9yNYRC7vESGqvwHZxVM8Q4i2S5JCcmeNWWKxIHj5U4xg
         Uk3TBDPOIdEAiFEkpRV8Na7LJ5YlPT9TNuXeWINYGVqlbKQN32Yq/XgweiG+urwNSy+h
         PFq8fE53S18MiawNtBPBge0xTV5+hoYIyFIPSUME7cS0PfhwvYg28kycRtD+TxchvDm1
         QrBw==
X-Forwarded-Encrypted: i=1; AL+hErH8WDBcXnMj8zWqsM65L8grYg4ZmvtGzgrSbqh3SF60XTWRK6EVzTWG3VWQ5MfHtPFJJyN9KkD9qje2jE5rg4O+@lists.infradead.org
X-Gm-Message-State: AB4q+uHmMyw/X9dZ5T/wbBTiDbpG2IZBBBKKWTlrJ1addJdoS+Z/3MRW
	XtG5EeaxuIql/m/HcwcILRmk6DJQSJ87o4OEVZYZTUdvuVSzLf279+o45iGVbTuzF5iup6JkPWe
	qExS5tMhNt4d6d3Dlpn2u1MRxPeYt5s6UC8bFu4HY
X-Gm-Gg: AZFdTZdpfUOULxAgtyYZhBXDAf4wLn+4MQYz1MPN4+wGYZQX72ICxMZtbYVNeSKH7ez
	HG/tfXAQzr5mlggm9+wY+271JwPuD2jPLdulYUBDzxyvPkl2tmTrR34us4+tB3fTZVzd7E3uC/c
	4qNw9w3d1h9lo+3CVo4KUtZfRURZwplIftKNYCuDKCItr1SQ9reswc8w/+cCmOJzsG5S9EO30ST
	rrIEyp+jUduHQjQ4VwqpGYm5wISp5icznhytkHN1xQ1bjA9+Zc3ZHoOX17PThSyLfs8wQOWYZyO
	1M4kvH6Q1tCFxWM9GYZEywnIl5zcYrrpAzT680BdI440dFO+aKrsWIXXY+d+6KuAbvGRO4bbF/0
	NT0N/Nj5OvfWpAKZ/AytpvWEzyEzYfn03RERr0NlJEnBY+xEYJK2BwmvKtKOnF9RrOZgX74Eshy
	jyFkfxPRTRVTZY1GXI/A2JcuJAJP9neKFLk7oOREeEllEOf3Aco8ygVjo/z7+C20my3AyMlp9IS
	eOdL6/ZgDyhuNvVs2D1VCqlVLC70YZCzRmqo557TTL1rkq7eEzmnTkRkeMWe0NFF4NFHmJtuSKj
	pNyEIPUX
X-Received: by 2002:a5d:5958:0:b0:48c:4f6f:62e3 with SMTP id
 ffacd0b85a97d-4e04879880fmr4645298f8f.18.1796838120936; Wed, 09 Dec 2026
 09:42:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209092740.1055831-1-fuad.tabba@linux.dev>
In-Reply-To: <20261209092740.1055831-1-fuad.tabba@linux.dev>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Wed, 9 Dec 2026 09:41:49 -0800
X-Gm-Features: Aa3M54oRYoAGNvQrV-JWZk00_6pQWKhE6FQBM87VtBxF7qjoopDovLmIxf5yaYE
Message-ID: <CAKwvOdnfxExr5EAuy6Hc7hoodUBY30w3SyYKJ8oJd==ZiEB9wg@mail.gmail.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Mark Rutland <mark.rutland@arm.com>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-arm-kernel@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Fuad Tabba <tabba@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_094205_178817_EE6AC268 
X-CRM114-Status: GOOD (  23.79  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-29.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 1:27=E2=80=AFAM Fuad Tabba <fuad.tabba@linux.dev> wr=
ote:
>
> Commit 41503c80bfc1 ("arm64/nospec: implement __ternary_nospec() and
> __ternary_nospec_eq()") added two inline asm helpers to asm/barrier.h
> that take operands with the "rZ" constraint. The compat vDSO includes
> that header and is built as AArch32 code, for which clang rejects the
> constraint:
>
>   ./arch/arm64/include/asm/barrier.h:118:16: error: invalid input constra=
int 'rZ' in asm

Ack, Mark _did_ report this to us. Would be helpful to have this in
the commit message.

Link: https://github.com/ClangBuiltLinux/linux/issues/2127
Link: https://github.com/llvm/llvm-project/issues/162567

It looks like someone sent a patch for this in LLVM, but it never
crossed my desk and the author never responded to feedback in code
review.  I'll follow up here.  Even if we landed support today, you'll
still want a story for clang version N minus one.

https://github.com/llvm/llvm-project/pull/166022

(Ideally, when folks hit issues like this, they take the time to file
a bug about it; even if it's a duplicate).

>
> Rather than drop the "Z", which lets GCC pass a zero operand as xzr,
> define the helpers only when building for AArch64. The compat vDSO
> doesn't use them.
>
> Fixes: 41503c80bfc1c ("arm64/nospec: implement __ternary_nospec() and __t=
ernary_nospec_eq()")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>
> Notes:
>     I hit this with clang 23.1.4.
>
>  arch/arm64/include/asm/barrier.h | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/arch/arm64/include/asm/barrier.h b/arch/arm64/include/asm/ba=
rrier.h
> index a81bcdcf12bf1..1f7a4908dca5f 100644
> --- a/arch/arm64/include/asm/barrier.h
> +++ b/arch/arm64/include/asm/barrier.h
> @@ -104,6 +104,8 @@ static inline unsigned long array_index_mask_nospec(u=
nsigned long idx,
>         return mask;
>  }
>
> +/* The compat vDSO includes this header, and clang rejects "rZ" for AArc=
h32 */
> +#ifdef __aarch64__
>  /* See ternary_nospec() */
>  #define __ternary_nospec __ternary_nospec
>  static __always_inline unsigned long __ternary_nospec(unsigned long cond=
,
> @@ -139,6 +141,7 @@ static __always_inline unsigned long __ternary_nospec=
_eq(unsigned long x,
>         csdb();
>         return res;
>  }
> +#endif /* __aarch64__ */
>
>  /*
>   * Ensure that reads of the counter are treated the same as memory reads
>
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> --
> 2.47.3
>


--=20
Thanks,
~Nick Desaulniers

