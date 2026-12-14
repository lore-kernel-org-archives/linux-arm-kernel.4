Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119A5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 22:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BYIEzpG4;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=IHd7rXmb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=; b=BYIEzpG4t62/q8eA4pNyYoymZ5
	78/JKKIyktuMFqFINo07CJKY82P1zuHDLu84iMs4CJGlRmXhRO1vJMiejNn148fn1Rq+l1OD0Dbhn
	vlBPaYm9EB9rdnoZ9XQGQvBk8A5m84CGMBO1uiyOG9eXeIwX1UWMFH5ysjXpPJbx8rb4qlsf5++TT
	If9ZMx74UvNoo4UNzQ0H+5bPb7rZVslTFUWlEBKaWC3wmX3cNJR/a1RqF8E2s5FZJ3sW4sIbq6z8V
	NWspgWVHWvCB7Xck8zfbdKsLBVD/N/Jd+si0mxUZbmMOyJHIm9dIerw33OK/YsIVxFupZ75gScqdb
	r1gUmSqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEVe-000000092pL-2klH;
	Mon, 14 Dec 2026 22:27:06 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEVb-000000092n7-0M2t
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 22:27:05 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c55e785b41fso20626066b.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797287221; x=1797892021; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=IHd7rXmbak4qs/7VjkTmM2+EO6jtYAaYd8BcexDdmm1b0MjnVd1DgoIT3PzdfwLF9Z
         IrTcuH+sO7GfngbzgTxr6+SGD9dVMEFUuEoVRkYRWDM6M8gDXDU6Weegx9dryiJnGFaX
         SNac+Q+tEQGmGPvgIXF2jZIp5MsNAtg4DBUcc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287221; x=1797892021;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=SC+N9LwP6VxgLALU6A6uoZ2MAtNjfwcaXv1mQM9iHcR1Hh6Gx5EYzqwvqOICNcFJK0
         ALcSBHz58qHlxkIia49t15p9+ABm2Ed0KB04P3Afy+JYEFTKCUI1qTeMkAtPGW8I7pli
         ISexAuDsCEmFnMJnZM9XQZXX0QzfkPYncJSm4ReNAKw/od07AljwuSv7mMv44EavErKA
         qYGN+ec8SPpXyz4OG1Kvsau0fBntiTD1sB0g1r1ZtKmqdULaIcrksdmixF+nStWQTVGh
         ysiVB6QM8CnkXPFoTD3CQjza4BrnxnVsw6053xMwdTuu/5SC+mL6khTNuMrTPIXlmsf1
         RH3Q==
X-Forwarded-Encrypted: i=1; AL+hErFjQk/qCSY7Pm/wIHtJg9r6R5U0JX9KcRr6vaTvbN+uQ+c5vH6MldM7gsiXVbl48gXS3UngmYPhI7PtpQnwI3Y8@lists.infradead.org
X-Gm-Message-State: AB4q+uFcKcB8Wkh6Feg+W65SuJdPQNkTDlW4MLCJXSGz3drvgz34xv3e
	qknOFBA1ihD5nOw1sS4Uym1X9KrLFfgcJFmjPB2SVif2MORNlzGbz/uUwOKB/Zfxg+Mevgm11pO
	80cipVZM=
X-Gm-Gg: AZFdTZcYspYHnkVG7V+EndN2/sjBOkRS7PK5XHFhtvLEsG+Mav8Hdl1qu/Q6YtUQIpT
	MJqB9CCr95UmNQy6B5J4JhAnehefFqbG5oytc3HKepmv2LkBvyUSzHZcBcNoxez+iseSGH1IUDT
	uEp6QiNkUUMejHjIJ32Wg06exNN2hWK9lfYe0Xuw1psrlsnaD+eKySmInq5JG9+6gkMCSty8gCz
	QTv9DwcHeY0xFXmHPqP7vdhQNASpLzNsQpN+o7Xp2ej2HEH1vOHkxbDzvtpbppoToMQu6waLqhZ
	TGeWtUwQy08begVTdDG4CG6pQi0PlBNZK0kkg6ILkQYSZfefd+y4/WTYla/yRd+eSKxDaakaute
	ogRcsamENPXbTdej80iImjvVnXudsgjv7wQRGyL3tdG78bGnI29y+K/+oDQfAclV8PRIlNhEINS
	KLrJAMRfklXi2HVGV8vWrZgtUqnZkuuvxldPLaVZ9GPmN3FAH4vyLNTrpKJ2E3S9gm99h3ns1rN
	aC8i+g0YE+8JZdSzUGIy6qS8GvV8odtCegvUsuDnlpzS3EycS5Q+/4iQpFwOABlQbEZxpt5yoXB
	cPq5PPZkWPAYz3kE8ISnPAK2ehwSEBchlYcSs1rW4H5C7QPwBH2mabP6zot14AS0Dy8elN5R3lZ
	7fRI=
X-Received: by 2002:a17:907:cd07:b0:c50:a7c8:9541 with SMTP id a640c23a62f3a-c564b009671mr34569866b.2.1797287220671;
        Mon, 14 Dec 2026 14:27:00 -0800 (PST)
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com. [209.85.208.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3cc0sm233495566b.33.2026.12.14.14.26.59
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:26:59 -0800 (PST)
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so4453352a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:26:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFWKpr7saBoNJApcn0Bf8Rw3URvb3u8bcr1vm6eyR0yr7NeJKiri35nmLwyv9NN9cQ55NtxpS3d9XjRO/06kgkG@lists.infradead.org
X-Received: by 2002:a05:6402:1951:b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6c7fa0b31a9mr33197a12.22.1797287219724; Mon, 14 Dec 2026
 14:26:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com> <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
In-Reply-To: <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 14:26:43 -0800
X-Gmail-Original-Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
X-Gm-Features: Aa3M54pZPBhSkGwSiRWJA-OiIimz5LoQfy7cPs-pdhNU1cGf-yN56xeBODGFOg0
Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_142703_639247_2311A08C 
X-CRM114-Status: GOOD (  15.19  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 12:53, Christian Brauner <brauner@kernel.org> wrote:
>
> It would be great if we could get this. But I have zero idea how likely
> it is that this gets done in a workable state in a reasonable amount of
> time and I'm swamped enough as it is.

I've wanted a "specialized cscope for the kernel that knows to follow
indirect branches" anyway.

Something that is more of a text grepping tool than a compiler, so
that it generates call chain graphs that are independent of
architecture and config options.

I asked claude to prototype something, with your "user copies under
namespace_sem" as a first hacky trial.

I'm expressly limiting it to our normal "operation structures" kind of
model for indirect branches: not trying to do anything truly generic,
but something that recognizes our common "VFS function pointer" kind
of patterns.

No guarantees. But I feel this is the perfect kind of thing for our
automated overlords to help with before they kill us all.

           Linus

