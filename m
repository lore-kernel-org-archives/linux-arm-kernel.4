Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518B5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SnFeQgJn;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jlWAD1Xw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=; b=SnFeQgJnzCrCbvKlVqz0kMmLH3
	3eSrG59Ym+njcOPFAleRXaFunfSP2gOqq8obIgyxL0vN2w6h4zsN3ygr8/y1AqzhMCG/9o96v6N5A
	oLlySIVZGJfU/ERCSfzdez3BQ9+2MpbHsgp7RmCkaLTqqrZheszn+6k6a5hMxbHNawcq6YA6axtgM
	lKz85GOjlPCOqwZLRuSYcAAlI5w2awYIgnVJkTH5i/r2iBcMaxl7MR5341Sb+s2whD6dFhQmDi/fY
	Gk8NpCBc1BeiYxK+bdFLf07AWd3uXH4RNeo9/sSa5iwhKO88pQgZQ6zJBMs/zgbR9thNa0MATBxNA
	WWbOI2lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBad-0000000Fa1N-2kAl;
	Thu, 03 Dec 2026 18:31:31 +0000
Received: from mail-oo1-xc47.google.com ([2607:f8b0:4864:20::c47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBab-0000000Fa0r-0hpl
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 18:31:30 +0000
Received: by mail-oo1-xc47.google.com with SMTP id 006d021491bc7-71aefbef495so31740eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 10:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322687; x=1796927487; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
        b=jlWAD1XwrQN0iQzDu2Sj89fyFNLpv9XdC+gwcxmtV0uXxqJUFf26hVMCB5uPBcSoGZ
         FHOvbq3SjajioPjjcWccluDdDOkUg0r36iX8pTYL+J5NvTux4kuN5VOaCseNfw33bfni
         2nXRuw4f1z3Dsr4Ifts0IRDfmT5OPk+eZY2gTa3NHLJiAz1SGON5SN8kFMXYS+U00HTT
         +0arK59Yt37qshSsA9L7nvnpsYjGnPRzXAYX2YUNAlZ0IZQ7IPP+3u/p0t2+TdmsCQUl
         XJiUwKHNNiwxw8WDl/KXgKnbNGN9fRXAJCavctqi9iyWHvL8pGXkw9QJZFrg8Ks/OY/8
         sMFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322687; x=1796927487;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
        b=QmRHNiwYVzjjCWEeX7QQxNbbJ+xQOdSNr3Pb88b+XAXVeohQYcqObmfMTGp6IPunRz
         l/AsYZ/go65UtyEPKGFa8cOU1uNFk0fNSEES3R6OaSUgDCoAKC9tbpsLcA9j7nStkSYQ
         sSKihPzcw2U1ai1Gey/grYU5udao0Rel+lUliYnVk3nUMNOXseYQh3Y8bnKsS+wnCq/H
         MmQi3nKLVkJpWI5YdnIWiwPiNNTm9dVv+EAisuKOCVob8GrWNEJv7hGn1KuQZCO4X7/O
         miF4JLoM765DWDKRL/8jKhqftXxj8IRL2d6j+MOh1jBRKzONyzu4dg91wnWgyGiUCJ6d
         6rsQ==
X-Forwarded-Encrypted: i=1; AL+hErGV1pQ5KzWOmRdqZvmFhImlnF+qW6bfOTtFmBmK+O5pwpHwF6cAyvOJjTFu6KOQnGeJQpPli90g1gVIOyUjJWJU@lists.infradead.org
X-Gm-Message-State: APuU4Z++1LRoWw9n4mTrwj5p33w48LoFNUPLOfdUZ2+PPKT7SYoM7+Kg
	Yat0511GHSrn1fQhAVbgeyYEz4/6HB6TG+vEGnCk/8JWKW20gKTayRHSfkKxnaPFPynhrv7ku5R
	pDhbU9aT4dSRoZXOgFpTXB79nLA==
X-Received: from jabdp35.prod.google.com ([2002:a05:6638:1ca3:b0:622:bd1a:1ecf])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:f026:b0:71b:d0b0:4d54 with SMTP id 006d021491bc7-71bd0b050d6mr7082562eaf.69.1796322687074;
 Thu, 03 Dec 2026 10:31:27 -0800 (PST)
Date: Thu,  3 Dec 2026 18:31:26 +0000
In-Reply-To: <aw9iUehGO1w7zQ1J@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-5-coltonlewis@google.com> <aw9iUehGO1w7zQ1J@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203183126.2133556-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 04/33] KVM: arm64: Use nr_pmu_counters in kvm_pmu_implemented_counter_mask()
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_103129_259007_83E7249C 
X-CRM114-Status: GOOD (  11.14  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Oliver Upton <oupton@kernel.org> writes:

> On Thu, Nov 19, 2026 at 06:51:46PM +0000, Colton Lewis wrote:
>> As a result, when kvm_vcpu_reload_pmu() services KVM_REQ_RELOAD_PMU
>> while the vCPU is at vEL1 or vEL0 (for example, when entering a nested
>
> vEL1 and vEL0 aren't real things. The only virtual EL that we have is
> vEL2, i.e. running software at EL1 under the impression that it actually
> EL2.
>
> The patch otherwise looks fine.

Ack, thanks. I'll change this (and a similar reference in patch 16/33's
commit message) to EL1/EL0 in v11.

