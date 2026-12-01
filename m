Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6722606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vzwIWRQd;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DqQmIOAe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pAqRzrWUcvmLyIeM/f5+NC2/60LW5DJ9TQLKAz7E49w=; b=vzwIWRQdoSlb3T7AeC5TNU6HoS
	sCF8wNcatQ1kvLvk/aK55WtC/YwmjTzVzuBOORDsWsa1u0IXN1/tUfK2QnLXXHZMfhEt9WIwXQotI
	dgNy/P3waQ/sSHWJlNJi9ZUcF3ZZYTn7QnnsnNLRZujtc0phc1yBcjbMO1fC2Zw1lFrkgDP55TOda
	YyXu/BaaJwWa379F1KVmlaIb4uhQJGDhbZBeWzrNwavlOXyZeRuEYvSm/x3ar9ZAb+o9bejX88OuV
	3pwm3QstX2bfB8rfKIJEBGsANVI/d+IKH4Gl/q/g9i5lw6G7kVTmVmU01VfzzcPrfcbbxs3wuJncf
	P5YxI/WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRjG-00000008wOq-29Gv;
	Tue, 01 Dec 2026 17:33:22 +0000
Received: from out-189.mta1.migadu.com ([95.215.58.189] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRjD-00000008wMs-15Lx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 17:33:20 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=pAqRzrWUcvmLyIeM/f5+NC2/60LW5DJ9TQLKAz7E49w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796146396; v=1; x=1796751196;
 b=DqQmIOAeud6/5sPIiAiym0/jG7w2J+n41E96quktxyQVUheiRdv2FrzY0bUGVfO8h2QFiK4T
 01jw87Bka2fnM9fwxKz2l3AGrBvr6Pv7GKyimFeZ4ICeBXGYdrs9RDpfrbzZD0G79m8JpJFjiSe
 jB8f3Rho2M/IRT6YyF8P6M/8=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id e69e9b6b59a102e1;
	Tue, 01 Dec 2026 17:33:16 +0000
X-Mizu-Trace-ID: e69e9b6b59a102e1
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso25887e87.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 09:33:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGV1vluMuJKa/PjNeQCeumtmvGrSB6DLGjqvAz/YtWs+hq7g10myQ2cv+5MSgtm5R9TYFodLBn3c4Dz7c/PSswl@lists.infradead.org
X-Gm-Message-State: APuU4Z89T7ORUeXSy8U38nEnxk/gPpthHsMmpVeuQFuXRx1MS2fiF26/
	Wl59QGft5mYKWSUR3RclH4+2drWJjEft16ub1fLGWf/y2uhgAgzE3PNEauoB517yyISwyCLhMjA
	pWAMo6MgVqGtC+Gw8QvDgfwlnVPsEr90wApA/laFg
X-Received: by 2002:a05:6512:1325:b0:5c3:48ca:9591 with SMTP id
 2adb3069b0e04-5c348ca9617mr449610e87.8.1796146391027; Tue, 01 Dec 2026
 09:33:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com> <20261201-vgic-rdist-index-v1-2-1a2264239600@gmail.com>
In-Reply-To: <20261201-vgic-rdist-index-v1-2-1a2264239600@gmail.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 17:32:34 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzvc6D43PkCBWAyo-X4W7=-WTK1VFJo9zdFncH7EaOLAA@mail.gmail.com>
X-Gm-Features: Aa3M54pN__OVCcjACT6HJpjXzOWbsfOaOmRWcsiQ-It60s4nXD_N3SkKwnxhUJI
Message-ID: <CA+EHjTzvc6D43PkCBWAyo-X4W7=-WTK1VFJo9zdFncH7EaOLAA@mail.gmail.com>
Subject: Re: [PATCH 2/2] KVM: arm64: selftests: Test redistributor region
 indices above 255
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
X-CRM114-CacheID: sfid-20261201_093319_438997_1D924B01 
X-CRM114-Status: GOOD (  10.10  )
X-Spam-Score: -2.8 (--)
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
> Check that KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION uses the whole 12-bit
> index field: registering the first region with index 256 must fail with
> -EINVAL, and reading the characteristics of the non-existent region 256
> must fail with -ENOENT. Before the fix, index 256 aliased index 0 in
> both cases.
>
> Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

nit: you could also test the third case in patch 1's message,
registering region 256 once regions 0 to 255 exist, which is the one a
VMM with more than 256 regions hits.

Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

