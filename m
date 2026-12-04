Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA641606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jKgTvIiz;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w6LuF6dg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XLpODxub8deDJvTLTGDHL7oo9k5AA3DkAo1rygjHESo=; b=jKgTvIizQXpIao2sNd8RAM1zMH
	50uGrKMdrXI7AsM/Zg4Z/xyOfS++CovyujNPD1NONV2e+yH0X4JL8KYzqtumjIgyVO0U6OK8N5tId
	i227U+BCwGOmxxKXUn7J2nTGZjzl9DSi0SMtA80P89uztBjkalTOTqc/Om2EdHpgyHE3kusqBh07w
	RznETsG5vCguMlgieOWTZ/MK2Iq3SosfvYlY+gCfqLdRcg87q7HRgH9fgLvrm4p/W4MK2vXB2Y+ua
	qcVOpgT1lH79xzMPSuxbyrT2z7UKOU9Tx7kySMknuPF41hK1tnyKKkjwMcK6JpTLtfiDWycqX9z8l
	sRdnAqoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZT4R-00000000MUW-11JA;
	Fri, 04 Dec 2026 13:11:27 +0000
Received: from out-37.mta0.migadu.com ([2001:41d0:1004:224b::25] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZT4O-00000000MTo-0oHU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 13:11:25 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=fGCcfr2MmNTQH1tJdOsnZpFbuvJwhokqWtvqGvVprBM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796389881; v=1; x=1796994681;
 b=w6LuF6dgnQsNE7wB5yaYinUYIBEy0JFd37aDScvRtwcZuA8MHrscJDZjUY1F79YpxoxTww+0
 Xd+xguDFURR/WRWebB1UwqzPqSbt8fP6T5MgVvmWJYGKz7HV8g+f7+pp84KLefqGozMQG1c5t3Z
 iKAYcVBXYYdSaJCDpf5H8/w8=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 01a70129874105f6;
	Fri, 04 Dec 2026 13:11:21 +0000
X-Mizu-Trace-ID: 01a70129874105f6
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso6398e87.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 05:11:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGI2CgQVTKyAFNlXslpPFFnwqvYipl9xRpMTO6MmF/6GmN+22SQKLC1lwWS0mbHA29635PhCvuXRaUhzRfeqX8@lists.infradead.org
X-Gm-Message-State: APuU4Z+2f1u+oRG+3TC3sO0kGYRth0/5q7GEWszeDETtm6VqVPW5I+H1
	JlI8czfpKvE5Wx+iaP/rIlQCi1f/YxWuLY3fxsuTk7bBm/7IrdfFuG6eOlwUTjrCo2ioQ9YIbIZ
	EetUMyntXLhqSmL0Eq2ApqrlOFKk0n6bKDE06Ih6V
X-Received: by 2002:a05:6512:3ca7:b0:5c1:4bd2:df42 with SMTP id
 2adb3069b0e04-5c3853721e4mr81999e87.12.1796389880016; Fri, 04 Dec 2026
 05:11:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>
In-Reply-To: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Fri, 4 Dec 2026 13:10:43 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzc_jW==ohAmGCt4kmrOf7dNc=SRhdD_KJankubgT-PEA@mail.gmail.com>
X-Gm-Features: Aa3M54oOlvjyX_6YimEqw110pXHtJsxhj58J0L4xE4wVuC-7MRa3LKOjiZw2Q20
Message-ID: <CA+EHjTzc_jW==ohAmGCt4kmrOf7dNc=SRhdD_KJankubgT-PEA@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: selftests: Pin vpmu_counter_access to one CPU
To: James Clark <james.clark@linaro.org>
Cc: Leo Yan <leo.yan@arm.com>, Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Colton Lewis <coltonlewis@google.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_051124_602942_6BB9C4FA 
X-CRM114-Status: GOOD (  12.75  )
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 at 15:36, James Clark <james.clark@linaro.org> wrote:
>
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
> For example on a Radxa Orion O6 with 20 counters on the big cores and 6
> on the little cores, this happens on most runs.
>
> Fix it by pinning the test to the CPU that it starts on before any VMs
> are created.
>
> Signed-off-by: James Clark <james.clark@linaro.org>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

