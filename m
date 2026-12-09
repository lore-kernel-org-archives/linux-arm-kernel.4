Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1AF606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WbbOltFH;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=JA4RXxua
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/7TuF/L8TVjsPODBhM1lJLVkIE0MUzttfjyXEnpCgng=; b=WbbOltFHoafkOLX4/C+key927q
	kF8E2fPde+slk0haYYd9vMGlr0EobzP2iC0gE+wLvZaIXHF8T6bCX0Cg61A4NsG4jQAUgip9tIbUo
	ei8BSH76cXVg2GQneYFS7aHFhPO7Z8m9TA93Tz3EVBtqDimqkoR09+d45x/9I97VzKtCxeMfdtjee
	UHWLXyaV5aIs/qxkE1wNRrOIQLzdfYqngisLEYkGAQckXPerCQIZ/cxcF8V62RO0rgv5wBWfWdNd4
	oO4rpNSMZdDMe4MhcoE5lXuf+DUxYjd8C2Wxjy2a1ytQ5kEaBQc272pb6J3vCEuGBsPcnQzsSp3PJ
	SyYosbSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL1p-0000000CmYT-1IXe;
	Wed, 09 Dec 2026 17:00:29 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbL1k-0000000CmVK-3b6f
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:00:27 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c55abbe80d3so6604266b.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796835622; x=1797440422; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7TuF/L8TVjsPODBhM1lJLVkIE0MUzttfjyXEnpCgng=;
        b=JA4RXxua8AKsyT/OMVYokPteebP5hW7FMSxOfvowcMl9grOQYLmEKHMEjY1H//0EWf
         tc0caVV4eudTqi6yuhh/Io89juaxE7vxdoMVbCHmwdvYG/yANqKeTlB7G4NaN8M/jBz7
         SKwKjE9aRcg3Ut9VPI59ucHNoKkNMSCUVa50c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835622; x=1797440422;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/7TuF/L8TVjsPODBhM1lJLVkIE0MUzttfjyXEnpCgng=;
        b=LntXqWCw39N46T7PIAw87wIQE9ZTUF3I8HJDiuiB3DZc1Aml4nzFtY9wfdK9T0yZuY
         Wv4MmKx0rvYFm8q5scWGP8ZYwja+2k0FOPz0ZyAzH5QKXb/xWwb8WH30/577wGMSwj09
         QULwwn1dvHa2kJhIjEa7khKyHrA/fRd/0fKaEgyiZNv2n755pjHt8v/p17uguzw8t5L5
         7BRzdAFWSnBlvV9t1gvr1a+QvsuhkVlSrTiY9Y1m/WWfqdmCXvXNIfzGucO6ssht1L+C
         uCx992DAxAVUoqMGNf4QxmnQaEFQxqaB7bS0bTotkeYjIor4O17nAMeegCQ2iQkVu5zZ
         TO4w==
X-Forwarded-Encrypted: i=1; AL+hErG1XS1aa17HnjbbPYaMXSCpgsjnTCYDdRhMXywx1UMFtLMpRNmAojujnVfPZ9cmWdCstNbNdmIbpBexaS916Vz5@lists.infradead.org
X-Gm-Message-State: AB4q+uHmVM3Y5yy/MFWoUWSBr1HAYrh9GpE8tGMGPbg70LPZgdxHADNI
	nRDoiV6ySjbkfq0IL/cYd4Ns2u7HXqCyCR+vcDCIegZfhxjKFyZyZdcMKnVoreGWc+8GKFZiBeY
	KxLFx/QA=
