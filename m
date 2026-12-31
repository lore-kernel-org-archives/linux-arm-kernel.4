Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0980606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AJGWd+Wv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pqX8v3eN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B1gjGGum6Y0KJ6SdceCSUPUMbdSejv9LKsRo4KiMe+I=; b=AJGWd+Wvfz1p1w
	6MbebExHZn348EiupSRJhD/IxV6KCDQg5/yNU9NbRBj065oR5nQ6L8jq/PpG8doBppHKBeoo+cmd3
	pYJJwbl3JQEgbHZE0bbFsbDZG7NsLUZsbU/nEFBd5B8Ws1GJMbDNbC5nN590sQtFmbcQ3Xrrc3Aw/
	ALi0mq5a2yAe9uvJgw1jbQucCwmT1VP17GVKfavOe4xjg45Y8osWPf8L/8hXtInJRVUCt7UkK2L22
	yr9AjNgOHTqaxy4aDEDDt+PoTmPML8bv/qfkrPJM0jQAq3gG2D+eRCR+wZVZWowLR72I2T72w8i0/
	04jr8lP8vqTkDbZARoBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKF1-00000000NJK-340I;
	Thu, 31 Dec 2026 17:47:07 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKEO-00000000Mwh-3hmv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:46:30 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c5a7fbba3ecso313354966b.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 09:46:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798739187; cv=none;
        d=google.com; s=arc-20260327;
        b=eFm/4dmHGxJC9wwBI55bzSKzRuF4jxu3es2+xcUt0vSiDxVGniuiuy09aMDcM66M9g
         6Yf+WFvT63mdOJpG/30uTRWyuF2+dckG/25PqY02cVNI2dTCPRg6Rk3rtrG1tPMBcVeH
         xRvHjGYHzxh0O6hjg7KqqoaAv5kDN1aww1zstPp7WoR9P/ZGaUIrXJfWXF2hB15YnyLf
         KZPJPurqsV7cfemw3rDH/wK1XefboKGXfbz8UV6UiPDGlJcF4/dZPeydHeA3/39eEJ87
         jNeBVYnWQQv4ARh3ROqBGT/p4DN/4y867yYSyuoiQHTAKjP+xDFMrElNtW+GGlQEYT9a
         1NMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B1gjGGum6Y0KJ6SdceCSUPUMbdSejv9LKsRo4KiMe+I=;
        fh=NUG0i5WHcgeG+qXinpNLy57obBNGSOsZrPQ38mCLlmM=;
        b=pODAyNqIIyS1IlfOztL9zBb9N1emGIgCyYdiMA3mEjLIVVE87emlJP5yeiGAKmB+S5
         lr1H+S1tW+uZMPSd+L1jAQR80H+Kaagty/fQuC4CkgoS8CqPGrq41AlT0Tzczfv9mLpO
         3YiCYutRaJFv0hPATsD7PsRyBHREpS7jfldSLHHcsQPdlmQn3+949PK3S0KaPfpcn3uN
         qpDhcSPQu+vlNVNg8hGn1GNMpEZu0thsEItIo5HhnlEdoPCirIsxK1afvdUKJSW8Tu4e
         5UuHbD/cLVL90JWAhMX9MFCdIOlgciF4Xus0YRv4TzNZLeBwwIac2jxl1Qs21otfDDT8
         s5gw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739187; x=1799343987; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B1gjGGum6Y0KJ6SdceCSUPUMbdSejv9LKsRo4KiMe+I=;
        b=pqX8v3eNavbjmF0KLaUNKVmxo7k750O08cY+ZXHaxTH8y0rTNarh6FKvez51PWMjST
         Ri33Qr8hUSUTBe1BBuLXVvNJbrUC4tNZqiaS2CaWg7jvOZtJRxtBb+8bBtNFCJsreuXi
         t0afxnXaNNmAMU8BxlHHXzsx7Uwogo1U6hkNxgZaXeIiPf2oQpV7c6SFjrHXQrjb14Tl
         iJS4a/s9TWCBzHSvZDNluCu+QXESjegaSVqJnKHCq3KSMFsJAIPw4r0O109dUrQYf8RN
         vomUDKaR+i+JHxJCCqSrAoNbB/8aSdDfvQQgo9aWJb9YHphbNAz524nEPhsJVMOUxhdU
         tZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739187; x=1799343987;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B1gjGGum6Y0KJ6SdceCSUPUMbdSejv9LKsRo4KiMe+I=;
        b=VwXBu6auVN3LqXyaRUl/seT/7FgGxvRs+9X+xrZy2ZhOmBUX6kXg5MwYolVAeicWs9
         020WS+ZZEJNGNB8topDFKd1OGADlRDvpYPX/s4bVTj8f0HrUPVGQ6hTmdT3zH9Vh+vR4
         mSwlo7FF4vdxl+z0HrbnmOt6DfQoF4m9w7+Yry0hVZK9iI73b3dVNgprhYiZiIplGHpA
         4KwWepdD79X6vVg28t4haFhldERB8UmuFNaJz6JYB8V+wahGISdaNzhsTrRQ/k0WuGxf
         UQN8VSdL4BMUTtCb9R8ARyvsaswnxL6UKBCA2Pv7cDVz6fdjvE8DJseVRrGrXYhoRQfB
         WyyA==
