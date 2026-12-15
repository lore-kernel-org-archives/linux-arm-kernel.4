Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC91606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NiY7pbxu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lh9ttYmP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tinv25q5NwXkegyqrqVXPpS4xS56Uc6/rx+28jgVlBc=; b=NiY7pbxuRqLsAY
	lnK2qVRGiJzfppl+7pJbXfmEc+Zl24lui1RrkX6oabE+H1u88gmJDldKZ0RsylzhQIoHvbe4vxKpE
	scdnLlR6GcwKJ+LhxFJqDOIV5mocpuAHoVhPtqfdbzKFeYhgK3QFPljL5D3STtkOqPN8ihievYwuS
	QsT7bCB3R77Xe/qzVaevxKoiSSDekFW9VKWRcXlkbPvEEPxAf8v/wuwBM9m6yHmzfBFH4bUfmcCkb
	BRsvB0hWqudD8kxToQxzEGmnWoCpeN/nH9quA36aM+fNHyiGdIWb1w0+WOzxpIeq+FQ53bFMlN8xT
	r3U8laeNYXLd9Qazxn6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdREq-0000000APQn-22s3;
	Tue, 15 Dec 2026 12:02:36 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdREm-0000000APQP-2wfV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:02:33 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-492f0a1b685so586672f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336151; x=1797940951; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tinv25q5NwXkegyqrqVXPpS4xS56Uc6/rx+28jgVlBc=;
        b=lh9ttYmPKrHnlg1lOeNSk7LKZ/TNLL/gmYgj60qiXsCTbsSLPr61e2MMLMV7Vbj8zz
         8LRNPEfpw5ZIuMZ7Nzuf3/uDJopqyQ1IlKhr5zFHVE4DA/43s9RQjSjQ7FaALcqsLbbR
         4qAqXPw21hNj0hlFnGeFoWkTnOTr7W9P+wLm49+xAhVNY+ddfCU1rzsZgiB9zx9ejaGx
         gM17DPOOfsjxNCkXZ9bR6nYYWO3bWD2vCx7wXBhfW8ujtDiQDOX2P+QGx3MwvUkCwoIo
         3bZQONQUwZKTTqFHCP1e8DCLTXMaoQ0GRTj2DZmzv/j9nW8xMxAqJ9e/pzp4lxlXDkDB
         zB3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336151; x=1797940951;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tinv25q5NwXkegyqrqVXPpS4xS56Uc6/rx+28jgVlBc=;
        b=BhFI39tAMBNiVg97MHseVZQVQ02cOjz6y9PYLNDRej1n8pyZdL/SJTPMGVElh9MqcN
         6w5lBb0Da9zWeXrlkpYrmN8mZxyTDEEZQTZs1AyBnGnNsof16oJ3hzsdRsxGCp22a8xi
         BKoeLpN9I6TzQp4QEvON9cayUn0GwFwi4G2sd2Eb4sRVdR5+U2VsowjLgthGXzWg7jQi
         JbGS1uG4BHVdlk4IVV4Y6CxKKLlCmmHppEZSqXm2RETzVPoBskIi7APoBPhXds87uihT
         BSLD23Snse+jKJrLX8r4zWq8MascW2u3Oc/S1z6GQwP9SsT81bOQnLD8O3kUJ+Sl3/C+
         SrAw==
X-Forwarded-Encrypted: i=1; AL+hErEXyBZi/1jDOTUSmjXmBK+Htc0sOWDAKBGbQZ9ZyDh2E5vSkWVbo9h4G7cHrZEJfH5zllcHp68kMFnU32lppDNN@lists.infradead.org
X-Gm-Message-State: AB4q+uFyfTrIfhB3JQmy5vs5M9RH8emUI2TryBwqoNnNQYaVL0przQYh
	+8m+0m2Pihr//tUyWjoiLBHSLfhyfVufbnWop1zmZrDp1ULAuhsuum+Z
