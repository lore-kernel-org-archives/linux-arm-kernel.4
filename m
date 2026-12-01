Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AA0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gJJCJLrZ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bwunjb5/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=; b=gJJCJLrZ3hGgjPxr6ZadlyBE5m
	eLpQXnF2phhJYyVzy8Bkw4pVG9z1yxPIFjqqgZOTNfEWnvol5vKTXOAQYPcrvYCzYCyJYjY4KTs5R
	id+oKLL0wEhTraWlHDP0JVLjQj4JBgXZqPKARJQBltG1G6VjXmBuRXBZKjFRuLxKLDErCkTaZp+Xo
	ZvWdTRg8Mu2zZFkLnplLBAajC6TlhXnMXh9axeE4vjiABM/Hm7KmkXEWeR7uxBEr+V46i3aFlaSyh
	V0U8yUEUKha9u7czWGbxPjM58BFlv/oq5LuvUeyd1YQBej47JJ1VppdrB8yQMBbCKJQImiJaA9XOy
	D31JTSYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTxm-00000009HBx-1Hl9;
	Tue, 01 Dec 2026 19:56:30 +0000
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTxg-00000009HAk-3WFk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:56:26 +0000
Received: by mail-lf1-x131.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so855e87.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 11:56:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796154981; cv=none;
        d=google.com; s=arc-20260327;
        b=kJEymZ48hgnU/6rnyA6uAhjU4vgwhiH0ShmohKAywhMbPViXu8VzXTjzn08FM0L/p+
         cKWv2IMmwGhTIwdiwdw7oTBBzm6UqW5ARhciHF0+86G84Hj+jsEKFicrcMe6pJQspROw
         HjKr3to5ATzKc2cgQgLoGBzr7sz0n1Q1UudmwhysTsoZuoJElj7OXBHHrMPZw3mXbjOY
         /ebdK+GG8KF/eyWafhBM6Xrn033MsHIUt9KaugObWMduQp3jt5elE/y7sRziJaIkvYJ3
         ARgpdZQTPAcrjIBEqDXl81NglRoQ1y86gfcyZXB2Tx0oKvd/waLkCpCL53hzwyeQjWCF
         Jvdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        fh=UXm1EBJUiJW+pvyAouncODQngLgrdzlTM6j+aypI7Pw=;
        b=B3HHt6idtTcKeB67YaBx+D6NeT1eRDnWMRN5fUb3IMJamb/DHfvO46yPm5ZyXE7LYn
         bEJQMJpNJ7K3SFPz9BgX9qX04blfLK3+e3vtzuo2KdmX9Sub7ixz/CJzxlMZiVHmkgis
         tPEVMMCaZAAcjlVsKMCBgPMQ/SnJkWO1wVwG3IGAZ5pmydbLxxrSINBx05MtE/heM1Xm
         IOf/R09/EAErECXiIWWntZ073PvP2b69udVpGOw+Jtfg34urfJFpi3M+vDk8ClZQ8Ghm
         skZqM+dCdZU4KyU6IAZ+f5WE3XhylUGA7vWiD6mxMLjQqpjlP0SWiOx40cZXZN0q6SvA
         mz0A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796154981; x=1796759781; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        b=Bwunjb5/n9emhqZFa0vID8ko7xPAoVXqDtL5ejy/P/SeyJ5vzuxOkcC14ek+Q0i5gE
         EcyHZgrmtLzexUIjFMgLC9brgevdfTJiDQI83qwcVtawejE1iNc19H11p0iG1Lzyewn4
         kL4DUvP6yZ2uoS0kGQgyhVqUJDUvYDi4W+97HtCSgRvd4Xzw6gNFdPNwVz+731kxXXgP
         ilhtoL5ArpePl+upxd7vdMawmCgHISWfG2C+q7/ZNIOfG3it5DVwQ7WOvUu8S1VVvPze
         VQZQc1z5nY1y1PaO1fiV/hztYEdpyAw096BEb7osgMbWpZjW7T6tJsZ3ePvS2XC+w8X6
         l0LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154981; x=1796759781;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        b=BNA+TEMDk/ccvNKc7phsnybhNnIIwSeK7eeHAYErvqQKsyf97GSqFLvCQvO6C/KaE+
         yPj0DYq8PiKedYijp/Sw4deYuAosVdcespXvT4TTO/j5vSV2cEF3R/artOyTEVtd3rnC
         gxYmNT3bRg44vZrUJEkt91rhWZhngmnlGyXdEsBmYLT5PbszhQO5ibmtmlZb47MG7b7W
         3BJv5+jLjg6bIxRQZDqlGHNC4/Wnk6tFlCb+QMUbFZl2Pcj/V6eLG6HQ9OtW9CMhS5Th
         h96pnOGCMwnr5hjyaGdqwaJDUpms8XMYZE7z5fo9z3kwygnNOMBJNmdEHr8e40wG31h0
         lanQ==
