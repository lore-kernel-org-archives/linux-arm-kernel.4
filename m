Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6556606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 21:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DB1OyViV;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o9oIPGNo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y/3wu21Z1p74aX4YZ6vE92mow2KDh5erhAV79UYUXAE=; b=DB1OyViVYmtWPU
	ItomWwAEr08nGRuN9qXjKBXqnkpd4ril3GbHyN1PixI8UhJqVZY233QvFXBdHLk9dj7Ye5Im8fjGU
	mRZ+nh4Nwk12XczQV9opVDi1Py5p13pOVjFv9lhWr6YZkG31V1LpVi1sjJ+iB9WlNt0wE2S6rvyox
	TJqKK5zNuMHErkxFdrIBa7uLt8RuHi6mPGyh+E+BVZHV/oNJWUcH9peUIcTjZcBexIv6HXwY1ZXNy
	Jwrl8zD7a/CCs9JJ353g+sPhe7+E+MBqxzU/2sWlpeQw/0nBR6v16e+r9zwLDyK8JKkEZfGp9qo7K
	RLHg7iQoN+ary5HB0r/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZgv-0000000Bd55-2elJ;
	Tue, 15 Dec 2026 21:04:09 +0000
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZgs-0000000Bd4M-1VN7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 21:04:07 +0000
Received: by mail-lf1-x12f.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso723610e87.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 13:04:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797368643; cv=none;
        d=google.com; s=arc-20260327;
        b=Ip9ORaFuKZQ6HcoimSt2t/F3XbxzZNQl2JlS/t18gtlesOtl/Tff++/y64cX2k7fzb
         ebVhFZNKXPpUUiHJIngT/MejZV16RPTRkHW6/MwL5ZiQKLHHhmgcWDrfsQBm9BqIqqdC
         hPkWIXDiqhQIa+3rjQD6HySwskK81NDghy6tmmdGq2jaWIFpeqLGuxqbbCeFyhSHPJ1t
         dd7JgaMiInhMTMGfTQJ5zBhdn5ZSkmH5eQLudStkgeJssXS9a2CIGqz46B6Ce/XqrKK4
         RuIkbkg1IbzRnV8gGETX7V+ZFJnHs3n0u9Eli80elUQRkDVqeAE9+QnPiFVK9UrDTWi7
         zUCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Y/3wu21Z1p74aX4YZ6vE92mow2KDh5erhAV79UYUXAE=;
        fh=3OqVg8GFTQ9E9yMjwv8VyuybldcF2SVpdqT/Wr0ehbA=;
        b=SqL31n8sN6qU3jtqUfWyHCGKq+bZxd6A4pquRfPyOasTn6xiqmZuxyzgZwkMCZ1dfB
         rxWTuTvTHgRUxwXA8MS8BvzKjhT3HHWbcLn8VPoL7kG46ijBvAfpNQsiy6S+6m8Fnid3
         rxx9z5RXE6wITbd1D+hq7Yc/0a79zPtnZAboSPFh/XXY5u8ZsBvER4Zc3/cJlRS5U20s
         +7vfLZYWCejcvh4ROV7dVoi1ohSbmpP4ZDqlHqfvmGslRUnOPORF9kVbmJMEhrmscqe1
         cpN7xqM7boYtfERQiu9KxkZvxdBJb72JC5VWdvQfaKlHCSr79kojQm671WG5lM33pJbo
         rytA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797368643; x=1797973443; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y/3wu21Z1p74aX4YZ6vE92mow2KDh5erhAV79UYUXAE=;
        b=o9oIPGNoeNuiCPIZtEEPkQGhZJp+5tVDBdiVVXHAHxH8HSsAwq5YoyNIXZcJM/a/cV
         lyOQC8ESySoymfcFx4HUpFutx23wQ4k1l1IBB/ey+re5+0JSD3nZbQKZ23WuwOc7e9CY
         1cip2u1vXr2IDnb62VC4DArkAmTbsc+9/tKzQ5YU/RI+Z0w2uRx9XojtzV+mwIHFx7jD
         JdKQ4tve8Ba1+oqY396fu0/QVU9sZ8MBV7GrVG+q+j+79SiqsoIh+eB2cSzuFBJ8esPP
         pmdpVoFp+5zaFgCz3xkAToKNc+EImPGR7a+Bs6kTkwcHzc5jqVS6D56Q6DhEOgn1sM5p
         wfIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368643; x=1797973443;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y/3wu21Z1p74aX4YZ6vE92mow2KDh5erhAV79UYUXAE=;
        b=aQHRtPKKj+M6n+OPC6pAVw00hAB0v4m2qdCtScD0+aUgpK48l7W7xDTo+/sa58Z60z
         ubZye4UkJs7amh0MjGDvhzmJHSGa4Fp0s7LHxZLHFqDDicokkMHs5IwCIdc3cxd50cgt
         RfZTdRPs0ULLk/5G2pEGeYzgSmsxkdIRFfd/W9zduXAgiAPALz0pn9tIs1lOotJMjIwL
         Rg01rlZ/eGBXr5wyADqMHH4jGMcrwHsKHyObzpv3RRl0+oljenK6147A08wjilHGjZsl
         HqN5AlNPSCKEPGkcir9WDNLpn+z0Wu731STUcUywAbkuP1CHSpKwJU5lrJVnqFPa7glf
         z40Q==
