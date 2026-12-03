Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B79C606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ld7f0Pa6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hw0mIyHy;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DkMODdkO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=; b=ld7f0Pa6zHHCoZsfv/wRxmg+mh
	v50B+M1/5l9j8oNLWnDVqP+Y3GQ+uBmFrwOE95J1Ervc+etuwRzha15dvsJg6s+rWBk+ysWQpkDPH
	nvBIMjWxXVrfXqtEWgm+2SS9zP5PLN3o/H7oUVp86rc3+3Fc9T1eV+GTD9BbLjltwfdXLIX32H/Ba
	KMdfU7b6+2+EytfpJRUFi3A8wdcwZwWLxApVxBcjP59dMJIRlzC6Wb+YVrVKBMa1833YApDn7YXvt
	/+FkpOLz2Lpc1qfZ6jPr4jDgFsfNMYrVphGaDEhn5RlnwiG9vL/CSAJOjn/073s9knYfewh57PuHI
	lgqXMrIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCOz-0000000FmpF-28yQ;
	Thu, 03 Dec 2026 19:23:33 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCOw-0000000Fmlr-0r93
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:23:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=; b=hw0mIyHyngcccsdUUv5yv9jv6Y
	B8vkOp/3uH75FjWToypj2dmrMU60jhWUwVMuqmn5rLOYijIEVTuLeuJfAEF63M0YwQQSlY7oTHXN3
	4MRm0UIPDH1ijYnBATtjj+MijUVf6zzWJBOMU1lcqZROiqqOMLuaasQahCu9ccVxizSVkS4b8/i0i
	cYjB6ElNndaLSpwp3zRdCD9mEbN4E4ntajtjYRJNUKwRekcMZ2rR1JH8iSuH1NeeXNNY6n7cj0VNh
	dT/vYWKTe3X4gZ6s7Pk6yHqB5YHhRZvKIaQI6RO0+qhoKzHvobrCrhSwfEQ/fkbbGHBYVuJyHSyV1
	2WL+rjeg==;
Received: from mail-oo1-xc47.google.com ([2607:f8b0:4864:20::c47])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCOs-0000000Dc0Q-2hNd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:23:28 +0000
Received: by mail-oo1-xc47.google.com with SMTP id 006d021491bc7-71be386bb06so185940eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796325804; x=1796930604; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
        b=DkMODdkOnJVrrM1G7RFRfs6E7kRCKJD/JMIL1zPl7Fo98lcji21c+kE1EbYKJY40G1
         apAsSyltdgP0pplw6C2Fj3f3gwOb0OUMPBaeUtsjf2laopEvVl62XKTx5YVqtr0VRvuy
         W3FxjYL1MEBbw1jIgJdz43ksPYst34QiT0jVTQZZHoVuiKYF7Wvt+5bcw5FysATPmLvk
         U4hukd0j4NqriGUNFBOrliMXbW8madc96EPsdcc9VFuf7utRYR0/zplwIs5Ahk8nVgxP
         QbgeRpnQfxeEFrA8X/Lj3hTH8L+3vqjyBSoz1HCEN2cWUDoa6iQ68L2wVhX6Xbjqe9Ov
         P/hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325804; x=1796930604;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
        b=Tuxf3d5SJkSEA+0/h7Xhb+VgaTtGGGUw6svSCcUMEZYSRhFGXB9Gv2s8phaisAP2tk
         83MDreKtX4k7OYQJl+0OhB6V4whvJ3oQaS1jx7C78aIbkogKbHHgkFLsKwna/rPoNsa1
         aF+F0+okvq8uGyOAUGW2DXEe22AKf6zrJ+dthnNhO1aquyncVKuCV3r8gvTHeaMmUVCc
         Kph9w1QQgke1uxVMOm7iiF0e8ErDMNmgoxpcF1/5XOvKMRIqwbP7Cadbxo4sNUGoBq2/
         y7aZ7ZRPjmASycsGHa8nm5f54yG4QqeBLcxOgj2d/w0nFEqYwUqGZQRA8otwdDvr8wbZ
         ECDg==
X-Forwarded-Encrypted: i=1; AL+hErFe4bOfn/ev2SHitZWE3b/hFClW8KI6A4h2upqcI0bNHVnj6leOyF6/iqZjeoNQ6a9Mj8qQnpU4M/8Sw7zEYGqD@lists.infradead.org
X-Gm-Message-State: APuU4Z9fwKoNVA+UqLwZDmHvt09yW2qCSrQfYYWEzD33qN4+CbdxtTAo
	HRDK7n+CtAK9REAMq+Xahrxfpp5begVjaSYyYMxgcZpr3wt806CzvEa2bZnqf1YWR8+BJonLkOl
	AC++09PmRAy9Ld8D7hOOFTsgSgA==
X-Received: from japw3.prod.google.com ([2002:a05:6638:303:b0:619:df4c:2d74])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a75c:20b0:71a:f235:d69d with SMTP id 006d021491bc7-71b3957d96fmr25961649eaf.71.1796325803463;
 Thu, 03 Dec 2026 11:23:23 -0800 (PST)
Date: Thu,  3 Dec 2026 19:23:22 +0000
In-Reply-To: <aw-aXyxQlurQrbuM@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-19-coltonlewis@google.com> <aw-aXyxQlurQrbuM@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203192322.2294915-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 18/33] KVM: arm64: Enforce PMU event filter at vcpu_load()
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
X-CRM114-CacheID: sfid-20261203_192326_785598_5A2451D0 
X-CRM114-Status: GOOD (  12.94  )
X-Spam-Score: -7.6 (-------)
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

> On Thu, Nov 19, 2026 at 06:52:00PM +0000, Colton Lewis wrote:
>> +	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
>> +	if (!test_bit(idx, (unsigned long *)&guest_counters))
>> +		return;
>
> That's a KVM bug.

Ack, I'll turn this into a KVM_BUG_ON() in v11.

>> +	guest_include_el2 = (val & ARMV8_PMU_INCLUDE_EL2);
>
> We have the "kvm_pmc_counts_at_elX()" helpers, those seem like they'd be
> useful here.

Agreed. I'll switch to those.

>> +	if (unlikely(is_hyp_ctxt(vcpu))) {
>
> We can do without the unlikely() here.

Ack, will drop.

