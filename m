Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452E3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 03:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0BfdBqUY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=XK15Epw2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWqdVsGN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:References:In-Reply-To:Subject:Cc:To:From:
	Message-Id:Date:Content-Type:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0dAJqg+WB8c3Blf75LeOmuahjd8CX1+1647P4lDaJzQ=; b=0BfdBqUYUYZs1yZs0luYDGsH59
	D939fkRW/2a1w8F3Tl7f9P64sJLBwfpYFmhtpP4T75DCLvl0zJlqNuqcxqmQH1g1hw9DnZJcYEmG+
	KoF37EqoMft2Up+T7kwPwaGi2CF5+Aei2urbFr9/4FGR7SOQBSH1W+L7qUKL6a1kFsp4q5nq2ZZL9
	Ubib+f8deqNIycnMCeBX0FQmWlXtrmNrxmT+9XLfG7fSmttegg+TVUcEAPWO+oPx85lsYo+7efmFJ
	b0sMUHsNwV2kWrf37pA0XF+IQvp1YWIr+M0oI+q4DmQrEj/6/pPmRrR3fwCxX8BAdPvasIm7DQcei
	I55lks8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYENj-00000006R4v-196Z;
	Tue, 01 Dec 2026 03:18:15 +0000
Received: from casper.infradead.org ([90.155.50.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYENg-00000006R4j-3eki
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 03:18:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=MIME-Version:Content-Transfer-Encoding:
	References:In-Reply-To:Subject:Cc:To:From:Message-Id:Date:Content-Type:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=0dAJqg+WB8c3Blf75LeOmuahjd8CX1+1647P4lDaJzQ=; b=XK15Epw2e6knsNGLtCDjiDgAB6
	/jKR9AgOB6TbMnZlBVKITYCNlqKHo/YOOHM2eui+KQyDvXD60l+OGM5js3DbbWtRwVIdGiRGg6fUC
	AX2qjHBrAYmcZh8gwn9bspyw+bsimPRhJ9FmCAdBRJgUqRdol/xRDZgcNWA0/6eWqfBozMi7UpPFn
	8SyO0wkiCPShVB9fLLZ4R4P8+/1aG1IJgvia+qqSw+LBnnysN5ZN+YAy0mEyNfG4gJ3NoZUFwSU6I
	eKRDcIRbAfKszc3o0tdW5LE5lYu2nsWgWzRi3tH1XeEMP6Mk8GTbdSvjzVBmFOyGTseQuBH273PX5
	5LdexqQA==;
Received: from mail-pf1-f182.google.com ([209.85.210.182])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYENb-00000000qXJ-1xwg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 03:18:11 +0000
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so5587407b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 19:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094781; x=1796699581; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dAJqg+WB8c3Blf75LeOmuahjd8CX1+1647P4lDaJzQ=;
        b=NWqdVsGNsChPKKFIPYvRwrr5LhByWGHmBZvxtSuSQ5KnZMwGie6QhKEkdNyxIUlqyu
         8LE6dJKWF07rJFA+82IEfaKlWD277EFl82Gly0OmziJBMCyLrHdO8+WLfqUa9GXPWMMU
         UROfSQJoL3ajVrqOg33jjGGsBIxQcpUygqI+bDY1zg6wDkART7TE3DoC3rFVJqNjvArH
         YhYvWoVCpueqHpl98/sVCtX+hNo+XyeBgXyvKh9Xsd5fUPAZEJF97aPl4UKlYrW5iwLO
         fAh10Jr/ZjpLYZoEERLJMmvkWzcrs3kMI4eKEo+pES8OKD3Y5cyCRmUTQ7MiEw+DqOfo
         JNXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094781; x=1796699581;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dAJqg+WB8c3Blf75LeOmuahjd8CX1+1647P4lDaJzQ=;
        b=i5Uvg+N2ra7mlv4gIZzmowJuGdMr/hxh3VBN4v3us5eKIsneUxEKsnJ217kPYOO9tH
         yzUXUq1DjWzCF41GW1kkNot5RHDwR4WrUAsdeDFTZcA0IJcfMYvT68dmqoYlBFCmitKM
         3u5Y/cvU4j/0kUv5mfwPmM1OMPxjz/ZD5LGOfyETOk3oYpXcQz1lN399IkYo8b+PO0Dm
         q1eBqqHw9fvZYKpVqQ1YxqWUX82hrWzfuYJ3WldzC6GRon/fmg83/fg91jwEwVLjqzDC
         qho3urvdCH7ie7QymO67R+wmVrkfiVtjVMEevkm3F6mJjAfnm3QHvABzw1f9NWdwwgGU
         rN1Q==
X-Forwarded-Encrypted: i=1; AL+hErH8TkWsd0614pypxcaRZAxOUQpBd/NdO0q5Bof3lROvPzXHWMJOCsM0Z2QhCpkyqUYiJ2Ll7b8kdg7MrHzIhUIm@lists.infradead.org
X-Gm-Message-State: APuU4Z8BRFtauR1PwBNsYkz10vvixR3EOEspZdO3gzRxMZAkziDxHmuC
	ZrKdbW03O9Exs1UNhIOtm40tOUHpJZnwl0D8AxBXmJILW0hioH2PxuTy
X-Gm-Gg: AZFdTZfM8wg4UgV1lW1h8cdLVB1a3eORZQGnlyjVYjangXQoHqgDbwbTB2iTceXArGh
	3Qd0AWrFeW+aIDOz8ByADSVBmFMNh0i6GY6YHzL7r1ju2+FIQNtRQQ2VVUinFakPLtB5uq6YOwG
	Nvy8xXwC6y+55he1/STAd9Y5oyA7VtdxNdYkZQ6o8Avk3c1BeBQSYwVZXh9JlDojot44/DWOG8b
	oAhNpbGFDk7FKgaI65U+aJmz2n+nld0uRDNrnEvk6Mw2HdEM5zIPdmqRL1/8+n/wGmaT0NVOZ1h
	5m+WS1X8mh3i/WTwXBiL+imvQi76OkBISuvNNpSTDQ0GEJ+3MWGnLvFjs7hXwfzDvNxU8zmNT3b
	o8bkQDCs0fa4OIXTUVFMahnAZVW7jCBLXTcuJk/SHs1hbMFm6DUuUhnhH9dNlFrc2iTpE5F//16
	W4c4TgzVJxupproFPdJ1t0Y+qF+keSq/XoWejTB2RJg/A1nO16dINwXHKISBStybZf1kbO3547q
	tCulGvEn8pZhcD4mlXaNZg6knv3dzEppiZUbbrxNOzcrIBTwbVYwAtmowNYYjIU68kClq1OnNwj
	Qkz0A5o9fMqURwFtgXIh9UASWYRg7K0M9K9pppKvS0uXRe1r9uggU6WNI/Z3buQNZ2MpZiQTW2P
	QrHlMx+TiPu/7g79OLR0liVFeN93B1Lf+itAn/+konSypJjGHtoe2ZvsX
X-Received: by 2002:a05:6a20:c915:b0:3cd:7ba2:e669 with SMTP id adf61e73a8af0-4014a276b5bmr37000075637.10.1796094781014;
        Mon, 30 Nov 2026 19:13:01 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm13384929a12.26.2026.11.30.19.13.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:13:00 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 03:13:00 +0000
Message-Id: <DN92GN5BC8QR.24JHOM6ZS3X8N@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ramin Moussavi" <ramin.moussavi@yacoub.de>, "Russell King"
 <linux@armlinux.org.uk>, "Puranjay Mohan" <puranjay@kernel.org>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Richard Cochran" <richardcochran@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, "Nicolas Schichan"
 <nschichan@freebox.fr>, <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3] bpf, arm32: build constants inline instead
 of using a literal pool
In-Reply-To: <20261130201337.3299286-1-ramin.moussavi@yacoub.de>
References: <DN850V177P5S.2F41971NJXQTD@gmail.com> <20261130201337.3299286-1-ramin.moussavi@yacoub.de>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_031807_557537_96EB6DB8 
X-CRM114-Status: GOOD (  11.29  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 12:13 PM Ramin Moussavi <ramin.moussavi@yacoub.de> wrote:
> It is also not limited to v5 and v6 silicon.  __LINUX_ARM_ARCH__ is 6 on
> any kernel built for v6 and v7 together, which imx_v6_v7_defconfig and
> omap2plus_defconfig both do, so current i.MX6 hardware takes this path
> as well.

hmm.
No arm defconfig sets BPF_JIT, and nothing selects it on arm.
i.MX6 takes this path only with ARCH_MULTI_V6=y and BPF_JIT=y.
multi_v7_defconfig supports i.MX6 too. It gets 7, which means MOVW/MOVT.

> Neither this patch nor the follow-up series started in qemu - both came
> out of product kernels running on real hardware.  What I verified under
> qemu is the version rewritten for bpf-next, because that is where I can
> run the whole test_bpf suite across several configurations and compare
> the emitted code.

bpf-next doesn't have test_bpf since October. See
commit 4532e525b286 ("selftests/bpf: Remove the old test_bpf module").
I doubt your claims.


