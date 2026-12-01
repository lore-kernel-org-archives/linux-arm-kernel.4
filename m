Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69702606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fPvR3uyl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iMPGR6tg;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CLbMMZIa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ivYBvp9Gv7+800c5tCDgz7BzBUr5k3RDs2OTa9ifN3k=; b=fPvR3uylsya9Y64l8gNAdIIUW+
	fh4v7o+U8vfOYQaY8S2amIpmDdv1rUHkB5c8MLHY6b/ML4dhm82jeLHe0o/swB/5b7VqaOjVzhUYG
	CCfnlbAiPHfHJgJS0iiDof+vaIuBg3tm55JGsmlKnZc3xgMHl5QWJqS8GLRqsinexMIc+3QELaQ/f
	f+73NPsh9dvP6vH45jSZfmC3s0xxuqTv6Hrzt48VLIMH/Fr8acjpWioR84U/L2frbb/vGvAvZIhdu
	3JR8+B1z7eg4fuHsuriOl6Ovo6+Bp4ew9r76057ODz/RNhFlur8RYjOL6SMJok6XBr/wDw/u/b3XU
	VAL1yBSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRhQ-00000008w6B-0b4y;
	Tue, 01 Dec 2026 17:31:28 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRhN-00000008w5K-2fPS
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 17:31:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:Subject:Message-ID:
	Date:From:In-Reply-To:References:MIME-Version:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ivYBvp9Gv7+800c5tCDgz7BzBUr5k3RDs2OTa9ifN3k=; b=iMPGR6tgsIFJqoBZ/I76wgRPrj
	a6YNHAGr9MeBD1BbKpqJN0UGGsoYDo6xe4cQEIUIdFObQcmvOoYtpmiRhxw1XvUm4vc87gBGl7cvw
	BMiC4jO6zizQQQY2s2Us225Q5vrlvY7Ls8v0+3y3tMCa3GDs7hAeYjXSjcqapRhRXu5iFuvDcS9X/
	irkHERHEhs6ge3bryMP+BXOm5IXrJgVlsXGP8JH0RBAQX9XxvLAJSjiGUabXdoXXc6XtuS2MPJJTZ
	m/7KnyIDE+eTr9lAd5bnpWBaWFuIait4esju9y3m4Aroo9czBIGDDdXn7y+ADhPNmYBOk3u+UkOTc
	TReeSP8w==;
Received: from out-91.mta1.migadu.com ([95.215.58.91] helo=mta1.migadu.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRhK-0000000BKXo-0vPk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 17:31:24 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=V71PK3hcdhg1LksDh0RiWfFhzs8rXva+b+p+7ciwbKk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796146279; v=1; x=1796751079;
 b=CLbMMZIa1DGOFfIJ8vAqs4/8YsdLG61hCHCfyIL9dLxzKbaUb97G6GwtUcfdXnpbmjR++6P9
 zFm/FUjlBMP7vmOTbZDbSjBYVTlAxbIiR2EaUmi9TyYgg8BCvQVprpka8pJw9xorO5B96lzXr4p
 8rB5B7HqmeHOtW/nRTQYpXzs=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 19a4ff09a957f495;
	Tue, 01 Dec 2026 17:31:19 +0000
X-Mizu-Trace-ID: 19a4ff09a957f495
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso72362e87.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 09:31:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEI0I1ZkAiRhI4yPslfqVm64T20sFL1XL4yBG6eKsnQYfIQNtRqBAeWYxYFIMq7gWlHrh2mwGPUgCkM5VOk6483@lists.infradead.org
X-Gm-Message-State: APuU4Z+ty0ZSQnhwlxPOQkamXlCWVLjDSMbbBtpbU/6HkdIx5bFyyEsE
	VCGBuX7ywc8jRzwW1VY2iwNvxuMYM1x0seyHiW/MSgelCN2avXiiZQCRGqiR0/lbDGTArxL3e0Z
	Gji2BO02p6a+7tDxmLznWKf3pi+WicSSF35UxNY1X
X-Received: by 2002:a05:6512:2557:b0:5c3:1a61:abfc with SMTP id
 2adb3069b0e04-5c31a61b5f0mr987020e87.2.1796146277656; Tue, 01 Dec 2026
 09:31:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com> <20261201-vgic-rdist-index-v1-1-1a2264239600@gmail.com>
In-Reply-To: <20261201-vgic-rdist-index-v1-1-1a2264239600@gmail.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 17:30:41 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxnt0kh8_kynbMT=XXpf6k6tD+_w-ZwVDUHtWKvRRtxcw@mail.gmail.com>
X-Gm-Features: Aa3M54qXWm93EVkNM5KI4JOsULXWsfmuTqd3m9TLdLx3Zux0F-Nkz0JrUkXaIjk
Message-ID: <CA+EHjTxnt0kh8_kynbMT=XXpf6k6tD+_w-ZwVDUHtWKvRRtxcw@mail.gmail.com>
Subject: Re: [PATCH 1/2] KVM: arm64: vgic-v3: Don't truncate the redistributor
 region index
To: raffaele.tranfaglia@gmail.com
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Eric Auger <eric.auger@redhat.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_173122_501672_7E2A5F13 
X-CRM114-Status: GOOD (  14.05  )
X-Spam-Score: -0.2 (/)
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

Hi Raffaele,

On Tue, 1 Dec 2026 at 08:30, Raffaele Tranfaglia via B4 Relay
<devnull+raffaele.tranfaglia.gmail.com@kernel.org> wrote:
>
> From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
>
> Keep the index of a KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION attribute in a
> u32 instead of a u8.
>
> The index field of the attribute is 12 bits wide, and the redistributor
> region helpers take a u32 index, but kvm_vgic_addr() stores it in a u8.
> Indices from 256 upwards therefore alias indices 0 to 255:
>
> - reading the characteristics of region 256 returns those of region 0
>   instead of failing with -ENOENT;
> - the first region can be registered with index 256, and is then
>   recorded as region 0, although the first region must use index 0;
> - region 256 can never be registered, as its index is checked as 0.
>
> This was found by an AI coding assistant during a review of the
> KVM/arm64 ioctl paths.
>
> Fixes: 04c110932225 ("KVM: arm/arm64: Implement KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION")
> Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

Tested on QEMU, running vgic_init in VHE and nVHE.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

