Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4CB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 06:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZMIpwqO1;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jwQWo3lr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wwZXPZouCL6YpT+U/pYxMSHo+yKAKvHBryqGSY1B3xw=; b=ZMIpwqO1eDk1sIeH8QqqIpTHQC
	ASjnO0jkY+y1EXDiAo58Jz8LYSirLmE3War/b4BFDl0KTjDUooy6x+mXmOIMOPyTU6ouGjKBa+2B3
	7J7vIAEZ+yZsut9dBMuoqKly+1oJ8NKSYtulbrSaVr7J3hmkU/6pVVGlzoeokV8UVrjLJbINITHW1
	sBsPEVe9h4lIBDwdwhtwzr/7IJGKGq4c24vxQzc+Ww/queLq7jnNpWdSY6Fv2mu8PPSwy0qYajZKm
	3XYgEPwUTuel/r0CUp14cA+1gTUSR2R3lNDkhsi8FXySfYaDIk47o1dtHNKJ1nOSwWEbkDmro17sC
	sS1VKbsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbY4s-0000000E0PJ-13Jr;
	Thu, 10 Dec 2026 06:56:30 +0000
Received: from out-110.mta1.migadu.com ([2001:41d0:203:375::6e] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbY4o-0000000E0Ou-3KlN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 06:56:29 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=wwZXPZouCL6YpT+U/pYxMSHo+yKAKvHBryqGSY1B3xw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796885780; v=1; x=1797490580;
 b=jwQWo3lrT1qfXL10xnoKzTU2ip2JtfDUChR+GerW/JWTC0nxEq4X6wyCt1AXp38BJdXf8O6+
 RPqoTZjnPQlUTxDMT8/XfDD8BRbUnVVB2l11B+sAHWhmaKw4SRALnmE3bq3zFr5B04K3yDtf/2l
 vVU7umiB7/2WtNmR06VfV9k4=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id cbc2abb83b223d50;
	Thu, 10 Dec 2026 06:56:20 +0000
X-Mizu-Trace-ID: cbc2abb83b223d50
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso3992e87.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 22:56:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGNfzArLpjuXvIIH+PbZb2BteycMCj+/QCLbp+NlPB+n7DKALabC/wHkFaVqHqcSjQqLPYD3y0KD37EmnUF5rlQ@lists.infradead.org
X-Gm-Message-State: AB4q+uFwRveRE2/3M4ijTcNShYadkDEYX00LgAiH+3nbdMOldlq79pn2
	MqggpctCYOH3ko+CE30URGXoGGIrFyF3IoS8QbFqzeHum2H8+M2h8vuyo6l3cumxQyDE+IoxG2F
	kW22B6wZKhpkrlJ7wuoO0DOt6fgwHprdics64+txX
X-Received: by 2002:a05:6512:2313:b0:5c3:9bc3:cd29 with SMTP id
 2adb3069b0e04-5c472a4318bmr66613e87.6.1796885779236; Wed, 09 Dec 2026
 22:56:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209092740.1055831-1-fuad.tabba@linux.dev>
 <CAHk-=wgcro99UyPOiYs3dkjUW_iuUm51o3=-9pc=131dBDojQQ@mail.gmail.com> <axmg3oYcGYkp9Z0w@arm.com>
In-Reply-To: <axmg3oYcGYkp9Z0w@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 06:55:42 +0000
X-Gmail-Original-Message-ID: <CA+EHjTx2FZWr8Swg4s5_pWaRPhtGBKu6e86TLjjP1YB9_76CGg@mail.gmail.com>
X-Gm-Features: Aa3M54peRuMMUDEpws11YUSbQx4B9L_ZE3N9dCqk48U4qF3jzpauH2bDP9wGgsU
Message-ID: <CA+EHjTx2FZWr8Swg4s5_pWaRPhtGBKu6e86TLjjP1YB9_76CGg@mail.gmail.com>
Subject: Re: [PATCH] arm64: barrier: Hide the ternary nospec helpers from the
 compat vDSO
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-arm-kernel@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_225626_992928_FD3BDC77 
X-CRM114-Status: GOOD (  10.58  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Catalin,

On Wed, 09 Dec 2026 18:41:34 +0000, Catalin Marinas
<catalin.marinas@arm.com> wrote:
[...]
> I think we should limit how much we include in the vdso, or at least the
> compat one. Something like below (claude helped crafting it and
> testing). Not a fan of the guard in asm/barrier.h but we could introduce
> a generic vdso/barrier.h and include that instead of asm/barrier.h in
> the vdso code. Anyway, the quick hack, without dedicated vdso/barrier.h:

FWIW, I built your diff with clang 23.1.4 on top of mainline, which
now has this patch, and again with this patch reverted. The compat
vDSO builds both ways, and its disassembly is unchanged from mainline.

Cheers,
/fuad

