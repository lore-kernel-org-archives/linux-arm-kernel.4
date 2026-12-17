Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391F7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x5EewGUw;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R+YlWAqJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+p3BJRg/ZvbL5XCsh7v1r1MZLoz1kwEijrV7IZbKuX4=; b=x5EewGUwfisp8FPvE5T16ERwZq
	MeN3eaTYnaFEQWxoWRXgY913b5LdC3e/0+wC8ZqGfJZwl/nJxdegHCTzflyHRp2eRlNqIHiR7lv1c
	qScfMG3Jzn05FXOM3t7MTZ6NYS0P8ILLtHfs7fwMp0o4lW1fJCKtDj4rqH2jZkHXTQIB6XuNlH5Ri
	nGpNntEhdbDWPS/DA7vscA6jia/u0Ha5Jr0junwui0X6FQzIBkfHqFMBZeE8vmE9xuaJ32tezVnzi
	xd1ZLI31aOzgRxsQFUHQ4pd3tOUbLWPkbYaxDAIbwJLi3+g0W+pq8qpO9EkQ+oq1ND7UofbKkyaZg
	U3+vJRBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEes-0000000HQaJ-3ywn;
	Thu, 17 Dec 2026 16:48:46 +0000
Received: from mail-pl1-x647.google.com ([2607:f8b0:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEea-0000000HQRr-2HhN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:48:29 +0000
Received: by mail-pl1-x647.google.com with SMTP id d9443c01a7336-2f51aeea895so12982105ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 08:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797526107; x=1798130907; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+p3BJRg/ZvbL5XCsh7v1r1MZLoz1kwEijrV7IZbKuX4=;
        b=R+YlWAqJ3n8L/bR6mV3whZnRg35YRxbBZDKjMjklgefLyAXXTHY7bhw5hJCIttWRoP
         q2d9i6mciba7YY4aURHfHL1F/rVG1YuG3AKEoNXzXtsMPewQf1kmQW4DHLgbRwmj5IkC
         nF7MOjAHfZWTLu3WimQjwOFTK350JSxtll+0ATANuxUXKdXRVuITp1DKGr5mxifvXhs6
         SqPSDIMquFdf1i6V+XYhDy1tu8UpQuIm9ZXOb36IItU/SDnEeUipKGpTJGDL2BcPK3c2
         5bqW/XKJa1qnjzRNER/M5xd4i9K42XYE74OA/snnkzsSZxv+jRkMeJCuQubux98wv8/X
         X2Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526107; x=1798130907;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+p3BJRg/ZvbL5XCsh7v1r1MZLoz1kwEijrV7IZbKuX4=;
        b=VxX2IDOkfQ+a01hzjxlUcjxE2dbr4cQfBd9cV/ud2q9COYKFR5l7i/ryJ75CHAdvSh
         I8SqgCKgLudIlODo/zDBqb1eo2TeqHEshdv3fpZrlwzLq1h5xjDz0bWSpg98XT8N5K9y
         oFs5Cc2wSdE59aWotKDhCaKlNVSsDJwyf6bAXtL06mTtI5K0QTCQz1XamiGIF+iPGA+2
         1/l2Gqtp6fjSCnqMkvaFQ0oZWCx7oLUyZeya9Qevfrh4mjE5+zU9Xm78W5mGPrVZ/xNA
         Txh00LPOKPhoo+jmAQGEpyiljqqHsySwyaedIBQJ3kCrKgNoEDCORiPBQxFQkQpbtM3h
         TDGw==
X-Forwarded-Encrypted: i=1; AL+hErGwMnFcqdJV4QHtOnbOUZzWiWT7c4TArQSNFfv7pcPXi+I0v0bUyGWArVV02UC8Jr1bJINGpR9RF6raGSATaMac@lists.infradead.org
X-Gm-Message-State: AB4q+uEDFs0/oRDWwK+B62txYyWwF6p+qSH5QPB9i8bbwNgunH7mlu0h
	btnRjv/Y1+JvC/Q621u6S/6vqUkY4zVFGvshhGAJdAMDGD+a/svqct8MqwfmFWIw3fqiRKU/3t7
	xjVZnQA==
X-Received: from plde2.prod.google.com ([2002:a17:902:d382:b0:2f5:3c56:bcd3])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:da8e:b0:2f5:5595:ad6
 with SMTP id d9443c01a7336-2f555950ce5mr18538165ad.26.1797526106426; Thu, 17
 Dec 2026 08:48:26 -0800 (PST)
Date: Thu, 17 Dec 2026 08:48:25 -0800
In-Reply-To: <05bb7edd-f998-4d04-ae1e-7be485380172@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <05bb7edd-f998-4d04-ae1e-7be485380172@sirena.org.uk>
Message-ID: <ayQSWe-Jrz0mGG-d@seanjc-mac.roam.internal>
Subject: Re: Test failures in pre_fault_memory_test in -next
From: Sean Christopherson <seanjc@google.com>
To: Mark Brown <broonie@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Aishwarya.TCV@arm.com, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev
Content-Type: text/plain; charset="us-ascii"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_084828_589628_605ABEFF 
X-CRM114-Status: GOOD (  17.55  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026, Mark Brown wrote:
> Hi,
> 
> For the past day or two there have been failures in the
> pre_fault_memory selftest on several arm64 platforms:
> 
> # selftests: kvm: pre_fault_memory_test
> # Random seed: 0x18a30816
> # Testing guest mode: PA-bits:40,  VA-bits:48,  4K pages
> # Testing memory backing src type: anonymous
> # Testing guest mode: PA-bits:40,  VA-bits:48, 64K pages
> # Testing memory backing src type: anonymous
> # Testing guest mode: PA-bits:36,  VA-bits:48,  4K pages
> # Testing memory backing src type: anonymous
> # Testing guest mode: PA-bits:36,  VA-bits:48, 64K pages
> # Testing memory backing src type: anonymous
> # 
> # ==== Test Assertion Failure ====
> #   pre_fault_memory_test.c:334: !ret
> #   pid=3310 tid=3310 errno=16 - Device or resource busy
> #      1	0x0000000000402687: test_pre_fault_dirty_ring at pre_fault_memory_test.c:334 (discriminator 4)
> #      2	 (inlined by) main at pre_fault_memory_test.c:424 (discriminator 4)
> #      3	0x0000ffc9bbdb251b: ?? ??:0
> #      4	0x0000ffc9bbdb25fb: ?? ??:0
> #      5	0x0000000000402c2f: _start at ??:?
> #   KVM_PRE_FAULT_MEMORY failed, rc: -1 errno: 16 (Device or resource busy
> not ok 51 selftests: kvm: pre_fault_memory_test # exit=254
> 
> That is on i.MX8MP-EVK (4xA53, GICv3), the Arm internal CI is also
> seeing this on N1SDP and TX2.
> 
> Full log:
> 
>    https://lava.sirena.org.uk/scheduler/job/396018#L3652
> 
> I've got a bisect that shows this happening due to a merge with the
> kvm-x86 tree in -next but I'm not sure how accurate that is:

I'm guessing it's spot on.  I suspect the issue is that the new testcase that came
in via kvm-x86 commit 0a4c6ef2d632 ("KVM: selftests: Test KVM_PRE_FAULT_MEMORY
against a full dirty ring") is colliding with comimt e0c6b1757f66 ("KVM: arm64:
Initialise vCPU state before KVM_PRE_FAULT_MEMORY") from the KVM arm64 tree.

I think this will fix things?

diff --git tools/testing/selftests/kvm/pre_fault_memory_test.c tools/testing/selftests/kvm/pre_fault_memory_test.c
index 9588781fc540..1f4a7eedc916 100644
--- tools/testing/selftests/kvm/pre_fault_memory_test.c
+++ tools/testing/selftests/kvm/pre_fault_memory_test.c
@@ -312,6 +312,8 @@ static void test_pre_fault_dirty_ring(void)
        vm = vm_create(1);
        vm_enable_dirty_ring(vm, TEST_RING_SIZE);
        vcpu = vm_vcpu_add(vm, 0, NULL);
+       kvm_arch_vm_finalize_vcpus(vm);
+
        gfns = vcpu_map_dirty_ring(vcpu);

        /* A ring entry is a host page. */

