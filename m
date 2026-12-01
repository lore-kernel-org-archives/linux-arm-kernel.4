Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E1F606A331
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mTxJ3apn;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jONrwEok
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=; b=mTxJ3apntvegwr
	oXdhnqh+wFLk2ua+STMJ+azmTAdv7ULEG+bZyXKXlS8q377Pph75JwbS3YIMxz1Oapt1p76GdD9OO
	e6dI2MlzIIJVyEBGqgUvVnUdahiPpRTrZPJyZj/xpb9oUQvLqm4pHjp1qVtM2f0Jj5v7gjviRDOdp
	ASK7PLXS1mYOmpeV5UnD95/E9TfjNLDqetq2GgP5ZJdrBXd5IL5GT7WiqRTfPUqyQ4d4mxWjq3f2/
	VhMJxZqjysdQlpu1iyGhGWPEc5XfibkV9Skkf6VHUJ2exDfXGRROk6DoiCd88BnGFdU44CUfeu6bY
	jYyj/9nXkke7NaDDnIWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLnr-00000007Wel-0qRg;
	Tue, 01 Dec 2026 11:13:43 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLnl-00000007Wcb-2fZ7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:13:38 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so109199645e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 03:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123615; x=1796728415; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=jONrwEoklXaOEZSTDVuYkaFBADUHhLK2ATltlOBXdzig8dnZBk+kZ7+Jy2ZJfmZ4qi
         g4A94giI0LTxB+jmmTkq/1YBhcF+CuOdZIw8I04xAA/vcc2WFF+HTCWJZGbrE+OJifHV
         AYFRgirxZDiqlVDmA89NcFmCyJnZGefd1bWOQNtvrVLtwXMzTcJfdZ/Sfyhp/wmb8MgF
         FQ77jocNltYNgKReX0NKKfz3JHPULV7gPRkE/T3nawV4a0n1niRZpuve5epz7K3FIzLd
         bTU28X1shiSCmYUs9EuEcPOIgdYTEDLunQGjMM8ORFJQPAviKwO2iAP7ZIODQVe/fFYP
         AXdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123615; x=1796728415;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=LOJJJeUWQMUvXEoviKQApqT/qHulXeywf3YY2qosuT1TdEVhyuClEN8zSFG1I6hP0m
         i9bQJTa03H9VlATK5U35kYzHzyiR5y58gjgW63KpHQ0S+mkgzUD+WNGoyZzbtGGB4hAT
         SdIoGVVMm5L8ktcD75E3YFW4bJ/s//bLYQNexAs4e4jDd8AgvRTaZhFMmHXJ+wTdkeKC
         PCsz9xEjJNFfSUhMT3epJqvCXCS9/cfucQcaSp6SIAmNi3m7iFruajVPnvUdRjFKs/wZ
         G3dKFbVeyDmk+OjaYubUWfxQMezirSHdlnEsmxuMccd4fuBXWp6F9lMTjQ06OgLHQdmW
         RoRw==
X-Forwarded-Encrypted: i=1; AL+hErHPhu3ou9MLxeLlG3qRsk8LFrJhA5wii9dsOfFsDuG5Nm9eIqEnLsULk83ODahzTt4gu7v8z0wArhe+agt8qJCH@lists.infradead.org
X-Gm-Message-State: APuU4Z8onT0HPMgF2wmgWTP1SSjzJ+BDLDrpCCzHbI3KwyNbZ0nLR+FV
	jMnALJYxrpI+Fq0irIFEEqBExBdje2953KexHdA0edofURlXpioZwtij
X-Gm-Gg: AZFdTZeEVoqA0hMebQdR3Sj+yG7fzIY2/NUplhvkgrZpr5z9p8gSW+4oUMk57LdTN1Z
	NPsxiUZjQWRC6r3y7MfEuQ3hLkytrtHTLqd2Ybre/6jmnNL+vINo711D5mQmqlAagIxa2kWqjAe
	cV6q4fumPULFoBkCBR97P7No8wKiZcMp29hELWPjomFQXSqgRuOJXdaLQGG+T3wnQfko3kjntN9
	SAtHAs7yQ87L1ivpjnBozHN7uV6GRFgB0/4O89SYuJrWT6AvMPO9lOwfBCvdagQjDGluATLSJ5w
	GpZtn068iISX53LpAaFLQlFLBb9pBRL06yREJzVdZqzFGkLqdo0B5pa7Eq5wzQrZsidS8v2fBfC
	z6cm2j/dEteCszUzgGCciPpdVXU+gxE7WNowMQy007MLgqv1zXT6aB+Wck2057eIdaiDJt+TQrz
	ICI8oYXSwfNzOVnJODnycJLA/FbXd8b/eleSOURqT4P4UcbdudiNuIBnhQqMSEvaMMVWrAmXSay
	cLpViSNYwsZrLEUlsqozFRojb4bXVibCDhDygtdHdxwaBMtj9SVvdIo3IpuplabGMfd/3/9vgKc
	7fYtEfrmuwmBfyr2/QRqHSk8pYyy5R12qCioFt381sCarR4W0/8zeMn/vJ2tqliX
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr666940575e9.11.1796123615226;
        Tue, 01 Dec 2026 03:13:35 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1584104195e9.14.2026.12.01.03.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:13:34 -0800 (PST)
Date: Tue, 1 Dec 2026 11:13:33 +0000
From: David Laight <david.laight.linux@gmail.com>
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
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201111333.2bc36726@pumpkin>
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_031337_688877_469C26A0 
X-CRM114-Status: GOOD (  10.07  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 20:21:39 -0800
Song Liu <song@kernel.org> wrote:

> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> functions"), every function marked inline is also notrace. When the
> compiler does not inline such a function, the out-of-line copy cannot
> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> be livepatched. 

That seems entirely reasonable to me.
Anything marked inline is really expected to be inlined (even if the
compiler decides otherwise).

David