X-Gm-Gg: AZFdTZdpKeQlOc0XOKQ/E44ndZIv4YGPZMPr2cLAuMTZvluWrnBqALTtpSmPXT6Erx4
	cUtVWOYv+IOEw38dA1v4fV47Ujk40LwtXc/QRqTRvkCiCCzgifem1d3VPrmBSTXlT9J5IQLGJbj
	VsG/Lh3B2i7Sjm7m+3RFxSD+zkUcsTiydnXugsCqL5AD9q8PKQtqHRbUFi4KAe2qNg/Fc+Gr1mn
	5OKQsn5uHYPBgcjSTxHLt7/N+2rnHixTlGyBB1w2jQCV69vFsbORqPjM9UGF401tEzjF5rBBfnK
	fbADqToFbCQwldLzvwvOVryLb/fgVufRqSGvG7MNleEUlnK9UdGJfK3EJon2s6DKe59Q7FdXDau
	of+GTcipL86Np2qR/4bJE+5IZjL87ZN7N9SwuSD14krFBRWwTvtP6EYazU/wXuSiiLjox+nItd6
	0CbEJ1JMTTEcdy3dY0/PYpAi+ncFIMXPyx5oehRcrpl1iGv3sgArng6r+bPsXvv7FBDik2tQlu8
	Zum4kaoB11PGB9RLtFRcPGQInmqqU2xnNmV3waghizZdOOsjSLSQWnz6qCGKvYJsuWOf3NghiDg
	Uv+jo4QQ6g16AzOmyDP9HudUAOJbNS1my6SBzMFG0j9N1yUibrySv3cLyp/FggNaQd3S/LHmbY5
	hUHk=
X-Received: by 2002:a17:906:ae92:b0:c55:8df1:4045 with SMTP id a640c23a62f3a-c55965f0795mr204158366b.39.1796835622058;
        Wed, 09 Dec 2026 09:00:22 -0800 (PST)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com. [209.85.218.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8e33sm97840166b.44.2026.12.09.09.00.21
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:00:21 -0800 (PST)
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c521de65d01so177751966b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:00:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGxhYFuoxAJPZraV4jULoHY8+Sm19kp7+y/2Kh0pmWC7U7XX8TsJfbsdZp0lbkiKWuw1PBgcNvphe0XJB/G49KA@lists.infradead.org
X-Received: by 2002:a17:907:7f88:b0:c55:8f9e:ad15 with SMTP id
 a640c23a62f3a-c5596609b62mr264859566b.43.1796835620974; Wed, 09 Dec 2026
 09:00:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209092740.1055831-1-fuad.tabba@linux.dev>
In-Reply-To: <20261209092740.1055831-1-fuad.tabba@linux.dev>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 9 Dec 2026 09:00:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
X-Gm-Features: Aa3M54rIHWaaVfqSu4C1Ts1uoHOT70aH7ooEd1zQXHAwJD_5-ELoge1EBx7v2BU
Message-ID: <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-arm-kernel@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Fuad Tabba <tabba@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_090025_210065_376CE992 
X-CRM114-Status: GOOD (  16.38  )
X-Spam-Score: -2.0 (--)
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

On Wed, 9 Dec 2026 at 01:27, Fuad Tabba <fuad.tabba@linux.dev> wrote:
>
> Commit 41503c80bfc1 ("arm64/nospec: implement __ternary_nospec() and
> __ternary_nospec_eq()") added two inline asm helpers to asm/barrier.h
> that take operands with the "rZ" constraint. The compat vDSO includes
> that header and is built as AArch32 code, for which clang rejects the
> constraint:

Oh, interesting. I just copied the array_index_mask_nospec() case, but
obviously with the zero register case.

It built fine for me, but I guess I don't do the compat-vdso. Neither
of my builds do (I have both a 'allmodconfig' build and my actual
config that I boot).

However, I do dislike your patch - because if we need to add guards
for arm32 code generation, I think those guards should be around *all*
the arm64-specific stuff.

Yeah, the compiler obviously didn't look insitr the strings, but that
preexisting array_index_mask_nospec() doesn't work on arm32 either -
that

   sbc     %0, xzr, xzr

is afaik very arm64-specific too. It's just that the compiler didn't
look inside *that* string the way it looked into the constraint
string.

So I get the feeling that pretty much *everything* in that header
should be protected by that

  #ifdef __aarch64__

Or maybe this should all be written as macros? I do note that almost
everything else in that file is macros, but the new __ternary_nospec
stuff copied the array_index_mask_nospec() case which isn't...

IOW, I'd like this to be a bit more consistent and logical - because
the bug happened simply due to copying existing practice.

          Linus

