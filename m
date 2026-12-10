Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634F4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=41SCpyoE;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nOYlcFZj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wol1yh3N3C1l/hmks7+Dzw4FkNz05K7OkEk2//24TZs=; b=41SCpyoEVjtPIz18X3VO7mMdnd
	eEF0boE4i9ZkLyRIlbqAmM+ZlNjfRP72lq/AKtin+j7tY2+3rblPc2E9c2GSKZmJhcX3lZoAiiFFc
	XaopuPE3NQazvfzZRuq5d6Hf/fwkNbJMTnqoSxnfzgwHWFyMTTyBw1+Tb/z6WWj+H4E7ck8lHJvTd
	3ThBhJBFx0OS9ofUXMg0PqEg2VcO15biJf8Msxo59FwQPia+OXvF9i1Lt3h1EWq0U5H/d0wbYtcSu
	1tROSJ6XcOIH4/KCRy4D6elQtXmELJCgVllE6LJ4O2Lyi+fyoq9E/06jKwj9CsWrO/OsqdWcQRms+
	DbFUUUzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbzG-0000000Eenx-189I;
	Thu, 10 Dec 2026 11:06:58 +0000
Received: from out-131.mta0.migadu.com ([2001:41d0:1004:224b::83] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbzD-0000000EekC-0zsu
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:06:56 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=wol1yh3N3C1l/hmks7+Dzw4FkNz05K7OkEk2//24TZs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796900811; v=1; x=1797505611;
 b=nOYlcFZjYF21XFJOBGVLeu63g9AmCOh8dLQcX8vbIfk/D/P+DRUrfSFc5xVSGLvAboUqEDcF
 ZlUnwwLspU5uYep/DLIG2xQrIFF8vFzy34fnviXe+crqa5KI5W8QKB+8dq2C+joMp1hOcbJAsuK
 8UonAmGWydqLdoiIE8LM1GWc=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id abe58200d4c5ac77;
	Thu, 10 Dec 2026 11:06:51 +0000
X-Mizu-Trace-ID: abe58200d4c5ac77
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso9551e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:06:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGtogP83SQQrMwSVKub9/eZAjrvhWWRP/62YGwleVgsD2x+J+tWn/Az0GJOMXvHrXfJVMv6faK2RK12EgEI4i0d@lists.infradead.org
X-Gm-Message-State: AB4q+uGx6WC2EAftIBqxIpfHKYd9Y+kUVYZdBEnV7YLl3AU7IKeWkQNO
	/GM3OA21pqCQkXyBrnAaha2SppivvPzFHV3FsjSi+DiSekrMbtKVdjgmIeoJzn1eFt4xeK3C/rX
	vD2vuyZ7JpuGUkfVbv1FWEuRZoFdRcLkC51STt6E2
X-Received: by 2002:a05:6512:4013:b0:5bf:b994:6598 with SMTP id
 2adb3069b0e04-5c472a5997dmr84798e87.6.1796900806388; Thu, 10 Dec 2026
 03:06:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209082612.248647-1-fuad.tabba@linux.dev> <axpsPsUK67f2h7HA@google.com>
In-Reply-To: <axpsPsUK67f2h7HA@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 11:06:10 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzS2MLmwh5AM8PCzMvb6SwgVvMvhSFEqiu-JG+2y295Ag@mail.gmail.com>
X-Gm-Features: Aa3M54orRxZZcwpWAKYggTbVFHtW6yg7-PIKxWMwU1X-3VeoHpMc6L5uuqhMbeE
Message-ID: <CA+EHjTzS2MLmwh5AM8PCzMvb6SwgVvMvhSFEqiu-JG+2y295Ag@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Quentin Perret <qperret@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_030655_442986_C029B995 
X-CRM114-Status: UNSURE (   8.97  )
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

Hi Vincent,

On Thu, 10 Dec 2026 09:09:18 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
[...]
> It feels like we might as well take the write lock directly? The hypervisor
> abort path is serialized anyway.

Will do in v2.

> Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> solution either?

Returning to the guest fixes the race between vCPUs. However, GUP
returns the same -ENOMEM when something other than a vCPU holds the
reference and doesn't drop it, e.g. a page vmspliced into a pipe that
isn't read. KVM_RUN fails there, with or without this patch. If KVM
returned to the guest instead, the vCPU would keep taking the fault.

Cheers,
/fuad