X-Forwarded-Encrypted: i=1; AL+hErHvkMkFoosMcz45iVwHdBQ+DcT3R0Ms6bQCOkfjLyjOFlc9LBBD7f7Z26UKw+4CtzEknj7BW6pDFKyejWwU5OGz@lists.infradead.org
X-Gm-Message-State: AB4q+uEGe0MSZj74Lhc6Ro1pSUf6jL2eOvEwvd6qQXY2e9405lSi5QRc
	qdC/RVBV9qAwgQNjz1zNSG1/NER18XAfLrVsvx+6ENzM+MWUp+/CeazY7qlu7ghMtbaquZFIW2Z
	RdUASZAersaUAWHk9W7pRSbscOrcK4lQ=
X-Gm-Gg: AZFdTZdAFTkIywJcNh7ZdwT1KeRX2B9hh1auPRk8G0Q49JHWHMYQriQgzDqG0Nqf88+
	LapY+foLJjbgTGLJp8G2vmNQD5KHOfUYZy1WUlaalkCuDbc0s1C2UG8AVH0MAgB1M+9ccZchzqW
	cqng/6ZrU94mA5PU7JSnAnQnGFTvguXSWMbd+UF5g1wlSW5BCdIFuaT7xf5hwoBmBJJ7+58YHsu
	uhCfed4McmIWAD1qvAnrK0izEAL8vkMoYUxt1epE42OtiwofSMt5Cm9GITVpiUe30WzVWLUEVdB
	rSDGirV6BPq320XPAvU5e+Vc4W3M4PI35HFgbySPWBJsANwvrPOxgJBtghWj+uIntuTXQFp4LHm
	zb57iRp1S9Xm4YbBrbUPytk8vr/8c1Z/0WkC3xag2HQd+/wo9A0Z13UJh1j0=
X-Received: by 2002:a17:906:c141:b0:c52:55ed:709f with SMTP id
 a640c23a62f3a-c59ea5fd546mr1787318266b.5.1798739186830; Thu, 31 Dec 2026
 09:46:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220133943.1347593-1-16567adigashreesh@gmail.com>
 <20261223203401.GG6642@quark> <CA+-x59ZhefHq_B7fZzfN0=MNJzUmRcKC9ta7ZPp4LCmSBbUNjg@mail.gmail.com>
 <20261230184154.GA2498@sol>
