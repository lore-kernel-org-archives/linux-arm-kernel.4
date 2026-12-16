Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E47606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1deTyTZD;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Mcpri5LO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=; b=1deTyTZDvV7TOJXroHm87dg5ew
	51w2DVTHKs7NWdZYcerS5ti1DAyDNcmYGJ/iu9gwiRgkzUhirGukD80Sd1oIU2jxonKBxENr+gOAz
	7hn1wOQ74lOrtZgeWnPf2aCLZybh13cSqj97B+lyaI62HAFxulejTv9dzpClubFnNXeaFtKHqvKqW
	Xw1bt+CxY68wUk1Yu6EwqIdVziXspeVt0F8BdCzUrQ/MPLPILG5wt7EsqKlJItGca04s8FKacRTSM
	cRjiFrl55YE86WDMR/AdlZWUj1qxN6BMXGqChbVJ7fVMJHblgbsoY1G91JYpVDqWkSt9TCxkZOuWW
	b8lTqWmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrdO-0000000EKZK-0Xmu;
	Wed, 16 Dec 2026 16:13:42 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrdK-0000000EKWl-3Yp6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:13:40 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso299486a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797437615; x=1798042415; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=Mcpri5LOaQGz/uwed/IP5Jmr8+uwOm0rDPowyhQrWBxiQup3kSdTCwrgg83x54xFyP
         JOz3slIuhil4b4rBXNPoGZKkco+miO+z9QBGQR7vux2k5/rjnt2Sl9yCPOKcJFT9Tqqg
         eR2KbZ6z6dTPL+UFqjXQClPoSGmZi8IizLMD4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437615; x=1798042415;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=75hSy7FMo/G0jPtGXjoiGtYtCrRD9nfrWMyWSHSUrQo=;
        b=XZNhUa28UIXLwIUjIkjwhLSugYvUSHJXGPpDlBKIC0749TmVHjCLuNBvywRUCOdSti
         TuW/kDT8p+TIJmvpEn8WTxgGumr6uET5O0v9Jk49T2bXpvH2GBTnNJPSa5HiHil42R41
         lCweznCLpjejyJS9fiil15JH+d1fT4VVLNODU61gQ2iJAJhxY4hPppR6jYgelmBjXkp8
         qDT52kd+gKP7bW3+qKxpKyZ8eVgq0jXHNw/O4FQKEXWQNyvjj9QjEcfj9SaQx/N+eTVm
         LcX7lnpt/GxC2UpO4N5yU88m4vbqeFVrLTK6xLysu7stmtqp+O4glQM3j17cNSwSxjRq
         zTtA==
X-Forwarded-Encrypted: i=1; AL+hErHaupzLXE8n0+VCMgjaWhszuM5u1gFBAP3DFmOQMdBI/0Tnh1jDfQEwdCquV5ivDBp4EVCPasDdxw+JP+G34CZx@lists.infradead.org
X-Gm-Message-State: AB4q+uFin4P7aAXShXkSroP1R3kzOOLL/XKmsFV+7ZZkhHWaR7PYWa0z
	FO59aUX3HN9OE8gc0vs1Uh7xwDaLNC3h/LK/Pte5WKiqF/MV02J/qRQNXrfvxSZizQmPdZMwQHB
	gIrZXf2M=
X-Gm-Gg: AZFdTZebCj9UqGx0liQn3F2NR5bZqKGUjlNMQIqW1mGzzxNLzcnAllP1pgrh6Fx774W
	HKW9bVCkyBfTxA04/M/cPPWWTNjzcO+l4ef0Fho9rh+yKfdaRYjuI1Q+90wzaaR0hluw4+W395A
	TFzQItzeJV7eB1gn9G/rRHkKRC96xT117yzTr7RGEmaoHX6IPGU7aE7ikyc6cA1DK1vQ172hndT
	63Ky2AmUOceBsJ1Ka84nYGk+62j18yw1cfHVMxe3bye5Yi6nkJ+5SF3qxWTMaCpfdVJhYoo42VH
	fwcUlQGUv77lY44pZwjafJMrviI25k9rB2d/lVWlBUzKzlj5M165lpmOvXurIYGOVwyqE/S4Ln3
	0G1S0IS2kNna03NuSkw8njDQMXNLKaq3Fp3ZFSYgHaiutEu/Z6zHD1vtFKTCUnIVLCRqKv6j5lu
	pv6vO49s2EBDvNWLxptG+65upEh4ze/NDnmLibomk+Ko5yBMIFoCV0ptCjKNkVCLS611pQe7qAj
	3NXufYIHb35lbVlg85ppJ4o6F5SSQofmw4ba5o77PTUiKnDjueqXk1BezMZZBOraeV+5U0uzyaw
	0yPswBzDdzR3vJa3PuN8dG93mkMImz1pKKkf1ser9qBm1p5UHlQrFcN+jz/w2H2xmySVGyhX0bA
	mE2DM8UW5LnPB6c6sWLHG0JVz
X-Received: by 2002:a05:6402:611:b0:6ba:a799:d9bb with SMTP id 4fb4d7f45d1cf-6ca93ce64dfmr272646a12.9.1797437615460;
        Wed, 16 Dec 2026 08:13:35 -0800 (PST)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com. [209.85.218.47])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm1944095a12.34.2026.12.16.08.13.35
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:13:35 -0800 (PST)
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5588e01920so39121866b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:13:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFslwhXD7e7/8DbkHPSQ5GmAAEQhG5Kx/5IqbH9uqVjQsKYvJYnicQ4fK2IkxBk9tRovW2NGzYy/LV3oM7xayc3@lists.infradead.org
X-Received: by 2002:a17:907:3e25:b0:c52:7629:a9b3 with SMTP id
 a640c23a62f3a-c5691ae254fmr32642266b.25.1797437614863; Wed, 16 Dec 2026
 08:13:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner> <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner> <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
In-Reply-To: <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 16 Dec 2026 08:13:18 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
X-Gm-Features: Aa3M54ojvjAn1nTdVssKOJCjWgulIIGJNQA0YC4CZs8e_JdOIO6txFkY2SB5EqQ
Message-ID: <CAHk-=wgtQ26wYC8UR2Nd9+C0O16r4Z0Pzbat7kg-MiKnCARvmg@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261216_081339_002685_40A222D5 
X-CRM114-Status: UNSURE (   8.75  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 at 08:07, Christian Brauner <brauner@kernel.org> wrote:
>
> Fwiw, I've PoCed another approach that allows us to catch this at
> compile time using clang 23's context analysis. It's quite obviously
> limited to one compiler right now and a rather new one at that but it
> does catch it during compilation which I find quite appealing.

Ack. This looks sane to me.

              Linus

