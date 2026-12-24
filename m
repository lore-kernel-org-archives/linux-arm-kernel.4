Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86BF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 06:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MZ0tsVcd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J2rc+CXK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XFO7LvSwUyzWeRynBSrWOfzUbBGaDBG9yxNW1VZhGzk=; b=MZ0tsVcd2sn+dU
	ItqLHMz9ZciZ89BIfYbmrXL/1BqyWfgx0Uf7b0l0xKFfjWVkgZzonleostfqMFXMsOv96RdIe+8jN
	jspkTWRXA44qbjkD6DFSebNldNIQaREKf4DrkYFh6jGixvfXSEar+3Mj6gNVuoolQV9/Jsv6tK+S9
	4soX5CP1vMzwJSakWDN3PaI5vBhX1PRanPrlKPsvuLA4J+b17kJnojDANn144nm7qzIcHVZn/A3+/
	CmXMeyJD9jS24HX1lxmv6y6JtRT3iLrucNiCY3iFtJFUwAAYo+4bcK4+D6cJALoPB1QrlH20wZMvO
	mQYZpLKal9/dZv2qnghQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgc2b-0000000EYn4-3Z8G;
	Thu, 24 Dec 2026 06:11:05 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgc2a-0000000EYmg-0ULs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 06:11:05 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c599d98db65so336275766b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 22:11:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798092661; cv=none;
        d=google.com; s=arc-20260327;
        b=GmqFlk/3qGLdNRU8lgw9qJ9xUoM2G8JxVt+lRYpqtMxmlAUgdZzNjVn4krIZR8+5DS
         4yk9krwjQ2gX9IKlg8NN7e4zua4oBDdWGZxxxndPLkx/bNzloPWYrTD/NASakD3EQZ5y
         YRvW4zuwm9zOQeE1k4vZNwcg4Ydv+AWlhZH1PeNNaNvkfFixWLDytxc1tM2clVBcrDvV
         kW+y4TJ2EozCb909cUvPsEby3zcumsrd2m+/3527cqZZbgAcLgiSCfVz+RJlAoZm4gTT
         F+5f8B26VxiEET36WQLm7tJFp/nAWwjXTIjASD6SskueSqHJNlHbCROk62sl/Wg8fXgV
         l5KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XFO7LvSwUyzWeRynBSrWOfzUbBGaDBG9yxNW1VZhGzk=;
        fh=dmV8uXpbLad4zB7y/F1SbqtA0u8t2Ekmfwm/6koj1KE=;
        b=GwKTOJmpMl1kKoSR+oU7zRCLzDqTfR4xrpX0s/rK48xGsqWy0VAy8U7bc5OZs1rZYc
         /E/OnRZyeRiVeqlLO3/7302K5YraMUyK/8Jt3mnvW0MtxbHFu5lPGKenFp977jwYTwE1
         JkEW62JIyVT6U1kZjEVOAGzK+ZAijkyl1ce5ivV2ZCA1CQdmovBCQl5NbBWub5Ch995O
         a1SeXaPw0s5ZXCF3KjiYKH+e79kDR65ZScQrNWugR/ceqMXUByfA2ZtzjZIjALg7bQxM
         xML7MPgztXPLJt3Mf78vKe8UXBPW6HueDpE5GICho8ZyxsuUfdFD5WLGBwv40VDPqnAx
         ce8A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798092661; x=1798697461; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XFO7LvSwUyzWeRynBSrWOfzUbBGaDBG9yxNW1VZhGzk=;
        b=J2rc+CXKqrnmoqSzb4A+3UyWlplQJJkAUAnJ4ZXQ0mnO6ssxSJaxTzalDIWhhw60/H
         s5kiT0k3jDi4nF3TM6cRZqUdQkZDfguh1MLPn9GwugL22INlx/p/2bKEcwu7tpdfi5QB
         dRXIVPAuRayW6ZYSBU4q7OVf5RQvq2zVOz7+LDTD4253S4CAewkle7g9BdGJUwaTEd8z
         9FvR55OdpMYhcSh7mIcPUtcHsH4j2LZacuJyZKpkcJesw2Wf4SAYtk/QNYFfRK3KkFBk
         7qCn0XY05Y/1SfpB/ZZNppskoWGAM1OJX+ocjbM5vPL2W92ewWhdDgOO+lktMVxKizbK
         4GZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092661; x=1798697461;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XFO7LvSwUyzWeRynBSrWOfzUbBGaDBG9yxNW1VZhGzk=;
        b=SdzXIeo8/UwtKpldwNjxBEoqiw4Oqnu2lZDMgLnP9neMuqGJbGnv5PvFgfmVM3NjoG
         R3RhjGJaAQvn/HTWaSR0RpUfpK/vyirZbJoxjSixI1i9cLjPjBU3r5vh0zlNp+LpkYDE
         PY8GX3wvBCyX2vAzjhg3k4A4bpIAVGGdIsuMg2Grj2btx40oucYzjipeuH2Ey9c1q6s/
         0hESgb7to/EOWbynv6ejktLLeykN16h6btxzjk2KFxgjwsNDqEAmPxWYXKYnCVn52HOs
         ermFPY2QvTr96r9lBre2wSw80ofqRePXfZtWpihlGRPBQIizj/ip82jR8/L/L7kGSD1F
         3Irg==