X-Forwarded-Encrypted: i=1; AL+hErH9ZS6Pn2DELmH5+MSfNGH5DwTiDgMC5+TzlY0lvqet2+mDC/XsTwYEBhj6Oope0cD6++xJC9eDEVPDAbRrHdSv@lists.infradead.org
X-Gm-Message-State: AB4q+uHKWzfAvWDo44b4P16TnphbbXFy9k6RhHSScnxgzk+vnkkNGcZf
	s2BAQeTa1NaJVAiHr3ZTsUrAkPkpbuOySecr16RtoDZ6+8XhOYqy8uW+dIyx3J5Lxate9HopTdH
	c/tA+Y/tR3vit0x7tiFMqjlt3ehR07vMPneYEYc+r
X-Gm-Gg: AZFdTZeQ+MXZDTY2/koqlyYsaNeY4inAynIaqRf9u6pYbBx6a0gMq7yUqgc+JfI0Qwt
	28+epslaN8VJcH6DElnAxKHFJQLd30cT1rxiXHTRDnNK5gNXh6Yi+o80S3AQfs6cr+pERIO/MpO
	6GNV+NA5iuIW3C8GNob4PBnga1xuj4CUXCRj8IVptUwGbA5aFYgZ1dVaSlYZCAS1MXLYbRaz3c8
	bS5q0QVa957WSw2lzP3flPGngOIfHYrql6Iur6E77fyfow507tgsZA+xwSbDLZn3RvvO4Q2BoqK
	6gq2uYvr3G/B5MXI+f9F/d9n+ra+EqDvmDp5dP3QGxyJJHNmKBj0JLleE4qtUkfIZ8w96eOCxlV
	VWbMQlkBXOhq0yEhQuGCy4LX6gz6EeMT2Q57kijNdWg1ofEG4UEmZ+9w=
X-Received: by 2002:ac2:4f09:0:b0:5c0:a65:ad2 with SMTP id 2adb3069b0e04-5c54bff6dc7mr114505e87.49.1797368642387;
 Tue, 15 Dec 2026 13:04:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211011419.3785272-1-yuzhao@google.com> <7908eaf3-e0b9-465d-b0e0-7392c1c6acad@arm.com>
 <ayFnLzHvpB8I-nyc@arm.com>
In-Reply-To: <ayFnLzHvpB8I-nyc@arm.com>
From: Yu Zhao <yuzhao@google.com>
Date: Tue, 15 Dec 2026 14:03:25 -0700
X-Gm-Features: Aa3M54pakps7b5Eochw4xvlGK3sJNLQCW2etb93GAWyTsddnzLhABthVyj6gL00
Message-ID: <CAOUHufZ9Xi0G011GJ3qBZCRS5iNPYMS8W_Yw3fY8ogZoUhcQ3w@mail.gmail.com>
Subject: Re: [PATCH] arm64: mm: Reserve unmapped sub-page gaps in map_mem()
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Vladimir Murzin <vladimir.murzin@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Ard Biesheuvel <ardb@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	liulhong617 <liulhong617@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_130406_414073_74F47BEE 
X-CRM114-Status: GOOD (  21.15  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 9:13=E2=80=AFAM Catalin Marinas <catalin.marinas@ar=
m.com> wrote:
>
> On Mon, Dec 14, 2026 at 01:26:51PM +0000, Vladimir Murzin wrote:
> > On 12/11/26 01:14, Yu Zhao wrote:
> > > Commit 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-=
map
> > > reserved memory") rounds each memblock range inward to page boundarie=
s
> > > in map_mem(), so that a no-map reserved-memory region that isn't page
> > > aligned doesn't end up in the linear map.
> > >
> > > However, the sub-page fragments that this leaves unmapped at either e=
nd
> > > of a range are still free in memblock. An early memblock allocation c=
an
> > > then return memory that isn't in the linear map, and the kernel fault=
s
> > > on the first access to it. For example, a 128-byte no-map region at
> > > 0xffb87000 on a MediaTek MT8189 board leaves [0xffb87080, 0xffb88000)
> > > unmapped but free, and the kernel crashed early in boot when it zeroe=
d
> > > memory that alloc_reserved_mem_array() got from there. The page
> > > allocator isn't affected, as memblock_free_all() only frees whole pag=
es.
> > >
> > > Reserve the unmapped fragments in map_mem(), so that memblock doesn't
> > > allocate from them.
> > >
> > > Fixes: 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-=
map reserved memory")
> > > Cc: stable@vger.kernel.org # v7.3+
> > > Signed-off-by: Yu Zhao <yuzhao@google.com>
> >
> > There is another issue with sub-page NOMAP still remains [1] open.
> >
> > Ard, Mike,
> >
> > It seems that conversation on [1] ended up without any conclusion, or I=
've
> > missed something?
> >
> > [1] https://lore.kernel.org/linux-arm-kernel/20260908162033.74509-1-vla=
dimir.murzin@arm.com/
>
> I'd rather go with Ard's suggestion of rounding outwards in
> memblock_mark_nomap(). IIUC it fixes both this crash and the
> pfn_is_map_memory() problem. With the rounding in place, I think we
> could also revert 7ace06a01efa.

SGTM.

