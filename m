Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66093606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m6oQND4n;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yz6X6qt+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ps2EKE9dr6anmWEvbvgLkatjIfKu5MZ98nF6+z/h6ds=; b=m6oQND4noRHtI2CODxvIWXxnbH
	z7SvKVkfr7y1Qr4Q83+ttW19bonXxmAfRBi8lEJJPyo61ADmVQ8iRiXouHhS134C0hJFBSuzNR919
	5D0r/FUT7meNXYsoVN8TZD/lXO/X1bObcUkq/fOiZH92tkJz4e1DH5IAUtbajdzBf/9/LAenY+4kP
	DAGDIeuvgNGcH4mOpy+5CD2sOGwouKiz+giNAVQwT3ojnU3DlXM2nEQjxV1xYP/6IaZjNBv+P7tRN
	YE88pdxZQLUPcuqKieAbRgrjrg/wm90+IJRQVrWYPCIZqeBxZk7bkKYDRPQc/mnZ3zUsU23DJOEn0
	1k1Aun6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgDo-0000000Fmkt-2fQI;
	Thu, 10 Dec 2026 15:38:16 +0000
Received: from out-72.mta1.migadu.com ([2001:41d0:203:375::48] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgDl-0000000FmjM-2Zig
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:38:15 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=lmxu63FWp3XPAHXwXGVodKkeBBNWXr3e8+BiSZ9o540=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796917091; v=1; x=1797521891;
 b=Yz6X6qt+nS8ZE9sWyLr1jkgngo0Hbz7KfX4zVKCm9SZQQ/uNSV5y3wX2Jhk5cES3yT5RbDS/
 rlNTuxOAdwMWvj14nLYKXvD28CwW4uzdHQ5IGNJf3X4fdvWvugG1W0l9Z6wBms40DsdRrFqh3hk
 zhY6LS8ZIq4qCS7eN5T8EEtk=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 478be674e1dcb54d;
	Thu, 10 Dec 2026 15:38:10 +0000
X-Mizu-Trace-ID: 478be674e1dcb54d
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso8597e87.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:38:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGnB0aPgVhCAUolB0/mYZWU74cLRu6oN3VSYOfXx1G9sr9AAsz3bheijkZ/q98Ik80wB/2gJNSZqnbHxs+u6EJy@lists.infradead.org
X-Gm-Message-State: AB4q+uFJl9Ipuhql/644XreBYP24Fni3mnaZiwHRKDhB3MceAgLJwFw3
	gEN2THsOjJ8QjMUMc6rPbeilDAOTj5IVFPCl3zWMQ2rk0JfME0hYPqC9c5SRDFj1sOQIMiibiH+
	Bc1PT4V99xGGvG2B29cCdDNzyiUHqJ4ArET2cTzPx
X-Received: by 2002:a05:6512:a8a:b0:5c3:858a:6fcc with SMTP id
 2adb3069b0e04-5c4e997f034mr95003e87.29.1796917088767; Thu, 10 Dec 2026
 07:38:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207142851.3709151-1-justin.he@arm.com> <20261207142851.3709151-4-justin.he@arm.com>
In-Reply-To: <20261207142851.3709151-4-justin.he@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 15:37:32 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxV0WpkBaaTCQ1Smbhx=m31Eu=dhQ1pVJhCFY0vnXPRmg@mail.gmail.com>
X-Gm-Features: Aa3M54peUTKjEVvCo3OOdci8NIObjUJo_GVUAUCRWpEjbfRLEKKRhyva5oWVVPk
Message-ID: <CA+EHjTxV0WpkBaaTCQ1Smbhx=m31Eu=dhQ1pVJhCFY0vnXPRmg@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] KVM: selftests: arm64: Test pre-first-run
 KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS
To: Jia He <justin.he@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, nd@arm.com, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Sascha Bischoff <Sascha.Bischoff@arm.com>, Lorenzo Stoakes <ljs@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Yao Yuan <yaoyuan@linux.alibaba.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_073813_792139_605691AF 
X-CRM114-Status: UNSURE (   8.85  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jia,

On Mon, 07 Dec 2026 14:28:51 +0000, Jia He <justin.he@arm.com> wrote:
[...]
> 2. Pre-first-run KVM_SET_VCPU_EVENTS: all-zero events do not trigger
>    early init, while SEA injection with NV_frac=0 and RAS hidden masks
>    HCR_EL2.{NV,TEA} RES0, commits the SEA to EL1, and runs the EL1
>    handler on the first KVM_RUN.

With the change suggested for patch 1, could you also add a case that
injects an SEA into a 32-bit EL1 vCPU before its first run?

Maybe you could also add a case that calls KVM_PRE_FAULT_MEMORY with a
signal pending, for the -EINTR path from patch 2? pre_fault() retries on
EINTR today.

Both could come as a follow-up...

As mentioned, I tested this patch with that change, and it passes.

Cheers,
/fuad

