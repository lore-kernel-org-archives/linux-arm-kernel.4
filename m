Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035E2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 20:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OUDMTRgB;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mf5GgPFR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C6ryLzVlIFmItJGFS6PZm0bTdqpMfDhb1YAQvqyGikE=; b=OUDMTRgBibvQo1DlkaNE62ZgOz
	t1hYLXvGE+1HgLYc78myS/cCCGqusXMBsKCpBXN8wxVPSW+mpWjhwvmKhFajfEvMiywUEjlGxk27f
	szaoDEWsdjf5p+AzCeCdLYUkUPlN4bbH6gLcJZusgTcA4s548orGQpVhPaJ9uWS0PYadYCUcvbMeW
	aFvmc6k+uDmW7f0aL7IW1dR/h1D2ET07XVCVa8rsi6Zzq5sbmzEdxVCdxYQjjDv1sZu9DPvbEE9Hq
	OkHUV/5dIa3ymwo/D1h4sgBq+tzzGLuaTwCOn91zHkqZXtU2vv7mZYGvhIc7sYIspX++qOalP/uYE
	lDBkM9aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZ9j-0000000BYvx-3Syb;
	Tue, 15 Dec 2026 20:29:51 +0000
Received: from mail-ot1-x345.google.com ([2607:f8b0:4864:20::345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZ9h-0000000BYvI-1830
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 20:29:51 +0000
Received: by mail-ot1-x345.google.com with SMTP id 46e09a7af769-863a494dddaso2114808a34.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797366587; x=1797971387; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C6ryLzVlIFmItJGFS6PZm0bTdqpMfDhb1YAQvqyGikE=;
        b=Mf5GgPFRPSnVkrHhdmxAjRs2q9DQizaQWcrZ1jWmJ7QuOcGgOP4YaPHJ8Nh/37LvN0
         7o5TPvbukKeHWJ6sDAfIyOkqRDKrxTLs57MfxIFhZnGIY3zbQLcWj8TUogw/zn8CTmf+
         FCAO3OjcT0uDzEvyLKXrNIEb18TWr7YY9/OVBLflEI5LarPIrS8pPAoy6Uh2ibXjijz6
         oIMSZiAA/FmJWyKqdZ/C0KwPZKEUHtDUSJzIxGybSwE19R/5bc+FTQy3V8hH7pJcGoM9
         PVPUOCGefBuqdRmfpx1sFVv6bpZEBYR3WJXvugnelUEvB2wDZrUsU2u7VAC2zcWaUYEA
         LQkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366587; x=1797971387;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C6ryLzVlIFmItJGFS6PZm0bTdqpMfDhb1YAQvqyGikE=;
        b=1XeRDHxpqnzHh6McZRyPB/4iQU+ib97MqZALLeiSEcC99/R6kARKFiuuApoQp4bn+W
         9AZMcB9lgTZg4J4RgmY7d2HD5DrwS4IIlrwmZXEQ+gp6iX7AbxJB81LrT5OQmFUSNFGD
         PdcSzH/tQ9u7FLII6CA+FH9fvtWw7bJ7AGrLWlkjXeP3QD2DkOkBC1+96tBfoaplbQQv
         v+ay8PaV/ooK5J55gHV35nMYOdT7Fvwm7JHCa44fdeVv/fe93VhLeXOzi9tXBZdGwsGE
         b44i8wuGVoz2mwwRNUa4tDXLd/1KP2oRunJSL3ytLwZkrDNeBMpmMED7mvzXyMGAhIil
         9WvQ==
X-Forwarded-Encrypted: i=1; AL+hErEYQfyQhxc4hA8yfDMKnNKGtn0wP5VHjNoWiSbFWl3P6dMl+BjSa3y3nUCiWcqWKxRQ+BTgGU/1m+NVyxrr6e1a@lists.infradead.org
X-Gm-Message-State: AB4q+uGxkBvTROEhv0L5dV4eoo6LTuNPbT+hn4ZNjvxek8rRIOrcR64c
	P6OnStyvL9thX9Ila712l4qItunkQDPsNnEefuzqvWcbVPr8eWlyCYWz0/Ns5LV9WkV4W1QWmUN
	xq2cRvB65z5GgOQi2XcCkNs+lfQ==
X-Received: from ioit15-n2.prod.google.com ([2002:a05:6602:89cf:20b0:9eb:369f:34e7])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2204:b0:6dc:7513:c06d with SMTP id 006d021491bc7-71dbae69803mr2634668eaf.50.1797366587074;
 Tue, 15 Dec 2026 12:29:47 -0800 (PST)
Date: Tue, 15 Dec 2026 20:29:46 +0000
In-Reply-To: <86cxr3ufm8.wl-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214231716.2552730-1-coltonlewis@google.com> <86cxr3ufm8.wl-maz@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215202946.2364608-1-coltonlewis@google.com>
Subject: Re: [PATCH] KVM: arm64: nv: Use FEAT_PAuth2 XOR semantics in kvm_auth_eretax()
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_122949_362720_2614BE31 
X-CRM114-Status: GOOD (  13.70  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marc Zyngier <maz@kernel.org> writes:

> The architecture doesn't know what a kernel address is. I can run my
> kernel from TTBR0 if I so decide (and some do).

Fair point. I will reword the commit message to refer to addresses with
VA[55] == 1 instead.

> Please give an example. Please quote the existing pseudocode, and show
> that what is implemented doesn't match what is required.

I will quote the Auth() pseudocode and add a worked example.

> It needs to be. I've seen enough bugs in QEMU to not trust it. And to
> test it we need a selftest that compares an ERETAx at EL1 with one at
> EL2, both passing and failing.

I will test on bare-metal hardware and include a selftest.

> Is that deviation from the pseudocode comment still accurate?

No, I'll drop that comment.

