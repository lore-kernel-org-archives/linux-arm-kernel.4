Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0863606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W2eXM2WF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NI+9YBqS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cFqye2kNQwPyeNt0AUg4svHzlfynrqadFbG6wdaQCRI=; b=W2eXM2WF2KZuOI
	WwHLbo4+V2zq5h0NTBcdrR+JLpeUh0jdwa9XvPb5Qcp0I2sDl5cRVuEdMiK6GOE2hG2yrY1HHOTK7
	Eg62+YjQd42eaEQ//ikM87RyuRjQkmrGNDZXLO74G2ckIAACzdTjP74G9bMQ4kRdFBtwlCCI5bKMM
	3qcypyX8873oWLWxWy3YyUneFtBPNpGC62VBdu2QC43+MHYNMPY6zekYlw0P1OjVT0ggTjPXKrYOS
	dY1iKV+XlM8OWIyZj3rr8KiF0/C6uonQv/pYtTof8UhXd9TbJNmInsiDxZZWlOMBbwDDSnerS+BuH
	qudtWTb7pQ+kHxYkLxTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtnG-00000002jjs-2tni;
	Sat, 05 Dec 2026 17:43:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtnF-00000002jjm-1H5V
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:43:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C23BA4373B;
	Sat,  5 Dec 2026 17:43:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A272A1F00936;
	Sat,  5 Dec 2026 17:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492608;
	bh=cFqye2kNQwPyeNt0AUg4svHzlfynrqadFbG6wdaQCRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NI+9YBqSs71SBBEKFOsMUqv+scZtpa4Df1flpAR1RhpvRJxXgfnY29u0AQFfH0VRv
	 m0TBIUknUgw80xq5BvkyzmPZVrN5O/Pa/ts9Zfbcr8g082YvSZauvaS1uWmTncPRJA
	 qSj4OehlGYpfk7zyl12tThdXuy8bjUDb/Fte91ZdTTmmrg/npmGUazNJIsVwS5pCKv
	 uAZlBJVWLk7g11eQOCLiTpj+slPeoqpEYug8AJn9zm1Zhwl3IArD2oGZ38H130qpzS
	 7HlOISoc9TSbSCcElaOxiNOaKW58Kl5i2hKtufF7gCtfXm1G+Rv8IPjXWIUCyz64CH
	 5t4b0Gg+p5NBg==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZtnC-00000007Zbh-0Mt1;
	Sat, 05 Dec 2026 17:43:26 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Jia He <justin.he@arm.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/3] KVM: arm64: nv: VNCR page mapping fixes
Date: Sat,  5 Dec 2026 17:43:23 +0000
Message-ID: <179649257064.1448758.15848623648088168282.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205103844.3405166-1-justin.he@arm.com>
References: <20261205103844.3405166-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, justin.he@arm.com, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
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

On Sat, 05 Dec 2026 10:38:41 +0000, Jia He wrote:
> Fix the VNCR fixmap offset on hosts with 16K or 64K pages and inject
> the fault recorded by the stage-1 walker when an AF update fails.
> Add a selftest for both fixes.
> 
> Changes since v4:
> - Drop patch 4 (cacheable PFNMAP VNCR support) per Marc's feedback.
> - Patch 3: check EL2/vGICv3 support via test_supports_el2(), save errno
>   before calling vcpu_get_stat(), track SIGALRM with a flag and
>   setitimer(), and report results with kselftest TAP helpers (Sashiko).
>   Verified on Neoverse-N2 with 4K host pages (3/3 TAP pass, clean SKIP
>   under NV=0).
> 
> [...]

Applied to fixes, thanks!

[1/3] KVM: arm64: nv: Locate the VNCR page in the host page from its PA
      commit: b812841b80b2c489ff0ca4b1e489691d2e19d59b
[2/3] KVM: arm64: nv: Inject an SEA when the VNCR walk cannot set the AF
      commit: 553057b66907826e4d78334a2f85c8eb22d22dca
[3/3] KVM: arm64: selftests: Add a test for VNCR_EL2 translation faults
      commit: 7d9aa65ce555c0fe0492dc0df50cedca5e6ac44e

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



