Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A86C606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 23:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qT60TG54;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DILp+H/t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aUt3a+9OalIdgT7xwOf9bk+f6lRpWuU3mvhFskDyVtA=; b=qT60TG54RjWx60
	Zi/Blg9RA5ONeOub92Q2yZyWTXm9S34RFbr2gBXCSz0BAUaEWLS+04xqC/T1Seax8FqXVP4bT0TPi
	EAMDTXUcLUdWN1Dg2JHqgFHD6bITuN/FR9n5nL8AvduALlwaZEBFtzbERcSlq6WAvcZ024xbg0gNk
	c84uMVBEiaV2XDQ/HM30hWStPPu3fw2qMexkNA0dGfZXPtK5DuJLS82GPrlv0L6Pyu6PdcibTt5RA
	pC5M7DmTRatshRZmUZN5iB87t+esxmzqAqxMPuFPgYCqGQTYSS51Ne3xno82/Es+AGH48LMv7Xfl6
	lvVOEB0vqKPlLis+EHzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXntj-00000002ZBf-27vg;
	Sun, 29 Nov 2026 23:01:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXnti-00000002ZBZ-1ktq
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 23:01:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8EC2761419
	for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 23:01:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45FD31F00897
	for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 23:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795993289;
	bh=aUt3a+9OalIdgT7xwOf9bk+f6lRpWuU3mvhFskDyVtA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DILp+H/tKIUtocTVARA7VSCGB9JOpV/FooQpb+c7n81QSovDc5aGXTjlQlcgYa32M
	 /CLh3dg5I2adkBl5Z6d/YkGwepHK1nuqy+KUeqT6kAE4NtaUZOGP9bATlpK4JCtBTk
	 nXGxg5QPpzRCER0Okqt12xV4kh2evC3Hp+seHfpOss1RKpmHQSz8aL1ddEmoVjbjYe
	 Wn6LQfziVamz8bW7qQfPz52KYW7M+wwUtgU3ny698RYcWrYkscdbXlO6rxAvA6l80c
	 X2bDiOSdbEJGyRayvmIWobAcoBrapJTA56gkR7RqS+YB1XRg2XwUZIa3gVe90c6Azp
	 qKg7ob4xk4Kmw==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c17ef1e18cso6367223e87.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 15:01:29 -0800 (PST)
X-Gm-Message-State: APuU4Z9468/xCdfYV9nQYoHw1Pn8LQW8NDQQu6RJ7Mb57eY2vaPmd+CC
	wpRzjJ4MvE6tU5lAKPCTV821MgkrIDkwsh0PP+onO2y/qL8X+9Obgph4FK2FVwBiWQ8RVlmgDet
	zyiBUL28fkVRpq2Ilv8RQb1pOeQ5o5/k=
X-Received: by 2002:a05:6512:3e1a:b0:5c1:4f34:922b with SMTP id
 2adb3069b0e04-5c1bc8726b5mr8329650e87.54.1795993288085; Sun, 29 Nov 2026
 15:01:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123171557.140944-1-ada.coupriediaz@arm.com> <20261123171557.140944-3-ada.coupriediaz@arm.com>
In-Reply-To: <20261123171557.140944-3-ada.coupriediaz@arm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 00:01:15 +0100
X-Gmail-Original-Message-ID: <CAD++jLmvUg_Qd5AEie9tEWWD3qMBQXpp-BEP=nniwhkh0hfL9g@mail.gmail.com>
X-Gm-Features: Aa3M54r-XfSK9PWJSu797yniYEUwrLhDSwNrgsNAzOW6cbvDdW4ewfG-Bk8xF3s
Message-ID: <CAD++jLmvUg_Qd5AEie9tEWWD3qMBQXpp-BEP=nniwhkh0hfL9g@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] arm64: entry: sdei: save and restore PMR for pseudo-NMI
To: Ada Couprie Diaz <ada.coupriediaz@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Vladimir Murzin <vladimir.murzin@arm.com>, James Morse <james.morse@arm.com>, 
	Usama Arif <usama.arif@linux.dev>, Marc Zyngier <maz@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Breno Leitao <leitao@debian.org>, Jinjie Ruan <ruanjinjie@huawei.com>, 
	Doug Anderson <dianders@chromium.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Huth <thuth@redhat.com>, Dawei Li <dawei.li@linux.dev>, 
	mrigendrachaubey <mrigendra.chaubey@gmail.com>, kernel-team@meta.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 6:16=E2=80=AFPM Ada Couprie Diaz
<ada.coupriediaz@arm.com> wrote:

> When using pseudo-NMIs, the PMR affects if IRQs are disabled
> and is not updated by the CPU on exception entry/exit. It must be saved
> and restored to/from pt_regs, as the DAIF bits are, so that
> `regs_irqs_disabled()` can reliably work with pseudo-NMIs.
>
> We do so in the regular entry path, and set it to a known value
> reflecting that DAIF is masking all interrupts.
> Do the same for SDEI, as it can interrupt the kernel at any point
> and does not mandate firmware to touch PMR, but does mandate masking DAIF=
.
>
> This makes `regs_irqs_disabled()` reliable in the SDEI handler with
> pseudo-NMIs enabled, which is critical as the return path to the kernel
> depends on if the interrupted task had IRQs disabled or not.
> This also avoids returning to the interrupted task with a different PMR
> and a possible DAIF/PMR mismatch, as expected by the rest of the kernel.
>
> Fixes: 133d05186325 ("arm64: Make PMR part of task context")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ada Couprie Diaz <ada.coupriediaz@arm.com>

This looks right.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

