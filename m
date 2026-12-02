Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFD6606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 14:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HrJzKSMa;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fQAoduKt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UG1df1p/40ef7h5pyAWcmT8fc2oeFwspTj6Cq1idPKI=; b=HrJzKSMapmwaeL/maayLWhjP9V
	S1D2wrPnENyLQU1v1mpfHPnRgXqXBCoAuubRZbO+HFHOkIOdM+lOCpziWawEKNox/oHYcomPyXguS
	kVG8plLtQnbqpiwDX6MPZLhlZ/hvKpJvvpebXAUisTBxwJsDn+QpGM7B3XoNy9RMAJI9FZpySpAL2
	tMa5NTpVUBnRz+/+lIPxmpuo9Gi7Lacj5392Eun1IRKYGA9QT25PHUauxDRdJVvxP4EbAxR3KwJ4/
	Gv/RruidtcWP/+n2sgGsG2628/LSa3m3bNj5WGuHIn+H5cEPOLAntUMvaO4+T4gwVcEDKzfdowbNF
	1WgdA5aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYllf-0000000BpJR-45jB;
	Wed, 02 Dec 2026 14:57:11 +0000
Received: from out-46.mta0.migadu.com ([2001:41d0:1004:224b::2e] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlld-0000000BpIp-1cvL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 14:57:10 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=XDacL/ldpbXTKr1UItDPSgKz92oSwp4ZvwbANJ51pOM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796223427; v=1; x=1796828227;
 b=fQAoduKtKl1v5LwDjiUA/RIiQk0JFw2EQqxqHJ/46ZxX4RV9pb/DuFjkKIJFnp6B3Q/J0njK
 zSV2DSN4bVRoqKwKcO2/gqX/hj6hOVTiQGTiBdKOOhT0Jv+QG8tkPc9jfuDsBiMnKN3AG3trN9U
 4tKkXppFHbhnfz4XJeBr1HrQ=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id d6a2d55fbb57f064;
	Wed, 02 Dec 2026 14:57:07 +0000
X-Mizu-Trace-ID: d6a2d55fbb57f064
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso5750e87.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 06:57:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGy6cEz8AblIY4Iyz4EyKlCtS2Ef/gB+JVqrUhZQz5f0ecKH0/kIcAuU0zw6wPT8cZe29Hud/PXzmSoAqERXoJt@lists.infradead.org
X-Gm-Message-State: APuU4Z/7Z9XCiB5lXYzySuOKWuZBMcVxUvlWEE4ZMx+PhMhk9Zjv5U8e
	eAj6ZFxlWFEO2PU0HQ+H+Ya9Ly2jDxm/JklECToh7FPa9uYPyAF294tLy97cnGRjO2D7iKexmol
	w6OLEgSHg+5BzUPfFku7BULStAj8MMgx7Wf5/qoyj
X-Received: by 2002:a05:6512:b94:b0:5c1:a93b:13c2 with SMTP id
 2adb3069b0e04-5c36e1c3c52mr155550e87.6.1796223424030; Wed, 02 Dec 2026
 06:57:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130144438.3176276-1-fuad.tabba@linux.dev>
 <20261130144438.3176276-4-fuad.tabba@linux.dev> <86bj73ye5h.wl-maz@kernel.org>
In-Reply-To: <86bj73ye5h.wl-maz@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 14:56:27 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyV8473MprAkwG6F3sBXZU7ooMvsS-M4=CbBHu5Q43e6w@mail.gmail.com>
X-Gm-Features: Aa3M54pWzEBHxgWNBpNskGdNDbuW5ZYugeiTzHjr9fXRk7q9QmsWjXAxSXnXsqE
Message-ID: <CA+EHjTyV8473MprAkwG6F3sBXZU7ooMvsS-M4=CbBHu5Q43e6w@mail.gmail.com>
Subject: Re: [PATCH 3/3] KVM: arm64: Don't run a protected vCPU that was
 caught in AArch32
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Vincent Donnefort <vdonnefort@google.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_065709_573699_013374FE 
X-CRM114-Status: GOOD (  14.50  )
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

Hi Marc,

On Wed, 02 Dec 2026 14:02:02 +0000, Marc Zyngier <maz@kernel.org> wrote:
[...]
> This is yet another weird difference in behaviour that is visible from
> userspace. Also, once a vcpu is "unrunnable", the whole guest is
> pretty much dead (I can't see how it is going to recover from a vcpu
> being gone).
>
> I wonder if we should promote the "red-handed" behaviour to being a
> case of kvm_vm_dead(). This would solve all our problems once and for
> all.

I'll do that in v2, for both protected and non-protected vCPUs.

I'll also drop the first two patches, since KVM would no longer clear
VCPU_INITIALIZED on a vCPU that has run, unless you'd like to keep the
first one for stable.

> The other solution is of course to wipe AArch32 support altogether.
>
>         M. (tempted...)

First nVHE, now AArch32. You're on a roll... off with their heads!

Cheers,
/fuad

