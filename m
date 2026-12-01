Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F21C606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jdGlRRjU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYlD3gEe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=; b=jdGlRRjUQ+6tha
	aGOKrOOuRE03UGpcwoAn/PTEGK+ilVnH02GG5phepNWlRqjB+gKDyMyLBGU0ib35kuCmg83xVVpR8
	SSsVcodUDlWJNXaHblB1rMdA+ruaZZv4eJOcCmDb1ITcSEefSZh1rzDnsUeF4J1Fq5jDsSanlS4ND
	wHc/yJlKR9ARqwCGAMkGYv6h8IHFVfSkC+uk5tW3pnrSc7KKDnMxFlXa5x/hvXJNSZ3ZEiYKLtQkZ
	JFKWWb1YHsCLsf2t0+Wn6VtNLE/JVQP+L2SDZ9KeTgvxr+pXFjpENaQehEc8zQvYPB6fq8kknUzr9
	qwRbKg5bI9Bmq6YRjFTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLfM-00000007VBd-0AW7;
	Tue, 01 Dec 2026 11:04:56 +0000
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLfH-00000007VA0-3t5J
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:04:54 +0000
Received: by mail-lf1-x136.google.com with SMTP id 2adb3069b0e04-5c00c727a21so963174e87.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 03:04:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796123090; cv=none;
        d=google.com; s=arc-20260327;
        b=Zg4O7xvtRaXocg8AvhFfppYWPgR8sGBvYBMBQrMhqbHusfcLJNw4i5j+428VCCgW3B
         NbkNUOGmIZ2pdl81DfeGSrozn3dpngvJuUbTtthTZ7a3wJTi09TEm9fcYjpXOw0BSG2A
         5CYHF/vhtXpsi6ZPCdc1VLPjQ1Vdxgy1rxAIIhzcYNxzzMYIVBOFRzrHM4CNuVJK2zvR
         L6MiN7H8jT+oZyx3ePSuuMv6q1hthyBlE/IAebHegbJdVn5Nprvyo9Nw9oy1KdyRn37r
         +nZdbN37NrjcINQ9BOAWPzFusgUFvfpeGHgb6NxeFNdAd+z4M6Siiwk5sju3WLZyi8VN
         TILA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        fh=2wqVef1sR/LcdWVz0IDRTP5qmHcT1fVeQHQPy39o7+0=;
        b=aFBktzfje9beqsGfOAzyF6roYST8+Z9uoNsiAl7m+JOI5QjBKawtBWyeTFWryUKw4N
         NNXRDpuZhEcSyHtnPyfXWObEqT2xapEsh9No1IN0dziP2cz2c4sY+dYCSZEgMtjFHIlj
         yEOCsV3Bcjh5pWjLQEP4so40hUU2fMkGuBkp3sQKN8TMThmOmpIiCnIjiJ31d50iS+Jy
         UxXJcTQe5MNf0COXohpa/Ws0w/bVZcpCeYQXrZaK+gHX1EPDxCo9LW1+pmSsnC2MzyeU
         5TvXWTYkqfqnd/ZgYGagCbDILb75sTxjay/VkunmvZ1mH3UBgQ7ouqvQVfW6MRjt6Lbq
         lhiw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123090; x=1796727890; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=uYlD3gEeFTk/Oov7jk66kBD5yyqCvxTM/mUAImmsaeZ8Qbl9GsWth4+kKoJIyromI4
         59xAnTZTm/kfEoM7I7n2hu1ebmCakpBQGbsD56damzRwretBmBKopyzzNtWsMUl544P9
         8tQOCBl+0wPFaI8ITC3IUiAcUlazwCODlwMhFMwBEYZVlMe6l71+qw2J8D2jZVXUKa6b
         9nAlFvyBTPsYX1jS+ZdhjTp4l9I/Go70QqC/jE5Ug8uSQ1CEyvoTiKRue824kyHXM2Kv
         KzooL7iO7IJIqcFtlRDDiWxyAyZHLaWvkUaVyhG985auT86UR80U6L6HcWfJgyNXIGnT
         KgRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123090; x=1796727890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=pjcVZJ79SjE64esCq4QyTkbnj8H6vdr99sZEgKor/r+DCrAbsG2bZQXjI621u/40AQ
         u7X3G+m089iMmMkmxprUtOl1qXVMwjdttJkuFZOlQ/1vVSokJ30T592U8XRpKnn/zMA/
         +JtuTjgSXb/1BTXbaXlVhy9Ug+Jji8/RdZKCt4J9dY57roDOq3rVhLfuYpcKf/JoNwia
         VPax43ESgWJtjdIFqjcpV95dG8Sk3xkgWoqfLNndXULfizD65x8gilaUbh1g5P+egt8X
         DD/YKKfs+5LW76YEc9gUJOt8TdYioVaGPGiUOMSrM5ZS4pf6dEGNawEhikAwdPHsF0hl
         jicA==