X-Forwarded-Encrypted: i=1; AL+hErE2sDNTcao5pdf5P6L7IugbVgVk9ogw7swKm4epqZG7YJT6+HXtAtjuVLYE50g9kcykKbJKIAk0QoenNaFwA5tp@lists.infradead.org
X-Gm-Message-State: AB4q+uGg9BROjgOOWNGTROxuLy/fLz8YVsiPbzNKj0PB6e9rzhEwuIlz
	8sDqaZWhWgJMWfPXDG+YmtbFaz0Cs1cYyF5K3g3QGECGY4O3XNsJ0ad7SrJ4fdTrBH3CzMzH44U
	ILQtr5xju/Bv9SrAiLkJ9uIl7TwVKi9pY/A==
X-Gm-Gg: AZFdTZcEsZuVFAE51cqGBWZ6FgAxAP0te2kQwuUjJjq1J20UIGitXJYN5lWVBykcAp5
	j1EPm2FZi+HQWJX3BNxgOrJkEDGtFPkI4Y+5grxqz/P/iqtrtqDwh9+o4ZYI/Ybzecmo7H1LMyZ
	s8g+GQj9h6OrKQDSsjpSfn+aDS/k35mltM3Ah3mrPOuzmhNvSKUiC9V3LpPCpDlliITtnXm3k2k
	8JJmtilcknsdlRk/OqoNVyyVGCRqyv/Pw+gEzDHnu5cQDMEKIH5L5qLIaQZwDYXK9L5O4Wr2H6w
	IsTzPW95uLRRQjq2pX+me+P3HxibNNGc6Z7kCjNnc6V6MDeOj0NUeimKyyDe0JbDTmuPHTzPTMb
	Wb22Gq00kNJDE9cTf5cfFdmyyEq/zPSVPaaSD5nTR0cJSXrR7BmJUk2Ty6g==
X-Received: by 2002:a17:907:d301:b0:c55:90dd:4ab0 with SMTP id
 a640c23a62f3a-c59ea5fd70cmr495704966b.1.1798092661060; Wed, 23 Dec 2026
 22:11:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220133943.1347593-1-16567adigashreesh@gmail.com> <20261223203401.GG6642@quark>
In-Reply-To: <20261223203401.GG6642@quark>
From: Shreesh Adiga <16567adigashreesh@gmail.com>
Date: Thu, 24 Dec 2026 11:40:49 +0530
X-Gm-Features: Aa3M54paJ5S7wmuZ9YflKDVx70cxPI1neFhUhBruFpFzTb1EuRkDUuD3P9Mv02M
Message-ID: <CA+-x59ZhefHq_B7fZzfN0=MNJzUmRcKC9ta7ZPp4LCmSBbUNjg@mail.gmail.com>
Subject: Re: [PATCH] lib/crc: arm64: Replace rev64+ext with tbl for reversing bytes
To: Eric Biggers <ebiggers@kernel.org>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_221104_190391_866096B6 
X-CRM114-Status: GOOD (  22.91  )
X-Spam-Score: -1.4 (-)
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
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_STARTS_WITH_NUMS,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Eric,

On Thu, Dec 24, 2026 at 2:04=E2=80=AFAM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sun, Dec 20, 2026 at 07:09:42PM +0530, Shreesh Adiga wrote:
> > Load the bswap_mask vector with contents [0xf, 0xe, ... 1, 0] and use
> > tbl with bswap_mask like x86 does with pshufb for reversing the bytes
> > of a vector to perform equivalent of rev64+ext.
> >
> > This improves performance for 4kB input size and observed around 15-20%
> > speedup on Cortex-X925, X4, A720 cores using userspace benchmark
> > for the same logic.
>
> Could you clarify whether these results are for the p64 path, the p8
> path, or both?  It would also be helpful to test smaller input sizes
> such as 16, 64, 255, and 512 bytes, since this adds prologue overhead on
> every call.  If you can run a kernel on that hardware,
> CONFIG_CRC_BENCHMARK in crc_kunit benchmarks a full range of sizes.
The speedup seems to hold for p64, for p8 it is lesser (around 5%).
The 16 byte case seems to be slightly slower given it only uses tbl
once, 64 bytes and above seems to be better with tbl.
Given that it is based on a C implementation which doesn't map to same
asm, it might not be exactly accurate.
I only have an Android device without root access, so can't run custom
kernel to try the crc_kunit accurately :(

> > +     // bswap_mask =3D {0xf, 0xe, ..., 0x0}, the tbl indices for rever=
sing
> > +     // the bytes of a vector. The first 16 bytes of .Lbyteshift_table=
 are
> > +     // {0xff, 0xfe, ..., 0xf0}, so load from that and clear high nibb=
le.
> > +     adr_l           byteshift_ptr, .Lbyteshift_table
> > +     movi            v8.16b, #0xf
> > +     ld1             {bswap_mask.16b}, [byteshift_ptr]
> > +     and             bswap_mask.16b, bswap_mask.16b, v8.16b
>
> Since crc_t10dif_pmull is expanded twice, movi + and adds 16 bytes of
> .text to save 16 bytes of .rodata, while adding extra instructions and
> latency to every call.  Did you consider storing a dedicated 16-byte
> .Lbswap_mask constant instead, or did reusing .Lbyteshift_table measure
> better due to cache footprint?
I observed that we have 96 bytes of fold constants and 32 bytes of the
byteshift_table. So I thought we could reuse it instead of adding
another table which is only used once. I didn't really observe any
measurable difference in both approaches given that it is done only
once at startup and amounts to a couple of clock cycles only, even for
small 16b cases.

At this point I think for reducing latency we can use another
dedicated 16b .Lbswap_mask storage and avoid movi + and. Kindly let me
know your thoughts on whether that is sufficient or if we should move
loading bswap_mask inside the 128b loop only.

Thanks,
Shreesh