In-Reply-To: <20261230184154.GA2498@sol>
From: Shreesh Adiga <16567adigashreesh@gmail.com>
Date: Thu, 31 Dec 2026 23:16:13 +0530
X-Gm-Features: Aa3M54rpgL1M3z__RoxN0A6gwzvco5g0YdMKi-qlY4hpl9k_JaWCt3QGYZiMphM
Message-ID: <CA+-x59bxqq_USBxXzuzK+yWQuT98Q78k0HixdB=ar73ybB0iqA@mail.gmail.com>
Subject: Re: [PATCH] lib/crc: arm64: Replace rev64+ext with tbl for reversing bytes
To: Eric Biggers <ebiggers@kernel.org>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_094629_130425_79DD8B1D 
X-CRM114-Status: GOOD (  32.71  )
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
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_STARTS_WITH_NUMS,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 12:11=E2=80=AFAM Eric Biggers <ebiggers@kernel.org>=
 wrote:
>
> On Thu, Dec 24, 2026 at 11:40:49AM +0530, Shreesh Adiga wrote:
> > Hi Eric,
> >
> > On Thu, Dec 24, 2026 at 2:04=E2=80=AFAM Eric Biggers <ebiggers@kernel.o=
rg> wrote:
> > >
> > > On Sun, Dec 20, 2026 at 07:09:42PM +0530, Shreesh Adiga wrote:
> > > > Load the bswap_mask vector with contents [0xf, 0xe, ... 1, 0] and u=
se
> > > > tbl with bswap_mask like x86 does with pshufb for reversing the byt=
es
> > > > of a vector to perform equivalent of rev64+ext.
> > > >
> > > > This improves performance for 4kB input size and observed around 15=
-20%
> > > > speedup on Cortex-X925, X4, A720 cores using userspace benchmark
> > > > for the same logic.
> > >
> > > Could you clarify whether these results are for the p64 path, the p8
> > > path, or both?  It would also be helpful to test smaller input sizes
> > > such as 16, 64, 255, and 512 bytes, since this adds prologue overhead=
 on
> > > every call.  If you can run a kernel on that hardware,
> > > CONFIG_CRC_BENCHMARK in crc_kunit benchmarks a full range of sizes.
> > The speedup seems to hold for p64, for p8 it is lesser (around 5%).
> > The 16 byte case seems to be slightly slower given it only uses tbl
> > once, 64 bytes and above seems to be better with tbl.
> > Given that it is based on a C implementation which doesn't map to same
> > asm, it might not be exactly accurate.
> > I only have an Android device without root access, so can't run custom
> > kernel to try the crc_kunit accurately :(
> >
> > > > +     // bswap_mask =3D {0xf, 0xe, ..., 0x0}, the tbl indices for r=
eversing
> > > > +     // the bytes of a vector. The first 16 bytes of .Lbyteshift_t=
able are
> > > > +     // {0xff, 0xfe, ..., 0xf0}, so load from that and clear high =
nibble.
> > > > +     adr_l           byteshift_ptr, .Lbyteshift_table
> > > > +     movi            v8.16b, #0xf
> > > > +     ld1             {bswap_mask.16b}, [byteshift_ptr]
> > > > +     and             bswap_mask.16b, bswap_mask.16b, v8.16b
> > >
> > > Since crc_t10dif_pmull is expanded twice, movi + and adds 16 bytes of
> > > .text to save 16 bytes of .rodata, while adding extra instructions an=
d
> > > latency to every call.  Did you consider storing a dedicated 16-byte
> > > .Lbswap_mask constant instead, or did reusing .Lbyteshift_table measu=
re
> > > better due to cache footprint?
> > I observed that we have 96 bytes of fold constants and 32 bytes of the
> > byteshift_table. So I thought we could reuse it instead of adding
> > another table which is only used once. I didn't really observe any
> > measurable difference in both approaches given that it is done only
> > once at startup and amounts to a couple of clock cycles only, even for
> > small 16b cases.
> >
> > At this point I think for reducing latency we can use another
> > dedicated 16b .Lbswap_mask storage and avoid movi + and. Kindly let me
> > know your thoughts on whether that is sufficient or if we should move
> > loading bswap_mask inside the 128b loop only.
>
> I think the dedicated .Lbswap_mask would be better, as long as it's
> placed before .Lbyteshift_table.
Thanks for your inputs! I have submitted v2 follow-up for this based
on this suggestion.

Thanks,
Shreesh

