Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7226B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 12:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y/9DqfU3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+PKcfgK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SJUqbV5DArTOekg79H10P4BpTnzVLd6amw7q7LbJSEg=; b=Y/9DqfU3zPp/0J
	kPGWedoX09j91FWEh1jrULrGrk8Zaghx/oGHpCVbMYt7T1mfVp7OrBl33mmCG2/daSnOmwsA1dtYe
	BDl2usMXkQ1aHcqMWecjdU4fgBgUeBJt/TqrMwTqHuDDro61Lf9xckn189PinJbgmh+gI8sI9yle1
	toKQKeQiSGmX1ZoyLvO8TtjV95hMx8mMx/Xu6+N0qn39L8YJQoY+qZs5On8UMMYi1mQPDXxABeGig
	5rFUCj7EhtedY8Qv/4/jKWaI0gTCkclPFFQcmg3yFTPoaBXHKi5qguc5dn0AQES0ex8vJ9CMzBKAV
	5hihWrbui2h6jZ7Zjz0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaBJk-00000003ZAd-0FwY;
	Sun, 06 Dec 2026 12:26:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaBJi-00000003ZAS-3rcW
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 12:26:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 618A345077;
	Sun,  6 Dec 2026 12:26:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41EAB1F0093B;
	Sun,  6 Dec 2026 12:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796559970;
	bh=SJUqbV5DArTOekg79H10P4BpTnzVLd6amw7q7LbJSEg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i+PKcfgKqmp+37aGSySlO7TWgTV73Lj7YKmqeWyFg7igWoBPodng99QVPu+I2YOOj
	 0DeA8uhBhP3yhp3Kona4R+a7w+3YHcuroI9e0YfKjOe8uCSwgPUs6UHgArQ2PP50Ev
	 bgJrWIuMIPcywP6muM0tPZhMkCXkw9bED9Go1kYXgJeZX+oaBWkDCEHhncggAwp5Po
	 LIKzMGPSgzNmmjejD9OelntO+kZe5FUH6uVhwjLQbpOu4kXSDWbD6Yur4P8uCEV/Bq
	 LCbVKcHXrckMHf27SxOE5IoXadY/7lKSq0deNH5A9IprroktrOCSTZl6X0L/T93mtz
	 L7oKQvxEhc0Eg==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xaBJg-00000007kYW-0K10;
	Sun, 06 Dec 2026 12:26:08 +0000
From: Marc Zyngier <maz@kernel.org>
To: Leo Yan <leo.yan@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Colton Lewis <coltonlewis@google.com>,
	James Clark <james.clark@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: selftests: Pin vpmu_counter_access to one CPU
Date: Sun,  6 Dec 2026 12:26:03 +0000
Message-ID: <179655995034.1548505.4202642118016071567.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>
References: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: leo.yan@arm.com, oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, coltonlewis@google.com, james.clark@linaro.org, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 15:36:03 +0000, James Clark wrote:
> The vpmu_counter_access test reads the maximum PMCR_EL0.N from one VM
> and then creates new VMs for each number of counters up to that limit.
> If the test migrates between CPU types the limit may not be valid for
> the new VM which causes:
> 
>   ==== Test Assertion Failure ====
>     arm64/vpmu_counter_access.c:483: !ret
>     pid=9165 tid=9165 errno=22 - Invalid argument
>   ...
>     KVM_SET_DEVICE_ATTR failed, rc: -1 errno: 22 (Invalid argument)
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: selftests: Pin vpmu_counter_access to one CPU
      commit: 2d81a318a2b6862cd9901f05c24d199e906d9487

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



