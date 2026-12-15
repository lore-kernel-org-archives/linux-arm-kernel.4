Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89EEA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vHpPKlQR;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rbeysta8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GkHnrUKXbtMD2T/l24QiGP2EZyENJNLIw9o5ZnU3sTI=; b=vHpPKlQR63VNfT
	cWAsOHa0rNB9/oKoDTxPokfUclpyTLIyUG2A6LDLw+cRBXt+MhYIyMWXM68CEefdx6qmg+T6S04lv
	n5CLJZ3q2UP9tahwLENwDeHHEvyrsyIj/mildAQtfoXNn9yWIcAxthLkdF2ruqjyt30vbHcppbQEQ
	OM3wusjrKuYpcKQyRZ+TbJg3DKadi+sA2ibeuJy3jHohI4COls1iyNYMEhcX4hVgSwY0xzi7GFDCJ
	8krpV07BAv5cviBqa9FKFW/iaatq4fpLUmZsetvbsjBociBVrkGjm5BvyykOIpHgJZmnwEYqWTnAZ
	0t2IGl9jUwzUoquEUvkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYgL-0000000BWTC-2BjJ;
	Tue, 15 Dec 2026 19:59:29 +0000
Received: from out-118.mta1.migadu.com ([2001:41d0:203:375::76] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYgH-0000000BWSr-1R6t
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:59:27 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=BX+nHrAvB1EFiKBwbvc9u1ivUSKtHS5lcKlDysbhEZQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797364762; v=1; x=1797969562;
 b=rbeysta8cCMF1C9kVuUpMKu1PuuxIotvMEcJ1DTI1NLnPU6h2NSTGZ1wuLLvZGYPAU22g+EX
 SYAZCyFzTYK4lN2T9ZP2Wb5PR3zsrUVzZMb7jOGNXHvHYa0W9xEzkW/p7ay/yBaHUHQ4d1rRZnm
 VUkuAXj7KtdznEuXRSkjwua8=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id e945475a1753e408;
	Tue, 15 Dec 2026 19:59:22 +0000
X-Mizu-Trace-ID: e945475a1753e408
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Mark Brown <broonie@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v2 08/11] kselftest/arm64: Add a very simple VMM for use in fp-stress
Date: Tue, 15 Dec 2026 19:59:21 +0000
Message-ID: <20261215195921.1188347-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105-arm64-fp-stress-kvm-v2-8-81a5172468f0@kernel.org>
References: <20261105-arm64-fp-stress-kvm-v2-0-81a5172468f0@kernel.org> <20261105-arm64-fp-stress-kvm-v2-8-81a5172468f0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_115926_355372_CEB3C274 
X-CRM114-Status: UNSURE (   7.48  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

On Thu, 05 Nov 2026 14:01:21 +0000, Mark Brown <broonie@kernel.org> wrote:
[...]
> diff --git a/tools/testing/selftests/arm64/fp/fp-stress-vmm.c b/tools/testing/selftests/arm64/fp/fp-stress-vmm.c
[...]
> +static void setup_vm(const char *path, struct kvm_run **run)
[...]
> +	if (ioctl(kvm_fd, KVM_GET_API_VERSION, 0) != KVM_API_VERSION)
> +		die("KVM API version mismatch");
> +
> +	vm_fd = ioctl(kvm_fd, KVM_CREATE_VM, 0);

Should this, and kvm_get_vcpu() in fp-stress.c (patch 11), pass the IPA
size from KVM_CAP_ARM_VM_IPA_SIZE in the VM type? Type 0 selects a
40-bit IPA space, and KVM_CREATE_VM fails with -EINVAL on a host that
supports less (unless KVM is in protected mode). fp-stress would then
report the FPSIMD guests as failed.

Cheers,
/fuad

