Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEBD606A337
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KYQoSTHE;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fLrhleG+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i2EQog5sPZ6g9oNWZvlHBsTV6LY5BF0gV3A/lAVIiMo=; b=KYQoSTHENX5ojTCrZsC55IxJ2e
	L4tpkE5uhEd3zYzoub0FIQz/wzWLaae2G5Bb7wlPB+ySv0PTKmn3J7Gt5gJXnN4G2/oEJoYarDOya
	NtcEQrh/tI9/N8mAaEjsn051v2jO1GlENna5qUdj2lMj+w+WTJEJB50EVnz4PG4sLA63VSksRkF+h
	9BzDJkk3mGCGKPDxlq939SO4f6GZnb1Eo3uGd+msIwobAxYP2dlCoK+alWasfDW9Iv4LmiYuOTSeb
	+Oa5LWsCZlnd2By6ptJXLrVBAniliXeOPmPLRXw+q6nkIvoBn60v44l8/Y9jNGrhuenOyQX7zjkJZ
	0E6VKbmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCEs-0000000FiR8-0mFU;
	Thu, 03 Dec 2026 19:13:06 +0000
Received: from mail-ot1-x348.google.com ([2607:f8b0:4864:20::348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCEo-0000000FiQE-43Gi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:13:04 +0000
Received: by mail-ot1-x348.google.com with SMTP id 46e09a7af769-84c4dce8182so270378a34.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796325181; x=1796929981; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2EQog5sPZ6g9oNWZvlHBsTV6LY5BF0gV3A/lAVIiMo=;
        b=fLrhleG++0+9FQspZUNrTMeUpVBgITVQmISTFSxgz3dRY9zb1oPm4qfp9ZsDTs8GqY
         TZrXZ5p2/n0DQpFr/a6Jw/05qqjX8x/uZFxsFOidbmRw611BGuO5nVnZY0d3jSt3+5WQ
         UIjKsVt8ubrRyG97ai0GyAsK20avJOf3DF/G5cbOIS6FZsWuHGjqw4mpF6plxuJa2OcH
         Rx2BYG8yEJhzGEidJ8j0N4saWGqZtPNK/ubv1BnAv5IV45Y41vOiAr2EEaSbMNhy0gFa
         pEwiA78j47lG2RzYKnTJ0fB3lkLXQNWpplhHHFhsFHS/r/wOi+NWpckPjVpRn/UHJ5qv
         Khaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325181; x=1796929981;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i2EQog5sPZ6g9oNWZvlHBsTV6LY5BF0gV3A/lAVIiMo=;
        b=AWVk9eo/3zOMH2auFAhv4WCuNJzaSoOIIFfLycl60IO1vELVqUX66e9RNXJALOV7GX
         ukKoKVX4xw3RYDQUiCrr5fz5EKiCk8L6FVsCuVKISVNU4H1CaPTvEIbA7KglCWpMngGK
         YR4LBVaKOriI7VGgbFeGhDHB4y0HQtl2KifNHxu/gF3dxbCZeSto+8bVqxg5hFjqR82e
         ex6i07Lasjtd0ZGHj/gPTxoSSrzIEqQ+wA4tvK/m1BrIVcb2wa04+j86KHfA6KwYsnfO
         C0Osv7S0Q6HTCp0yuvhP51VHaE7LPMEkyQYTx9IEnzXeodmxwps5FPKYR8DS2tmBwAGR
         0rJw==
X-Forwarded-Encrypted: i=1; AL+hErHB4EoSrbzlAaKJQ5tVEBxSMNsTqJhH8DcQ7r+GplyfIgdVg6UJ/+7Sg8HPqYr0OJsc8heXl1EhE6LFxKa8gsSj@lists.infradead.org
X-Gm-Message-State: APuU4Z8ZYbE4aq7wtntKkUNwYpS+8V6kPhvg6R/Jkjw2Prv1TwKBc+pu
	NB+w2PZoRWFVzzq+j7mm/tiFzCq2sJ9pn8VFMVDLwiWMNUx43Xm/PDpI8FBn1oTWW6xHb8qEtNx
	HoT5cLS/IZJM4T4h6Risf/wS1oA==
X-Received: from ilbdx21-n2.prod.google.com ([2002:a05:6e02:4215:20b0:53a:fdcd:cad6])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:250c:b0:6cd:3fdc:5ff9 with SMTP id 006d021491bc7-71b395c5a83mr31735502eaf.74.1796325181179;
 Thu, 03 Dec 2026 11:13:01 -0800 (PST)
Date: Thu,  3 Dec 2026 19:13:00 +0000
In-Reply-To: <aw9wtWT-fnfK8UDP@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-16-coltonlewis@google.com> <aw9wtWT-fnfK8UDP@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203191300.2262975-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 15/33] KVM: arm64: Construct mdcr_el2 in a local
 variable in kvm_arm_setup_mdcr_el2()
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
X-CRM114-CacheID: sfid-20261203_111303_009562_F9E516D4 
X-CRM114-Status: GOOD (  11.06  )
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

> On Thu, Nov 19, 2026 at 06:51:57PM +0000, Colton Lewis wrote:
>> Construct the new MDCR_EL2 value in a local variable before writing it
>> once to vcpu->arch.mdcr_el2. This avoids exposing intermediate states in
>> vcpu->arch.mdcr_el2 to interrupt or NMI handlers that may inspect it,
>> and simplifies upcoming Partitioned PMU modifications to MDCR_EL2.
>
> Is this actually necessary? The number of PMCs is fixed for the lifetime
> of the VM.

It's not necessary. Sashiko suggested it initially but it's not needed
since patch 16 changed to local_daif_save() anyway.

