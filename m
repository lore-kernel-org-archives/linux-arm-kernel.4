Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC3C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QCBFGFJZ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WCuDIMLf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=; b=QCBFGFJZeYXNTYD6fqxTLSwOaE
	Dvk+hP9cuFiyUX2qd95DQFjDnh9G3WllQNoE5gxX5Cm+9uQEsgfsHo4Eq1LDg66cSVerLlZfEKi6n
	uqpvhDr8p4tXV4MX8mTiTtEYv7G/FePallPVi5h8reDw1a8yYgqNv2QbPCozRio9kFD7eWF8iuQCw
	j+qD9OO+a33BVgHPQL7HLS6+kIY22Uvy4Ioal6KrrPLP5yryvT3oYyo+sYNzz7N2B3kKhWjvI2+o7
	orR/LrKeKh4EEqxTsU8zxY/14fC3HVwBf6fZQN+HvLWV/KWtccT/o9PC+fKFDuOySrI1HoHucOEJR
	tVtvTg7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBzo-0000000FfEg-2QFj;
	Thu, 03 Dec 2026 18:57:32 +0000
Received: from mail-ot1-x345.google.com ([2607:f8b0:4864:20::345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBzk-0000000FfDM-3P3p
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 18:57:30 +0000
Received: by mail-ot1-x345.google.com with SMTP id 46e09a7af769-862a2ece202so280629a34.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 10:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324247; x=1796929047; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
        b=WCuDIMLfFKY5ELBlWUfLvjkW2VWRpDXw/OcytL4szoAJuDhUpOkfGlNHP9LrMepAY9
         WFBV9RYelG5GwfkjP4j9P/TGvdyBw3Vaoict/U0AOUAdvVN+oy2zLprHOtekPmAlUlL5
         a51eKWg2UwGLSSUe1B8TcuXJhMkrf7arWuwOy6tx3gB6DlSX0bLHKzrzLiZSe87GfqXc
         UTs6fPBIwOxySTIqJpaP9iNJXBgm3sTjGIQIsdt+Emncqah1QiRCOMAJn4UWa/wYvPqy
         fmEFBWgPxg3QwIS+9Y3Qb/Drz85C1xnaXvKkImDdCi0PJ7muOnkckOLOS+2KvzPbLng2
         3f6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324247; x=1796929047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
        b=sbqj985jDcwwhEqWQzp0XnVgHev3A31y45Cs8p5/jrMNmaagxsr0ZeCCjQwi6C8S3C
         lrf67Ugqb3oAriEMgVDmyWHWXuP/VSKr8Cu0IRXpkhwDCPlI5qcIkE94DUntSyRvDRz6
         WdjLTKh7xP037Smml4v3QQUh7eBNl/Rb3r79ZzWTGvKzYSUx5t0nMdkq2zRQHUyXbezA
         /HGFKhC5YokQ5JZRuZ+vOw51UHsMYevjhOAdhylk6pS/GgFbgylZJuEsIjXmOFtqvJ0I
         4Rj2brRFj4ndKMAHqCG/YS1x8Iskaz303H0XxKZ9hV+pQgRwJLgZGRM5EqqD1AWAXEIL
         JoEA==
X-Forwarded-Encrypted: i=1; AL+hErFAxvLA7TolUJDOla54cWaY+f+xi/WfBX6W4kE5h+D2Mz8cRJmK538mo8LNNyRyjsFAn1GpmEI8fQWLc0pnAcpg@lists.infradead.org
X-Gm-Message-State: APuU4Z+Hb6Ad1OSb/dEpsTT7uIOd+ewYeGohw7HJswYtmtjqCDdkGHqf
	3tCxfQbCvc9zhwms6OFM8kcBJ+WjxZkj1hBwzfTsY7MDFiAw84A74/MHxCIoIpnKcEUX6WsaOyh
	d4KdVGa8BLR07czHFEznl1FqDYA==
X-Received: from ilei3-n1.prod.google.com ([2002:a05:6e02:61c3:10b0:520:6d86:da98])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:f012:b0:71b:3f10:c4ce with SMTP id 006d021491bc7-71b3f10c7f4mr38661864eaf.41.1796324246837;
 Thu, 03 Dec 2026 10:57:26 -0800 (PST)
Date: Thu,  3 Dec 2026 18:57:26 +0000
In-Reply-To: <aw9vcwVL6DE1bGAV@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-14-coltonlewis@google.com> <aw9vcwVL6DE1bGAV@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203185726.2214685-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 13/33] KVM: arm64: Make __vcpu_rmw_sys_reg() atomic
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
X-CRM114-CacheID: sfid-20261203_105728_852832_BA9FA611 
X-CRM114-Status: GOOD (  11.65  )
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

> Urgh, my strong preference is that we avoid upgrading all RMW patterns
> to atomics. I'm guessing you only need this for the overflow flags?
>
> If that's the case then we should just special-case the handling of the
> overflow flags, stuffing them in an atomic that can be drained from the
> vCPU outside of an IRQ.
>
> You'd need to make sure those flags are architectural before re-entering
> the guest or vcpu_put().

Yes I only need it for the overflow flags. I'll handle it with a
special-case atomic.