X-Forwarded-Encrypted: i=1; AL+hErGq7I6pVUpnGodxlYoaXVfmKGCjF8DO8KuOgcO0zjRwFwo6cccWVmB785IFRrhGTXPz3LeDmqrxdbFnWr5pmwBq@lists.infradead.org
X-Gm-Message-State: APuU4Z+z4aKAzW4Z5Lw4E0WwINCxG1JX30mLMU0ysd+37UviwPv/umaQ
	CJMS+AorMkXlDNG+EZoSe87zC01ffUgPTGlrLWM9zidtibbmpPF9dI7klXesWRERlWr5NaqYruN
	wK+yIjB8RpH3634KE69sljuFU0q9s7hQ=
X-Gm-Gg: AZFdTZcsXJGILajrzx9/bdFmM2U4oC2oZMkcA1kkHc/wihYEbc77zjKsuZMizreYCc9
	yH6FkQRJ8Pc3/1f1IL9TV3YUed3oAPimZ/O7gJLgJckTRVmKaaqcoDcuraWZjuzmLcjxCjmTh6v
	ZlwnJFg2UOIUFpRrnDxwb6ncm1o7h9JWG6fVs6RFfSWGlIFG5XUBNAq8N2dy2W4JNJ06p3FFnXw
	6dQ4SyA7K/GIlEPVTd8fyAnyTU4CL3F4lGjf4/nKW0xXpWlFvq1muYYwGsbGWrmhb1RZu/4Dg3H
	TAr8GcnnHH3ZeTW76988dBpd0lXz5nivEkh/TRBfNTmIEtlIFyYwOK3AHX3BAm/2IbPQQqeuLuR
	pPvYtvQLj3rjzK7aWe/Gm6Knej/x3Ku8VN9gfaRBDOuiYhCaz4EYWZk9IV0svQa1DH4j+7QIh0h
	jl9G3jO3PtHgFdZX7wjrmO5QXcfPi3SV8Hr1b+7o7X0KLhXh9fuacKowk2uczjGClsVxn8fvWyc
	DfM/j2gjewTpJ5OGPZJ1aM+ModwUCrDgLpaugkZF11bOkWNuq8rfyDQmMC1j5A9CcaL4Lpc
X-Received: by 2002:a05:6512:318d:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c1bc78eb99mr14314954e87.3.1796123089349; Tue, 01 Dec 2026
 03:04:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <20261201042201.3199928-23-song@kernel.org>
In-Reply-To: <20261201042201.3199928-23-song@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 12:04:38 +0100
X-Gm-Features: Aa3M54p7tteeQlmj0a3cSz_K8javV2rt3HujXKL8GOv6GvzWiTCBXxm-Y2L0tzg
Message-ID: <CANiq72=aHwWOMrve4AOH4Xef_fRbozuSxr+i6cpukX32ia7ahw@mail.gmail.com>
Subject: Re: [PATCH v3 22/22] compiler_types: Move notrace from inline to __always_inline
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_030452_496479_9C298FCA 
X-CRM114-Status: UNSURE (   9.34  )
X-CRM114-Notice: Please train this message.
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

On Tue, Dec 1, 2026 at 5:29=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> -#define __always_inline                 inline __attribute__((__always_i=
nline__))
> +#define __always_inline                 inline __attribute__((__always_i=
nline__)) notrace

The LLMs point out that this would break, and yeah: this header is
supposed to stand on its own (please see the comment at the top of the
file), so if this would need to do something else (like moving
`__always_inline` out of the file, like `__preserve_most` which also
uses `notrace`).

Thanks!

Cheers,
Miguel

