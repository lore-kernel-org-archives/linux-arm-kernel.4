Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C131F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OJLubh5F;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=luWGets4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8F2+gLe9zy+QebINUwuQy//TQFPJqYp3vnd5V6eJFGY=; b=OJLubh5F6moCL8oFDqeKhxHpdw
	l+cxJLVft5e97FCRZ9YuRPaRQP5ieg6xj3oXtTlk00u4neMpiW/UC2+otPBO44zXPthBjnnUa1q4/
	TxCccPVtcjbfV5yO5AMB8I7ekU4DAul/5SMu/j44dV+zXr2KqlsOrztdqs5t2D8jVGyOM6mu8jBTn
	R9bt/+8aLvv8/N3am8w36NipARipnaqtUsJ/31qnKfAFVDdL/TA8YHcHRAYvDQ9h43eGmaJleNBdB
	7lJyNOVPZLVxyWFAZG+UXjLdzM1XP6TW+04U68l4f8T/mC1DggglewhwiJw99VhbNFSds/9kjKEZt
	bgFBVwog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2HI-000000017Ei-04HX;
	Fri, 11 Dec 2026 15:11:20 +0000
Received: from out-2.mta0.migadu.com ([2001:41d0:1004:224b::2] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2HF-000000017CY-3HqS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:11:19 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=8F2+gLe9zy+QebINUwuQy//TQFPJqYp3vnd5V6eJFGY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797001864; v=1; x=1797606664;
 b=luWGets4HEToMRO/VzL2J06za6ti8zARso6UhOQnTqXJVUbQHoOfdbNLlgv2Af9wYnre8IAq
 m+FLiavT08cVRYu5ZI9FXrUDK55Uq2Q2Gk9pW9nkCl6WnpqiV2k4ME7wWqrP6/jRsE1qsdgX4et
 ZTCn9K+rJEO1I+irFSssZRco=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 5811824d9c3f67b8;
	Fri, 11 Dec 2026 15:11:04 +0000
X-Mizu-Trace-ID: 5811824d9c3f67b8
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso10777e87.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:11:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHaxQ+b+RFbjegw14u7PRdhFd457SZDDgpA/2B8wK/ucxl2jvD9zTIcMrs/xDkjwzLuAZ1s4b00vhWwijOe6gEY@lists.infradead.org
X-Gm-Message-State: AB4q+uHeoQX1gukd/izOB4pXAVA8h7Q8cl5t8ZLn/+i6hDExv1VH6wVM
	LdHa3YvwSHbpE9wIQjI0ullbS/GSf7PopySAfU+ETordkXAkYG8chdN/205AnibhvK+yrqopagN
	ttkuGOOU6/OoLM3bNO5V4b+tYcByqFh3Ed91oD4R/
X-Received: by 2002:a05:6512:2313:b0:5c0:7c6e:4559 with SMTP id
 2adb3069b0e04-5c50dbc1e74mr48601e87.9.1797001859440; Fri, 11 Dec 2026
 07:10:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
In-Reply-To: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Fri, 11 Dec 2026 15:10:23 +0000
X-Gmail-Original-Message-ID: <CA+EHjTycw=0y6vkOCpDVJe94DgH866MBBp13TmHcFn=VzDoKfA@mail.gmail.com>
X-Gm-Features: Aa3M54rysfK5cTNT3aUslPSMGGWtO9F5ds5IxqJ7c17kq1NUFfFLgCey4p2-YnQ
Message-ID: <CA+EHjTycw=0y6vkOCpDVJe94DgH866MBBp13TmHcFn=VzDoKfA@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] KVM: arm64: Require RAS support and fix guest
 RAS/MTE state
To: sesame_h@qq.com
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Cornelia Huck <cohuck@redhat.com>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
	Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, stable@vger.kernel.org, 
	Minhang Zhang <zhangminhang@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_071118_026062_67863BED 
X-CRM114-Status: GOOD (  12.89  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Minhang,

On Fri, 11 Dec 2026 at 06:32, Minhang Zhang via B4 Relay
<devnull+sesame_h.qq.com@kernel.org> wrote:
>
> This revision retains Marc Zyngier's Kconfig replacement for the two
> RAS patches from v3, and adds a separate guest-only VDISR_EL2 discard
> fix. Marc's authorship and original commit message are preserved in
> patch 1.
>
> Patch 2 discards deferred error state when FEAT_RAS is hidden from the
> VM: it skips saving VDISR_EL2 on exit and explicitly writes zero on the
> next entry. The condition is limited to guest contexts because nVHE
> uses the same helpers for the host. The userspace register interface
> and vSError injection are unchanged.
>
> Patch 3 is the existing MTE_frac fix, unchanged, with Fuad Tabba's
> Reviewed-by retained. The three patches address separate changes.

Tested on QEMU VHE, nVHE and pKVM, with a test that reads DISR_EL1
back after an exit, on FVP with MTE but without asynchronous tag
faults, by restoring ID_AA64PFR1_EL1 on a VM without MTE , and by
disabling ARM64_RAS_EXTN in a config with KVM enabled.

For the series:
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

