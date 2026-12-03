Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C2F606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0FYdTO9l;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O3FsGPUM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PNQR6NX43+8WvZs5yysmtckgABB6+rNeHM0uNv5sPuY=; b=0FYdTO9lSOi46FXn+TWnPvBL3l
	n+zlACyzQiBbASlHhXFJy6zXpudoae3oo4V8BW/X7CSfakhTSjmY2/qZOiZM+szOAURfw2V0Rpz7e
	24k0N9WEKkUswyIXYetXNrpHfX6n27K9RaCMxHJ6fauH6s4ETORrDZGRt7OxNpM/Jmprc0TiznzHa
	aNY4GYANIbwP+K/mXiZqszVcWGRYLgJxPaHljY5gH9AtjmdwAoKtWI7vdG5Z2+MrnZNR8r+rzp8yr
	YW5zRItyikihk6PCz9bOes+XZ1mNlTetB/8+QeZLJk49dEHczzVbBnqB9CUbOIl7HBNGI9VKxPg7D
	dfIv+0Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6qQ-0000000Eiqm-0mXA;
	Thu, 03 Dec 2026 13:27:30 +0000
Received: from out-79.mta0.migadu.com ([2001:41d0:1004:224b::4f] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6qN-0000000EipJ-1mXI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:27:29 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=w4FyNqyGG3bQvOf+1OAjwSIXo/QCZutbp8hj4kXyps8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796304445; v=1; x=1796909245;
 b=O3FsGPUMSyiiYC+X4eEnwiNV/ITYzySB0mGMvT2D7J7pL7jWH8hvlJsGpz3etB882OMtFPI1
 xAiYs240zxWYOlai2VqSJV8Oc75/7xZAyISkz1qcYNHhBPzf97QQkdUWlLhaymwHSirk8qa5kvY
 DIAvGlLgHcc8pHNc2gRp3l00=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 19c392c0b20c7b3e;
	Thu, 03 Dec 2026 13:27:25 +0000
X-Mizu-Trace-ID: 19c392c0b20c7b3e
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso7221e87.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 05:27:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFA0dbqk7juq2RGCCTWyLd829CKFB8kfFeI3ElWeqfhqx8saECft4L4WdKuBTVWMwJvJc3SEnTDVYv3LFDyXeBc@lists.infradead.org
X-Gm-Message-State: APuU4Z+IUXaWGrQw3IrLX2DsLM3dSG4mN7/J8j6aMaudDvfQo0nqpuE4
	v0dR2U84kGUzgk8TiBH1Wge5Q+DDucfbzAao1aGoXp9aUKgmhgiKqwxX67PVnZRejUmtcd1mTbU
	LeMNhtSlm2qckQIH4UEhgq3NBMH42tHOm2Qp4Me97
X-Received: by 2002:a05:6512:b06:b0:5c3:6caf:669b with SMTP id
 2adb3069b0e04-5c37b2cff07mr117429e87.8.1796304444355; Thu, 03 Dec 2026
 05:27:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125153911.106793-1-fuad.tabba@linux.dev> <20261125153911.106793-2-fuad.tabba@linux.dev>
 <axFWzuGkaLuUajj4@google.com>
In-Reply-To: <axFWzuGkaLuUajj4@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 3 Dec 2026 13:26:48 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwaen4fgbuFQ-P2M=EUUXuhH4DhGtZd8N-feS+ivy8krw@mail.gmail.com>
X-Gm-Features: Aa3M54qbAgs1_J-cMXqzVeZmQsAMOhwufY49O7HNdXkww77A5jgG_OSJNnHyTvI
Message-ID: <CA+EHjTwaen4fgbuFQ-P2M=EUUXuhH4DhGtZd8N-feS+ivy8krw@mail.gmail.com>
Subject: Re: [PATCH v2 01/20] KVM: arm64: Only allow ptrauth for a pVM on a
 system with full ptrauth
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_052727_703881_EC58ABA5 
X-CRM114-Status: UNSURE (   9.13  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vincent,

On Thu, 03 Dec 2026 11:47:26 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
[...]
> If we mandate both GENERIC and ADDRESS on the host, do we need to also update
> vm_has_ptrauth() to
>
>   system_has_full_ptr_auth() && (kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_ADDRESS) ||
>                                  kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_GENERIC)

I don't think we need to. EL2 masks a protected VM's vCPU features with
kvm_pkvm_vcpu_allowed_features(), so with this patch the VM only has
the ptrauth features on a system with full ptrauth.

> and pvmid_aa64isar1 to
>
>   MAX_FEAT_FUNC(GPA, IMP, vm_has_ptrauth),
>   MAX_FEAT_FUNC(GPI, IMP, vm_has_ptrauth),

That's already in mainline, as commit 50e9e6b6eb3d ("KVM: arm64: Hide
generic ptrauth from protected VMs without ptrauth").

Cheers,
/fuad