X-Gm-Gg: AZFdTZcDYebthacKeNRcZWZGCEFvYCXw+n3eWPWnlipnhYmRo/DyLCmru/qckaB4fnK
	OtU16fS/eZCxModtaVtkRLWtC3GwgJzk5Qwt6+KKFuHRSU2wx04bODQtSOk22N3cp8Chl8JSfci
	MYHfoDgddP8laTmrMQG1HK6O0d1gPKTgyPDb/bwyJ+VHWFIM4d/BJbOlf60XMD73PpNRiXaIECj
	6fqVMUIZPOUYuKG4UwK+7JnjDM4FGZNKP28qvPS8iBG5Rno60xPjUGcg5AJLoIZm711UJ1MPVR7
	iKXWZaL2jt4Nm4twJ+IVfXse9RuVXgj5XCuRaw2Sgh4y+qBlBGvXXfahEdSqMj/6xEKc7t8ABfl
	IpIfYC+WNv6926d3MiK26WFzE9J/tvaSIz5eBbpW4UzYVgxPfNaRJA3/mlr+eNpKR8tnXxobzTa
	TuYNj2nVfZzFNsn540J75njhXeUyNY0Mdi8T0y3BOqgHr8CAaX6gwP0VCRLdmNjkDKhLTrZKTPt
	vT4z/w9kiIEcUeGqAK5Z4gIY+XrpRd5s8G1RwXmXA5EKB+KJ/nFduPPUzkvl3/HPvhiyZMLeCva
	C5JCCFYOAfz3IzxLWG/0y3IX9hxosuUlP9yHGRRVibJkIowwMNs=
X-Received: by 2002:a05:600c:5254:b0:4bd:8175:c4ea with SMTP id 5b1f17b1804b1-4bd8c1cec66mr34537355e9.7.1797336150457;
        Tue, 15 Dec 2026 04:02:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm67333165e9.0.2026.12.15.04.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:02:29 -0800 (PST)
Date: Tue, 15 Dec 2026 12:02:28 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Will Deacon <will@kernel.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org, live-patching@vger.kernel.org, Peter Zijlstra
 <peterz@infradead.org>, Joe Lawrence <joe.lawrence@redhat.com>, Song Liu
 <song@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 linux-arm-kernel@lists.infradead.org, Mark Rutland <mark.rutland@arm.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 Herbert Xu <herbert@gondor.apana.org.au>, Miroslav Benes <mbenes@suse.cz>,
 Petr Mladek <pmladek@suse.com>, ardb@kernel.org
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Message-ID: <20261215120228.0184dd91@pumpkin>
In-Reply-To: <ax_M3Ienu9ewumSO@willie-the-truck>
References: <cover.1797232818.git.jpoimboe@kernel.org>
	<3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
	<ax_M3Ienu9ewumSO@willie-the-truck>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_040232_760771_676C202F 
X-CRM114-Status: GOOD (  21.44  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 11:02:52 +0000
Will Deacon <will@kernel.org> wrote:

> On Sun, Dec 13, 2026 at 11:28:01PM -0800, Josh Poimboeuf wrote:
> > Data embedded in .text pollutes i-cache and confuses objtool and other
> > tools that try to disassemble it.  Move it to .rodata.  
> 
> Sounds like an objtool problem to me... Can it handle compiler-generated
> literal pools? What about kcfi hashes?
> 
> Which tools apart from objtool get "confused"? What actually goes wrong?

I remember a note in one of the Intel docs from the mid/late 1990s
that said it was a bad idea to interleave data in code because it might
get speculatively executed and that instructions like ATAN couldn't be
aborted so the cpu stalled until it completed.
(They can be aborted now, but I suspect even the slow decode path can
cause grief.)

They've known about the cpu executing past unconditional jumps for
a long time.

David
 
> 
> > 
> > Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
> > ---
> >  lib/crypto/arm64/sha2-armv8.pl | 18 ++++++++++++------
> >  1 file changed, 12 insertions(+), 6 deletions(-)  
> 
> Worth noting that this perl script is inherited from openssl, so it
> would be nice to avoid changing if it possible.
> 
> Will
> 


