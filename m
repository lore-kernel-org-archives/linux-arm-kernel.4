Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE421606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xotoNiqq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOrwSiqS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=; b=xotoNiqq4KCas8
	swEoDqUX/4vTS+8ZEcKznAw1RQrhRhQwmwrc7Pa81uzfygDVFdK2YjKm2z7AALggLO4IXGqIDUPFq
	y80CF4UpLuaGtpw1Ju9qLigI7tnE+LmN8TEjLEgn5n/64LR3rIJNv6RtURZeX4Hut/hmbEKlrAETT
	JuT3VgHA/Sr7WfQVn2QMiTkMiJmbLpLvCItGbusJ/2eAw1RM11YCQeS2QBvWxxHUZ+SPBfeEctQWq
	MYGofp+Pk9RdtwVMAtUFA7N2uEw8oVlGm8IZFbDhU/WVz75EY809JjUb1yIqtmYgDITGeEK2UHIBw
	MRn6bNLc8s4TgYOb9DXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Oa-000000077Iu-3Qd7;
	Mon, 14 Dec 2026 10:35:04 +0000
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3OY-000000077IE-0rn3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:35:03 +0000
Received: by mail-lf1-x130.google.com with SMTP id 2adb3069b0e04-5c344258d79so2553108e87.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 02:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797244499; cv=none;
        d=google.com; s=arc-20260327;
        b=Rrto4I3IXpOGTsujb43d3pjmJG1bIz8rw5sP7SK0fVdUlkCYpXxlU2D0OldhQJfYX8
         lel2zQOvEPFhN2katl8sclKSaP3ep4Xq6SQwNhaJ5knZJSGkGglS9BvMIUTXxSXihaoY
         iI6cxhIXjt7M3BGerKLlhKh2h3bA5RMOT1XjXo9BLX0NtbnowukRD1HOa3f5w6xBqZ6M
         UhO+egFCqkYRtvUxWOA8SIHvfiKr5UWzTiECcfgAm7o8Hv/72TgDmNsZkDeTDOYdRe8N
         /44IP0E9fOY+FiT+oViJYJssfzO7oEAKY81wh01zWi60ruRtgLqnXg52IbEPdVM8QOYM
         jqBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
        fh=2ossgiOXYGdKcT9oNnByyf8TBK2vYUZvLnmWxGKCCE0=;
        b=ToLW0Vmhl25Wt0dW81EtT29Z4i+fLX2BieP/VQQyIL4Iyqd+ZxSOVkf4cHGk8Emjqj
         +6073tLSbLg/m+mYUv1PwC1wIc1RTFBjIlUUSnARhklXbaq7wd+Tt7aSDRdeV2uYt6Dd
         /atfVAmFYRrCsxbeGFgxl1cDcTJmlf2O5KVuN25iEjr856zcV8GxJSekRLDWfADGWFN9
         4LQi5WXqhv/2RjGK8p/vgKoVXD892n2aOGBhi0rMxXpn3jV9ws+o4vI/mJztf1tueBdR
         fqFTAfdFqy4nQv3fXDlhTtFvHBbydE8JwB4KAtPuOt+vGXdQwpcIu2OyXYgVwf/4wz7K
         fAWQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244499; x=1797849299; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
        b=SOrwSiqSjJIFX860kIKOir0Fj0OtGI0xEgzkQsOhMgCUxI91q0UJ4XRwH2GLcR9yQG
         27rvYNGZHLwmOkQLpCVgbzaSotvgmYkzk7y7vz6FphTWorucaOJBhTFwazzqvtI3SbWQ
         kNLUYcqvIqD3d9ogDsz8YnQ86j6zbTEKR08h1HcUo+wkIALRz48PTaAKL1PTUFifRBkt
         7FEJD0193K0Qxcl3eUuyQu9ZfDYGtHvMINE7DEPAh6oCjJ6lt5Uxh6sMeO1SJ1s13s0D
         PuupZftepeb/RK1gu2SgUlQalsOqfdbuwyYxBglqYPsd9TyLTS2WiE4e8kdOElNG/VF0
         GiBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244499; x=1797849299;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
        b=QUxr3T7umid4kPcBw1NfajrznH1lJqehaoHQ7fNtD+JwY54E+TuEsmGVViMDS02Xtu
         yclNAXmGO/3EEDRHzv3NnJ5/CLUw4cuYR7xuOe6ACrdQqlbNulNdTyDEGx3qVBXONgJK
         4o7LNoWxofccpWZuK9YH1D3bLjoQ2Bzkz3Jh3lp/RsXg5GLrSCH73wx5uEHscPLfWrSC
         99aBNS/VgTwmm5Fn7osiW+MYS1uZiauYt517Q4g4ZhmePcmw6FTeOMbchXEj42Xovzlw
         gh5oNMr2Yh252OXf4S2fmidMuYCkFg8JpV3N0ckM2KPMsfxw4kZyKvKKRipR82WY1iGA
         XIPQ==