X-Forwarded-Encrypted: i=1; AL+hErHsC5FzcP+o9h5d10gk6SXsD55B05cVx+TTPaSzjKQCSAxHdRhBVFyR6jH9XPGNkztajhwl9jWUcFtAykxcDTbb@lists.infradead.org
X-Gm-Message-State: APuU4Z8aqD8V95RjVDz0vw/IoyD7LagpsooKPqyUYIiGwEBUsNA9GVP8
	PeAhRbpIFcq6bfEYDP+TBWxAMEB7NlPHHpPPnCl/sm3kNzoJZ/f9jUHSnqNCye08irZWZ0/a2Na
	PhcIWvNCvO4BVaVLYDMRm2n3hOWzCtRWJXPipZXvI
X-Gm-Gg: AZFdTZdzrnYfRt757SogG+cRMaxpGyRVutkQdp+cgQwfrPo6f8qMnyRRIZMOFK8mD29
	EYMOs5V/XRewLIIkNnvfmTxxvouwxilSwYsQ+gsPPqW9o0VoE+STlIVdft13ynLwNjuvWrj9cxj
	sB5cnQg+na52l022kTH0zsNALZOyKHLYi72TABHWWebUfWEpgTL/tGhsRl/xk530m2VMxRT0OfN
	fQdjBbDFQqG4XP7wnwayLY/mc5O57r8CcH927dPqRRNUu2SXh3DOW/6xmtnouYIfNwD4+06IFeF
	IKKWBYnJnGhDrGdVVE5bmmSN0qHzurM7yl+wL78IDgWJBPZQB6lGOi1SAjPPUgMRX3d1N5sdG5e
	5+jqkdVyC2SGn69oaTZlesZe2RFpdLkeohjT2RN9WnQtfDlKceD+z3nOQhjbQMU8RgNCZVUpIOj
	OC/gS+xAYLgl79kVm96IJcZao4bCI=
X-Received: by 2002:a05:6512:10c7:b0:5bf:f84f:1d74 with SMTP id
 2adb3069b0e04-5c21a27810amr1335124e87.13.1796154980853; Tue, 01 Dec 2026
 11:56:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130142534.219108-1-steven.price@arm.com> <20261130142534.219108-11-steven.price@arm.com>
In-Reply-To: <20261130142534.219108-11-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Tue, 1 Dec 2026 19:55:44 +0000
X-Gm-Features: Aa3M54rxhl-wAfCekz3Eod4KAow-WGOhx1tmND5NBx7E1Se78A3ggeHjqVhX2QI
Message-ID: <CA+EHjTyCzJigqUuQ2HQ1DEPjFKS1AW3JgRrxXP+u+DHfxueTrg@mail.gmail.com>
Subject: Re: [PATCH v5 10/11] KVM: arm64: CCA: Support runtime faulting of memory
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_115624_892992_65A9C9FF 
X-CRM114-Status: GOOD (  10.06  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Steven,

On Mon, 30 Nov 2026 14:25:31 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
[...]
>  static inline void kvm_fault_lock(struct kvm *kvm)
>  {
> -        if (is_protected_kvm_enabled())
> +        if (kvm_vm_hyp_is_distrusting(kvm))

Could you move the conversions from is_protected_kvm_enabled() to
kvm_vm_hyp_is_distrusting() into their own patch, with the ptdump one
from patch 11? That would make it easier to see that they don't change
anything for pKVM VMs.

Cheers,
/fuad

