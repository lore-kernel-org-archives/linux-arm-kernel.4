Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14DD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 22:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cx4ym5IF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdhzMbyS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=; b=cx4ym5IFOY29q9
	V1dZQktfaaj1dYig85RLo315wpGV12R4D0wxmlGgByeft4DCm/iFutL2TYrBz4m+MeNAYPmeJS0Pi
	l4cUxAQhliw9KliyA01+i02eSPDTtK2HOfnDLntD+hTe8JO8To6Bn6MDKpYdjKZBrORMbkFBEHhFJ
	zR1SnGvQ6WcCHhqYtmTRaiWmUWOl8q/gfR6B/4bOrA8c+GTH6fGbDUTB5fxOzNpAqfr4sXBIX1R9+
	bhu25Xp9km3Wc2P4PqfKJrjjeep/kGyx5I0dGMbhU9dN22TvbCtk1QZ8ne6hODjQiGh8hzimEZAYk
	JBP9gW/Cys+jhoiJ35wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWKK-00000009YV4-3fdJ;
	Tue, 01 Dec 2026 22:27:56 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWKI-00000009YTL-1AiW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 22:27:55 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so8674275f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 14:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164072; x=1796768872; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=XdhzMbySWEBq05J7i2jaEG3vZ36zpQ6OjObJOhtXb4z/xAXchSBAIdxXpgF5iOAK1y
         r4Dmhi0AY2bwIydkGXzBgO502oANbzfiywEz5qdP2LWpJ+oWNJK1TA3gRwW8EFwy4uaN
         /KADacnEjqJvx7STJ6mtzPV+8etMTrKmT7EIGxFG9PBcGNa8IEQokHs4NgdsmRsQkbMp
         I2kvvIFl4Eb9ckuSSeLRcfH+Ws8ReZUzmHRVDCf+6MFT/EJ14VdykKbWp80hppn8prY3
         X4NyWa3CIZUU4tMzzG2yTnGFDeBfoOCaUzrj+8eF6nsB15C/tnMnD/Z4B+AlR/OuWaC4
         pEGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164072; x=1796768872;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=VwKoHoudx/+En1cbSEY1D0BsjVTCCGHjES5FJwsgqCjMSyHThqQn38v/FuanU0W+RS
         a0OCFifRSZkBPFBHfZk+blEHbDL+eEXX3E1XaDJistHZBAbh3mLcvP6pvciYexaWf0NI
         NLI9YLaFyTUbYt2vby77L+aUD8cuuynFbqonOaZIru47SExsIYki3xuunl3LPAo4CKU+
         4fvyQQCgyg0sVsjv8u2X4lZRMuzDpIw7Q2QNAyG8h/Id12FkIcG3Gv4Q2RcW2IWzbUIK
         rZrDUoAExmmSHEFbi2zgQf+5yGRCYhVaf2mHXFIka1/S/xTLQO0+eBIK4GCq/RZnP5XL
         sGrw==
X-Forwarded-Encrypted: i=1; AL+hErHKSOT3XoJX2DbgT6hQhXQrlPj6+BVjj4+BLOt8LyCaZ/Z1t1BO0Xszj5edrbFO3bHcOwzTrJ/WwK3/8s0YIrQc@lists.infradead.org
X-Gm-Message-State: APuU4Z9OgzDtrJaTPdCsVAzhjnQEEVn+/QafiAbN/mmLQ0zzDZuk22p5
	diNG4ZKNSjc2yLjx26m+RTK7wqOpbOdsA2xi6V8/XLMkNXs0YABAzdthfnb6OtSZ
X-Gm-Gg: AZFdTZcxUolXFOy4I4bfPlaYSe8CYCwJvGyFhs7W/NBkbPNZWee2hASFa1W2RPeA5W9
	yBV/XxqoeVpfAZf20GCkIXKTJueHEONCx/Z0e4z3eLb6JAyqJrMNebPPQiLN9Kxi0Ph4StQuGgH
	Xg/qrWK5GqLw6ub4XJkBshnG3SpOsvuyzgh24OKQ1XesurYhdKX93j3lzOvdoYFN4JFZsaNMPrs
	4MA0SPHFYNfNwC+onKr9piBabHCdjJf+hNvMzoSqSex5nY9UXoOPkcAaF3w9ycR7Es/3SA1LftE
	KsjEFZhBEXYGtXm83UhgCS69+5Gj5fChh3YIOB52fHS6fN161EzY7WguijQPz0Hpk2DOtqOCXcB
	pHtH93lNSRdM+r3AZ8vmRK3OGSbHdeHDRXatB4Q06COn2rC7LbdDefsZqgT6WBLGfECc4x/KCkg
	8Lt2Oxfyi7oXylJtXcbEg/txXf8BcuVJ5ZSnNDW7GzvS1UD+T0pj06BsZ/0mV4rL5D0+Q9b78LU
	mWR40jd13Ru3yXDUzD87WntltWOQ4fm/5TF3iC33w29smWkDzoumlO6AognyCWMzhj+x0MB+brp
	L/1r09FpkCHfZJWBqVWutcL+EZyAQQM6I+D5PftSycSOmMkJyXFDaXSaviBxgNEp
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr80962224f8f.6.1796164072148;
        Tue, 01 Dec 2026 14:27:52 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm80687526f8f.59.2026.12.01.14.27.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:27:51 -0800 (PST)
Date: Tue, 1 Dec 2026 22:27:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, rostedt@goodmis.org, mhiramat@kernel.org,
 mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org,
 frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com,
 will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201222750.5f97992a@pumpkin>
In-Reply-To: <c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
	<20261201111333.2bc36726@pumpkin>
	<c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_142754_336102_FF760D2C 
X-CRM114-Status: GOOD (  14.84  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 23:03:55 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 01/12/2026 =C3=A0 12:13, David Laight a =C3=A9crit=C2=A0:
> > On Mon, 30 Nov 2026 20:21:39 -0800
> > Song Liu <song@kernel.org> wrote:
> >  =20
> >> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> >> functions"), every function marked inline is also notrace. When the
> >> compiler does not inline such a function, the out-of-line copy cannot
> >> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> >> be livepatched. =20
> >=20
> > That seems entirely reasonable to me.
> > Anything marked inline is really expected to be inlined (even if the
> > compiler decides otherwise). =20
>=20
> Obviously not, see commit 60a3cdd06394 ("x86: add optimized inlining")

That is just because some things are marked inline that really shouldn't be.
And they are still marked inline, and the code author probably expected them
to be inlined, that patch just lets the compiler not inline them.
It has also forced a lot of other code be marked always_inline=20
I remember the sheer amount of object code that some large (too large)
nested #defines generated on the SYSV kernel - inlined bloat isn't new.

David

>=20
> Christophe