X-Forwarded-Encrypted: i=1; AL+hErETqRVrC4NDrchXsn1IllQ4d0/WGwex0qari+PGiYcZf7Jorc6MWLVal+DxEFQYjQv+CI12WUVRuzmnUO5SlBWW@lists.infradead.org
X-Gm-Message-State: AB4q+uEgc+ejPsDf4DEf/vaGTtS+t0zbLBxpc3/69G4aq0dd+Q4GVFOp
	pEZ9ab/XhJfiA5Gftnf4ungNQNy2h5CKOMNZcZEVUxLujti0cAsF3f+4mJNTlMXPUDpi5RkoUgK
	35IcjGh+GO4mZKnwI6qDGOZGTqwM8l5c=
X-Gm-Gg: AZFdTZfIXV52tpdbV6ioeJ6Oe8JI1zO12pqJL9QbM7K30LeNONHEcWVw00ueQ23HXDL
	NDstkb1+mfkgl93m4AtVCjgp0xeXWdx6P3vqacPD0tkAACNS2BrSP+Ac45a5HPiFVWMxpwg/PdS
	RBQ1boxNaX1vqoAZekFzJL/Nb7AEmFZy/eJ95wptC+z8g1IHgjMGQFLU9YdFrctCnM0AgZLPInA
	9hueu38NuljcrEmXw/s96YuQhDPkVagE8wBvIgUtAtul6tcnxFgUruRXDLsBRL29gzia5fo446g
	BBo2EOo+IowiXGdwuq6gd6/Vi6PBjstgLn4b0cArkzKChdIWavzve2h+RYNA87abH3+u5IA2xTT
	H7foUupYzaoOpZwegK28cmIehiKfL2YwUjreNDkODcTXwa/f/azAlXvW+RqY=
X-Received: by 2002:a05:6512:12c2:b0:5c4:fd2c:2388 with SMTP id
 2adb3069b0e04-5c51280aae0mr1370615e87.27.1797244499155; Mon, 14 Dec 2026
 02:34:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120220330.1067165-1-demyansh@gmail.com>
In-Reply-To: <20261120220330.1067165-1-demyansh@gmail.com>
From: Demian Shulhan <demyansh@gmail.com>
Date: Mon, 14 Dec 2026 11:34:47 +0100
X-Gm-Features: Aa3M54p0tjhKSZukJOLOSpCK6GYdATa3pcEdO-iK2AS3_o2jopjzh7rYpJxcUsA
Message-ID: <CAOLeWCub=9NAqpOMJVg9NUhtaO7JCZ8RxQOzAKms2FcxiHV05A@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] arm64: csum: Add fused copy and Internet checksum
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>, David Laight <david.laight.linux@gmail.com>, 
	Nathan Chancellor <nathan@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Gow <david@davidgow.net>, 
	Brendan Higgins <brendan.higgins@linux.dev>, linux-arm-kernel@lists.infradead.org, 
	netdev@vger.kernel.org, kunit-dev@googlegroups.com, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_023502_331475_D16DD62B 
X-CRM114-Status: GOOD (  15.29  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi All,

Gentle ping on this v3 series.
Please let me know if any changes are needed.

Thanks,
Demian

=D0=BF=D1=82, 20 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 23:0=
3 Demian Shulhan <demyansh@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Add a single-pass csum_partial_copy_nocheck() for arm64 and KUnit
> coverage (plus an optional throughput benchmark) in checksum_kunit.
>
> On ARM Neoverse-V2 (3.0 GHz), this reaches 39.2-45.1 GB/s aligned
> (1.8-1.9x) and 36.5-43.8 GB/s unaligned (2.0-2.2x) for >=3D 1368B buffers
> vs generic memcpy() + csum_partial().
>
> Changes in v3:
> - Use a 64B carry-tree primitive unrolled 4x to 256B (~21 insns/64B,
>   pure leaf function, zero spills on GCC 15 and Clang 21).
> - Align @src to 16B for len >=3D 272, stashing the odd-offset bit in
>   bit 62 of the carry counter.
> - Add zero-length, 72/256/272B threshold, and dst[-1]/dst[len]
>   sentinel checks to checksum_kunit.
>
> Changes in v2:
> - Drop the NEON path and separate csum-copy* files, folding the scalar
>   implementation directly into arch/arm64/lib/csum.c (resolves the
>   <asm/neon-intrinsics.h> include issue noted by Nathan Chancellor).
> - Switch the scalar loop to four __uint128_t accumulators (David Laight).
> - Canonicalize 0xffff (-0) to 0x0000 (+0) after csum_fold() in KUnit to
>   fix x86_64 test failures on zero/all-zero inputs (Jakub Kicinski).
>
> Link: https://lore.kernel.org/r/20261114045500.v2-1-demyansh@gmail.com
>
> Demian Shulhan (2):
>   arm64: csum: Add fused copy and Internet checksum
>   lib/tests: checksum: Add KUnit tests for csum_partial_copy_nocheck()
>
>  arch/arm64/include/asm/checksum.h |   3 +
>  arch/arm64/lib/csum.c             | 189 +++++++++++++
>  lib/Kconfig.debug                 |  10 +
>  lib/tests/checksum_kunit.c        | 453 ++++++++++++++++++++++++++++++
>  4 files changed, 655 insertions(+)
>
>
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> --
> 2.53.0
>

